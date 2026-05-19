const { createClient } = require('@libsql/client');

const client = createClient({
  url: "file:./dev.db",
});

async function main() {
  const now = new Date().toISOString();
  
  const mockData = [
    {
      id: 'u1',
      profileId: 'p1',
      email: 'mock1@test.com',
      name: 'Mock User 1',
      displayName: 'Alex & Sam',
      age: 28,
      location: 'Johannesburg',
      bio: 'Adventurous couple looking for like-minded friends.',
      lookingFor: 'Polyamorous',
      photo: 'https://images.unsplash.com/photo-1517841905240-472988babdf9'
    },
    {
      id: 'u2',
      profileId: 'p2',
      email: 'mock2@test.com',
      name: 'Mock User 2',
      displayName: 'Jessica',
      age: 25,
      location: 'Cape Town',
      bio: 'Single and curious about open relationships.',
      lookingFor: 'Open Relationship',
      photo: 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6'
    },
    {
      id: 'u3',
      profileId: 'p3',
      email: 'mock3@test.com',
      name: 'Mock User 3',
      displayName: 'Marco & Elena',
      age: 32,
      location: 'Pretoria',
      bio: 'We love exploring new dynamics and meeting new people.',
      lookingFor: 'Poly',
      photo: 'https://images.unsplash.com/photo-1522071820081-009f0129c71c'
    }
  ];

  for (const data of mockData) {
    console.log(`Seeding ${data.email}...`);
    
    // Insert User
    await client.execute({
      sql: "INSERT OR IGNORE INTO User (id, email, name, role, subscription) VALUES (?, ?, ?, 'SINGLE', 'FREE')",
      args: [data.id, data.email, data.name]
    });

    // Insert Profile
    await client.execute({
      sql: "INSERT OR IGNORE INTO Profile (id, userId, displayName, age, location, bio, lookingFor, photos, createdAt, updatedAt) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
      args: [
        data.profileId,
        data.id,
        data.displayName,
        data.age,
        data.location,
        data.bio,
        data.lookingFor,
        JSON.stringify([data.photo]),
        now,
        now
      ]
    });
  }

  console.log('Seeded successfully with raw SQL');
}

main().catch(console.error).finally(() => client.close());
