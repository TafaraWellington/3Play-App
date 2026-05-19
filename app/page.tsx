import Link from "next/link"
import { Heart, Users, Sparkles } from "lucide-react"

export default function Home() {
  return (
    <div className="flex flex-col min-h-screen relative overflow-hidden">
    {/* Decorative background gradients */}
    <div className="absolute top-0 -left-1/4 w-[150vw] h-[100vh] bg-gradient-to-br from-[var(--color-primary)]/10 via-[var(--color-secondary)]/5 to-transparent rounded-full blur-3xl pointer-events-none -z-10" />

    {/* Header */}
    <header className="w-full max-w-7xl mx-auto px-6 py-6 flex items-center justify-between z-10">
      <div className="text-2xl font-bold tracking-tighter">
        3<span className="text-gradient">play</span>
      </div>
      <nav className="flex items-center gap-6 text-sm font-medium">
        <Link href="/login" className="hover:text-[var(--color-primary)] transition-colors">
          Log In
        </Link>
        <Link
          href="/onboarding"
          className="glass px-5 py-2 rounded-full hover:bg-white/10 transition-colors"
        >
          Join the Club
        </Link>
      </nav>
    </header>

    {/* Hero Section */}
    <main className="flex-1 flex flex-col items-center justify-center px-6 text-center z-10 pt-16 pb-24">
      <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full border border-white/10 bg-white/5 text-xs font-medium text-[var(--color-muted)] mb-8">
        <Sparkles className="w-3 h-3 text-[var(--color-accent)]" />
        <span>The Premier Dating Club for Modern Relationships in SA</span>
      </div>

      <h1 className="text-5xl md:text-7xl font-bold tracking-tight mb-6 max-w-4xl">
        Experience love without <br />
        <span className="text-gradient">boundaries.</span>
      </h1>

      <p className="text-lg md:text-xl text-[var(--color-muted)] max-w-2xl mb-12 leading-relaxed">
        Whether you're a couple looking to expand your horizons or a single seeking polyamorous connections, 3play connects you with like-minded individuals in South Africa.
      </p>

      <div className="flex flex-col sm:flex-row items-center gap-4 w-full justify-center">
        <Link
          href="/onboarding"
          className="w-full sm:w-auto px-8 py-4 rounded-full bg-gradient-to-r from-[var(--color-primary)] to-[var(--color-secondary)] font-semibold text-white hover:opacity-90 transition-opacity shadow-lg shadow-[var(--color-primary)]/20"
        >
          Apply for Membership
        </Link>
        <Link
          href="/subscribe"
          className="w-full sm:w-auto px-8 py-4 rounded-full glass font-semibold hover:bg-white/10 transition-colors"
        >
          Explore Premium Plans
        </Link>
      </div>

      {/* Feature Cards */}
      <div className="grid grid-cols-1 md:grid-cols-2 gap-6 mt-24 max-w-4xl w-full">
        <div className="glass-card p-8 rounded-3xl text-left flex flex-col gap-4">
          <div className="w-12 h-12 rounded-2xl bg-[var(--color-primary)]/20 flex items-center justify-center text-[var(--color-primary)]">
            <Users className="w-6 h-6" />
          </div>
          <h3 className="text-xl font-semibold">For Couples & Singles</h3>
          <p className="text-[var(--color-muted)]">
            Create a linked profile with your partner or join as a single. Find the dynamic that works for you.
          </p>
        </div>

        <div className="glass-card p-8 rounded-3xl text-left flex flex-col gap-4">
          <div className="w-12 h-12 rounded-2xl bg-[var(--color-secondary)]/20 flex items-center justify-center text-[var(--color-secondary)]">
            <Heart className="w-6 h-6" />
          </div>
          <h3 className="text-xl font-semibold">Ethical Non-Monogamy</h3>
          <p className="text-[var(--color-muted)]">
            A safe, judgment-free space for polyamory, polygamy, and open relationships.
          </p>
        </div>
      </div>
    </main>
  </div>
)
}
