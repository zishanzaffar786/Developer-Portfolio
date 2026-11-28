# API Integration Summary

## 1. What is a REST API?

A REST API allows different applications to communicate with each other over HTTP.

## 2. HTTP Status Codes

- 200 OK: The request was successful.
- 404 Not Found: The requested resource could not be found.

## 3. GitHub API

The GitHub REST API was used to retrieve public profile information.

API URL: https://api.github.com/users/zishanzaffar786

The response was saved in github_profile.json.

## 4. JSONPlaceholder API

The JSONPlaceholder API was used to retrieve sample post data.

API URL: https://jsonplaceholder.typicode.com/posts

The API returned 100 posts.

## 5. What is jq?

jq is a command-line JSON processor used to filter and extract JSON data.

### Extract GitHub profile information

```bash
cat API/github_profile.json | jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}'