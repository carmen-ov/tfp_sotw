param(
    [string]$InputZip = (Join-Path $PSScriptRoot '..\db\CSV_2026_Q3.zip'),
    [string]$OutputCsv = (Join-Path $PSScriptRoot '..\db\FERC_EQR_2026_Q3_transactions_merged.csv')
)

Add-Type -AssemblyName System.IO.Compression.FileSystem
Add-Type -AssemblyName Microsoft.VisualBasic

$outPath = [IO.Path]::GetFullPath($OutputCsv)
$outDir = [IO.Path]::GetDirectoryName($outPath)
[IO.Directory]::CreateDirectory($outDir) | Out-Null
$writer = [IO.StreamWriter]::new($outPath, $false, [Text.UTF8Encoding]::new($false))
$writer.NewLine = "`r`n"
$outer = [IO.Compression.ZipFile]::OpenRead([IO.Path]::GetFullPath($InputZip))
$headerWritten = $false
$fileCount = 0
$rowCount = 0L
$isoMarketCount = 0L
$bilateralCount = 0L
$unclassifiedCount = 0L
$baCounts = @{}

function CsvQuote([string]$value) {
    if ($null -eq $value) { return '""' }
    return '"' + $value.Replace('"', '""') + '"'
}

try {
    foreach ($outerEntry in $outer.Entries) {
        if (-not $outerEntry.FullName.ToLowerInvariant().EndsWith('.zip')) { continue }
        $outerStream = $outerEntry.Open()
        try {
            $inner = [IO.Compression.ZipArchive]::new($outerStream, [IO.Compression.ZipArchiveMode]::Read, $false)
            try {
                $txEntries = @($inner.Entries | Where-Object { $_.FullName.ToLowerInvariant().EndsWith('_transactions.csv') })
                foreach ($txEntry in $txEntries) {
                    $fileCount++
                    $stream = $txEntry.Open()
                    try {
                        $reader = [Microsoft.VisualBasic.FileIO.TextFieldParser]::new($stream, [Text.Encoding]::UTF8, $true)
                        $reader.TextFieldType = [Microsoft.VisualBasic.FileIO.FieldType]::Delimited
                        $reader.SetDelimiters(',')
                        $reader.HasFieldsEnclosedInQuotes = $true
                        try {
                            if ($reader.EndOfData) { continue }
                            $headers = $reader.ReadFields()
                            if (-not $headerWritten) {
                                $writer.WriteLine(($headers + @('source_seller_zip','market_classification')) -join ',')
                                $headerWritten = $true
                            }
                            while (-not $reader.EndOfData) {
                                $fields = $reader.ReadFields()
                                if ($null -eq $fields -or $fields.Count -eq 0) { continue }
                                $rowCount++
                                $rateType = if ($fields.Count -gt 54) { $fields[54].Trim() } else { '' }
                                $podba = if ($fields.Count -gt 56) { $fields[56].Trim() } else { '' }
                                if ($podba -ne '') {
                                    if (-not $baCounts.ContainsKey($podba)) { $baCounts[$podba] = 0L }
                                    $baCounts[$podba]++
                                }
                                if ($rateType -eq 'RTO/ISO') {
                                    $classification = 'ISO/RTO wholesale market'
                                    $isoMarketCount++
                                } elseif ($rateType -ne '') {
                                    $classification = 'Bilateral contract'
                                    $bilateralCount++
                                } else {
                                    $classification = 'Unclassified'
                                    $unclassifiedCount++
                                }
                                $writer.WriteLine((($fields | ForEach-Object { CsvQuote $_ }) + (CsvQuote $outerEntry.FullName) + (CsvQuote $classification)) -join ',')
                            }
                        } finally { $reader.Close() }
                    } finally { $stream.Dispose() }
                }
            } finally { $inner.Dispose() }
        } finally { $outerStream.Dispose() }
    }
} finally {
    $outer.Dispose()
    $writer.Close()
}

Write-Output "Output: $outPath"
Write-Output "Transaction files: $fileCount"
Write-Output "Transaction rows: $rowCount"
Write-Output "ISO/RTO wholesale market: $isoMarketCount"
Write-Output "Bilateral contract: $bilateralCount"
Write-Output "Unclassified: $unclassifiedCount"
Write-Output "PODBA values:"
$baCounts.GetEnumerator() | Sort-Object Name | ForEach-Object { Write-Output ("  {0}: {1}" -f $_.Name, $_.Value) }
