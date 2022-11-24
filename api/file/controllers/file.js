const Minio = require('minio');
const mime = require("mime-types");
const http = require('http')
const { sanitizeEntity } = require('strapi-utils');

module.exports = {
  /**
   * Retrieve a file.
   * Params: id|fileId
   * @return fileStream
   */
  async findOne(ctx) {

    const { params } = ctx;
    if (!params.id) {
        return ctx.notFound('file.notFound');
    }
    const file = await strapi.plugins.upload.services.upload.fetch({ id: params.id });
    if (!file) {
        return ctx.notFound('file.notFound');
    }

    const uploadConfig = strapi.config.get(
        'plugins.upload.providerOptions',
        strapi.config.paths.static
    );

    const MINIO = new Minio.Client({
        endPoint: uploadConfig.endPoint,
        port: +uploadConfig.port,
        useSSL: (uploadConfig.endpointSSL === 'true'),
        accessKey: uploadConfig.accessKey,
        secretKey: uploadConfig.secretKey
    });

    const bucket = uploadConfig.bucket;
    const fileName = file.url;
    const ret = await MINIO.presignedGetObject(bucket, fileName);
    // console.log(ret);

    ctx.response.redirect(ret);
    // return ret;
  }
};
