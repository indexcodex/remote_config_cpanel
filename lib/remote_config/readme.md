Hello

flutter build web --wasm --release

flutter build web --wasm --release --base-href="/rvac/v1/cpanel/"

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
      "allow": ["verified", "gold", "platinum"],
      "target": ["android", "ios"],
      "override": {"version": "1.2.3", "condition": "=="},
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
        "visible": false,
        "payload": {
          "string": "Coming Soon",
          "boolean": true,
          "integer": 100,
          "decimal": 3.21,
          "list": [
            'html',
            'css',
            'javascript',
            'linux',
            'apache',
            'php',
            'mysql',
            'redis',
          ],
          "map": {
            "title": "Hi There",
            "content": "This feature is currently not accessible",
            "bgColor": "FFFF00",
            "textColor": "FFFFFF",
          },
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
  },
});


[
  "one",
  "two",
  "three",
  "four",
  "five",
  "six",
  "seven",
  "eight",
  "nine",
  "ten"
]

{
  "num1": "one",
  "num2": "two",
  "num3": "three",
  "num4": "four",
  "num5": "five",
  "num6": "six",
  "num7": "seven",
  "num8": "eight",
  "num9": "nine",
  "num10": "ten"
}