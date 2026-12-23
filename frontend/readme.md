Frontend dev should update container and push to ECR repo

build localy:
docker build --platform linux/amd64 -t tap-frontend:local . 

check if has access:
aws ecr get-login-password --region eu-north-1 \                                             
  | docker login --username AWS --password-stdin 826012020208.dkr.ecr.eu-north-1.amazonaws.com

add tag <tap-frontend>
docker tag tap-frontend:local 826012020208.dkr.ecr.eu-north-1.amazonaws.com/tap-frontend:latest

push to repository:
docker push 826012020208.dkr.ecr.eu-north-1.amazonaws.com/tap-frontend:latest

after pushong new image go to Amazom Elastic Container Service and update container.
![alt text](image.png)
it will take 1-2 minutes. previus version wil be deleted automatically.