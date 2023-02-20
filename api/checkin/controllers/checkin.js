'use strict';

/**
 * Read the documentation (https://strapi.io/documentation/developer-docs/latest/development/backend-customization.html#core-controllers)
 * to customize this controller
 */

module.exports = {
	// 今日签到
	async today(ctx) {
		let user = ctx.state.user;
		if (user && user.id) {
			const checkinServices = strapi.services.checkin;
			let currentDate = await checkinServices.getTodayDate();
			const entity = await checkinServices.getDateCheck(user.id, currentDate);
			if (entity && entity.id) {
				return ctx.send({
					code: 2,
					msg: '今日已签到'
				});
			}
			// 添加记录
		    const log = {
		    	user: user.id,
		    	customer: user.customer,
		    	professor: user.professor,
		    	check_date: currentDate
		    };
		    const logRet = await strapi.query('checkin').create(log);
		    if (logRet && logRet.id) {
		    	// 签到获取积分
		    	const integralServices = strapi.services.integral;
				await integralServices.setIntergalChange(user.id, 3, 1, '', currentDate);

				// 验证连续签到
				const cntc = await checkinServices.getContinuityCheck(user.id, currentDate);
				if (cntc && cntc.code == 0) {
					if (cntc.data.isFull) {
						const last = cntc.data.last;
						if (last.check_date == currentDate) {
							await integralServices.setIntergalChange(user.id, 4, 1, '', (currentDate+'|'+cntc.data.days));
							await strapi.query('checkin').update({id: logRet.id}, {is_end: true});
						}
					}
				}
		    }
			return ctx.send({
				code: 0,
				msg: '签到成功',
				data: logRet
			});
		}
		return ctx.send({
			code: 1,
			msg: '获取用户信息失败'
		});
	},
	// 视频签到
	async video(ctx) {
		let user = ctx.state.user;
		let { time } = ctx.request.body;
		if (user && user.id) {
			const checkinServices = strapi.services.checkin;
			let currentDate = await checkinServices.getTodayDate();
			// 观看视频时长
			let dayCfg = await strapi.services.dict.findOne({
				type: 'integral_type',
				code: 22
			});
			let isFill = false;
				time = (+time||3);
			const total = (+dayCfg.target||0) * 60;
			let entity = await strapi.query('checkin').findOne({
				user: user.id,
			  	check_date: currentDate,
			  	type: 2 // 视频签到
			});
			if (!entity || !entity.id) {
				// 添加记录
			    entity = {
			    	user: user.id,
			    	customer: user.customer,
			    	professor: user.professor,
			    	check_date: currentDate,
			    	type: 2,
			    	is_end: false,
			    	target: time
			    };
			    if (time > total) {
			    	entity.is_end = true;
			    	isFill = true;
			    }
			} else {
		    	let count = (+entity.target || 0) + time;
		    	entity.target = count;
		    	if (!entity.is_end && count > total) {
		    		entity.is_end = true;
		    		isFill = true;
		    	}
				
		    }
		    let result = {
				code: 0,
				msg: ''
			};
		    if (entity && entity.id) {
		    	entity = await strapi.query('checkin').update({id: entity.id}, {is_end: entity.is_end, target: entity.target});
		    } else {
		    	entity = await strapi.query('checkin').create(entity);
		    }
		    if (isFill) {
		    	// 观看视频时长
				let dayCfg = await strapi.services.dict.findOne({
					type: 'integral_type',
					code: 22
				});
		    	// 签到获取积分
		  		const integralServices = strapi.services.integral;
				const ret = await integralServices.setIntergalChange(user.id, 5, 1, '', currentDate+'|'+dayCfg.target);
				if (ret && ret.code == 0) {
					result.msg = '获得积分+'+ret.data.points
				}
		    }

	    	return ctx.send(result);
		}
		return ctx.send({
			code: 1,
			msg: '获取用户信息失败'
		});
	}
};
