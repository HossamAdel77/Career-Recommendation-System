(deftemplate interest
   (slot name)
)

(deftemplate recommendation
   (slot career)
)

(defrule software-developer
   (interest (name programming))
   (interest (name problem-solving))
   =>
   (assert (recommendation (career Software-Developer)))
)

(defrule uiux-designer
   (interest (name design))
   (interest (name creativity))
   =>
   (assert (recommendation (career UI-UX-Designer)))
)

(defrule doctor
   (interest (name biology))
   (interest (name helping-people))
   =>
   (assert (recommendation (career Doctor)))
)

(defrule engineer
   (interest (name math))
   (interest (name physics))
   =>
   (assert (recommendation (career Engineer)))
)

(defrule business-manager
   (interest (name communication))
   (interest (name leadership))
   =>
   (assert (recommendation (career Business-Manager)))
)

(defrule show-recommendation
   (recommendation (career ?c))
   =>
   (printout t "Recommended Career: " ?c crlf)
)

(defrule no-recommendation
   (declare (salience -10))
   (not (recommendation))
   =>
   (printout t "No matching career found." crlf)
)
