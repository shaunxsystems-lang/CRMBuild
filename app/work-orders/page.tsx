'use client'

import { useEffect, useState, useCallback } from 'react'
import Link from 'next/link'
import { supabase } from '@/lib/supabase'
import type { WorkOrder, WorkOrderStatus } from '@/types/database'
import { StatusBadge } from '@/components/Badge'

type WORow = WorkOrder & {
  companies: { id: string; name: string }
  trucks: { unit_number: string | null } | null
}

const STATUSES: WorkOrderStatus[] = ['Quoted', 'Scheduled', 'In Progress', 'Complete', 'Invoiced']

function fmt(d: string | null) {
  if (!d) return '—'
  return new Date(d + 'T00:00:00').toLocaleDateString('en-CA')
}
function fmtMoney(n: number | null) {
  if (n == null) return '—'
  return '$' + n.toLocaleString('en-CA', { minimumFractionDigits: 0 })
}

export default function WorkOrdersPage() {
  const [rows, setRows] = useState<WORow[]>([])
  const [loading, setLoading] = useState(true)
  const [statusFilter, setStatusFilter] = useState('')

  const load = useCallback(async () => {
    setLoading(true)
    let query = supabase
      .from('work_orders')
      .select('*, companies(id,name), trucks(unit_number)')
      .order('scheduled_date', { ascending: false })
    if (statusFilter) query = query.eq('status', statusFilter)
    const { data } = await query
    setRows((data ?? []) as WORow[])
    setLoading(false)
  }, [statusFilter])

  useEffect(() => { load() }, [load])

  return (
    <div className="p-4 md:p-6">
      <h1 className="text-2xl font-bold text-gray-900 mb-6">Work Orders</h1>

      <div className="flex flex-wrap gap-3 mb-5">
        <select
          value={statusFilter}
          onChange={e => setStatusFilter(e.target.value)}
          className="border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
        >
          <option value="">All Statuses</option>
          {STATUSES.map(s => <option key={s} value={s}>{s}</option>)}
        </select>
      </div>

      <div className="bg-white rounded-xl border border-gray-200 overflow-hidden">
        <div className="overflow-x-auto">
          <table className="min-w-full divide-y divide-gray-200">
            <thead className="bg-gray-50">
              <tr>
                {['Company', 'Truck', 'Job Type', 'Status', 'Scheduled', 'Assigned To', 'Cost'].map(h => (
                  <th key={h} className="px-4 py-3 text-left text-xs font-semibold text-gray-500 uppercase tracking-wider">{h}</th>
                ))}
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-100">
              {loading ? (
                <tr><td colSpan={7} className="px-4 py-8 text-center text-gray-400 text-sm">Loading…</td></tr>
              ) : rows.length === 0 ? (
                <tr><td colSpan={7} className="px-4 py-8 text-center text-gray-400 text-sm">No work orders found.</td></tr>
              ) : rows.map(w => (
                <tr key={w.id} className="hover:bg-gray-50">
                  <td className="px-4 py-3">
                    <Link href={`/companies/${w.companies.id}`} className="text-sm font-medium text-blue-700 hover:underline">
                      {w.companies.name}
                    </Link>
                  </td>
                  <td className="px-4 py-3 text-sm text-gray-600">{w.trucks?.unit_number ?? '—'}</td>
                  <td className="px-4 py-3 text-sm text-gray-800">{w.job_type ?? '—'}</td>
                  <td className="px-4 py-3"><StatusBadge status={w.status} /></td>
                  <td className="px-4 py-3 text-sm text-gray-600">{fmt(w.scheduled_date)}</td>
                  <td className="px-4 py-3 text-sm text-gray-600">{w.assigned_to ?? '—'}</td>
                  <td className="px-4 py-3 text-sm text-gray-600">{fmtMoney(w.cost)}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>
    </div>
  )
}
