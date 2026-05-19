import type { Metadata } from "next";
import { Inter } from "next/font/google";
import "./globals.css";

const inter = Inter({ subsets: ["latin"] });

export const metadata: Metadata = {
  title: "3play | Premier Dating for Couples & Singles in SA",
  description: "Experience ethical non-monogamy and polyamory in South Africa. Premium dating club for couples and singles.",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en" className="dark">
      <body className={`${inter.className} antialiased bg-[var(--color-background)] text-white`}>
        {children}
      </body>
    </html>
  );
}
