import express from "express";
import { prisma } from "./lib/prisma.js";

const app = express();

app.use(express.json());

const PORT = process.env.PORT || 4000;

app.get("/health", (req, res) => {
  res.status(200).json({ message: "Hey, I am healthy" });
});

app.post("/tasks", async (req, res) => {
  const { title, description } = req.body;

  const newTask = await prisma.task.create({
    data: {
      title,
      description,
    },
  });

  res.status(201).json({
    message: "Task created successfully",
    task: newTask,
  });
});

app.get("/tasks", async (req, res) => {
  const tasks = await prisma.task.findMany();

  res.status(200).json({
    message: "Tasks fetched successfully",
    tasks,
  });
});

app.get("/tasks/:id", async (req, res) => {
  const { id } = req.params;

  const task = await prisma.task.findUnique({
    where: {
      id,
    },
  });

  if (!task) {
    return res.status(404).json({
      message: "Task not found",
    });
  }

  res.status(200).json({
    message: "Task fetched successfully",
    task,
  });
});

app.put("/tasks/:id", async (req, res) => {
  const { id } = req.params;
  const { title, description, completed } = req.body;

  const updateTask = await prisma.task.update({
    where: {
      id,
    },
    data: {
      title,
      description,
      completed,
    },
  });

  res.status(200).json({
    message: "Task updated successfully",
    task: updateTask,
  });
});

app.delete("/tasks/:id", async (req, res) => {
  const { id } = req.params;

  const removed = await prisma.task.delete({
    where: {
      id,
    },
  });

  res.status(200).json({
    message: "Deleted successfully",
    removed,
  });
});

app.patch("/tasks/:id", async (req, res) => {
  const { id } = req.params;

  const update = await prisma.task.update({
    where: {
      id,
    },
    data: req.body,
  });
  res.status(200).json({
    message: "Task updated successfully",
    task: update,
  });
});

app.post("/categories", async (req, res) => {
  const { name } = req.body;

  const category = await prisma.category.create({
    data: {
      name,
    },
  });

  res.status(201).json({
    message: "Category created successfully",
    category,
  });
});

//Assign a category to a task
app.patch("/tasks/:id/category", async (req, res) => {
  const { id } = req.params;
  const { categoryId } = req.body;

  const updatedTask = await prisma.task.update({
    where: { id },
    data: { categoryId },
    include: { category: true },
  });

  res.status(200).json({
    message: "Task category assigned successfully",
    task: updatedTask,
  });
});

app.use((err, req, res, next) => {
  console.log(err);
  res.status(500).json({ message: "something went wrong" });
});

app.listen(PORT, () => {
  console.log(`Server is running on port number ${PORT}`);
});
