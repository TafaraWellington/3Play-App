"use client"

import Link from "next/link";
import { useState, useEffect } from "react";
import { MapPin, Target } from "lucide-react";

export default function SignupLocationPage() {
  const [showLocationModal, setShowLocationModal] = useState(false);

  useEffect(() => {
    // Show location modal shortly after page load
    const timer = setTimeout(() => setShowLocationModal(true), 1000);
    return () => clearTimeout(timer);
  }, []);

  return (
    <div className="flex flex-col h-full pt-8 pb-24">
      <h2 className="text-2xl font-bold text-white mb-8">Location</h2>

      <div className="flex flex-col gap-8 flex-1">
        <div className="relative">
          <div className="absolute -top-3 left-4 bg-[var(--color-primary)] text-white text-xs font-bold px-3 py-1 rounded-full z-10 shadow-sm">
            Country
          </div>
          <div className="w-full bg-white/20 backdrop-blur-md border border-white/10 rounded-xl px-4 pt-5 pb-3 flex justify-between items-center text-white/50 cursor-pointer">
            <span>Your country...</span>
            <span className="text-xl leading-none">v</span>
          </div>
        </div>

        <div className="relative">
          <div className="absolute -top-3 left-4 bg-[var(--color-primary)] text-white text-xs font-bold px-3 py-1 rounded-full z-10 shadow-sm">
            State
          </div>
          <div className="w-full bg-white/20 backdrop-blur-md border border-white/10 rounded-xl px-4 pt-5 pb-3 flex justify-between items-center text-white/50 cursor-pointer">
            <span>Your state...</span>
            <span className="text-xl leading-none">v</span>
          </div>
        </div>

        <div className="relative">
          <div className="absolute -top-3 left-4 bg-[var(--color-primary)] text-white text-xs font-bold px-3 py-1 rounded-full z-10 shadow-sm">
            City
          </div>
          <div className="w-full bg-white/20 backdrop-blur-md border border-white/10 rounded-xl px-4 pt-5 pb-3 flex justify-between items-center text-white/50 cursor-pointer">
            <span>Your city...</span>
            <span className="text-xl leading-none">v</span>
          </div>
        </div>
      </div>

      <div className="fixed bottom-0 left-0 right-0 p-6 bg-[#2d5f8b]">
        <Link href="/signup/avatar" className="block w-full text-center py-4 bg-gradient-to-r from-[var(--color-primary-hover)] to-[var(--color-primary)] text-white rounded-full font-bold shadow-lg active:scale-[0.98] transition-transform">
          Continue
        </Link>
      </div>

      {/* Location Permission Modal */}
      {showLocationModal && (
        <div className="fixed inset-0 bg-black/60 z-50 flex items-end">
          <div className="bg-[#1e1e1e] w-full rounded-t-3xl pb-8 pt-6 px-6 text-white text-center animate-in slide-in-from-bottom-full duration-300">
            <div className="w-12 h-12 rounded-full bg-gray-800 flex items-center justify-center mx-auto mb-4 border border-gray-700">
              <MapPin className="w-6 h-6 text-white" />
            </div>
            
            <h3 className="text-lg mb-6">Allow <span className="font-bold">3way</span> to access this device's location?</h3>

            <div className="flex gap-4 justify-center mb-8">
              <button className="flex flex-col items-center gap-2">
                <div className="w-28 h-28 rounded-full border-4 border-[var(--color-primary)] bg-gray-800 p-1 relative overflow-hidden flex items-center justify-center">
                  <div className="absolute inset-0 bg-blue-900/30"></div>
                  {/* Fake map lines */}
                  <div className="absolute inset-0 border border-white/10 rounded-full" style={{ background: 'repeating-linear-gradient(45deg, transparent, transparent 10px, rgba(255,255,255,0.05) 10px, rgba(255,255,255,0.05) 11px), repeating-linear-gradient(-45deg, transparent, transparent 10px, rgba(255,255,255,0.05) 10px, rgba(255,255,255,0.05) 11px)'}}></div>
                  <Target className="w-10 h-10 text-[var(--color-primary)] relative z-10" />
                </div>
                <span className="font-bold text-sm">Precise</span>
              </button>

              <button className="flex flex-col items-center gap-2">
                <div className="w-28 h-28 rounded-full border-2 border-transparent bg-gray-800 p-1 relative overflow-hidden flex items-center justify-center opacity-70">
                  <div className="absolute inset-0 border border-white/10 rounded-full" style={{ background: 'repeating-linear-gradient(90deg, transparent, transparent 15px, rgba(255,255,255,0.05) 15px, rgba(255,255,255,0.05) 16px), repeating-linear-gradient(0deg, transparent, transparent 15px, rgba(255,255,255,0.05) 15px, rgba(255,255,255,0.05) 16px)'}}></div>
                </div>
                <span className="text-gray-400 text-sm">Approximate</span>
              </button>
            </div>

            <div className="flex flex-col gap-1 text-blue-400">
              <button className="py-3 hover:bg-white/5 rounded-xl font-medium" onClick={() => setShowLocationModal(false)}>While using the app</button>
              <button className="py-3 hover:bg-white/5 rounded-xl font-medium" onClick={() => setShowLocationModal(false)}>Only this time</button>
              <button className="py-3 hover:bg-white/5 rounded-xl font-medium" onClick={() => setShowLocationModal(false)}>Don't allow</button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
