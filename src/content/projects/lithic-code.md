---
title: "Lithic Code"
kind: featured
order: 7
discipline: "Interactive"
year: "2026"
label: "Creative coding"
line: "Cornell · Solo: geometry, code, interface"
thumb: "/media/lithic/thumb.webp"
loop: "/media/loops/lithic.mp4"
summary: "A procedural Gothic world builder for the web: draw a curve, and its measured shape decides which of 24 Gothic structures it becomes, built stone by stone."
spec:
  - ["Year", "Fall 2026"]
  - ["Status", "Live web app"]
  - ["Context", "DESIGN 6197/4197, Cornell · Jose Sanchez"]
  - ["Role", "Solo: concept, geometry, code, interface"]
  - ["Stack", "React · Three.js · Vite · Firebase"]
  - ["Live", "<a href=\"https://pwb-yc2925-project-64c07.web.app\" target=\"_blank\" rel=\"noopener\">Open the app ↗</a>"]
---

 <figure class="bleed"><img src="/media/lithic/dark.webp" alt="Procedural Gothic structures in carved stone on a misty terrain: a twin-gabled arch with tracery, a flying buttress and a long openwork band"></figure>

 <div class="sec"><h2>Concept</h2><div>
  <p>Lithic Code is a procedural world builder for Gothic architecture that runs in the browser. You draw a curve, and the curve’s own shape decides what it becomes: a closed upright circle becomes a rose window, a tall straight line a spire, an S-shaped arch an ogee. Each curve becomes carved stone, in the world, as you draw it.</p>
  <p>Every arch, tangency and stone is generated at run time from explicit geometric rules and exposed parameters. Nothing is hand-modelled, imported or AI-generated.</p>
  <p><a href="https://pwb-yc2925-project-64c07.web.app" target="_blank" rel="noopener">Try the live build ↗</a></p>
 </div></div>

 <div class="sec"><h2>Film</h2><div>
  <a class="yt" href="https://youtu.be/SPJ-TLSOHQE" data-yt="SPJ-TLSOHQE" style="aspect-ratio:16/9" aria-label="Play video: Lithic Code final review film, recorded from the running app (YouTube)"><img src="/media/lithic/variations.webp" alt="" loading="lazy" decoding="async"><span class="yt-p" aria-hidden="true"></span></a>
  <p class="cap2">Final review, 3:30. Everything on screen is the running app</p>
 </div></div>

 <div class="sec"><h2>The curve decides</h2><div>
  <figure class="fig2" style="background:none;padding:0"><img src="/media/lithic/typologies.webp" alt="Chart of 24 typologies in five families (rising arches, closed upright, closed on the ground, open and flat, vertical) with the curve glyph and selection rule for each"></figure>
  <p class="cap2">24 typologies in five families, each with the rule that selects it</p>
  <p style="margin-top:28px">Each curve is measured into a signature: whether it is closed, its rise over half-span, reverse bends, symmetry, verticality, winding, corners and roundness. The first rule that matches picks one of 24 typologies, from ogee hoods and rose windows to ribbed vaults, cloisters, spires and spiral stairs. Any typology can still be forced per curve.</p>
 </div></div>

 <div class="sec"><h2>From curve to stone</h2><div>
  <ol class="steps">
   <li><b>Curve.</b> A freehand stroke is stabilised, simplified into an editable spline and resampled by arc length.</li>
   <li><b>Signature.</b> The measured shape selects a typology.</li>
   <li><b>Grammar.</b> Exact constructions build the Gothic skeleton: two-centred pointed arches from circle intersections, lancets, and oculi and foils placed by tangency.</li>
   <li><b>Stone.</b> The skeleton is laid stone by stone in five build phases (voussoirs on arcs, coursed blocks on piers, keystones, bosses and finials), with an overlap test that rejects clashing stones.</li>
  </ol>
  <figure class="fig2" style="background:none;padding:0;margin-top:20px"><img src="/media/lithic/construction.webp" alt="Debug view of an arch with its construction geometry: arch circles, the oculus and its tangency lines, and foil circles"></figure>
  <p class="cap2">Construction geometry, shown live: arch circles, the oculus solved by tangency to the arch and both lancets, then the foils</p>
  <pre class="code">Springing points  P = (±a, 0)
Arc centres       C = (∓c, 0),  radius R = a + c
Apex height       h = √(a² + 2ac)     equilateral arch (c = a): h = √3·a
Tangency          external |C₁C₂| = r₁ + r₂   internal |C₁C₂| = |r₁ − r₂|</pre>
  <p class="cap2">The two-centred pointed arch and the tangency rules behind the tracery</p>
 </div></div>

 <div class="sec"><h2>Making it visible</h2><div>
  <figure class="fig2" style="background:none;padding:0"><img src="/media/lithic/phases.webp" alt="The app interface in debug mode: stones coloured by build phase, labelled members, a per-phase table of stone counts and the world outliner"></figure>
  <p class="cap2">Debug layers: stones coloured by build phase, member labels, per-phase counts and the rule log</p>
  <p style="margin-top:28px">Debug layers expose the whole chain: which rule fired, the construction geometry, member types, stones by kind or phase, overlap conflicts linked to the blocking stone, a build timelapse and a stone inspector. They are how the bugs were found. A validation suite runs 183 checks on the world, and the 30-curve sample world builds with geometric error below 3×10⁻¹³.</p>
 </div></div>

 <div class="sec"><h2>Views</h2><div>
  <div class="g2">
   <img src="/media/lithic/xray.webp" alt="X-ray view: the structures as white wireframe on black">
   <img src="/media/lithic/pointcloud.webp" alt="Point cloud survey view: stone surfaces sampled into points, with survey stations reporting measured data">
  </div>
  <p class="cap2">X-ray, weighted by prominence; point-cloud survey, where each station reports only measured data</p>
  <figure class="fig2" style="background:none;padding:0;margin-top:20px"><img src="/media/lithic/variations.webp" alt="The app with the curve sandbox on the left and the 5 Sample world in the middle: rose, wheel and spherical-triangle windows, canopy, spire, chapter house, vaults, cloister and stair"></figure>
  <p class="cap2">The Sample world: the curve sandbox on the left, every typology built side by side</p>
 </div></div>

 <div class="sec"><h2>Development</h2><div>
  <p>The project started in September as weekly studies in particles, noise, terrain, erosion, vegetation, voxels and Firebase, then turned to ornament that could grow by rules. Growth was the wrong engine: branching ornament kept reading as plants, breaking the project’s own rule that ornament stay architectural. In mid-November I changed the question from “how does ornament grow?” to “what should a drawn curve become?”, and rebuilt the project as a grammar.</p>
  <p>The lesson that carried it: a Gothic window is not a shape to draw but a construction, circles, intersections and tangencies applied in order. Once the rules were explicit, every element could be checked numerically.</p>
 </div></div>

 <div class="sec"><h2>Credits</h2><div>
  <p>Solo project for DESIGN 6197/4197, Cornell University, Fall 2026, taught by Jose Sanchez.</p>
  <p>AI coding assistants helped write and refactor the code from my briefs, references and design review. The design decisions and the review of every result were mine. Libraries: React, Three.js, React Three Fiber, drei, polygon-clipping, Vite and Firebase. No AI-generated or downloaded content appears in the app.</p>
 </div></div>
