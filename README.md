Test Cases
1. everything enabled, no label
2. enabled facebook in ios only
3. change facebook label to new, hot
4. hide facebook in android and huawei
5. show facebook in android and huawei
6. make messenger accessible to verified and above
7. hide messenger to basic users
8. show messenger to basic users
9. enable messenger on android and huawei only
10. disable netflix on all platforms
11. enable netflix on all platforms
12. enable netflix on a specific version
13. custom facebook gating message: {"title":"Alert! Alert","content":"Facebook is not allowed at work!"}
14. change netflix label bgColor 9400D3
15. change netflix label textColor 00FF00
16. change netflix label bgColor transparency 33
17. change netflix label textColor transparency 55
18. enter pinterest and connect to server
19. disable pinterest then connect to server

Target OS

```
["android", "ios", "huawei"]
```

Allow List

```
["basic", "verified", "gold", "platinum"]
```

Override

```
{"version": "1.0.0", "condition": ">="}
```

Color

```
{"bgColor": "FFFF00", "textColor": "FFFFFF"}
{"bgColor": "0000FF", "textColor": "FFFFFF"}
{"bgColor": "9400D3", "textColor": "FFFFFF"}
```

```
violet: 9400D3
indigo: 4B0082
blue: 0000FF
green: 00FF00
yellow: FFFF00
orange: FF7F00
red: FF0000
```

Prompt

```
{"title": "Hi There", "content": "This feature is currently not accessible"}
```