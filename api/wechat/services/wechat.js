'use strict';
const WechatAPI = require('co-wechat-api');
let wxappApi = new WechatAPI('wxe89bc122e9ccd65b', '94d2629c62b4a2f45cc864d574bc15f9');

/**
 * Read the documentation (https://strapi.io/documentation/developer-docs/latest/development/backend-customization.html#core-services)
 * to customize this service
 */

module.exports = {
	async getOpenid (code) {
	    let userLogin = await wxappApi.code2Session(code);
	    return userLogin;
	},
	async getUserInfo (openid) {
		let userInfo = await wxappApi.getUser(openid);
	    return userInfo;
	}
};
