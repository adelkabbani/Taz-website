$filePath = "index.html"
$content = [System.IO.File]::ReadAllText($filePath, [System.Text.Encoding]::UTF8)

# ── Replace old experience CSS (lines 405-415) ──
$oldCSS = '    .experience-section { background: #f5f0eb; padding: 60px 48px; }
    .experience-inner { max-width: 1200px; margin: 0 auto; text-align: left; }
    .experience-inner h2 { font-family: var(--font-sans); font-size: clamp(28px,4vw,36px); font-weight: 700; color: #1a1a1a; margin-bottom: 16px; }
    .experience-inner .subtitle { font-size: 16px; color: #444; margin: 0 0 40px 0; line-height: 1.6; }
    .experience-grid { display: grid; grid-template-columns: repeat(3,1fr); gap: 24px; }
    .exp-card { background: #fff; border-radius: 20px; padding: 40px 32px; text-align: left; position: relative; overflow: hidden; transition: transform 0.3s ease, box-shadow 0.3s ease; }
    .exp-card:hover { transform: translateY(-4px); box-shadow: 0 12px 32px rgba(0,0,0,.08); }
    .exp-card::before { content:''; position:absolute; top:0; left:0; right:0; height:4px; background:#FFCC00; }
    .exp-icon { font-size: 32px; margin-bottom: 24px; display: block; }
    .exp-card h3 { font-family: '"'"'Playfair Display'"'"', serif; font-size: 22px; color: #1a1a1a; margin-bottom: 12px; font-weight: 600; }
    .exp-card p { font-size: 14px; color: #666; line-height: 1.65; }'

$newCSS = '    /* ── CINEMATIC EXPERIENCE SECTION ── */
    .experience-section { background: #050505; padding: 120px 72px; color: #fff; overflow: hidden; }
    .exp-cin-header { max-width: 1400px; margin: 0 auto 80px; display: flex; align-items: flex-end; justify-content: space-between; gap: 40px; }
    .exp-cin-heading { font-family: var(--font-display); font-size: clamp(64px, 9vw, 130px); font-weight: 400; line-height: 0.92; margin: 0; color: #fff; }
    .exp-cin-heading em { color: var(--gold); font-style: italic; display: block; }
    .exp-cin-sub { max-width: 360px; font-size: 15px; color: rgba(255,255,255,0.45); line-height: 1.7; flex-shrink: 0; padding-bottom: 8px; }
    .exp-cin-grid { max-width: 1400px; margin: 0 auto; display: grid; grid-template-columns: repeat(3,1fr); gap: 20px; }
    .exp-cin-card { position: relative; border-radius: 24px; overflow: hidden; aspect-ratio: 3/4; cursor: default; transition: box-shadow 0.5s ease; }
    .exp-cin-card:hover { box-shadow: 0 40px 100px rgba(0,0,0,0.8); }
    .exp-cin-img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; filter: brightness(0.55) saturate(0.75); transition: filter 0.6s ease, transform 0.6s ease; }
    .exp-cin-card:hover .exp-cin-img { filter: brightness(0.85) saturate(1.1); transform: scale(1.06); }
    .exp-cin-overlay { position: absolute; inset: 0; background: linear-gradient(to top, rgba(0,0,0,0.96) 0%, rgba(0,0,0,0.25) 55%, rgba(0,0,0,0) 100%); }
    .exp-cin-body { position: absolute; bottom: 0; left: 0; right: 0; padding: 36px 32px; }
    .exp-cin-num { display: block; font-size: 9px; font-weight: 700; letter-spacing: 4px; color: var(--gold); text-transform: uppercase; margin-bottom: 14px; }
    .exp-cin-line { width: 28px; height: 2px; background: linear-gradient(to right, var(--gold), transparent); margin-bottom: 14px; transition: width 0.5s ease; }
    .exp-cin-card:hover .exp-cin-line { width: 60px; }
    .exp-cin-body h3 { font-family: var(--font-display); font-size: clamp(22px, 2.2vw, 30px); font-weight: 400; color: #fff; margin: 0 0 10px; line-height: 1.1; }
    .exp-cin-body p { font-size: 13px; color: rgba(255,255,255,0.55); line-height: 1.65; margin: 0; max-height: 0; overflow: hidden; transition: max-height 0.5s ease, opacity 0.5s ease; opacity: 0; }
    .exp-cin-card:hover .exp-cin-body p { max-height: 80px; opacity: 1; }
    .exp-cin-corner-tag { position: absolute; top: 20px; right: 20px; font-size: 9px; font-weight: 700; letter-spacing: 2px; text-transform: uppercase; color: rgba(255,255,255,0.4); background: rgba(0,0,0,0.4); backdrop-filter: blur(8px); padding: 5px 12px; border-radius: 100px; border: 1px solid rgba(255,255,255,0.1); }
    @media (max-width: 900px) {
      .experience-section { padding: 80px 32px; }
      .exp-cin-header { flex-direction: column; align-items: flex-start; margin-bottom: 48px; }
      .exp-cin-grid { grid-template-columns: 1fr; }
      .exp-cin-card { aspect-ratio: 16/9; }
    }'

$content = $content.Replace($oldCSS, $newCSS)

# ── Replace old experience HTML ──
$oldHTML = '    <section class="deck-section experience-section">
      <div class="experience-inner stagger-parent">
        <h2 class="reveal">Step in. Breathe out.</h2>
        <p class="subtitle reveal">Thoughtful details and discreet service transform every journey into your personal sanctuary.</p>
        <div class="experience-grid">
          <div class="exp-card reveal">
            <span class="exp-icon" style="color: #c97a4e;">🚪</span>
            <h3>A welcome like no other</h3>
            <p>The door is opened for you. Your luggage is stowed. Everything is taken care of before you say a word.</p>
          </div>
          <div class="exp-card reveal">
            <span class="exp-icon" style="color: #7b61ff;">🎵</span>
            <h3>You set the tone</h3>
            <p>Sit back and relax. Music, temperature, and conversation will be adjusted entirely to your preferences.</p>
          </div>
          <div class="exp-card reveal">
            <span class="exp-icon" style="color: #ff7b54;">⚡</span>
            <h3>Recharge your batteries</h3>
            <p>Stay connected on the go with universal chargers for iOS and Android. Wi-Fi on select vehicles.</p>
          </div>
        </div>
      </div>
    </section>'

$newHTML = '    <section class="experience-section" id="experience">

      <!-- Cinematic Header -->
      <div class="exp-cin-header">
        <h2 class="exp-cin-heading reveal">Step in.<br><em>Breathe out.</em></h2>
        <p class="exp-cin-sub reveal">Thoughtful details and discreet service transform every journey into your personal sanctuary.</p>
      </div>

      <!-- Cinematic Portrait Cards -->
      <div class="exp-cin-grid" id="exp-cin-grid">

        <div class="exp-cin-card">
          <img class="exp-cin-img" src="https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800&auto=format&fit=crop" alt="Door service"/>
          <div class="exp-cin-overlay"></div>
          <span class="exp-cin-corner-tag">Arrival</span>
          <div class="exp-cin-body">
            <span class="exp-cin-num">01 / 03</span>
            <div class="exp-cin-line"></div>
            <h3>A welcome like no other</h3>
            <p>The door opens for you. Your luggage is stowed. Everything is handled before you say a word.</p>
          </div>
        </div>

        <div class="exp-cin-card">
          <img class="exp-cin-img" src="https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=800&auto=format&fit=crop" alt="Your music your mood"/>
          <div class="exp-cin-overlay"></div>
          <span class="exp-cin-corner-tag">In Cabin</span>
          <div class="exp-cin-body">
            <span class="exp-cin-num">02 / 03</span>
            <div class="exp-cin-line"></div>
            <h3>You set the tone</h3>
            <p>Music, temperature, and conversation adjusted entirely to your preferences. Not ours.</p>
          </div>
        </div>

        <div class="exp-cin-card">
          <img class="exp-cin-img" src="https://images.unsplash.com/photo-1616400619175-5beda3a17896?w=800&auto=format&fit=crop" alt="Stay connected"/>
          <div class="exp-cin-overlay"></div>
          <span class="exp-cin-corner-tag">Connectivity</span>
          <div class="exp-cin-body">
            <span class="exp-cin-num">03 / 03</span>
            <div class="exp-cin-line"></div>
            <h3>Always connected</h3>
            <p>High-speed Wi-Fi, USB-C and wireless charging on every vehicle. Never miss a beat.</p>
          </div>
        </div>

      </div>
    </section>'

$content = $content.Replace($oldHTML, $newHTML)
[System.IO.File]::WriteAllText($filePath, $content, [System.Text.Encoding]::UTF8)
Write-Host "Experience section replaced successfully"
