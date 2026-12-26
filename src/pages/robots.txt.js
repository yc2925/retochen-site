export function GET({ site }) {
  const launched = import.meta.env.PUBLIC_LAUNCHED === 'true';
  const body = launched
    ? `User-agent: *\nAllow: /\n\nSitemap: ${new URL('sitemap-index.xml', site)}\n`
    : 'User-agent: *\nDisallow: /\n';
  return new Response(body, { headers: { 'Content-Type': 'text/plain' } });
}
