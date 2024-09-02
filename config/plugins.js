module.exports = ({ env }) => ({
  upload: {
    provider: 'minio-local',
    providerOptions: {
        accessKey: env('MINIO_ACCESS_KEY', 'minioadmin'),
        secretKey: env('MINIO_SECRET_KEY', 'minioadmin'),
        bucket: env('MINIO_BUCKET', 'public'),
        endpointSSL: env('MINIO_USE_SSL', 'true'),
        endPoint: env('MINIO_ENDPOINT', 'oss.microripples.cn'),
        port: env('MINIO_PORT', '19999'),
        host: env('MINIO_HOST', 'oss.microripples.cn'),
        hostSSL: env('MINIO_USE_SSL', 'true'),
        useSSL: env('MINIO_USE_SSL', 'true'),
        folder: env('MINIO_FOLDER', 'agaid'),
    },
  },
        graphql: {
                endpoint: '/DISABLED',
                shadowCRUD: true,
                playgroundAlways: false,
                depthLimit: 7,
                amountLimit: 100,
                apolloServer: {
                        tracing: false,
                },
        },

});
