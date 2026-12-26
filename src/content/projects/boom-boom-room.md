---
title: "Boom Boom Room"
kind: featured
order: 4
discipline: "Experiential"
year: "2026"
label: "Spatial design"
client: "Client · MATTE"
line: "Kilian Paris · MATTE · Venue layout model"
thumb: "/media/cargo/K3179901652859035800518295592891-Boom1.webp"
summary: "The venue for Kilian Paris’s Midnight Espresso NYFW party, rebuilt as a digital interior: an AI model drives Blender through MCP, checked against plans and photographs."
spec:
  - ["Client", "Kilian Paris"]
  - ["Agency", "MATTE Projects"]
  - ["Role", "Rhino model · AI-directed Blender build"]
  - ["Event", "Midnight Espresso · NYFW 2026 · The Standard, High Line"]
  - ["Status", "Venue model for layout planning"]
  - ["Tools", "Rhino · Blender · GPT-6 Astra via MCP"]
---

 <figure class="bleed"><img src="/media/boom/bar.webp" alt="Render of the bar: a flared ribbed canopy rising from the bar, a ceiling of reflective discs, bar stools and a night skyline through the windows"></figure>

 <div class="sec"><h2>Brief</h2><div>
  <p>For the second stop of Kilian Paris’s Cocktails Collection tour, MATTE Projects brought Midnight Espresso to life with a New York Fashion Week party at the Boom Boom Room. Hosted by Kilian Hennessy and Jordyn Woods, the night drew more than 400 guests from music, fashion and entertainment for cocktails, live jazz and sets by DJs Tjani and Kitty Ca$h.</p>
  <p>My part, during the MATTE fellowship: rebuild the venue, the bar at the top of The Standard, High Line, as an accurate digital interior for planning the event layout. I built the base model in Rhino, then directed an AI model, GPT-6 Astra, to work inside Blender through MCP, refining the scene from floor plans, photographs and marked-up screenshots.</p>
  <p>The aim was to see how far AI can take spatial modelling while the architectural judgement stays with the designer: deciding what counts as evidence, catching errors, and checking every change against the real room.</p>
 </div></div>

 <div class="sec"><h2>Workflow</h2><div>
  <figure class="fig2" style="background:none;padding:0"><img src="/media/boom/workflow.webp" alt="Workflow diagram in six steps: gather references, audit the scene, repair geometry, refine the interior, light the scene, render and verify"></figure>
  <p class="cap2">Six steps, each tagged by who does the work: the AI model, Blender, or both</p>
 </div></div>

 <div class="sec"><h2>Directing the model</h2><div>
  <p>The instructions read like a brief to a junior modeller. They set an order of evidence, name which photograph to use for which element, and say how to prove each fix. An excerpt:</p>
  <pre class="code">REFERENCE PRIORITY
My explicit correction of the ramp takes priority.
Use the photographs as the primary evidence for visible geometry, furniture, ceiling construction, proportions, and materials.
Use the Rhino model as a supporting spatial framework. Correct or replace imported geometry where it conflicts with the photographs.

1. FIX THE RAMP FIRST
Derive the slope from the actual rise and available run; report these values rather than inventing them.
Verify the correction in a side section and a close perspective view.

3. RECONSTRUCT THE CEILING AND BAR CANOPY
Replace the canopy’s flat-disc appearance with the photographed flared, tree-like form.
Inspect these forms from below at eye level, not only from above.

5. VALIDATE AND DELIVER
Work in this order: ramp → major shapes → furniture → ceiling detail → materials.
Match camera perspective before changing geometry to fit a photograph.</pre>
  <p class="cap2">From the round three prompt, shortened</p>
 </div></div>

 <div class="sec"><h2>Four rounds</h2><div>
  <ol class="steps">
   <li><b>Blockout.</b> Floor plan and photographs set the layout, the scale and the major forms.</li>
   <li><b>Rhino integration.</b> Audited my Rhino geometry in Blender and changed the workflow to reuse it rather than rebuild it.</li>
   <li><b>Geometry and interior.</b> Corrected the ramp, then rebuilt the furniture, ceiling and bar canopy from photographs.</li>
   <li><b>Lighting and finishes.</b> Added the missing column base, the reddish-amber light, the blue-hour skyline and the carpet.</li>
  </ol>
 </div></div>

 <div class="sec"><h2>The room</h2><div>
  <figure class="fig2" style="background:none;padding:0"><img src="/media/boom/overview.webp" alt="Cutaway overview of the whole floor: the serpentine bar under the round canopy, lounge seating, the alcove and the glazed perimeter"></figure>
  <p class="cap2">Cutaway of the full floor: serpentine bar, canopy, lounge and alcove inside the glazed perimeter</p>
  <div class="g2" style="margin-top:20px">
   <img src="/media/boom/lounge.webp" alt="Lounge with layered cream banquettes, fluted columns and the canopy beyond">
   <img src="/media/boom/alcove.webp" alt="Tall upholstered alcove of padded panels curving overhead, with bench seating, small metal tables and timber chairs">
  </div>
  <p class="cap2">Layered banquettes and fluted columns; the upholstered alcove, its padded panels following the curve overhead</p>
 </div></div>

 <div class="sec"><h2>Credits</h2><div>
  <p>Client: Kilian Paris. Event by MATTE Projects; made during the Experiential Design Fellowship at MATTE Projects, 2026.</p>
  <p>Reto Chen: Rhino model, reference gathering, prompt direction, review and verification. Blender modelling by GPT-6 Astra through MCP, directed by Reto Chen.</p>
 </div></div>
