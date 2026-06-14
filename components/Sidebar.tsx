'use client'

import Link from 'next/link'
import { usePathname } from 'next/navigation'

const navItems = [
  { href: '/', label: 'Dashboard', icon: '⊞' },
  { href: '/companies', label: 'Companies', icon: '🏢' },
  { href: '/pipeline', label: 'Pipeline', icon: '◈' },
  { href: '/trucks', label: 'Trucks', icon: '🚛' },
  { href: '/work-orders', label: 'Work Orders', icon: '🔧' },
  { href: '/tasks', label: 'Tasks', icon: '✓' },
]

export default function Sidebar() {
  const pathname = usePathname()

  return (
    <aside className="w-56 bg-gray-900 text-gray-100 flex flex-col min-h-screen">
      <div className="px-5 py-5 border-b border-gray-700">
        <p className="text-xs font-semibold text-blue-400 uppercase tracking-widest mb-0.5">Dependable</p>
        <p className="text-lg font-bold text-white leading-tight">CRM</p>
      </div>
      <nav className="flex-1 py-4">
        {navItems.map((item) => {
          const active = item.href === '/'
            ? pathname === '/'
            : pathname.startsWith(item.href)
          return (
            <Link
              key={item.href}
              href={item.href}
              className={`flex items-center gap-3 px-5 py-2.5 text-sm font-medium transition-colors ${
                active
                  ? 'bg-blue-600 text-white'
                  : 'text-gray-300 hover:bg-gray-800 hover:text-white'
              }`}
            >
              <span className="text-base">{item.icon}</span>
              {item.label}
            </Link>
          )
        })}
      </nav>
      <div className="px-5 py-4 border-t border-gray-700 text-xs text-gray-500">
        Dartmouth, NS
      </div>
    </aside>
  )
}
