'use strict';

/**
 * Read the documentation (https://strapi.io/documentation/developer-docs/latest/development/backend-customization.html#core-controllers)
 * to customize this controller
 */

module.exports = {

	async add(ctx) {
		let user = ctx.state.user;
		const { userId, type, action, desc, target } = ctx.request.body;
		if (!userId || !type || !action) {
			return {
				code: 2,
				msg: '操作失败：缺少必要参数'
			};
		}
		const integralServices = strapi.services.integral;

		const ret = await integralServices.setIntergalChange(userId, type, action, desc, target);

		return ret;
	},
	async reduce(ctx) {
		let user = ctx.state.user;
		const { userId, type, desc, target } = ctx.request.body;
		if (!userId || !type || !target) {
			return {
				code: 2,
				msg: '操作失败：缺少必要参数'
			};
		}
		const integralServices = strapi.services.integral;

		const ret = await integralServices.setExchangeReduce(userId, type, desc, target);

		return ret;
	},
};
