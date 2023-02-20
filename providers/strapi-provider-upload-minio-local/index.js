const Minio = require('minio');
const mime = require("mime-types");
const fs = require('fs');
const FfmpegCommand = require('fluent-ffmpeg')

module.exports = {
  init(providerOptions) {
    const { port, useSSL, endPoint, accessKey, secretKey, bucket, host, folder } = providerOptions;
    const MINIO = new Minio.Client({
      endPoint,
      port: +port || 9000,
      useSSL: useSSL === "true",
      accessKey,
      secretKey,
    });
    const getUploadPath = (file) => {
      const pathChunk = file.path ? `${file.path}/` : '';
      const path = folder ? `${folder}/${pathChunk}` : pathChunk;

      return `${path}${file.hash}${file.ext}`;
    };
    const getDeletePath = (file) => {
      const hostPart = (useSSL === 'true' ? 'https://' : 'http://') + `${host}/${bucket}/`;
      const path = file.url.replace(hostPart, '');

      return path;
    };
    return {
      uploadStream(file) {
        return this.upload(file);
      },
      upload(file) {
        return new Promise((resolve, reject) => {
          // upload file to a bucket
          const path = getUploadPath(file);
          const ext = mime.lookup(file.ext);
          const metaData = {
            'Content-Type': ext || 'application/octet-stream',
          }

          MINIO.putObject(
            bucket,
            path,
            file.stream || Buffer.from(file.buffer, 'binary'),
            metaData,
            async (err, _etag) => {
              if (err) {
                return reject(err);
              }

              file.url = path;
              resolve();
              // 视频封面图
              // if (ext.indexOf('video') > -1) {
              //   const retUrl = await MINIO.presignedGetObject(bucket, path);
              //   const localPath = __dirname+'../../../public/uploads/thumb/';
              //   const thumbPath = path.replace(file.ext, '_thumb.png');
              //   const thumbName = 'thumbnail_'+_etag.etag+'.png';
              //   const thumbMeta = {
              //     'Content-Type': 'image/png'
              //   }

              //   FfmpegCommand(retUrl).screenshots({
              //     count: 1,
              //     folder: localPath,
              //     filename: thumbName,
              //     size: '320x?'
              //   }).on("end", async function(stdout, stderr) {
              //     let thumbFile = await fs.createReadStream(`${localPath}${thumbName}`);
              //     await MINIO.putObject(
              //       bucket,
              //       thumbPath,
              //       thumbFile,
              //       thumbMeta
              //     );

              //     file.formats = {
              //       thumbnail: {
              //         mime: 'image/png',
              //         url: thumbPath
              //       }
              //     }

              //     resolve();
              //   })
              // } else {
              //   resolve();
              // }
            }
          );
        });
      },
      delete(file) {
        return new Promise((resolve, reject) => {
          const path = getDeletePath(file);

          MINIO.removeObject(bucket, path, err => {
            if (err) {
              return reject(err);
            }

            resolve();
          });
        });
      },
    };
  },
};
