import React, { useState } from "react";
import { Container, Row, Col, Form, Button } from "react-bootstrap";
import Particle from "../Particle";
import { AiOutlineSend } from "react-icons/ai";
import emailjs from "@emailjs/browser";

function Contact() {
  const [formData, setFormData] = useState({
    name: "",
    email: "",
    title: "",
    message: ""
  });
  
  const [status, setStatus] = useState({
    type: "",
    message: ""
  });

  const [isSending, setIsSending] = useState(false);

  const handleChange = (e) => {
    setFormData({
      ...formData,
      [e.target.name]: e.target.value
    });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setIsSending(true);
    setStatus({ type: "", message: "" });

    try {
      // Sử dụng EmailJS để gửi email
      const result = await emailjs.send(
        'service_ruenzg8', // Bạn sẽ cần thay thế bằng Service ID từ EmailJS
        'template_c4mhpra', // Bạn sẽ cần thay thế bằng Template ID từ EmailJS
        {
          from_name: formData.name,
          from_email: formData.email,
          subject: formData.title,
          message: formData.message,
          to_email: 'xhoang0509@gmail.com'
        },
        'ucPFxoQyb9PixkuXd' // Bạn sẽ cần thay thế bằng Public Key từ EmailJS
      );

      if (result.text === 'OK') {
        setStatus({
          type: "success",
          message: "Message sent successfully! I'll get back to you soon."
        });
        setFormData({
          name: "",
          email: "",
          title: "",
          message: ""
        });
      }
    } catch (error) {
      setStatus({
        type: "error",
        message: "Failed to send message. Please try again or email me directly at xhoang0509@gmail.com"
      });
    } finally {
      setIsSending(false);
    }
  };

  return (
    <Container fluid className="contact-section">
      <Particle />
      <Container>
        <Row style={{ justifyContent: "center", padding: "10px" }}>
          <Col
            md={8}
            style={{
              justifyContent: "center",
              paddingTop: "30px",
              paddingBottom: "50px",
            }}
          >
            <h1 style={{ fontSize: "2.1em", paddingBottom: "20px", color: "white" }}>
              Get In <strong className="purple">Touch</strong>
            </h1>
            
            <div style={{ 
              background: "rgba(255, 255, 255, 0.05)",
              padding: "40px",
              borderRadius: "15px",
              border: "1px solid rgba(255, 255, 255, 0.1)"
            }}>
              <p style={{ color: "white", marginBottom: "30px", textAlign: "center" }}>
                Feel free to reach out to me! I'm always open to discussing new projects, 
                creative ideas, or opportunities to be part of your visions.
              </p>

              <Form onSubmit={handleSubmit}>
                <Row>
                  <Col md={6}>
                    <Form.Group className="mb-3" controlId="formName">
                      <Form.Label style={{ color: "white" }}>Your Name</Form.Label>
                      <Form.Control
                        type="text"
                        placeholder="Enter your name"
                        name="name"
                        value={formData.name}
                        onChange={handleChange}
                        required
                        style={{
                          background: "rgba(255, 255, 255, 0.1)",
                          border: "1px solid rgba(255, 255, 255, 0.2)",
                          color: "white",
                          padding: "12px"
                        }}
                      />
                    </Form.Group>
                  </Col>

                  <Col md={6}>
                    <Form.Group className="mb-3" controlId="formEmail">
                      <Form.Label style={{ color: "white" }}>Your Email</Form.Label>
                      <Form.Control
                        type="email"
                        placeholder="Enter your email"
                        name="email"
                        value={formData.email}
                        onChange={handleChange}
                        required
                        style={{
                          background: "rgba(255, 255, 255, 0.1)",
                          border: "1px solid rgba(255, 255, 255, 0.2)",
                          color: "white",
                          padding: "12px"
                        }}
                      />
                    </Form.Group>
                  </Col>
                </Row>

                <Form.Group className="mb-3" controlId="formTitle">
                  <Form.Label style={{ color: "white" }}>Subject</Form.Label>
                  <Form.Control
                    type="text"
                    placeholder="Enter subject"
                    name="title"
                    value={formData.title}
                    onChange={handleChange}
                    required
                    style={{
                      background: "rgba(255, 255, 255, 0.1)",
                      border: "1px solid rgba(255, 255, 255, 0.2)",
                      color: "white",
                      padding: "12px"
                    }}
                  />
                </Form.Group>

                <Form.Group className="mb-3" controlId="formMessage">
                  <Form.Label style={{ color: "white" }}>Message</Form.Label>
                  <Form.Control
                    as="textarea"
                    rows={6}
                    placeholder="Enter your message"
                    name="message"
                    value={formData.message}
                    onChange={handleChange}
                    required
                    style={{
                      background: "rgba(255, 255, 255, 0.1)",
                      border: "1px solid rgba(255, 255, 255, 0.2)",
                      color: "white",
                      padding: "12px"
                    }}
                  />
                </Form.Group>

                <Button
                  variant="primary"
                  type="submit"
                  disabled={isSending}
                  style={{
                    width: "100%",
                    padding: "12px",
                    fontSize: "1.1em",
                    marginTop: "10px"
                  }}
                >
                  {isSending ? (
                    "Sending..."
                  ) : (
                    <>
                      <AiOutlineSend /> &nbsp; Send Message
                    </>
                  )}
                </Button>

                {status.message && (
                  <div
                    style={{
                      marginTop: "20px",
                      padding: "15px",
                      borderRadius: "8px",
                      textAlign: "center",
                      background: status.type === "success" 
                        ? "rgba(40, 167, 69, 0.2)" 
                        : "rgba(220, 53, 69, 0.2)",
                      border: `1px solid ${status.type === "success" ? "#28a745" : "#dc3545"}`,
                      color: status.type === "success" ? "#28a745" : "#dc3545"
                    }}
                  >
                    {status.message}
                  </div>
                )}
              </Form>

              <div style={{ marginTop: "40px", textAlign: "center", color: "white" }}>
                <h5 className="purple">Or contact me directly:</h5>
                <p style={{ fontSize: "1.1em", marginTop: "15px" }}>
                  📧 Email: <a href="mailto:xhoang0509@gmail.com" style={{ color: "#c770f0" }}>xhoang0509@gmail.com</a>
                </p>
                <p style={{ fontSize: "1.1em" }}>
                  📍 Location: My Dinh, Ha Noi, Vietnam
                </p>
              </div>
            </div>
          </Col>
        </Row>
      </Container>
    </Container>
  );
}

export default Contact;

