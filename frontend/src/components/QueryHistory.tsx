import { useEffect, useState } from 'react'
import { History, Clock } from 'lucide-react'
import { getHistory, type HistoryItem } from '../lib/api'

interface QueryHistoryProps {
  onSelect: (question: string) => void
  refreshTrigger: number
}

export default function QueryHistory({ onSelect, refreshTrigger }: QueryHistoryProps) {
  const [history, setHistory] = useState<HistoryItem[]>([])
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    setLoading(true)
    getHistory()
      .then(setHistory)
      .catch(() => setHistory([]))
      .finally(() => setLoading(false))
  }, [refreshTrigger])

  return (
    <div className="flex flex-col h-full">
      <div className="flex items-center gap-2 px-4 py-3 border-b font-semibold text-gray-700">
        <History className="w-4 h-4" />
        Query History
      </div>
      <div className="flex-1 overflow-y-auto">
        {loading ? (
          <div className="p-4 text-sm text-gray-500">Loading...</div>
        ) : history.length === 0 ? (
          <div className="p-4 text-sm text-gray-500">No queries yet. Ask something!</div>
        ) : (
          history.map((item) => (
            <button
              key={item.id}
              onClick={() => onSelect(item.question)}
              className="w-full text-left px-4 py-3 border-b hover:bg-blue-50 transition-colors group"
            >
              <p className="text-sm text-gray-800 group-hover:text-blue-700 line-clamp-2">
                {item.question}
              </p>
              <div className="flex items-center gap-1 mt-1">
                <Clock className="w-3 h-3 text-gray-400" />
                <span className="text-xs text-gray-400">
                  {new Date(item.created_at).toLocaleDateString()}
                </span>
                {item.chart_type && (
                  <span className="text-xs bg-blue-100 text-blue-600 px-1.5 py-0.5 rounded ml-2">
                    {item.chart_type}
                  </span>
                )}
              </div>
            </button>
          ))
        )}
      </div>
    </div>
  )
}
