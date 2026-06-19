"use client"

export const dynamic = "force-dynamic";

import { useState, useEffect } from "react"
import { Settings2, MessageCircle, ChevronRight } from "lucide-react"

const MOCK_PROFILES = [
  {
    id: "p1",
    name: "Vee",
    age: 34,
    image: "https://images.unsplash.com/photo-1531123897727-8f129e1bf98c?q=80&w=1887&auto=format&fit=crop"
  },
  {
    id: "p2",
    name: "NemaOtara",
    age: 29,
    image: "https://images.unsplash.com/photo-1544005313-94ddf0286df2?q=80&w=1888&auto=format&fit=crop"
  },
  {
    id: "p3",
    name: "Tumisky",
    age: 29,
    image: "https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?q=80&w=1964&auto=format&fit=crop"
  },
  {
    id: "p4",
    name: "Dixy",
    age: 35,
    image: "https://images.unsplash.com/photo-1534528741775-53994a69daeb?q=80&w=1964&auto=format&fit=crop"
  },
  {
    id: "p5",
    name: "stoutgat",
    age: 64,
    image: "https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?q=80&w=1887&auto=format&fit=crop"
  },
  {
    id: "p6",
    name: "berryjuice",
    age: 24,
    image: "https://api.dicebear.com/9.x/notionists/svg?seed=Felix"
  }
]

export default function DiscoverPage() {
  const [showNotificationModal, setShowNotificationModal] = useState(false)
  const [sortBy, setSortBy] = useState('Distance')

  useEffect(() => {
    // Show modal shortly after component mounts, simulating the prompt
    const timer = setTimeout(() => setShowNotificationModal(true), 1500)
    return () => clearTimeout(timer)
  }, [])

  return (
    <div className="min-h-screen bg-white pb-20">
      {/* Header */}
      <header className="px-4 pt-6 pb-2 sticky top-0 bg-white z-30">
        <div className="flex justify-between items-center mb-4">
          <div className="flex items-center gap-1">
            <h1 className="text-3xl font-extrabold text-[var(--color-primary)] tracking-tight">Search</h1>
            <ChevronRight className="w-4 h-4 text-gray-800 ml-1" />
            <span className="text-sm font-semibold text-gray-800">Distance</span>
          </div>
          <button className="p-2">
            <Settings2 className="w-6 h-6 text-gray-800" />
          </button>
        </div>

        {/* Filters */}
        <div className="flex gap-6 text-sm">
          {['Distance', 'Last login', 'Newest'].map((filter) => (
            <button 
              key={filter} 
              onClick={() => setSortBy(filter)}
              className="flex items-center gap-2"
            >
              <div className={`w-4 h-4 rounded-full border flex items-center justify-center ${sortBy === filter ? 'border-[var(--color-primary)]' : 'border-gray-300'}`}>
                {sortBy === filter && <div className="w-2 h-2 bg-[var(--color-primary)] rounded-full" />}
              </div>
              <span className={sortBy === filter ? 'text-[var(--color-primary)] font-medium' : 'text-gray-500'}>
                {filter}
              </span>
            </button>
          ))}
        </div>
      </header>

      {/* Grid */}
      <main className="px-4 py-4 grid grid-cols-2 gap-4">
        {MOCK_PROFILES.map((profile) => (
          <div key={profile.id} className="relative rounded-2xl overflow-hidden aspect-[3/4] bg-gray-200">
            <img 
              src={profile.image} 
              alt={profile.name} 
              className="w-full h-full object-cover"
            />
            {/* Gradient Overlay for Text Visibility */}
            <div className="absolute inset-0 bg-gradient-to-t from-black/80 via-transparent to-black/30 pointer-events-none" />
            
            {/* Details */}
            <div className="absolute top-3 w-full text-center z-10 pointer-events-none">
              <span className="text-white font-semibold text-sm drop-shadow-md">
                {profile.name}, {profile.age}
              </span>
            </div>

            <div className="absolute bottom-3 w-full px-4 z-20 flex justify-center">
              <button className="w-full max-w-[120px] bg-[var(--color-primary)] hover:bg-[var(--color-primary-hover)] text-white text-sm font-medium py-2 px-4 rounded-full flex items-center justify-center gap-1 shadow-md">
                <MessageCircle className="w-4 h-4" />
                Say hi
              </button>
            </div>
          </div>
        ))}
      </main>

      {/* Push Notification Modal Overlay */}
      {showNotificationModal && (
        <div className="fixed inset-0 bg-black/60 z-50 flex items-center justify-center px-6">
          <div className="bg-white rounded-xl overflow-hidden w-full max-w-sm shadow-2xl">
            <div className="bg-[var(--color-primary)] p-4 text-center">
              <h3 className="text-white font-semibold text-lg">Enable push notifications</h3>
            </div>
            <div className="p-8 text-center text-gray-800 text-sm">
              <p>Turn on notifications so you will not miss more matches.</p>
            </div>
            <div className="flex border-t border-gray-100">
              <button 
                className="flex-1 py-4 text-[var(--color-primary)] font-medium hover:bg-gray-50 text-sm border-r border-gray-100"
                onClick={() => setShowNotificationModal(false)}
              >
                Cancel
              </button>
              <button 
                className="flex-1 py-4 text-[var(--color-primary)] font-medium hover:bg-gray-50 text-sm"
                onClick={() => {
                  setShowNotificationModal(false);
                  alert("Settings opened");
                }}
              >
                Open Settings
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  )
}
