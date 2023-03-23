module.exports = ({ env }) => ({
  defaultConnection: 'default',
  connections: {
    default: {
      connector: 'bookshelf',
      settings: {
        client: 'mysql',
        timezone: 'Asia/Shanghai',
        host: env('DATABASE_HOST', '127.0.0.1'),
        port: env.int('DATABASE_PORT', 3306),
        // database: env('DATABASE_NAME', 'thfp'),
        // username: env('DATABASE_USERNAME', 'root'),
        // password: env('DATABASE_PASSWORD', ''),
        database: env('DATABASE_NAME', 'agaid'),
        username: env('DATABASE_USERNAME', 'agaid'),
        password: env('DATABASE_PASSWORD', 'agaid'),
        ssl: env.bool('DATABASE_SSL', false),
      },
      options: {}
    },
  },
});
