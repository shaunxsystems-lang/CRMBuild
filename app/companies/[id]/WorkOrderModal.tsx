'use client'

import { useState } from 'react'
import { supabase } from '@/lib/supabase'
import type { WorkOrder, WorkOrderStatus, Truck } from '@/types/database'

interface Props {
  companyId: string
  workOrder?: WorkOrder
  trucks: Truck[]
  onClose: () => void
  onSaved: () => void
}

export default function WorkOrderModal({ companyId, workOrder, trucks, onClose, onSaved }: Props) {
  const [form, setForm] = useState({
    truck_id: workOrder?.truck_id ?? '',
    job_type: workOrder?.job_type ?? '',
    status: workOrder?.status ?? 'Quoted' as WorkOrderStatus,
    scheduled_date: workOrder?.scheduled_date ?? '',
    completed_date: workOrder?.completed_date ?? '',
    assigned_to: workOrder?.assigned_to ?? '',
    cost: workOrder?.cost?.toString() ?? '',
    notes: workOrder?.notes ?? '',
  })
  const [saving, setSaving] = useState(false)

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault()
    setSaving(true)
    const payload = {
      company_id: companyId,
      truck_id: form.truck_id || null,
      job_type: form.job_type || null,
      status: form.status,
      scheduled_date: form.scheduled_date || null,
      completed_date: form.completed_date || null,
      assigned_to: form.assigned_to || null,
      cost: form.cost ? parseFloat(form.cost) : null,
      notes: form.notes || null,
    }
    if (workOrder) {
      await supabase.from('work_orders').update(payload).eq('id', workOrder.id)
    } else {
      await supabase.from('work_orders').insert(payload)
    }
    onSaved()
  }

  return (
    <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4">
      <div className="bg-white rounded-xl shadow-xl w-full max-w-lg max-h-[90vh] overflow-y-auto">
        <div className="flex items-center justify-between px-6 py-4 border-b border-gray-200">
          <h2 className="text-lg font-semibold">{workOrder ? 'Edit Work Order' : 'Add Work Order'}</h2>
          <button onClick={onClose} className="text-gray-400 hover:text-gray-600 text-2xl leading-none">&times;</button>
        </div>
        <form onSubmit={handleSubmit} className="px-6 py-4 space-y-3">
          <div>
            <label className="block text-sm font-medium text-gray-700 mb-1">Truck / Unit</label>
            <select value={form.truck_id} onChange={e => setForm(p => ({ ...p, truck_id: e.target.value }))}
              className="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500">
              <option value="">— No specific truck —</option>
              {trucks.map(t => <option key={t.id} value={t.id}>{t.unit_number} {t.make} {t.model}</option>)}
            </select>
          </div>
          <div className="grid grid-cols-2 gap-3">
            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">Job Type</label>
              <input type="text" value={form.job_type} onChange={e => setForm(p => ({ ...p, job_type: e.target.value }))}
                placeholder="e.g. B620 Inspection"
                className="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500" />
            </div>
            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">Status</label>
              <select value={form.status} onChange={e => setForm(p => ({ ...p, status: e.target.value as WorkOrderStatus }))}
                className="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500">
                {(['Quoted','Scheduled','In Progress','Complete','Invoiced'] as WorkOrderStatus[]).map(s => <option key={s}>{s}</option>)}
              </select>
            </div>
          </div>
          <div className="grid grid-cols-2 gap-3">
            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">Scheduled Date</label>
              <input type="date" value={form.scheduled_date} onChange={e => setForm(p => ({ ...p, scheduled_date: e.target.value }))}
                className="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500" />
            </div>
            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">Completed Date</label>
              <input type="date" value={form.completed_date} onChange={e => setForm(p => ({ ...p, completed_date: e.target.value }))}
                className="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500" />
            </div>
          </div>
          <div className="grid grid-cols-2 gap-3">
            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">Assigned To</label>
              <input type="text" value={form.assigned_to} onChange={e => setForm(p => ({ ...p, assigned_to: e.target.value }))}
                className="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500" />
            </div>
            <div>
              <label className="block text-sm font-medium text-gray-700 mb-1">Cost ($)</label>
              <input type="number" value={form.cost} onChange={e => setForm(p => ({ ...p, cost: e.target.value }))}
                className="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500" />
            </div>
          </div>
          <div>
            <label className="block text-sm font-medium text-gray-700 mb-1">Notes</label>
            <textarea value={form.notes} onChange={e => setForm(p => ({ ...p, notes: e.target.value }))} rows={2}
              className="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500" />
          </div>
          <div className="flex justify-end gap-3 pt-2">
            <button type="button" onClick={onClose} className="px-4 py-2 text-sm text-gray-600 hover:text-gray-900">Cancel</button>
            <button type="submit" disabled={saving} className="bg-blue-600 hover:bg-blue-700 disabled:opacity-50 text-white text-sm font-medium px-5 py-2 rounded-lg">
              {saving ? 'Saving…' : 'Save'}
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}
