# demo/mkt.tape — VHS script for the mkt dashboard demo GIF.
#
# Regenerate:  task demo      (builds ./mkt, then renders demo/mkt.gif)
#         or:  vhs demo/mkt.tape
#
# VHS drives the real binary through simulated keystrokes — no cooperation
# from mkt needed. Live data means frames vary run to run, which is fine
# for a demo. Uses your ~/.config/mkt watchlist, so populate one first.
#
# The Chart tab is a signpost; the candlestick view is `c` on a watchlist
# row. Digit 2 is Portfolio.

Output demo/mkt.gif

Set Shell "bash"
Set FontSize 13
Set Width 1280
Set Height 720
Set Padding 16
Set Framerate 24
Set Theme "tokyonight"

# Launch hidden; reveal once providers have connected and quotes land.
Hide
Type "./mkt"
Enter
Sleep 4s
Show

# Watch tab — one thematic group, then the candlestick for the selected row.
Sleep 2s
Type "]"
Sleep 1.5s
Type "c"
Sleep 4s
Escape
Sleep 400ms

# Portfolio P&L, then back to Watch, rebuild styles in place, help card.
Type "2"
Sleep 2.5s
Type "1"
Sleep 400ms
Type "T"
Sleep 1.5s
Type "?"
Sleep 2.5s
Escape
Sleep 400ms

Type "q"
Sleep 1s
