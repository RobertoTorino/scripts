# Python virtual environment

#### If you are running Python 3.4+, you can use the venv module:
```
python3 -m venv _python
```

#### This command creates a venv in the specified directory and copies pip into it as well.

#### Activate:
```
source _python/bin/activate
```

For Windows Powershell:
```
.\_python\Scripts\Activate.ps1
```

#### Deactivate:
```
deactivate
```

#### Install a compatible version:
```
pyenv install 3.12.x
```

#### List all available versions
```
pyenv install -l
```

#### Set it for the project:
```
pyenv install 3.12.x
```
#### Create requirements.txt:
```
pip3 freeze > requirements.txt
```

#### Install packages:
```
pip3 install -r requirements.txt
```

#### Package your Python script
Add `pyinstaller` to your requirements file.

```
pip3 install pyinstaller
```
#### Build the app
```
pyinstaller --add-data "aws.png:." --add-data "lambda.sh:." --onefile --windowed --hidden-import=PIL lambda-gui.py
```
After running the command, PyInstaller will generate a dist folder containing the standalone executable file for your script.

For debugging, run the application from the terminal instead of double-clicking the app:
```
cd dist
./lambda-gui.app/Contents/MacOS/lambda-gui
```

#### Alternative build with the spec file
```
pyinstaller lambda-gui.spec
```

#### Run server
```
python3 -m http.server 8000
```
