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

export default function MobileNav() {
  const pathname = usePathname()

  return (
    <nav className="fixed bottom-0 left-0 right-0 bg-gray-900 border-t border-gray-700 flex z-50 md:hidden">
      {navItems.map((item) => {
        const active = item.href === '/'
          ? pathname === '/'
          : pathname.startsWith(item.href)
        return (
          <Link
            key={item.href}
            href={item.href}
            className={`flex-1 flex flex-col items-center justify-center py-2 text-xs transition-colors ${
              active ? 'text-blue-400' : 'text-gray-400'
            }`}
          >
            <span className="text-lg leading-none mb-0.5">{item.icon}</span>
            <span className="truncate w-full text-center px-0.5">{item.label}</span>
          </Link>
        )
      })}
    </nav>
  )
}
