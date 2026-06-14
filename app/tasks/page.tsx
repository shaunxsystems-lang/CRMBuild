'use client'

import { useEffect, useState, useCallback } from 'react'
import Link from 'next/link'
import { supabase } from '@/lib/supabase'
import type { Task } from '@/types/database'

type TaskWithCompany = Task & { companies: { id: string; name: string } }

function fmt(d: string | null) {
  if (!d) return '—'
  return new Date(d + 'T00:00:00').toLocaleDateString('en-CA')
}

export default function TasksPage() {
  const [tasks, setTasks] = useState<TaskWithCompany[]>([])
  const [loading, setLoading] = useState(true)
  const [showDone, setShowDone] = useState(false)

  const load = useCallback(async () => {
    setLoading(true)
    let query = supabase
      .from('tasks')
      .select('*, companies(id,name)')
      .order('done')
      .order('due_date', { ascending: true, nullsFirst: false })
    if (!showDone) query = query.eq('done', false)
    const { data } = await query
    setTasks((data ?? []) as TaskWithCompany[])
    setLoading(false)
  }, [showDone])

  useEffect(() => { load() }, [load])

  async function toggleTask(task: TaskWithCompany) {
    await supabase.from('tasks').update({ done: !task.done }).eq('id', task.id)
    load()
  }

  const today = new Date().toISOString().split('T')[0]

  return (
    <div className="p-4 md:p-6">
      <div className="flex items-center justify-between mb-6">
        <h1 className="text-2xl font-bold text-gray-900">Tasks</h1>
        <label className="flex items-center gap-2 text-sm text-gray-600 cursor-pointer">
          <input
            type="checkbox"
            checked={showDone}
            onChange={e => setShowDone(e.target.checked)}
            className="accent-blue-600"
          />
          Show completed
        </label>
      </div>

      {loading ? (
        <p className="text-gray-400 text-sm">Loading…</p>
      ) : tasks.length === 0 ? (
        <p className="text-gray-400 text-sm">No tasks found.</p>
      ) : (
        <div className="space-y-2">
          {tasks.map(t => {
            const overdue = !t.done && t.due_date && t.due_date < today
            return (
              <div key={t.id} className={`bg-white border rounded-lg px-4 py-3 flex items-center gap-3 ${t.done ? 'border-gray-100 opacity-50' : overdue ? 'border-red-200' : 'border-gray-200'}`}>
                <input
                  type="checkbox"
                  checked={t.done}
                  onChange={() => toggleTask(t)}
                  className="w-4 h-4 accent-blue-600 cursor-pointer flex-shrink-0"
                />
                <div className="flex-1 min-w-0">
                  <span className={`text-sm font-medium ${t.done ? 'line-through text-gray-400' : 'text-gray-900'}`}>{t.title}</span>
                  <div className="flex items-center gap-2 mt-0.5">
                    <Link href={`/companies/${t.companies.id}`} className="text-xs text-blue-600 hover:underline truncate">
                      {t.companies.name}
                    </Link>
                  </div>
                </div>
                <span className={`text-xs whitespace-nowrap ${overdue ? 'text-red-500 font-semibold' : 'text-gray-400'}`}>
                  {fmt(t.due_date)}
                </span>
              </div>
            )
          })}
        </div>
      )}
    </div>
  )
}
