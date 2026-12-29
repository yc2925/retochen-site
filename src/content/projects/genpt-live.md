---
title: "GenPT-Live"
kind: featured
order: 5
discipline: "Interactive"
year: "2025"
label: "Real-time visuals"
line: "Cornell Design Tech · Real-time visuals"
thumb: "/media/cargo/L2863906813801857537907077980091-GenPT1.webp"
loop: "/media/cargo/L2721213225367760921735743184827-2025-12-03-01-15-33-1.mp4"
summary: "A real-time TouchDesigner tool where AI images are analysed and fed back into the model, so the visuals evolve on their own."
lede: "A real-time TouchDesigner tool where AI-generated images are analysed and fed back into the model, so the visuals keep evolving with minimal input."
spec:
  - ["Year", "Fall 2025"]
  - ["Status", "Proof of concept"]
  - ["Tools", "TouchDesigner · Python · StreamDiffusion"]
  - ["Team", "Reto Chen, Adrian Tsao"]
  - ["Role", "Visuals · TouchDesigner · StreamDiffusion"]
  - ["Context", "Coding for Design, Cornell Design Tech"]
---

 <figure class="hero"><video src="/media/cargo/L2721213225367760921735743184827-2025-12-03-01-15-33-1.mp4" poster="/media/cargo/genpt-poster.webp" width="1600" height="900" muted autoplay loop playsinline aria-label="GenPT-Live running in TouchDesigner: a generated street scene beside its palette strips and the control panel"></video></figure>
 <div class="sec"><h2>Challenge</h2><div><p>Typical AI image workflows stop at one output and need constant re-prompting. We wanted a loop that evolves on its own and can run as live visuals.</p></div></div>
 <div class="sec"><h2>Demo</h2><div>
  <a class="yt" href="https://youtu.be/YofMpuaJoAc" data-yt="YofMpuaJoAc" style="aspect-ratio:16/9" aria-label="Play video: GenPT-Live demo (YouTube)"><img src="/media/cargo/genpt-poster.webp" alt="" loading="lazy" decoding="async"><span class="yt-p" aria-hidden="true"></span></a>
 </div></div>

 <div class="sec"><h2>How it works</h2><div>
  <ol class="steps">
   <li>A prompt and model parameters (resolution, seed, model) go in.</li>
   <li>StreamDiffusion generates a frame, called from Python.</li>
   <li>TouchDesigner extracts the frame's palette into horizontal strips.</li>
   <li>The processed image feeds the next generation, so the visuals drift, mutate and settle.</li>
  </ol>
  <figure class="fig2"><img src="/media/cargo/K2721190753027621494696097128379--2025-12-02-200316.webp" alt="TouchDesigner node network for GenPT-Live"></figure>
  <p class="cap2">TouchDesigner network: generation, palette extraction and the feedback path</p>
  <figure class="fig2" style="margin-top:32px"><img src="/media/genpt/feedback.webp" alt="TouchDesigner with the TouchDiffusion component's Use Feedback switch turned on, beside a generated street and its palette strips"></figure>
  <p class="cap2">Feedback switched on in the TouchDiffusion component: each generated frame becomes the next input</p>
 </div></div>
 <div class="sec"><h2>Prompt studies</h2><div>
  <figure class="fig2"><div class="pairs">
   <img src="/media/cargo/A2721199382230031735287247577019-LondonIndustrialRev.webp" alt="London, Industrial Revolution study">
   <img src="/media/cargo/P2721199382119351270844990267323-LondonIndustrialRev-blur.webp" alt="London, Industrial Revolution study, palette strips">
   <img src="/media/cargo/H2721199589848136284888251015099-SanFran1950s2.webp" alt="San Francisco, 1950s study">
   <img src="/media/cargo/F2721199589719009076372284153787-SanFran1950s_blur2.webp" alt="San Francisco, 1950s study, palette strips">
   <img src="/media/cargo/C2721199689626574979583215706043-IthacaWinter2000s.webp" alt="Ithaca, winter 2000s study">
   <img src="/media/cargo/P2721199689460554282919829741499-IthacaWinter2000s-blur.webp" alt="Ithaca, winter 2000s study, palette strips">
  </div></figure>
  <p class="cap2">Each frame beside its palette strips: London, Industrial Revolution · San Francisco, 1950s · Ithaca, winter 2000s</p>
 </div></div>
 <div class="sec"><h2>Installation concept</h2><div>
  <figure class="fig2"><img src="/media/cargo/L2863906813801857537907077980091-GenPT1.webp" alt="Mock-up of GenPT-Live as a three-screen installation in a dark room"></figure>
  <p class="cap2" style="margin-bottom:20px">Mock-up: GenPT-Live as a three-screen installation</p>
  <p>Built for media artists, live performers, VJs and installation designers who want AI visuals that change over time without constant prompting.</p>
 </div></div>
 <div class="sec"><h2>Credits</h2><div><p>Class project for Coding for Design, Cornell Design Tech, Fall 2025.</p><p>Reto Chen: visual design, TouchDesigner network, StreamDiffusion pipeline. Adrian Tsao: Python, StreamDiffusion pipeline.</p></div></div>
