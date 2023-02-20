const strapiUtils = require('strapi-utils');
const { sanitizeEntity } = require('strapi-utils');
const { PUBLISHED_AT_ATTRIBUTE, CREATED_BY_ATTRIBUTE } = strapiUtils.contentTypes.constants;

const getService = name => {
  return prop(`content-manager.services.${name}`, strapi.plugins);
};

module.exports = {
  /**
   * Retrieve a record.
   *
   * @return {Object}
   */
  async findOne(ctx) {
    const { id } = ctx.params;
    const user = ctx.state.user;
    const entity = await strapi.services.exchangegoods.findOne({ id, _publicationState: 'preview' });
    if (entity) {
    	entity.leftTime = 0;
    	entity.isSign = false;
    	let status = 0;
    	let now = new Date();
    	let startTime = new Date(entity.start_time);
    	let endTime = new Date(entity.end_time);
    	if(now < startTime) {
    		status = 1; // 未开始
    	} else if (now > endTime) {
    		status = 3; // 已结束
    	} else if (now >= startTime && now <= endTime) {
    		status = 2; // 进行中
    		entity.leftTime = endTime.getTime() - now.getTime();
    	}
    	entity.status = status;
    	if (entity.type == 2 && user) {
    		const signItem = await strapi.services.sign.findOne({ user: user.id, type: 2, goods: entity.id });
    		if (signItem && signItem.id) {
    			entity.isSign = true;
    		}
    	} else if (user) {
    		const order = await strapi.services.exchangeorder.findOne({ user: user.id, goods: entity.id });
    		if (order && order.id) {
    			entity.isSign = true;
    		}
    	}
    }
    return sanitizeEntity(entity, { model: strapi.models.exchangegoods });
  },
  /**
   * Retrieve a record.
   *
   * @return {Object}
   */
  async publish(ctx) {
    const { id } = ctx.params;
    const model = 'application::exchangegoods.exchangegoods'

    const entity = await strapi.services.exchangegoods.findOne({ id, _publicationState: 'preview' });

    if (entity[PUBLISHED_AT_ATTRIBUTE]) {
      throw strapi.errors.badRequest('already.published');
    }

    // validate the entity is valid for publication
    await strapi.entityValidator.validateEntityCreation(strapi.getModel(model), entity);

    const params = { id: entity.id };
    const data = { [PUBLISHED_AT_ATTRIBUTE]: new Date() };

    return strapi.entityService.update({ params, data }, { model });
  },
  /**
   * Retrieve a record.
   *
   * @return {Object}
   */
  async unpublish(ctx) {
    const { id } = ctx.params;
    const model = 'application::exchangegoods.exchangegoods'

    const entity = await strapi.services.exchangegoods.findOne({ id, _publicationState: 'preview' });

    if (!entity[PUBLISHED_AT_ATTRIBUTE]) {
      throw strapi.errors.badRequest('already.draft');
    }

    const params = { id: entity.id };
    const data = { [PUBLISHED_AT_ATTRIBUTE]: null };

    return strapi.entityService.update({ params, data }, { model });
  },
  /**
   * Retrieve a record.
   * 兑换
   * @return {Object}
   */
  async exchange(ctx) {
    const { id, action, userId } = ctx.request.body;
    const entity = await strapi.services.exchangegoods.findOne({ id: id, _publicationState: 'preview' });
    if (entity && userId) {
    	let hasExchange = false;
    	if (action > 0) {
    		let now = new Date();
	    	let startTime = new Date(entity.start_time);
	    	let endTime = new Date(entity.end_time);
	    	if(now < startTime || now > endTime) {
	    		return {
	    			code: 1,
	    			msg: '当前不在活动时间内'
	    		};
	    	}

	    	if ((+entity.number||0) <= 0) {
	    		return {
	    			code: 1,
	    			msg: '物品剩余数量不足'
	    		};
	    	}

	    	if (entity.type == 1) {
	    		
	    	} else if (entity.type == 2) {
	    		const signItem = await strapi.services.sign.findOne({ user: userId, type: 2, goods: entity.id });
	    		if (signItem && signItem.id) {
	    			hasExchange = true;
	    		}
	    	}
    	}
    	
    	if (!hasExchange) {
    		let desc = (action<0?'取消':'')+'积分兑换-'+(entity.type==1?'物品':'报名');
    		const integralServices = strapi.services.integral;
			await integralServices.setExchangeReduce(userId, 8, action, desc, entity.id);

			const model = 'application::exchangegoods.exchangegoods'
		    const params = { id: entity.id };
		    const data = { number: (entity.number - 1 * (action>0?1:-1)) };
		    const ret = await strapi.entityService.update({ params, data }, { model });

		    return {
		    	code: 0,
		    	msg: '操作成功',
		    	data: ret
		    };
    	} else {
    		return {
    			code: 1,
    			msg: '已兑换过该物品'
    		};
    	}
    } else {
		return {
			code: 1,
			msg: '未找到该物品'
		};
	}
  },
  /**
   * Retrieve a record.
   * 兑换-订单
   * @return {Object}
   */
  async done(ctx) {
	const user = ctx.state.user;
    const submitData = ctx.request.body;
    const entity = await strapi.services.exchangegoods.findOne({ id: submitData.goods, _publicationState: 'preview' });
    if (entity && user) {
    	let hasExchange = false;
		let now = new Date();
    	let startTime = new Date(entity.start_time);
    	let endTime = new Date(entity.end_time);
    	if(now < startTime || now > endTime) {
    		return {
    			code: 1,
    			msg: '当前不在活动时间内'
    		};
    	}

    	if ((+entity.number||0) <= 0) {
    		return {
    			code: 1,
    			msg: '物品剩余数量不足'
    		};
    	}

    	hasOrder = await strapi.services.exchangeorder.findOne({ goods: submitData.goods, user: user.id });
    	if (hasOrder && hasOrder.id) {
    		hasExchange = true;
    	}
    	if (!hasExchange) {
    		// 加入订单
    		let orderData = {
    			goods: entity.id,
    			number: 1,
    			user: user.id,
    			customer: user.customer,
    			professor: user.professor,
    			shipping_status: 1,
    			order_status: 1,
    			integral: entity.integral,
    			username: submitData['name'],
    			phone: submitData['phone'],
    			region: submitData['region'],
    			address: submitData['address']
    		};
		    const order = await strapi.query('exchangeorder').create(orderData);
		    // 变更积分
    		let desc = '积分兑换-物品';
    		const integralServices = strapi.services.integral;
			await integralServices.setExchangeReduce(user.id, 8, 1, desc, entity.id);

			const model = 'application::exchangegoods.exchangegoods'
		    const params = { id: entity.id };
		    const data = { number: (entity.number - 1) };
		    const ret = await strapi.entityService.update({ params, data }, { model });
		    if (submitData.is_save) {
		    	let adrr = {
		    		name: submitData.name,
		    		phone: submitData.phone,
		    		customer: user.customer,
		    		region: submitData.region,
		    		address: submitData.address
		    	};
		    	let address = await strapi.query('user-address').create(adrr);
		    }
		    return {
		    	code: 0,
		    	msg: '操作成功',
		    	data: ret,
		    	order: order
		    };
    	} else {
    		return {
    			code: 1,
    			msg: '已兑换过该物品'
    		};
    	}
    } else {
		return {
			code: 1,
			msg: '未找到该物品'
		};
	}
  },
};
