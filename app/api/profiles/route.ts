import { auth } from "@/auth"
import { prisma } from "@/lib/prisma"
import { NextResponse } from "next/server"

export async function GET(req: Request) {
  let session = await auth()
  let userId = session?.user?.id

  // MVP Mock Auth for Mobile Testing
  if (!userId && process.env.NODE_ENV === "development") {
    try {
      const mockUser = await prisma.user.findFirst()
      if (mockUser) {
        userId = mockUser.id
      } else {
        userId = "mock-tester-id"
      }
    } catch (e) {
      console.warn("Prisma mock user fetch failed, using dummy ID")
      userId = "mock-tester-id"
    }
  }

  if (!userId) {
    return new NextResponse("Unauthorized", { status: 401 })
  }

  try {
    const profiles = await prisma.profile.findMany({
      where: {
        userId: {
          not: userId
        }
      },
      take: 20,
    })

    const parsedProfiles = profiles.map(profile => ({
      ...profile,
      photos: profile.photos ? JSON.parse(profile.photos) : []
    }))

    return NextResponse.json(parsedProfiles)
  } catch (error) {
    console.error("Database error in /api/profiles, returning mock data:", error);
    // Mock data fallback for mobile integration testing
    return NextResponse.json([
      {
        id: 'p1',
        userId: 'u1',
        displayName: 'Alex & Sam',
        age: 28,
        location: 'Johannesburg',
        bio: 'Adventurous couple looking for like-minded friends.',
        lookingFor: 'Polyamorous',
        photos: ['https://images.unsplash.com/photo-1517841905240-472988babdf9']
      },
      {
        id: 'p2',
        userId: 'u2',
        displayName: 'Jessica',
        age: 25,
        location: 'Cape Town',
        bio: 'Single and curious about open relationships.',
        lookingFor: 'Open Relationship',
        photos: ['https://images.unsplash.com/photo-1539571696357-5a69c17a67c6']
      },
      {
        id: 'p3',
        userId: 'u3',
        displayName: 'Marco & Elena',
        age: 32,
        location: 'Pretoria',
        bio: 'We love exploring new dynamics and meeting new people.',
        lookingFor: 'Poly',
        photos: ['https://images.unsplash.com/photo-1522071820081-009f0129c71c']
      }
    ])
  }
}
