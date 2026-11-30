Instance: CapabilityStatementTBServer
InstanceOf: CapabilityStatement
Usage: #definition
* url = "https://tbfhir.cdc.gov.tw/tb/CapabilityStatement/CapabilityStatementTBServer"
* version = "0.1.0"
* name = "CapabilityStatementTBServer"
* title = "臺灣結核病-伺服端(TB Server)"
* status = #active
* experimental = false
* publisher = "衛生福利部疾病管制署"
* date = "2026-11-30"
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #application/fhir+json
* format[+] = #application/fhir+xml
* patchFormat = #application/json-patch+json
* implementationGuide = "https://tbfhir.cdc.gov.tw/tb/ImplementationGuide/tw.gov.mohw.cdc.tb"
* description = "臺灣結核病實作指引(TWTB IG)伺服端(Server)之能力聲明"
* rest.mode = #server
* rest.documentation = "臺灣結核病-伺服端(TB Server)必須(SHALL)：(1)支援本實作指引中所有profiles (2)根據FHIR規範實作RESTful (3)回傳狀態碼-①(Status 400)：無效參數(invalid parameter)、②(Status 401/4xx)：未經授權的請求(unauthorized request)、③(Status 403)：未充分授權的資料存取範圍(insufficient premission scope)、④(Status 404)：未知的resource(unknown resource) (4)支援JSON格式 (5)可識別每個新增到Server的實例(instance)之meta.profile是否為臺灣事前審查Profiles Defining URL，並確認實例是否依循Profile製作。臺灣事前審查-伺服端建議應該(SHOULD)：(1)支援XML格式。"
* rest.security.service = http://terminology.hl7.org/CodeSystem/restful-security-service#SMART-on-FHIR
* rest.security.description = "Server必須(SHALL)透過回傳 HTTP 401「未授權」， HTTP 403「禁止」，或 HTTP 404 「未找到」，來拒絕任何未經授權的請求。"

* rest.interaction[0].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.interaction[=].extension.valueCode = #SHOULD
* rest.interaction[=].code = #transaction
* rest.interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.interaction[=].extension.valueCode = #SHOULD
* rest.interaction[=].code = #batch

* rest.resource[+].type = #Bundle
* rest.resource[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].extension.valueCode = #SHALL
* rest.resource[=].supportedProfile[0] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Bundle-tb-reporting"
* rest.resource[=].supportedProfile[1] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Bundle-tb-drug"
* rest.resource[=].supportedProfile[2] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Bundle-tb-check"
* rest.resource[=].interaction[0].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #create
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #read
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #vread
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #update
* rest.resource[=].referencePolicy = #resolves

* rest.resource[+].type = #MessageHeader
* rest.resource[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].extension.valueCode = #SHALL
* rest.resource[=].supportedProfile[0] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/MessageHeader-tb-reporting"
* rest.resource[=].supportedProfile[1] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/MessageHeader-tb-drug"
* rest.resource[=].supportedProfile[2] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/MessageHeader-tb-check"
* rest.resource[=].interaction[0].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #create
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #read
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #vread
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #update
* rest.resource[=].referencePolicy = #resolves

* rest.resource[+].type = #DiagnosticReport
* rest.resource[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].extension.valueCode = #SHALL
* rest.resource[=].supportedProfile[0] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/DiagnosticReport-tb-reporting"
* rest.resource[=].supportedProfile[1] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/DiagnosticReport-tb-check"
* rest.resource[=].interaction[0].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #create
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #read
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #vread
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #update
* rest.resource[=].referencePolicy = #resolves

* rest.resource[+].type = #Organization
* rest.resource[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].extension.valueCode = #SHALL
* rest.resource[=].profile = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Organization-tb"
* rest.resource[=].interaction[0].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #create
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #read
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #vread
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #update
* rest.resource[=].referencePolicy = #resolves

* rest.resource[+].type = #Patient
* rest.resource[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].extension.valueCode = #SHALL
* rest.resource[=].profile = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Patient-tb"
* rest.resource[=].interaction[0].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #create
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #read
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #vread
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #update
* rest.resource[=].referencePolicy = #resolves

* rest.resource[+].type = #Observation
* rest.resource[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].extension.valueCode = #SHALL
* rest.resource[=].supportedProfile[0] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Observation-smear"
* rest.resource[=].supportedProfile[1] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Observation-mgit"
* rest.resource[=].supportedProfile[2] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Observation-lj"
* rest.resource[=].supportedProfile[3] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Observation-identify"
* rest.resource[=].supportedProfile[4] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Observation-drug-sensitive-1"
* rest.resource[=].supportedProfile[5] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Observation-drug-sensitive-2"
* rest.resource[=].supportedProfile[6] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Observation-sputum-pcr"
* rest.resource[=].supportedProfile[7] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Observation-igra"
* rest.resource[=].supportedProfile[8] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Observation-xpert-mtbc"
* rest.resource[=].supportedProfile[9] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Observation-xpert-rmp"
* rest.resource[=].supportedProfile[10] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Observation-genotype"
* rest.resource[=].supportedProfile[11] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Observation-moleculex"
* rest.resource[=].supportedProfile[12] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Observation-tb-check"
* rest.resource[=].supportedProfile[13] = "https://twcore.mohw.gov.tw/ig/twcore/StructureDefinition/Observation-body-weight-twcore"
* rest.resource[=].interaction[0].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #create
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #read
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #vread
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #update
* rest.resource[=].referencePolicy = #resolves

* rest.resource[+].type = #Specimen
* rest.resource[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].extension.valueCode = #SHALL
* rest.resource[=].supportedProfile[0] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Specimen-tb-reporting"
* rest.resource[=].supportedProfile[1] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Specimen-tb-drug"
* rest.resource[=].interaction[0].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #create
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #read
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #vread
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #update
* rest.resource[=].referencePolicy = #resolves

* rest.resource[+].type = #Encounter
* rest.resource[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].extension.valueCode = #SHALL
* rest.resource[=].supportedProfile[0] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Encounter-tb-drug"
* rest.resource[=].supportedProfile[1] = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Encounter-tb-check"
* rest.resource[=].interaction[0].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #create
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #read
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #vread
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #update
* rest.resource[=].referencePolicy = #resolves

* rest.resource[+].type = #Procedure
* rest.resource[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].extension.valueCode = #SHOULD
* rest.resource[=].profile = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Procedure-tb-drug"
* rest.resource[=].interaction[0].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #create
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #read
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #vread
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #update
* rest.resource[=].referencePolicy = #resolves

* rest.resource[+].type = #Practitioner
* rest.resource[=].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].extension.valueCode = #SHALL
* rest.resource[=].profile = "https://tbfhir.cdc.gov.tw/tb/StructureDefinition/Practitioner-tb"
* rest.resource[=].interaction[0].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #create
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #read
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #vread
* rest.resource[=].interaction[+].extension.url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest.resource[=].interaction[=].extension.valueCode = #SHALL
* rest.resource[=].interaction[=].code = #update
* rest.resource[=].referencePolicy = #resolves

* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">
    <h2 id=\"title\">臺灣結核病-伺服端(TB Server)</h2>
    <ul>
        <li>Implementation Guide Version: 0.1.0 </li>
        <li>FHIR Version: 4.0.1 </li>
        <li>Supported Formats: <code>application/fhir+json</code>, <code>application/fhir+xml</code></li>
        <li>Supported Patch Formats: <code>application/json-patch+json</code></li>
        <li>Published on: 2026-11-30 </li>
        <li>Published by: 衛福部疾病管制署 </li>
    </ul>
    <blockquote class=\"impl-note\">
        <p><strong>Note to Implementers: FHIR Capabilities</strong></p>
        <p>Any FHIR capability may be 'allowed' by the system unless explicitly marked as 'SHALL NOT'. A few items are
            marked as MAY in the Implementation Guide to highlight their potential relevance to the use case.</p>
    </blockquote>
    <h3 id=\"shallIGs\">SHALL Support the Following Implementation Guides</h3>
    <ul>
        <li><a href=\"index.html\">https://tbfhir.cdc.gov.tw/tb/ImplementationGuide/tw.gov.mohw.cdc.tb</a></li>
    </ul>
    <h2 id=\"rest\">FHIR RESTful Capabilities</h2>
    <div class=\"panel panel-default\">
        <div class=\"panel-heading\">
            <h3 id=\"mode1\" class=\"panel-title\">Mode: <code>server</code></h3>
        </div>
        <div class=\"panel-body\">
            <div>
                <p>臺灣結核病-伺服端(TB Server)必須(SHALL)：(1)支援本實作指引中所有profiles (2)根據FHIR規範實作RESTful (3)回傳狀態碼-①(Status
                    400)：無效參數(invalid parameter)、②(Status 401/4xx)：未經授權的請求(unauthorized request)、③(Status
                    403)：未充分授權的資料存取範圍(insufficient premission scope)、④(Status 404)：未知的resource(unknown resource)
                    (4)支援JSON格式 (5)可識別每個新增到Server的實例(instance)之meta.profile是否為臺灣事前審查Profiles Defining
                    URL，並確認實例是否依循Profile製作。臺灣事前審查-伺服端建議應該(SHOULD)：(1)支援XML格式。</p>\n
            </div>
            <div class=\"lead\"><em>Security</em></div>
            <div class=\"row\">
                <div class=\"col-lg-6\">Enable CORS: no</div>
                <div class=\"col-lg-6\">Security services supported: <code>SMART-on-FHIR</code></div>
            </div>
            <blockquote>
                <div>
                    <p>Server必須(SHALL)透過回傳 HTTP 401「未授權」， HTTP 403「禁止」，或 HTTP 404 「未找到」，來拒絕任何未經授權的請求。</p>\n
                </div>
            </blockquote>
            <div class=\"lead\"><em>Summary of System-wide Interactions</em></div>
            <ul>
                <li><strong>SHOULD </strong>support the <code>transaction</code>interaction.</li>
                <li><strong>SHOULD </strong>support the <code>batch</code>interaction.</li>
            </ul>
        </div>
    </div>
    <h3 id=\"resourcesCap1\">Capabilities by Resource/Profile</h3>
    <h4 id=\"resourcesSummary1\">Summary</h4>
    <p>The summary table lists the resources that are part of this configuration, and for each resource it lists:</p>
    <ul>
        <li>The relevant profiles (if any)</li>
        <li>The interactions supported by each resource (<b><span class=\"bg-info\">R</span></b>ead, <b><span
                    class=\"bg-info\">S</span></b>earch, <b><span class=\"bg-info\">U</span></b>pdate, and <b><span
                    class=\"bg-info\">C</span></b>reate, are always shown, while <b><span
                    class=\"bg-info\">VR</span></b>ead, <b><span class=\"bg-info\">P</span></b>atch, <b><span
                    class=\"bg-info\">D</span></b>elete, <b><span class=\"bg-info\">H</span></b>istory on <b><span
                    class=\"bg-info\">I</span></b>nstance, or <b><span class=\"bg-info\">H</span></b>istory on <b><span
                    class=\"bg-info\">T</span></b>ype are only present if at least one of the resources has support for
            them.</li>
        <li><span>The required, recommended, and some optional search parameters (if any). </span></li>
        <li>The linked resources enabled for <code>_include</code></li>
        <li>The other resources enabled for <code>_revinclude</code></li>
        <li>The operations on the resource (if any)</li>
    </ul>
    <div class=\"table-responsive\">
        <table class=\"grid\">
            <thead>
                <tr>
                    <th><b>Resource Type</b></th>
                    <th><b>Profile</b></th>
                    <th class=\"text-center\"><b title=\"GET a resource (read interaction)\">R</b></th>
                    <th class=\"text-center\"><b title=\"GET past versions of resources (vread interaction)\">V-R</b>
                    </th>
                    <th class=\"text-center\"><b title=\"GET all set of resources of the type (search
                            interaction)\">S</b></th>
                    <th class=\"text-center\"><b title=\"PUT a new resource version (update interaction)\">U</b></th>
                    <th class=\"text-center\"><b title=\"POST a new resource (create interaction)\">C</b></th>
                    <th><b title=\"Required and recommended search parameters\">Searches</b></th>
                    <th><code><b>_include</b></code></th>
                    <th><code><b>_revinclude</b></code></th>
                    <th><b>Operations</b></th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><a href=\"#Bundle1-1\">Bundle</a></td>
                    <td>Supported Profiles<br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Bundle-tb-reporting.html\">檢驗通報-Bundle TB
                            Reporting</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Bundle-tb-drug.html\">用藥通報-Bundle TB Drug</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Bundle-tb-check.html\">生化檢查通報-Bundle TB Check</a></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\" />
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td></td>
                    <td />
                    <td />
                    <td />
                </tr>
                <tr>
                    <td><a href=\"#MessageHeader1-2\">MessageHeader</a></td>
                    <td>Supported Profiles<br />\u00a0\u00a0<a
                            href=\"StructureDefinition-MessageHeader-tb-reporting.html\">檢驗通報訊息-MessageHeader TB
                            Reporting</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-MessageHeader-tb-drug.html\">用藥通報訊息-MessageHeader TB
                            Drug</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-MessageHeader-tb-check.html\">生化檢查通報訊息-MessageHeader TB Check</a>
                    </td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\" />
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td></td>
                    <td />
                    <td />
                    <td />
                </tr>
                <tr>
                    <td><a href=\"#DiagnosticReport1-3\">DiagnosticReport</a></td>
                    <td>Supported Profiles<br />\u00a0\u00a0<a
                            href=\"StructureDefinition-DiagnosticReport-tb-reporting.html\">實驗室報告-DiagnosticReport TB
                            Reporting</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-DiagnosticReport-tb-check.html\">生化檢查報告-DiagnosticReport TB
                            Check</a></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\" />
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td></td>
                    <td />
                    <td />
                    <td />
                </tr>
                <tr>
                    <td><a href=\"#Organization1-4\">Organization</a></td>
                    <td><a href=\"StructureDefinition-Organization-tb.html\">醫事機構-Organization TB</a></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\" />
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td></td>
                    <td />
                    <td />
                    <td />
                </tr>
                <tr>
                    <td><a href=\"#Patient1-5\">Patient</a></td>
                    <td><a href=\"StructureDefinition-Patient-tb.html\">病人資訊-Patient TB</a></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\" />
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td></td>
                    <td />
                    <td />
                    <td />
                </tr>
                <tr>
                    <td><a href=\"#Observation1-6\">Observation</a></td>
                    <td>Supported Profiles<br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Observation-smear.html\">塗片報告-Observation
                            Smear</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Observation-mgit.html\">MGIT培養結果報告-Observation
                            MGIT</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Observation-lj.html\">L-J培養結果報告-Observation
                            LJ</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Observation-identify.html\">菌種鑑定報告-Observation
                            Identify</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Observation-drug-sensitive-1.html\">一線藥敏-Observation Drug
                            Sensitive 1</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Observation-drug-sensitive-2.html\">二線藥敏-Observation Drug
                            Sensitive 2</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Observation-sputum-pcr.html\">痰檢體病原體分生檢測報告-Observation Sputum
                            PCR</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Observation-igra.html\">IGRA報告-Observation
                            IGRA</a><br />\u00a0\u00a0<a href=\"StructureDefinition-Observation-xpert-mtbc.html\">Xpert
                            MTBC報告-Observation Xpert MTBC</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Observation-xpert-rmp.html\">Xpert RMP報告-Observation Xpert
                            RMP</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Observation-genotype.html\">分生一線藥物報告-Observation
                            Genotype</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Observation-moleculex.html\">分生二線藥物報告-Observation
                            Moleculex</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Observation-tb-check.html\">生化檢查-Observation TB
                            Check</a><br />\u00a0\u00a0<a
                            href=\"https://twcore.mohw.gov.tw/ig/twcore/0.3.2/StructureDefinition-Observation-body-weight-twcore.html\">TW
                            Core Observation Body Weight</a></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\" />
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td></td>
                    <td />
                    <td />
                    <td />
                </tr>
                <tr>
                    <td><a href=\"#Specimen1-7\">Specimen</a></td>
                    <td>Supported Profiles<br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Specimen-tb-reporting.html\">檢驗通報檢體-Specimen TB
                            Reporting</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Specimen-tb-drug.html\">用藥通報檢體-Specimen TB Drug</a></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\" />
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td></td>
                    <td />
                    <td />
                    <td />
                </tr>
                <tr>
                    <td><a href=\"#Encounter1-8\">Encounter</a></td>
                    <td>Supported Profiles<br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Encounter-tb-drug.html\">就醫資訊-Encounter TB
                            Drug</a><br />\u00a0\u00a0<a
                            href=\"StructureDefinition-Encounter-tb-check.html\">生化檢查就醫-Encounter TB Check</a></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\" />
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td></td>
                    <td />
                    <td />
                    <td />
                </tr>
                <tr>
                    <td><a href=\"#Procedure1-9\">Procedure</a></td>
                    <td><a href=\"StructureDefinition-Procedure-tb-drug.html\">特定治療項目-Procedure TB Drug</a></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\" />
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td></td>
                    <td />
                    <td />
                    <td />
                </tr>
                <tr>
                    <td><a href=\"#Practitioner1-10\">Practitioner</a></td>
                    <td><a href=\"StructureDefinition-Practitioner-tb.html\">醫師-Practitioner TB</a></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\" />
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td class=\"text-center\"><img src=\"conf-required.png\" alt=\"SHALL\" title=\"SHALL\" /></td>
                    <td></td>
                    <td />
                    <td />
                    <td />
                </tr>
            </tbody>
        </table>
    </div>
    <hr />
    <div class=\"panel panel-default\">
        <div class=\"panel-heading\">
            <h4 id=\"Bundle1-1\" class=\"panel-title\"><span style=\"float: right;\">Resource Conformance: SHALL
                </span>Bundle</h4>
        </div>
        <div class=\"panel-body\">
            <div class=\"container\">
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Core FHIR Resource</span><br /><a
                            href=\"http://hl7.org/fhir/R4/bundle.html\">Bundle</a></div>
                    <div class=\"col-lg-6\"><span class=\"lead\">Reference Policy</span><br /><code>resolves</code>
                    </div>
                </div>
                <p />
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Supported Profiles</span>
                        <p><a href=\"StructureDefinition-Bundle-tb-reporting.html\">檢驗通報-Bundle TB Reporting</a><br /><a
                                href=\"StructureDefinition-Bundle-tb-drug.html\">用藥通報-Bundle TB Drug</a><br /><a
                                href=\"StructureDefinition-Bundle-tb-check.html\">生化檢查通報-Bundle TB Check</a></p>
                    </div>
                    <div class=\"col-lg-6\"><span class=\"lead\">Interaction summary</span><br />
                        <ul>
                            <li><strong>SHALL</strong> support <code>create</code>, <code>read</code>,
                                <code>vread</code>, <code>update</code>.</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class=\"panel panel-default\">
        <div class=\"panel-heading\">
            <h4 id=\"MessageHeader1-2\" class=\"panel-title\"><span style=\"float: right;\">Resource Conformance: SHALL
                </span>MessageHeader</h4>
        </div>
        <div class=\"panel-body\">
            <div class=\"container\">
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Core FHIR Resource</span><br /><a
                            href=\"http://hl7.org/fhir/R4/messageheader.html\">MessageHeader</a></div>
                    <div class=\"col-lg-6\"><span class=\"lead\">Reference Policy</span><br /><code>resolves</code>
                    </div>
                </div>
                <p />
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Supported Profiles</span>
                        <p><a href=\"StructureDefinition-MessageHeader-tb-reporting.html\">檢驗通報訊息-MessageHeader TB
                                Reporting</a><br /><a
                                href=\"StructureDefinition-MessageHeader-tb-drug.html\">用藥通報訊息-MessageHeader TB
                                Drug</a><br /><a
                                href=\"StructureDefinition-MessageHeader-tb-check.html\">生化檢查通報訊息-MessageHeader TB
                                Check</a></p>
                    </div>
                    <div class=\"col-lg-6\"><span class=\"lead\">Interaction summary</span><br />
                        <ul>
                            <li><strong>SHALL</strong> support <code>create</code>, <code>read</code>,
                                <code>vread</code>, <code>update</code>.</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class=\"panel panel-default\">
        <div class=\"panel-heading\">
            <h4 id=\"DiagnosticReport1-3\" class=\"panel-title\"><span style=\"float: right;\">Resource Conformance:
                    SHALL </span>DiagnosticReport</h4>
        </div>
        <div class=\"panel-body\">
            <div class=\"container\">
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Core FHIR Resource</span><br /><a
                            href=\"http://hl7.org/fhir/R4/diagnosticreport.html\">DiagnosticReport</a></div>
                    <div class=\"col-lg-6\"><span class=\"lead\">Reference Policy</span><br /><code>resolves</code>
                    </div>
                </div>
                <p />
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Supported Profiles</span>
                        <p><a href=\"StructureDefinition-DiagnosticReport-tb-reporting.html\">實驗室報告-DiagnosticReport TB
                                Reporting</a><br /><a
                                href=\"StructureDefinition-DiagnosticReport-tb-check.html\">生化檢查報告-DiagnosticReport TB
                                Check</a></p>
                    </div>
                    <div class=\"col-lg-6\"><span class=\"lead\">Interaction summary</span><br />
                        <ul>
                            <li><strong>SHALL</strong> support <code>create</code>, <code>read</code>,
                                <code>vread</code>, <code>update</code>.</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class=\"panel panel-default\">
        <div class=\"panel-heading\">
            <h4 id=\"Organization1-4\" class=\"panel-title\"><span style=\"float: right;\">Resource Conformance: SHALL
                </span>Organization</h4>
        </div>
        <div class=\"panel-body\">
            <div class=\"container\">
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Base System Profile</span><br /><a
                            href=\"StructureDefinition-Organization-tb.html\">醫事機構-Organization TB</a></div>
                    <div class=\"col-lg-3\"><span class=\"lead\">Profile Conformance</span><br /><b>SHALL</b></div>
                    <div class=\"col-lg-3\"><span class=\"lead\">Reference Policy</span><br /><code>resolves</code>
                    </div>
                </div>
                <p />
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Interaction summary</span><br />
                        <ul>
                            <li><strong>SHALL</strong> support <code>create</code>, <code>read</code>,
                                <code>vread</code>, <code>update</code>.</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class=\"panel panel-default\">
        <div class=\"panel-heading\">
            <h4 id=\"Patient1-5\" class=\"panel-title\"><span style=\"float: right;\">Resource Conformance: SHALL
                </span>Patient</h4>
        </div>
        <div class=\"panel-body\">
            <div class=\"container\">
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Base System Profile</span><br /><a
                            href=\"StructureDefinition-Patient-tb.html\">病人資訊-Patient TB</a></div>
                    <div class=\"col-lg-3\"><span class=\"lead\">Profile Conformance</span><br /><b>SHALL</b></div>
                    <div class=\"col-lg-3\"><span class=\"lead\">Reference Policy</span><br /><code>resolves</code>
                    </div>
                </div>
                <p />
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Interaction summary</span><br />
                        <ul>
                            <li><strong>SHALL</strong> support <code>create</code>, <code>read</code>,
                                <code>vread</code>, <code>update</code>.</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class=\"panel panel-default\">
        <div class=\"panel-heading\">
            <h4 id=\"Observation1-6\" class=\"panel-title\"><span style=\"float: right;\">Resource Conformance: SHALL
                </span>Observation</h4>
        </div>
        <div class=\"panel-body\">
            <div class=\"container\">
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Core FHIR Resource</span><br /><a
                            href=\"http://hl7.org/fhir/R4/observation.html\">Observation</a></div>
                    <div class=\"col-lg-6\"><span class=\"lead\">Reference Policy</span><br /><code>resolves</code>
                    </div>
                </div>
                <p />
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Supported Profiles</span>
                        <p><a href=\"StructureDefinition-Observation-smear.html\">塗片報告-Observation Smear</a><br /><a
                                href=\"StructureDefinition-Observation-mgit.html\">MGIT培養結果報告-Observation
                                MGIT</a><br /><a href=\"StructureDefinition-Observation-lj.html\">L-J培養結果報告-Observation
                                LJ</a><br /><a href=\"StructureDefinition-Observation-identify.html\">菌種鑑定報告-Observation
                                Identify</a><br /><a
                                href=\"StructureDefinition-Observation-drug-sensitive-1.html\">一線藥敏-Observation Drug
                                Sensitive 1</a><br /><a
                                href=\"StructureDefinition-Observation-drug-sensitive-2.html\">二線藥敏-Observation Drug
                                Sensitive 2</a><br /><a
                                href=\"StructureDefinition-Observation-sputum-pcr.html\">痰檢體病原體分生檢測報告-Observation Sputum
                                PCR</a><br /><a href=\"StructureDefinition-Observation-igra.html\">IGRA報告-Observation
                                IGRA</a><br /><a href=\"StructureDefinition-Observation-xpert-mtbc.html\">Xpert
                                MTBC報告-Observation Xpert MTBC</a><br /><a
                                href=\"StructureDefinition-Observation-xpert-rmp.html\">Xpert RMP報告-Observation Xpert
                                RMP</a><br /><a
                                href=\"StructureDefinition-Observation-genotype.html\">分生一線藥物報告-Observation
                                Genotype</a><br /><a
                                href=\"StructureDefinition-Observation-moleculex.html\">分生二線藥物報告-Observation
                                Moleculex</a><br /><a
                                href=\"StructureDefinition-Observation-tb-check.html\">生化檢查-Observation TB
                                Check</a><br /><a
                                href=\"https://twcore.mohw.gov.tw/ig/twcore/0.3.2/StructureDefinition-Observation-body-weight-twcore.html\">TW
                                Core Observation Body Weight</a></p>
                    </div>
                    <div class=\"col-lg-6\"><span class=\"lead\">Interaction summary</span><br />
                        <ul>
                            <li><strong>SHALL</strong> support <code>create</code>, <code>read</code>,
                                <code>vread</code>, <code>update</code>.</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class=\"panel panel-default\">
        <div class=\"panel-heading\">
            <h4 id=\"Specimen1-7\" class=\"panel-title\"><span style=\"float: right;\">Resource Conformance: SHALL
                </span>Specimen</h4>
        </div>
        <div class=\"panel-body\">
            <div class=\"container\">
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Core FHIR Resource</span><br /><a
                            href=\"http://hl7.org/fhir/R4/specimen.html\">Specimen</a></div>
                    <div class=\"col-lg-6\"><span class=\"lead\">Reference Policy</span><br /><code>resolves</code>
                    </div>
                </div>
                <p />
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Supported Profiles</span>
                        <p><a href=\"StructureDefinition-Specimen-tb-reporting.html\">檢驗通報檢體-Specimen TB
                                Reporting</a><br /><a href=\"StructureDefinition-Specimen-tb-drug.html\">用藥通報檢體-Specimen
                                TB Drug</a></p>
                    </div>
                    <div class=\"col-lg-6\"><span class=\"lead\">Interaction summary</span><br />
                        <ul>
                            <li><strong>SHALL</strong> support <code>create</code>, <code>read</code>,
                                <code>vread</code>, <code>update</code>.</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class=\"panel panel-default\">
        <div class=\"panel-heading\">
            <h4 id=\"Encounter1-8\" class=\"panel-title\"><span style=\"float: right;\">Resource Conformance: SHALL
                </span>Encounter</h4>
        </div>
        <div class=\"panel-body\">
            <div class=\"container\">
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Core FHIR Resource</span><br /><a
                            href=\"http://hl7.org/fhir/R4/encounter.html\">Encounter</a></div>
                    <div class=\"col-lg-6\"><span class=\"lead\">Reference Policy</span><br /><code>resolves</code>
                    </div>
                </div>
                <p />
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Supported Profiles</span>
                        <p><a href=\"StructureDefinition-Encounter-tb-drug.html\">就醫資訊-Encounter TB Drug</a><br /><a
                                href=\"StructureDefinition-Encounter-tb-check.html\">生化檢查就醫-Encounter TB Check</a></p>
                    </div>
                    <div class=\"col-lg-6\"><span class=\"lead\">Interaction summary</span><br />
                        <ul>
                            <li><strong>SHALL</strong> support <code>create</code>, <code>read</code>,
                                <code>vread</code>, <code>update</code>.</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class=\"panel panel-default\">
        <div class=\"panel-heading\">
            <h4 id=\"Procedure1-9\" class=\"panel-title\"><span style=\"float: right;\">Resource Conformance: SHOULD
                </span>Procedure</h4>
        </div>
        <div class=\"panel-body\">
            <div class=\"container\">
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Base System Profile</span><br /><a
                            href=\"StructureDefinition-Procedure-tb-drug.html\">特定治療項目-Procedure TB Drug</a></div>
                    <div class=\"col-lg-3\"><span class=\"lead\">Profile Conformance</span><br /><b>SHALL</b></div>
                    <div class=\"col-lg-3\"><span class=\"lead\">Reference Policy</span><br /><code>resolves</code>
                    </div>
                </div>
                <p />
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Interaction summary</span><br />
                        <ul>
                            <li><strong>SHALL</strong> support <code>create</code>, <code>read</code>,
                                <code>vread</code>, <code>update</code>.</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class=\"panel panel-default\">
        <div class=\"panel-heading\">
            <h4 id=\"Practitioner1-10\" class=\"panel-title\"><span style=\"float: right;\">Resource Conformance: SHALL
                </span>Practitioner</h4>
        </div>
        <div class=\"panel-body\">
            <div class=\"container\">
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Base System Profile</span><br /><a
                            href=\"StructureDefinition-Practitioner-tb.html\">醫師-Practitioner TB</a></div>
                    <div class=\"col-lg-3\"><span class=\"lead\">Profile Conformance</span><br /><b>SHALL</b></div>
                    <div class=\"col-lg-3\"><span class=\"lead\">Reference Policy</span><br /><code>resolves</code>
                    </div>
                </div>
                <p />
                <div class=\"row\">
                    <div class=\"col-lg-6\"><span class=\"lead\">Interaction summary</span><br />
                        <ul>
                            <li><strong>SHALL</strong> support <code>create</code>, <code>read</code>,
                                <code>vread</code>, <code>update</code>.</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>"
 