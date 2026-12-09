import { getCollection } from 'astro:content';

export async function GET() {
  const posts = (await getCollection('blog', ({ data }) => !data.draft))
    .sort((a, b) => b.data.date.valueOf() - a.data.date.valueOf());

  const payload = posts.map((p) => {
    const d = p.data.date;
    const date = `${d.getFullYear()}.${String(d.getMonth() + 1).padStart(2, '0')}.${String(d.getDate()).padStart(2, '0')}`;
    return {
      id: p.id,
      title: p.data.title,
      subtitle: p.data.subtitle ?? '',
      tag: p.data.tag,
      excerpt: p.data.excerpt ?? '',
      date,
      body: (p.body ?? '').slice(0, 1200),
    };
  });

  return new Response(JSON.stringify(payload), {
    headers: { 'Content-Type': 'application/json; charset=utf-8' },
  });
}
