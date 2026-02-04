#!/bin/bash

# demo.sh - Automate the demonstration of Lab 1 success and failure cases

echo "--- Starting Services ---"
python3 python-http/service-a/app.py > service_a.log 2>&1 &
PID_A=$!
python3 python-http/service-b/app.py > service_b.log 2>&1 &
PID_B=$!

echo "Waiting for services to start..."
sleep 3

echo -e "
--- Success Case: Both Services Running ---"
echo "Testing Service B's call to Service A:"
curl -i "http://127.0.0.1:8081/call-echo?msg=hello"

echo -e "\n--- Logs from Service A (Success) ---"
grep "service=A" service_a.log | tail -n 1
echo "--- Logs from Service B (Success) ---"
grep "service=B" service_b.log | tail -n 1

echo -e "\n--- Failure Case: Stopping Service A ---"
kill $PID_A
echo "Service A stopped."

echo -e "\nTesting Service B when Service A is down (Expect 503):"
curl -i "http://127.0.0.1:8081/call-echo?msg=hello"

echo -e "\n--- Logs from Service B (Failure) ---"
grep "service=B" service_b.log | tail -n 1

echo -e "
--- Cleaning up ---"
kill $PID_B
rm service_a.log service_b.log
echo "Done."
