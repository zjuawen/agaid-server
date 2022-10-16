module.exports = ({ env }) => ({
  upload: {
    provider: 'minio-ce',
    providerOptions: {
        accessKey: env('MINIO_ACCESS_KEY', 'minioadmin'),
        secretKey: env('MINIO_SECRET_KEY', 'minioadmin'),
        bucket: env('MINIO_BUCKET', 'public'),
        endpointSSL: env('MINIO_USE_SSL', 'false'),
        endPoint: env('MINIO_ENDPOINT', 'microripples.cn'),
        port: env('MINIO_PORT', '19999'),
        host: env('MINIO_HOST', 'microripples.cn:19999'),
        hostSSL: env('MINIO_USE_SSL', 'false'),
        folder: env('MINIO_FOLDER', 'agaid'),
    },
  },
});