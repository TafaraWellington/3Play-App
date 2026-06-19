import Link from "next/link";
import { usePathname } from "next/navigation";
import { Compass, Heart, Wind, MessageCircle, User } from "lucide-react";

export default function BottomNav() {
  const pathname = usePathname();

  const navItems = [
    { href: "/discover", icon: Compass, label: "Discover" },
    { href: "/likes", icon: Heart, label: "Likes" },
    { href: "/matches", icon: Wind, label: "Matches" }, // Using Wind for pinwheel
    { href: "/messages", icon: MessageCircle, label: "Messages" },
    { href: "/me", icon: User, label: "Profile" },
  ];

  // Hide nav on sign up or onboarding routes
  if (pathname.startsWith('/signup') || pathname.startsWith('/onboarding') || pathname === '/') {
    return null;
  }

  return (
    <nav className="fixed bottom-0 w-full max-w-md mx-auto bg-white border-t border-gray-100 flex justify-around items-center h-16 px-4 z-50">
      {navItems.map((item) => {
        const isActive = pathname.startsWith(item.href);
        const Icon = item.icon;
        
        return (
          <Link 
            key={item.href} 
            href={item.href}
            className={`flex flex-col items-center justify-center w-full h-full ${
              isActive ? "text-[var(--color-primary)]" : "text-gray-400"
            }`}
          >
            <Icon className="w-6 h-6" strokeWidth={isActive ? 2.5 : 2} />
          </Link>
        );
      })}
    </nav>
  );
}
