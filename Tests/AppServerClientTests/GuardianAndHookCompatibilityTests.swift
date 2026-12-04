import Foundation
import Testing
@testable import AppServerClient

@Test(arguments: [
    #"{"type":"command","command":"true","async":false,"onFailure":"block"}"#,
    #"{"type":"mcp_tool","server":"checks","tool":"review","input":{},"onFailure":"block","additionalContextLimit":1000}"#,
    #"{"type":"command","command":"true","async":false,"onFailure":"continue"}"#,
])
func configuredHooksPreserveFailurePolicy(_ json: String) throws {
    let data = Data(json.utf8)
    let value = try JSONDecoder().decode(Components.Schemas.ConfiguredHookHandler.self, from: data)
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(value)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
}

@Test func guardianReviewPreservesSuppliedToolCallAndRootEvidence() throws {
    let data = Data(#"{"threadId":"t","toolCall":{"type":"function_call","name":"exec_command","call_id":"c","arguments":"{}"},"rootEvidence":{"messages":[{"role":"user","text":"Inspect the folder"},{"role":"assistant","text":"I will list it"}],"missingAssistantContext":false,"missingUserInstructions":false}}"#.utf8)
    let value = try JSONDecoder().decode(Components.Schemas.ThreadGuardianReviewParams.self, from: data)
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(value)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
}

@Test func guardianReviewRequiresAndPreservesAnAssessment() throws {
    let data = Data(#"{"callId":"review-1","assessment":{"outcome":"deny","rationale":"Requires authorization","riskLevel":"high","userAuthorization":"low"}}"#.utf8)
    let value: AppServerModels.ClientRequest.ThreadGuardianReview.Response =
        try JSONDecoder().decode(Components.Schemas.ThreadGuardianReviewResponse.self, from: data)
    #expect(value == .init(assessment: .init(outcome: .deny, rationale: "Requires authorization", riskLevel: .high, userAuthorization: .low), callId: "review-1"))
    #expect(try JSONDecoder().decode(Components.Schemas.ThreadGuardianReviewResponse.self, from: JSONEncoder().encode(value)) == value)
    for json in [#"{"callId":"review-1"}"#, #"{"callId":"review-1","assessment":null}"#] {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Components.Schemas.ThreadGuardianReviewResponse.self, from: Data(json.utf8))
        }
    }
}
