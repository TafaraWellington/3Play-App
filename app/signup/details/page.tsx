"use client"

import Link from "next/link";
import { useState } from "react";

export default function SignupDetailsPage() {
  const [gender, setGender] = useState("Man");
  const [age, setAge] = useState(40);

  return (
    <div className="flex flex-col h-full pt-8 pb-24">
      <h2 className="text-2xl font-bold text-white mb-6">My Gender</h2>

      <div className="flex gap-4 mb-12">
        {["Man", "Woman", "Couple"].map((g) => (
          <button
            key={g}
            onClick={() => setGender(g)}
            className={`flex-1 py-3 rounded-full font-bold text-sm transition-all ${
              gender === g 
                ? "bg-[var(--color-primary)] text-white shadow-lg shadow-[var(--color-primary)]/40" 
                : "bg-white text-gray-700 hover:bg-gray-50"
            }`}
          >
            {g}
          </button>
        ))}
      </div>

      <h2 className="text-2xl font-bold text-white mb-6">My Age</h2>

      <div className="relative mt-8 px-4">
        {/* Slider thumb label */}
        <div 
          className="absolute -top-8 text-[var(--color-primary)] font-bold text-sm transform -translate-x-1/2"
          style={{ left: `calc(${((age - 18) / (80 - 18)) * 100}%)` }}
        >
          {age}
        </div>
        
        {/* Custom Range Input */}
        <input 
          type="range" 
          min="18" 
          max="80" 
          value={age}
          onChange={(e) => setAge(parseInt(e.target.value))}
          className="w-full h-1 bg-white/30 rounded-lg appearance-none cursor-pointer accent-white"
          style={{
             background: `linear-gradient(to right, white ${((age - 18) / (80 - 18)) * 100}%, rgba(255,255,255,0.3) ${((age - 18) / (80 - 18)) * 100}%)`
          }}
        />
        <style jsx>{`
          input[type=range]::-webkit-slider-thumb {
            appearance: none;
            width: 24px;
            height: 24px;
            border-radius: 50%;
            background: white;
            cursor: pointer;
            box-shadow: 0 2px 6px rgba(0,0,0,0.2);
          }
        `}</style>
      </div>

      <div className="fixed bottom-0 left-0 right-0 p-6 bg-[#2d5f8b]">
        <Link href="/signup/location" className="block w-full text-center py-4 bg-gradient-to-r from-[var(--color-primary-hover)] to-[var(--color-primary)] text-white rounded-full font-bold shadow-lg active:scale-[0.98] transition-transform">
          Continue
        </Link>
      </div>
    </div>
  );
}
