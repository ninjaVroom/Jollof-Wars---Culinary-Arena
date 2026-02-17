import React from 'react'
import { getPayload } from 'payload'
import config from '@/payload.config'
import RSVPForm from '../../../components/RSVPForm'
import Link from 'next/link'

export default async function FixturePage({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params
  let fixture: any = null

  try {
      const payload = await getPayload({ config })
      if (id && id !== 'detail' && id.length > 5) {
          fixture = await payload.findByID({
              collection: 'fixtures',
              id,
          })
      }
  } catch (e) {
      console.log("Fixture fetch error:", e)
  }

  // Fallback dummy data if not found
  if (!fixture) {
      fixture = {
          opponent: 'Man Utd',
          date: new Date('2024-03-05T16:30:00Z').toISOString(),
          venue: 'ANFIELD STADIUM',
          league: 'Premier League',
          status: 'upcoming'
      }
  }

  return (
    <div className="bg-background-light dark:bg-background-dark font-body text-white min-h-screen flex flex-col relative">
        <div className="fixed inset-0 pointer-events-none z-50 bg-[url('/noise.svg')] mix-blend-overlay opacity-50"></div>
        {/* Navigation */}
        <header className="flex items-center justify-between whitespace-nowrap border-b border-solid border-surface-highlight bg-background-dark/95 backdrop-blur px-10 py-3 sticky top-0 z-40">
            <div className="flex items-center gap-4 text-white">
                <span className="material-symbols-outlined text-3xl text-primary">sports_soccer</span>
                <h2 className="text-white text-2xl font-display font-bold uppercase tracking-wider">The Kop's Roar</h2>
            </div>
             <div className="flex flex-1 justify-end gap-8 items-center">
                <div className="hidden md:flex items-center gap-9">
                    <Link className="text-white text-sm font-display font-medium uppercase tracking-wide hover:text-primary transition-colors" href="/">The Tunnel</Link>
                    <Link className="text-white text-sm font-display font-medium uppercase tracking-wide hover:text-primary transition-colors" href="/hq">Matchday HQ</Link>
                    <Link className="text-primary text-sm font-display font-bold uppercase tracking-wide border-b-2 border-primary pb-0.5" href="#">Events</Link>
                    <Link className="text-white text-sm font-display font-medium uppercase tracking-wide hover:text-primary transition-colors" href="/gantry">The Gantry</Link>
                </div>
            </div>
        </header>

        <main className="flex-1 flex justify-center w-full px-6 py-12">
            <div className="w-full max-w-[1200px] flex flex-col gap-10">
                {/* Match Header Section */}
                <section className="flex flex-col gap-6 border-b border-surface-highlight pb-8">
                    <div className="flex flex-col gap-2">
                        <div className="flex items-center gap-3">
                            <span className="px-2 py-0.5 bg-primary/20 text-primary border border-primary/30 text-xs font-mono tracking-wider rounded-sm uppercase">UPCOMING FIXTURE</span>
                            <span className="text-muted text-sm font-mono tracking-wide uppercase">{fixture.league} • Matchday 26</span>
                        </div>
                        <h1 className="text-5xl md:text-7xl lg:text-[5rem] font-display font-bold uppercase leading-[0.9] tracking-tighter text-white text-glow">
                             Liverpool FC <span className="text-muted mx-2 font-light">vs</span> {fixture.opponent}
                         </h1>
                    </div>
                    {/* Meta Data Bar */}
                    <div className="flex flex-wrap items-center gap-x-8 gap-y-4 text-muted border-t border-surface-highlight pt-6">
                        <div className="flex items-center gap-3">
                            <span className="material-symbols-outlined text-primary">calendar_today</span>
                            <span className="font-mono text-sm tracking-wide text-white">{new Date(fixture.date).toLocaleDateString('en-GB', { weekday: 'short', day: '2-digit', month: 'short', year: 'numeric' }).toUpperCase()}</span>
                        </div>
                        <div className="h-4 w-px bg-surface-highlight"></div>
                        <div className="flex items-center gap-3">
                            <span className="material-symbols-outlined text-primary">schedule</span>
                            <span className="font-mono text-sm tracking-wide text-white">{new Date(fixture.date).toLocaleTimeString('en-GB', { hour: '2-digit', minute: '2-digit' })} GMT (KO)</span>
                        </div>
                        <div className="h-4 w-px bg-surface-highlight"></div>
                        <div className="flex items-center gap-3">
                            <span className="material-symbols-outlined text-primary">stadium</span>
                            <span className="font-mono text-sm tracking-wide text-white uppercase">{fixture.venue}</span>
                        </div>
                         <div className="h-4 w-px bg-surface-highlight"></div>
                        <div className="flex items-center gap-3">
                            <span className="material-symbols-outlined text-primary">cloud</span>
                            <span className="font-mono text-sm tracking-wide text-white">12°C, OVERCAST</span>
                        </div>
                    </div>
                </section>

                <div className="grid grid-cols-1 lg:grid-cols-12 gap-10">
                    {/* Left Column: Venue & Map (7 Cols) */}
                    <div className="lg:col-span-7 flex flex-col gap-8">
                         <div className="flex flex-col gap-4">
                            <h3 className="text-2xl font-display font-bold uppercase text-white tracking-wide border-l-4 border-primary pl-4">Meet-Up Location</h3>
                            <p className="text-muted leading-relaxed max-w-2xl">
                                Join the official chapter meet-up at The Sandon. The birthplace of Liverpool FC. We've reserved the main hall for all members. Pre-match anthems start at 14:00 sharp.
                            </p>
                            <div className="grid grid-cols-1 sm:grid-cols-2 gap-4 mt-2">
                                <div className="bg-surface p-4 rounded-sm border border-surface-highlight">
                                    <div className="text-muted text-xs font-mono uppercase mb-1">Venue</div>
                                    <div className="text-white font-display text-lg font-medium tracking-wide">The Sandon Complex</div>
                                </div>
                                <div className="bg-surface p-4 rounded-sm border border-surface-highlight">
                                    <div className="text-muted text-xs font-mono uppercase mb-1">Address</div>
                                    <div className="text-white font-display text-lg font-medium tracking-wide">178 Oakfield Rd, Liverpool</div>
                                </div>
                            </div>
                        </div>
                         <div className="w-full aspect-video bg-surface rounded-sm border border-surface-highlight overflow-hidden relative group">
                            <div className="absolute inset-0 bg-cover bg-center opacity-60 group-hover:opacity-80 transition-opacity duration-500 grayscale invert contrast-125" style={{ backgroundImage: "url('https://lh3.googleusercontent.com/aida-public/AB6AXuA39BmqNbrEWURSKfs6pCoDlQ9HMvXkHlCBjKJ7YZ5nmlCgM9TkMZJCcFtvjLDnDkpmku70GijcMvuzOoCyD4BhVORCt4T_-R-gr3tgOp01_UgFRJlRvgr3xiF1XiIae3Ka-swo7W9bdZRpscf84ZU190YUkGBm4nqHOeQkn-QcdpP_GJGme5x_X2oCYYau4E7M25us7mEIBo1xuDrzMS6z23W-m-q6RVhGjyLvmA8zm0JfEPOtItjO0N7D_lT4Lmd8fTEJ0DzPyBuh')" }}></div>
                             <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 flex flex-col items-center">
                                <div className="w-8 h-8 bg-primary rounded-full flex items-center justify-center shadow-glow animate-pulse">
                                    <span className="material-symbols-outlined text-white text-sm">location_on</span>
                                </div>
                                <div className="mt-2 bg-black/80 px-2 py-1 text-xs font-mono text-white rounded-sm border border-surface-highlight backdrop-blur-sm">
                                    THE SANDON
                                </div>
                            </div>
                         </div>
                    </div>

                     {/* Right Column: RSVP Console (5 Cols) */}
                    <div className="lg:col-span-5">
                        <div className="sticky top-24 bg-surface rounded-sm border border-surface-highlight p-8 flex flex-col gap-6 shadow-2xl shadow-black/50">
                            <div className="flex items-center justify-between">
                                <h3 className="text-2xl font-display font-bold uppercase text-white tracking-wide">Secure Your Spot</h3>
                                <span className="w-3 h-3 rounded-full bg-lfc-teal shadow-[0_0_10px_#00B2A9]"></span>
                            </div>
                             <div className="flex flex-col gap-2">
                                <div className="flex justify-between items-end font-mono">
                                    <span className="text-lfc-teal font-bold text-lg">112 CONFIRMED</span>
                                    <span className="text-muted text-sm">/ 150 CAPACITY</span>
                                </div>
                                <div className="w-full h-2 bg-surface-highlight rounded-full overflow-hidden">
                                    <div className="h-full bg-lfc-teal w-[75%] shadow-[0_0_10px_#00B2A9]"></div>
                                </div>
                                <p className="text-xs text-muted mt-1 flex items-center">
                                    <span className="material-symbols-outlined text-xs align-middle mr-1 text-primary">local_fire_department</span>
                                    Filling up fast! Only 38 spots remaining.
                                </p>
                            </div>
                            <RSVPForm />
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
  )
}
