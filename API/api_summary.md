
# API Summary

## 1. What is a REST API?
A REST API allows applications to communicate with each other over the internet using HTTP requests.

## 2. HTTP Status Codes
- **200 OK:** The request was successful.
- **404 Not Found:** The requested resource could not be found.

## 3. GitHub API
The GitHub API provides information about GitHub users, repositories, and followers.

Command used:
```bash
jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' API/github_profile.json
```

## 4. JSONPlaceholder API
JSONPlaceholder is a free fake REST API used for testing.

Command used:
```bash
jq length API/sample_posts.json
```

Output: 100 posts.
