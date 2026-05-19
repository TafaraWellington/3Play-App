"use client"

export const dynamic = "force-dynamic";

import { useState, useEffect } from "react"
import Link from "next/link"
import { ArrowLeft, MessageCircle, Heart, Sparkles } from "lucide-react"

export default function MatchesPage() {
  const [matches, setMatches] = useState<any[]>([])
  const [loading, setLoading] = useState(true)

  // In a real app, fetch from /api/matches
  useEffect(() => {
    // Mocking a match after 1 second
    const timer = setTimeout(() => {
      setMatches([
        {
          id: "m1",
          profile: {
            name: "Sarah & John",
            image: "https://images.unsplash.com/photo-1516726817505-f5ed825624d8?q=80&w=1887&auto=format&fit=crop",
            lastMessage: "Hey! We loved your profile.",
            time: "2h ago"
          }
        }
      ])
      setLoading(false)
    }, 1000)
    return () => clearTimeout(timer)
  }, [])

  return (
    <div className="min-h-screen flex flex-col bg-[var(--color-background)]">
      {/* Header */}
      <header className="px-6 py-4 flex items-center gap-4 border-b border-white/5">
        <Link href="/discover" className="text-[var(--color-muted)] hover:text-white transition-colors">
          <ArrowLeft className="w-6 h-6" />
        </Link>
        <h1 className="text-xl font-bold">Your Matches</h1>
      </header>

      <main className="flex-1 overflow-y-auto p-6">
        {loading ? (
          <div className="flex flex-col items-center justify-center h-full opacity-50">
            <Heart className="w-12 h-12 animate-pulse mb-4" />
            <p>Loading your matches...</p>
          </div>
        ) : matches.length > 0 ? (
          <div className="flex flex-col gap-4">
            {matches.map((match) => (
              <Link 
                key={match.id}
                href={`/chat/${match.id}`}
                className="glass-card p-4 rounded-2xl flex items-center gap-4 hover:bg-white/5 transition-colors border border-white/5"
              >
                <div className="relative">
                  <div className="w-16 h-16 rounded-full overflow-hidden border-2 border-[var(--color-primary)]/30">
                    <img src={match.profile.image} alt={match.profile.name} className="w-full h-full object-cover" />
                  </div>
                  <div className="absolute -bottom-1 -right-1 w-5 h-5 rounded-full bg-green-500 border-2 border-[var(--color-background)]" />
                </div>
                
                <div className="flex-1 min-w-0">
                  <div className="flex items-center justify-between mb-1">
                    <h3 className="font-bold text-lg truncate">{match.profile.name}</h3>
                    <span className="text-xs text-[var(--color-muted)]">{match.profile.time}</span>
                  </div>
                  <p className="text-[var(--color-muted)] text-sm truncate flex items-center gap-1">
                    <MessageCircle className="w-3 h-3" />
                    {match.profile.lastMessage}
                  </p>
                </div>
              </Link>
            ))}
          </div>
        ) : (
          <div className="flex flex-col items-center justify-center h-full text-center p-8">
            <Sparkles className="w-16 h-16 text-[var(--color-muted)] mb-4 opacity-20" />
            <h2 className="text-2xl font-bold mb-2">No matches yet</h2>
            <p className="text-[var(--color-muted)] mb-8">
              Keep swiping to find people who share your interests!
            </p>
            <Link 
              href="/discover"
              className="px-8 py-3 rounded-full bg-gradient-to-r from-[var(--color-primary)] to-[var(--color-secondary)] text-white font-bold"
            >
              Start Swiping
            </Link>
          </div>
        )}
      </main>
    </div>
  )
}
