'use client'

import { useState } from 'react'
import { supabase } from '@/lib/supabase'
import type { Truck } from '@/types/database'

interface Props {
  companyId: string
  truck?: Truck
  onClose: () => void
  onSaved: () => void
}

export default function TruckModal({ companyId, truck, onClose, onSaved }: Props) {
  const [form, setForm] = useState({
    unit_number: truck?.unit_number ?? '',
    make: truck?.make ?? '',
    model: truck?.model ?? '',
    year: truck?.year?.toString() ?? '',
    vin: truck?.vin ?? '',
    truck_type: truck?.truck_type ?? '',
    last_inspection_date: truck?.last_inspection_date ?? '',
    next_b620_due: truck?.next_b620_due ?? '',
    notes: truck?.notes ?? '',
  })
  const [saving, setSaving] = useState(false)

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault()
    setSaving(true)
    const payload = {
      company_id: companyId,
      unit_number: form.unit_number || null,
      make: form.make || null,
      model: form.model || null,
      year: form.year ? parseInt(form.year) : null,
      vin: form.vin || null,
      truck_type: form.truck_type || null,
      last_inspection_date: form.last_inspection_date || null,
      next_b620_due: form.next_b620_due || null,
      notes: form.notes || null,
    }
    if (truck) {
      await supabase.from('trucks').update(payload).eq('id', truck.id)
    } else {
      await supabase.from('trucks').insert(payload)
    }
    onSaved()
  }

  const f = (label: string, key: keyof typeof form, type = 'text', placeholder = '') => (
    <div key={key}>
      <label className="block text-sm font-medium text-gray-700 mb-1">{label}</label>
      <input
        type={type}
        value={form[key]}
        onChange={e => setForm(p => ({ ...p, [key]: e.target.value }))}
        placeholder={placeholder}
        className="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
      />
    </div>
  )

  return (
    <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4">
      <div className="bg-white rounded-xl shadow-xl w-full max-w-lg max-h-[90vh] overflow-y-auto">
        <div className="flex items-center justify-between px-6 py-4 border-b border-gray-200">
          <h2 className="text-lg font-semibold">{truck ? 'Edit Truck' : 'Add Truck'}</h2>
          <button onClick={onClose} className="text-gray-400 hover:text-gray-600 text-2xl leading-none">&times;</button>
        </div>
        <form onSubmit={handleSubmit} className="px-6 py-4 space-y-3">
          <div className="grid grid-cols-2 gap-3">
            {f('Unit Number', 'unit_number', 'text', 'e.g. U-42')}
            {f('Year', 'year', 'number', 'e.g. 2019')}
          </div>
          <div className="grid grid-cols-2 gap-3">
            {f('Make', 'make', 'text', 'e.g. Kenworth')}
            {f('Model', 'model', 'text', 'e.g. T800')}
          </div>
          {f('Truck Type', 'truck_type', 'text', 'e.g. Fuel Tanker, Dump Truck, Vac Truck')}
          {f('VIN', 'vin')}
          <div className="grid grid-cols-2 gap-3">
            {f('Last Inspection Date', 'last_inspection_date', 'date')}
            {f('Next B620 Due', 'next_b620_due', 'date')}
          </div>
          <div>
            <label className="block text-sm font-medium text-gray-700 mb-1">Notes</label>
            <textarea
              value={form.notes}
              onChange={e => setForm(p => ({ ...p, notes: e.target.value }))}
              rows={2}
              className="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
            />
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
