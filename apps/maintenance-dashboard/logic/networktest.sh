#!/bin/sh

#-C: Override Configuration URL or path (with scheme file://)
#-c: Produce computer-readable _output
#-f: <comma-separated list>: Enforce Protocol selections. Available options:
#        h1: Force-enable HTTP/1.1
#        h2: Force-enable HTTP/2
#        h3: Force-enable HTTP/3 (QUIC)
#        L4S: Force-enable L4S
#        noL4S: Force-disable L4S
#-h: Show help (this message)
#-I: Bind test to interface (e.g., en0, pdp_ip0,...)
#-k: Disable certificate validation
#-p: Use iCloud Private Relay
#-r: Connect to host or IP, overriding DNS for initial config request
#-S: Start and run server on specified port. Other specified options ignored
#-s: Run tests sequentially instead of parallel upload/download
#-v: Verbose _output

networkquality

# exit script after 2 seconds
sleep 2
kill -15 $PPID
