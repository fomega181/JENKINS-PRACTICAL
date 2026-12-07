#!/bin/sh
out=$(sh dist/app.sh)

if [ "$out" = "WRONG OUTPUT" ]; then
echo "PASS"
else
echo "FAIL"
exit 1
fi
