"use client"

import { Crown, Settings, UserCheck, Eye, Heart, BookHeart } from "lucide-react"
import Link from "next/link"

export default function MePage() {
  return (
    <div className="min-h-screen bg-gray-50 pb-20">
      {/* Header Background */}
      <div className="relative h-48 bg-gradient-to-br from-pink-200 via-pink-100 to-white overflow-hidden rounded-b-3xl">
        {/* Decorative hearts (simulated with CSS/SVG) */}
        <div className="absolute inset-0 opacity-30">
          <svg className="absolute left-8 top-8 w-24 h-24 text-pink-300" viewBox="0 0 24 24" fill="currentColor">
            <path d="M12 21.35l-1.45-1.32C5.4 15.36 2 12.28 2 8.5 2 5.42 4.42 3 7.5 3c1.74 0 3.41.81 4.5 2.09C13.09 3.81 14.76 3 16.5 3 19.58 3 22 5.42 22 8.5c0 3.78-3.4 6.86-8.55 11.54L12 21.35z"/>
          </svg>
          <svg className="absolute right-12 top-4 w-32 h-32 text-pink-300" viewBox="0 0 24 24" fill="currentColor">
            <path d="M12 21.35l-1.45-1.32C5.4 15.36 2 12.28 2 8.5 2 5.42 4.42 3 7.5 3c1.74 0 3.41.81 4.5 2.09C13.09 3.81 14.76 3 16.5 3 19.58 3 22 5.42 22 8.5c0 3.78-3.4 6.86-8.55 11.54L12 21.35z"/>
          </svg>
        </div>

        {/* Top bar */}
        <div className="absolute top-0 w-full px-6 pt-12 flex justify-between items-center">
          <h1 className="text-3xl font-extrabold text-[var(--color-primary)] tracking-tight">Me</h1>
          <button className="bg-gradient-to-r from-red-500 to-[var(--color-primary)] text-white px-4 py-2 rounded-full font-semibold flex items-center gap-2 shadow-lg">
            <Crown className="w-4 h-4 fill-white" />
            Subscribe
          </button>
        </div>
      </div>

      {/* Profile Info */}
      <div className="px-6 -mt-16 relative z-10 flex items-end gap-4">
        <div className="w-24 h-24 rounded-full border-4 border-white overflow-hidden bg-gray-200 shrink-0">
          <img src="https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?q=80&w=1887&auto=format&fit=crop" alt="Avatar" className="w-full h-full object-cover" />
        </div>
        <div className="pb-2">
          <h2 className="text-xl font-bold text-gray-900">Wellies</h2>
          <p className="text-sm text-gray-600">40 | M | Midrand</p>
        </div>
      </div>

      {/* Action Buttons */}
      <div className="px-6 mt-6 flex gap-4">
        <button className="flex-1 bg-gradient-to-r from-red-500 to-[var(--color-primary)] text-white py-3 rounded-full font-semibold shadow-md">
          Edit profile
        </button>
        <button className="flex-1 border border-gray-300 text-gray-700 py-3 rounded-full font-semibold flex items-center justify-center gap-2 bg-white shadow-sm">
          <Settings className="w-5 h-5 text-gray-500" />
          Settings
        </button>
      </div>

      {/* Menu List */}
      <div className="px-6 mt-8 flex flex-col gap-3">
        {[
          { icon: UserCheck, label: "Verify Account" },
          { icon: Eye, label: "Who Viewed Me" },
          { icon: Heart, label: "Who Likes Me" },
          { icon: BookHeart, label: "My Likes" },
        ].map((item, i) => {
          const Icon = item.icon
          return (
            <div key={i} className="bg-white p-4 rounded-2xl flex items-center gap-4 shadow-sm border border-gray-50 cursor-pointer active:scale-[0.98] transition-transform">
              <Icon className="w-6 h-6 text-gray-800" />
              <span className="font-semibold text-gray-800 text-sm">{item.label}</span>
            </div>
          )
        })}
      </div>
    </div>
  )
}
