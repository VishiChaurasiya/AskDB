import { useEffect, useState } from 'react'
import { Database, ChevronDown, ChevronRight, Table2 } from 'lucide-react'
import { getSchema, type SchemaTable } from '../lib/api'

export default function SchemaExplorer() {
  const [tables, setTables] = useState<SchemaTable[]>([])
  const [expanded, setExpanded] = useState<Set<string>>(new Set())
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    getSchema()
      .then(setTables)
      .catch(() => setTables([]))
      .finally(() => setLoading(false))
  }, [])

  const toggle = (tableName: string) => {
    setExpanded((prev) => {
      const next = new Set(prev)
      if (next.has(tableName)) next.delete(tableName)
      else next.add(tableName)
      return next
    })
  }

  return (
    <div className="flex flex-col h-full">
      <div className="flex items-center gap-2 px-4 py-3 border-b font-semibold text-gray-700">
        <Database className="w-4 h-4" />
        Schema Explorer
      </div>
      <div className="flex-1 overflow-y-auto">
        {loading ? (
          <div className="p-4 text-sm text-gray-500">Loading schema...</div>
        ) : (
          tables.map((table) => (
            <div key={table.table_name}>
              <button
                onClick={() => toggle(table.table_name)}
                className="w-full flex items-center gap-2 px-4 py-2.5 hover:bg-gray-100 transition-colors text-sm"
              >
                {expanded.has(table.table_name) ? (
                  <ChevronDown className="w-3.5 h-3.5 text-gray-500" />
                ) : (
                  <ChevronRight className="w-3.5 h-3.5 text-gray-500" />
                )}
                <Table2 className="w-3.5 h-3.5 text-blue-500" />
                <span className="font-medium text-gray-700">{table.table_name}</span>
                <span className="text-xs text-gray-400 ml-auto">{table.columns.length} cols</span>
              </button>
              {expanded.has(table.table_name) && (
                <div className="pl-10 pb-2">
                  {table.columns.map((col) => (
                    <div key={col.column_name} className="flex items-center gap-2 py-1 text-xs">
                      <span className="text-gray-700">{col.column_name}</span>
                      <span className="text-gray-400">{col.data_type}</span>
                      {!col.is_nullable && (
                        <span className="text-red-400 text-[10px]">NOT NULL</span>
                      )}
                    </div>
                  ))}
                </div>
              )}
            </div>
          ))
        )}
      </div>
    </div>
  )
}
