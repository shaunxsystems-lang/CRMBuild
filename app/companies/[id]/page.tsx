'use client'

import { useEffect, useState, useCallback } from 'react'
import { useParams, useRouter } from 'next/navigation'
import { supabase } from '@/lib/supabase'
import type { Company, Contact, Truck, Deal, WorkOrder, Activity, Task } from '@/types/database'
import { TierBadge, TypeBadge, StageBadge, StatusBadge } from '@/components/Badge'
import CompanyModal from '../CompanyModal'
import ContactModal from './ContactModal'
import TruckModal from './TruckModal'
import DealModal from './DealModal'
import WorkOrderModal from './WorkOrderModal'
import ActivityModal from './ActivityModal'
import TaskModal from './TaskModal'

type Tab = 'contacts' | 'trucks' | 'deals' | 'work-orders' | 'activities' | 'tasks'

const TABS: { key: Tab; label: string }[] = [
  { key: 'contacts', label: 'Contacts' },
  { key: 'trucks', label: 'Trucks' },
  { key: 'deals', label: 'Deals' },
  { key: 'work-orders', label: 'Work Orders' },
  { key: 'activities', label: 'Activities' },
  { key: 'tasks', label: 'Tasks' },
]

function fmt(d: string | null) {
  if (!d) return '—'
  return new Date(d + 'T00:00:00').toLocaleDateString('en-CA')
}
function fmtMoney(n: number | null) {
  if (n == null) return '—'
  return '$' + n.toLocaleString('en-CA', { minimumFractionDigits: 0 })
}

export default function CompanyDetailPage() {
  const { id } = useParams<{ id: string }>()
  const router = useRouter()
  const [company, setCompany] = useState<Company | null>(null)
  const [tab, setTab] = useState<Tab>('contacts')
  const [contacts, setContacts] = useState<Contact[]>([])
  const [trucks, setTrucks] = useState<Truck[]>([])
  const [deals, setDeals] = useState<Deal[]>([])
  const [workOrders, setWorkOrders] = useState<WorkOrder[]>([])
  const [activities, setActivities] = useState<Activity[]>([])
  const [tasks, setTasks] = useState<Task[]>([])
  const [loading, setLoading] = useState(true)

  const [editCompany, setEditCompany] = useState(false)
  const [editContact, setEditContact] = useState<Contact | undefined>()
  const [showContactModal, setShowContactModal] = useState(false)
  const [editTruck, setEditTruck] = useState<Truck | undefined>()
  const [showTruckModal, setShowTruckModal] = useState(false)
  const [editDeal, setEditDeal] = useState<Deal | undefined>()
  const [showDealModal, setShowDealModal] = useState(false)
  const [editWO, setEditWO] = useState<WorkOrder | undefined>()
  const [showWOModal, setShowWOModal] = useState(false)
  const [showActivityModal, setShowActivityModal] = useState(false)
  const [showTaskModal, setShowTaskModal] = useState(false)

  const loadCompany = useCallback(async () => {
    const { data } = await supabase.from('companies').select('*').eq('id', id).single()
    setCompany(data)
  }, [id])

  const loadTab = useCallback(async (t: Tab) => {
    setLoading(true)
    if (t === 'contacts') {
      const { data } = await supabase.from('contacts').select('*').eq('company_id', id).order('is_primary', { ascending: false }).order('name')
      setContacts(data ?? [])
    } else if (t === 'trucks') {
      const { data } = await supabase.from('trucks').select('*').eq('company_id', id).order('unit_number')
      setTrucks(data ?? [])
    } else if (t === 'deals') {
      const { data } = await supabase.from('deals').select('*').eq('company_id', id).order('created_at', { ascending: false })
      setDeals(data ?? [])
    } else if (t === 'work-orders') {
      const { data } = await supabase.from('work_orders').select('*').eq('company_id', id).order('scheduled_date', { ascending: false })
      setWorkOrders(data ?? [])
    } else if (t === 'activities') {
      const { data } = await supabase.from('activities').select('*').eq('company_id', id).order('activity_date', { ascending: false })
      setActivities(data ?? [])
    } else if (t === 'tasks') {
      const { data } = await supabase.from('tasks').select('*').eq('company_id', id).order('done').order('due_date')
      setTasks(data ?? [])
    }
    setLoading(false)
  }, [id])

  useEffect(() => { loadCompany() }, [loadCompany])
  useEffect(() => { loadTab(tab) }, [tab, loadTab])

  async function deleteCompany() {
    if (!confirm('Delete this company and all its data? This cannot be undone.')) return
    await supabase.from('companies').delete().eq('id', id)
    router.push('/companies')
  }

  async function toggleTask(task: Task) {
    await supabase.from('tasks').update({ done: !task.done }).eq('id', task.id)
    loadTab('tasks')
  }

  async function deleteContact(cid: string) {
    if (!confirm('Delete this contact?')) return
    await supabase.from('contacts').delete().eq('id', cid)
    loadTab('contacts')
  }
  async function deleteTruck(tid: string) {
    if (!confirm('Delete this truck?')) return
    await supabase.from('trucks').delete().eq('id', tid)
    loadTab('trucks')
  }
  async function deleteDeal(did: string) {
    if (!confirm('Delete this deal?')) return
    await supabase.from('deals').delete().eq('id', did)
    loadTab('deals')
  }
  async function deleteWO(wid: string) {
    if (!confirm('Delete this work order?')) return
    await supabase.from('work_orders').delete().eq('id', wid)
    loadTab('work-orders')
  }
  async function deleteActivity(aid: string) {
    if (!confirm('Delete this activity?')) return
    await supabase.from('activities').delete().eq('id', aid)
    loadTab('activities')
  }
  async function deleteTask(tid: string) {
    if (!confirm('Delete this task?')) return
    await supabase.from('tasks').delete().eq('id', tid)
    loadTab('tasks')
  }

  if (!company) return <div className="p-6 text-gray-400">Loading…</div>

  return (
    <div className="p-4 md:p-6">
      {/* Header */}
      <div className="mb-6">
        <button onClick={() => router.back()} className="text-sm text-blue-600 hover:underline mb-3 inline-block">← Back</button>
        <div className="flex flex-wrap items-start gap-3 justify-between">
          <div>
            <h1 className="text-2xl font-bold text-gray-900">{company.name}</h1>
            <div className="flex flex-wrap gap-2 mt-2">
              <TypeBadge type={company.type} />
              <TierBadge tier={company.tier} />
              {company.industry && <span className="text-sm text-gray-500">{company.industry}</span>}
              {company.region && <span className="text-sm text-gray-500">· {company.region}</span>}
            </div>
            {company.address && <p className="text-sm text-gray-500 mt-1">{company.address}</p>}
            {company.notes && <p className="text-sm text-gray-600 mt-2 max-w-xl">{company.notes}</p>}
          </div>
          <div className="flex gap-2">
            <button onClick={() => setEditCompany(true)} className="text-sm border border-gray-300 hover:border-blue-400 text-gray-600 hover:text-blue-700 px-3 py-1.5 rounded-lg transition-colors">Edit</button>
            <button onClick={deleteCompany} className="text-sm border border-red-200 hover:border-red-400 text-red-500 hover:text-red-700 px-3 py-1.5 rounded-lg transition-colors">Delete</button>
          </div>
        </div>
      </div>

      {/* Tabs */}
      <div className="border-b border-gray-200 mb-5 overflow-x-auto">
        <div className="flex gap-1 min-w-max">
          {TABS.map(t => (
            <button
              key={t.key}
              onClick={() => setTab(t.key)}
              className={`px-4 py-2.5 text-sm font-medium border-b-2 transition-colors whitespace-nowrap ${
                tab === t.key
                  ? 'border-blue-600 text-blue-700'
                  : 'border-transparent text-gray-500 hover:text-gray-700'
              }`}
            >
              {t.label}
            </button>
          ))}
        </div>
      </div>

      {/* Tab Content */}
      {tab === 'contacts' && (
        <div>
          <div className="flex justify-between items-center mb-4">
            <h2 className="font-semibold text-gray-700">Contacts</h2>
            <button onClick={() => { setEditContact(undefined); setShowContactModal(true) }} className="text-sm bg-blue-600 hover:bg-blue-700 text-white px-3 py-1.5 rounded-lg">+ Add Contact</button>
          </div>
          {loading ? <p className="text-gray-400 text-sm">Loading…</p> : contacts.length === 0 ? <p className="text-gray-400 text-sm">No contacts yet.</p> : (
            <div className="space-y-2">
              {contacts.map(c => (
                <div key={c.id} className="bg-white border border-gray-200 rounded-lg px-4 py-3 flex flex-wrap items-center gap-3 justify-between">
                  <div>
                    <div className="flex items-center gap-2">
                      <span className="font-medium text-gray-900">{c.name ?? '—'}</span>
                      {c.is_primary && <span className="text-xs bg-blue-100 text-blue-700 px-1.5 py-0.5 rounded">Primary</span>}
                    </div>
                    {c.title && <p className="text-xs text-gray-500">{c.title}</p>}
                    <div className="flex gap-3 mt-1 text-xs text-gray-500">
                      {c.phone && <a href={`tel:${c.phone}`} className="hover:text-blue-600">{c.phone}</a>}
                      {c.email && <a href={`mailto:${c.email}`} className="hover:text-blue-600">{c.email}</a>}
                    </div>
                  </div>
                  <div className="flex gap-2">
                    <button onClick={() => { setEditContact(c); setShowContactModal(true) }} className="text-xs text-blue-600 hover:underline">Edit</button>
                    <button onClick={() => deleteContact(c.id)} className="text-xs text-red-500 hover:underline">Delete</button>
                  </div>
                </div>
              ))}
            </div>
          )}
        </div>
      )}

      {tab === 'trucks' && (
        <div>
          <div className="flex justify-between items-center mb-4">
            <h2 className="font-semibold text-gray-700">Trucks / Units</h2>
            <button onClick={() => { setEditTruck(undefined); setShowTruckModal(true) }} className="text-sm bg-blue-600 hover:bg-blue-700 text-white px-3 py-1.5 rounded-lg">+ Add Truck</button>
          </div>
          {loading ? <p className="text-gray-400 text-sm">Loading…</p> : trucks.length === 0 ? <p className="text-gray-400 text-sm">No trucks on file.</p> : (
            <div className="bg-white border border-gray-200 rounded-xl overflow-hidden">
              <div className="overflow-x-auto">
                <table className="min-w-full divide-y divide-gray-100">
                  <thead className="bg-gray-50">
                    <tr>
                      {['Unit #', 'Year/Make/Model', 'Type', 'Last Inspection', 'B620 Due', ''].map(h => (
                        <th key={h} className="px-4 py-2.5 text-left text-xs font-semibold text-gray-500 uppercase tracking-wider">{h}</th>
                      ))}
                    </tr>
                  </thead>
                  <tbody className="divide-y divide-gray-100">
                    {trucks.map(t => (
                      <tr key={t.id} className="hover:bg-gray-50">
                        <td className="px-4 py-2.5 text-sm font-medium">{t.unit_number ?? '—'}</td>
                        <td className="px-4 py-2.5 text-sm text-gray-700">{[t.year, t.make, t.model].filter(Boolean).join(' ') || '—'}</td>
                        <td className="px-4 py-2.5 text-sm text-gray-600">{t.truck_type ?? '—'}</td>
                        <td className="px-4 py-2.5 text-sm text-gray-600">{fmt(t.last_inspection_date)}</td>
                        <td className={`px-4 py-2.5 text-sm font-medium ${
                          t.next_b620_due && new Date(t.next_b620_due) < new Date() ? 'text-red-600' :
                          t.next_b620_due && new Date(t.next_b620_due) <= new Date(Date.now() + 30*864e5) ? 'text-orange-600' : 'text-gray-600'
                        }`}>{fmt(t.next_b620_due)}</td>
                        <td className="px-4 py-2.5 text-right">
                          <button onClick={() => { setEditTruck(t); setShowTruckModal(true) }} className="text-xs text-blue-600 hover:underline mr-3">Edit</button>
                          <button onClick={() => deleteTruck(t.id)} className="text-xs text-red-500 hover:underline">Delete</button>
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            </div>
          )}
        </div>
      )}

      {tab === 'deals' && (
        <div>
          <div className="flex justify-between items-center mb-4">
            <h2 className="font-semibold text-gray-700">Deals / Pipeline</h2>
            <button onClick={() => { setEditDeal(undefined); setShowDealModal(true) }} className="text-sm bg-blue-600 hover:bg-blue-700 text-white px-3 py-1.5 rounded-lg">+ Add Deal</button>
          </div>
          {loading ? <p className="text-gray-400 text-sm">Loading…</p> : deals.length === 0 ? <p className="text-gray-400 text-sm">No deals yet.</p> : (
            <div className="space-y-2">
              {deals.map(d => (
                <div key={d.id} className="bg-white border border-gray-200 rounded-lg px-4 py-3 flex flex-wrap items-center gap-3 justify-between">
                  <div>
                    <div className="flex items-center gap-2">
                      <span className="font-medium">{d.title ?? '—'}</span>
                      <StageBadge stage={d.stage} />
                    </div>
                    <div className="text-xs text-gray-500 mt-1 flex gap-3">
                      <span>Value: {fmtMoney(d.estimated_value)}</span>
                      <span>Close: {fmt(d.expected_close)}</span>
                    </div>
                    {d.notes && <p className="text-xs text-gray-500 mt-1">{d.notes}</p>}
                  </div>
                  <div className="flex gap-2">
                    <button onClick={() => { setEditDeal(d); setShowDealModal(true) }} className="text-xs text-blue-600 hover:underline">Edit</button>
                    <button onClick={() => deleteDeal(d.id)} className="text-xs text-red-500 hover:underline">Delete</button>
                  </div>
                </div>
              ))}
            </div>
          )}
        </div>
      )}

      {tab === 'work-orders' && (
        <div>
          <div className="flex justify-between items-center mb-4">
            <h2 className="font-semibold text-gray-700">Work Orders</h2>
            <button onClick={() => { setEditWO(undefined); setShowWOModal(true) }} className="text-sm bg-blue-600 hover:bg-blue-700 text-white px-3 py-1.5 rounded-lg">+ Add Work Order</button>
          </div>
          {loading ? <p className="text-gray-400 text-sm">Loading…</p> : workOrders.length === 0 ? <p className="text-gray-400 text-sm">No work orders yet.</p> : (
            <div className="bg-white border border-gray-200 rounded-xl overflow-hidden">
              <div className="overflow-x-auto">
                <table className="min-w-full divide-y divide-gray-100">
                  <thead className="bg-gray-50">
                    <tr>
                      {['Job Type', 'Status', 'Scheduled', 'Completed', 'Assigned To', 'Cost', ''].map(h => (
                        <th key={h} className="px-4 py-2.5 text-left text-xs font-semibold text-gray-500 uppercase tracking-wider">{h}</th>
                      ))}
                    </tr>
                  </thead>
                  <tbody className="divide-y divide-gray-100">
                    {workOrders.map(w => (
                      <tr key={w.id} className="hover:bg-gray-50">
                        <td className="px-4 py-2.5 text-sm font-medium">{w.job_type ?? '—'}</td>
                        <td className="px-4 py-2.5"><StatusBadge status={w.status} /></td>
                        <td className="px-4 py-2.5 text-sm text-gray-600">{fmt(w.scheduled_date)}</td>
                        <td className="px-4 py-2.5 text-sm text-gray-600">{fmt(w.completed_date)}</td>
                        <td className="px-4 py-2.5 text-sm text-gray-600">{w.assigned_to ?? '—'}</td>
                        <td className="px-4 py-2.5 text-sm text-gray-600">{fmtMoney(w.cost)}</td>
                        <td className="px-4 py-2.5 text-right">
                          <button onClick={() => { setEditWO(w); setShowWOModal(true) }} className="text-xs text-blue-600 hover:underline mr-3">Edit</button>
                          <button onClick={() => deleteWO(w.id)} className="text-xs text-red-500 hover:underline">Delete</button>
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            </div>
          )}
        </div>
      )}

      {tab === 'activities' && (
        <div>
          <div className="flex justify-between items-center mb-4">
            <h2 className="font-semibold text-gray-700">Activity Log</h2>
            <button onClick={() => setShowActivityModal(true)} className="text-sm bg-blue-600 hover:bg-blue-700 text-white px-3 py-1.5 rounded-lg">+ Log Activity</button>
          </div>
          {loading ? <p className="text-gray-400 text-sm">Loading…</p> : activities.length === 0 ? <p className="text-gray-400 text-sm">No activities logged.</p> : (
            <div className="space-y-2">
              {activities.map(a => (
                <div key={a.id} className="bg-white border border-gray-200 rounded-lg px-4 py-3 flex gap-3 justify-between">
                  <div className="flex-1">
                    <div className="flex items-center gap-2 mb-1">
                      <span className="text-xs font-semibold text-gray-500 uppercase">{a.type}</span>
                      <span className="text-xs text-gray-400">{fmt(a.activity_date)}</span>
                    </div>
                    <p className="text-sm text-gray-800 whitespace-pre-wrap">{a.body}</p>
                  </div>
                  <button onClick={() => deleteActivity(a.id)} className="text-xs text-red-500 hover:underline self-start">Delete</button>
                </div>
              ))}
            </div>
          )}
        </div>
      )}

      {tab === 'tasks' && (
        <div>
          <div className="flex justify-between items-center mb-4">
            <h2 className="font-semibold text-gray-700">Tasks</h2>
            <button onClick={() => setShowTaskModal(true)} className="text-sm bg-blue-600 hover:bg-blue-700 text-white px-3 py-1.5 rounded-lg">+ Add Task</button>
          </div>
          {loading ? <p className="text-gray-400 text-sm">Loading…</p> : tasks.length === 0 ? <p className="text-gray-400 text-sm">No tasks.</p> : (
            <div className="space-y-2">
              {tasks.map(t => (
                <div key={t.id} className={`bg-white border border-gray-200 rounded-lg px-4 py-3 flex items-center gap-3 justify-between ${t.done ? 'opacity-50' : ''}`}>
                  <div className="flex items-center gap-3">
                    <input
                      type="checkbox"
                      checked={t.done}
                      onChange={() => toggleTask(t)}
                      className="w-4 h-4 accent-blue-600 cursor-pointer"
                    />
                    <div>
                      <span className={`text-sm font-medium ${t.done ? 'line-through text-gray-400' : 'text-gray-900'}`}>{t.title}</span>
                      {t.due_date && <p className="text-xs text-gray-400">Due {fmt(t.due_date)}</p>}
                    </div>
                  </div>
                  <button onClick={() => deleteTask(t.id)} className="text-xs text-red-500 hover:underline">Delete</button>
                </div>
              ))}
            </div>
          )}
        </div>
      )}

      {/* Modals */}
      {editCompany && (
        <CompanyModal company={company} onClose={() => setEditCompany(false)} onSaved={() => { setEditCompany(false); loadCompany() }} />
      )}
      {showContactModal && (
        <ContactModal companyId={id} contact={editContact} onClose={() => setShowContactModal(false)} onSaved={() => { setShowContactModal(false); loadTab('contacts') }} />
      )}
      {showTruckModal && (
        <TruckModal companyId={id} truck={editTruck} onClose={() => setShowTruckModal(false)} onSaved={() => { setShowTruckModal(false); loadTab('trucks') }} />
      )}
      {showDealModal && (
        <DealModal companyId={id} deal={editDeal} onClose={() => setShowDealModal(false)} onSaved={() => { setShowDealModal(false); loadTab('deals') }} />
      )}
      {showWOModal && (
        <WorkOrderModal companyId={id} workOrder={editWO} trucks={trucks} onClose={() => setShowWOModal(false)} onSaved={() => { setShowWOModal(false); loadTab('work-orders') }} />
      )}
      {showActivityModal && (
        <ActivityModal companyId={id} onClose={() => setShowActivityModal(false)} onSaved={() => { setShowActivityModal(false); loadTab('activities') }} />
      )}
      {showTaskModal && (
        <TaskModal companyId={id} onClose={() => setShowTaskModal(false)} onSaved={() => { setShowTaskModal(false); loadTab('tasks') }} />
      )}
    </div>
  )
}
