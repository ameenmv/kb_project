(deftemplate patient 
   (slot name) 
   (slot weight) 
   (slot height))

(deffacts hospital-data
   (bmi-check)
   (patient (name Ali) (weight 90) (height 1.75))
   (patient (name Sara) (weight 55) (height 1.60)))

(defrule check-overweight
   (bmi-check)
   (patient (name ?n) (weight ?w) (height ?h))
   (test (> (/ ?w (* ?h ?h)) 25.0))
   =>
   (printout t ?n " is overweight. BMI = " (/ ?w (* ?h ?h)) crlf))
