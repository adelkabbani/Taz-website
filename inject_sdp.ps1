$filePath = "index.html"
$content = [System.IO.File]::ReadAllText($filePath, [System.Text.Encoding]::UTF8)

$script = @"
  <script>
    /* SDP ORBIT SPLIT PANEL */
    var SDP_DATA = {
      0: { eyebrow:'Transfer Service', title:'Airport Transfers', subtitle:'Seamless journeys, from gate to destination.', desc:'Whether you are arriving or departing, our meet-and-greet chauffeurs ensure a stress-free transition. We monitor your flight in real-time, so we are always there.', tag:'BER \u00b7 TXL \u00b7 SXF', img:'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?w=1400&auto=format&fit=crop', features:[{icon:'\u2708\ufe0f',title:'Flight Monitoring',desc:'We track your flight in real-time'},{icon:'\uD83E\uDEA7',title:'Meet & Greet',desc:'Chauffeur waiting with name sign'},{icon:'\u23f1\ufe0f',title:'60 min Free Wait',desc:'Included for all airport rides'},{icon:'\uD83E\uDDF3',title:'Luggage Assist',desc:'Help loading and unloading bags'}] },
      1: { eyebrow:'Flexible Hire', title:'Hourly Hire', subtitle:'Your schedule. Your rules. Your chauffeur.', desc:'Book your chauffeur for 2 to 24 hours. Perfect for city meetings, events, or a full day of appointments. Multiple stops, no fixed route.', tag:'2 \u2013 24 Hours', img:'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=1400&auto=format&fit=crop', features:[{icon:'\uD83D\uDDFA\ufe0f',title:'Multiple Stops',desc:'Unlimited destinations per booking'},{icon:'\uD83D\uDCC5',title:'Flexible Duration',desc:'2hr minimum, up to 24 hours'},{icon:'\uD83D\uDCDE',title:'On-call Standby',desc:'Chauffeur waits while you meet'},{icon:'\uD83C\uDFD9\ufe0f',title:'Berlin-Wide',desc:'Full city & Brandenburg coverage'}] },
      2: { eyebrow:'Intercity Travel', title:'City-to-City', subtitle:'Between cities, done beautifully.', desc:'Comfortable, door-to-door intercity travel across Germany and beyond. No trains, no queues, no compromises. Fixed flat rates — you always know what you will pay.', tag:'DE \u00b7 PL \u00b7 NL \u00b7 AT', img:'https://images.unsplash.com/photo-1465447142348-e9952c393450?w=1400&auto=format&fit=crop', features:[{icon:'\uD83D\uDCB6',title:'Flat Rate Pricing',desc:'Transparent, all-inclusive fare'},{icon:'\uD83D\uDEE3\ufe0f',title:'Any Route',desc:'Germany and neighbouring countries'},{icon:'\u2615',title:'Comfort Stops',desc:'Planned breaks on request'},{icon:'\uD83D\uDD07',title:'Private Cabin',desc:'Complete privacy, zero interruptions'}] },
      3: { eyebrow:'Corporate Travel', title:'Enterprise', subtitle:'Corporate travel, effortlessly managed.', desc:'Streamline your company ground transportation with TAZ Enterprise. Centralised billing, dedicated account management, and consistent service standards.', tag:'Corporate Accounts', img:'https://images.unsplash.com/photo-1497366216548-37526070297c?w=1400&auto=format&fit=crop', features:[{icon:'\uD83C\uDFE2',title:'Central Billing',desc:'Single invoice for all trips'},{icon:'\uD83D\uDCCA',title:'Travel Reporting',desc:'Usage analytics and cost centres'},{icon:'\uD83D\uDC54',title:'Dedicated Account',desc:'Personal account manager'},{icon:'\u26A1',title:'Priority Dispatch',desc:'First in line, every time'}] },
      4: { eyebrow:'Premium Service', title:'Chauffeur', subtitle:'White-glove luxury, every single mile.', desc:'Our most exclusive service. A professionally dressed, vetted chauffeur. Privacy glass, chilled water, and absolute discretion. For moments that demand perfection.', tag:'White-Glove', img:'https://images.unsplash.com/photo-1519741497674-611481863552?w=1400&auto=format&fit=crop', features:[{icon:'\uD83D\uDEE1\ufe0f',title:'Privacy Glass',desc:'Tinted windows, complete discretion'},{icon:'\uD83C\uDFA9',title:'Suited Chauffeur',desc:'Professionally dressed drivers'},{icon:'\uD83C\uDF39',title:'Personalisation',desc:'Pre-set preferences for regulars'},{icon:'\uD83D\uDCA7',title:'Refreshments',desc:'Chilled water and amenity kit'}] },
      5: { eyebrow:'Long Haul', title:'Long Distance', subtitle:'The road, reimagined for every kilometre.', desc:'For journeys over 500km, our long-distance service provides unrivalled comfort across borders. Business-class legroom, Wi-Fi, and a driver who knows the road.', tag:'500 km+', img:'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=1400&auto=format&fit=crop', features:[{icon:'\uD83D\uDECB\ufe0f',title:'Reclining Seats',desc:'Premium comfort for long runs'},{icon:'\uD83D\uDCF6',title:'Onboard Wi-Fi',desc:'Stay connected all journey'},{icon:'\uD83C\uDF0D',title:'International',desc:'Cross-border with one booking'},{icon:'\uD83D\uDD0B',title:'Device Charging',desc:'USB-C and wireless chargers'}] }
    };
    var sdpEl = document.getElementById('sdp');
    var sdpImg = document.getElementById('sdp-img');
    var sdpEye = document.getElementById('sdp-eyebrow');
    var sdpTitle = document.getElementById('sdp-title');
    var sdpTag = document.getElementById('sdp-tag');
    var sdpSub = document.getElementById('sdp-sub');
    var sdpDesc = document.getElementById('sdp-desc');
    var sdpFeats = document.getElementById('sdp-features');
    var orbitRingEl = document.getElementById('orbit-ring');
    function openSdp(index) {
      var d = SDP_DATA[index]; if (!d) return;
      sdpImg.src = d.img; sdpImg.alt = d.title;
      sdpEye.textContent = d.eyebrow; sdpTitle.textContent = d.title;
      sdpTag.textContent = d.tag; sdpSub.textContent = d.subtitle;
      sdpDesc.textContent = d.desc;
      sdpFeats.innerHTML = d.features.map(function(f) {
        return '<div class="sdp-feat"><span class="sdp-feat-icon">' + f.icon + '</span><div class="sdp-feat-text"><strong>' + f.title + '</strong><span>' + f.desc + '</span></div></div>';
      }).join('');
      sdpEl.classList.add('open');
      document.body.style.overflow = 'hidden';
      if (orbitRingEl) orbitRingEl.style.animationPlayState = 'paused';
    }
    window.closeSdp = function() {
      sdpEl.classList.remove('open');
      document.body.style.overflow = '';
      if (orbitRingEl) orbitRingEl.style.animationPlayState = 'running';
    };
    document.getElementById('sdp-close').addEventListener('click', window.closeSdp);
    document.addEventListener('keydown', function(e) { if (e.key === 'Escape') window.closeSdp(); });
    document.querySelectorAll('.o-card').forEach(function(card) {
      card.addEventListener('click', function(e) {
        e.stopPropagation();
        openSdp(parseInt(card.dataset.index));
      });
    });
  </script>
"@

$content = $content.Replace("</body>", $script + "</body>")
[System.IO.File]::WriteAllText($filePath, $content, [System.Text.Encoding]::UTF8)
Write-Host "Done - SDP script injected"
