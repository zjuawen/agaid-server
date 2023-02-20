'use strict';
const { sanitizeEntity } = require('strapi-utils');
const formatError = error => [{ id: error.id, message: error.message }];
const errorObj = { id: '', message: '' };
/**
 * Read the documentation (https://strapi.io/documentation/developer-docs/latest/development/backend-customization.html#core-services)
 * to customize this service
 */

module.exports = {
	// 注册customer用户
	async doRegisterCustomer(openid) {
		const customerForm = { openid: openid };
		try {
			const customer = await strapi.query('customer').create(customerForm);
			if (customer) {
				const sanitizedCustomer = sanitizeEntity(customer, {
			    	model: strapi.query('customer').model,
			  	});
				return sanitizedCustomer;
			} else {
	    		throw strapi.errors.badRequest('创建用户失败');
			}
		} 
		catch (err) {
	    	throw strapi.errors.badRequest(err.message);
		}
	},
	// 注册users-permissions用户
	async doRegisterUser(customer) {
		const pluginStore = await strapi.store({
		  	environment: '',
		  	type: 'plugin',
		  	name: 'users-permissions',
		});

		const role = await strapi.query('role', 'users-permissions').findOne({ type: 'customer' }, []);
		if (!role) {
			throw strapi.errors.badRequest('获取角色信息失败');
		}

		const userForm = {};
		userForm.role = role.id;
		userForm.username = customer.openid;
		userForm.email = customer.openid + '@test.com';
		userForm.password = customer.openid;
		userForm.confirmed = true;
		userForm.customer = customer.id;
		userForm.supper = 0;

		try {
		  	const user = await strapi.query('user', 'users-permissions').create(userForm);
		  	const sanitizedUser = sanitizeEntity(user, {
		    	model: strapi.query('user', 'users-permissions').model,
		  	});

		  	// 注册获得积分
		  	const integralServices = strapi.services.integral;
			await integralServices.setIntergalChange(user.id, 1, 1, '');

		  	return sanitizedUser;
		} 
		catch (err) {
			throw strapi.errors.badRequest(err.message);
		}
	}
};
