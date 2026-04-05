import { useState } from 'react'
import { Database, MessageSquare, Code2, AlertCircle, ChevronDown, ChevronRight } from 'lucide-react'
import ChatInput from './components/ChatInput'
import ResultTable from './components/ResultTable'
import ResultChart from './components/ResultChart'
import QueryHistory from './components/QueryHistory'
import SchemaExplorer from './components/SchemaExplorer'
import { askQuestion, type QueryResponse } from './lib/api'

interface QueryResult {
  response: QueryResponse
  timestamp: Date
}

export default function App() {
  const [results, setResults] = useState<QueryResult[]>([])
  const [isLoading, setIsLoading] = useState(false)
  const [historyRefresh, setHistoryRefresh] = useState(0)
  const [sidebarTab, setSidebarTab] = useState<'history' | 'schema'>('history')

  const handleAsk = async (question: string) => {
    setIsLoading(true)
    try {
      const response = await askQuestion(question)
      setResults((prev) => [{ response, timestamp: new Date() }, ...prev])
      setHistoryRefresh((n) => n + 1)
    } catch (err: any) {
      setResults((prev) => [
        {
          response: {
            question,
            sql: null,
            columns: [],
            rows: [],
            answer_text: '',
            chart_type: null,
            error: err.message || 'Something went wrong',
          },
          timestamp: new Date(),
        },
        ...prev,
      ])
    } finally {
      setIsLoading(false)
    }
  }

  return (
    <div className="h-screen flex flex-col bg-gray-50">
      {/* Header */}
      <header className="bg-white border-b px-6 py-3 flex items-center gap-3 shrink-0">
        <Database className="w-6 h-6 text-blue-600" />
        <h1 className="text-xl font-bold text-gray-800">AskDB</h1>
        <span className="text-sm text-gray-500">Talk to your PostgreSQL database</span>
      </header>

      <div className="flex flex-1 overflow-hidden">
        {/* Sidebar */}
        <aside className="w-72 bg-white border-r flex flex-col shrink-0">
          <div className="flex border-b">
            <button
              onClick={() => setSidebarTab('history')}
              className={`flex-1 py-2.5 text-sm font-medium transition-colors ${
                sidebarTab === 'history'
                  ? 'text-blue-600 border-b-2 border-blue-600'
                  : 'text-gray-500 hover:text-gray-700'
              }`}
            >
              History
            </button>
            <button
              onClick={() => setSidebarTab('schema')}
              className={`flex-1 py-2.5 text-sm font-medium transition-colors ${
                sidebarTab === 'schema'
                  ? 'text-blue-600 border-b-2 border-blue-600'
                  : 'text-gray-500 hover:text-gray-700'
              }`}
            >
              Schema
            </button>
          </div>
          <div className="flex-1 overflow-hidden">
            {sidebarTab === 'history' ? (
              <QueryHistory onSelect={handleAsk} refreshTrigger={historyRefresh} />
            ) : (
              <SchemaExplorer />
            )}
          </div>
        </aside>

        {/* Main Content */}
        <main className="flex-1 flex flex-col overflow-hidden">
          {/* Results Area */}
          <div className="flex-1 overflow-y-auto p-6 space-y-6">
            {results.length === 0 && !isLoading && (
              <div className="flex flex-col items-center justify-center h-full text-gray-400">
                <MessageSquare className="w-16 h-16 mb-4 opacity-30" />
                <p className="text-lg font-medium">Ask your database a question</p>
                <p className="text-sm mt-2">Try: "What are the top 5 best-selling products?"</p>
                <div className="mt-6 flex flex-wrap gap-2 max-w-lg justify-center">
                  {[
                    'Show me revenue by month',
                    'Which customers spent the most?',
                    'How many orders are pending?',
                    'Average rating by category',
                  ].map((q) => (
                    <button
                      key={q}
                      onClick={() => handleAsk(q)}
                      className="px-3 py-1.5 text-xs bg-white border rounded-full hover:bg-blue-50 hover:border-blue-300 hover:text-blue-700 transition-colors"
                    >
                      {q}
                    </button>
                  ))}
                </div>
              </div>
            )}

            {isLoading && (
              <div className="bg-white rounded-lg border p-6">
                <div className="flex items-center gap-3">
                  <div className="w-5 h-5 border-2 border-blue-600 border-t-transparent rounded-full animate-spin" />
                  <span className="text-sm text-gray-600">Thinking... generating SQL and querying your database</span>
                </div>
              </div>
            )}

            {results.map((result, idx) => (
              <ResultCard key={idx} result={result} />
            ))}
          </div>

          {/* Input */}
          <ChatInput onSubmit={handleAsk} isLoading={isLoading} />
        </main>
      </div>
    </div>
  )
}

function ResultCard({ result }: { result: QueryResult }) {
  const { response } = result
  const [showSql, setShowSql] = useState(false)

  return (
    <div className="bg-white rounded-lg border shadow-sm">
      {/* Question */}
      <div className="px-6 py-4 border-b bg-gray-50 rounded-t-lg">
        <p className="text-sm font-medium text-gray-800">{response.question}</p>
      </div>

      <div className="p-6">
        {/* Error */}
        {response.error && (
          <div className="flex items-start gap-3 p-4 bg-red-50 border border-red-200 rounded-lg mb-4">
            <AlertCircle className="w-5 h-5 text-red-500 shrink-0 mt-0.5" />
            <div>
              <p className="text-sm font-medium text-red-800">Error</p>
              <p className="text-sm text-red-600 mt-1">{response.error}</p>
            </div>
          </div>
        )}

        {/* Answer Text */}
        {response.answer_text && (
          <p className="text-sm text-gray-700 mb-4 leading-relaxed">{response.answer_text}</p>
        )}

        {/* SQL Toggle */}
        {response.sql && (
          <div className="mb-4">
            <button
              onClick={() => setShowSql(!showSql)}
              className="flex items-center gap-2 text-xs text-gray-500 hover:text-gray-700 transition-colors"
            >
              <Code2 className="w-3.5 h-3.5" />
              {showSql ? <ChevronDown className="w-3 h-3" /> : <ChevronRight className="w-3 h-3" />}
              Generated SQL
            </button>
            {showSql && (
              <pre className="mt-2 p-3 bg-gray-900 text-green-400 rounded-lg text-xs overflow-x-auto">
                <code>{response.sql}</code>
              </pre>
            )}
          </div>
        )}

        {/* Chart */}
        {response.chart_type && response.columns.length > 0 && response.rows.length > 0 && (
          <ResultChart
            columns={response.columns}
            rows={response.rows}
            chartType={response.chart_type}
          />
        )}

        {/* Table */}
        {response.columns.length > 0 && response.rows.length > 0 && (
          <div className="mt-4">
            <ResultTable columns={response.columns} rows={response.rows} />
          </div>
        )}
      </div>
    </div>
  )
}
