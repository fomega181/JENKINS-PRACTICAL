# Automated CI/CD Pipeline Using GitHub and Jenkins

## 1. Project Overview

This project demonstrates the implementation of an automated Continuous Integration and Continuous Deployment (CI/CD) pipeline using GitHub and Jenkins.

Whenever changes are pushed to the GitHub repository, Jenkins automatically detects the changes using Poll SCM and executes the pipeline.

The pipeline performs building, testing, deployment to a staging directory, and artifact archiving.

## 2. Objectives

- Automate the software build process.
- Integrate GitHub with Jenkins.
- Perform automated application testing.
- Deploy the application to a staging environment.
- Detect build and testing failures.
- Archive generated build artifacts.

## 3. Technologies Used

- **Git:** Version control.
- **GitHub:** Source code repository.
- **Jenkins:** CI/CD automation server.
- **Shell Scripting:** Build, test and deployment automation.
- **Docker:** Used to run Jenkins.

## 4. Project Architecture

GitHub Repository → Jenkins → Build → Test → Deploy → Artifact Archiving

Jenkins monitors the GitHub repository using Poll SCM and automatically starts the pipeline when new changes are detected.

## 5. Project Structure

```text
JENKINS-PRACTICAL/
│
├── app.sh
├── build.sh
├── test.sh
├── deploy.sh
├── Jenkinsfile
├── README.md
├── dist/
└── staging/
```

The `dist` and `staging` directories are generated during pipeline execution.

## 6. Pipeline Stages

### Stage 1: Build
Executes `build.sh`, creates the dist directory and copies the application into it.

### Stage 2: Test
Executes `test.sh` and verifies whether the application produces the expected output.

### Stage 3: Deploy
Executes `deploy.sh`, copies the tested application into the staging directory and verifies the deployed application's output.

### Stage 4: Archive Artifacts
Jenkins archives the generated files from the dist directory.

## 7. Automatic Triggering

Poll SCM is configured in Jenkins with the schedule:

`* * * * *`

This makes Jenkins check the GitHub repository every minute for changes.

When a new commit is detected, Jenkins automatically starts the pipeline.

## 8. Failure Handling

An intentional incorrect expected output was introduced during testing.

Jenkins detected the test failure, marked the build as failed and skipped the deployment stage.

After restoring the correct expected output, the pipeline executed successfully again.

This demonstrates automated failure detection and recovery.

## 9. Execution Results

The project was tested successfully with the following results:

- GitHub checkout: Successful
- Build: Successful
- Test: Passed
- Deployment: Successful
- Artifact archiving: Successful
- Automatic triggering: Verified
- Failure detection: Verified
- Recovery: Verified

## 10. Conclusion

The project successfully demonstrates a basic automated CI/CD pipeline using GitHub and Jenkins.

It reduces manual intervention in the software delivery process by automating source-code checkout, building, testing, staging deployment and artifact archiving.
