# Project Structure

```text
cloud_computing/
├── readme.md
└── tap-project/
    ├── backend/ <- Oleg's folder
    │   ├── Dockerfile
    │   ├── image.png
    │   ├── main.py
    │   └── readme.md 
    ├── frontend/ <- Vaibhav's folder
    │   ├── Dockerfile
    │   ├── image.png
    │   ├── index.html
    │   └── readme.md
    └── infra/
        ├── alb.tf
        ├── autoscaling.tf
        ├── compute.tf
        ├── database.tf
        ├── frontend.tf
        ├── network.tf
        ├── outputs.tf
        ├── providers.tf
        ├── readme.md
        └── variables.tf
```

We have 3 main parts of project:
1) Frontend (for interactions) 
2) Backend (for wasting resources)
3) Infrastructure (for connecting everything 1 and 2)

Endpoints for checking:
backend: http://tap-project-alb-562547086.eu-north-1.elb.amazonaws.com/api/health
frontend: http://tap-project-alb-562547086.eu-north-1.elb.amazonaws.com/

Database (DynamoDB) is already up.

What should be done?
Backend:
2 handles:
| handle | method | url-parameters | response |
| /api/tap | POST | name in query string | 200 {"status":"ok","name":"Anna","count":42} |
| /api/leaderboard | GET | - | top 5 users in format 200 {"leaderboard":[{"name":"Anna","count":42},{"name":"Oleg","count":30}]} |

/api/tap
Should increase amount of tapps for user. And load container with useles job to provoke autoscaling.

/api/leaderboard
Return 5 top tappers.

Frontend:
2 Pages:
Tap page- page with a button. After opening a page user's name should be asked. Dialog shoul apear again after reloading of a page. Name should appear on a button. After tap request to backend(/api/tap) should be called. 
Page should have a button to leaderboard page.

Leaderboard page - leaderboard with top 5 tappers. Should have a "back" button to return to tap page. Should use /api/leaderboard handle.

