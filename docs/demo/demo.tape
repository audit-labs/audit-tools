# Record docs/demo/demo.gif. From the repo root, with the tui extra installed:
#   vhs docs/demo/demo.tape

Output docs/demo/demo.gif

Set Shell zsh
Set FontFamily "Menlo"
Set FontSize 16
Set Width 1200
Set Height 720
Set Padding 16
Set WindowBar Colorful
Set BorderRadius 10
Set Margin 0
Set Framerate 24
Set TypingSpeed 70ms

Env COLORTERM "truecolor"
Env GITHUB_ORG ""
Env GITHUB_TOKEN "ghp_demo_token_not_real"

Hide
Type "clear && python docs/demo/demo.py" Enter
Sleep 2s
Show

# Platform menu: GitHub has focus.
Sleep 1.5s
Enter

# Connection details: org is typed, token comes from the environment.
Sleep 1s
Type "acme-corp"
Sleep 600ms
Enter

# Check selection: turn on the 2FA check, then run.
Sleep 1.2s
Down
Sleep 300ms
Space
Sleep 800ms
Tab
Tab
Sleep 400ms
Enter

# Watch the run.
Sleep 9s

Hide
Ctrl+Q
