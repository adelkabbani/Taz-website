$filePath = "index.html"
$lines = [System.IO.File]::ReadAllLines($filePath, [System.Text.Encoding]::UTF8)

# Build new CSS lines to replace lines 405-415 (0-indexed: 404-414)
$newCSSLines = @(
'    /* -- CINEMATIC EXPERIENCE SECTION -- */',
'    .experience-section { background: #050505; padding: 120px 72px; color: #fff; overflow: hidden; }',
'    .exp-cin-header { max-width: 1400px; margin: 0 auto 80px; display: flex; align-items: flex-end; justify-content: space-between; gap: 40px; }',
'    .exp-cin-heading { font-family: var(--font-display); font-size: clamp(64px, 9vw, 130px); font-weight: 400; line-height: 0.92; margin: 0; color: #fff; }',
'    .exp-cin-heading em { color: var(--gold); font-style: italic; display: block; }',
'    .exp-cin-sub { max-width: 360px; font-size: 15px; color: rgba(255,255,255,0.45); line-height: 1.7; flex-shrink: 0; padding-bottom: 8px; }',
'    .exp-cin-grid { max-width: 1400px; margin: 0 auto; display: grid; grid-template-columns: repeat(3,1fr); gap: 20px; }',
'    .exp-cin-card { position: relative; border-radius: 24px; overflow: hidden; aspect-ratio: 3/4; cursor: default; transition: box-shadow 0.5s ease; }',
'    .exp-cin-card:hover { box-shadow: 0 40px 100px rgba(0,0,0,0.8); }',
'    .exp-cin-img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; filter: brightness(0.55) saturate(0.75); transition: filter 0.6s ease, transform 0.6s ease; }',
'    .exp-cin-card:hover .exp-cin-img { filter: brightness(0.85) saturate(1.1); transform: scale(1.06); }',
'    .exp-cin-overlay { position: absolute; inset: 0; background: linear-gradient(to top, rgba(0,0,0,0.96) 0%, rgba(0,0,0,0.25) 55%, rgba(0,0,0,0) 100%); }',
'    .exp-cin-body { position: absolute; bottom: 0; left: 0; right: 0; padding: 36px 32px; }',
'    .exp-cin-num { display: block; font-size: 9px; font-weight: 700; letter-spacing: 4px; color: var(--gold); text-transform: uppercase; margin-bottom: 14px; }',
'    .exp-cin-line { width: 28px; height: 2px; background: linear-gradient(to right, var(--gold), transparent); margin-bottom: 14px; transition: width 0.5s ease; }',
'    .exp-cin-card:hover .exp-cin-line { width: 60px; }',
'    .exp-cin-body h3 { font-family: var(--font-display); font-size: clamp(22px, 2.2vw, 30px); font-weight: 400; color: #fff; margin: 0 0 10px; line-height: 1.1; }',
'    .exp-cin-body p { font-size: 13px; color: rgba(255,255,255,0.55); line-height: 1.65; margin: 0; max-height: 0; overflow: hidden; transition: max-height 0.5s ease, opacity 0.5s ease; opacity: 0; }',
'    .exp-cin-card:hover .exp-cin-body p { max-height: 80px; opacity: 1; }',
'    .exp-cin-corner-tag { position: absolute; top: 20px; right: 20px; font-size: 9px; font-weight: 700; letter-spacing: 2px; text-transform: uppercase; color: rgba(255,255,255,0.5); background: rgba(0,0,0,0.4); backdrop-filter: blur(8px); padding: 5px 12px; border-radius: 100px; border: 1px solid rgba(255,255,255,0.1); }',
'    @media (max-width: 900px) {',
'      .exp-cin-header { flex-direction: column; align-items: flex-start; margin-bottom: 48px; }',
'      .exp-cin-grid { grid-template-columns: 1fr; }',
'      .exp-cin-card { aspect-ratio: 16/9; }',
'    }'
)

# Replace lines 404-414 (0-indexed) = lines 405-415 (1-indexed) with new CSS
$newLines = New-Object System.Collections.Generic.List[string]
for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($i -eq 404) {
        foreach ($l in $newCSSLines) { $newLines.Add($l) }
    } elseif ($i -ge 405 -and $i -le 414) {
        # skip old CSS lines
    } else {
        $newLines.Add($lines[$i])
    }
}

$lines = $newLines.ToArray()

# Now find the experience section HTML (search for "deck-section experience-section")
$startIdx = -1
$endIdx = -1
for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -match 'deck-section experience-section') { $startIdx = $i }
    if ($startIdx -ge 0 -and $i -gt $startIdx -and $lines[$i] -match '^\s*</section>') { $endIdx = $i; break }
}

Write-Host "Found HTML section at lines $($startIdx+1) to $($endIdx+1)"

$newHTMLLines = @(
'    <section class="experience-section" id="experience">',
'',
'      <!-- Cinematic Header -->',
'      <div class="exp-cin-header">',
'        <h2 class="exp-cin-heading reveal">Step in.<br><em>Breathe out.</em></h2>',
'        <p class="exp-cin-sub reveal">Thoughtful details and discreet service transform every journey into your personal sanctuary.</p>',
'      </div>',
'',
'      <!-- Cinematic Portrait Cards -->',
'      <div class="exp-cin-grid">',
'',
'        <div class="exp-cin-card">',
'          <img class="exp-cin-img" src="https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800&auto=format&fit=crop" alt="Door service"/>',
'          <div class="exp-cin-overlay"></div>',
'          <span class="exp-cin-corner-tag">Arrival</span>',
'          <div class="exp-cin-body">',
'            <span class="exp-cin-num">01 / 03</span>',
'            <div class="exp-cin-line"></div>',
'            <h3>A welcome like no other</h3>',
'            <p>The door opens for you. Luggage stowed. Everything handled before you say a word.</p>',
'          </div>',
'        </div>',
'',
'        <div class="exp-cin-card">',
'          <img class="exp-cin-img" src="https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=800&auto=format&fit=crop" alt="Music and ambience"/>',
'          <div class="exp-cin-overlay"></div>',
'          <span class="exp-cin-corner-tag">In Cabin</span>',
'          <div class="exp-cin-body">',
'            <span class="exp-cin-num">02 / 03</span>',
'            <div class="exp-cin-line"></div>',
'            <h3>You set the tone</h3>',
'            <p>Music, temperature, and conversation adjusted entirely to your preferences. Not ours.</p>',
'          </div>',
'        </div>',
'',
'        <div class="exp-cin-card">',
'          <img class="exp-cin-img" src="https://images.unsplash.com/photo-1616400619175-5beda3a17896?w=800&auto=format&fit=crop" alt="Stay connected"/>',
'          <div class="exp-cin-overlay"></div>',
'          <span class="exp-cin-corner-tag">Connectivity</span>',
'          <div class="exp-cin-body">',
'            <span class="exp-cin-num">03 / 03</span>',
'            <div class="exp-cin-line"></div>',
'            <h3>Always connected</h3>',
'            <p>High-speed Wi-Fi, USB-C and wireless charging. Stay productive or simply unwind.</p>',
'          </div>',
'        </div>',
'',
'      </div>',
'    </section>'
)

$finalLines = New-Object System.Collections.Generic.List[string]
for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($i -eq $startIdx) {
        foreach ($l in $newHTMLLines) { $finalLines.Add($l) }
    } elseif ($i -gt $startIdx -and $i -le $endIdx) {
        # skip old HTML
    } else {
        $finalLines.Add($lines[$i])
    }
}

[System.IO.File]::WriteAllLines($filePath, $finalLines.ToArray(), [System.Text.Encoding]::UTF8)
Write-Host "Done - Cinematic experience section applied"
