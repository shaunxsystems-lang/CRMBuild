import type { CompanyTier, DealStage, WorkOrderStatus } from '@/types/database'

export function TierBadge({ tier }: { tier: CompanyTier | null }) {
  if (!tier) return <span className="text-gray-400 text-xs">—</span>
  const styles: Record<CompanyTier, string> = {
    '1': 'bg-green-100 text-green-800',
    '2': 'bg-yellow-100 text-yellow-800',
    '3': 'bg-orange-100 text-orange-800',
    '4': 'bg-gray-100 text-gray-600',
  }
  return (
    <span className={`inline-flex items-center px-2 py-0.5 rounded text-xs font-medium ${styles[tier]}`}>
      Tier {tier}
    </span>
  )
}

export function TypeBadge({ type }: { type: string }) {
  const styles: Record<string, string> = {
    prospect: 'bg-blue-100 text-blue-800',
    customer: 'bg-emerald-100 text-emerald-800',
    both: 'bg-purple-100 text-purple-800',
  }
  return (
    <span className={`inline-flex items-center px-2 py-0.5 rounded text-xs font-medium ${styles[type] ?? 'bg-gray-100 text-gray-600'}`}>
      {type}
    </span>
  )
}

export function StageBadge({ stage }: { stage: DealStage }) {
  const styles: Record<DealStage, string> = {
    New: 'bg-gray-100 text-gray-700',
    Contacted: 'bg-blue-100 text-blue-800',
    Quoted: 'bg-yellow-100 text-yellow-800',
    Won: 'bg-green-100 text-green-800',
    Lost: 'bg-red-100 text-red-700',
  }
  return (
    <span className={`inline-flex items-center px-2 py-0.5 rounded text-xs font-medium ${styles[stage]}`}>
      {stage}
    </span>
  )
}

export function StatusBadge({ status }: { status: WorkOrderStatus }) {
  const styles: Record<WorkOrderStatus, string> = {
    Quoted: 'bg-gray-100 text-gray-700',
    Scheduled: 'bg-blue-100 text-blue-800',
    'In Progress': 'bg-yellow-100 text-yellow-800',
    Complete: 'bg-green-100 text-green-800',
    Invoiced: 'bg-purple-100 text-purple-800',
  }
  return (
    <span className={`inline-flex items-center px-2 py-0.5 rounded text-xs font-medium ${styles[status]}`}>
      {status}
    </span>
  )
}
