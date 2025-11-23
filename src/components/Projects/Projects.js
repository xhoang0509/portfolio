import React from "react";
import { Container, Row, Col } from "react-bootstrap";
import ProjectCard from "./ProjectCards";
import Particle from "../Particle";
import chatify from "../../Assets/Projects/chatify.png";
import blog from "../../Assets/Projects/blog.png";

function Projects() {
  return (
    <Container fluid className="project-section">
      <Particle />
      <Container>
        <h1 className="project-heading">
          My Recent <strong className="purple">Works </strong>
        </h1>
        <p style={{ color: "white" }}>
          Here are the major Shopify apps I've worked on at BSS Group.
        </p>
        <Row style={{ justifyContent: "center", paddingBottom: "10px" }}>
          <Col md={6} className="project-card">
            <ProjectCard
              imgPath={chatify}
              isBlog={false}
              title="MIDA: Session Replay & Heatmap"
              description="A Shopify app that enhances store owners' understanding of customer behavior through session replay, recording, and heatmap features. Serving 4,000+ active users, managing 7TB+ of storage with 12 billion documents in the Events collection and 12 million session records. Technologies: ReactJS, NextJS, TypeScript, Redux, Node.js (ExpressJS, KoaJS, NestJS), MongoDB, PostgreSQL, ClickHouse, RabbitMQ, Elasticsearch, Redis, Docker."
              ghLink="https://github.com/xhoang0509"
              demoLink="https://apps.shopify.com/mida-product-analytics"
            />
          </Col>

          <Col md={6} className="project-card">
            <ProjectCard
              imgPath={blog}
              isBlog={false}
              title="B2B Login Lock Hide Price BSS"
              description="A Shopify app enabling merchants to control product visibility and pricing for wholesale customers, increasing B2B signups and managing access to store content. Built features to hide prices and products from Google Search by integrating with Google API and Google Search Console. Technologies: ReactJS, NextJS, TypeScript, Shopify Polaris UI, Node.js (ExpressJS, KoaJS), MySQL (Sequelize), Shopify Liquid, GraphQL, RESTful API."
              ghLink="https://github.com/xhoang0509"
              demoLink="https://apps.shopify.com/bss-b2b-login-lock-hide-price"
            />
          </Col>
        </Row>
      </Container>
    </Container>
  );
}

export default Projects;
