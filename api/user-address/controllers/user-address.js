'use strict';

/**
 * Read the documentation (https://strapi.io/documentation/developer-docs/latest/development/backend-customization.html#core-controllers)
 * to customize this controller
 */

module.exports = {
	// 查找自己的地址
	async find(ctx) {
		const user = ctx.state.user;
		console.log(user)
		const param = { customer: user.customer || 0 };
		try {
			console.log(param)
			const result = await strapi.services['user-address'].find(param);
			console.log(result)
			return result
		} 
		catch (err) {
	    	throw strapi.errors.badRequest(err.message);
		}
	},
};
