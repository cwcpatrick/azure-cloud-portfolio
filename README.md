## Live Demo

[View the live Azure Cloud Portfolio](https://stcwcportfoliofhb27v.z20.web.core.windows.net)

![Live Azure Cloud Portfolio](docs/screenshots/live-site.png)

# Azure Cloud Portfolio

A cloud engineering portfolio hosted as a static website on Microsoft Azure. The infrastructure is provisioned with Terraform, and application updates are deployed automatically through GitHub Actions.

> Project status: Infrastructure provisioned with Terraform and website successfully deployed to Microsoft Azure.

## Project Objective

The purpose of this project is to demonstrate how a static website can be designed, provisioned, secured, deployed, and maintained using modern cloud engineering practices.

The project demonstrates:

- Static website development with HTML and CSS
- Azure Storage static website hosting
- Infrastructure as Code with Terraform
- Automated deployment with GitHub Actions
- Git feature-branch and pull-request workflows
- Cloud security, documentation, and cost management

## Architecture

```mermaid
flowchart LR
    Developer["Developer workstation"] --> GitHub["GitHub repository"]
    GitHub --> Actions["GitHub Actions"]
    Actions --> Terraform["Terraform"]
    Terraform --> Azure["Azure resource group"]
    Azure --> Storage["Azure Storage"]
    Actions --> Web["$web container"]
    Web --> Website["Portfolio website"]
```

### Deployment flow

1. A feature is developed on a Git branch.
2. The code is reviewed and merged into `main`.
3. GitHub Actions authenticates securely to Microsoft Azure.
4. Terraform creates or updates the Azure infrastructure.
5. The website files are uploaded to the `$web` container.
6. Azure Storage publishes the files through its static website endpoint.

## Azure Resources

The completed solution will contain:

| Resource | Purpose |
|---|---|
| Resource group | Provides a logical boundary for the project |
| Storage account | Stores and serves the static website |
| `$web` container | Contains the HTML, CSS, and website assets |
| GitHub Actions workflow | Automates validation and deployment |
| Terraform state storage | Maintains infrastructure deployment state |

## Repository Structure

```text
azure-cloud-portfolio/
├── .github/
│   └── workflows/
├── docs/
│   ├── architecture/
│   └── screenshots/
├── infrastructure/
│   ├── main.tf
│   ├── outputs.tf
│   ├── providers.tf
│   └── variables.tf
├── src/
│   ├── 404.html
│   ├── index.html
│   └── styles.css
├── .gitignore
├── LICENSE
└── README.md
```

## Technologies

- Microsoft Azure
- Azure Storage
- Terraform
- GitHub Actions
- Azure CLI
- Git
- HTML5
- CSS3

## Current Features

- Responsive Azure-themed design
- Semantic HTML structure
- Keyboard focus indicators
- Reduced-motion accessibility support
- Project and certification sections
- Custom 404 page
- Responsive desktop, tablet, and mobile layouts

## Run the Website Locally

Clone the repository:

```powershell
git clone https://github.com/cwcpatrick/azure-cloud-portfolio.git
```

Enter the repository:

```powershell
cd azure-cloud-portfolio
```

Open the project in Visual Studio Code:

```powershell
code .
```

Open `src/index.html` in a browser to view the website locally.

## Infrastructure Deployment

The Terraform deployment instructions will be added after the Azure infrastructure has been implemented and validated.

Planned commands:

```powershell
cd infrastructure
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

## Security Design

This project will use the following security practices:

- GitHub OpenID Connect instead of a stored Azure password
- Least-privilege Azure role assignments
- No credentials committed to source control
- Secure transfer required for the storage account
- Terraform validation before infrastructure deployment
- Separate feature branches and pull requests
- Automated deployment only from the protected `main` branch

## Validation

The completed solution will be tested by validating:

- Terraform formatting and configuration
- Azure resource creation
- Static website availability
- Custom 404 behavior
- Responsive design
- GitHub Actions deployment results
- Website updates following a merge to `main`

## Project Roadmap

- [x] Create the GitHub repository
- [x] Establish a feature-branch workflow
- [x] Build the HTML website
- [x] Add responsive CSS
- [x] Create a custom 404 page
- [x] Provision Azure Storage with Terraform
- [ ] Configure remote Terraform state
- [x] Deploy the website manually
- [ ] Configure GitHub OpenID Connect
- [ ] Create the GitHub Actions workflow
- [ ] Add automated validation
- [x] Capture deployment evidence
- [ ] Add a custom domain and HTTPS

## Cleanup

Terraform will be used to remove the project resources when they are no longer required:

```powershell
terraform destroy
```

Always review the destruction plan before confirming it.

## Author

**Chad Williams**

Cloud Architect and Azure Security Engineer specializing in Azure, AWS, cloud security, Terraform, Kubernetes, and DevOps automation.

- [GitHub](https://github.com/cwcpatrick)

## License

This project is licensed under the MIT License.