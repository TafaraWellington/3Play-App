"use client"

export const dynamic = "force-dynamic";

import { useState } from "react"
import { Heart, X, MessageCircle, Sparkles, Loader2 } from "lucide-react"

const MOCK_PROFILES = [
  {
    id: "p1",
    name: "Sarah & John",
    age: 28,
    location: "Cape Town",
    role: "COUPLE",
    bio: "Looking for a third to explore the city and try out new restaurants. We love hiking and board games!",
    image: "https://images.unsplash.com/photo-1516726817505-f5ed825624d8?q=80&w=1887&auto=format&fit=crop"
  },
  {
    id: "p2",
    name: "Elena",
    age: 24,
    location: "Johannesburg",
    role: "SINGLE",
    bio: "New to polyamory and excited to meet like-minded people. I'm a digital artist and love jazz.",
    image: "https://images.unsplash.com/photo-1524504388940-b1c1722653e1?q=80&w=1887&auto=format&fit=crop"
  },
  {
    id: "p3",
    name: "Michael & Lisa",
    age: 32,
    location: "Durban",
    role: "COUPLE",
    bio: "Travelers at heart. Looking for friends and more. Let's see where the night takes us.",
    image: "https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?q=80&w=1964&auto=format&fit=crop"
  }
]

export default function DiscoverPage() {
  const [currentIndex, setCurrentIndex] = useState(0)
  const [swiping, setSwiping] = useState(false)
  const [matchFound, setMatchFound] = useState(false)

  const currentProfile = MOCK_PROFILES[currentIndex]

  const handleSwipe = async (liked: boolean) => {
    if (swiping || !currentProfile) return
    setSwiping(true)

    try {
      const res = await fetch("/api/swipes", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          targetId: currentProfile.id,
          liked
        })
      })

      const data = await res.json()
      
      if (data.isMatch) {
        setMatchFound(true)
        // In a real app, we'd pause here to show the match screen
      } else {
        // Move to next profile
        if (currentIndex < MOCK_PROFILES.length - 1) {
          setCurrentIndex(prev => prev + 1)
        } else {
          // No more profiles in mock data
          setCurrentIndex(-1)
        }
      }
    } catch (error) {
      console.error(error)
      // Fallback: just move to next profile if API fails (e.g. no auth)
      if (currentIndex < MOCK_PROFILES.length - 1) {
        setCurrentIndex(prev => prev + 1)
      } else {
        setCurrentIndex(-1)
      }
    } finally {
      setSwiping(false)
    }
  }

  if (matchFound) {
    return (
      <div className="min-h-screen flex flex-col items-center justify-center bg-black/90 p-6 z-50 fixed inset-0">
        <Sparkles className="w-16 h-16 text-[var(--color-accent)] mb-6 animate-pulse" />
        <h1 className="text-5xl font-bold text-gradient mb-4">It's a Match!</h1>
        <p className="text-white/80 text-center text-lg mb-12">
          You and {currentProfile.name} have liked each other.
        </p>
        <div className="flex flex-col gap-4 w-full max-w-xs">
          <button 
            onClick={() => setMatchFound(false)}
            className="w-full py-4 rounded-xl bg-gradient-to-r from-[var(--color-primary)] to-[var(--color-secondary)] text-white font-bold"
          >
            Send a Message
          </button>
          <button 
            onClick={() => {
              setMatchFound(false)
              if (currentIndex < MOCK_PROFILES.length - 1) {
                setCurrentIndex(prev => prev + 1)
              } else {
                setCurrentIndex(-1)
              }
            }}
            className="w-full py-4 rounded-xl glass text-white font-semibold"
          >
            Keep Swiping
          </button>
        </div>
      </div>
    )
  }

  return (
    <div className="min-h-screen flex flex-col items-center pt-12 pb-24 px-6 max-w-md mx-auto">
      {/* App Bar */}
      <header className="w-full flex items-center justify-between mb-8">
        <div className="text-xl font-bold tracking-tighter">
          3<span className="text-gradient">play</span>
        </div>
        <div className="flex items-center gap-4 text-[var(--color-muted)]">
          <MessageCircle className="w-6 h-6 hover:text-white transition-colors cursor-pointer" />
          <div className="w-8 h-8 rounded-full bg-gradient-to-tr from-[var(--color-primary)] to-[var(--color-secondary)] p-[2px]">
            <div className="w-full h-full bg-black rounded-full overflow-hidden">
              <img src="https://i.pravatar.cc/100?u=me" alt="Me" className="w-full h-full object-cover" />
            </div>
          </div>
        </div>
      </header>

      {/* Swipe Card */}
      <main className="w-full flex-1 relative flex flex-col">
        {currentIndex !== -1 ? (
          <>
            <div className="flex-1 rounded-3xl overflow-hidden relative shadow-2xl shadow-black/50 border border-white/10 group bg-neutral-900 min-h-[450px]">
              {/* Card Image */}
              <div className="absolute inset-0 bg-gradient-to-b from-transparent via-transparent to-black/90 z-10" />
              <img 
                src={currentProfile.image} 
                alt={currentProfile.name} 
                className="absolute inset-0 w-full h-full object-cover transition-transform duration-700 group-hover:scale-105"
              />
              
              {/* Card Details */}
              <div className="absolute bottom-0 left-0 w-full p-6 z-20">
                <div className="flex items-end justify-between mb-2">
                  <div>
                    <h2 className="text-3xl font-bold text-white mb-1">
                      {currentProfile.name}, <span className="font-light">{currentProfile.age}</span>
                    </h2>
                    <p className="text-white/80 font-medium flex items-center gap-2 text-sm">
                      <span className="w-2 h-2 rounded-full bg-green-500" />
                      {currentProfile.location}
                    </p>
                  </div>
                  <div className="px-3 py-1 rounded-full bg-white/20 backdrop-blur-md text-xs font-bold tracking-wider">
                    {currentProfile.role}
                  </div>
                </div>
                
                <p className="text-white/70 text-sm mb-2 line-clamp-2">
                  {currentProfile.bio}
                </p>
              </div>
            </div>

            {/* Action Buttons */}
            <div className="flex items-center justify-center gap-6 mt-8">
              <button 
                onClick={() => handleSwipe(false)}
                disabled={swiping}
                className="w-16 h-16 rounded-full glass flex items-center justify-center text-[var(--color-muted)] hover:text-red-500 hover:bg-white/10 transition-all hover:scale-110 active:scale-95 shadow-xl disabled:opacity-50"
              >
                <X className="w-8 h-8" />
              </button>
              <button 
                onClick={() => handleSwipe(true)}
                disabled={swiping}
                className="w-20 h-20 rounded-full bg-gradient-to-r from-[var(--color-primary)] to-[var(--color-secondary)] flex items-center justify-center text-white hover:opacity-90 transition-all hover:scale-110 active:scale-95 shadow-[var(--color-primary)]/30 shadow-2xl disabled:opacity-50"
              >
                {swiping ? <Loader2 className="w-8 h-8 animate-spin" /> : <Heart className="w-10 h-10 fill-white" />}
              </button>
            </div>
          </>
        ) : (
          <div className="flex-1 flex flex-col items-center justify-center text-center p-8 glass-card rounded-3xl">
            <Sparkles className="w-12 h-12 text-[var(--color-primary)] mb-4" />
            <h2 className="text-2xl font-bold mb-2">That's everyone!</h2>
            <p className="text-[var(--color-muted)] mb-6">
              You've seen all the profiles in your area for today. Check back later or expand your search.
            </p>
            <button 
              onClick={() => setCurrentIndex(0)}
              className="px-6 py-2 rounded-full border border-white/10 hover:bg-white/5 transition-colors"
            >
              Reset Search
            </button>
          </div>
        )}
      </main>
    </div>
  )
}
