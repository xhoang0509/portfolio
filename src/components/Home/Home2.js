import React from "react";
import { Container, Row, Col } from "react-bootstrap";
import Tilt from "react-parallax-tilt";

function Home2() {
  return (
    <Container fluid className="home-about-section" id="about">
      <Container>
        <Row>
          <Col md={8} className="home-about-description">
            <h1 style={{ fontSize: "2.6em" }}>
              LET ME <span className="purple"> INTRODUCE </span> MYSELF
            </h1>
            <p className="home-about-body">
              I'm a Fullstack Web Developer with{" "}
              <b className="purple">3 years of experience</b> specializing in building scalable, 
              high-performance <b className="purple">Shopify applications</b>. 
              I have successfully delivered 4 Shopify apps, serving over{" "}
              <b className="purple">4,000+ stores</b> with{" "}
              <b className="purple">7TB+ data</b>.
              <br />
              <br />
              I'm proficient in
              <i>
                <b className="purple">
                  {" "}
                  JavaScript, TypeScript, Node.js, and Golang (basic){" "}
                </b>
              </i>
              — and I excel at working across both backend and frontend stacks.
              <br />
              <br />
              My expertise includes
              <i>
                <b className="purple">
                  {" "}
                  Distributed Database Systems, Data Optimization, Microservices Architecture,{" "}
                </b>
              </i>
              and building high-volume data processing systems. I've worked extensively with{" "}
              <b className="purple">MongoDB (12B+ documents), RabbitMQ, Elasticsearch</b>, and more.
              <br />
              <br />
              I build modern web applications using
              <b className="purple"> Node.js </b> (ExpressJS, KoaJS, NestJS) and frameworks like{" "}
              <i>
                <b className="purple">React.js</b> and{" "}
                <b className="purple">Next.js</b>,
              </i>
              {" "}with expertise in <b className="purple">Redux (Toolkit & Saga)</b> and{" "}
              <b className="purple">Shopify Polaris UI</b>.
            </p>
          </Col>
          <Col md={4} className="myAvtar">
            <Tilt>
              <img 
                src="https://avatars.githubusercontent.com/u/76890260?v=4" 
                className="img-fluid" 
                alt="avatar" 
                style={{ borderRadius: "50%" }}
              />
            </Tilt>
          </Col>
        </Row>
      </Container>
    </Container>
  );
}
export default Home2;
