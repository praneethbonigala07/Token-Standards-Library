@echo off
:: IMMEDIATE REACT SERVER - NO DELAYS
cd /d "c:\Users\Sajida\Desktop\New Project\frontend"
set NODE_OPTIONS=--max-old-space-size=4096
set FAST_REFRESH=false
set GENERATE_SOURCEMAP=false
start "" "http://localhost:3000"
npm start
