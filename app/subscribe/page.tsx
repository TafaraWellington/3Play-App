import Link from "next/link"
import { Check, Crown } from "lucide-react"

export default function SubscribePage() {
  return (
    <div className="min-h-screen flex flex-col pt-24 pb-12 px-6 relative overflow-hidden">
      {/* Background decoration */}
      <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[80vw] h-[80vh] bg-gradient-to-tr from-[var(--color-primary)]/10 to-[var(--color-secondary)]/10 rounded-full blur-3xl pointer-events-none -z-10" />

      <div className="max-w-4xl mx-auto w-full text-center mb-16 z-10">
        <div className="inline-flex items-center justify-center w-16 h-16 rounded-full bg-gradient-to-br from-[var(--color-accent)] to-[var(--color-primary)] text-white mb-6 shadow-xl shadow-[var(--color-accent)]/20">
          <Crown className="w-8 h-8" />
        </div>
        <h1 className="text-4xl md:text-5xl font-bold mb-4 tracking-tight">
          Unlock the Full <span className="text-gradient">Experience</span>
        </h1>
        <p className="text-[var(--color-muted)] text-lg max-w-xl mx-auto">
          Choose a premium membership plan to start connecting with like-minded singles and couples in South Africa.
        </p>
      </div>

      <div className="max-w-5xl mx-auto w-full grid grid-cols-1 md:grid-cols-2 gap-8 z-10">
        {/* Single Plan */}
        <div className="glass-card rounded-3xl p-8 flex flex-col relative overflow-hidden">
          <div className="absolute top-0 left-0 w-full h-1 bg-white/10" />
          <h2 className="text-2xl font-bold mb-2">Single Member</h2>
          <p className="text-[var(--color-muted)] mb-6">Perfect for individuals exploring ethical non-monogamy.</p>
          <div className="mb-8">
            <span className="text-5xl font-bold">R299</span>
            <span className="text-[var(--color-muted)]">/month</span>
          </div>
          
          <ul className="flex flex-col gap-4 mb-10 flex-1">
            {["Unlimited swipes", "See who likes you", "Send 5 Super Likes per week", "Hide your age & location"].map((feature, i) => (
              <li key={i} className="flex items-center gap-3">
                <div className="w-5 h-5 rounded-full bg-white/10 flex items-center justify-center shrink-0">
                  <Check className="w-3 h-3 text-white" />
                </div>
                <span className="text-sm font-medium">{feature}</span>
              </li>
            ))}
          </ul>

          <Link
            href="/onboarding?plan=single"
            className="w-full py-4 rounded-xl glass font-semibold text-center hover:bg-white/10 transition-colors"
          >
            Select Plan
          </Link>
        </div>

        {/* Couple Plan */}
        <div className="glass-card rounded-3xl p-8 flex flex-col relative overflow-hidden border border-[var(--color-primary)]/30 shadow-2xl shadow-[var(--color-primary)]/10">
          <div className="absolute top-0 left-0 w-full h-1 bg-gradient-to-r from-[var(--color-primary)] to-[var(--color-secondary)]" />
          <div className="absolute top-4 right-4 px-3 py-1 rounded-full bg-[var(--color-primary)]/20 text-[var(--color-primary)] text-xs font-bold tracking-wider uppercase">
            Most Popular
          </div>
          
          <h2 className="text-2xl font-bold mb-2">Couples Plan</h2>
          <p className="text-[var(--color-muted)] mb-6">Create a linked profile and swipe together.</p>
          <div className="mb-8">
            <span className="text-5xl font-bold">R499</span>
            <span className="text-[var(--color-muted)]">/month</span>
          </div>
          
          <ul className="flex flex-col gap-4 mb-10 flex-1">
            {["Everything in Single Member", "Linked profiles for couples", "Joint chat with matches", "Priority profile visibility"].map((feature, i) => (
              <li key={i} className="flex items-center gap-3">
                <div className="w-5 h-5 rounded-full bg-gradient-to-r from-[var(--color-primary)] to-[var(--color-secondary)] flex items-center justify-center shrink-0">
                  <Check className="w-3 h-3 text-white" />
                </div>
                <span className="text-sm font-medium">{feature}</span>
              </li>
            ))}
          </ul>

          <Link
            href="/onboarding?plan=couple"
            className="w-full py-4 rounded-xl bg-gradient-to-r from-[var(--color-primary)] to-[var(--color-secondary)] text-white font-semibold text-center hover:opacity-90 transition-opacity"
          >
            Select Plan
          </Link>
        </div>
      </div>
    </div>
  )
}
