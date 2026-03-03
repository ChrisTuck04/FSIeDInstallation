Write-Host "Starting setup for Python and VS Code..."

Write-Host "Installing VS Code..."
winget install -e --id Microsoft.VisualStudioCode --scope user

Write-Host "Installing Python..."
winget install -e --id Python.Python.3.11 --scope user

$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Write-Host "Installing Jupyter environment..."
python -m pip install --upgrade pip --user
python -m pip install jupyter ipykernel --user

Write-Host "Installing VSCode extensions..."
& "C:\Users\$env:USERNAME\AppData\Local\Programs\Microsoft VS Code\bin\code.cmd" --install-extension ms-python.python --force
& "C:\Users\$env:USERNAME\AppData\Local\Programs\Microsoft VS Code\bin\code.cmd" --install-extension ms-toolsai.jupyter --force
& "C:\Users\$env:USERNAME\AppData\Local\Programs\Microsoft VS Code\bin\code.cmd" --install-extension FSI.FSIeD --force

Write-Host "Setup Complete! You can now open VS Code."
