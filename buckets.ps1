function Zip($a1, $a2)
{
    while ($a1)
    {
        $x, $a1 = $a1
        $y, $a2 = $a2

        [tuple]::Create($x, $y)
    }
}

$Buckets = $(scoop bucket list)

$NameUrl = zip $Buckets.Name $Buckets.Source

Write-Output '|Name|URL|'
Write-Output '|---|---|'

$NameUrl | ForEach-Object {
    $Name = $_.Item1
    $Url = $_.Item2

    Write-Output "|$Name|$Url|"
}