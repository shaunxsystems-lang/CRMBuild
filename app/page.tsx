'use client'

import { useEffect, useState } from 'react'
import Link from 'next/link'
import { supabase } from '@/lib/supabase'
import type { Task, Truck } from '@/types/database'

interface DashData {
  dealsByStage: Record<string, number>
  trucksDue: (Truck & { companies: { id: string; name: string } })[]
  openTaskCount: number
  woByStatus: Record<string, number>
  upcomingTasks: (Task & { companies: { id: string; name: string } })[]
}

function fmt(d: string | null) {
  if (!d) return '—'
  return new Date(d + 'T00:00:00').toLocaleDateString('en-CA')
}

export default function DashboardPage() {
  const [data, setData] = useState<DashData | null>(null)
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    async function load() {
      const in30 = new Date(Date.now() + 30 * 864e5).toISOString().split('T')[0]

      const [dealsRes, trucksDueRes, openTaskCountRes, woRes, upcomingTasksRes] = await Promise.all([
        supabase.from('deals').select('stage').not('stage', 'in', '("Won","Lost")'),
        supabase.from('trucks').select('*, companies(id,name)').lte('next_b620_due', in30).order('next_b620_due'),
        supabase.from('tasks').select('id', { count: 'exact' }).eq('done', false),
        supabase.from('work_orders').select('status').not('status', 'in', '("Complete","Invoiced")'),
        supabase.from('tasks').select('*, companies(id,name)').eq('done', false).order('due_date').limit(10),
      ])

      const dealsByStage: Record<string, number> = {}
      for (const d of dealsRes.data ?? []) dealsByStage[d.stage] = (dealsByStage[d.stage] ?? 0) + 1
      const woByStatus: Record<string, number> = {}
      for (const w of woRes.data ?? []) woByStatus[w.status] = (woByStatus[w.status] ?? 0) + 1

      setData({
        dealsByStage,
        trucksDue: (trucksDueRes.data ?? []) as any,
        openTaskCount: openTaskCountRes.count ?? 0,
        woByStatus,
        upcomingTasks: (upcomingTasksRes.data ?? []) as any,
      })
      setLoading(false)
    }
    load()
  }, [])

  if (loading) return <div className="p-6 text-gray-400">Loading dashboard…</div>
  if (!data) return null

  const today = new Date().toISOString().split('T')[0]

  return (
    <div className="p-4 md:p-6">
      <h1 className="text-2xl font-bold text-gray-900 mb-6">Dashboard</h1>

      {/* Summary Cards */}
      <div className="grid grid-cols-2 lg:grid-cols-4 gap-4 mb-8">
        {(['New','Contacted','Quoted'] as const).map(stage => (
          <Link key={stage} href="/pipeline" className="bg-white border border-gray-200 rounded-xl p-4 hover:border-blue-300 transition-colors">
            <p className="text-xs font-semibold text-gray-500 uppercase tracking-wide mb-1">Deals — {stage}</p>
            <p className="text-3xl font-bold text-gray-900">{data.dealsByStage[stage] ?? 0}</p>
          </Link>
        ))}
        <div className="bg-white border border-gray-200 rounded-xl p-4">
          <p className="text-xs font-semibold text-gray-500 uppercase tracking-wide mb-1">Open Tasks</p>
          <p className="text-3xl font-bold text-gray-900">{data.openTaskCount}</p>
        </div>
        {(['Quoted','Scheduled','In Progress'] as const).map(s => (
          <Link key={s} href="/work-orders" className="bg-white border border-gray-200 rounded-xl p-4 hover:border-blue-300 transition-colors">
            <p className="text-xs font-semibold text-gray-500 uppercase tracking-wide mb-1">WO — {s}</p>
            <p className="text-3xl font-bold text-gray-900">{data.woByStatus[s] ?? 0}</p>
          </Link>
        ))}
        <Link href="/trucks" className="bg-white border border-orange-200 rounded-xl p-4 hover:border-orange-400 transition-colors">
          <p className="text-xs font-semibold text-orange-500 uppercase tracking-wide mb-1">B620 Due ≤ 30 days</p>
          <p className="text-3xl font-bold text-orange-600">{data.trucksDue.length}</p>
        </Link>
      </div>

      <div className="grid md:grid-cols-2 gap-6">
        <div className="bg-white border border-gray-200 rounded-xl p-5">
          <div className="flex items-center justify-between mb-4">
            <h2 className="font-semibold text-gray-800">Upcoming Tasks</h2>
            <Link href="/tasks" className="text-xs text-blue-600 hover:underline">View all</Link>
          </div>
          {data.upcomingTasks.length === 0 ? (
            <p className="text-sm text-gray-400">No open tasks.</p>
          ) : (
            <ul className="space-y-2.5">
              {data.upcomingTasks.map(t => (
                <li key={t.id} className="flex items-start justify-between gap-2">
                  <div>
                    <p className="text-sm font-medium text-gray-900">{t.title}</p>
                    <Link href={`/companies/${t.companies.id}`} className="text-xs text-blue-600 hover:underline">{t.companies.name}</Link>
                  </div>
                  <span className={`text-xs whitespace-nowrap ${t.due_date && t.due_date < today ? 'text-red-500 font-semibold' : 'text-gray-400'}`}>
                    {fmt(t.due_date)}
                  </span>
                </li>
              ))}
            </ul>
          )}
        </div>

        <div className="bg-white border border-gray-200 rounded-xl p-5">
          <div className="flex items-center justify-between mb-4">
            <h2 className="font-semibold text-gray-800">B620 Due Soon</h2>
            <Link href="/trucks" className="text-xs text-blue-600 hover:underline">View all</Link>
          </div>
          {data.trucksDue.length === 0 ? (
            <p className="text-sm text-gray-400">No trucks due in the next 30 days.</p>
          ) : (
            <ul className="space-y-2.5">
              {data.trucksDue.slice(0, 10).map(t => (
                <li key={t.id} className="flex items-start justify-between gap-2">
                  <div>
                    <p className="text-sm font-medium text-gray-900">{t.unit_number ?? 'Unknown unit'}</p>
                    <Link href={`/companies/${t.companies.id}`} className="text-xs text-blue-600 hover:underline">{t.companies.name}</Link>
                  </div>
                  <span className={`text-xs whitespace-nowrap font-medium ${
                    t.next_b620_due && t.next_b620_due < today ? 'text-red-600' : 'text-orange-500'
                  }`}>
                    {fmt(t.next_b620_due)}
                  </span>
                </li>
              ))}
            </ul>
          )}
        </div>
      </div>
    </div>
  )
}
