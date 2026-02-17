'use client'
import React from 'react'
import Link from 'next/link'

export default function GantryDashboard({ fixtures }: { fixtures: any[] }) {
    return (
        <div className="bg-background-light dark:bg-background-dark font-body text-white antialiased overflow-hidden h-screen flex">
            {/* Sidebar Navigation */}
            <aside className="w-64 h-full border-r border-[#333] flex flex-col bg-[#110e0f] shrink-0">
                {/* Brand Header */}
                <div className="h-20 flex items-center px-6 border-b border-[#333] bg-[#0D0D0D]">
                    <div className="flex items-center gap-3">
                        <div className="size-10 bg-primary flex items-center justify-center rounded-sm">
                            <span className="material-symbols-outlined text-white text-2xl">sports_soccer</span>
                        </div>
                        <div className="flex flex-col">
                            <h1 className="font-display font-bold text-xl tracking-wide uppercase leading-none text-white">The Gantry</h1>
                            <span className="text-xs font-mono text-lfc-teal tracking-wider mt-1">ADMIN V2.4</span>
                        </div>
                    </div>
                </div>
                {/* Navigation Links */}
                <nav className="flex-1 overflow-y-auto py-6 px-4 space-y-1">
                    <Link href="#" className="flex items-center gap-3 px-3 py-3 rounded-sm text-muted hover:bg-surface-highlight hover:text-white transition-colors group">
                        <span className="material-symbols-outlined group-hover:text-primary transition-colors">dashboard</span>
                        <span className="font-medium text-sm tracking-wide">Dashboard</span>
                    </Link>
                    <Link href="#" className="flex items-center gap-3 px-3 py-3 rounded-sm bg-surface-highlight text-white border-l-2 border-primary transition-colors group">
                        <span className="material-symbols-outlined text-primary">calendar_month</span>
                        <span className="font-medium text-sm tracking-wide">Fixtures</span>
                    </Link>
                    <Link href="#" className="flex items-center gap-3 px-3 py-3 rounded-sm text-muted hover:bg-surface-highlight hover:text-white transition-colors group">
                        <span className="material-symbols-outlined group-hover:text-primary transition-colors">poll</span>
                        <span className="font-medium text-sm tracking-wide">Live Polls</span>
                        <span className="ml-auto bg-primary text-white text-[10px] font-bold px-1.5 py-0.5 rounded-sm">LIVE</span>
                    </Link>
                     <div className="pt-4 mt-4 border-t border-[#262626]">
                        <p className="px-3 text-xs font-mono text-gray-500 uppercase mb-2">System</p>
                        <Link href="/admin" className="flex items-center gap-3 px-3 py-3 rounded-sm text-muted hover:bg-surface-highlight hover:text-white transition-colors group">
                            <span className="material-symbols-outlined group-hover:text-primary transition-colors">settings</span>
                            <span className="font-medium text-sm tracking-wide">Payload Admin</span>
                        </Link>
                    </div>
                </nav>
                 {/* User Profile */}
                <div className="p-4 border-t border-[#333] bg-[#0D0D0D]">
                    <div className="flex items-center gap-3">
                        <div className="size-8 rounded-full bg-surface-highlight bg-cover bg-center border border-[#333]" style={{ backgroundImage: "url('https://lh3.googleusercontent.com/aida-public/AB6AXuC_Dz3UArBwRbbhfxC1q1lKiacL_Tfj6jbEQNdXmuBoReFZzaquOoQ1sAV2byjXMq4CgDp0PT4lc3QT6Akk4MrBdcW47w7IaUFZ-htCaO_LqFf7mxo0v7QY5curtbF0EI5fpx_PNMO6EaFuezFiJqayeyvnxeQIQlGSvEXfsaLdAidNnJ4wZ_mQNi9DMshMwZsPHPithpMxDCkAEbjfoxckVU-jIQr8VSuOqKbLE1fWAoDYZ992RbqLLinW5CARD9GWGfEjQAmEpQJ-')" }}></div>
                        <div className="flex flex-col">
                            <span className="text-sm font-medium text-white">Jurgen K.</span>
                            <span className="text-xs text-muted">Super Admin</span>
                        </div>
                        <button className="ml-auto text-muted hover:text-white">
                            <span className="material-symbols-outlined text-xl">logout</span>
                        </button>
                    </div>
                </div>
            </aside>

            {/* Main Content Area */}
            <main className="flex-1 flex flex-col h-full overflow-hidden relative">
                {/* Background Grid Pattern */}
                <div className="absolute inset-0 z-0 opacity-[0.03] pointer-events-none" style={{ backgroundImage: "radial-gradient(#fff 1px, transparent 1px)", backgroundSize: "24px 24px" }}></div>

                {/* Header */}
                <header className="h-20 border-b border-[#333] bg-[#0D0D0D]/90 backdrop-blur flex items-center justify-between px-8 z-10 shrink-0">
                    <div>
                        <h2 className="font-display font-bold text-2xl uppercase tracking-tight text-white">Fixture Management</h2>
                        <p className="text-xs font-mono text-muted">SYSTEM STATUS: <span className="text-lfc-teal">OPERATIONAL</span> // LATENCY: 12ms</p>
                    </div>
                    {/* Stats & Actions */}
                     <div className="flex items-center gap-6">
                        <div className="flex flex-col items-end border-r border-[#333] pr-6">
                            <span className="text-[10px] font-mono text-muted uppercase tracking-widest">Next Match</span>
                            <span className="font-display font-bold text-lg text-white">LIV <span className="text-muted text-sm mx-1">vs</span> MUN</span>
                        </div>
                        <div className="flex flex-col items-end border-r border-[#333] pr-6">
                            <span className="text-[10px] font-mono text-muted uppercase tracking-widest">Active RSVPs</span>
                            <span className="font-display font-bold text-xl text-lfc-teal">342</span>
                        </div>
                        <button className="bg-surface hover:bg-surface-highlight border border-[#333] text-white px-4 py-2 rounded-sm flex items-center gap-2 transition-colors">
                            <span className="material-symbols-outlined text-sm">add</span>
                            <span className="text-sm font-medium uppercase tracking-wide">New Event</span>
                        </button>
                    </div>
                </header>

                {/* Dashboard Workspace */}
                <div className="flex-1 flex overflow-hidden p-6 gap-6 z-10">
                    {/* Left Column: Data Table */}
                    <div className="flex-[2] flex flex-col bg-surface border border-[#333] rounded-sm overflow-hidden shadow-2xl shadow-black/50">
                        {/* Toolbar */}
                         <div className="h-12 border-b border-[#333] flex items-center justify-between px-4 bg-[#151515]">
                            <div className="flex items-center gap-4">
                                <div className="relative">
                                    <span className="material-symbols-outlined absolute left-2 top-1.5 text-muted text-sm">search</span>
                                    <input className="bg-[#0D0D0D] border border-[#333] text-white text-xs pl-8 pr-3 py-1.5 rounded-sm focus:outline-none focus:border-primary w-64 placeholder-zinc-600" placeholder="Search fixtures..." type="text"/>
                                </div>
                                <div className="flex items-center gap-2">
                                    <button className="px-2 py-1 text-xs font-mono text-muted hover:text-white border border-transparent hover:border-[#333] rounded-sm transition-colors">ALL</button>
                                    <button className="px-2 py-1 text-xs font-mono text-white bg-[#262626] border border-[#333] rounded-sm transition-colors">UPCOMING</button>
                                    <button className="px-2 py-1 text-xs font-mono text-muted hover:text-white border border-transparent hover:border-[#333] rounded-sm transition-colors">PAST</button>
                                </div>
                            </div>
                             <div className="flex items-center gap-2">
                                <button className="p-1.5 hover:bg-[#262626] rounded-sm text-muted transition-colors" title="Refresh">
                                    <span className="material-symbols-outlined text-sm">refresh</span>
                                </button>
                                <button className="p-1.5 hover:bg-[#262626] rounded-sm text-muted transition-colors" title="Filter">
                                    <span className="material-symbols-outlined text-sm">filter_list</span>
                                </button>
                            </div>
                        </div>

                         {/* Table Header */}
                        <div className="grid grid-cols-12 gap-4 px-4 py-2 bg-[#0a0a0a] border-b border-[#333] text-[10px] font-mono text-muted uppercase tracking-wider select-none">
                            <div className="col-span-3">Fixture / Date</div>
                            <div className="col-span-3">Venue</div>
                            <div className="col-span-2 text-center">RSVP Count</div>
                            <div className="col-span-2 text-center">Status</div>
                            <div className="col-span-2 text-right">Actions</div>
                        </div>

                        {/* Table Body */}
                        <div className="overflow-y-auto flex-1 bg-[#0D0D0D]">
                            {fixtures.map((fixture: any, idx: number) => (
                                <div key={idx} className="grid grid-cols-12 gap-4 px-4 py-3 border-b border-[#262626] items-center hover:bg-[#1a1a1a] transition-colors group">
                                     <div className="col-span-3 flex items-center gap-3">
                                        <div className="w-8 h-8 rounded-full bg-white/10 flex items-center justify-center shrink-0 overflow-hidden">
                                            {/* Assuming logo from dummy or payload */}
                                            <span className="text-xs font-bold">{fixture.opponent ? fixture.opponent.substring(0, 1) : '?'}</span>
                                        </div>
                                        <div className="flex flex-col">
                                            <span className="text-sm font-bold text-white leading-none">{fixture.opponent} ({fixture.isHome ? 'H' : 'A'})</span>
                                            <span className="text-[10px] font-mono text-muted mt-1">{new Date(fixture.date).toLocaleDateString()} • {new Date(fixture.date).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })}</span>
                                        </div>
                                    </div>
                                    <div className="col-span-3 text-sm text-muted font-medium truncate">{fixture.venue}</div>
                                    <div className="col-span-2 text-center">
                                        <span className="font-mono text-sm text-white">{fixture.rsvpCount || 0}</span><span className="text-[10px] text-gray-600">/150</span>
                                    </div>
                                    <div className="col-span-2 flex justify-center">
                                        <span className={`inline-flex items-center px-2 py-0.5 rounded-full text-[10px] font-bold border uppercase tracking-wide ${
                                            fixture.status === 'published' || fixture.status === 'live' ? 'bg-teal-900/30 text-lfc-teal border-teal-900/50' : 'bg-zinc-800 text-zinc-400 border-zinc-700'
                                        }`}>
                                            {(fixture.status === 'published' || fixture.status === 'live') && <span className="w-1.5 h-1.5 rounded-full bg-lfc-teal mr-1.5 animate-pulse"></span>}
                                            {fixture.status || 'Draft'}
                                        </span>
                                    </div>
                                    <div className="col-span-2 flex justify-end gap-1 opacity-60 group-hover:opacity-100 transition-opacity">
                                        <button className="p-1.5 hover:bg-[#333] rounded-sm text-muted hover:text-white transition-colors">
                                            <span className="material-symbols-outlined text-sm">edit</span>
                                        </button>
                                        <button className="p-1.5 hover:bg-[#333] rounded-sm text-muted hover:text-primary transition-colors">
                                            <span className="material-symbols-outlined text-sm">delete</span>
                                        </button>
                                    </div>
                                </div>
                            ))}
                        </div>
                    </div>

                    {/* Right Column: Quick Actions Widget */}
                    <div className="flex-1 flex flex-col gap-6 min-w-[320px]">
                        {/* Poll Console (Static for now) */}
                         <div className="bg-surface border border-[#333] rounded-sm flex flex-col shadow-lg relative overflow-hidden group">
                            <div className="h-10 bg-[#151515] border-b border-[#333] flex items-center justify-between px-4">
                                <span className="font-display font-bold text-sm tracking-wide text-white flex items-center gap-2">
                                    <span className="material-symbols-outlined text-primary text-sm">podium</span>
                                    LIVE POLL CONSOLE
                                </span>
                                <div className="flex gap-1">
                                    <div className="w-1.5 h-1.5 rounded-full bg-zinc-700"></div>
                                    <div className="w-1.5 h-1.5 rounded-full bg-zinc-700"></div>
                                    <div className="w-1.5 h-1.5 rounded-full bg-zinc-700"></div>
                                </div>
                            </div>
                            <div className="p-5 flex flex-col gap-5 bg-[#0D0D0D]">
                                <div className="flex flex-col gap-2">
                                    <label className="text-[10px] font-mono text-muted uppercase tracking-wider">Poll Question</label>
                                    <input className="bg-[#1A1A1A] border border-[#333] text-white text-sm px-3 py-2 rounded-sm focus:outline-none focus:border-primary focus:ring-1 focus:ring-primary/50 transition-all font-medium" type="text" defaultValue="Who is your Man of the Match?"/>
                                </div>
                                <div className="flex flex-col gap-2">
                                    <label className="text-[10px] font-mono text-muted uppercase tracking-wider flex justify-between">
                                        <span>Options</span>
                                        <span className="text-lfc-teal cursor-pointer hover:underline">+ Add Option</span>
                                    </label>
                                    {['Mohamed Salah', 'Trent Alexander-Arnold', 'Darwin Nunez'].map((opt, i) => (
                                        <div key={i} className="flex items-center gap-2">
                                            <span className="text-xs font-mono text-zinc-600">0{i+1}</span>
                                            <input className="flex-1 bg-[#1A1A1A] border border-[#333] text-white text-sm px-3 py-2 rounded-sm focus:outline-none focus:border-primary focus:ring-1 focus:ring-primary/50 transition-all" type="text" defaultValue={opt}/>
                                            <button className="text-zinc-600 hover:text-primary"><span className="material-symbols-outlined text-sm">close</span></button>
                                        </div>
                                    ))}
                                </div>
                                <div className="pt-4 mt-2 border-t border-[#262626]">
                                    <button className="w-full h-12 relative overflow-hidden rounded-sm group active:translate-y-0.5 transition-transform bg-primary/10 hover:bg-primary/20 border-2 border-primary flex items-center justify-center gap-2">
                                        <span className="material-symbols-outlined text-primary group-hover:text-white transition-colors">broadcast_on_home</span>
                                        <span className="font-display font-bold text-lg text-primary tracking-wide group-hover:text-white transition-colors">PUSH LIVE</span>
                                    </button>
                                    <p className="text-center text-[10px] font-mono text-zinc-600 mt-2">ACTION WILL PUSH TO ALL ACTIVE CLIENTS</p>
                                </div>
                            </div>
                         </div>
                    </div>
                </div>
            </main>
        </div>
    )
}
