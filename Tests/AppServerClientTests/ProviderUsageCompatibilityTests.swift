import Foundation
import Testing
@testable import AppServerClient

@Test func rateLimitRequestsRetainThreadProviderSelectionAndExistingCapabilities() throws {
    let data = Data(#"{"excludeResetCreditDetails":true,"supportsLunaReserve":false,"threadId":"thread-1"}"#.utf8)
    let params: AppServerModels.ClientRequest.AccountRateLimitsRead.Params =
        try JSONDecoder().decode(Components.Schemas.GetAccountRateLimitsParams.self, from: data)
    #expect(params == Components.Schemas.GetAccountRateLimitsParams(
        excludeResetCreditDetails: true, supportsLunaReserve: false, threadId: "thread-1"))
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(params)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
    let historical = try JSONDecoder().decode(Components.Schemas.GetAccountRateLimitsParams.self, from: Data("{}".utf8))
    #expect(historical == .init())
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(historical)) as? NSDictionary == [:] as NSDictionary)
}

@Test(arguments: [
    #"{"limit":"unlimited","remainingPercent":100,"resetsAt":0,"used":"12.345","unit":"usd"}"#,
    #"{"limit":"100","remainingPercent":50,"resetsAt":123,"used":"50","unit":"credit"}"#,
    #"{"limit":"100","remainingPercent":50,"resetsAt":123,"used":"50"}"#,
])
func providerSpendRetainsDecimalUnitsAndLegacyCreditOmission(_ json: String) throws {
    let data = Data(json.utf8)
    let value = try JSONDecoder().decode(Components.Schemas.SpendControlLimitSnapshot.self, from: data)
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(value)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
    #expect(try JSONDecoder().decode(Components.Schemas.SpendControlLimitSnapshot.self, from: JSONEncoder().encode(value)) == value)
}

@Test(arguments: [#"{"allowLocal":false}"#, #"{"allowLocal":true}"#, "{}"])
func managedRequirementsRetainExplicitLocalPolicyAndOlderOmission(_ json: String) throws {
    let data = Data(json.utf8)
    let value = try JSONDecoder().decode(Components.Schemas.ConfigRequirements.self, from: data)
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(value)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
    #expect(try JSONDecoder().decode(Components.Schemas.ConfigRequirements.self, from: JSONEncoder().encode(value)) == value)
}
