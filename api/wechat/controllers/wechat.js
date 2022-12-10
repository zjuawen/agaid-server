'use strict';
const fetch = require('node-fetch');
/**
 * Read the documentation (https://strapi.io/documentation/developer-docs/latest/development/backend-customization.html#core-controllers)
 * to customize this controller
 */

module.exports = {

	async checkWords (ctx) {
		let { openid, content } = ctx.request.body;
		if (!openid) {
			throw strapi.errors.badRequest('缺少微信用户信息');
		}
		if (!content) {
			throw strapi.errors.badRequest('缺少内容');
		}
		let token = await strapi.services.wechat.getAccessToken();
		let params = {
			version: 2,
			openid: openid,
			scene: 2,
			content: content
		}
		const url = 'https://api.weixin.qq.com/wxa/msg_sec_check?access_token='+token;
		console.log(openid, content, token, params, url)
		const resp = await fetch(url, {
		    method: 'POST',
		    body: JSON.stringify(params)
		});   
		const res = await resp.json();
		console.log(resp, res);
		return res;
	},
	async checkMedias (ctx) {
		let { openid, medias, type } = ctx.request.body;
		if (!openid) {
			throw strapi.errors.badRequest('缺少微信用户信息');
		}
		if (!medias) {
			throw strapi.errors.badRequest('缺少内容');
		}
		let token = await strapi.services.wechat.getAccessToken();
		let params = {
			media_url: medias,
			media_type: type,
			version: 2,
			openid: openid,
			scene: 2
		}
		const url = 'https://api.weixin.qq.com/wxa/media_check_async?access_token='+token;
		console.log(openid, medias, token, params, url)
		const resp = await fetch(url, {
		    method: 'POST',
		    body: JSON.stringify(params)
		});   
		const res = await resp.json();
		console.log(resp, res);
		return res;
	}
};
