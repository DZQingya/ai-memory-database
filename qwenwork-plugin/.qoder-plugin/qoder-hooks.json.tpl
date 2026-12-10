{
  "hooks": {
    "SessionStart": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "\"{{PYTHON}}\" \"${QODER_PLUGIN_ROOT}/bin/memory-hook.py\" SessionStart",
            "timeout": 20
          }
        ]
      }
    ],
    "UserPromptSubmit": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "\"{{PYTHON}}\" \"${QODER_PLUGIN_ROOT}/bin/memory-hook.py\" UserPromptSubmit",
            "timeout": 20
          }
        ]
      }
    ]
  }
}