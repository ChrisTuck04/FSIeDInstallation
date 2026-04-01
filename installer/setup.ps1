Write-Host "Starting setup for Python and VS Code..."

Write-Host "Installing VS Code..."
winget install -e --id Microsoft.VisualStudioCode --scope machine --accept-source-agreements --accept-package-agreements

Write-Host "Installing Python..."
winget install -e --id Python.Python.3.11 --scope machine --accept-source-agreements --accept-package-agreements

$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine")

Write-Host "Installing Jupyter environment..."
python -m pip install --upgrade pip
python -m pip install jupyter ipykernel pytest requests

Write-Host "Installing VSCode extensions..."
& "C:\Program Files\Microsoft VS Code\bin\code.cmd" --install-extension ms-python.python --force
& "C:\Program Files\Microsoft VS Code\bin\code.cmd" --install-extension ms-toolsai.jupyter --force
& "C:\Program Files\Microsoft VS Code\bin\code.cmd" --install-extension FSI.FSIeD --force

Write-Host "Setup Complete! You can now open VS Code."
