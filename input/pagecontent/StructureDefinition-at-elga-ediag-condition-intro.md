### Definition

Dokumentiert Diagnosen und klinisch relevante Gesundheitszustände einer Person, einschließlich Erkrankungen, Symptome, allgemeiner Zustandsbeschreibungen (Findings), familiärer Vorbelastungen sowie sonstiger gesundheitlich relevanter Probleme oder Risiken. Sie bildet eine fachliche Feststellung zu einem Gesundheitsaspekt ab und kann sowohl aktuelle als auch vergangene Zustände umfassen. 

### clinicalStatus und verificationStatus

Die Elemente `clinicalStatus` und `verificationStatus` stehen fachlich in engem Zusammenhang: Der `clinicalStatus` beschreibt, ob ein Zustand aktuell besteht, der `verificationStatus` gibt an, wie gesichert diese Aussage ist. Die FHIR-Basisspezifikation lässt viele Kombinationen dieser beiden Werte zu. Für e-Diagnose sind jedoch nur die in der folgenden Tabelle angeführten Kombinationen relevant und erlaubt. Andere Kombinationen sind im Rahmen von e-Diagnose nicht zu verwenden.

| `clinicalStatus` | `verificationStatus` | Fachliche Übersetzung |
|---|---|---|
| `active` | `provisional` | Verdacht auf |
| `active` | `differential` | Differentialdiagnose |
| `active` | - | gesichert |
| `inactive` | `refuted` | Ausschluss von |
| `inactive` | - | Zustand nach |
{: .grid}

### code.text und Zusatzinformation

Die Diagnose wird ausschließlich codiert in `code.coding` angegeben. Eine Präzisierung des codierten Konzepts (z. B. „schlecht eingestellt“, Lokalisation) wird in der Extension [`additional-info`](StructureDefinition-at-elga-ediag-ext-code-additional-info.html) an `code` erfasst. `code.text` ist optional und gibt die Diagnose so wieder, wie sie im Quellsystem dokumentiert wurde. Ist `code.text` befüllt, wird er nach folgender Regel gebildet:

| Extension `additional-info` | Inhalt von `code.text` |
|---|---|
| nicht vorhanden | `coding.display` |
| vorhanden | `coding.display` + ein Leerzeichen + `additional-info.valueString` |
{: .grid}

Beispiel: `coding.display` = „Hypertensive disorder, systemic arterial“, `additional-info` = „schlecht eingestellt“ ergibt `code.text` = „Hypertensive disorder, systemic arterial schlecht eingestellt“.

Dabei gilt:

* Die Zeichenketten werden exakt verglichen (Groß-/Kleinschreibung, Satzzeichen und Leerzeichen sind relevant). Als Trennzeichen ist genau ein Leerzeichen zu verwenden.
* Ist die Extension `additional-info` vorhanden, muss `code.text` befüllt sein.
* Die Regeln werden über die Invarianten `condition-code-text` und `condition-code-additional-info-text` geprüft.

### MustSupport-Kennzeichnung

Im Sinne der [Designentscheidungen](design_choices.html#mustsupport-kennzeichnung-von-relevanten-elementen) wurden alle relevanten Elemente mit MustSupport gekennzeichnet. 

In Bezug auf die verbotenen Elemente wird hervorgehoben, dass Freitext nur in `note.text` festgehalten werden darf; `code.text` ist ausschließlich nach der oben beschriebenen Regel zu befüllen. Für alle anderen verbotenen Elemente wird eine entsprechende Begründung angegeben.