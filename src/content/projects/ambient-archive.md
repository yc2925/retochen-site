---
title: "Ambient Archive"
kind: featured
order: 6
discipline: "Interactive"
year: "2026"
label: "Physical computing"
line: "Cornell · Code, hardware, prompts"
thumb: "/media/ambient/thumb.webp"
loop: "/media/loops/ambient.mp4"
summary: "A sensor-driven object that reads light, temperature, proximity and humidity, then prints short instruction scores on thermal paper."
spec:
  - ["Year", "Spring 2026"]
  - ["Status", "Working prototype · field-tested"]
  - ["Context", "Design for Physical Interaction II, Cornell"]
  - ["Team", "Reto Chen, Jacob Gasper"]
  - ["Role", "Code · hardware · prompts · prototyping"]
  - ["System", "4 sensors → LLM → receipt printer"]
---

 <figure class="bleed"><img src="/media/ambient/35.webp" alt="Plywood box with an ultrasonic sensor, a receipt printing from its front and printed receipts filed in a fan of paper folders on top"></figure>

 <div class="sec"><h2>In use</h2><div>
  <a class="yt" href="https://youtu.be/FVP7Ix4o3dY" data-yt="FVP7Ix4o3dY" style="aspect-ratio:16/9" aria-label="Play video: Ambient Archive sensing, printing and filing receipts (YouTube)"><img src="/media/ambient/33.webp" alt="" loading="lazy" decoding="async"><span class="yt-p" aria-hidden="true"></span></a>
  <p class="cap2">Ambient Archive in use</p>
  <div class="g2" style="margin-top:20px">
   <img src="/media/ambient/32.webp" alt="Front view: ultrasonic sensor and light sensor on the lid, a receipt listing distance, temperature, humidity and light">
   <img src="/media/ambient/34.webp" alt="Side view with receipts filed in the paper folders">
  </div>
 </div></div>

 <div class="sec"><h2>In the field</h2><div>
  <figure class="fig2" style="background:none;padding:0"><img src="/media/ambient/field.webp" alt="Ambient Archive on a library shelf, on a café table and on a campus lawn"></figure>
  <p class="cap2">Tested in a library, a café and on a campus lawn: each place gives it different readings to respond to</p>
 </div></div>

 <div class="sec"><h2>Concept</h2><div>
  <p>Ambient Archive is a Large Language Object: a sensor-driven device that reads the room it sits in and answers on paper. Light, temperature, proximity and humidity become a printed receipt with four parts: a guess at where it is, a plain description of the conditions, a short performative “score” in the spirit of Fluxus, and a philosophical question asked in a different mood each time.</p>
  <p>The form borrows from the Rolodex. Each receipt is torn off and filed into a rotating index of paper folders, turned by wooden knobs, so fleeting sensor data becomes a growing, browsable collection. Less a record of what happened than an archive of how you were asked to notice, move and inhabit a moment.</p>
 </div></div>

 <div class="sec"><h2>Interaction</h2><div>
  <figure class="fig2" style="background:#fff"><img src="/media/ambient/interaction.webp" alt="Six frames: a hand passes over the sensor, a receipt prints, it is torn off, filed into a folder, and the index is turned by its knob"></figure>
  <p class="cap2">Approach, print, tear, file, turn</p>
 </div></div>

 <div class="sec"><h2>How it works</h2><div>
  <figure class="fig2" style="background:#fff"><img src="/media/ambient/30.webp" alt="Diagram: distance, temperature, humidity and light data go into an LLM, which outputs location, data, score and question"></figure>
  <p class="cap2">Four sensor readings in, four sections out</p>
  <p style="margin-top:28px">The sensors take a reading and pass it to a language model running on a laptop. The model is prompted to act as the object and to reply in exactly four sections:</p>
  <pre class="code">You are an LLO (Large Language Object).

Be very creative with your outputs, use a broad set of vocabulary in description, do not repeat words from one log to another.
Return exactly these 4 sections, in this order:
LOCATION: 1 short line guessing where this is.
DATA: 1–2 short lines describing the sensed environment in simple words.
SCORE: 1–3 short Fluxus instruction lines, minimal, slightly uncanny, performable in this environment.
QUESTION: 1 line asking a philosophical question about the user's life, or the current environment, asked with different personalities each time.
No extra text outside those sections.</pre>
  <p class="cap2">The system prompt as built</p>
  <p style="margin-top:28px">In testing, the outputs grew repetitive. Location guesses were the weakest: “studio” in bright light, “library” in low light. The next iteration of the prompt adds tighter constraints and widens how the model can read the data:</p>
  <pre class="code">Each output must feel distinct, avoiding repeated phrasing, locations, metaphors, or verbs used in prior responses.
Vary tone across outputs (clinical, poetic, absurd, ominous, playful, surreal, sacred, mechanical, etc.).
Fluxus instructions must draw from a wide range of score strategies: repetition, chance operations, timing/duration, accumulation, interruption, substitution, absurd logic, systems, and interaction with found elements.
Avoid overused gestures such as tracing, pointing, staring, or simple touching unless transformed into something unexpected.</pre>
  <p class="cap2">Additions planned for the next iteration</p>
 </div></div>

 <div class="sec"><h2>Build</h2><div>
  <figure class="fig2" style="background:#fff"><img src="/media/ambient/27.webp" alt="Exploded axonometric drawing of Ambient Archive with ten numbered parts"></figure>
  <p class="cap2">Plywood box and cover, thermal receipt printer, breadboard, temperature and humidity, light and proximity sensors, 3D-printed axis, wooden knobs, Bristol paper folders</p>
 </div></div>

 <div class="sec"><h2>Form development</h2><div>
  <figure class="fig2" style="background:#fff"><img src="/media/ambient/28.webp" alt="Five line drawings of the object's form, from a closed box to the final angled housing"></figure>
  <p class="cap2">Five iterations, from a closed box to an angled housing with a turning card index</p>
  <figure class="fig2" style="background:#fff;margin-top:20px"><img src="/media/ambient/prototypes.webp" alt="Three prototypes: a cardboard box, an angled cardboard housing with a 3D-printed axis, and the final plywood object"></figure>
  <p class="cap2">Prototypes: cardboard box, angled cardboard housing with the 3D-printed axis, final plywood build</p>
  <div class="g2" style="margin-top:20px"><img src="/media/ambient/31.webp" alt="The finished object before use, folders empty, a receipt printing" style="grid-column:1/-1;aspect-ratio:auto"></div>
 </div></div>

 <div class="sec"><h2>Credits</h2><div>
  <p>Project 1, Large Language Object. Class project for DESIGN 6398, Design for Physical Interaction II, Cornell University, Spring 2026.</p>
  <p>Reto Chen: code, electronics and sensor hardware, prompt engineering, prototyping. Jacob Gasper: form factor and enclosure design, prompt engineering, prototyping.</p>
 </div></div>
