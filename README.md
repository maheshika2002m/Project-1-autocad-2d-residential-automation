# 📐 Project 1: Zero-Defect 2D Residential Floor Plan

![AutoCAD](https://img.shields.io/badge/AutoCAD-2021+-red.svg)
![AutoLISP](https://img.shields.io/badge/Language-AutoLISP-blue.svg)
![Automation](https://img.shields.io/badge/Methodology-Automation-brightgreen.svg)

Welcome to the **DecodeLabs Project 1 Automation Suite**. This toolkit elevates the standard "2D Residential Floor Plan" assignment into an advanced, professional-grade engineering protocol.

Instead of manually drawing lines and battling layer states, this suite programmatically engineers a pristine, standard-compliant digital environment from scratch.

## 🚀 Key Professional Milestones Achieved

1. **AIA/NCS Strict Layer Compliance:** Automatically generates industry-standard layers (e.g., `A-WALL-FULL-NEWW`) with colors driving the lineweight ('ByLayer' standard).
2. **Dynamic Component Assembly:** Replaces static linework with intelligent, pre-defined parametric block assemblies (`Pro_Door_900`, `Pro_Bed_Queen`).
3. **Detailing & Typography:** Configures professional Annotative Text (Simplex font, zero-height constraint) and Dimension Styles (Architectural ticks, 1.5mm gap offsets) ensuring it prints flawlessly at the required 2.5mm minimum threshold.
4. **Phase 4 Output Sanitization:** Automates the rigid `OVERKILL -> AUDIT -> PURGE` pipeline to guarantee database integrity before submission.

## 📁 Repository Structure

```text
├── src/
│   ├── Pro_Residential_Floor_Plan.lsp  # The primary architectural generation engine
│   └── Pro_Sanitization_Pipeline.lsp   # The database integrity and cleaning script
├── docs/
│   ├── AutoCAD project 1.pdf           # Original project brief
│   └── Floor_Plan_Model.pdf            # Generated 2D floor plan model output
├── examples/
│   ├── 1.dwg                           # Example AutoCAD drawing file
│   ├── Drawing1.dwg                    # Example AutoCAD template
│   └── Floor_Plan_Example.dwg          # Example floor plan result
└── README.md                           # Project documentation
```

## 🛠️ How to Execute in AutoCAD 2021

### Step 1: Generate the Pristine Foundation
1. Launch **AutoCAD 2021** and start a new drawing (`acadiso.dwt` metric template recommended).
2. Type `APPLOAD` in the command line and press **Enter**.
3. Navigate to the `src/` directory of this project, select `Pro_Residential_Floor_Plan.lsp`, and click **Load**. (Accept security prompts if asked).
4. Type `GenerateProResidential` and hit **Enter**.
5. *Result:* AutoCAD will instantly draft the exterior and interior walls on strict layers, assemble the furniture blocks, and apply professional dimensioning, zooming exactly to the project bounds.

### Step 2: The Pre-Flight Sanitization
1. Type `APPLOAD` again.
2. Select `Pro_Sanitization_Pipeline.lsp` from the `src/` directory and click **Load**.
3. Type `ProSanitize` and hit **Enter**.
4. *Result:* The script will automatically select all geometry to run `OVERKILL` (deleting duplicate/overlapping lines), run a database `AUDIT`, and strictly `PURGE` unused metadata and RegApps.

Your drawing is now a pristine, submission-ready digital database representing a modern single-family home. 

---
*Powered by DecodeLabs Industrial Training protocols.*
