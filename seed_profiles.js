const { PrismaClient } = require('@prisma/client')

const prisma = new PrismaClient()

async function main() {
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

  console.log('Seeded profiles', user1.id, user2.id)
}

main()
  .then(async () => {
    await prisma.$disconnect()
  })
  .catch(async (e) => {
    console.error(e)
    await prisma.$disconnect()
    process.exit(1)
  })
