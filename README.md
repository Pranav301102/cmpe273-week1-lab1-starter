# CMPE 273 – Week 1 Lab 1: Your First Distributed System (Starter)

This starter provides two implementation tracks:
- `python-http/` (Flask + requests)
- `go-http/` (net/http)

Pick **one** track for Week 1.

## Lab Goal
Build **two services** that communicate over the network:
- **Service A** (port 8080): `/health`, `/echo?msg=...`
- **Service B** (port 8081): `/health`, `/call-echo?msg=...` calls Service A

Minimum requirements:
- Two independent processes
- HTTP (or gRPC if you choose stretch)
- Basic logging per request (service name, endpoint, status, latency)
- Timeout handling in Service B
- Demonstrate independent failure (stop A; B returns 503 and logs error)

## How to Run Locally

### Prerequisites
- Python 3.9+
- `pip`

### Setup
1. Install dependencies for both services:
   ```bash
   python3 -m pip install -r python-http/service-a/requirements.txt
   python3 -m pip install -r python-http/service-b/requirements.txt
   ```

### Running Services
Open two separate terminals:

**Terminal 1 (Service A):**
```bash
python3 python-http/service-a/app.py
```

**Terminal 2 (Service B):**
```bash
python3 python-http/service-b/app.py
```

### Automated Demo
Alternatively, you can run the provided `demo.sh` script which automates the success and failure testing:
```bash
chmod +x demo.sh
./demo.sh
```

## Success + Failure Proof

### Screenshot
![Demo Output](image.png)

### Success Case (Both Up)
```bash
$ curl -i "http://127.0.0.1:8081/call-echo?msg=hello"
HTTP/1.1 200 OK
Content-Type: application/json
...
{"service_a":{"echo":"hello"},"service_b":"ok"}

# Logs
service=A endpoint=/echo status=ok latency_ms=0
service=B endpoint=/call-echo status=ok latency_ms=2
```

### Failure Case (Service A Stopped)
```bash
$ curl -i "http://127.0.0.1:8081/call-echo?msg=hello"
HTTP/1.1 503 SERVICE UNAVAILABLE
Content-Type: application/json
...
{"error":"HTTPConnectionPool(host='127.0.0.1', port=8080): ... Connection refused ...","service_a":"unavailable","service_b":"ok"}

# Logs
service=B endpoint=/call-echo status=error error="... Connection refused ..." latency_ms=1
```

## What makes this distributed?
This system is distributed because it consists of multiple independent components (Service A and Service B) that run as separate processes and communicate exclusively over a network protocol (HTTP). These services do not share memory or state directly; they interact through defined interfaces. The system demonstrates key distributed concepts such as partial failure and network latency, where Service B must handle the unavailability or timeout of Service A gracefully, reflecting the reality that components in a distributed system can fail independently.
