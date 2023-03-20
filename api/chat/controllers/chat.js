'use strict';

/**
 * Read the documentation (https://strapi.io/documentation/developer-docs/latest/development/backend-customization.html#core-controllers)
 * to customize this controller
 */

module.exports = {
	async professor(ctx) {
		const { id } = ctx.params;
		const { _start, _limit } = ctx.query;
  	const knex = strapi.connections.default;
  	const entity = await knex
        .select()
        .max('id as maxId')
        .column(['id', 'customer', 'professor'])
        .from('chats')
        .where('professor','=', id)
        .limit(_limit)
        .offset(_start)
        .groupBy('customer')
        .orderBy([{column: 'maxId', order: 'desc'}]);
      
    if (entity && entity.length > 0) {
    	let ids = [];
    	entity.forEach(v => {
    		ids.push(v.maxId);
    	});
    	let entities = await strapi.services.chat.find({ id_in: ids, _sort: 'created_at:DESC' });
    	return entities;
    } else {
    	return [];
    }
	},
  async hasnews(ctx) {
    const { id } = ctx.params;
    const entity = await strapi.services.chat.findOne({ professor: id, read: 0});
    return {code: 0, msg: '', data: entity};
  },
  async doread(ctx) {
    const { professor, customer } = ctx.request.body;

    const model = 'application::chat.chat'

    const params = { professor: professor, customer: customer, read: false };
    const data = { read: true };

    const ret = await strapi.services.chat.findOne(params);
    if (ret && ret.id) {
      await strapi.query('chat').update(params, data);
    }
    
    return {code: 0, msg: ''};
  }
};
