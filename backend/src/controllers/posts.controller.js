const pool = require("../config/db");

const getPosts = async (req, res) => {

  try {

    const result = await pool.query(`

      SELECT

        posts.id,
        posts.user_id,
        posts.content,
        posts.project_id,
        posts.created_at,

        users.username,
        users.avatar_url,

        projects.title AS project_title

      FROM posts

      JOIN users
      ON users.id = posts.user_id

      LEFT JOIN projects
      ON projects.id = posts.project_id

      ORDER BY posts.created_at DESC
    `);

    res.json(result.rows);

  } catch (error) {

    console.error(error);

    res.status(500).json({
      error: "Error al obtener posts",
    });
  }
};

const createPost = async (req, res) => {

  try {

    const {
      user_id,
      content,
      project_id,
    } = req.body;

    const result = await pool.query(

      `
      INSERT INTO posts(
        user_id,
        content,
        project_id
      )

      VALUES($1, $2, $3)

      RETURNING *
      `,

      [
        user_id,
        content,
        project_id,
      ]
    );

    res.status(201).json(
      result.rows[0]
    );

  } catch (error) {

    console.error(error);

    res.status(500).json({
      error: "Error al crear post",
    });
  }
};

module.exports = {
  getPosts,
  createPost,
};