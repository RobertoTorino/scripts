# Test To Start Browser With Server Running In Go

```shell
#!/bin/sh

go run thorium.go
```

```go
package main

import (
	"fmt"
	"net/http"
	"os"
	"os/exec"
	"runtime"
	"sync"
)

var serverMutex sync.Mutex

func randomPort() (int, error) {
	for {
		port := 8000 + (rand() % 1000)
		port := 8080
		if isPortAvailable(port) {
			return port, nil
		}
	}
}

func availablePort(port int) bool {
	serverMutex.Lock()
	defer serverMutex.Unlock()

	// Dummy handler to check if the port is available
	handler := func(w http.ResponseWriter, r *http.Request) {}
	err := http.ListenAndServe(fmt.Sprintf("localhost:%d", port), http.HandlerFunc(handler))
	return err == nil
}

func startServer(w http.ResponseWriter, port int) {
	serverMutex.Lock()
	defer serverMutex.Unlock()

	// Set CORS headers
	w.Header().Set("Access-Control-Allow-Origin", "*")
	w.Header().Set("Access-Control-Allow-Methods", "GET, OPTIONS")
	w.Header().Set("Access-Control-Allow-Headers", "Origin, Content-Type")

	cmd := exec.Command("your-go-executable", fmt.Sprintf("-port=%d", port))
	err := cmd.Start()
	if err != nil {
		fmt.Println("Error starting server:", err)
		http.Error(w, fmt.Sprintf("Error starting server: %s", err), http.StatusInternalServerError)
		return
	}

	fmt.Printf("Server started on http:localhost:%d/\n", port)

	openBrowser(fmt.Sprintf("http:localhost:%d", port))
}

func openBrowser(url string) {
	var err error

	switch runtime.GOOS {
	case "linux":
		err = exec.Command("xdg-open", url).Start()
	case "windows":
		err = exec.Command("cmd", "/c", "start", url).Start()
	case "darwin":
		err = exec.Command("open", url).Start()
	default:
		fmt.Println("Unsupported operating system for automatic browser opening")
	}

	if err != nil {
		fmt.Println("Error opening URL in browser:", err)
	}
}
```

```go
package main

import (
	"fmt"
	"net/http"
)

func main() {
	http.HandleFunc("/startServer", func(w http.ResponseWriter, r *http.Request) {

		if r.Method != http.MethodGet {
			http.Error(w, "Method not allowed", http.StatusMethodNotAllowed)
			return
		}

		port, err := getRandomPort()
		if err != nil {
			http.Error(w, fmt.Sprintf("Error getting random port: %s", err), http.StatusInternalServerError)
			return
		}

		// Defer the error check and response writing
		defer func() {
			if err != nil {
				return
			}
			fmt.Fprintf(w, "Server started on http:localhost:%d/\n", port)
		}()

		startServer(w, port)
	})

	http.Handle("/", http.FileServer(http.Dir(".")))

	fmt.Println("Go server listening on port 8080...")
	err := http.ListenAndServe(":8080", nil)
	if err != nil {
		fmt.Println("Error starting Go server:", err)
	}
}

```

```go
package main

import (
	"fmt"
	"net/http"
	"os"
	"os/exec"
)

func main() {
	http.HandleFunc("/", handler)
	http.ListenAndServe(":8080", nil)
}

func handler(w http.ResponseWriter, r *http.Request) {
	if r.Method == "GET" {
		// Serve the HTML page
		http.ServeFile(w, r, "HOME.html")
	} else if r.Method == "POST" {
		// Handle button click
		err := executeScript()
		if err != nil {
			http.Error(w, fmt.Sprintf("Error: %v", err), http.StatusInternalServerError)
			return
		}
		fmt.Fprintf(w, "Script executed successfully")
	}
}

func executeScript() error {
	cmd := exec.Command("sh", "-c", fmt.Sprintf("echo %s | ./home/thorium.sh"))
	cmd.Stdout = os.Stdout
	cmd.Stderr = os.Stderr

	return cmd.Run()
}
```
