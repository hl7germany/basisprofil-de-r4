Alias: $version = 1.6.0

RuleSet: MetaNoVersion
* ^status = #active
* ^experimental = false
* ^date = "2025-12-23"
* ^publisher = "HL7 Deutschland e.V. (Technisches Komitee FHIR)"
* ^contact.telecom.system = #url
* ^contact.telecom.value = "http://hl7.de/technische-komitees/fhir/"

RuleSet: Meta
* insert MetaNoVersion
* ^version = $version

RuleSet: Meta-Instance
* status = #active
* version = $version
* experimental = false
* date = "2025-12-23"
* publisher = "HL7 Deutschland e.V. (Technisches Komitee FHIR)"
* contact.telecom.system = #url
* contact.telecom.value = "http://hl7.de/technische-komitees/fhir/"

RuleSet: VitalSignDESlicingWithLoinc
* coding
  * ^slicing.discriminator.type = #pattern
  * ^slicing.discriminator.path = "$this"
  * ^slicing.rules = #open
* coding contains 
    loinc 1..1
