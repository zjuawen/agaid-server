'use strict';

/**
 * Read the documentation (https://strapi.io/documentation/developer-docs/latest/development/backend-customization.html#core-controllers)
 * to customize this controller
 */

module.exports = {
	async findMe(ctx) {
	    const { uid, _start, _limit } = ctx.query;
	    const entities = await strapi.services.collect.find({ user: uid, type_in: [1, 5], _start, _limit, _sort: 'created_at:DESC' });
	    if (entities && entities.length > 0) {
	    	for (let key in entities) {
				let type = entities[key].type
				// let items = []
	    		if (type == 1) {
	    			entities[key].target = await strapi.services.article.findOne({ id: entities[key].target});
	    		} else if (type == 5) {
	    			entities[key].target = await strapi.services.atnews.findOne({ id: entities[key].target});
	    		}
	    		// if (items && items.length > 0) {
	    		// 	entities[key].target = items[0];
	    		// } else {
	    		// 	entities[key].target = null;
	    		// }
	    	}
	    }
	    return entities;
	},
};
