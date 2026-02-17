'use client'
import React, { useState } from 'react'
import Link from 'next/link'

export default function VotingResultsPage() {
    // Dummy stats
    const [stats] = useState([
        { name: 'Mo Salah', percent: 45, rank: 1, image: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCimkZFSIsrsXrU6Ul-6f6d2j6jMDr0jkaK91L6StKcA_2bCK5pP55UrVraDfkqCyngdfBvfRhLmmoQDYB7PMkqPNtYIiDZNXYPSqmn8QE4d8dsTKHjl9fcswFqEIe_nMqEQv0jtQ2VmmSS5OVYR4GUDK37QqJ6wYUJ5f-tgw93sHzWODbrCKVjwhSh31FePgjVKaM8xgMRRMmw3smOLfnptRPuWCgcYGl5dqc5KZHHHkFnMqFzADhcKbnLr22QAu9AxueI6coqHkJe' },
        { name: 'Alexander-Arnold', percent: 30, rank: 2 },
        { name: 'Darwin Nunez', percent: 15, rank: 3 },
        { name: 'Alisson Becker', percent: 10, rank: 4 },
    ])

    return (
        <div className="bg-background-light dark:bg-background-dark text-[#F6F6F6] font-body h-screen flex items-center justify-center overflow-hidden relative">
            {/* Background Context (Blurred) */}
            <div className="absolute inset-0 bg-[url('https://images.unsplash.com/photo-1518605348400-ae05b42df528?q=80&w=2000&auto=format&fit=crop')] bg-cover bg-center opacity-20 blur-sm pointer-events-none"></div>
            <div className="absolute inset-0 bg-background-dark/80 pointer-events-none"></div>

            {/* Main Container */}
            <div className="relative w-full max-w-md h-[800px] max-h-screen flex flex-col bg-[#121212] border-x border-[#333] shadow-2xl overflow-hidden">
                {/* Grit Texture */}
                <div className="absolute inset-0 bg-[url('/noise.svg')] pointer-events-none z-0 mix-blend-overlay opacity-10"></div>

                {/* Header */}
                <div className="relative z-10 flex items-center justify-between px-6 py-4 border-b border-[#333] bg-[#0D0D0D]">
                    <div className="flex flex-col">
                        <h2 className="text-white font-display font-bold text-2xl tracking-wide uppercase leading-none">Man of the Match</h2>
                        <span className="text-lfc-teal text-xs font-mono mt-1 tracking-wider uppercase">Live Voting Results</span>
                    </div>
                    <Link href="/hq" className="text-muted hover:text-white transition-colors">
                        <span className="material-symbols-outlined">close</span>
                    </Link>
                </div>

                {/* Content */}
                <div className="relative z-10 flex-1 overflow-y-auto p-0 flex flex-col custom-scrollbar">
                    {/* Leader Section */}
                    <div className="relative h-64 w-full bg-gradient-to-b from-[#1A1A1A] to-[#0D0D0D] flex items-end justify-center overflow-hidden border-b border-[#333] group">
                        <div className="absolute bottom-0 left-1/2 -translate-x-1/2 w-48 h-48 bg-primary/20 rounded-full blur-3xl group-hover:bg-primary/30 transition-all duration-700"></div>
                        <img
                            src={stats[0].image}
                            alt="Leader"
                            className="relative z-10 h-full w-auto object-cover object-top mask-image-gradient"
                            style={{ maskImage: 'linear-gradient(to bottom, black 80%, transparent 100%)', WebkitMaskImage: 'linear-gradient(to bottom, black 80%, transparent 100%)' }}
                        />
                        <div className="absolute top-4 right-4 bg-lfc-teal/10 border border-lfc-teal/40 px-3 py-1 rounded-sm flex items-center gap-2 backdrop-blur-sm">
                            <span className="material-symbols-outlined text-lfc-teal text-sm">trophy</span>
                            <span className="text-lfc-teal font-display font-bold text-sm tracking-wide">LEADER</span>
                        </div>
                        <div className="absolute bottom-4 left-0 w-full text-center z-20">
                            <h1 className="font-display font-bold text-5xl uppercase text-white drop-shadow-md tracking-tight">SALAH</h1>
                            <div className="flex justify-center items-center gap-2 mt-1">
                                <span className="bg-primary text-white font-mono text-xs px-1.5 py-0.5 rounded-sm">FWD</span>
                                <span className="text-muted text-sm font-medium">Liverpool FC</span>
                            </div>
                        </div>
                    </div>

                    {/* Stats & Progress Bars */}
                    <div className="p-6 space-y-6">
                        {stats.map((player, idx) => (
                            <div key={idx} className={`flex flex-col gap-2 ${idx > 0 ? `opacity-${100 - (idx * 20)} hover:opacity-100 transition-opacity` : ''}`}>
                                <div className="flex justify-between items-end text-sm">
                                    <div className="flex items-center gap-3">
                                        <span className={`font-display text-2xl font-bold w-6 ${idx === 0 ? 'text-white' : 'text-muted'}`}>0{player.rank}</span>
                                        <span className={`font-display text-xl tracking-wide uppercase ${idx === 0 ? 'text-white' : 'text-[#D1D5DB]'}`}>{player.name}</span>
                                    </div>
                                    <span className={`font-mono font-bold ${idx === 0 ? 'text-primary text-lg' : 'text-muted'}`}>{player.percent}%</span>
                                </div>
                                {/* Bar Container */}
                                <div className={`h-${idx === 0 ? '8' : '4'} bg-[#1A1A1A] w-full relative skew-x-[-12deg] overflow-hidden border border-[#333]`}>
                                    <div
                                        className={`absolute top-0 left-0 h-full flex items-center justify-end pr-2 transition-all duration-1000 ${idx === 0 ? 'bg-primary' : 'bg-primary/' + (60 - (idx * 20))}`}
                                        style={{ width: `${player.percent}%` }}
                                    >
                                        {idx === 0 && <div className="h-full w-1 bg-white/20 absolute right-0 top-0"></div>}
                                    </div>
                                </div>
                            </div>
                        ))}
                    </div>
                </div>

                {/* Footer */}
                <div className="relative z-10 bg-[#0A0A0A] border-t border-[#333] p-4">
                    <div className="flex items-center justify-between mb-3">
                        <div className="flex items-center gap-2">
                            <div className="w-2 h-2 rounded-full bg-primary animate-pulse"></div>
                            <span className="text-primary font-bold font-mono text-xs tracking-widest uppercase">Live Polling</span>
                        </div>
                        <div className="text-right">
                            <span className="text-muted text-xs font-mono block">TOTAL VOTES</span>
                            <span className="text-white text-lg font-mono font-bold tracking-tight">4,203</span>
                        </div>
                    </div>
                    <button className="w-full bg-[#1A1A1A] hover:bg-[#262626] border border-[#333] hover:border-primary text-white font-display uppercase font-bold py-3 tracking-wider transition-all duration-200 flex items-center justify-center gap-2 group">
                        <span>Share Results</span>
                        <span className="material-symbols-outlined text-sm group-hover:translate-x-1 transition-transform">share</span>
                    </button>
                </div>
            </div>
        </div>
    )
}
