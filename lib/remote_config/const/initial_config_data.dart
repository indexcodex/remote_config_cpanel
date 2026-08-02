import 'dart:convert';

const encoder = JsonEncoder.withIndent('  ');

final String kInitialConfigData = encoder.convert({
  "main": {"version": "999.999.999", "condition": ">="},
  "masterList": {
    "allow": ["basic", "verified", "gold", "platinum"],
    "target": ["android", "ios", "huawei"],
  },
  "config": {
    "cloud": {
      "allow": ["basic", "verified", "gold", "platinum"],
      "target": ["android", "ios", "huawei"],
      "override": null,
      "onConditionTrue": {
        "enabled": true,
        "visible": true,
        "payload": {
          "string": null,
          "boolean": null,
          "integer": null,
          "decimal": null,
          "list": null,
          "map": null,
        },
      },
      "onConditionFalse": {
        "enabled": false,
        "visible": true,
        "payload": {
          "string": "Coming Soon",
          "boolean": null,
          "integer": null,
          "decimal": null,
          "list": null,
          "map": null,
        },
      },
    },
    "security": {
      "allow": ["basic", "verified", "gold", "platinum"],
      "target": ["android", "ios", "huawei"],
      "override": null,
      "onConditionTrue": {
        "enabled": true,
        "visible": true,
        "payload": {
          "string": null,
          "boolean": null,
          "integer": null,
          "decimal": null,
          "list": null,
          "map": null,
        },
      },
      "onConditionFalse": {
        "enabled": false,
        "visible": true,
        "payload": {
          "string": "Coming Soon",
          "boolean": null,
          "integer": null,
          "decimal": null,
          "list": null,
          "map": null,
        },
      },
    },
    "package": {
      "allow": ["basic", "verified", "gold", "platinum"],
      "target": ["android", "ios", "huawei"],
      "override": null,
      "onConditionTrue": {
        "enabled": true,
        "visible": true,
        "payload": {
          "string": null,
          "boolean": null,
          "integer": null,
          "decimal": null,
          "list": null,
          "map": null,
        },
      },
      "onConditionFalse": {
        "enabled": false,
        "visible": true,
        "payload": {
          "string": "Coming Soon",
          "boolean": null,
          "integer": null,
          "decimal": null,
          "list": null,
          "map": null,
        },
      },
    },
    "settings": {
      "allow": ["basic", "verified", "gold", "platinum"],
      "target": ["android", "ios", "huawei"],
      "override": null,
      "onConditionTrue": {
        "enabled": true,
        "visible": true,
        "payload": {
          "string": null,
          "boolean": null,
          "integer": null,
          "decimal": null,
          "list": null,
          "map": null,
        },
      },
      "onConditionFalse": {
        "enabled": false,
        "visible": true,
        "payload": {
          "string": "Coming Soon",
          "boolean": null,
          "integer": null,
          "decimal": null,
          "list": null,
          "map": null,
        },
      },
    },
  },
});
