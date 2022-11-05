'use strict';

/**
 * Read the documentation (https://strapi.io/documentation/developer-docs/latest/development/backend-customization.html#core-controllers)
 * to customize this controller
 */

module.exports = {
	async findByCollect(ctx) {
    	const { uid, state, _start, _limit } = ctx.query;
    	if (!uid) {
    		return []
    	} else {
    		let collectIds = await strapi.services.collect.find({ type: 2, user: uid,  _sort: 'created_at:desc' });
    		if (collectIds && collectIds.length > 0) {
    			let cids = collectIds.map(v => { return v.target });
    			// console.log('【professor logs】 cids:', cids);
    			let result = await strapi.services.professor.find({id_in: cids, state: state});
				return result;
    		} else {
    			return []
    		}
		}
	}
};
