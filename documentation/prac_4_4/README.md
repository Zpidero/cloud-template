# Prac 4.4: RDS

## Step 1: Create the RDS database

PostgreSQL, Full configuration, Free tier template and Single-AZ.

![](01-rds-engine-template.png)

Version 18.1-R1, user `postgres` and a self-managed password.

![](02-rds-settings.png)

db.t3.micro, 20 GiB of gp2 storage and `amsa2526-vpc`.

![](03-rds-instance-storage.png)

`amsa2526-dbsubnetgroup`, no public access, `amsa2526-DBSecurityGroup` and us-east-1a.

![](04-rds-connectivity.png)

Standard monitoring, Enhanced Monitoring off.

![](05-rds-monitoring.png)

Database available, with its endpoint.

![](06-rds-available.png)

### Why I chose each option

- **Full configuration:** Easy create would use the default VPC and security group, where ECS couldn't reach the database.
- **Free tier template:** it's the cheapest one and already limits the database to small instances.
- **gp2 and 20 GiB:** the minimum storage, so I use as few resources as possible.
- **No public access:** only the API needs to talk to the database, so it has no public IP and can only be reached from inside the VPC.
- **Standard monitoring, no Enhanced Monitoring and no RDS Proxy:** the free option is enough. The others have an extra cost.
- **No initial database name:** I use the `postgres` database that PostgreSQL creates by default.

## Step 2: Edit the task definition

New revision `users-api:2` with the variables to connect to RDS (password hidden).

![](07-taskdef-env-vars.png)

## Step 3: Redeploy the ECS service

Service updated to revision 2.

![](08-service-update.png)

The new task runs and the old one stops.

![](09-new-task-running.png)

The API now uses PostgreSQL.

![](10-logs-postgresql.png)

## Step 4: Test

User created with `POST /users/`.

![](11-api-post.png)

After stopping the task, the new task (new IP) still returns the user, because it's stored in RDS.

![](12-api-get-after-restart.png)
