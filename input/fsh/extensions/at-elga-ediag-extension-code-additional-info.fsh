Extension: AtEdiagExtCodeAdditionalInfo
Id: at-elga-ediag-ext-code-additional-info
Title: "AT e-Diagnose Zusatzinformation zum Code"
Description: "Zusatzinformation zum codierten Konzept (z. B. Präzisierung, Lokalisation). Gemeinsam mit coding.display ergibt sie den Text in CodeableConcept.text."
Context: Condition.code, Procedure.code, AllergyIntolerance.code

* value[x] 1..1
* value[x] only string
* value[x] ^short = "Zusatzinformation zum codierten Konzept (z. B. Präzisierung, Lokalisation)."
