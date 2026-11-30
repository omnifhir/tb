Instance: smear
InstanceOf: ObservationSmear
Title: "塗片報告"
Description: "依據塗片報告-Observation Smear Profile呈現塗片報告之範例"
Usage: #example
* status = #final
* category[twcore] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[CDC] = https://tbfhir.cdc.gov.tw/tb/CodeSystem/cdc-report-type#smear
* subject.reference = "Patient/example"
* effectiveDateTime = "2026-01-01T08:36:48+08:00"
* performer.reference = "Organization/hosp"
* valueCodeableConcept = https://tbfhir.cdc.gov.tw/tb/CodeSystem/cdc-smear-result#-
* method = https://tbfhir.cdc.gov.tw/tb/CodeSystem/cdc-smear-method#P

* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">
	<div style=\"display: inline-block; background-color: #d9e0e7; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\">
        <p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-Observation-smear.html\">塗片報告-Observation Smear</a></p>
    </div>
    <p><b>status</b>：Final</p>
    <p><b>category</b>：<span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category
            laboratory}\">Laboratory</span></p>
    <p><b>code</b>：<span title=\"Codes:{https://tbfhir.cdc.gov.tw/tb/CodeSystem/cdc-report-type smear}\">塗片報告</span></p>
    <p><b>subject</b>：<a href=\"Patient-example.html\">Patient/example</a></p>
    <p><b>塗片報告日期(effective)</b>：2026-01-01 08:36:48+0800</p>
    <p><b>送驗單位(performer)</b>：<a href=\"Organization-hosp.html\">Organization/hosp</a></p>
    <p><b>塗片結果(value)</b>：<span title=\"Codes:{https://tbfhir.cdc.gov.tw/tb/CodeSystem/cdc-smear-result -}\">陰性</span></p>
    <p><b>塗片方法(method)</b>：<span title=\"Codes:{https://tbfhir.cdc.gov.tw/tb/CodeSystem/cdc-smear-method P}\">螢光</span></p>
</div>"