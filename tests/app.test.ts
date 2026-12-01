import request from "supertest";
import app from "../src/app.js";

describe("Application API", () => {

  test("GET / should return application information", async () => {
    const response = await request(app).get("/");

    expect(response.status).toBe(200);

    expect(response.body.message)
      .toBe("DevOps Deployment Pipeline API");
  });

  test("GET /health should return healthy status", async () => {
    const response = await request(app).get("/health");

    expect(response.status).toBe(200);

    expect(response.body.status).toBe("healthy");
  });

});