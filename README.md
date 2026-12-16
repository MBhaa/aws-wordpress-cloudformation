# WordPress on AWS with CloudFormation
Practice project for AWS re/Start (Mai Awad).
## Architecture
VPC with 2 public and 2 private subnets, NAT gateway, Application Load Balancer,
Auto Scaling group (2 WordPress EC2), RDS MySQL in private subnets.
## How to deploy
1. CloudShell: git pull
2. bash deploy.sh
3. Review the change set in CloudFormation, then execute it.
## Security
The database password is typed at deploy time. It is never stored in this repository.