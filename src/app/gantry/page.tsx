import React from 'react'
import { getPayload } from 'payload'
import config from '@/payload.config'
import GantryDashboard from '../../components/GantryDashboard'

export default async function GantryPage() {
    // Fetch fixtures
    let fixtures: any[] = []
    try {
        const payload = await getPayload({ config })
        const res = await payload.find({
            collection: 'fixtures',
            limit: 20,
            sort: 'date',
        })
        fixtures = res.docs
    } catch (e) {
        console.error("Gantry fetch error:", e)
    }

    if (fixtures.length === 0) {
        // Fallback data from design
        fixtures = [
             { id: '1', opponent: 'Man Utd', isHome: true, date: '2023-12-17T16:30:00Z', venue: 'The Park Pub, Liverpool', status: 'published', rsvpCount: 142, capacity: 150 },
             { id: '2', opponent: 'Arsenal', isHome: true, date: '2023-12-23T17:30:00Z', venue: 'The Park Pub, Liverpool', status: 'published', rsvpCount: 89, capacity: 150 },
             { id: '3', opponent: 'Fulham', isHome: false, date: '2023-12-26T17:30:00Z', venue: 'TBD', status: 'draft', rsvpCount: 0, capacity: 150 },
             { id: '4', opponent: 'Newcastle', isHome: true, date: '2024-01-01T20:00:00Z', venue: 'Anfield Way Meetup', status: 'draft', rsvpCount: 0, capacity: 150 },
        ]
    }

    return <GantryDashboard fixtures={fixtures} />
}
