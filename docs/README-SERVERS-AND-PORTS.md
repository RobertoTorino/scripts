# Servers And Ports

#### Start Go Server
```shell
#!/bin/sh

cd ~/_github/main-dashboard/source/home/go || exit

DIR="logs"
DATE=$(date +"%Y-%m-%dT%H:%M:%S")
PORT_TO_KILL=9034
PATH_TO_MAIN="main.go"

# Logs directory, if it does not exists create it.
if
  [ ! -d "$DIR" ]

then
  mkdir -p "$DIR" && chmod -R 755 "$DIR"
fi

echo "Process id's using port 9034: "
lsof -ti :$PORT_TO_KILL | tr '\n' ' '

# Check if lsof command is available
if command -v lsof >/dev/null 2>&1; then
    # Use lsof to find processes using the specified port
    pids=$(lsof -ti :$PORT_TO_KILL | tr '\n' ' ')

    if [ -n "$pids" ]; then
        # Kill the processes
        for pid in $pids; do
            kill -9 $pid
            if [ $? -eq 0 ]; then
                echo "Process with PID $pid killed successfully."
            else
                echo "Error killing process with PID $pid."
            fi
        done
    else
        echo "No processes found using port $PORT_TO_KILL."
    fi
else
    echo "lsof command not found. Please install lsof to use this script."
fi

nohup go run $PATH_TO_MAIN > logs/$DATE-go-server.log 2>&1 &
```

#### Restart PHP
```shell
#!/bin/sh

echo "stopping and restarting php server now..."
brew services restart php
```

#### Port Checkers (1)
```shell
#!/bin/sh

# Run netstat, filter for ports, process output in table
netstat -Watnlv | grep LISTEN | awk '{
"ps -o args= -p " $9 | getline procname;
blue="\033[01;34m";
clear="\033[0m";
print blue "protocol: " clear $1 blue " | address.port: " clear $4 blue " | pid: " clear $9 blue " | name: " clear procname;
}' | column -t -s "|"
```

#### Port Checkers (2)
```
# Run netstat, filter for ports, process output in table
netstat -Watnlv | grep LISTEN | awk '$4 ~ /9034/ {
"ps -o args= -p " $9 | getline procname;
blue="\033[01;34m";
clear="\033[0m";
print blue "protocol: " clear $1 blue " | address.port: " clear $4 blue " | pid: " clear $9 blue " | name: " clear procname;
}' | column -t -s "|"
```

#### Ping
```shell
ping -a 0x56b49e2e827437ab
ping localhost
ping 127.0.0.1
ping6 ::1
ping6 -a 2001:0x56b4.9e2e.8274.37ab

convert: printf "%x:%x:%x:%x:%x:%x:%x:%x" 0x56 0xb4 0x9e 0x2e 0x82 0x74 0x37 0xab
ping6 56:b4:9e:2e:82:74:37:ab
```

#### NSLookup/Dig/Grep/LSOF
```shell
#!/bin/sh

# Use the nslookup or dig command to perform a reverse DNS lookup and attempt to resolve the IP address associated with port 3000 to a hostname.
# On macOS, you can also check the /etc/hosts file to see if there's a mapping from the IP address to a hostname.
nslookup 0x56b49e2e827437ab

dig -x 0x56b49e2e827437ab

grep 0x56b49e2e827437ab /etc/hosts

sudo lsof -iTCP -sTCP:LISTEN -P

# all processes
pstree -u YourUserName

top -o +state
top -o cpu
top -o rsize
ps aux

# all process names:
ps axc | sed "s/.*:..... /\"/" | sed s/$/\"/
````

#### NetTop
```shell
nettop -m tcp
nettop -m udp
nettop -p 9034
```
