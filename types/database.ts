export type CompanyType = 'prospect' | 'customer' | 'both'
export type CompanyTier = '1' | '2' | '3' | '4'
export type DealStage = 'New' | 'Contacted' | 'Quoted' | 'Won' | 'Lost'
export type WorkOrderStatus = 'Quoted' | 'Scheduled' | 'In Progress' | 'Complete' | 'Invoiced'
export type ActivityType = 'Call' | 'Visit' | 'Email' | 'Note'

export interface Company {
  id: string
  name: string
  type: CompanyType
  industry: string | null
  region: string | null
  tier: CompanyTier | null
  address: string | null
  notes: string | null
  created_at: string
}

export interface Contact {
  id: string
  company_id: string
  name: string | null
  title: string | null
  phone: string | null
  email: string | null
  is_primary: boolean
  created_at: string
}

export interface Truck {
  id: string
  company_id: string
  unit_number: string | null
  make: string | null
  model: string | null
  year: number | null
  vin: string | null
  truck_type: string | null
  last_inspection_date: string | null
  next_b620_due: string | null
  notes: string | null
  created_at: string
}

export interface Deal {
  id: string
  company_id: string
  title: string | null
  stage: DealStage
  estimated_value: number | null
  expected_close: string | null
  notes: string | null
  created_at: string
  updated_at: string
}

export interface WorkOrder {
  id: string
  company_id: string
  truck_id: string | null
  job_type: string | null
  status: WorkOrderStatus
  scheduled_date: string | null
  completed_date: string | null
  assigned_to: string | null
  cost: number | null
  notes: string | null
  created_at: string
}

export interface Activity {
  id: string
  company_id: string
  contact_id: string | null
  deal_id: string | null
  type: ActivityType
  activity_date: string
  body: string | null
  created_at: string
}

export interface Task {
  id: string
  company_id: string
  title: string
  due_date: string | null
  done: boolean
  created_at: string
}

// Join types used in queries
export interface TruckWithCompany extends Truck {
  companies: Pick<Company, 'id' | 'name'>
}

export interface WorkOrderWithCompanyAndTruck extends WorkOrder {
  companies: Pick<Company, 'id' | 'name'>
  trucks: Pick<Truck, 'id' | 'unit_number'> | null
}

export interface TaskWithCompany extends Task {
  companies: Pick<Company, 'id' | 'name'>
}

export interface DealWithCompany extends Deal {
  companies: Pick<Company, 'id' | 'name'>
}

export interface ActivityWithContact extends Activity {
  contacts: Pick<Contact, 'id' | 'name'> | null
}

// Supabase Database shape (for typed client)
export type Database = {
  public: {
    Tables: {
      companies: { Row: Company; Insert: Omit<Company, 'id' | 'created_at'>; Update: Partial<Omit<Company, 'id' | 'created_at'>> }
      contacts: { Row: Contact; Insert: Omit<Contact, 'id' | 'created_at'>; Update: Partial<Omit<Contact, 'id' | 'created_at'>> }
      trucks: { Row: Truck; Insert: Omit<Truck, 'id' | 'created_at'>; Update: Partial<Omit<Truck, 'id' | 'created_at'>> }
      deals: { Row: Deal; Insert: Omit<Deal, 'id' | 'created_at' | 'updated_at'>; Update: Partial<Omit<Deal, 'id' | 'created_at' | 'updated_at'>> }
      work_orders: { Row: WorkOrder; Insert: Omit<WorkOrder, 'id' | 'created_at'>; Update: Partial<Omit<WorkOrder, 'id' | 'created_at'>> }
      activities: { Row: Activity; Insert: Omit<Activity, 'id' | 'created_at'>; Update: Partial<Omit<Activity, 'id' | 'created_at'>> }
      tasks: { Row: Task; Insert: Omit<Task, 'id' | 'created_at'>; Update: Partial<Omit<Task, 'id' | 'created_at'>> }
    }
    Views: Record<string, never>
    Functions: Record<string, never>
    Enums: Record<string, never>
  }
}
