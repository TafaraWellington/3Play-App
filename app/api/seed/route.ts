import { prisma } from "@/lib/prisma"
import { NextResponse } from "next/server"

export async function GET() {
  if (process.env.NODE_ENV !== "development") return new NextResponse("Not allowed", { status: 403 })
  
  process.env.DATABASE_URL = "file:./dev.db"
  try {
    const user1 = await prisma.user.create({
      data: {
        email: 'mock1@test.com',
        name: 'Mock User 1',
        role: 'SINGLE',
        profile: {
          create: {
            displayName: 'Alex & Sam',
            age: 28,
            location: 'Johannesburg',
            bio: 'Adventurous couple looking for like-minded friends.',
            lookingFor: 'Polyamorous',
            photos: JSON.stringify(['https://images.unsplash.com/photo-1517841905240-472988babdf9']),
          }
        }
      }
    })

    const user2 = await prisma.user.create({
      data: {
        email: 'mock2@test.com',
        name: 'Mock User 2',
        role: 'SINGLE',
        profile: {
          create: {
            displayName: 'Jessica',
            age: 25,
            location: 'Cape Town',
            bio: 'Single and curious about open relationships.',
            lookingFor: 'Open Relationship',
            photos: JSON.stringify(['https://images.unsplash.com/photo-1539571696357-5a69c17a67c6']),
          }
        }
      }
    })

    return NextResponse.json({ success: true, seeded: [user1.id, user2.id] })
  } catch (error) {
    console.error("Seed error:", error)
    return NextResponse.json({ error: String(error) }, { status: 500 })
  }
}
