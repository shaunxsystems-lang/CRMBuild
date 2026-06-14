import type { Metadata } from 'next'
import './globals.css'
import Sidebar from '@/components/Sidebar'
import MobileNav from '@/components/MobileNav'

export const metadata: Metadata = {
  title: 'Dependable CRM',
  description: 'CRM for Dependable — heavy-duty truck & tanker repair, fabrication, and new builds',
}

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body className="font-sans bg-gray-50 text-gray-900">
        <div className="flex min-h-screen">
          <div className="hidden md:flex md:flex-shrink-0">
            <Sidebar />
          </div>
          <main className="flex-1 overflow-auto pb-16 md:pb-0">
            {children}
          </main>
        </div>
        <MobileNav />
      </body>
    </html>
  )
}
