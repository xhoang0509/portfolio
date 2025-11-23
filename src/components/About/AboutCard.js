import React from "react";
import Card from "react-bootstrap/Card";
import { ImPointRight } from "react-icons/im";

function AboutCard() {
  return (
    <Card className="quote-card-view">
      <Card.Body>
        <blockquote className="blockquote mb-0">
          <p style={{ textAlign: "justify" }}>
            Hi everyone! I'm <span className="purple">Nguyen Xuan Hoang</span>{" "}
            from <span className="purple">My Dinh, Ha Noi, Vietnam</span>.
            <br />
            I am a <span className="purple">Fullstack Web Developer</span> with{" "}
            <span className="purple">3 years of experience</span> specializing in building scalable, high-performance Shopify applications.
            <br />
            <br />
            I have successfully delivered <span className="purple">4 Shopify apps</span>, with deep expertise in system architecture, 
            data optimization, and feature customization. My work spans across frontend and backend, 
            handling large-scale databases (<span className="purple">7TB+ storage, billions of records</span>) 
            and ensuring smooth deployment in production.
            <br />
            <br />
            I graduated from <span className="purple">Hanoi University of Industry (HaUI)</span> with a 
            degree in Information Technology (GPA: 3.42/4.0).
            <br />
            <br />
            Outside of coding, I love engaging in activities that keep me
            creative and inspired:
          </p>

          <ul>
            <li className="about-activity">
              <ImPointRight /> Playing Games 🎮
            </li>
            <li className="about-activity">
              <ImPointRight /> Traveling and Exploring New Places 🌍
            </li>
            <li className="about-activity">
              <ImPointRight /> Learning New Technologies 💻
            </li>
          </ul>
        </blockquote>
      </Card.Body>
    </Card>
  );
}

export default AboutCard;
