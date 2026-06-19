import React from 'react';
import Link from 'next/link';

export default function PaymentSuccessPage() {
  return (
    <div className="min-h-screen bg-black flex flex-col items-center justify-center p-4 text-white font-sans">
      <div className="max-w-md w-full bg-zinc-900 rounded-2xl shadow-2xl p-8 text-center border border-zinc-800">
        <div className="mb-6 flex justify-center">
          <div className="w-20 h-20 bg-green-500/20 rounded-full flex items-center justify-center">
            <svg 
              className="w-10 h-10 text-green-500" 
              fill="none" 
              stroke="currentColor" 
              viewBox="0 0 24 24" 
              xmlns="http://www.w3.org/2000/svg"
            >
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M5 13l4 4L19 7"></path>
            </svg>
          </div>
        </div>
        
        <h1 className="text-3xl font-bold mb-2 tracking-tight">Payment Successful!</h1>
        <p className="text-zinc-400 mb-8">
          Welcome to 3play VIP! Your payment has been processed and your account is being upgraded.
        </p>

        <div className="space-y-4">
          <p className="text-sm text-zinc-500">
            You may now close this browser window and return to the 3play app to enjoy your new benefits.
          </p>
          
          <Link href="/">
            <button className="w-full py-3 px-4 bg-gradient-to-r from-pink-500 to-orange-500 hover:from-pink-600 hover:to-orange-600 text-white font-medium rounded-xl transition-all shadow-lg shadow-pink-500/20">
              Return Home
            </button>
          </Link>
        </div>
      </div>
    </div>
  );
}
