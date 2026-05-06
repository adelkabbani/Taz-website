const fs = require('fs');
let content = fs.readFileSync('index.html', 'utf8');
let lines = content.split('\n');
lines.splice(914, 96, \          <!-- Apple Cards Carousel -->
          <div class="apl-track-wrap">
            <div class="apl-track" id="apl-track">
              <div class="apl-track-inner" id="apl-track-inner">

                <!-- Card 0 -->
                <div class="apl-card-wrap" data-index="0">
                  <button class="apl-card">
                    <img src="https://images.unsplash.com/photo-1436491865332-7a61a109cc05?w=1200&auto=format&fit=crop" alt="Airport Transfers" class="apl-card-img" loading="lazy">
                    <div class="apl-card-top-grad"></div>
                    <div class="apl-card-meta">
                      <p class="apl-card-tag">Airport Transfers</p>
                      <h3 class="apl-card-title">Smooth landings, every time.</h3>
                    </div>
                  </button>
                </div>

                <!-- Card 1 -->
                <div class="apl-card-wrap" data-index="1">
                  <button class="apl-card">
                    <img src="https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=1200&auto=format&fit=crop" alt="Hourly & Full Day Hire" class="apl-card-img" loading="lazy">
                    <div class="apl-card-top-grad"></div>
                    <div class="apl-card-meta">
                      <p class="apl-card-tag">Hourly & Full Day Hire</p>
                      <h3 class="apl-card-title">Seize the day.</h3>
                    </div>
                  </button>
                </div>

                <!-- Card 2 -->
                <div class="apl-card-wrap" data-index="2">
                  <button class="apl-card">
                    <img src="https://images.unsplash.com/photo-1465447142348-e9952c393450?w=1200&auto=format&fit=crop" alt="City-to-City" class="apl-card-img" loading="lazy">
                    <div class="apl-card-top-grad"></div>
                    <div class="apl-card-meta">
                      <p class="apl-card-tag">City-to-City</p>
                      <h3 class="apl-card-title">Between cities, done better.</h3>
                    </div>
                  </button>
                </div>

                <!-- Card 3 -->
                <div class="apl-card-wrap" data-index="3">
                  <button class="apl-card">
                    <img src="https://images.unsplash.com/photo-1497366216548-37526070297c?w=1200&auto=format&fit=crop" alt="Enterprise & Agency" class="apl-card-img" loading="lazy">
                    <div class="apl-card-top-grad"></div>
                    <div class="apl-card-meta">
                      <p class="apl-card-tag">Enterprise & Agency</p>
                      <h3 class="apl-card-title">Corporate travel, simplified.</h3>
                    </div>
                  </button>
                </div>

                <!-- Card 4 -->
                <div class="apl-card-wrap" data-index="4">
                  <button class="apl-card">
                    <img src="https://images.unsplash.com/photo-1519741497674-611481863552?w=1200&auto=format&fit=crop" alt="Chauffeur Service" class="apl-card-img" loading="lazy">
                    <div class="apl-card-top-grad"></div>
                    <div class="apl-card-meta">
                      <p class="apl-card-tag">Chauffeur Service</p>
                      <h3 class="apl-card-title">White-glove at every mile.</h3>
                    </div>
                  </button>
                </div>

                <!-- Card 5 -->
                <div class="apl-card-wrap" data-index="5">
                  <button class="apl-card">
                    <img src="https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=1200&auto=format&fit=crop" alt="Long Distance" class="apl-card-img" loading="lazy">
                    <div class="apl-card-top-grad"></div>
                    <div class="apl-card-meta">
                      <p class="apl-card-tag">Long Distance</p>
                      <h3 class="apl-card-title">The road, reimagined.</h3>
                    </div>
                  </button>
                </div>

              </div>
            </div>

            <!-- Apple Carousel Nav Arrows -->
            <div class="apl-nav">
              <button class="apl-nav-btn" id="apl-prev" disabled>
                <svg viewBox="0 0 24 24"><path d="M15 18l-6-6 6-6"/></svg>
              </button>
              <button class="apl-nav-btn" id="apl-next">
                <svg viewBox="0 0 24 24"><path d="M9 18l6-6-6-6"/></svg>
              </button>
            </div>
          </div>\);
fs.writeFileSync('index.html', lines.join('\n'));
