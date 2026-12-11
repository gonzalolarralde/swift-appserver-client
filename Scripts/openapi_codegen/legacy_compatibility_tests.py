import copy
import json
import unittest
from pathlib import Path

from legacy_compatibility import retain_legacy_symbols


class LegacyCompatibilityTests(unittest.TestCase):
    def setUp(self):
        self.legacy = json.loads(Path(__file__).with_name("legacy-schemas.json").read_text())
        self.document = {"components": {"schemas": {
            "ClientRequest": {"oneOf": [], "discriminator": {"propertyName": "method", "mapping": {}}},
            "ServerRequest": {"oneOf": [], "discriminator": {"propertyName": "method", "mapping": {}}},
            "ThreadRealtimeItem": {"oneOf": [], "discriminator": {"propertyName": "type", "mapping": {}}},
            "Config": {"properties": {}},
            "ThreadRealtimeStartParams": {"properties": {}},
            "Project": {"properties": {}},
            "PluginSummary": {"properties": {"id": {"type": "string"}}},
            "ConfigRequirements": {"properties": {}},
        }}}

    def test_repeated_application_is_idempotent(self):
        retain_legacy_symbols(self.document)
        once = copy.deepcopy(self.document)
        retain_legacy_symbols(self.document)
        self.assertEqual(self.document, once)
        schemas = self.document["components"]["schemas"]
        self.assertEqual(schemas["ClientRequest"]["discriminator"]["mapping"], {
            "thread/rollback": "#/components/schemas/ClientRequestThreadRollbackRequest"
        })
        self.assertEqual(schemas["ServerRequest"]["discriminator"]["mapping"], {
            "currentTime/read": "#/components/schemas/ServerRequestCurrentTimeReadRequest"
        })
        self.assertEqual(schemas["ThreadRealtimeItem"]["discriminator"]["mapping"], {
            "sessionEndInputSaved": "#/components/schemas/ThreadRealtimeItemSessionEndInputSavedThreadRealtimeItem"
        })
        self.assertNotIn("required", schemas["Project"])
        self.assertNotIn("required", schemas["Config"])
        self.assertNotIn("required", schemas["ThreadRealtimeStartParams"])

    def test_reintroduced_upstream_symbols_are_never_overridden(self):
        current = {name: {"type": "object", "description": "Current upstream contract"}
                   for name in self.legacy["components"]}
        current["PluginSummary"] = {"properties": {"extensions": {"type": "string"}}}
        current["Project"] = {"properties": {"position": {"type": "integer"}}, "required": ["position"]}
        current["Config"] = {"properties": {"client_search_provider": {"type": "string"}}}
        current["ThreadRealtimeStartParams"] = {"properties": {"voice": {"type": "string"}}}
        schemas = self.document["components"]["schemas"]
        schemas.update(copy.deepcopy(current))
        retain_legacy_symbols(self.document)
        self.assertEqual({name: schemas[name] for name in current}, current)
        self.assertEqual(schemas["ClientRequest"]["oneOf"], [])
        self.assertEqual(schemas["ServerRequest"]["oneOf"], [])
        self.assertEqual(schemas["ThreadRealtimeItem"]["oneOf"], [])

    def test_gateway_exporter_does_not_renumber_existing_swift_payloads(self):
        previous = [
            {"type": "string", "enum": ["none", "statsig"]},
            {"type": "object", "properties": {"otlp-http": {"type": "object"}}},
            {"type": "object", "properties": {"otlp-grpc": {"type": "object"}}},
        ]
        gateway = {"type": "string", "enum": ["gateway"], "description": "Managed gateway"}
        schemas = self.document["components"]["schemas"]
        schemas["OtelExporter"] = {"oneOf": [previous[0], gateway, *previous[1:]]}
        retain_legacy_symbols(self.document)
        self.assertEqual(schemas["OtelExporter"], {"oneOf": previous + [gateway]})
        once = copy.deepcopy(self.document)
        retain_legacy_symbols(self.document)
        self.assertEqual(self.document, once)


if __name__ == "__main__":
    unittest.main()
