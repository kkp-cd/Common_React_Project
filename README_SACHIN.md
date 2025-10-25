#Azure Artifact Feed setup

Step1:-

Add a .npmrc to your project, in the same directory as your package.json

registry=https://pkgs.dev.azure.com/Krishna-B11/_packaging/Krishna-B11/npm/registry/ 
                        
always-auth=true



Step2:-

🔐 What is $(System.AccessToken)?
- It’s a built-in variable in Azure DevOps pipelines.
- It represents a temporary OAuth token scoped to the pipeline run.
- You can use it to authenticate securely with Azure services (like Artifacts, Repos, etc.).

🛠️ How to Enable It in Your Pipeline
To make $(System.AccessToken) available to your script:
✅ Step-by-step:
- Go to your pipeline YAML or classic editor
- Click on the Agent job (usually named Job or Build)
- Scroll to Additional options
- ✅ Check the box: “Allow scripts to access the OAuth token”
This enables the $(System.AccessToken) variable for use in your script.

📦 Example Usage in Your Pipeline
- script: |
    npm install
    npm run build
    npm version 1.0.$(Build.BuildId) --no-git-tag-version
    npm publish
  env:
    NODE_AUTH_TOKEN: $(System.AccessToken)


This securely authenticates npm publish to Azure Artifacts using the pipeline’s identity.

Step3:-

✅ How to Enable OAuth Token in YAML Pipeline
🔧 Step 1: Use checkout with persistCredentials
Add this at the beginning of your job or step:
- checkout: self
  persistCredentials: true


This makes $(System.AccessToken) available to your script.

🔧 Step 2: Use the token in your script
- script: |
    npm install
    npm run build
    npm version 1.0.$(Build.BuildId) --no-git-tag-version
    npm publish
  env:
    NODE_AUTH_TOKEN: $(System.AccessToken)



🧠 Why This Works
- persistCredentials: true tells Azure DevOps to inject the OAuth token into the pipeline agent
- NODE_AUTH_TOKEN passes that token to npm for secure authentication with Azure Artifacts
- No need to manually configure .npmrc with a PAT

----------- -------

🔧 Fix: Grant Publish Permissions to Your Pipeline
✅ Step-by-step:
- Go to Azure DevOps > Artifacts > Your Feed > Feed Settings > Permissions
- Click “Add users/groups”
- Search for:
Project Build Service (Krishna-BT1)
- Assign the role:
Contributor
- or
Collaborator
This gives your pipeline permission to publish packages to the feed.

----- -----

✅ Update This Line in Your package.json
Change:
"name": "redux",

To:
"name": "@Krishna-B11/redux",

This scopes your package to match your Azure Artifacts feed. The rest of your package.json is great and doesn’t need changes.


🔐 .npmrc — Scoped Registry
@Krishna-B11:registry=https://pkgs.dev.azure.com/Krishna-B11/_packaging/Krishna-B11/npm/registry/
always-auth=true

🔐 This ensures npm uses the correct feed and accepts NODE_AUTH_TOKEN for authentication.










