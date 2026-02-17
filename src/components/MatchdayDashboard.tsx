'use client'
import React, { useState } from 'react'
import Image from 'next/image'
import Link from 'next/link'

// Define interfaces if not imported from payload-types
interface Player {
    name: string
    number: string
    stats?: string
    image?: string | any // payload media
}

interface Fixture {
    opponent: string
    date: string
    status: string
    scoreHome?: number
    scoreAway?: number
    timeline?: any[]
}

export default function MatchdayDashboard({ fixture, players }: { fixture: Fixture, players: Player[] }) {
    const [activeTab, setActiveTab] = useState('voting')
    const [selectedPlayer, setSelectedPlayer] = useState<number | null>(null)
    const [showOverlay, setShowOverlay] = useState(false)

    return (
        <div className="flex flex-col h-screen bg-background-light dark:bg-background-dark text-white font-body overflow-hidden">
            {/* Sticky Scoreboard Ribbon */}
            <header className="flex-none h-20 bg-surface border-b border-[#333] flex items-center justify-between px-4 lg:px-8 z-50 relative shadow-glow shrink-0">
                {/* Left Team */}
                <div className="flex items-center gap-4 flex-1">
                    <div className="h-12 w-12 lg:h-16 lg:w-16 bg-white/5 rounded-full p-1 flex items-center justify-center border border-white/10">
                        <img alt="Liverpool FC Crest" className="h-full w-auto object-contain" src="https://lh3.googleusercontent.com/aida-public/AB6AXuAe2NZExbJNjp4c0Dmvks_cild0jFnqn9HLnMblxDEFsI4IBiBIaLNvSh4MqCRyfXDGOf1E209VQA0QBaAFX-dzVB_O46JYXqU-HfQ6UO0Ipxfk8-hh3d_FU8Kf6ibcIR1wB81qsYX6zDM9uamWyHUztlPbPB_pRSYm5ALsUmzM4SyMErrRKffJf6wAsuogfxsy3IZ5HD7MKT-EdVRNBxiK5k33vq52oyzZNt-gwGdun9lC1w4rI2Bh4qClLvfm_nWQQhbC9_8Jfi7T" />
                    </div>
                    <span className="hidden md:block font-display font-bold text-2xl tracking-tight uppercase">Liverpool</span>
                </div>
                {/* Center Score & Time */}
                <div className="flex flex-col items-center justify-center w-40 lg:w-64">
                    <div className="font-display font-black text-4xl lg:text-5xl tracking-widest leading-none text-white">
                        {fixture.scoreHome ?? 0} <span className="text-[#333] mx-1">-</span> {fixture.scoreAway ?? 0}
                    </div>
                    <div className="flex items-center gap-2 mt-1">
                        <span className="w-2 h-2 rounded-full bg-primary animate-pulse-slow"></span>
                        <span className="font-mono text-primary font-bold text-lg leading-none">64:12</span>
                    </div>
                </div>
                {/* Right Team */}
                <div className="flex items-center gap-4 flex-1 justify-end text-right">
                    <span className="hidden md:block font-display font-bold text-2xl tracking-tight uppercase text-muted">{fixture.opponent}</span>
                    <div className="h-12 w-12 lg:h-16 lg:w-16 bg-white/5 rounded-full p-1 flex items-center justify-center border border-white/10">
                        <img alt={`${fixture.opponent} Crest`} className="h-full w-auto object-contain" src="https://lh3.googleusercontent.com/aida-public/AB6AXuCqGfL1wjOKz9LXsHPmVv5PYik18ahjWXGuhHcW50INyn3m8nIcUQ-2XR8Vm2zkBWbaxXITXs3xBNadxCuZ5GDhd-JmN5nin6vDGUDeuHkJTg7-_TA-yNAvQdew5D1eZgcErm_c4VuDXBTXFjPpXsk34RQqMdMbeGaSHW_6CQ_rcRV31s6rzOpfUstnWDZtstzrFIk-UbZGTA4OKvpK_U2fmjd0cSzDaLUdu6_-755C-rXOMZiD2PP5FQSO5KgI56cWa4x4OJOXsB2T" />
                    </div>
                </div>
            </header>

            {/* Main Content Area */}
            <main className="flex-1 flex overflow-hidden">
                {/* Left: Match Timeline */}
                <section className="flex-1 flex flex-col border-r border-[#333] relative bg-background-dark/50 overflow-hidden">
                    <div className="p-4 border-b border-[#333] bg-surface/50 backdrop-blur-sm sticky top-0 z-10 flex justify-between items-center shrink-0">
                        <h2 className="font-display font-bold text-xl uppercase tracking-wider text-white flex items-center gap-2">
                            <span className="material-symbols-outlined text-primary">timeline</span>
                            Live Feed
                        </h2>
                        <span className="text-xs font-mono text-muted uppercase">Updates Live</span>
                    </div>
                    <div className="flex-1 overflow-y-auto p-4 space-y-6 relative custom-scrollbar">
                        {/* Vertical Line */}
                        <div className="absolute left-8 top-4 bottom-0 w-px bg-[#333] z-0"></div>

                        {fixture.timeline && fixture.timeline.map((event, idx) => (
                             <div key={idx} className={`relative z-10 flex gap-4 group ${event.type === 'SUBSTITUTION' ? 'opacity-75 hover:opacity-100 transition-opacity' : ''}`}>
                                <div className={`flex-none w-8 h-8 rounded-full flex items-center justify-center border-2 border-background-dark shadow-glow ${
                                    event.type === 'GOAL' ? 'bg-primary text-white' :
                                    event.type === 'BOOKING' ? 'bg-lfc-yellow text-black' :
                                    event.type === 'SUBSTITUTION' ? 'bg-[#333] text-muted' :
                                    'bg-[#262626] text-white'
                                }`}>
                                    <span className="material-symbols-outlined text-sm font-bold">
                                        {event.type === 'GOAL' ? 'sports_soccer' :
                                         event.type === 'BOOKING' ? 'style' :
                                         event.type === 'SUBSTITUTION' ? 'sync_alt' : 'sports'}
                                    </span>
                                </div>
                                <div className={`flex-1 bg-surface border p-4 rounded shadow-lg transition-colors ${
                                    event.type === 'GOAL' ? 'border-primary/30 group-hover:border-primary' :
                                    event.type === 'BOOKING' ? 'border-[#333] group-hover:border-lfc-yellow/50' :
                                    'border-[#333] group-hover:border-[#555]'
                                }`}>
                                    <div className="flex justify-between items-start mb-1">
                                        <span className={`font-mono font-bold ${event.type === 'GOAL' ? 'text-primary' : event.type === 'BOOKING' ? 'text-lfc-yellow' : 'text-muted'}`}>{event.time}</span>
                                        <span className={`px-2 py-0.5 rounded text-[10px] font-bold uppercase border tracking-wider ${
                                            event.type === 'GOAL' ? 'bg-primary/20 text-primary border-primary/20' :
                                            event.type === 'BOOKING' ? 'text-lfc-yellow border-transparent' :
                                            'text-muted border-transparent'
                                        }`}>{event.type}</span>
                                    </div>
                                    <h3 className="font-display font-bold text-lg text-white">{event.title}</h3>
                                    {event.subtitle && <p className="text-sm text-muted mt-1">{event.subtitle}</p>}
                                </div>
                            </div>
                        ))}
                    </div>
                </section>

                {/* Right: The Kop Console */}
                <aside className="w-[480px] hidden lg:flex flex-col bg-surface border-l border-[#333] shadow-2xl shrink-0">
                    {/* Console Tabs */}
                    <div className="flex border-b border-[#333] bg-background-dark shrink-0">
                        {['Chat', 'Voting', 'Stats'].map((tab) => (
                            <button
                                key={tab}
                                onClick={() => setActiveTab(tab.toLowerCase())}
                                className={`flex-1 py-4 text-center font-display font-bold uppercase tracking-wider transition-colors text-sm border-b-2 relative ${
                                    activeTab === tab.toLowerCase()
                                    ? 'text-primary bg-surface border-primary'
                                    : 'text-muted hover:text-white hover:bg-surface-highlight border-transparent'
                                }`}
                            >
                                {tab}
                                {tab === 'Voting' && activeTab === 'voting' && (
                                    <span className="absolute top-2 right-4 w-2 h-2 rounded-full bg-primary animate-pulse"></span>
                                )}
                            </button>
                        ))}
                    </div>

                    {/* Active Tab Content: Voting */}
                    {activeTab === 'voting' && (
                        <div className="flex-1 overflow-y-auto p-6 flex flex-col gap-6 custom-scrollbar">
                            <div className="text-center mb-2">
                                <span className="inline-block px-3 py-1 bg-primary/10 border border-primary/20 rounded text-primary text-[10px] font-mono uppercase tracking-widest mb-3">Live Poll</span>
                                <h2 className="font-display font-black text-3xl uppercase leading-none tracking-tight">Who is your<br/><span className="text-primary">Man of the Match?</span></h2>
                                <p className="text-muted text-sm mt-2">Voting closes at 85:00</p>
                            </div>

                            <div className="grid grid-cols-2 gap-4">
                                {players.map((player, idx) => (
                                    <label key={idx} className="group cursor-pointer relative">
                                        <input
                                            type="radio"
                                            name="motm"
                                            className="peer sr-only"
                                            checked={selectedPlayer === idx}
                                            onChange={() => setSelectedPlayer(idx)}
                                        />
                                        <div className="relative aspect-[3/4] rounded overflow-hidden border border-[#333] peer-checked:border-primary peer-checked:ring-1 peer-checked:ring-primary transition-all">
                                            <div className="absolute inset-0 bg-gradient-to-t from-black/90 via-black/20 to-transparent z-10"></div>
                                            <img
                                                src={typeof player.image === 'string' ? player.image : ''}
                                                alt={player.name}
                                                className="absolute inset-0 w-full h-full object-cover grayscale group-hover:grayscale-0 transition-all duration-500"
                                            />
                                            {selectedPlayer === idx && (
                                                <div className="absolute top-2 right-2 z-20 transition-opacity">
                                                    <div className="bg-primary text-white rounded-full p-1 shadow-glow">
                                                        <span className="material-symbols-outlined text-sm block">check</span>
                                                    </div>
                                                </div>
                                            )}
                                            <div className="absolute bottom-0 left-0 right-0 p-3 z-20 flex flex-col items-start">
                                                <span className="font-mono text-4xl text-white/10 font-bold absolute -top-8 right-2 group-hover:text-primary/20 transition-colors">{player.number}</span>
                                                <span className="font-display font-bold text-lg leading-none uppercase text-white group-hover:text-primary transition-colors">{player.name}</span>
                                                {player.stats && <span className="text-xs text-muted mt-1 font-mono">{player.stats}</span>}
                                            </div>
                                        </div>
                                    </label>
                                ))}
                            </div>

                            <button
                                className="mt-4 w-full bg-surface-highlight text-muted font-display font-bold text-lg py-4 uppercase tracking-widest border border-[#333] hover:bg-primary hover:text-white hover:border-primary transition-all disabled:opacity-50 disabled:cursor-not-allowed group shrink-0"
                                disabled={selectedPlayer === null}
                                onClick={() => setShowOverlay(true)}
                            >
                                <span className="group-hover:hidden">Select a Player</span>
                                <span className="hidden group-hover:inline">Cast Vote</span>
                            </button>

                            <div className="mt-4 pt-6 border-t border-[#333] shrink-0">
                                <div className="flex justify-between items-center mb-3">
                                    <span className="text-xs uppercase font-bold tracking-wider text-muted">Community Trend</span>
                                    <span className="text-xs font-mono text-lfc-teal">4,281 Votes</span>
                                </div>
                                <div className="space-y-3">
                                    <div>
                                        <div className="flex justify-between text-xs mb-1">
                                            <span className="font-bold text-white">Salah</span>
                                            <span className="font-mono text-muted">45%</span>
                                        </div>
                                        <div className="h-1.5 w-full bg-[#333] rounded-full overflow-hidden">
                                            <div className="h-full bg-primary w-[45%]"></div>
                                        </div>
                                    </div>
                                     <div>
                                        <div className="flex justify-between text-xs mb-1">
                                            <span className="font-bold text-white">Díaz</span>
                                            <span className="font-mono text-muted">32%</span>
                                        </div>
                                        <div className="h-1.5 w-full bg-[#333] rounded-full overflow-hidden">
                                            <div className="h-full bg-white/30 w-[32%]"></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    )}
                </aside>
            </main>

            {/* Voting Overlay Integration */}
             {showOverlay && (
                <div className="fixed inset-0 z-[100] flex items-center justify-center bg-black/80 backdrop-blur-sm" onClick={() => setShowOverlay(false)}>
                    <div className="bg-surface p-8 rounded border border-primary text-center max-w-lg w-full" onClick={e => e.stopPropagation()}>
                        <h2 className="text-2xl font-display font-bold text-white mb-4">VOTE CAST!</h2>
                        <p className="text-muted mb-6">Thank you for voting. View live results?</p>
                        <Link href="/voting-results" className="inline-block bg-primary text-white px-6 py-3 font-bold uppercase tracking-widest hover:bg-primary-dark">
                            View Results
                        </Link>
                    </div>
                </div>
            )}
        </div>
    )
}
