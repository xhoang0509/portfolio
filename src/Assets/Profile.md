# Nguyen Xuan Hoang
## FULLSTACK DEVELOPER

**Date of Birth:** 05/09/2001  
**Gender:** Male  
**Phone:** 0857812113  
**Email:** xhoang0509@gmail.com  
**Website:** [github.com/xhoang0509](https://github.com/xhoang0509)  
**Address:** My Dinh, Ha Noi, Viet Nam

---

## INTRODUCTION

I am a Fullstack Web Developer with 3 years of experience specializing in building scalable, high-performance Shopify applications. I have successfully delivered 4 Shopify apps, with deep expertise in system architecture, data optimization, and feature customization. My work spans across frontend and backend, handling large-scale databases (7TB+ storage, billions of records) and ensuring smooth deployment in production. I aim to advance to a Senior Software Engineer role within the next 3–5 years, continuing to solve complex technical challenges and deliver high-quality solutions.

---

## EDUCATION

**Hanoi University of Industry (HaUI)**  
*08/2019 - 06/2023*

- **Major:** Information Technology
- **Degree Classification:** Very Good (3.42 GPA)
- **Achievement:** 6th semester scholarship (3.94/4.0)

---

## WORK EXPERIENCE

### Fullstack Developer
**BSS Group** | *10/2022 - 10/2025*

App Lead for MIDA Record Replay, Heatmap, serving 4,000+ Shopify stores with 7TB+ data (12B+ events, 12M+ sessions). Built distributed MongoDB, solved performance bottlenecks, implemented RabbitMQ microservices, and deployed Elasticsearch for fast data querying.

### Intern Frontend Developer
**FPT Software** | *06/2022 - 08/2022*

Completed an intensive frontend development training program covering HTML, CSS, and JavaScript, building responsive web interfaces and strengthening core web development fundamentals.

---

## TECHNICAL SKILLS

### Programming Languages
JavaScript, TypeScript, Golang (basic)

### Frontend
ReactJS, NextJS, Vite, Redux (Toolkit, Saga), Shopify Polaris UI, SSE, Web Workers, Shopify Liquid, HTML/CSS

### Backend
Node.js (ExpressJS, KoaJS, NestJS)

### Databases
MongoDB (Mongoose, Node Driver, Indexing, Aggregation), MySQL (Sequelize), PostgreSQL, ClickHouse

### Search & Messaging
Elasticsearch, RabbitMQ (Message Queues), Job Scheduling

### System Architecture
Distributed Database Systems, Data Compression/Decompression, High-Volume Data Optimization (7TB+ storage, 12B+ documents, 12M+ session records)

### Deployment & DevOps
Docker, PM2 Cluster, Nginx, Linux, Jenkins

### Version Control
Git, Gitlab, Bitbucket

### Other
GraphQL, RESTful API, Monorepo (pnpm), Webpack

---

## PROJECTS

### MIDA: Session Replay & Heatmap
*10/2022 - Current*

**Links:** [Shopify App Store](https://apps.shopify.com/mida-product-analytics) | [Website](https://mida.so)  
**Role:** App Lead (from 10/2024), formerly Fullstack Developer  
**Team Size:** 4–5 members (3 Developers, 1 Tester, 1 BA, 1 Product)

#### Overview
MIDA is a Shopify app that enhances store owners' understanding of customer behavior through session replay, recording, and heatmap features. The system serves over 4,000 active users, managing 7TB+ of storage, with 12 billion documents in the Events collection and 12 million session records.

#### Key Responsibilities & Achievements
- Led the app's go-live process, performed code reviews, monitored logs, and ensured server stability
- Solved major performance issues in heatmap data querying by designing a scheduled data build system and querying from optimized pre-built databases
- Architected and optimized a distributed MongoDB system, including data backup across multiple databases, compression before storage, and decompression on the client side
- Implemented RabbitMQ for microservice task separation, moving from a single queue per user to multiple specialized queues for database operations
- Customized RRWeb Record/Replay (open-source) to fit business requirements, integrated it into a monorepo using pnpm packages
- Designed and optimized data aggregation pipelines, indexes, and queries to minimize CPU/RAM usage
- Planned migration of the Events collection to ClickHouse for better analytical performance
- Deployed search services using Elasticsearch and asynchronous processing with RabbitMQ
- Maintained production stability with PM2 Cluster load balancing, Docker deployment, and Nginx configuration

#### Technologies
- **Frontend:** ReactJS, NextJS, Vite, JavaScript, TypeScript, Redux (Toolkit & Saga), SSE, Web Workers, Shopify Polaris UI
- **Backend:** ExpressJS, KoaJS, NestJS
- **Database:** MongoDB (Mongoose, Node Driver), MySQL (Sequelize), PostgreSQL, ClickHouse
- **Infrastructure:** Redis caching, RabbitMQ, Docker, PM2, Linux, Nginx

---

### B2B Login Lock Hide Price BSS
*10/2022 - 04/2024*

**Link:** [Shopify App Store](https://apps.shopify.com/bss-b2b-login-lock-hide-price)  
**Role:** Fullstack Developer  
**Team Size:** 10–12 members (5 Developers, 2 Testers, 1 BA, 1 Product Lead, 1 Developer Lead)

#### Overview
A Shopify app enabling merchants to control product visibility and pricing for wholesale customers, increasing B2B signups and managing access to store content.

#### Key Responsibilities & Achievements
- Developed features to hide prices and products from Google Search by integrating with Google API and Google Search Console, automating login and sitemap deletion via WebDriver
- Built and optimized store-side features using Shopify Liquid, dynamically controlling content visibility based on user authentication
- Implemented secure data handling between backend and Shopify themes, improving response times and reliability
- Collaborated with cross-functional teams to deliver new features, fix critical bugs, and optimize performance for thousands of active B2B stores

#### Technologies
- **Frontend:** ReactJS, NextJS, TypeScript, Shopify Polaris UI
- **Backend:** Node.js (ExpressJS, KoaJS)
- **Database:** MySQL (Sequelize, Migrations)
- **Others:** Shopify Liquid, GraphQL, RESTful API, Nginx, PM2, Docker

---

*Last Updated: November 2024*