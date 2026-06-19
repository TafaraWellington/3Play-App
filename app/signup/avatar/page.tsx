"use client"

import Link from "next/link";
import { Camera } from "lucide-react";

export default function SignupAvatarPage() {
  return (
    <div className="flex flex-col h-full pt-8 pb-24 items-center">
      <h2 className="text-2xl font-bold text-white mb-16 text-center">Show your best to others</h2>

      <div className="w-40 h-40 border-2 border-[var(--color-primary)] rounded-3xl flex items-center justify-center mb-16 bg-white/5 backdrop-blur-sm cursor-pointer hover:bg-white/10 transition-colors">
        <Camera className="w-12 h-12 text-white" strokeWidth={1.5} />
      </div>

      <button className="w-full max-w-[250px] text-center py-4 bg-gradient-to-r from-[var(--color-primary-hover)] to-[var(--color-primary)] text-white rounded-full font-bold shadow-lg active:scale-[0.98] transition-transform">
        Upload Avatar
      </button>

      <div className="fixed bottom-0 left-0 right-0 p-6 bg-[#2d5f8b]">
        <Link href="/discover" className="block w-full text-center py-4 bg-white/20 hover:bg-white/30 backdrop-blur-md text-white rounded-full font-bold shadow-lg active:scale-[0.98] transition-all">
          Complete Sign Up
        </Link>
      </div>
    </div>
  );
}
