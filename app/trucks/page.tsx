'use client'

import { useEffect, useState, useCallback } from 'react'
import Link from 'next/link'
import { supabase } from '@/lib/supabase'
import type { Truck } from '@/types/database'

type TruckWithCompany = Truck & { companies: { id: string; name: string } }

function fmt(d: string | null) {
  if (!d) return '—'
  return new Date(d + 'T00:00:00').toLocaleDateString('en-CA')
}

export default function TrucksPage() {
  const [trucks, setTrucks] = useState<TruckWithCompany[]>([])
  const [loading, setLoading] = useState(true)
  const [typeFilter, setTypeFilter] = useState('')
  const [truckTypes, setTruckTypes] = useState<string[]>([])

  const load = useCallback(async () => {
    setLoading(true)
    let query = supabase
      .from('trucks')
      .select('*, companies(id,name)')
      .order('next_b620_due', { ascending: true, nullsFirst: false })
    if (typeFilter) query = query.eq('truck_type', typeFilter)
    const { data } = await query
    setTrucks((data ?? []) as TruckWithCompany[])
    setLoading(false)
  }, [typeFilter])

  useEffect(() => { load() }, [load])

  useEffect(() => {
    supabase.from('trucks').select('truck_type').then(({ data }) => {
      const unique = Array.from(new Set((data ?? []).map(r => r.truck_type).filter(Boolean))) as string[]
      setTruckTypes(unique.sort())
    })
  }, [])

  const today = new Date().toISOString().split('T')[0]
  const in30 = new Date(Date.now() + 30 * 864e5).toISOString().split('T')[0]

  function rowClass(truck: TruckWithCompany) {
    if (!truck.next_b620_due) return ''
    if (truck.next_b620_due < today) return 'bg-red-50'
    if (truck.next_b620_due <= in30) return 'bg-yellow-50'
    return ''
  }
  function b620Class(truck: TruckWithCompany) {
    if (!truck.next_b620_due) return 'text-gray-400'
    if (truck.next_b620_due < today) return 'text-red-600 font-semibold'
    if (truck.next_b620_due <= in30) return 'text-orange-600 font-semibold'
    return 'text-gray-700'
  }

  return (
    <div className="p-4 md:p-6">
      <h1 className="text-2xl font-bold text-gray-900 mb-6">All Trucks</h1>

      <div className="flex flex-wrap gap-3 mb-5 items-center">
        <select
          value={typeFilter}
          onChange={e => setTypeFilter(e.target.value)}
          className="border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
        >
          <option value="">All Types</option>
          {truckTypes.map(t => <option key={t} value={t}>{t}</option>)}
        </select>
        <div className="flex items-center gap-3 text-xs text-gray-500 ml-auto">
          <span className="flex items-center gap-1.5"><span className="w-3 h-3 rounded-sm bg-red-100 border border-red-300 inline-block" /> Overdue</span>
          <span className="flex items-center gap-1.5"><span className="w-3 h-3 rounded-sm bg-yellow-100 border border-yellow-300 inline-block" /> Due ≤ 30 days</span>
        </div>
      </div>

      <div className="bg-white rounded-xl border border-gray-200 overflow-hidden">
        <div className="overflow-x-auto">
          <table className="min-w-full divide-y divide-gray-200">
            <thead className="bg-gray-50">
              <tr>
                {['Company', 'Unit #', 'Year/Make/Model', 'Type', 'Last Inspection', 'B620 Due'].map(h => (
                  <th key={h} className="px-4 py-3 text-left text-xs font-semibold text-gray-500 uppercase tracking-wider">{h}</th>
                ))}
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-100">
              {loading ? (
                <tr><td colSpan={6} className="px-4 py-8 text-center text-gray-400 text-sm">Loading…</td></tr>
              ) : trucks.length === 0 ? (
                <tr><td colSpan={6} className="px-4 py-8 text-center text-gray-400 text-sm">No trucks found.</td></tr>
              ) : trucks.map(t => (
                <tr key={t.id} className={rowClass(t)}>
                  <td className="px-4 py-3">
                    <Link href={`/companies/${t.companies.id}`} className="text-sm font-medium text-blue-700 hover:underline">
                      {t.companies.name}
                    </Link>
                  </td>
                  <td className="px-4 py-3 text-sm font-medium text-gray-900">{t.unit_number ?? '—'}</td>
                  <td className="px-4 py-3 text-sm text-gray-700">{[t.year, t.make, t.model].filter(Boolean).join(' ') || '—'}</td>
                  <td className="px-4 py-3 text-sm text-gray-600">{t.truck_type ?? '—'}</td>
                  <td className="px-4 py-3 text-sm text-gray-600">{fmt(t.last_inspection_date)}</td>
                  <td className={`px-4 py-3 text-sm ${b620Class(t)}`}>{fmt(t.next_b620_due)}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>
    </div>
  )
}
