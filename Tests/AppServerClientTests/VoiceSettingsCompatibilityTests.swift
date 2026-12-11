import Foundation
import Testing
@testable import AppServerClient

@Test func accountVoiceSettingsRequestsUseTheirExactWireMethods() throws {
    let requests: [(AppServerModels.ClientRequest, String)] = [
        (AppServerModels.ClientRequest.AccountVoiceSettingsRead.build(id: .integer(1), params: nil),
         #"{"id":1,"method":"account/voiceSettings/read"}"#),
        (AppServerModels.ClientRequest.AccountVoiceSettingsWrite.build(id: .integer(2), params: .init(voice: "marin")),
         #"{"id":2,"method":"account/voiceSettings/write","params":{"voice":"marin"}}"#),
    ]
    for (value, expected) in requests {
        #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(value)) as? NSDictionary ==
            JSONSerialization.jsonObject(with: Data(expected.utf8)) as? NSDictionary)
    }
    let data = Data(#"{"selected":"marin","voices":[{"name":"Marin","voice":"marin"}]}"#.utf8)
    let response: AppServerModels.ClientRequest.AccountVoiceSettingsRead.Response =
        try JSONDecoder().decode(Components.Schemas.AccountVoiceSettingsReadResponse.self, from: data)
    #expect(response == .init(selected: "marin", voices: [.init(name: "Marin", voice: "marin")]))
    let written: AppServerModels.ClientRequest.AccountVoiceSettingsWrite.Response = .init()
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(written)) as? NSDictionary == NSDictionary())
}

@Test func historicalRealtimeVoiceIsStillDecodable() throws {
    let data = Data(#"{"threadId":"t","outputModality":"audio","voice":"alloy"}"#.utf8)
    let value = try JSONDecoder().decode(Components.Schemas.ThreadRealtimeStartParams.self, from: data)
    #expect(value.voice == .alloy)
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(value)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
}

@Test func voiceSettingsCanSelectASpokenLanguageAndPreserveAccents() throws {
    let request = AppServerModels.ClientRequest.AccountVoiceSettingsRead.build(
        id: .integer(4), params: .init(spokenLanguage: "es"))
    let expected = Data(#"{"id":4,"method":"account/voiceSettings/read","params":{"spokenLanguage":"es"}}"#.utf8)
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(request)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: expected) as? NSDictionary)
    let data = Data(#"{"selected":"marin","voices":[{"name":"Marin","voice":"marin","accent":"Spanish"}]}"#.utf8)
    let value: AppServerModels.ClientRequest.AccountVoiceSettingsRead.Response =
        try JSONDecoder().decode(Components.Schemas.AccountVoiceSettingsReadResponse.self, from: data)
    #expect(try JSONSerialization.jsonObject(with: JSONEncoder().encode(value)) as? NSDictionary ==
        JSONSerialization.jsonObject(with: data) as? NSDictionary)
}
