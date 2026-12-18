# Lab 10: Security on a public repo

Video 10: Security and compliance. **Free on a public repo.** About 45 minutes.

> **Never use a real key in this lab.** Task 6 shows you how to make a fake one: random text in the right shape.

You need: a GitHub account, Git, and the .NET 10 SDK.

## Tasks

1. Make a public repo with the planted problems.
2. Turn on the dependency graph, Dependabot alerts and Dependabot security updates.
3. Merge Dependabot's pull request.
4. Turn on CodeQL default setup.
5. Fix the path traversal in a pull request.
6. Try to push a fake key, then fix the commit.
7. Add `dependabot.yml`.

## Steps

### 1. A repo with planted problems

The first commit of [OrderApp-Security-Lab](https://github.com/andikatjacobdennis/OrderApp-Security-Lab) has the
problems, before any fix. Create an **empty public** repository on GitHub (no README), for example
`my-security-lab`, then:

```powershell
git clone https://github.com/andikatjacobdennis/OrderApp-Security-Lab.git my-security-lab
cd my-security-lab
git reset --hard 6fe0c51
git remote set-url origin https://github.com/<you>/my-security-lab.git
git push -u origin main
```

Run it once on your PC:

```powershell
dotnet build OrderApp.slnx     # warning NU1903: Newtonsoft.Json 12.0.1 has a known high severity vulnerability
dotnet run --project src/OrderApp --urls http://localhost:5391
```

In a second terminal:

```powershell
(iwr "http://localhost:5391/receipts?name=1001.txt").Content            # the receipt
(iwr "http://localhost:5391/receipts?name=../appsettings.json").Content  # the app's settings file: the bug
```

### 2. Dependabot

**Settings**, **Advanced Security**. Turn on **Dependency graph**, **Dependabot alerts** and **Dependabot security
updates**. Leave **Secret Protection** and **Push protection** on: they are on by default for public repositories.

**Expected:** within a few minutes, **Security**, **Dependabot** shows one alert: *Improper Handling of Exceptional
Conditions in Newtonsoft.Json*, **High**, affected versions `< 13.0.1`.

### 3. Merge the security update

**Expected:** Dependabot opens a pull request, *Bump Newtonsoft.Json from 12.0.1 to 13.0.1*, and the **Build and
test** check passes. Merge it.

**Expected:** the alert is **Closed**, as **Fixed**.

### 4. CodeQL

**Settings**, **Advanced Security**, **CodeQL analysis**, **Set up**, **Default**, **Enable CodeQL**.

**Expected:** after a few minutes, **Security**, **Code scanning** shows 4 open alerts: *Uncontrolled data used in path
expression* (`cs/path-injection`), **High**, in `ReceiptsController.cs`.

### 5. Fix the path traversal

Make a branch. In `ReceiptsController.cs`, build the path only from a plain file name, and check that the full path
stays inside the receipts folder. Use the helper `ReceiptPath` in both endpoints. The solution is
[the fix pull request](https://github.com/andikatjacobdennis/OrderApp-Security-Lab/pull/2/files).

Test it on your PC: `1001.txt` still works, and `../appsettings.json` now returns **404**. Open a pull request.

**Expected:** the **CodeQL** check says *No new alerts in code changed by this pull request*. Merge it. A few minutes
later, the 4 alerts are **Closed** as **fixed**.

### 6. Push protection

Make a fake storage key, and put it in a settings file on a new branch:

```powershell
git switch -c save-receipts-to-storage
$b = New-Object byte[] 64; [Security.Cryptography.RandomNumberGenerator]::Fill($b)
$key = [Convert]::ToBase64String($b)      # random: it works nowhere
Set-Content src/OrderApp/appsettings.Development.json "{ `"ReceiptStorage`": `"DefaultEndpointsProtocol=https;AccountName=orderappreceipts;AccountKey=$key;EndpointSuffix=core.windows.net`" }"
git add src/OrderApp/appsettings.Development.json
git commit -m "Save receipts to Azure Storage"
git push -u origin save-receipts-to-storage
```

**Expected:** `GH013 ... GITHUB PUSH PROTECTION ... Push cannot contain secrets`, with **Azure Storage Account Access
Key** and the file and line. Nothing reached GitHub.

Fix the commit: keep only the storage address, then amend and push.

```powershell
Set-Content src/OrderApp/appsettings.Development.json '{ "ReceiptStorage": { "AccountUrl": "https://orderappreceipts.blob.core.windows.net" } }'
git add src/OrderApp/appsettings.Development.json
git commit --amend -m "Save receipts to Azure Storage: the address only, sign in with the app's identity"
git push -u origin save-receipts-to-storage
```

**Expected:** the push works. Do **not** use the "allow the secret" link in the error.

### 7. Version updates

Copy [`dependabot.yml`](https://github.com/andikatjacobdennis/OrderApp-Security-Lab/blob/main/.github/dependabot.yml)
to `.github/dependabot.yml` and push it. **Insights**, **Dependency graph**, **Dependabot** now lists `nuget` and
`github-actions`.

### Clean up

Delete the branch `save-receipts-to-storage`. Keep the repository, or delete it in **Settings**, **Danger Zone**.

## Check yourself

- The Dependabot alert closed as fixed.
- The four CodeQL alerts closed as fixed.
- `../appsettings.json` returns 404.
- The fake key never reached GitHub.

## Solutions and common problems

- **No Dependabot alert.** The dependency graph must be on. It reads `PackageReference` lines in `.csproj` files.
  Wait a few minutes, or push any change.
- **CodeQL says "no languages found" or does not start.** Check **Actions**: the *CodeQL* workflow needs Actions to be
  allowed in **Settings**, **Actions**, **General**.
- **CodeQL still shows the alerts after your fix.** The alerts close when the scan of `main` runs after the merge.
  Check that both endpoints use the checked path, not `Path.Combine(Folder, name)`.
- **The push with the fake key was not blocked.** Check that **Push protection** is on. The key must look real: 88
  characters of base64, inside a connection string with `AccountName=` and `AccountKey=`.
- **I pushed a real key by mistake.** Revoke or rotate it first, then remove it from the code and history, then check
  who used it.
