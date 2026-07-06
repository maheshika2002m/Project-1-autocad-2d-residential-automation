;; ==============================================================================
;; PROFESSIONAL 2D RESIDENTIAL FLOOR PLAN GENERATOR (EXACT MATCH)
;; ==============================================================================
;; Description: Automates the creation of a pristine, industry-standard 2D
;; residential floor plan exactly matching the complex architectural layout 
;; specified in the reference image. Enforces AIA/NCS Layer standards.
;;
;; Command: GenerateProResidential
;; Compatibility: AutoCAD 2021 (English)
;; ==============================================================================

(defun c:GenerateProResidential ( / *error* oldosmode oldattdia oldattreq acadobj doc spc)
  
  ;; 1. Error Handler
  (defun *error* (msg)
    (if oldosmode (setvar "OSMODE" oldosmode))
    (if oldattdia (setvar "ATTDIA" oldattdia))
    (if oldattreq (setvar "ATTREQ" oldattreq))
    (setvar "CMDECHO" 1)
    (if (not (wcmatch (strcase msg t) "*break,*cancel*,*exit*"))
      (princ (strcat "\nError: " msg))
    )
    (vla-endundomark doc)
    (princ)
  )

  ;; 2. Initialization & Undo Setup
  (vl-load-com)
  (setq acadobj (vlax-get-acad-object))
  (setq doc (vla-get-activedocument acadobj))
  (vla-startundomark doc)
  
  (setq oldosmode (getvar "OSMODE")
        oldattdia (getvar "ATTDIA")
        oldattreq (getvar "ATTREQ"))
        
  (setvar "OSMODE" 0)
  (setvar "CMDECHO" 0)

  ;; ==========================================================================
  ;; 3. STRICT AIA/NCS LAYER ARCHITECTURE
  ;; ==========================================================================
  (command "._LAYER" "_M" "A-WALL-FULL-NEWW" "_C" "140" "" "")
  (command "._LAYER" "_M" "A-DOOR-NEWW" "_C" "2" "" "")      
  (command "._LAYER" "_M" "A-GLAZ-NEWW" "_C" "3" "" "")      
  (command "._LAYER" "_M" "I-FURN-NEWW" "_C" "8" "" "")      
  (command "._LAYER" "_M" "A-ANNO-TEXT" "_C" "92" "" "")     
  (command "._LAYER" "_M" "A-ANNO-DIMS" "_C" "1" "" "")      
  (command "._LAYER" "_M" "A-ANNO-SYMB" "_C" "6" "" "")      

  ;; ==========================================================================
  ;; 4. PROFESSIONAL DIMENSION & TEXT STYLES
  ;; ==========================================================================
  (command "._-STYLE" "Pro_Annotative_Text" "simplex.shx" "0" "1" "0" "N" "N" "N")
  (setvar "DIMTXSTY" "Pro_Annotative_Text")
  (setvar "DIMTXT" 2.5)       
  (setvar "DIMEXO" 1.5)       
  (setvar "DIMEXE" 1.5)       
  (setvar "DIMBLK" "_ARCHTICK") 
  (setvar "DIMASZ" 1.5)       
  (setvar "DIMSCALE" 100)     
  (command "._-DIMSTYLE" "_S" "Pro_Standard_Dim")

  ;; ==========================================================================
  ;; 5. PARAMETRIC BLOCK FACTORY
  ;; ==========================================================================
  (defun make-block (bname layername draw-code / ss e_last e_curr)
    (if (not (tblsearch "BLOCK" bname))
      (progn
        (setvar "CLAYER" layername)
        (setq ss (ssadd))
        (setq e_last (entlast))
        (eval draw-code)
        (if e_last (setq e_curr (entnext e_last)) (setq e_curr (entnext)))
        (while e_curr (ssadd e_curr ss) (setq e_curr (entnext e_curr)))
        (if (> (sslength ss) 0) (command "._BLOCK" bname '(0 0) ss ""))
      )
    )
  )

  (make-block "Pro_Door_900" "A-DOOR-NEWW"
    '(progn 
       (command "._RECTANG" '(0 0) '(-50 900))
       (command "._ARC" "_C" '(0 0) '(900 0) '(0 900))
     ))
            
  (make-block "Pro_Double_Door" "A-DOOR-NEWW"
    '(progn 
       (command "._RECTANG" '(0 0) '(-50 900))
       (command "._ARC" "_C" '(0 0) '(900 0) '(0 900))
       (command "._RECTANG" '(1800 0) '(1850 900))
       (command "._ARC" "_C" '(1800 0) '(1800 900) '(900 0))
     ))

  (make-block "Pro_Window_1200" "A-GLAZ-NEWW"
    '(progn 
       (command "._RECTANG" '(0 -100) '(1200 100))
       (command "._RECTANG" '(50 -40) '(580 40))
       (command "._RECTANG" '(620 -40) '(1150 40))
       (command "._LINE" '(0 0) '(1200 0) "")
     ))

  (make-block "Pro_Bed_Queen" "I-FURN-NEWW"
    '(progn 
       (command "._RECTANG" '(0 0) '(1500 2100))
       (command "._RECTANG" '(50 50) '(1450 2050))
       (command "._ARC" '(50 1400) "_C" '(750 1300) '(1450 1400))
       (command "._LINE" '(50 1400) '(1450 1400) "")
       (command "._RECTANG" '(150 1800) '(650 1980))
       (command "._RECTANG" '(200 1820) '(600 1960))
       (command "._RECTANG" '(850 1800) '(1350 1980))
       (command "._RECTANG" '(900 1820) '(1300 1960))
       (command "._RECTANG" '(-400 1700) '(-50 2100))
       (command "._CIRCLE" '(-225 1900) 80)
       (command "._CIRCLE" '(-225 1900) 120)
       (command "._RECTANG" '(1550 1700) '(1900 2100))
       (command "._CIRCLE" '(1725 1900) 80)
       (command "._CIRCLE" '(1725 1900) 120)
     ))

  (make-block "Pro_Dining_Table_6" "I-FURN-NEWW"
    '(progn 
       (command "._RECTANG" '(-800 -450) '(800 450))
       (command "._ARC" '(-800 -450) "_C" '(-800 0) '(-800 450))
       (command "._ARC" '(800 450) "_C" '(800 0) '(800 -450))
       (command "._CIRCLE" '(0 0) 150)
       (command "._POLYGON" 8 '(0 0) "_I" 60)
       (command "._ARC" '(-600 850) "_C" '(-400 700) '(-200 850))
       (command "._LINE" '(-600 850) '(-600 650) "")
       (command "._LINE" '(-200 850) '(-200 650) "")
       (command "._ARC" '(-600 650) "_C" '(-400 800) '(-200 650))
       (command "._ARC" '(200 850) "_C" '(400 700) '(600 850))
       (command "._LINE" '(200 850) '(200 650) "")
       (command "._LINE" '(600 850) '(600 650) "")
       (command "._ARC" '(200 650) "_C" '(400 800) '(600 650))
       (command "._ARC" '(-200 -850) "_C" '(-400 -700) '(-600 -850))
       (command "._LINE" '(-600 -850) '(-600 -650) "")
       (command "._LINE" '(-200 -850) '(-200 -650) "")
       (command "._ARC" '(-200 -650) "_C" '(-400 -800) '(-600 -650))
       (command "._ARC" '(600 -850) "_C" '(400 -700) '(200 -850))
       (command "._LINE" '(200 -850) '(200 -650) "")
       (command "._LINE" '(600 -850) '(600 -650) "")
       (command "._ARC" '(600 -650) "_C" '(400 -800) '(200 -650))
       (command "._ARC" '(-1450 -200) "_C" '(-1300 0) '(-1450 200))
       (command "._LINE" '(-1450 -200) '(-1250 -200) "")
       (command "._LINE" '(-1450 200) '(-1250 200) "")
       (command "._ARC" '(-1250 200) "_C" '(-1400 0) '(-1250 -200))
       (command "._ARC" '(1450 200) "_C" '(1300 0) '(1450 -200))
       (command "._LINE" '(1450 -200) '(1250 -200) "")
       (command "._LINE" '(1450 200) '(1250 200) "")
       (command "._ARC" '(1250 -200) "_C" '(1400 0) '(1250 200))
     ))

  (make-block "Pro_Sofa_3Seater" "I-FURN-NEWW"
    '(progn 
       (command "._RECTANG" '(-1100 -450) '(1100 450))
       (command "._RECTANG" '(-1100 -450) '(-850 450))
       (command "._RECTANG" '(850 -450) '(1100 450))
       (command "._RECTANG" '(-850 200) '(850 450))
       (command "._RECTANG" '(-825 -425) '(-275 175))
       (command "._RECTANG" '(-250 -425) '(250 175))
       (command "._RECTANG" '(275 -425) '(825 175))
     ))

  (make-block "Pro_Sofa_1Seater" "I-FURN-NEWW"
    '(progn 
       (command "._RECTANG" '(-450 -450) '(450 450))
       (command "._RECTANG" '(-450 -450) '(-250 450))
       (command "._RECTANG" '(250 -450) '(450 450))
       (command "._RECTANG" '(-250 200) '(250 450))
       (command "._RECTANG" '(-225 -425) '(225 175))
     ))
            
  (make-block "Pro_TV" "I-FURN-NEWW"
    '(progn 
       (command "._RECTANG" '(-700 -50) '(700 50))
       (command "._RECTANG" '(-680 -40) '(680 40))
       (command "._RECTANG" '(-200 50) '(200 150))
       (command "._LINE" '(-50 50) '(-100 150) "")
       (command "._LINE" '(50 50) '(100 150) "")
     ))

  (make-block "Pro_Stool" "I-FURN-NEWW"
    '(progn 
       (command "._CIRCLE" '(0 0) 180)
       (command "._CIRCLE" '(0 0) 140)
       (command "._POLYGON" 4 '(0 0) "_C" 60)
       (command "._LINE" '(42 42) '(160 160) "")
       (command "._LINE" '(-42 42) '(-160 160) "")
       (command "._LINE" '(42 -42) '(160 -160) "")
       (command "._LINE" '(-42 -42) '(-160 -160) "")
     ))

  (make-block "Pro_Toilet" "I-FURN-NEWW"
    '(progn 
       (command "._RECTANG" '(-250 0) '(250 200))
       (command "._RECTANG" '(-220 20) '(220 180))
       (command "._CIRCLE" '(0 100) 25)
       (command "._ELLIPSE" '(0 450) '(160 450) 200)
       (command "._ELLIPSE" '(0 460) '(120 460) 150)
     ))

  (make-block "Pro_Sink" "I-FURN-NEWW"
    '(progn 
       (command "._RECTANG" '(-400 -250) '(400 300))
       (command "._ELLIPSE" '(0 50) '(250 50) 180)
       (command "._ELLIPSE" '(0 50) '(220 50) 150)
       (command "._CIRCLE" '(0 50) 20)
       (command "._CIRCLE" '(0 -180) 30)
       (command "._ARC" '(-20 -150) "_C" '(0 -150) '(20 -150))
       (command "._LINE" '(0 -150) '(0 -80) "")
     ))
            
  (make-block "Pro_North_Arrow" "A-ANNO-SYMB"
    '(progn (command "._LINE" '(0 -1000) '(0 1000) "")
            (command "._LINE" '(0 1000) '(-200 500) "")
            (command "._LINE" '(0 1000) '(200 500) "")
            (command "._TEXT" "_J" "_MC" '(0 1300) 300 0 "N")))

  ;; ==========================================================================
  ;; 6. DRAFTING THE GEOMETRY
  ;; ==========================================================================
  (setvar "CLAYER" "A-WALL-FULL-NEWW")
  
  ;; Outer Shell (12000 x 10000)
  (command "._RECTANG" '(0 0) '(12000 10000))
  (command "._OFFSET" 200 (entlast) '(-200 -200) "")
  
  ;; Interior Partitions
  (command "._LINE" '(4000 0) '(4000 10000) "")
  (command "._LINE" '(0 4000) '(4000 4000) "")
  (command "._LINE" '(0 6000) '(4000 6000) "")
  
  (command "._LINE" '(4000 8000) '(6000 8000) "")
  (command "._LINE" '(6000 8000) '(6000 10000) "")
  (command "._LINE" '(7000 0) '(7000 3000) "")
  
  (command "._LINE" '(6000 7000) '(7000 7000) "")
  (command "._RECTANG" '(7000 6800) '(9000 7200))
  
  (command "._LINE" '(10000 7000) '(10000 10000) "")
  (command "._LINE" '(10000 7000) '(12000 7000) "")
  
  ;; Entrance Porch
  (command "._LINE" '(7000 0) '(7000 -2000) "")
  (command "._LINE" '(11000 0) '(11000 -2000) "")
  (command "._LINE" '(7000 -2000) '(11000 -2000) "")

  ;; ==========================================================================
  ;; 7. DOORS & WINDOWS
  ;; ==========================================================================
  (setvar "CLAYER" "A-DOOR-NEWW")
  (command "._INSERT" "Pro_Door_900" '(4000 3500) 1 1 270)
  (command "._INSERT" "Pro_Door_900" '(4000 4500) 1 1 90)
  (command "._INSERT" "Pro_Door_900" '(3100 6000) 1 1 0)
  (command "._INSERT" "Pro_Door_900" '(4500 8000) 1 1 0)
  (command "._INSERT" "Pro_Door_900" '(10000 9000) 1 1 270)
  (command "._INSERT" "Pro_Double_Door" '(8000 0) 1 1 0)

  (setvar "CLAYER" "A-GLAZ-NEWW")
  (command "._INSERT" "Pro_Window_1200" '(1000 0) 1 1 0)
  (command "._INSERT" "Pro_Window_1200" '(1000 10000) 1 1 0)
  (command "._INSERT" "Pro_Window_1200" '(12000 3000) 1 1 90)
  (command "._INSERT" "Pro_Window_1200" '(12000 5000) 1 1 90)

  ;; ==========================================================================
  ;; 8. FURNITURE & FIXTURES
  ;; ==========================================================================
  (setvar "CLAYER" "I-FURN-NEWW")
  (command "._INSERT" "Pro_Bed_Queen" '(2100 2000) 1 1 90)
  (command "._INSERT" "Pro_Bed_Queen" '(2100 8000) 1 1 90)
  (command "._INSERT" "Pro_Toilet" '(0 4500) 1 1 270)
  (command "._INSERT" "Pro_Sink" '(250 5500) 1 1 270)
  
  (command "._INSERT" "Pro_Dining_Table_6" '(7500 5000) 1 1 0)
  (command "._INSERT" "Pro_Sofa_3Seater" '(11550 3500) 1 1 270)
  (command "._INSERT" "Pro_Sofa_1Seater" '(10000 450) 1 1 180)
  (command "._INSERT" "Pro_Sofa_1Seater" '(10000 5500) 1 1 0)
  (command "._INSERT" "Pro_Sofa_3Seater" '(4450 1500) 1 1 90)
  (command "._INSERT" "Pro_TV" '(6850 1500) 1 1 270)
  
  (command "._INSERT" "Pro_Stool" '(7300 6500) 1 1 0)
  (command "._INSERT" "Pro_Stool" '(7800 6500) 1 1 0)
  (command "._INSERT" "Pro_Stool" '(8300 6500) 1 1 0)
  (command "._INSERT" "Pro_Stool" '(8800 6500) 1 1 0)
  
  ;; Porch table
  (command "._CIRCLE" '(9000 -1000) 400)
  (command "._INSERT" "Pro_Stool" '(9000 -300) 1 1 0)
  (command "._INSERT" "Pro_Stool" '(9000 -1700) 1 1 0)

  (setvar "CLAYER" "A-ANNO-SYMB")
  (command "._INSERT" "Pro_North_Arrow" '(12500 11500) 1 1 0)

  ;; ==========================================================================
  ;; 9. TEXT & LABELS
  ;; ==========================================================================
  (setvar "CLAYER" "A-ANNO-TEXT")
  (command "._TEXT" "_J" "_MC" '(2000 8000) 250 0 "BED ROOM 2")
  (command "._TEXT" "_J" "_MC" '(2000 5000) 250 0 "BATH ROOM")
  (command "._TEXT" "_J" "_MC" '(2000 2000) 250 0 "BED ROOM 1")
  
  (command "._TEXT" "_J" "_MC" '(5000 9000) 250 0 "STORE")
  (command "._TEXT" "_J" "_MC" '(5000 7000) 250 0 "LOBBY")
  
  (command "._TEXT" "_J" "_MC" '(7000 9000) 250 0 "KITCHEN")
  (command "._TEXT" "_J" "_MC" '(8000 7500) 200 0 "KITCHEN COUNTER")
  (command "._TEXT" "_J" "_MC" '(11000 9000) 250 0 "KITCHEN YARD")
  
  (command "._TEXT" "_J" "_MC" '(5500 3000) 250 0 "ENTERTAINMENT")
  (command "._TEXT" "_J" "_MC" '(5500 2700) 250 0 "AREA")
  
  (command "._TEXT" "_J" "_MC" '(9500 3000) 250 0 "LIVING")
  (command "._TEXT" "_J" "_MC" '(9500 2700) 250 0 "ROOM")
  
  (command "._TEXT" "_J" "_MC" '(9000 -1000) 250 0 "ENTRANCE PORCH")

  ;; ==========================================================================
  ;; 10. DIMENSIONS
  ;; ==========================================================================
  (setvar "CLAYER" "A-ANNO-DIMS")
  (command "._DIMLINEAR" '(0 10000) '(4000 10000) '(2000 11000))
  (command "._DIMLINEAR" '(4000 10000) '(6000 10000) '(5000 11000))
  (command "._DIMLINEAR" '(6000 10000) '(10000 10000) '(8000 11000))
  (command "._DIMLINEAR" '(10000 10000) '(12000 10000) '(11000 11000))
  (command "._DIMLINEAR" '(0 10000) '(12000 10000) '(6000 12000))
  
  (command "._DIMLINEAR" '(0 0) '(4000 0) '(2000 -1000))
  (command "._DIMLINEAR" '(4000 0) '(7000 0) '(5500 -1000))
  (command "._DIMLINEAR" '(7000 0) '(12000 0) '(9500 -1000))
  (command "._DIMLINEAR" '(0 0) '(12000 0) '(6000 -2000))
  
  (command "._DIMLINEAR" '(0 10000) '(0 6000) '(-1000 8000))
  (command "._DIMLINEAR" '(0 6000) '(0 4000) '(-1000 5000))
  (command "._DIMLINEAR" '(0 4000) '(0 0) '(-1000 2000))
  (command "._DIMLINEAR" '(0 10000) '(0 0) '(-2000 5000))

  (command "._DIMLINEAR" '(12000 10000) '(12000 7000) '(13000 8500))
  (command "._DIMLINEAR" '(12000 7000) '(12000 0) '(13000 3500))

  ;; ==========================================================================
  ;; 11. CLEANUP
  ;; ==========================================================================
  (setvar "OSMODE" oldosmode)
  (setvar "CMDECHO" 1)
  
  (vla-endundomark doc)
  (command "._ZOOM" "_E")
  
  (princ "\n=======================================================")
  (princ "\n EXACT MATCH: 2D Residential Plan Generated.")
  (princ "\n Next step: Run 'ProSanitize' to audit and purge.")
  (princ "\n=======================================================")
  (princ)
)

(princ "\n=======================================================")
(princ "\n [READY] Exact Script Loaded: Type 'GenerateProResidential' to run.")
(princ "\n=======================================================")
(princ)
