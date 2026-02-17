import React from 'react'
import { getPayload } from 'payload'
import config from '@/payload.config'
import MatchdayDashboard from '../../components/MatchdayDashboard'

export default async function MatchdayHQPage() {
  let fixture: any = null
  let players: any[] = []

  try {
    const payload = await getPayload({ config })
    const fixtures = await payload.find({
      collection: 'fixtures',
      where: {
        status: {
          equals: 'live',
        },
      },
      limit: 1,
    })

    if (fixtures.docs.length > 0) {
      fixture = fixtures.docs[0]
    } else {
      // Fallback: get upcoming or most recent
       const recent = await payload.find({
        collection: 'fixtures',
        sort: '-date',
        limit: 1,
      })
      if (recent.docs.length > 0) fixture = recent.docs[0]
    }

    // Fetch active polls or players for voting
    const playersRes = await payload.find({
      collection: 'players',
      limit: 4, // for the console
    })
    players = playersRes.docs

  } catch (e) {
    console.error("Payload fetch error:", e)
  }

  // Dummy fallback if no data
  if (!fixture) {
     fixture = {
        opponent: 'Man Utd',
        date: new Date().toISOString(),
        status: 'live',
        scoreHome: 2,
        scoreAway: 1,
        timeline: [
             { time: "64'", type: "GOAL", title: "Mohamed Salah", subtitle: "Assist: Darwin Núñez", isHighlight: true },
             { time: "58'", type: "SUBSTITUTION", title: "Jota In, Gakpo Out", subtitle: null, isHighlight: false },
             { time: "49'", type: "BOOKING", title: "Casemiro", subtitle: "Foul on Szoboszlai.", isHighlight: false },
             { time: "12'", type: "GOAL", title: "Luis Díaz", subtitle: "Solo effort.", isHighlight: true },
        ]
     }
  }

  if (players.length === 0) {
      players = [
          { name: 'Salah', number: '11', stats: '1 Goal, 2 Shots', image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuC_zQYbpqAUay3rHAQ8SB5wOQuYwY5ohnBoooyLHxhfW71HMSAC5bLJyETqgb28gGT_SFkQC9-wxGj3BVP9oUXa6MesdW42g_KSiB3u3NJw7HrotI8Nnv-hNaJjMn4r9nUu3tBUUevRnoW6ma5wJQQcv4v93vTys2O4zQbHtukyg2Aw48X88V8snIlPJIB5F_Ljdwje7SUNuZ3ABvD-H3ScPOu1_BlKltpmYiJMPaguCm0gqCJ04adjOVvYjI1IGLGk6APqqlaBWv_t' },
          { name: 'Van Dijk', number: '4', stats: '92% Pass Acc', image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAATGGd9-GHP5NdBPmjGGx3W6ZNxyjm2R16xFx_upmqodBceT_R_iNM2HHXCCqd3b9zz6vZgh_d38v58XeMjjWF8gVhN6I816TOGpYiGx3qn9fHKvMiQUpw7o0p1N9Tjhc1bdyZ0fIJRqpeuJOksk1sODeLOeScyKVQHcXwtjFLMLX0l-4N3GPmszBSeuaEOxjKBFuytqhS2KkJ_uvaF0UcDgJyxjI5cPLFeTfVheax5IIJ9Uy3hICCorkRHTtHkx5wMVZbIRWeR1iM' },
          { name: 'Alisson', number: '1', stats: '3 Saves', image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCEQIyWM4fjSDhh018rqdsDb7KFTqvjJzLARhH2PFD_DMCHNb1js1QcOV0FM6g5z8IGkRV463x_RRKAvZz-kYB8YZaEhGETKivRghypobLP3B0Ie6s3kGQ1QVhhSgWJ3k5yxtI22QNefnf9ObfM6UJuUtUcsHTbfelWtXplnbvi61HrxLalD5gZsR76NrGGjlWrgiIdxClBkODTeRCODYINqdfw3354BCa124oquJ1zCFOh9kyMhvrINan0dajqKkr9yfHazHoaActX' },
          { name: 'Díaz', number: '7', stats: '1 Goal', image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCFob_LQnBvcRxO5e8B4yw-levLM21lmbK4cc2FdIPGB9eDVgM5k32sqGE9wJp2PfYsVZHCVGg6meGds1E7HQRsZfMB7aXcbgqdQuttZBy_MTNx0UzJv3xtYT3cuNPgOtqQ80gab9owA90b56u7Ac2dt_SJD5dab6z1tU1gcW5HvUU5KawtrWaBEHv-eo3bk3BzmUv2UoMLbbVgTZRPtsGXpmuPI6xtUsGXbEdybbg3PL3sRWNxNNyLRTamK26bvlH_F4K6Jv17ae1y' },
      ]
  }

  return (
    <MatchdayDashboard fixture={fixture} players={players} />
  )
}
