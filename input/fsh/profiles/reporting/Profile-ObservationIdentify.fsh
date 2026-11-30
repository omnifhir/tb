Profile:        ObservationIdentify
Parent:         TWCoreObservationLaboratoryResult
Id:             Observation-identify
Title:          "菌種鑑定報告-Observation Identify"
Description:    "此菌種鑑定報告-Observation Identify Profile說明本IG如何進一步定義臺灣核心-實驗室檢驗檢查（TW Core Observation Laboratory Result） Profile以呈現TB菌種鑑定報告"
* ^version = "0.1.0"

* performer 1..1 MS
* performer only Reference(OrganizationTB)
* effective[x] only dateTime
* value[x] only CodeableConcept
* method MS

* method from CDCIdentifyMethod
* valueCodeableConcept from CDCIdentifyResult

* code.coding 1..3
* code.coding contains
    CDC 1..1 MS

* code.coding[CDC] from CDCBacterium
* code.coding[CDC].system = "https://tbfhir.cdc.gov.tw/tb/CodeSystem/cdc-bacterium"
* code.coding[CDC].system 1..1 MS
* code.coding[CDC].code 1..1 MS
* code.coding[CDC] ^short = "CDC內部代碼"
* code.coding[LOINCObservationCode] ^short = "LOINC代碼"
* code.coding[TWLaboratoryCategory] ^short = "健保署醫療服務給付項目"
* status = #final
* subject only Reference(PatientTB)



* effectiveDateTime ^short = "菌種鑑定報告日期。YYYY-MM-DDThh:mm:ss+zz:zz"
* effectiveDateTime ^example.label = "菌種鑑定報告日期"
* effectiveDateTime ^example.valueDateTime = "2026-01-01T08:36:48+08:00"
* effectiveDateTime obeys yyyyMMddHHmmss
* method ^short = "菌種鑑定方法"
* valueCodeableConcept ^short = "菌種鑑定結果"
* valueCodeableConcept.text ^short = "菌種鑑定結果-其他說明，當菌種鑑定結果為「9.其他」時，此欄位才需填寫。"
* code ^short = "菌種鑑定名稱"
* performer ^short = "送驗單位(醫療院所)"
