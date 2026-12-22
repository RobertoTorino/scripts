#!/bin/bash

DATE=$(date +"%Y-%m-%dT%H:%M:%S")

echo "Search date is: $DATE"
ps -Ac -o pid,comm | awk -v OFS='\t' '/[p]hp/{print $1, $2}'

# ps -ef produces a list of process id's on the computer visible to this user.
# The pipe grep filters that down for rows containing that string.
# The grep -v grep says don't match on the process itself doing the grepping.
# The pipe awk print says split the rows on default delimiter whitespace and filter to the second column which is our process id.
# The pipe xargs spins up a new process to send all those pids to kill -9, ending them all.

# kill all processes starting with php, square brackets around first letter excludes grep from the results
ps -ef | grep '[p]hp' | awk '{print $2}' | xargs -r kill -9
# or
ps -ef | grep 'php' | grep -v grep | awk '{print $2}' | xargs -r kill -9

lsof -i tcp:9034 | awk -v OFS='\t' '{print}'

HTML:
    <form id="bucketProfileForm" method="post"> <label for="bucketProfileChoice"> </label>
        <select class="customSelect" id="bucketProfileChoice" name="choice">
            <option value="01">LVK-PROD-314842100699</option>
            <option value="02">LVK-NONPROD-801408737207</option>
        </select>
        <div class="buttonContainer">
            <button class="customButton material-symbols-outlined" onclick="bucketProfiles()" type="button">
                sentiment_satisfied
            </button>
        </div>
    </form>

JAVASCRIPT:
function bucketProfiles() {
const bucketProfileChoice = document.getElementById('bucketProfileChoice').value;

console.log('Choice:', bucketProfileChoice);

if (!bucketProfileChoice) {
    console.error('bucketProfileChoice is required');
    return;
}

fetch('http://localhost:9034/buckets', {
    method: 'POST',
    headers: {
'Content-Type': 'application/x-www-form-urlencoded',
    },
    body: new URLSearchParams({
'bucketProfileChoice': bucketProfileChoice
    })
})
    .then(response => {
if (!response.ok) {
    throw new Error(`HTTP error! Status: ${response.status}`);
}
return response.text();
    })
    .then(data => {
console.log('Success:', data);
    })
    .catch(error => {
console.error('Error executing script:', error);
    });
    }

SHELL SCRIPT:
#!/bin/sh

# https://docs.commonfate.io/granted/getting-started
alias assume="source assume"
PROFILE="LVK-PROD-314842100699 LVK-NONPROD-801408737207"

# Display menu to the user
select profile in $PROFILE; do
case $profile in
LVK-PROD-314842100699|LVK-NONPROD-801408737207)

if ! assume "$profile"; then
    echo "! Operation error SSO: GetRoleCredentials, StatusCode: 403. ! Api error ForbiddenException: No access.
!Check your profiles in .aws/config. You are not authorized or not logged in to this account!"
    exit 1
fi

cd ../../../shared/output/output-buckets || exit

DATE=$(date +%Y-%m-%d-%H:%M:%S)
echo "[\"$DATE\"]" > "$profile"_scandate.json
echo "[\"$DATE\"]" > buckets_scandate.json

ID=$(aws sts get-caller-identity --query Account --output text)
ALIAS=$(aws iam list-account-aliases --query AccountAliases --output text)
echo "$ID" > "$profile"-id.json && echo "$ALIAS" > "$profile"-alias.json

break
;;
*)
echo "Invalid AWS profile. Please select a valid AWS profile."
;;
esac
done

GOLANG LOGIC
package main

import (
	"errors"
	"fmt"
	"net/http"
	"os/exec"

	"github.com/gorilla/mux"
)

// CORS middleware to handle CORS for all routes
func corsMiddleware(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Access-Control-Allow-Origin", "*")
		w.Header().Set("Access-Control-Allow-Methods", "POST, GET, OPTIONS")
		w.Header().Set("Access-Control-Allow-Headers", "Content-Type")

		// Respond to OPTIONS requests with a 200 status and no content
		if r.Method == http.MethodOptions {
			w.WriteHeader(http.StatusOK)
			return
		}

		next.ServeHTTP(w, r)
	})
}

// get profiles
func profiles(w http.ResponseWriter, r *http.Request) {
	fmt.Println("Received request at /profiles")

	if r.Method != http.MethodPost {
		http.Error(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	userChoice := r.FormValue("choice")
	command := exec.Command("sh", "-c", fmt.Sprintf("echo %s | ~/_github/CMDP/source/shared/logic/profiles.sh", userChoice))

	output, err := command.CombinedOutput()
	if err != nil {
		fmt.Printf("Error executing script: %v\n", err)
		http.Error(w, "Internal Server Error", http.StatusInternalServerError)
		return
	}

	fmt.Printf("Script output: %s\n", output)
	_, err = w.Write(output)
	if err != nil {
		fmt.Printf("Error writing response: %v\n", err)
	}
}

// get buckets
func bucketProfiles(w http.ResponseWriter, r *http.Request) {
	//fmt.Println("Received request at /buckets")
	fmt.Println("Received request at /buckets")

	if r.Method != http.MethodPost {
		http.Error(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	bucketChoice := r.FormValue("bucketProfileChoice")
	if bucketChoice == "" {
		fmt.Println("Missing bucketProfileChoice parameter")
		http.Error(w, "bucketProfileChoice parameter is required", http.StatusBadRequest)
		return
	}

	fmt.Printf("bucketProfileChoice: %s\n", bucketChoice)

	command := exec.Command("sh", "-c", fmt.Sprintf("echo %s | ~/_github/CMDP/source/shared/logic-unique/compliance/buckets.sh", bucketChoice))

	output, err := command.CombinedOutput()
	if err != nil {
		fmt.Printf("Error executing script: %v\n", err)
		http.Error(w, fmt.Sprintf("Error executing script: %v", err), http.StatusInternalServerError)
		return
	}

	fmt.Printf("Script output: %s\n", output)
	_, err = w.Write(output)
	if err != nil {
		fmt.Printf("Error writing response: %v\n", err)
	}
}

func main() {
	r := mux.NewRouter()

	// Apply CORS middleware to the router
	r.Use(corsMiddleware)

	// Register the route with the handler
	r.HandleFunc("/profiles", profiles).Methods(http.MethodPost, http.MethodOptions)

	// Register a new route for executing the get handler
	r.HandleFunc("/buckets", bucketProfiles).Methods(http.MethodPost, http.MethodOptions)

	port := 9034
	addr := fmt.Sprintf(":%d", port)

	server := &http.Server{
		Addr:    addr,
		Handler: r, // Use the mux router as the handler
	}

	// Start the server in a goroutine
	go func() {
		if err := server.ListenAndServe(); err != nil && !errors.Is(err, http.ErrServerClosed) {
			fmt.Printf("Error starting server: %v\n", err)
		}
	}()

	// Print the assigned port
	fmt.Printf("Server listening on port %s\n", server.Addr)

	// Wait for an interrupt signal to gracefully shut down the server
	select {}
}
