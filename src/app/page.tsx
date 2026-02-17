import React from 'react'
import { getPayload } from 'payload'
import config from '@/payload.config'
import Link from 'next/link'

export default async function TunnelPage() {
  let fixtures: any[] = []

  try {
    const payload = await getPayload({ config })
    const result = await payload.find({
      collection: 'fixtures',
      sort: 'date',
      limit: 10,
    })
    fixtures = result.docs
  } catch (e) {
    console.error("Payload fetch error or empty DB:", e)
  }

  const displayFixtures = fixtures.length > 0 ? fixtures : [
    {
      id: '1',
      opponent: 'Everton',
      date: '2023-10-24T12:00:00Z',
      venue: 'Anfield, Liverpool',
      league: 'PL',
      isHome: true,
    },
    {
      id: '2',
      opponent: 'Nottm Forest',
      date: '2023-10-28T12:00:00Z',
      venue: 'Anfield, Liverpool',
      league: 'PL',
      isHome: true,
    },
    {
      id: '3',
      opponent: 'Bournemouth',
      date: '2023-11-01T12:00:00Z',
      venue: 'Vitality Stadium',
      league: 'EFL',
      isHome: false,
    },
    {
      id: '4',
      opponent: 'Luton Town',
      date: '2023-11-05T12:00:00Z',
      venue: 'Kenilworth Road',
      league: 'PL',
      isHome: false,
    },
    {
      id: '5',
      opponent: 'Brentford',
      date: '2023-11-12T12:00:00Z',
      venue: 'Anfield, Liverpool',
      league: 'PL',
      isHome: true,
    }
  ]

  return (
    <div className="flex flex-col h-screen w-full overflow-hidden bg-background-dark text-white font-display">
        {/* Header */}
        <header className="flex items-center justify-between whitespace-nowrap border-b border-[#333] bg-[#111] px-6 py-4 z-20 shadow-glow relative shrink-0">
             <div className="flex items-center gap-4 text-white">
                <span className="material-symbols-outlined text-4xl text-primary">sports_soccer</span>
                <h2 className="text-white text-2xl font-black italic tracking-tighter uppercase leading-none font-display">THE KOP'S ROAR</h2>
            </div>
             <div className="flex flex-1 justify-end gap-8 items-center">
                <div className="hidden md:flex items-center gap-9">
                    <Link href="/hq" className="text-gray-300 hover:text-white text-sm font-bold tracking-widest uppercase transition-colors">Matchday HQ</Link>
                    <Link href="/fixtures" className="text-primary text-sm font-bold tracking-widest uppercase border-b-2 border-primary pb-1">Fixtures</Link>
                    <Link href="/gantry" className="text-gray-300 hover:text-white text-sm font-bold tracking-widest uppercase transition-colors">The Gantry</Link>
                </div>
                <div className="flex items-center gap-4">
                    <span className="material-symbols-outlined text-gray-400 hover:text-white cursor-pointer">notifications</span>
                    <button className="flex min-w-[84px] cursor-pointer items-center justify-center overflow-hidden rounded-sm h-10 px-6 bg-primary hover:bg-primary-dark transition-colors text-white text-sm font-bold tracking-widest uppercase shadow-glow">
                        <span className="truncate">LOGIN</span>
                    </button>
                </div>
            </div>
        </header>

        {/* Main Content */}
        <main className="flex flex-1 flex-col lg:flex-row h-full relative overflow-hidden">
            {/* Left Hero */}
            <section className="relative lg:w-[60%] w-full h-full flex flex-col items-center justify-center text-center p-8 group overflow-hidden">
                <div className="absolute inset-0 z-0 bg-cover bg-center transition-transform duration-1000 group-hover:scale-105" style={{ backgroundImage: "url('https://lh3.googleusercontent.com/aida-public/AB6AXuDySX1mW2wwzyCfBTmU9WwQhoQOyRiIbOd60Umn6OOwhbDCAi4vlzYTWGxf2WInFVME4MsntJMCOTNznBdjmEgiclehRmgqkt5B0xJm8uN6NcrDiaqUtJj0ycrDCoSG11_WWFChn2o0GV8WvCIu5j8PeF-8catIZaN31AE8G29N5tLBQTp5LFSLxyb-oeoZij3vK-pmczj6RrqmV-RxUeDsk7PnqyGrSve1-lRGBmhoUczrRBwiDIQALld4DVMJGZv7Wu0Lf3pvow53')" }}></div>
                <div className="absolute inset-0 z-0 bg-gradient-to-t from-background-dark via-background-dark/80 to-transparent"></div>

                <div className="relative z-10 flex flex-col items-center gap-2 max-w-4xl">
                     <div className="flex items-center gap-2 mb-4">
                        <span className="h-px w-12 bg-primary"></span>
                        <span className="text-lfc-teal font-mono text-sm tracking-[0.2em] uppercase font-bold">Premier League • Matchweek 12</span>
                        <span className="h-px w-12 bg-primary"></span>
                    </div>
                    <h1 className="text-5xl md:text-7xl lg:text-8xl font-black italic uppercase tracking-tighter leading-none text-white drop-shadow-2xl font-display">
                        <span className="block opacity-50 text-4xl mb-[-10px] lg:mb-[-20px] text-white/20">NEXT MATCH IN</span>
                        02 : 14 : 33
                    </h1>
                     <div className="flex flex-col md:flex-row items-center gap-8 mt-6 opacity-90">
                        <div className="text-center">
                            <span className="block text-4xl font-bold font-display">LIV</span>
                        </div>
                        <div className="text-2xl font-black text-primary font-display">VS</div>
                        <div className="text-center">
                            <span className="block text-4xl font-bold font-display text-gray-400">MUN</span>
                        </div>
                    </div>
                     <div className="mt-10 flex flex-col gap-4 w-full max-w-xs">
                        <button className="relative w-full h-14 bg-primary hover:bg-primary-dark text-white text-lg font-black tracking-widest uppercase skew-x-[-10deg] transition-all hover:skew-x-[-12deg] shadow-glow group/btn">
                            <span className="inline-block skew-x-[10deg] group-hover/btn:skew-x-[12deg] font-display">RSVP NOW</span>
                        </button>
                        <div className="text-center text-muted text-xs font-mono uppercase tracking-widest">
                            Anfield • Kickoff 20:00 GMT
                        </div>
                    </div>
                </div>
            </section>

            {/* Right Ticker */}
            <aside className="relative lg:w-[40%] w-full h-full bg-surface border-l border-[#333] flex flex-col z-20 overflow-hidden">
                <div className="p-6 border-b border-[#333] bg-[#151515] flex justify-between items-end shrink-0">
                    <div>
                        <h3 className="text-muted text-xs font-mono tracking-widest uppercase mb-1">Schedule</h3>
                        <h2 className="text-3xl font-black italic tracking-tighter uppercase text-white font-display">UPCOMING FIXTURES</h2>
                    </div>
                     <button className="text-primary hover:text-white text-xs font-bold uppercase tracking-wider flex items-center gap-1 transition-colors font-body">
                        View All <span className="material-symbols-outlined text-sm">arrow_forward</span>
                    </button>
                </div>

                <div className="flex-1 overflow-y-auto scrollbar-hide p-0">
                    {displayFixtures.map((fixture: any, i) => (
                        <Link href={`/fixtures/${fixture.id}`} key={i} className="group relative p-6 border-b border-[#2a2a2a] bg-surface hover:bg-surface-highlight transition-all cursor-pointer block">
                             <div className="absolute left-0 top-0 bottom-0 w-1 bg-transparent group-hover:bg-primary transition-colors"></div>
                             <div className="flex items-center gap-5">
                                <div className="flex flex-col items-center justify-center w-14 h-14 bg-[#111] border border-[#333] rounded-sm group-hover:border-lfc-teal/50 transition-colors">
                                    <span className="text-lfc-teal text-xs font-black uppercase font-display">{new Date(fixture.date).toLocaleString('default', { month: 'short' }).toUpperCase()}</span>
                                    <span className="text-white text-xl font-bold leading-none font-display">{new Date(fixture.date).getDate()}</span>
                                </div>
                                <div className="flex-1 min-w-0">
                                    <div className="flex items-center justify-between mb-1">
                                        <h4 className="text-white text-lg font-bold uppercase tracking-tight truncate font-display">{fixture.opponent}</h4>
                                        <span className="text-xs font-mono text-gray-500 bg-[#111] px-2 py-0.5 rounded-sm border border-[#333]">{fixture.league || 'PL'}</span>
                                    </div>
                                    <div className="flex items-center gap-2 text-muted text-sm font-medium font-body">
                                        <span className="material-symbols-outlined text-sm text-primary">location_on</span>
                                        <span className="truncate">{fixture.venue || 'Anfield'}</span>
                                    </div>
                                </div>
                                <div className="text-[#333] group-hover:text-primary transition-colors">
                                    <span className="material-symbols-outlined">chevron_right</span>
                                </div>
                             </div>
                        </Link>
                    ))}
                </div>

                 <div className="p-4 border-t border-[#333] bg-[#0a0a0a] flex items-center justify-between shrink-0">
                    <div className="flex items-center gap-2">
                        <div className="w-2 h-2 rounded-full bg-lfc-teal animate-pulse"></div>
                        <span className="text-[10px] font-mono uppercase tracking-widest text-muted">System Operational</span>
                    </div>
                    <span className="text-[10px] font-mono uppercase tracking-widest text-[#444]">V 2.0.1</span>
                </div>
            </aside>
        </main>
    </div>
  )
}
