'use strict';

/**
 * Read the documentation (https://strapi.io/documentation/developer-docs/latest/development/backend-customization.html#core-controllers)
 * to customize this controller
 */

module.exports = {
  /**
   * Retrieve a record.
   *
   * @return [Array]
   */

	async findMe(ctx) {
		let user = ctx.state.user;
		if (user && user.supper) {
			let result = await strapi.services['sys-menu'].find({type_in: [0, 1, 2], _sort: 'orderNum:ASC'});
			return result;
		} else {
			let result = await strapi.services['sys-role'].findOne({id: user.menuRole});
	    if (result && result.menus) {
	    	result.menus = result.menus.sort(function(a, b) { return a.orderNum - b.orderNum });
	    	return result.menus;
	    } else {
	    	return [];
	    }
		}
	},
};
