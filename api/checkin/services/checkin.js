'use strict';

/**
 * Read the documentation (https://strapi.io/documentation/developer-docs/latest/development/backend-customization.html#core-services)
 * to customize this service
 */

module.exports = {
	// 获取日期
	async getTodayDate(mday=0) {
		let now = new Date();
		if (mday != 0) {
			now.setDate(now.getDate() + mday);
		}
		let year = now.getFullYear();
		let month = (now.getMonth()+1);
		let day = now.getDate();
			month = `0${month}`.slice(-2);
			day = `0${day}`.slice(-2);

		let currentDate = year + '-' + month + '-' + day;

		return currentDate;
	},
	async getCheckInfo(userId) {
		let ret = {
			today: null,
			isFull: false,
			days: 0,
			last: null,
			records: [],
			hasContinuity: true
		};
		const today = await this.getDateCheck(userId);
		ret.today = today;
		const logret = await this.getContinuityCheck(userId);
		if (logret.code == 0) {
			ret.hasContinuity = true
			ret.isFull = logret.data.isFull
			ret.days = logret.data.days
			ret.last = logret.data.last
			ret.records = logret.data.list
		}

		return ret;
	},
	// 是否签到
	async getDateCheck(userId, date = '') {
		if (!date) {
			date = await this.getTodayDate();
		}
		const entity = await strapi.query('checkin').findOne({
		  	user: userId,
		  	check_date: date,
		  	type: 1 // 签到
		});

		return entity;
	},
	// 连续签到
	async getContinuityCheck(userId, date = '') {
		const currentDate = await this.getTodayDate();
		if (!date) {
			date = currentDate;
		}
		// 连续签到类型
		let typeCfg = await strapi.services.dict.findOne({
			type: 'integral_type',
			code: 4
		});
		// 连续签到天数
		let dayCfg = await strapi.services.dict.findOne({
			type: 'integral_type',
			code: 21
		});
		if (!typeCfg || !dayCfg) {
			return {
				code: 1,
				msg: '未配置连续签到'
			};
		}
		const days = (+dayCfg.target||0);
		// 是否需要连续
		const withContinue = (+dayCfg.remark||1) == 1 ? true : false;
		if (days <= 0) {
			if (!typeCfg || !dayCfg) {
				return {
					code: 1,
					msg: '未配置连续签到天数'
				};
			}
		}
		const logs = await strapi.query('checkin').find({
		  	user: userId,
		  	check_date_lte: date,
		  	type: 1,
		  	_start: 0, 
		  	_limit: (days+1), 
		  	_sort: 'check_date:DESC'
		});
		let records = [];
		let recordDays = [];
		let isEnd = false;
		if (logs && logs.length > 0) {
			logs.forEach((val, key) => {
				if (!isEnd) {
					if (val.is_end && key > 0) {
						isEnd = true;
					} else {
						records.push(val);
						recordDays.push(val.check_date);
					}
				}
			})
		}
		if (records.length > 0 && withContinue) {
			let prevDate = await this.getTodayDate(-1);
			if (records[0].check_date != currentDate && records[0].check_date != prevDate) {
				records = [];
			} else {
				let isContinue = this.continueDays(recordDays);
				if (isContinue.code != 0) {
					let cidx = records.findIndex(v => {return v.check_date == isContinue.data})
					if (cidx > -1) {
						records = records.slice(0, (cidx));
					} else {
						records = [];
					}
				}
			}
		}
		let ret = {
			code: 0,
			msg: '',
			data: {
				isFull: false,
				days: days,
				last: records.length>0?records[0]:null,
				list: records

			}
		};
		if (records.length >= days) {
			ret.data.isFull = true;
		}
		return ret;
	},
	continueDays(arr_days) {
		// 先排序，然后转时间戳
		let days = arr_days.sort().map((d, i) => {
			let dt = new Date(d)
			dt.setDate(dt.getDate() + 4 - i) // 处理为相同日期

			// 抹去 时 分 秒 毫秒
			dt.setHours(0)
			dt.setMinutes(0)
			dt.setSeconds(0)
			dt.setMilliseconds(0)

			return {
				source: d,
				date: +dt
			}
		}).sort(function(a, b) {
			return new Date(b.source) - new Date(a.source);
		});
		let ret = {
			code: 0,
			data: 0
		};

		for (var i=0;i<days.length;i++) {
			if (days[0].date !== days[i].date) {
				ret = {
					code: 1,
					data: days[i].source
				};
				break;
			}
		}

		return ret
	}
};
