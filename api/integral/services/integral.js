'use strict';
const { sanitizeEntity } = require('strapi-utils');
const formatError = error => [{ id: error.id, message: error.message }];
const errorObj = { id: '', message: '' };
/**
 * Read the documentation (https://strapi.io/documentation/developer-docs/latest/development/backend-customization.html#core-services)
 * to customize this service
 */

module.exports = {
	// 积分变动
	async setIntergalChange(userId, type, action, desc, target) {
		try {
			const cfg = await strapi.query('dict').findOne({
			  	type: 'integral_type',
			  	code: type
			});
			if (cfg) {
				const points = parseInt(cfg['target']) || 0;
				if (points > 0) {
				    const entity = await strapi.query('user', 'users-permissions').findOne({
					  	id: userId
					});
					let _points = (+points||0);
					if ((+action||1) < 0) {
						_points = -1 * _points;
					}
					// 更新积分
				    const model = 'plugins::users-permissions.user'
				    const params = { id: userId };
				    const data = { points: ((+entity.points||0) + _points) };
				    const ret = await strapi.entityService.update({ params, data }, { model });
				    // 添加记录
				    const log = {
				    	user: userId,
				    	points: _points,
				    	type: type,
				    	desc: (desc || cfg['remark']),
				    	// customer: '',
				    	// professor: '',
				    	target: (target || ''),
				    	is_return: 0,
				    	is_delete: 0

				    };
				    if (entity['customer'] && entity['customer']['id']) {
				    	log['customer'] = entity['customer']['id'];
				    }
				    if (entity['professor'] && entity['professor']['id']) {
				    	log['professor'] = entity['professor']['id'];
				    }
				    const logRet = await strapi.query('integral').create(log);
				    
				    return {
						code: 0,
						msg: '操作成功',
						data: logRet
					};
				} else {
					return {
						code: 1,
						msg: '积分配置错误'
					};
				}
			} else {
				return {
					code: 1,
					msg: '积分类型不正确'
				};
			}
		} 
		catch (err) {
	    	throw strapi.errors.badRequest(err.message);
		}
	},
	// 积分兑换减少
	async setExchangeReduce(userId, type, action, desc, target) {
		try {
			const goods = await strapi.services.exchangegoods.findOne({ id: target, _publicationState: 'preview' });
			if (goods) {
				const cfg = await strapi.query('dict').findOne({
				  	type: 'integral_type',
				  	code: type
				});
				const points = parseInt(goods['integral']) || 0;
				if (points > 0) {
				    const entity = await strapi.query('user', 'users-permissions').findOne({
					  	id: userId
					});
					let _points = (action>0?-1:1) * (+points||0);
					
					// 更新积分
				    const model = 'plugins::users-permissions.user'
				    const params = { id: userId };
				    const data = { points: ((+entity.points||0) + _points) };
				    const ret = await strapi.entityService.update({ params, data }, { model });
				    // 添加记录
				    const log = {
				    	user: userId,
				    	points: _points,
				    	type: 8,
				    	desc: (desc || cfg['remark']),
				    	customer: '',
				    	professor: '',
				    	target: (target || ''),
				    	is_return: 0,
				    	is_delete: 0
				    };
				    if (entity['customer'] && entity['customer']['id']) {
				    	log['customer'] = entity['customer']['id'];
				    } else {
				    	delete log['customer']
				    }
				    if (entity['professor'] && entity['professor']['id']) {
				    	log['professor'] = entity['professor']['id'];
				    } else {
				    	delete log['professor']
				    }
				    const logRet = await strapi.query('integral').create(log);
				    
				    return {
						code: 0,
						msg: '操作成功',
						data: logRet
					};
				} else {
					return {
						code: 0,
						msg: '操作成功'
					};
				}
			} else {
				return {
					code: 1,
					msg: '获取物品信息失败'
				};
			}
		} 
		catch (err) {
	    	throw strapi.errors.badRequest(err.message);
		}
	}
};
