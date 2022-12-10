'use strict';
const WechatAPI = require('co-wechat-api');
let wxappApi = new WechatAPI('wx431d27fb79c87c91', '8593962aedd91860537990269cc111e1');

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
	},
	async getAccessToken () {
		let token = await wxappApi.getAccessToken();
		return token.accessToken;
	}
};
