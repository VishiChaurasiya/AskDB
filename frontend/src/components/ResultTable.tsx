interface ResultTableProps {
  columns: string[]
  rows: any[][]
}

export default function ResultTable({ columns, rows }: ResultTableProps) {
  if (!columns.length || !rows.length) return null

  return (
    <div className="overflow-x-auto border rounded-lg">
      <table className="w-full text-sm">
        <thead>
          <tr className="bg-gray-100 border-b">
            {columns.map((col, i) => (
              <th key={i} className="px-4 py-3 text-left font-semibold text-gray-700 whitespace-nowrap">
                {col}
              </th>
            ))}
          </tr>
        </thead>
        <tbody>
          {rows.map((row, ri) => (
            <tr key={ri} className="border-b last:border-0 hover:bg-gray-50">
              {row.map((cell, ci) => (
                <td key={ci} className="px-4 py-2.5 text-gray-600 whitespace-nowrap">
                  {cell === null ? <span className="text-gray-400 italic">null</span> : String(cell)}
                </td>
              ))}
            </tr>
          ))}
        </tbody>
      </table>
      {rows.length > 0 && (
        <div className="px-4 py-2 text-xs text-gray-500 bg-gray-50 border-t">
          {rows.length} row{rows.length !== 1 ? 's' : ''} returned
        </div>
      )}
    </div>
  )
}
