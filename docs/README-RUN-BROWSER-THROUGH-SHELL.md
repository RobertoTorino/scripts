# Run Browser Through Shell

```shell
#!/bin/sh

# xdg-open - opens a file or URL in the user's preferred application
# SYNOPSIS
# xdg-open {file | URL}
# xdg-open {--help | --manual | --version}
# xdg-open opens a file or URL in the user's preferred application.
# If a URL is provided the URL will be opened in the user's preferred web browser.
# If a file is provided the file will be opened in the preferred application
# for files of that type. xdg-open supports file, ftp, http and https URLs.
# EXAMPLES
# xdg-open 'https://www.freedesktop.org/'
# Opens the freedesktop.org website in the user's default browser.
# xdg-open /tmp/foobar.png
# Opens the PNG image file /tmp/foobar.png in the user's default image viewing application.
# Also try 'man open' in terminal for alternative.

# Find an available port
#get_random_port() {
#  local port
#  while true; do
#    port=$((RANDOM % 1000 + 8000))  # Generate a random port in the range 1000-8999
#    (echo > /dev/tcp/localhost/$port) >/dev/null 2>&1 || break
#  done
#  echo $port
#}

# Start server with a random port
#port=$(get_random_port)
#php -S "localhost:$port" -t /home
#
#echo "Server started on http://localhost:$port/"

URL='https://thorium.rocks/'

# Use xdg to open the app in a web browser mode
# Check if the $BROWSER variable is set and executable:
[[ -x $BROWSER ]] && exec "$BROWSER" "$URL"
# This line checks if the $BROWSER variable is set and points to an executable file (-x checks if the file is executable).
# If it is, the script uses exec to replace itself with the specified browser, passing the URL as an argument.
# If $BROWSER is not set or not executable, try using xdg-open or gnome-open:

path=$(which xdg-open || which gnome-open) && exec "$path" "$URL"
# This line tries to find the xdg-open command and assigns its path to the variable path. If xdg-open is not found, it tries to find gnome-open.
# If either command is found, the script uses exec to replace itself with the found command, passing the URL as an argument.
# If neither $BROWSER nor xdg-open/gnome-open is available, attempt to open the URL using the "Thorium" browser:

if open -Ra "Thorium" \
--args --new-tab --no-default-browser-check --noerrdialogs --no-message-box \
--disable-desktop-notifications --allow-running-insecure-content --allow-insecure-localhost --disk-cache-size=0 "$URL";
then
echo "Info: Opening Thorium browser now."
open -na "Thorium" \
--args --new-tab --no-default-browser-check --noerrdialogs --no-message-box \
--disable-desktop-notifications --allow-running-insecure-content --allow-insecure-localhost --disk-cache-size=0 "$URL";
else
echo "Error: Thorium browser is not installed."
fi
```

```shell
#!/bin/sh

URL='https://thorium.rocks/'

[[ -x $BROWSER ]] && exec "$BROWSER" "$URL"

path=$(which xdg-open || which gnome-open) && exec "$path" "$URL"

if open -Ra "Thorium" \
--args --new-tab --no-default-browser-check --noerrdialogs --no-message-box \
--disable-desktop-notifications --allow-running-insecure-content --allow-insecure-localhost --disk-cache-size=0 "$URL";
then
echo "Info: Opening Thorium browser now."
open -na "Thorium" \
--args --new-tab --no-default-browser-check --noerrdialogs --no-message-box \
--disable-desktop-notifications --allow-running-insecure-content --allow-insecure-localhost --disk-cache-size=0 "$URL";
else
echo "Error: Thorium browser is not installed."
fi
```

