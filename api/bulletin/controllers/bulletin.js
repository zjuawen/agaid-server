const strapiUtils = require('strapi-utils');
const { sanitizeEntity } = require('strapi-utils');
const { PUBLISHED_AT_ATTRIBUTE, CREATED_BY_ATTRIBUTE } = strapiUtils.contentTypes.constants;

const getService = name => {
  return prop(`content-manager.services.${name}`, strapi.plugins);
};

/**
 * Read the documentation (https://strapi.io/documentation/developer-docs/latest/development/backend-customization.html#core-controllers)
 * to customize this controller
 */

module.exports = {

  /**
   * Retrieve a record.
   *
   * @return {Object}
   */
	async findOne(ctx) {
		const { id } = ctx.params;
		const entity = await strapi.services.bulletin.findOne({ id, _publicationState: 'preview' });
		return sanitizeEntity(entity, { model: strapi.models.bulletin });
	},
  	/**
  	 * Retrieve a record.
   	 *
   	 * @return {Object}
   	 */
	async browse(ctx) {
		const { id } = ctx.params;
		const model = 'application::bulletin.bulletin'

		const entity = await strapi.services.bulletin.findOne({ id, _publicationState: 'preview' });
		if (!entity['id']) {
		  throw strapi.errors.badRequest('fail');
		}

		const params = { id: entity.id };
		const data = { views: ((+entity.views||0) + 1) };

		return strapi.entityService.update({ params, data }, { model });
	},
	/**
   * Retrieve a record.
   *
   * @return {Object}
   */
	async publish(ctx) {
		const { id } = ctx.params;
		const model = 'application::bulletin.bulletin'

		const entity = await strapi.services.bulletin.findOne({ id, _publicationState: 'preview' });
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
		const model = 'application::bulletin.bulletin'

		const entity = await strapi.services.bulletin.findOne({ id, _publicationState: 'preview' });

		if (!entity[PUBLISHED_AT_ATTRIBUTE]) {
		  throw strapi.errors.badRequest('already.draft');
		}

		const params = { id: entity.id };
		const data = { [PUBLISHED_AT_ATTRIBUTE]: null };

		return strapi.entityService.update({ params, data }, { model });
	}
};
