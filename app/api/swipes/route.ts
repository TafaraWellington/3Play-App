import { auth } from "@/auth"
import { prisma } from "@/lib/prisma"
import { NextResponse } from "next/server"

export async function POST(req: Request) {
  const session = await auth()
  
  if (!session?.user?.id) {
    return new NextResponse("Unauthorized", { status: 401 })
  }

  const { targetId, liked } = await req.json()

  if (!targetId) {
    return new NextResponse("Missing targetId", { status: 400 })
  }

  try {
    // 1. Get the current user's profile
    const userProfile = await prisma.profile.findUnique({
      where: { userId: session.user.id }
    })

    if (!userProfile) {
      return new NextResponse("Profile not found", { status: 404 })
    }

    // 2. Create the swipe
    const swipe = await prisma.swipe.upsert({
      where: {
        swiperId_swipedId: {
          swiperId: userProfile.id,
          swipedId: targetId
        }
      },
      update: { liked },
      create: {
        swiperId: userProfile.id,
        swipedId: targetId,
        liked
      }
    })

    // 3. Check for a mutual match if liked
    let isMatch = false
    if (liked) {
      const mutualSwipe = await prisma.swipe.findUnique({
        where: {
          swiperId_swipedId: {
            swiperId: targetId,
            swipedId: userProfile.id
          }
        }
      })

      if (mutualSwipe?.liked) {
        isMatch = true
        // Create a match record
        await prisma.match.upsert({
          where: {
            profile1Id_profile2Id: {
              profile1Id: userProfile.id < targetId ? userProfile.id : targetId,
              profile2Id: userProfile.id < targetId ? targetId : userProfile.id
            }
          },
          update: {},
          create: {
            profile1Id: userProfile.id < targetId ? userProfile.id : targetId,
            profile2Id: userProfile.id < targetId ? targetId : userProfile.id
          }
        })
      }
    }

    return NextResponse.json({ success: true, isMatch })
  } catch (error) {
    console.error("Swipe error:", error)
    return new NextResponse("Internal Error", { status: 500 })
  }
}
