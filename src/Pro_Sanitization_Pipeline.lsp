;; ==============================================================================
;; ZERO-DEFECT SANITIZATION PIPELINE (OVERKILL -> AUDIT -> PURGE)
;; ==============================================================================
;; Description: Automatically runs the Phase 4 Output protocol to ensure the
;; digital model is pristine. It removes overlapping lines (OVERKILL), fixes
;; database errors (AUDIT), and removes unused bloated data (PURGE).
;;
;; Command: ProSanitize
;; Compatibility: AutoCAD 2021 (English)
;; ==============================================================================

(defun c:ProSanitize ( / )
  (setvar "CMDECHO" 0)
  
  (princ "\n--- INITIATING ZERO-DEFECT SANITIZATION PIPELINE ---")
  
  ;; Step 1: OVERKILL (Geometry Optimization)
  (princ "\n[1/3] Running OVERKILL: Merging collinear segments and deleting overlaps...")
  ;; Select everything
  (if (ssget "X")
    (command "._-OVERKILL" "All" "" "D" "Y" "")
    (princ " (No objects found to overkill) ")
  )

  ;; Step 2: AUDIT (Integrity Validation)
  (princ "\n[2/3] Running AUDIT: Validating database integrity...")
  (command "._AUDIT" "Y")

  ;; Step 3: PURGE (Metadata Cleaning)
  (princ "\n[3/3] Running PURGE: Removing unused blocks, layers, and RegApps...")
  ;; Purge everything including RegApps recursively
  (command "._-PURGE" "All" "*" "N")
  (command "._-PURGE" "RegApps" "*" "N")
  (command "._-PURGE" "All" "*" "N")
  
  (setvar "CMDECHO" 1)
  
  (princ "\n=======================================================")
  (princ "\n SUCCESS: The drawing is sanitized and submission-ready.")
  (princ "\n=======================================================")
  (princ)
)

(princ "\n=======================================================")
(princ "\n [READY] Sanitizer Loaded: Type 'ProSanitize' to run.")
(princ "\n=======================================================")
(princ)
