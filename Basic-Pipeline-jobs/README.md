#  Jenkins Basics Practice

## 📸 Screenshots

### 🔹 Pipeline Execution Output
![Pipeline Output](images/pipeline-output.png)

### 🔹 Stage View
![Stage View](images/stage-view.png)

### 🔹 Parameter Input
![Parameter Input](images/param-input.png)

### 🔹 Parameter Output
![Parameter Output](images/param-output.png)

### 🔹 Environment Variable Output
![Env Output](images/env-output.png)

##  What is Jenkins?

Jenkins is an open-source automation tool used to build, test, and deploy applications automatically. It helps developers and DevOps engineers automate the software development process.

---

##  Why Jenkins is used?

* Automates repetitive tasks
* Reduces manual errors
* Enables faster delivery of applications
* Integrates with many tools (Git, Docker, Kubernetes, etc.)

---

##  What is CI (Continuous Integration)?

Continuous Integration (CI) is a process where developers frequently integrate their code into a shared repository.

###  How it works:

1. Developer pushes code to Git
2. Jenkins detects the change
3. Jenkins builds and tests the application automatically

---

##  Why CI is important?

* Early bug detection
* Faster feedback
* Improves code quality
* Reduces integration issues

---

##  What is a Pipeline?

A Jenkins pipeline is a series of steps that define how your application is built, tested, and deployed.

### Types of Pipeline:

* Declarative Pipeline (recommended)
* Scripted Pipeline

---

##  What we practiced today

###  Task 1: Basic Pipeline Execution

* Created a pipeline with multiple stages
* Executed commands:

  * `date`
  * `hostname`
  * `whoami`

---

###  Task 2: Parameterized Pipeline

* Created parameter:

  * `ENV = dev / prod`
* Used input in pipeline:

```groovy
echo "Deploying to ${params.ENV}"
```

👉 Learned:

* Parameters allow dynamic input
* Same job can be reused for multiple environments

---

###  Task 3: Environment Variables

* Defined environment variable:

```groovy
environment {
    APP_NAME = 'demo_app'
}
```

* Used in pipeline:

```groovy
echo "Deploying to ${env.APP_NAME}"
```

👉 Learned:

* `environment {}` defines global variables
* Variables can be reused across stages

---

##  Sample Pipeline Code

```groovy
pipeline {
    agent any

    environment {
        APP_NAME = 'demo_app'
    }

    parameters {
        string(name: 'ENV', defaultValue: 'dev', description: 'Environment')
    }

    stages {
        stage('Print Info') {
            steps {
                sh 'date'
                sh 'hostname'
                sh 'whoami'
            }
        }

        stage('Deploy') {
            steps {
                echo "Deploying ${env.APP_NAME} to ${params.ENV}"
            }
        }
    }
}
```

---


