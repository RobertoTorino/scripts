# JavaScript Examples

### Catch Key Press

#### Since event.keyCode is deprecated, the event.key is useful in javascript. Below is an example for getting the names of the keyboard keys pressed (using an input element). They are given as a KeyboardEvent key text property:
```javascript
function setMyKeyDownListener() {
    window.addEventListener(
        "keydown",
        function (event) {
            MyFunction(event.key)
        }
    )
}

function MyFunction(the_Key) {
    alert("Key pressed is: " + the_Key);
}
```
```html

<body onload="setMyKeyDownListener()">
<div>
    <input id="MyInputId">
</div>
</body>
</html>
```

#### If you want to access keyboard state at any point in time, you can use this code to create & maintain a set of the keys that are currently pressed:

```javascript
let keyboard = new Set();

window.addEventListener('keydown', function (e) {
    keys.add(e.key)
})
window.addEventListener('keyup', function (e) {
    keys.delete(e.key)
})

// Then you can access this information like so:

if (keyboard.size == 0) {
    console.log("no keys pressed")
}

if (keyboard.has("e")) {
    console.log("key e is pressed")
}
for (let k of keyboard.values()) {
    console.log("key " + k + " is pressed")
}
```

#### You should register an event handler on the window or any element that you want to observe keystrokes on, and use the standard key values instead of keyCode. This modified code from MDN will respond to keydown when the left, right, up, or down arrow keys are pressed:
```javascript
window.addEventListener("keydown", function (event) {
    if (event.defaultPrevented) {
        return; // Do nothing if the event was already processed
    }

    switch (event.key) {
        case "ArrowDown":
            // code for "down arrow" key press.
            break;
        case "ArrowUp":
            // code for "up arrow" key press.
            break;
        case "ArrowLeft":
            // code for "left arrow" key press.
            break;
        case "ArrowRight":
            // code for "right arrow" key press.
            break;
        default:
            return; // Quit when this doesn't handle the key event.
    }

    // Cancel the default action to avoid it being handled twice
    event.preventDefault();
}, true);
```
#### The last option dispatches the event to the listener first, then dispatches event to window.

#### Toggle Full Screen
```html

<div id="container">
    <button id="toggle">Toggle Fullscreen</button>
</div>
```
```javascript
button.addEventListener("click", function () {
    if (document.fullscreenElement) {
        if (document.exitFullscreen) {
            document.exitFullscreen();
        } else if (document.mozCancelFullScreen) {
            document.mozCancelFullScreen();
        } else if (document.webkitCancelFullScreen) {
            document.webkitCancelFullScreen();
        } else if (document.msExitFullscreen) {
            document.msExitFullscreen();
        }
    } else {
        if (!document.mozFullScreen && !document.webkitFullScreen) {
            if (container.requestFullscreen) {
                container.requestFullscreen();
            } else if (container.mozRequestFullScreen) {
                container.mozRequestFullScreen();
            } else if (container.webkitRequestFullScreen) {
                container.webkitRequestFullScreen();
            } else if (container.msRequestFullscreen) {
                container.msRequestFullscreen();
            }
        }
    }
});
```


