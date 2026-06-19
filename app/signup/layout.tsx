import { ArrowLeft } from "lucide-react";
import Link from "next/link";

export default function SignupLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <div className="min-h-screen relative overflow-hidden bg-[#2d5f8b]">
      {/* Background Shapes */}
      <div className="absolute top-0 left-0 right-0 h-1/3 bg-[#8fb8d3] -z-10" />
      <div className="absolute top-[20%] -right-[20%] w-[120%] h-[50%] bg-[#de5c6a] transform -rotate-12 -z-10" />
      
      {/* Header */}
      <div className="px-6 pt-12 pb-4 text-white z-10 relative">
        <Link href="/" className="inline-block mb-6">
          <ArrowLeft className="w-6 h-6" />
        </Link>
        <h1 className="text-4xl font-extrabold mb-2 tracking-tight">Sign Up</h1>
        <p className="text-white/80 font-medium">Only 3 steps to meet the heartbeat</p>
      </div>

      {/* Main Content */}
      <div className="px-6 z-10 relative h-full">
        {children}
      </div>
    </div>
  );
}
