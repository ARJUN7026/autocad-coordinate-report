;; Report displacement, length, and angle between two picked points.
(defun c:COORDCALC (/ a b dx dy len ang deg)
  (setq a (getpoint "\nStart point: "))
  (if a (setq b (getpoint a "\nEnd point: ")))
  (if (and a b)
    (progn
      (setq dx (- (car b) (car a)) dy (- (cadr b) (cadr a)))
      (setq len (distance a b) ang (angle a b) deg (* 180.0 (/ ang pi)))
      (princ (strcat "\nDelta X=" (rtos dx 2 3) " Delta Y=" (rtos dy 2 3)
        " Length=" (rtos len 2 3) " Angle=" (rtos deg 2 3) " deg"))
    )) (princ))
(princ "\nLoaded COORDCALC. Type COORDCALC to report point-to-point values.") (princ)
