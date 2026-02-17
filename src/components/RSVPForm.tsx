'use client'
import React from 'react'

export default function RSVPForm() {
  return (
    <form className="flex flex-col gap-5 mt-2">
       {/* Fields from design */}
       <div className="flex flex-col gap-2">
            <label className="text-sm font-display font-medium uppercase tracking-wide text-muted" htmlFor="name">Full Name</label>
            <input className="bg-background-dark border border-surface-highlight text-white text-sm rounded-sm p-3 placeholder:text-surface-highlight/70 focus:ring-0 focus:border-primary focus:border-2 transition-all outline-none font-mono uppercase" id="name" placeholder="ENTER YOUR NAME" type="text"/>
        </div>
        <div className="flex flex-col gap-2">
            <label className="text-sm font-display font-medium uppercase tracking-wide text-muted" htmlFor="email">Email Address</label>
            <input className="bg-background-dark border border-surface-highlight text-white text-sm rounded-sm p-3 placeholder:text-surface-highlight/70 focus:ring-0 focus:border-primary focus:border-2 transition-all outline-none font-mono uppercase" id="email" placeholder="ENTER YOUR EMAIL" type="email"/>
        </div>
        <div className="flex flex-col gap-2">
            <label className="text-sm font-display font-medium uppercase tracking-wide text-muted">Ticket Type</label>
            <div className="grid grid-cols-2 gap-3">
                <button className="border-2 border-primary bg-primary/10 py-3 text-sm font-bold text-white uppercase tracking-wide rounded-sm font-display" type="button">General Entry</button>
                <button className="border border-surface-highlight bg-background-dark py-3 text-sm font-medium text-muted uppercase tracking-wide rounded-sm hover:border-muted transition-colors font-display" type="button">VIP Access</button>
            </div>
        </div>
        <div className="flex items-center gap-3 py-2">
            <input className="size-4 rounded-sm border-surface-highlight bg-background-dark text-primary focus:ring-offset-background-dark focus:ring-primary" id="terms" type="checkbox"/>
            <label className="text-xs text-muted leading-tight" htmlFor="terms">I agree to the <a className="text-white hover:text-primary underline" href="#">House Rules</a> and code of conduct for match day events.</label>
        </div>
        <button className="w-full bg-primary hover:bg-primary-dark text-white font-display font-bold text-lg uppercase tracking-wider py-4 rounded-sm transition-all transform active:scale-[0.98] border-glow mt-2" type="button">
            Claim Spot
        </button>
    </form>
  )
}
