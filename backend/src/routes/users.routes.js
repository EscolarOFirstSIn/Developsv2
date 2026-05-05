const express = require("express");

const router = express.Router();

const {

  getUser,

  getUserProjects,

  updateUser,

} = require(
  "../controllers/users.controller"
);

router.get("/:id", getUser);

router.get(
  "/:id/projects",
  getUserProjects,
);

router.put("/:id", updateUser);

module.exports = router;