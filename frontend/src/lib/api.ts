const API_BASE = '/api'

export interface QueryResponse {
  question: string
  sql: string | null
  columns: string[]
  rows: any[][]
  answer_text: string
  chart_type: 'bar' | 'line' | 'pie' | null
  error: string | null
}

export interface HistoryItem {
  id: number
  question: string
  sql_query: string | null
  result_summary: string | null
  chart_type: string | null
  created_at: string
}

export interface SchemaColumn {
  column_name: string
  data_type: string
  is_nullable: boolean
  default: string | null
}

export interface SchemaTable {
  table_name: string
  columns: SchemaColumn[]
}

export async function askQuestion(question: string): Promise<QueryResponse> {
  const res = await fetch(`${API_BASE}/query`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ question }),
  })
  if (!res.ok) throw new Error(`Request failed: ${res.statusText}`)
  return res.json()
}

export async function getHistory(): Promise<HistoryItem[]> {
  const res = await fetch(`${API_BASE}/history`)
  if (!res.ok) throw new Error(`Request failed: ${res.statusText}`)
  return res.json()
}

export async function getSchema(): Promise<SchemaTable[]> {
  const res = await fetch(`${API_BASE}/schema`)
  if (!res.ok) throw new Error(`Request failed: ${res.statusText}`)
  return res.json()
}
