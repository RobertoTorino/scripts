import tkinter as tk
from tkinter import scrolledtext
from PIL import Image, ImageTk
import subprocess
import sys
import io
import os
import logging


def resource_path(relative_path: str) -> str:
    """ Get the absolute path to the resource, works for PyInstaller. """
    try:
        # PyInstaller adds _MEIPASS attribute to sys when in bundled mode.
        base_path = sys._MEIPASS  # type: ignore[attr-defined]
    except AttributeError:
        base_path = os.path.abspath(".")

    return os.path.join(base_path, relative_path)


# Use resource_path to access your bundled files
icon_path = resource_path("aws.png")
# script_path = resource_path("lambda.sh")

# Determine if the application is a PyInstaller bundle
if getattr(sys, 'frozen', False):
    # If the application is bundled by PyInstaller
    bundle_dir = sys._MEIPASS
else:
    # If running normally (e.g., in a script or development environment)
    bundle_dir = os.path.dirname(os.path.abspath(__file__))

# Paths for resources
script_path = os.path.join(bundle_dir, 'lambda.sh')
image_path = os.path.join(bundle_dir, 'aws.png')

# Debugging: Print statements to check paths
# print("Application started.")
# print(f"Script path: {script_path}")
# print(f"Image path: {image_path}")

logging.debug("Application started.")
logging.debug(f"Script path: {script_path}")
logging.debug(f"Image path: {image_path}")

if os.path.exists(script_path):
    logging.debug("Script found, proceeding to execute.")
else:
    logging.error(f"Script not found at: {script_path}")


def start_script():
    """Run the shell script and display output in real-time."""
    process = subprocess.Popen(['sh', script_path], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)

    # Setup logging to a file
    logging.basicConfig(filename=os.path.join(bundle_dir, 'app_debug.log'), level=logging.DEBUG,
                        format='%(asctime)s %(message)s')
    logging.debug("Application started.")
    logging.debug(f"Script path: {script_path}")
    logging.debug(f"Image path: {image_path}")

    # Read output line by line
    for line in iter(process.stdout.readline, ''):
        log_output(line)
    for line in iter(process.stderr.readline, ''):
        log_output(line)

    process.stdout.close()
    process.stderr.close()
    process.wait()

    if process.returncode == 0:
        log_output("\nScript finished successfully.")
    else:
        log_output(f"\nScript finished with errors. Exit code: {process.returncode}")


def quit_script():
    root.destroy()


def show_info():
    """ Create a new window with script information. """
    info_window = tk.Toplevel(root)
    info_window.title("Script Information")
    info_window.geometry("300x200")
    info_window.resizable(False, False)

    info_label = tk.Label(info_window, text="This script:\n\n1. Removes old Lambda files.\n"
                                            "2. Assumes roles for multiple AWS profiles.\n"
                                            "3. Lists Lambda functions for analysis.", justify="left", padx=10, pady=10)
    info_label.pack()

    close_button = tk.Button(info_window, text="Close", command=info_window.destroy)
    close_button.pack(pady=10)


def log_output(message):
    """ Append a message to the text widget for displaying output. """
    text_output.insert(tk.END, message + "\n")
    text_output.yview(tk.END)  # Auto-scroll to the end


def on_enter(event):
    event.widget['background'] = 'darkred'
    event.widget['cursor'] = 'hand'


def on_leave(event):
    event.widget['background'] = 'SystemButtonFace'
    event.widget['cursor'] = ''  # Reset cursor


# Create the main window
root = tk.Tk()
root.title("Lambda List Functions")
root.geometry("700x275")  # Adjust size based on your needs
root.resizable(False, False)

# Load the small icon image
icon1 = Image.open(icon_path).resize((40, 40), Image.Resampling.LANCZOS)
icon1_photo = ImageTk.PhotoImage(icon1)

# Keep reference to prevent garbage collection
root.icon1_photo = icon1_photo

# Place the icon on the left side
icon1_label = tk.Label(root, image=icon1_photo, bg="white")  # type: ignore
icon1_label.place(x=15, y=10)

# Create buttons with no borders
start_button = tk.Button(root, text="START", command=start_script, bd=0, highlightthickness=0, relief=tk.FLAT,
                         bg="white", fg="black")
quit_button = tk.Button(root, text="QUIT", command=quit_script, bd=0, highlightthickness=0, relief=tk.FLAT, bg="white",
                        fg="black")
info_button = tk.Button(root, text="INFO", command=show_info, bd=0, highlightthickness=0, relief=tk.FLAT, bg="white",
                        fg="black")

# Bind hover events to the buttons
start_button.bind("<Enter>", on_enter)
start_button.bind("<Leave>", on_leave)
quit_button.bind("<Enter>", on_enter)
quit_button.bind("<Leave>", on_leave)
info_button.bind("<Enter>", on_enter)
info_button.bind("<Leave>", on_leave)

# Place buttons on the main window
start_button.place(relx=0.3, rely=0.1, anchor=tk.CENTER)
info_button.place(relx=0.58, rely=0.1, anchor=tk.CENTER)
quit_button.place(relx=0.85, rely=0.1, anchor=tk.CENTER)

# Create a Text widget for displaying output
text_output = scrolledtext.ScrolledText(root, wrap=tk.WORD, height=10, width=50, bg="black", fg="white")
text_output.place(x=10, y=60, width=673, height=200)


# Redirect standard output to the text widget
class OutputRedirector(io.StringIO):
    def __init__(self, text_widget):
        super().__init__()
        self.text_widget = text_widget

    def write(self, text):
        self.text_widget.insert(tk.END, text)
        self.text_widget.yview(tk.END)


sys.stdout = OutputRedirector(text_output)
sys.stderr = OutputRedirector(text_output)

# Start the Tkinter main loop
try:
    root.mainloop()
except Exception as e:
    logging.error("An error occurred:", exc_info=True)
