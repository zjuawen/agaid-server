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
    const entity = await strapi.services.article.findOne({ id, _publicationState: 'preview' });
    return sanitizeEntity(entity, { model: strapi.models.article });
  },
  /**
   * Retrieve a record.
   *
   * @return {Object}
   */
  async browse(ctx) {
    const { id } = ctx.params;
    const model = 'application::article.article'

    const entity = await strapi.services.article.findOne({ id, _publicationState: 'preview' });
    if (!entity['id']) {
      throw strapi.errors.badRequest('fail');
    }

    const params = { id: entity.id };
    const data = { views: ((+entity.view_count||0) + 1) };

    return strapi.entityService.update({ params, data }, { model });
  },
  /**
   * Retrieve a record.
   *
   * @return {Object}
   */
  async doup(ctx) {
    const { id } = ctx.params;
    const model = 'application::article.article'

    const entity = await strapi.services.article.findOne({ id, _publicationState: 'preview' });
    if (!entity['id']) {
      throw strapi.errors.badRequest('fail');
    }

    const params = { id: entity.id };
    const data = { views: ((+entity.up_count||0) + 1) };

    return strapi.entityService.update({ params, data }, { model });
  }
};
