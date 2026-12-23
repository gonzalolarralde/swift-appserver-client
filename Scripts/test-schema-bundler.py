import unittest
from pathlib import Path

from openapi_codegen.schema_bundler import Bundler
from openapi_codegen.swift_mapping import SchemaIntrospector


class SharedResponseMappingTests(unittest.TestCase):
    def test_dynamic_tool_replies_use_the_current_result_union(self):
        introspector = SchemaIntrospector({"components": {"schemas": {"DynamicToolCallResult": {}}}})
        self.assertEqual(
            introspector.response_type_for_component("ServerRequest", "ServerRequestItemToolCallRequest"),
            "Components.Schemas.DynamicToolCallResult",
        )

    def test_reused_response_types_are_mapped_to_their_existing_schemas(self):
        for component, response in (
            ("ClientRequestThreadSearchStreamRequest", "ThreadSearchResponse"),
            ("ClientRequestThreadSearchStreamCancelRequest", "ThreadSearchCancelResponse"),
            ("ClientRequestModelProviderDefaultSetRequest", "ConfigWriteResponse"),
            ("ClientRequestThreadImagesReadRequest", "ThreadImageReadResponse"),
            ("ClientRequestAccountSessionAddRequest", "AccountSessionsAddResponse"),
            ("ClientRequestAccountOrganizationMessagesDismissRequest", "DismissOrganizationMessageResponse"),
        ):
            with self.subTest(component=component):
                introspector = SchemaIntrospector({"components": {"schemas": {response: {}}}})
                self.assertEqual(
                    introspector.response_type_for_component("ClientRequest", component),
                    f"Components.Schemas.{response}",
                )


class MultiTypeSchemaTests(unittest.TestCase):
    def test_fixed_tuple_keeps_positions_with_a_single_openapi_item_schema(self):
        positions = [{"type": "string"}, {"type": "boolean"}, {"type": "boolean"}]
        schema = {"type": "array", "items": positions, "minItems": 3, "maxItems": 3}
        self.assertEqual(
            Bundler(Path(__file__)).normalize_schema(schema, base_path=Path(__file__)),
            {**schema, "items": {"anyOf": positions[:2]}, "x-prefixItems": positions},
        )

    def test_open_ended_tuples_do_not_silently_lose_tail_constraints(self):
        schema = {"type": "array", "items": [{"type": "string"}], "additionalItems": {"type": "boolean"}}
        with self.assertRaisesRegex(ValueError, "fixed-length tuple"):
            Bundler(Path(__file__)).normalize_schema(schema, base_path=Path(__file__))

    def test_disjoint_types_become_openapi_union(self):
        bundler = Bundler(Path(__file__))
        self.assertEqual(
            bundler.normalize_schema({"type": ["string", "object"]}, base_path=Path(__file__)),
            {"oneOf": [{"type": "string"}, {"type": "object"}]},
        )

    def test_nullability_survives_multi_type_normalization(self):
        bundler = Bundler(Path(__file__))
        self.assertEqual(
            bundler.normalize_schema({"type": ["string", "object", "null"]}, base_path=Path(__file__)),
            {"oneOf": [{"type": "string"}, {"type": "object"}], "nullable": True},
        )


class SharedUnionPropertyTests(unittest.TestCase):
    def test_inline_union_preserves_lifecycle_fields_inside_anyof(self):
        bundler = Bundler(Path(__file__))
        variants = [{"type": "object", "properties": {"type": {"const": tag}}, "required": ["type"]}
                    for tag in ("userMessage", "imageGeneration")]
        output = bundler.normalize_schema({"anyOf": [{
            "type": "object", "oneOf": variants,
            "properties": {"startedAtMs": {"type": "integer", "format": "int64"}},
            "required": ["startedAtMs"],
        }]}, base_path=Path(__file__))
        self.assertEqual(output, {"anyOf": [{"oneOf": [
            {"type": "object", "properties": {
                "type": {"enum": [tag]}, "startedAtMs": {"type": "integer", "format": "int64"}},
             "required": ["type", "startedAtMs"]}
            for tag in ("userMessage", "imageGeneration")
        ]}]})

    def test_common_properties_and_requirements_reach_each_tagged_object(self):
        bundler = Bundler(Path(__file__))
        schema = {
            "type": "object",
            "properties": {
                "threadId": {"type": "string"},
                "startedAtMs": {"type": ["integer", "null"], "format": "int64"},
            },
            "required": ["threadId"],
            "oneOf": [
                {"type": "object", "properties": {"type": {"enum": [tag], "type": "string"}},
                 "required": ["type"]}
                for tag in ("a", "b")
            ],
        }
        output = bundler.normalize_component_schema("Item", schema, base_path=Path(__file__))
        self.assertNotIn("properties", output)
        self.assertNotIn("required", output)
        for tag in ("a", "b"):
            self.assertEqual(bundler.components[f"Item{tag.upper()}"], {
                "type": "object",
                "properties": {
                    "type": {"enum": [tag], "type": "string"},
                    "threadId": {"type": "string"},
                    "startedAtMs": {"type": "integer", "format": "int64", "nullable": True},
                },
                "required": ["type", "threadId"],
            })

    def test_conflicting_shared_fields_are_not_silently_overwritten(self):
        bundler = Bundler(Path(__file__))
        schema = {
            "properties": {"id": {"type": "string"}},
            "oneOf": [
                {"properties": {"type": {"const": "a"}, "id": {"type": "integer"}}},
                {"properties": {"type": {"const": "b"}}},
            ],
        }
        with self.assertRaisesRegex(ValueError, "conflicting shared property id"):
            bundler.normalize_component_schema("Item", schema, base_path=Path(__file__))


if __name__ == "__main__":
    unittest.main()
