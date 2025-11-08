use blog;

// Atualização: adicionar comentários a um post existente
db.posts.updateOne(
  { titulo: "Segundo post" },
  {
    $set: {
      comentarios: [
        {
          autor: "João",
          texto: "Muito bom o post!",
          data: new Date("2025-11-08")
        },
        {
          autor: "Maria",
          texto: "Gostei da explicação sobre schema flexível.",
          data: new Date("2025-11-08")
        }
      ]
    }
  }
);

// Consulta 1: Posts com a tag "nosql"
db.posts.find({ tags: "nosql" }).pretty();

// Consulta 2: Posts de um autor específico
db.posts.find({ autor: "Luandson Duarte" }).pretty();
