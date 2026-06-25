@echo off
REM Helper: runs firebase / flutterfire / flutter / node with the correct PATH
REM baked in, so you don't have to fix PATH in your shell.
REM Usage examples (run from this folder):
REM    .\fb.cmd firebase login
REM    .\fb.cmd flutterfire configure
REM    .\fb.cmd flutter run
set "PATH=C:\Program Files\nodejs;C:\Users\Administrator\AppData\Roaming\npm;C:\Users\Administrator\AppData\Local\Pub\Cache\bin;%PATH%"
%*
