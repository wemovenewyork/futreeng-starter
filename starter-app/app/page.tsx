export default function HomePage() {
  return (
    <main className="min-h-screen">
      <section className="container mx-auto px-6 py-32 md:px-12">
        <h1 className="font-display text-5xl font-bold tracking-tight md:text-7xl">
          {`{{CLIENT_NAME}}`}
        </h1>
        <p className="mt-6 max-w-2xl text-lg text-ink-muted">
          Replace this placeholder with the real hero copy. The brand audit lives in{" "}
          <code className="rounded bg-surface px-1.5 py-0.5">_shared/brand/BRAND_AUDIT.md</code>.
        </p>
      </section>
    </main>
  );
}
