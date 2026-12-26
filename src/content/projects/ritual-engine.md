---
title: "Ritual Engine"
kind: featured
order: 3
discipline: "Interactive"
year: "2026"
label: "Interactive installation"
line: "Cornell Design Tech · Concept, sound, interaction"
thumb: "/media/ritual/hero.webp"
loop: "/media/loops/ritual.mp4"
summary: "An interactive audiovisual ritual: a camera reads the body, and eleven synchronised music stems wake one by one as the dancers earn them."
spec:
  - ["Year", "Fall 2026"]
  - ["Status", "Performed once with dancers, Cornell Tech"]
  - ["Context", "Independent study, Cornell Design Tech · Game Assemblies Lab"]
  - ["Role", "Concept · sound composition · interactive audiovisual design"]
  - ["Tools", "TouchDesigner · MediaPipe · Python · Ableton Live"]
  - ["System", "11 stems · 138 BPM · 4 thresholds"]
---

 <figure class="bleed"><img src="/media/ritual/hero.webp" alt="Performance output: a luminous particle field ringed by eleven named lights, several lit and joined by glowing strokes"></figure>

 <div class="sec"><h2>Concept</h2><div>
  <p>Ritual Engine began as a question about sacred architecture: can the attention, slowness and awe of a temple or church be built into a responsive digital space? It became a ritual for the dance floor. A camera, the Witness, reads the body. Eleven layers of music sleep until the body earns them, and every gesture held long enough wakes a voice, on the beat.</p>
  <p>The rules came first: a shrine, not a tool. The system interprets rather than obeys, early responses are legible and later ones more mysterious, and nothing is stored. Leave, and the voices return to silence, last to first.</p>
 </div></div>

 <div class="sec"><h2>Film</h2><div>
  <a class="yt" href="https://youtu.be/hsmEcuFUbAg" data-yt="hsmEcuFUbAg" style="aspect-ratio:2/1" aria-label="Play video: Ritual Engine documentation film (YouTube)"><img src="/media/ritual/hero.webp" alt="" loading="lazy" decoding="async"><span class="yt-p" aria-hidden="true"></span></a>
  <p class="cap2">Documentation film, 3:46</p>
 </div></div>

 <div class="sec"><h2>The ritual</h2><div>
  <figure class="fig2" style="background:none;padding:0"><img src="/media/ritual/plate.webp" alt="Plate I, The Ritual Engine: the Body and the Witness at the centre, four threshold orbits, and eleven lettered voices A to K with their instructions"></figure>
  <p class="cap2">Plate I. The Body, the Witness, and the Eleven Voices</p>
  <ol class="steps" style="margin-top:28px">
   <li><b>Arrival.</b> Arrive and stay, and the Atmosphere wakes. Walk gently for Texture.</li>
   <li><b>Gathering.</b> Bring another body, draw close together, open your arms: the three choirs.</li>
   <li><b>Pulse.</b> Sway and step in rhythm for Kick and Sub, come closer for the Melodic Bass, a quick right hand for Hats, a raised left hand for the Bell.</li>
   <li><b>Peak.</b> With seven voices awake, nod with the pulse and the Grime Lead completes the rite.</li>
  </ol>
  <p>Each voice is gated on the ones before it, so the peak has to be earned. Solo performers have a fallback path to the choirs; a group gets there faster.</p>
 </div></div>

 <div class="sec"><h2>How it works</h2><div>
  <ol class="steps">
   <li><b>Sensing.</b> A MediaPipe pose tracker in Python reads the body and sends 19 movement features to TouchDesigner over OSC: presence, proximity, arm span, hand and torso speed, leg rhythm, a head nod locked to the tempo.</li>
   <li><b>The arc.</b> A state machine in TouchDesigner applies each voice’s threshold, hold time and gate, then commits it on the next beat or bar so every change lands in time.</li>
   <li><b>Sound.</b> I composed eleven 8-bar stems at 138 BPM in Ableton Live. They loop continuously and in sync; the ritual only moves their volumes.</li>
   <li><b>Light.</b> The voices sit as embers in a ring around a particle field. A lit voice glows, and lit neighbours are joined by strokes that pulse with the beat.</li>
  </ol>
 </div></div>

 <div class="sec"><h2>Sound</h2><div>
  <figure class="fig2" style="background:none;padding:0"><img src="/media/ritual/ableton.webp" alt="Ableton Live session with the Ritual Engine tracks: kick, sub, hats, bell, grime lead, melodic bass, choirs, texture and atmosphere"></figure>
  <p class="cap2">The Ableton session: kick, sub, hats, bell, grime lead, melodic bass, three choirs, texture and atmosphere, rendered as sample-aligned stems</p>
 </div></div>

 <div class="sec"><h2>Development</h2><div>
  <div class="g2">
   <img src="/media/ritual/telemetry.webp" alt="Earlier build: the particle field under a telemetry readout of stage, movement, rhythm and charge, with a four-stage bar along the bottom">
   <img src="/media/ritual/constellation.webp" alt="Constellation preview: four lit voices joined by glowing strokes around the particle field">
  </div>
  <p class="cap2">October: one movement value pushing four stages, read on a telemetry HUD. November: per-voice body tracking, with progress moved into the image as a constellation</p>
  <p style="margin-top:28px">The first version measured overall motion in the camera image and pushed it through four stages. It proved the loop between movement and music, but every sound followed one number. The rebuild gave each voice its own relationship to the body, and moved feedback out of a HUD and into the artwork itself.</p>
 </div></div>

 <div class="sec"><h2>Credits</h2><div>
  <p>Independent study, Cornell Design Tech and the Game Assemblies Lab, Fall 2026.</p>
  <p>Reto Chen: Ritual Engine, sound composition and interactive audiovisual design. Particle system based on a TouchDesigner tutorial by PJ Creations. Dancers: Kira Cui, Jimmy Chen, Swar Sahgal.</p>
  <p>AI coding agents (Grok and Codex) helped build the system, working inside TouchDesigner and Ableton Live through MCP connections from my briefs. The concept, the composition, the design decisions and the review of every result were mine.</p>
 </div></div>
