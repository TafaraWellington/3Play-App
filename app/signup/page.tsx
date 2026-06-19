"use client"

import Link from "next/link";
import { useState } from "react";

export default function SignupAccountPage() {
  const [nickname, setNickname] = useState("Wellies");
  const [email, setEmail] = useState("wellington.chireshe@gmail.com");
  const [password, setPassword] = useState("•••••••••");

  return (
    <div className="flex flex-col h-full pt-8 pb-24">
      <h2 className="text-2xl font-bold text-white mb-8">My Account</h2>

      <div className="flex flex-col gap-8 flex-1">
        <div className="relative">
          <div className="absolute -top-3 left-4 bg-[var(--color-primary)] text-white text-xs font-bold px-3 py-1 rounded-full z-10 shadow-sm">
            Nickname
          </div>
          <input 
            type="text" 
            value={nickname}
            onChange={(e) => setNickname(e.target.value)}
            className="w-full bg-white/20 backdrop-blur-md border border-white/10 rounded-xl px-4 pt-5 pb-3 text-white placeholder-white/50 focus:outline-none focus:ring-2 focus:ring-white/50 transition-all"
          />
        </div>

        <div className="relative">
          <div className="absolute -top-3 left-4 bg-[var(--color-primary)] text-white text-xs font-bold px-3 py-1 rounded-full z-10 shadow-sm">
            Email
          </div>
          <input 
            type="email" 
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            className="w-full bg-white/20 backdrop-blur-md border border-white/10 rounded-xl px-4 pt-5 pb-3 text-white placeholder-white/50 focus:outline-none focus:ring-2 focus:ring-white/50 transition-all"
          />
        </div>

        <div className="relative">
          <div className="absolute -top-3 left-4 bg-[var(--color-primary)] text-white text-xs font-bold px-3 py-1 rounded-full z-10 shadow-sm">
            Password
          </div>
          <input 
            type="password" 
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            className="w-full bg-white/20 backdrop-blur-md border border-white/10 rounded-xl px-4 pt-5 pb-3 text-white placeholder-white/50 focus:outline-none focus:ring-2 focus:ring-white/50 transition-all"
          />
        </div>
      </div>

      <div className="fixed bottom-0 left-0 right-0 p-6 bg-[#2d5f8b]">
        <Link href="/signup/details" className="block w-full text-center py-4 bg-gradient-to-r from-[var(--color-primary-hover)] to-[var(--color-primary)] text-white rounded-full font-bold shadow-lg active:scale-[0.98] transition-transform">
          Continue
        </Link>
      </div>
    </div>
  );
}
