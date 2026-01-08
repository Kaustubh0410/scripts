#!/bin/bash

###################################################
#                                                 #
# Author:Kaustubh                                 #
#                                                 #
# Date:8/1/2026                                   #
#                                                 #
# Version:V1                                      #
#                                                 #
# This script tracks the use of aws resources     #
#                                                 #
###################################################

# AWS S3
# AWS Ec2
# AWS Lambda
# AWS IAM User

set -x
set -e
set -o pipefail

# List S3 buckets
  echo "Print list of S3 buckets"
  aws s3 ls > ResourceTracker

# List Ec2-Instances
  echo "Print list of Ec2 instances"
  aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId' >ResourceTracker

# List Lambda Funtion
  echo "Print list of Lambda Functions"
  aws lambda list-functions  

# List AWS IAM Users
  echo "print list of IAM Users"
  aws iam list-users >>ResourceTracker  
