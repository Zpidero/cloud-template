# Prac 4.3: ECR and ECS

## Step 1: ECR repository

Private repository with mutable tags.

![](01-ecr-create-repository.png)

![](02-ecr-repository-created.png)

## Step 2: Push the image

code executed to push image:
 
    aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin 905418221079.dkr.ecr.us-east-1.amazonaws.com
    docker build -t 905418221079.dkr.ecr.us-east-1.amazonaws.com/amsa/users-api:latest .
    docker push 905418221079.dkr.ecr.us-east-1.amazonaws.com/amsa/users-api:latest

Image pushed as `latest`.

![](03-ecr-image-pushed.png)

## Step 3: Task definition

Fargate, X86_64, 0.25 vCPU and 0.5 GB.

![](04-taskdef-infrastructure.png)

Our image on port 8000.

![](05-taskdef-container.png)

LabRole to pull the image.

![](06-taskdef-created.png)

## Step 4: Service

Public subnet, `amsa2526-svc-sg` and public IP.

![](07-service-networking.png)

Auto scaling from 1 to 5 tasks.

![](08-service-autoscaling.png)

Task running.

![](09-task-running.png)

![](10-task-networking.png)

## Step 5: Test

API docs at the public IP.

![](11-api-docs.png)

User created with `POST /users/`.

![](12-api-request.png)
