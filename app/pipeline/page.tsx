'use client'

import { useEffect, useState, useCallback } from 'react'
import Link from 'next/link'
import { DragDropContext, Droppable, Draggable, DropResult } from '@hello-pangea/dnd'
import { supabase } from '@/lib/supabase'
import type { Deal, DealStage } from '@/types/database'

type DealWithCompany = Deal & { companies: { id: string; name: string } }

const STAGES: DealStage[] = ['New', 'Contacted', 'Quoted', 'Won', 'Lost']

const STAGE_COLORS: Record<DealStage, string> = {
  New: 'border-t-gray-400',
  Contacted: 'border-t-blue-400',
  Quoted: 'border-t-yellow-400',
  Won: 'border-t-green-500',
  Lost: 'border-t-red-400',
}

function fmt(d: string | null) {
  if (!d) return null
  return new Date(d + 'T00:00:00').toLocaleDateString('en-CA')
}
function fmtMoney(n: number | null) {
  if (n == null) return null
  return '$' + n.toLocaleString('en-CA', { minimumFractionDigits: 0 })
}

export default function PipelinePage() {
  const [deals, setDeals] = useState<DealWithCompany[]>([])
  const [loading, setLoading] = useState(true)

  const load = useCallback(async () => {
    setLoading(true)
    const { data } = await supabase
      .from('deals')
      .select('*, companies(id,name)')
      .order('created_at', { ascending: false })
    setDeals((data ?? []) as DealWithCompany[])
    setLoading(false)
  }, [])

  useEffect(() => { load() }, [load])

  async function onDragEnd(result: DropResult) {
    if (!result.destination) return
    const dealId = result.draggableId
    const newStage = result.destination.droppableId as DealStage
    setDeals(prev => prev.map(d => d.id === dealId ? { ...d, stage: newStage } : d))
    await supabase.from('deals').update({ stage: newStage }).eq('id', dealId)
  }

  const byStage = (stage: DealStage) => deals.filter(d => d.stage === stage)
  const stageTotal = (stage: DealStage) => byStage(stage).reduce((s, d) => s + (d.estimated_value ?? 0), 0)

  if (loading) return <div className="p-6 text-gray-400">Loading…</div>

  return (
    <div className="p-4 md:p-6">
      <h1 className="text-2xl font-bold text-gray-900 mb-6">Pipeline</h1>
      <DragDropContext onDragEnd={onDragEnd}>
        <div className="flex gap-4 overflow-x-auto pb-4">
          {STAGES.map(stage => {
            const stageDels = byStage(stage)
            const total = stageTotal(stage)
            return (
              <div key={stage} className="flex-shrink-0 w-64">
                <div className={`bg-white border border-gray-200 border-t-4 ${STAGE_COLORS[stage]} rounded-xl overflow-hidden`}>
                  <div className="px-4 py-3 border-b border-gray-100">
                    <div className="flex items-center justify-between">
                      <span className="font-semibold text-sm text-gray-800">{stage}</span>
                      <span className="text-xs bg-gray-100 text-gray-600 px-2 py-0.5 rounded-full">{stageDels.length}</span>
                    </div>
                    {total > 0 && <p className="text-xs text-gray-400 mt-0.5">${total.toLocaleString('en-CA')}</p>}
                  </div>
                  <Droppable droppableId={stage}>
                    {(provided, snapshot) => (
                      <div
                        ref={provided.innerRef}
                        {...provided.droppableProps}
                        className={`p-2 min-h-[200px] transition-colors ${snapshot.isDraggingOver ? 'bg-blue-50' : ''}`}
                      >
                        {stageDels.map((deal, index) => (
                          <Draggable key={deal.id} draggableId={deal.id} index={index}>
                            {(provided, snapshot) => (
                              <div
                                ref={provided.innerRef}
                                {...provided.draggableProps}
                                {...provided.dragHandleProps}
                                className={`bg-white border rounded-lg p-3 mb-2 cursor-grab active:cursor-grabbing transition-shadow ${
                                  snapshot.isDragging ? 'shadow-lg border-blue-300' : 'border-gray-200 hover:border-blue-200 hover:shadow-sm'
                                }`}
                              >
                                <p className="text-sm font-medium text-gray-900 mb-0.5">{deal.title ?? '—'}</p>
                                <Link
                                  href={`/companies/${deal.companies.id}`}
                                  onClick={e => e.stopPropagation()}
                                  className="text-xs text-blue-600 hover:underline"
                                >
                                  {deal.companies.name}
                                </Link>
                                <div className="flex justify-between mt-1.5 text-xs text-gray-400">
                                  {fmtMoney(deal.estimated_value) && <span className="font-medium text-gray-600">{fmtMoney(deal.estimated_value)}</span>}
                                  {fmt(deal.expected_close) && <span>Close: {fmt(deal.expected_close)}</span>}
                                </div>
                              </div>
                            )}
                          </Draggable>
                        ))}
                        {provided.placeholder}
                      </div>
                    )}
                  </Droppable>
                </div>
              </div>
            )
          })}
        </div>
      </DragDropContext>
    </div>
  )
}
