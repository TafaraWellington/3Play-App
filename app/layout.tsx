import type { Metadata } from "next";
import { Inter } from "next/font/google";
import "./globals.css";
import BottomNav from "@/components/BottomNav";

const inter = Inter({ subsets: ["latin"] });

export const metadata: Metadata = {
  title: "3way | Match & Meet",
  description: "Dating club for couples and singles.",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en">
      <body className={`${inter.className} antialiased bg-gray-100 text-[var(--color-foreground)]`}>
        <div className="mx-auto max-w-md bg-[var(--color-background)] min-h-screen relative shadow-2xl overflow-x-hidden flex flex-col pb-16">
          {children}
          <BottomNav />
        </div>
      </body>
    </html>
  );
}
