const pool = require("../config/db");

const getUser = async (
  req,
  res,
) => {

  try {

    const { id } = req.params;

    const result =
        await pool.query(

      `
      SELECT *
      FROM users
      WHERE id = $1
      `,

      [id]
    );

    res.json(
      result.rows[0]
    );

  } catch (error) {

    console.error(error);

    res.status(500).json({

      error:
          "Error al obtener usuario",
    });
  }
};

const getUserProjects = async (
  req,
  res,
) => {

  try {

    const { id } = req.params;

    const result =
        await pool.query(

      `
      SELECT *
      FROM projects
      WHERE user_id = $1
      ORDER BY created_at DESC
      `,

      [id]
    );

    res.json(
      result.rows
    );

  } catch (error) {

    console.error(error);

    res.status(500).json({

      error:
          "Error al obtener proyectos",
    });
  }
};

const updateUser = async (
  req,
  res,
) => {

  try {

    const { id } = req.params;

    const {
      bio,
      location,
      website,
    } = req.body;

    const result =
        await pool.query(

      `
      UPDATE users

      SET
        bio = $1,
        location = $2,
        website = $3

      WHERE id = $4

      RETURNING *
      `,

      [
        bio,
        location,
        website,
        id,
      ]
    );

    res.json(
      result.rows[0]
    );

  } catch (error) {

    console.error(error);

    res.status(500).json({

      error:
          "Error al actualizar usuario",
    });
  }
};

module.exports = {

  getUser,

  getUserProjects,

  updateUser,
};