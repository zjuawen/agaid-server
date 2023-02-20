'use strict';
const _ = require('lodash');
const formatError = error => [{ id: error.id, message: error.message }];

/**
 * Read the documentation (https://strapi.io/documentation/developer-docs/latest/development/backend-customization.html#core-controllers)
 * to customize this controller
 */
module.exports = {
	async login(ctx) {
		const params = {
		  	..._.omit(ctx.request.body, ['confirmed', 'confirmationToken', 'resetPasswordToken']),
		  	provider: 'local',
		};
		console.log('【login logs】 code:', params.code);
		if (!params.code) {
			throw strapi.errors.badRequest('获取微信用户信息失败:CODE');
		}
		const code = params.code;
		const wxuser = await strapi.services.wechat.getOpenid(code);
		const openid = wxuser.openid;
		console.log('【login logs】 openid:', openid);
		if (!openid) {
			throw strapi.errors.badRequest('获取微信用户信息失败:OPENID');
		}

		const customerServices = strapi.services.customer;
		let user = {};
		let customer = await customerServices.findOne({ openid: openid });
		if (customer && customer.id) {
			user = await strapi.query('user', 'users-permissions').findOne({
			  	customer: customer.id
			});
			if (!user || !user.id) {
				user = await customerServices.doRegisterUser(customer);
			}
		} else {
			customer = await customerServices.doRegisterCustomer(openid);
			if (customer) {
				user = await customerServices.doRegisterUser(customer);
				if (!user || !user.id) {
					throw strapi.errors.badRequest('获取微信用户信息失败:CREATEUSER');
				}
			} else {
				throw strapi.errors.badRequest('获取微信用户信息失败:CREATECUSTOMER');
			}
		}
		let config = await strapi.services.config.find();
		let collects = await strapi.services.collect.find({ user: user.id });
		let todayCheckin = await strapi.services.checkin.getCheckInfo(user.id);
		const jwt = strapi.plugins['users-permissions'].services.jwt.issue(_.pick(user, ['id']));
		return ctx.send({
			code: 0,
		    jwt,
		    config,
		    user: user,
		    collects: collects,
		    checkin: todayCheckin
		});
	},
};
