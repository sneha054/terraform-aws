# Flask + Express App Deployment with Terraform on AWS

This project demonstrates deploying a Flask backend and an Express frontend on AWS using Terraform, Docker, and ECR (Elastic Container Registry). The project structure is as follows:

```
terraform-deploy/
├── backend/
│   ├── app.py
│   ├── Dockerfile
├── frontend/
│   ├── server.js
│   ├── Dockerfile
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── ec2.tf
│   ├── ecr.tf
│   ├── provider.tf
├── README.md
```

---

## Prerequisites

- AWS CLI configured (`aws configure`)
- Terraform installed
- Docker installed and running
- AWS account with permission to create EC2, IAM, and ECR resources

---

## Step-by-Step Instructions

### 1. Clone the Repository

```bash
git clone <your_repo_url>
cd terraform-deploy
```

### 2. Build Docker Images

```bash
cd backend
docker build -t flask-backend .

cd ../frontend
docker build -t express-frontend .
```

### 3. Authenticate Docker to ECR

```bash
aws ecr get-login-password --region <your-region> | docker login --username AWS --password-stdin <your_aws_account_id>.dkr.ecr.<your-region>.amazonaws.com
```

### 4. Tag and Push Docker Images to ECR

```bash
docker tag flask-backend <your_flask_image>
docker push <your_flask_image>

docker tag express-frontend <your_express_image>
docker push <your_express_image>
```

### 5. Deploy with Terraform

```bash
cd terraform
terraform init
terraform apply
```

### 6. Connect to EC2 and Run Containers

SSH into the EC2 instance (public IP is shown in Terraform output):

```bash
ssh -i <your-key.pem> ec2-user@<your-ec2-public-ip>
```

Then run:

```bash
docker run -d -p 5000:5000 <your_flask_image>
docker run -d -p 3000:3000 <your_express_image>
```

---

## Output

- Flask API accessible at: `http://<ec2-ip>:5000`
- Express frontend accessible at: `http://<ec2-ip>:3000`

---

