import NextAuth from "next-auth"
import CredentialsProvider from "next-auth/providers/credentials"
import { PrismaAdapter } from "@auth/prisma-adapter"
import { prisma } from "@/lib/prisma"

export const { handlers, auth, signIn, signOut } = NextAuth({
  adapter: PrismaAdapter(prisma),
  session: { strategy: "jwt" },
  providers: [
    CredentialsProvider({
      name: "Credentials",
      credentials: {
        email: { label: "Email", type: "email" },
        password: { label: "Password", type: "password" }
      },
      async authorize(credentials) {
        if (!credentials?.email || !credentials?.password) return null
        
        // Mocking user verification for the MVP
        const user = await prisma.user.findUnique({
          where: { email: credentials.email as string }
        })

        if (!user) {
          // Auto-create mock user if doesn't exist for easy testing
          const newUser = await prisma.user.create({
            data: {
              email: credentials.email as string,
              password: credentials.password as string,
              name: (credentials.email as string).split("@")[0],
              role: "SINGLE"
            }
          })
          return newUser
        }

        if (user.password === credentials.password) {
          return user
        }
        return null
      }
    })
  ]
})
