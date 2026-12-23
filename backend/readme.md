Backend dev should update container and push to ECR repo

build localy:
docker build --platform linux/amd64 -t tap-backend:local . 

check if has access:
aws ecr get-login-password --region eu-north-1 \                                             
  | docker login --username AWS --password-stdin 826012020208.dkr.ecr.eu-north-1.amazonaws.com

add tag <tap-backend>
docker tag tap-backend:local 826012020208.dkr.ecr.eu-north-1.amazonaws.com/tap-backend:latest

push to repository:
docker push 826012020208.dkr.ecr.eu-north-1.amazonaws.com/tap-backend:latest


after pushong new image go to Amazom Elastic Container Service and update container.
![alt text](image.png)
it will take 1-2 minutes. previus version wil be deleted automatically.