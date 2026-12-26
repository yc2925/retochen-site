---
title: "Chidori"
kind: featured
order: 9
discipline: "Fabrication"
year: "2025"
label: "Digital fabrication"
line: "Cornell · Robotic timber fabrication"
thumb: "/media/chidori/thumb.webp"
summary: "Traditional Japanese Chidori joinery, robotically milled into modular timber structures without nails or glue."
spec:
  - ["Year", "Fall 2025"]
  - ["Status", "Built · robotically milled"]
  - ["Context", "DESIGN 6197 Rethinking Timber Joinery, Cornell"]
  - ["Team", "Reto Chen, Sarah Rupani · shared across all stages"]
  - ["Process", "6-axis robotic milling"]
  - ["Tools", "Grasshopper · RobotStudio"]
---

 <figure class="bleed"><img src="/media/cargo/V2864004258745873652687199051707-Chidori1.webp" style="aspect-ratio:3/2;object-fit:cover;object-position:50% 55%" alt="A single Chidori joint: three robot-milled timber members interlocking at right angles, photographed on white"></figure>

 <div class="sec"><h2>Research</h2><div>
  <p>Chidori is a traditional Japanese joint: three timber members interlock at one point without nails, glue or metal fasteners. This project reinterprets it through robotic fabrication, asking how the joint can be modelled digitally, milled by a 6-axis robot arm, and scaled into modular, self-supporting structures.</p>
  <p>The work centres on what makes robotic joinery succeed or fail: precise toolpaths, jig design and tolerance control. The geometries are hard to cut accurately by hand, but the robot can repeat them, which turns a single joint into a system for lightweight, material-efficient and reconfigurable timber construction.</p>
 </div></div>

 <div class="sec"><h2>Hand to digital</h2><div>
  <div class="g2">
   <img src="/media/chidori/plot-hand.webp" class="axo" style="aspect-ratio:2/3" alt="Plot of the hand-crafted Chidori: three members in isometric, section, elevation, assembly sequence and a photo of the hand-cut pieces">
   <img src="/media/chidori/plot-digital.webp" class="axo" style="aspect-ratio:2/3" alt="Plot of the digitally adapted Chidori: the same members redrawn for milling, with section, elevation, assembly and a photo of the milled pieces">
  </div>
  <p class="cap2">The joint as hand-crafted (left) and adapted for robotic milling (right): members, section, elevation, assembly and the cut pieces</p>
 </div></div>

 <div class="sec"><h2>Workflow</h2><div>
  <figure class="fig2" style="background:#fff;padding:0"><img src="/media/cargo/Y2721265044448582015537615511483-WorkFlow.webp" alt="Workflow diagram: laminate two 2x4s, position and screw stock to the jig, set up the robot in Grasshopper and RobotStudio, mill by roughing and profiling, swarfing and finishing, then cut plywood inserts, assemble three members into one joint and aggregate joints"></figure>
  <ol class="steps" style="margin-top:28px">
   <li><b>Stock.</b> Two 2×4s are laminated into base stock, aligned on a jig and screwed down.</li>
   <li><b>Robot setup.</b> Toolpaths are generated in Grasshopper and set up in RobotStudio.</li>
   <li><b>Milling.</b> Three passes: roughing and profiling, swarfing, then finishing.</li>
   <li><b>Assembly.</b> Plywood inserts are cut to fit the milled notches, three members lock into one joint, and the inserts link joints into larger assemblies.</li>
  </ol>
 </div></div>

 <div class="sec"><h2>Robot and toolpaths</h2><div>
  <div class="g2">
   <img src="/media/cargo/X2864002862604048433979784994747-ChidoriSummary_Page_12.webp" class="axo" style="aspect-ratio:auto" alt="Robot toolpath simulations for roughing and profiling, swarfing and finishing">
   <img src="/media/cargo/U2864003461588275251402635517883-ChidoriSummary_Page_13.webp" class="axo" style="aspect-ratio:auto" alt="Line drawing of the 6-axis robot arm on its track beside the milling bed, with two jig layouts below">
  </div>
  <p class="cap2">Simulated toolpaths for each milling pass; the robot cell and jig layouts</p>
  <div class="g2" style="margin-top:20px">
   <a class="yt" href="https://youtu.be/wj6ZqVg3G14" data-yt="wj6ZqVg3G14" style="aspect-ratio:16/9" aria-label="Play video: Robotic milling: roughing and profiling (YouTube)"><span class="yt-t mono">Robotic milling: roughing and profiling</span><span class="yt-p" aria-hidden="true"></span></a>
   <a class="yt" href="https://youtu.be/-EsZGFUNxUs" data-yt="-EsZGFUNxUs" style="aspect-ratio:16/9" aria-label="Play video: Robotic milling: finishing and swarfing (YouTube)"><span class="yt-t mono">Robotic milling: finishing and swarfing</span><span class="yt-p" aria-hidden="true"></span></a>
  </div>
  <p class="cap2">The milling passes on the robot: roughing and profiling, then finishing and swarfing</p>
 </div></div>

 <div class="sec"><h2>Joint iterations</h2><div>
  <figure class="fig2" style="background:#fff;padding:0"><img src="/media/cargo/R2721265194937120168860137594811-Screenshot-2025-12-16-at-12.57.57AM.webp" alt="Joint iterations: six-part joint, rectilinear assembly, parallelogram assembly, tapered six-part joint, Chidori with loose spline, Chidori with locked scarf, and three versions of the modified jig"></figure>
  <p class="cap2">Six-part and tapered joints, rectilinear and parallelogram assemblies, spline and scarf variants, and three versions of the jig</p>
 </div></div>

 <div class="sec"><h2>From joint to system</h2><div>
  <div class="g2">
   <img src="/media/cargo/H2721265044430135271463905959867-A3-Part-Assembly-Exploded-Iso.webp" class="axo" style="aspect-ratio:auto" alt="Exploded isometric of three stacked Chidori joints with their plywood inserts">
   <img src="/media/cargo/I2721265044301008062947939098555-A3-Full-Assembly-Iso.webp" class="axo" style="aspect-ratio:auto" alt="Isometric of a full lattice assembled from repeated Chidori joints">
  </div>
  <p class="cap2">Joints stacked with plywood inserts (exploded), and the full lattice they aggregate into</p>
  <figure class="fig2" style="background:#fff;padding:0;margin-top:20px"><img src="/media/cargo/T2721264220746118892185007202235-Screenshot-2025-12-30-at-5.46.54PM.webp" alt="Render of the lattice used as a shelving unit holding books and a vase, with plan and perspective views below"></figure>
  <p class="cap2">One application: the lattice as reconfigurable shelving</p>
 </div></div>

 <div class="sec"><h2>Built</h2><div>
  <div class="g2">
   <img src="/media/cargo/H2721268097421619702615827062715-IMG_4816-3.webp" alt="A milled Chidori joint standing on paving at night">
   <img src="/media/cargo/B2864004665515027222056521736123-Chidori6.webp" alt="Close-up of milled members and a plywood insert linking two joints">
  </div>
  <p class="cap2">A finished joint; members linked by a plywood insert</p>
 </div></div>

 <div class="sec"><h2>Credits</h2><div>
  <p>Class project for DESIGN 6197, Rethinking Timber Joinery, Cornell University, Fall 2025.</p>
  <p>Reto Chen and Sarah Rupani, working together on every stage: Grasshopper scripting, jig design, prototyping and robotic fabrication.</p>
 </div></div>
