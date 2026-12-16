# Linear Control Systems

**Repository owner:** Mohammad Mahdi Shamsaei  
**Student ID:** 402101996

This collection covers classical linear-system analysis through analytical coursework and a MATLAB time-response study. The materials connect block diagrams and signal-flow graphs with differential-equation models, pole locations, and transient performance.

## Contents and learning objectives

| Area | Material | Purpose |
| --- | --- | --- |
| Block diagrams and signal-flow graphs | HW01 and sample question set 01 | Reduce interconnected systems and apply Mason's gain formula |
| Physical-system modeling | HW02 and sample question set 02 | Relate electrical, mechanical, and hydraulic models to transfer functions |
| Time response | HW03 and MATLAB code | Compare second-order dynamics with an additional real pole |
| Stability and feedback | HW4, HW6, and sample question set 05 | Practice stability tests and closed-loop reasoning |
| General course instructions | General-instructions document | Preserve the supplied coursework context |

## MATLAB experiment

Open `coursework/HW03/Q5PartBC.m` in MATLAB with Control System Toolbox and run it. The script constructs

$$G(s)=\frac{1.663}{s^2+1.333s+1.663}$$

and compares it with

$$\widehat G_p(s)=\frac{1.663}{(s+p)(s^2+1.333s+1.663)},\qquad p\in\{0.1,0.7,5,15\}.$$

It plots step responses and prints overshoot and 2% settling time. The additional factor is not DC-gain-normalized: the final value of the modified response is `1/p`. Differences in final amplitude therefore accompany the change in transient behavior. `Q5PartB.m` was empty in the supplied archive and is retained as an empty source artifact.

The `step-response-check.png` image was independently calculated with SciPy from these same coefficients. It checks the analytical model; it is not a new MATLAB execution. The original reports and their page previews preserve the submitted calculations.

## Reproduction and interpretation

1. Clone or download the complete repository.
2. Open the relevant coursework folder and read its README and illustrations.
3. Run the MATLAB script from its folder. Compare the printed metrics with the plotted responses.
4. Open the supplied analytical PDFs for the derivations and question statements.

MATLAB was not available in the preparation environment. Native MATLAB execution is not claimed. PDF readability, local image links, and the independent response calculation were checked.

## Visual overview

![Linear Control Systems project evidence](coursework/HW03/step-response-check.png)

## Browse the collection

- [coursework](coursework/README.md)

Every directory has an English index and relevant image links. Figure directories provide complete inline galleries. Existing source reports retain their original technical language; the added repository documentation is English.

See [publication notes](PUBLICATION_NOTES.md) for source handling and validation.
