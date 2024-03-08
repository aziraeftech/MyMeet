# mymeet

## Python Version
3.8

## Recommended Deployment
Use Docker. Installation instructions can be found here:
- [Windows](https://docs.docker.com/desktop/install/windows-install/).
- [Linux](https://docs.docker.com/desktop/install/linux-install/)

### Quick Deployment with Docker
Pre-requisite: Docker is installed.
1. Create an `override.env` file in the base of the folder. Set the variables below to your preference (recommended for local dev in example):
```env
ENV=DEV
WEB_PORT=8000
DEBUG_PORT=3000
DB_DEBUG_PORT=5432
POSTGRES_HOST=db
POSTGRES_PORT=5432
POSTGRES_DB=django
POSTGRES_USER=postgres
POSTGRES_PASSWORD=postgres
```

2. Run `docker compose --env-file ./.env --env-file ./.env.override up` in the folder from the terminal. Any messages to STDOUT and STDERR will be displayed in the terminal.

3. Connect to system using the URL `localhost:8000`.

### Access django shell (for manage.py)
1. Run `docker ps` and find the container with a name similar to `{something}-web-1`. The something is usually the name of the base folder.
2. Run `docker exec -it {the container's name} bash`.
3. To exit the shell, run `exit`.

## Issue Template
```md
## Description
Describe the issue.

## Screenshots/Videos/Branch
Link screenshots or relevant videos of the bug here.

## Steps to Reproduce
List instruction on how to reproduce the bug.

## Expected Results
The expected behavior of the steps taken above.

## Actual Results
The actual behavior of the app.

## Browsers Affected
- [ ] Chrome
- [ ] Firefox
- [ ] Edge
- [ ] Safari
- [ ] IE

### Browser versions:
List versions of affected browser.
```

## PR Template
```md
## Proposed changes

Describe the big picture of your changes here to communicate to the maintainers why we should accept this pull request. If it fixes a bug or resolves a feature request, be sure to link to that issue.

## Types of changes

What types of changes does your code introduce to mymeet?
_Put an `x` in the boxes that apply_

- [ ] Bugfix (non-breaking change which fixes an issue)
- [ ] New feature (non-breaking change which adds functionality)
- [ ] Breaking change (fix or feature that would cause existing functionality to not work as expected)
- [ ] Documentation Update (if none of the other choices apply)

## Checklist

_Put an `x` in the boxes that apply. You can also fill these out after creating the PR. If you're unsure about any of them, don't hesitate to ask. We're here to help! This is simply a reminder of what we are going to look for before merging your code._

- [ ] Lint and unit tests pass locally with my changes (Run `black ./`. Install black with `pip install black` if not done yet.)
- [ ] I have added tests that prove my fix is effective or that my feature works
- [ ] I have added the necessary documentation (if appropriate)
- [ ] Any dependent changes have been merged and published in downstream modules

## Further comments

If this is a relatively large or complex change, kick off the discussion by explaining why you chose the solution you did and what alternatives you considered, etc...
```