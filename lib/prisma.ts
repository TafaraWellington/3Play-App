import { PrismaClient } from "@prisma/client"
// import { PrismaLibSql } from "@prisma/adapter-libsql"
// import { createClient } from "@libsql/client"

// process.env.DATABASE_URL = process.env.DATABASE_URL || "file:./dev.db"

const globalForPrisma = globalThis as unknown as { prisma: PrismaClient }

// const libsql = createClient({
//   url: process.env.DATABASE_URL || "file:./dev.db",
// })
// const adapter = new PrismaLibSql(libsql as any)

export const prisma =
  globalForPrisma.prisma || new PrismaClient()

if (process.env.NODE_ENV !== "production") globalForPrisma.prisma = prisma
