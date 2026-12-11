"""Retain removed Swift symbols without changing the upstream JSON Schema export."""

import copy
import json
from pathlib import Path
from typing import Any


def retain_legacy_symbols(document: dict[str, Any]) -> None:
    with Path(__file__).with_name("legacy-schemas.json").open(encoding="utf-8") as handle:
        legacy = json.load(handle)
    schemas = document["components"]["schemas"]
    added = set()
    for name, schema in legacy["components"].items():
        if name not in schemas:
            schemas[name] = copy.deepcopy(schema)
            added.add(name)
    for name, properties in legacy["properties"].items():
        if name in schemas:
            for key, schema in properties.items():
                schemas[name]["properties"].setdefault(key, copy.deepcopy(schema))
            schemas[name]["properties"] = dict(sorted(schemas[name]["properties"].items()))
    for union, components in (
        ("ClientRequest", legacy["clientRequestComponents"]),
        ("ServerRequest", legacy["serverRequestComponents"]),
        *legacy.get("unionComponents", {}).items(),
    ):
        for name in components:
            if name in added:
                discriminator = schemas[union]["discriminator"]
                value = schemas[name]["properties"][discriminator["propertyName"]]["enum"][0]
                reference = f"#/components/schemas/{name}"
                schemas[union]["oneOf"].append({"$ref": reference})
                discriminator["mapping"][value] = reference

    # The gateway string is disjoint from the older exporter alternatives.
    # Append it so generated HTTP/gRPC case numbers and nested payload names
    # remain stable, without modifying the pristine upstream JSON Schema.
    exporter = schemas.get("OtelExporter", {})
    variants = exporter.get("oneOf", [])
    gateway = [variant for variant in variants
               if variant.get("type") == "string" and variant.get("enum") == ["gateway"]]
    if gateway:
        exporter["oneOf"] = [variant for variant in variants if variant not in gateway] + gateway
