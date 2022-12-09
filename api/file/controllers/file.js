const Minio = require('minio');
const mime = require("mime-types");
const http = require('http')
const fs = require('fs');
const _ = require('lodash');
const FfmpegCommand = require('fluent-ffmpeg')
const { sanitizeEntity, webhook: webhookUtils, } = require('strapi-utils');

const { MEDIA_UPDATE, MEDIA_CREATE, MEDIA_DELETE } = webhookUtils.webhookEvents;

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
    console.log(ret);

    ctx.response.redirect(ret);
    // return ret;
  },
  async uploadThumb(ctx) {

    const params = ctx.request.body;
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
    const path = file.url;
    const retUrl = await MINIO.presignedGetObject(bucket, path);

    const localPath = __dirname+'../../../../public/uploads/thumb/';
    const thumbPath = path.replace(file.ext, '_thumb.png');
    const thumbName = file.name.replace(file.ext, '_thumb.png');
    const thumbMeta = {
      'Content-Type': 'image/png'
    }
    return new Promise((resolve, reject) => {
      FfmpegCommand(retUrl).screenshots({
        count: 1,
        folder: localPath,
        filename: thumbName,
        size: '320x?'
      }).on("end", async function(stdout, stderr) {
          let thumbFile = await fs.createReadStream(`${localPath}${thumbName}`);
          // const states = fs.statSync(`${localPath}${thumbName}`);   
          // console.log(states);
          await MINIO.putObject(
            bucket,
            thumbPath,
            thumbFile,
            thumbMeta,
            (err, _etag) => {
              console.log('_etag', _etag)
            }
          );

          fileData = {
            ext: '.png',
            mine: 'image/png',
            name: thumbName,
            hash: file.hash + '_thumb',
            url: thumbPath,
            size: 0,
            alternativeText: file.alternativeText,
            caption: file.caption,
            provider: file.provider,
            created_at: new Date(),
            updated_at: new Date(),
          }

          const res = await strapi.query('file', 'upload').create(fileData);
          resolve(res);
      })
    });
  }
};
