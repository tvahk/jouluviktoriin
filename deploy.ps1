# Publishes this folder to GitHub Pages. Run in PowerShell from inside the folder:
#   .\deploy.ps1            (repo name defaults to "jouluviktoriin")
#   .\deploy.ps1 my-quiz    (custom repo name)
# Needs Git (https://git-scm.com) and GitHub CLI (https://cli.github.com), then "gh auth login" once.
$ErrorActionPreference = "Stop"
$repo = if ($args.Count -gt 0) { $args[0] } else { "jouluviktoriin" }
foreach ($tool in "git", "gh") {
  if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) { Write-Host "Missing '$tool'. Install it first (see the top of this script)."; exit 1 }
}
gh auth status 2>$null | Out-Null
if ($LASTEXITCODE -ne 0) { gh auth login }
$user = gh api user --jq .login
if (-not (Test-Path ".git")) { git init -b main | Out-Null }
git add -A
git -c user.name="$user" -c user.email="$user@users.noreply.github.com" commit -m "Update quiz" 2>$null | Out-Null
$ErrorActionPreference = "Continue"
git remote get-url origin 2>$null | Out-Null
if ($LASTEXITCODE -ne 0) {
  gh repo create $repo --public --source . --remote origin --push
} else {
  git push -u origin main
}
# Turn on GitHub Pages (harmless error if it is already on)
gh api -X POST "repos/$user/$repo/pages" -f "source[branch]=main" -f "source[path]=/" 2>$null | Out-Null
Write-Host ""
Write-Host "Done. The quiz will be live in 1-2 minutes at:"
Write-Host "  https://$user.github.io/$repo/"
