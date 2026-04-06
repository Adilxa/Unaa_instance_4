import createNextIntlPlugin from 'next-intl/plugin';

const withNextIntl = createNextIntlPlugin('./plugins/i18n/request.ts');

/** @type {import('next').NextConfig} */
const nextConfig = {
  // Включаем standalone режим для Docker оптимизации
  output: 'standalone',
};

export default withNextIntl(nextConfig);
