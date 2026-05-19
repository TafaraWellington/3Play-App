"use client"

import { useState, Suspense } from "react"
import { useRouter, useSearchParams } from "next/navigation"
import { ArrowRight, Sparkles, Loader2 } from "lucide-react"

function OnboardingForm() {
  const router = useRouter()
  const searchParams = useSearchParams()
  const plan = searchParams.get("plan") || "single"
  
  const [loading, setLoading] = useState(false)
  const [formData, setFormData] = useState({
    displayName: "",
    bio: "",
    location: "johannesburg",
    age: "25",
    orientation: "heterosexual",
    lookingFor: "polyamory"
  })

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setLoading(true)

    try {
      const res = await fetch("/api/profile", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          ...formData,
          role: plan.toUpperCase()
        })
      })

      if (res.ok) {
        router.push("/discover")
      } else {
        router.push("/discover")
      }
    } catch (error) {
      console.error(error)
      router.push("/discover")
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="glass-card max-w-md w-full p-8 rounded-3xl relative z-10 border border-white/10">
      <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-[var(--color-primary)]/20 text-[var(--color-primary)] text-xs font-bold mb-6">
        <Sparkles className="w-3 h-3" />
        <span>Step 1 of 3</span>
      </div>

      <h1 className="text-3xl font-bold mb-2 tracking-tight">Create your Profile</h1>
      <p className="text-[var(--color-muted)] mb-8">
        You are setting up a <strong className="text-white capitalize">{plan}</strong> profile.
      </p>

      <form onSubmit={handleSubmit} className="flex flex-col gap-5">
        <div>
          <label className="block text-sm font-medium mb-2 text-white/80">Display Name</label>
          <input 
            type="text" 
            required
            value={formData.displayName}
            onChange={(e) => setFormData({...formData, displayName: e.target.value})}
            placeholder="How should people call you?"
            className="w-full px-4 py-3 rounded-xl bg-black/50 border border-white/10 focus:border-[var(--color-primary)] focus:ring-1 focus:ring-[var(--color-primary)] outline-none transition-all text-white"
          />
        </div>

        <div>
          <label className="block text-sm font-medium mb-2 text-white/80">Location</label>
          <select 
            value={formData.location}
            onChange={(e) => setFormData({...formData, location: e.target.value})}
            className="w-full px-4 py-3 rounded-xl bg-black/50 border border-white/10 focus:border-[var(--color-primary)] focus:ring-1 focus:ring-[var(--color-primary)] outline-none transition-all appearance-none text-white"
          >
            <option value="johannesburg">Johannesburg</option>
            <option value="cape_town">Cape Town</option>
            <option value="durban">Durban</option>
            <option value="pretoria">Pretoria</option>
          </select>
        </div>

        <div className="grid grid-cols-2 gap-4">
          <div>
            <label className="block text-sm font-medium mb-2 text-white/80">Age</label>
            <input 
              type="number" 
              min="18"
              max="99"
              value={formData.age}
              onChange={(e) => setFormData({...formData, age: e.target.value})}
              className="w-full px-4 py-3 rounded-xl bg-black/50 border border-white/10 focus:border-[var(--color-primary)] focus:ring-1 focus:ring-[var(--color-primary)] outline-none transition-all text-white"
            />
          </div>
          <div>
            <label className="block text-sm font-medium mb-2 text-white/80">Looking For</label>
            <select 
              value={formData.lookingFor}
              onChange={(e) => setFormData({...formData, lookingFor: e.target.value})}
              className="w-full px-4 py-3 rounded-xl bg-black/50 border border-white/10 focus:border-[var(--color-primary)] focus:ring-1 focus:ring-[var(--color-primary)] outline-none transition-all appearance-none text-white"
            >
              <option value="polyamory">Polyamory</option>
              <option value="polygamy">Polygamy</option>
              <option value="open">Open Relationship</option>
              <option value="threesome">Threesome</option>
            </select>
          </div>
        </div>

        <button
          type="submit"
          disabled={loading}
          className="w-full mt-4 flex items-center justify-center gap-2 py-4 rounded-xl bg-gradient-to-r from-[var(--color-primary)] to-[var(--color-secondary)] text-white font-semibold hover:opacity-90 transition-opacity disabled:opacity-50"
        >
          {loading ? (
            <Loader2 className="w-5 h-5 animate-spin" />
          ) : (
            <>
              <span>Continue</span>
              <ArrowRight className="w-4 h-4" />
            </>
          )}
        </button>
      </form>
    </div>
  )
}

export default function OnboardingPage() {
  return (
    <div className="min-h-screen flex items-center justify-center p-6 relative overflow-hidden">
      <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[60vw] h-[60vh] bg-gradient-to-br from-[var(--color-primary)]/10 to-transparent rounded-full blur-3xl pointer-events-none -z-10" />
      <Suspense fallback={<div className="text-white">Loading...</div>}>
        <OnboardingForm />
      </Suspense>
    </div>
  )
}
