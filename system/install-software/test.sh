#!/bin/cli-help
# Script to install CF&D team software and tools.
set -e
export TERM=xterm-256color
YELLOW='\033[1;33m'
echo -e "${YELLOW}"

OPTIONS=("SKIP" "QUIT" "HOMEBREW" "AWS" "GO" "PYTHON" "OPENJDK17" "TERRAFORM" "NODE")
select_software() {
    while true; do
           PS3="Select the software to install or select option 1: SKIP or select option 2: QUIT, to exit the script: "
            # The COLUMNS environment variable sets the terminal column width.
            COLUMNS=3
        select options in "${OPTIONS[@]}"; do
            case $options in
                "HOMEBREW"|"AWS"|"GO"|"PYTHON"|"OPENJDK17"|"TERRAFORM"|"NODE")
                    echo "Install: $options"
                    install_software "$options"
                    ;;
                  "SKIP")
                      echo "Skipping installation."
                      ;;

            "QUIT")
                echo "Exiting script."
                exit 0
                ;;
                  *)
                      echo "Invalid selection. Please select a valid item or 's' to skip."
                      continue
                      ;;
              esac
              break
          done
      done
  }

install_software() {
    case $1 in
        "HOMEBREW")
          if command -v brew &> /dev/null; then
          echo "Homebrew is already installed. Using: $(brew -v)"
          else
          echo "Installing Homebrew..."
          /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    if command -v brew &> /dev/null? -eq 0; then
          echo "Homebrew installed successfully."
    else
          echo "Error: Homebrew installation failed."
    exit 1
  fi
fi
;;

        "AWS")
          if command aws --version &> /dev/null; then
          echo "AWS-CLI is already installed. Using: $(aws --version)"
          return
    else
          echo "Installing AWS-CLI..."
          # Download the file using the curl command.
          # The -o option specifies the file name that the downloaded package is written to.
          curl "https://awscli.amazonaws.com/AWSCLIV2.pkg" -o "AWSCLIV2.pkg"

          # Run the macOS installer program, specifying the downloaded .pkg file as the source.
          # Use the -pkg parameter to specify the name of the package to install, and the -target / parameter for which drive to install the package to.
          # The files are installed to /usr/local/aws-cli, a symlink is created in /usr/local/bin.
          # You must include sudo on the command to grant write permissions to those folders.
          sudo installer -pkg AWSCLIV2.pkg -target /
    if command aws --version &> /dev/null? -eq 0; then
          echo "AWS-CLI installed successfully."
          command which aws
          command aws --version
    else
          echo "Error: AWS-CLI installation failed."
    exit 1
  fi
fi
;;

        "GO")
          if command -v go &> /dev/null; then
          echo "Go is already installed. Using: $(go version)"
          else
          echo "Installing GoLang..."
          brew install go
    	          if command -v go &> /dev/null? -eq 0; then
          echo "GoLang installed successfully."
    else
          echo "Error: GoLang installation failed."
    exit 1
  fi
fi
;;

        "PYTHON")
          if command python3 --version &> /dev/null; then
          echo "Python is already installed. Using: $(python3 --version)"
          else
          echo "Installing Python..."
          brew install python
    	   if command python3 --version &> /dev/null? -eq 0; then
          echo "Python installed successfully."
    else
          echo "Error: Python installation failed."
    exit 1
  fi
fi
;;

        "OPENJDK17")
          if command java --version &> /dev/null; then
          echo "Java is already installed. Using: $(java --version)"
          else
          echo "Installing Java..."
          brew install openjdk@17
         if command java --version &> /dev/null? -eq 0; then
          echo "Java installed successfully."
    else
          echo "Error: Java installation failed."
    exit 1
  fi
fi
;;

        "TERRAFORM")
          if command terraform --version &> /dev/null; then
          echo "Terraform is already installed. Using: $(terraform --version)"
          else
          echo "Installing Terraform..."
          brew tap hashicorp/tap
          brew install hashicorp/tap/terraform
                if command terraform --version &> /dev/null? -eq 0; then
          echo "Terraform installed successfully."
    else
          echo "Error: Terraform installation failed."
    exit 1
  fi
fi
;;

        "NODE")
          if command node --version &> /dev/null; then
          echo "NODE is already installed. Using: $(node --version)"
         echo "NPM is already installed. Using: $(npm --version)"
          else
          echo "Installing Node and NPM..."
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
nvm install --lts
nvm use --lts
                if command node --version &> /dev/null? -eq 0; then
          echo "Node.js installed successfully."
    else
          echo "Error: Node.js installation failed."
    exit 1
  fi
fi
;;
    esac
}

# Main script
select_software
echo "Script completed successfully."
exit 0
