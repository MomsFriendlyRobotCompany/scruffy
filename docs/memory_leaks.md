# Memory Leaks

```cmake
# Create the entitlements file at configure time
set(ENTITLEMENTS "${CMAKE_BINARY_DIR}/debug.entitlements")
file(WRITE ${ENTITLEMENTS} [[<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN"
  "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>com.apple.security.get-task-allow</key>
  <true/>
</dict>
</plist>
]])

# Ad-hoc sign with the entitlement after each build
add_custom_command(TARGET ${EX_PRG} POST_BUILD
    COMMAND codesign --force --sign - --entitlements ${ENTITLEMENTS}
            $<TARGET_FILE:${EX_PRG}>
    COMMENT "Ad-hoc signing ${EX_PRG} with debug entitlement ${ENTITLEMENTS}"
    VERBATIM
)

# foreach(tgt your_program another_program)
#     add_custom_command(TARGET ${tgt} POST_BUILD
#         COMMAND codesign --force --sign - --entitlements ${ENTITLEMENTS}
#                 $<TARGET_FILE:${tgt}>
#         COMMENT "Ad-hoc signing ${tgt}"
#         VERBATIM
#     )
# endforeach()   

# cmake --build . --target run-leaks
add_custom_target(run-leaks
    COMMAND env MallocStackLogging=1 leaks --atExit -- $<TARGET_FILE:${EX_PRG}>
    DEPENDS ${EX_PRG}
    COMMENT "Running leaks on ${EX_PRG}"
    VERBATIM
)
```

Run manually from command line:

```bash
MallocStackLogging=1 leaks --atExit -- ./examples/test
```