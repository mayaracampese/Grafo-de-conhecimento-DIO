// Limpar banco
MATCH (n)
DETACH DELETE n;

// USERS
CREATE
(:User {name:"Ana"}),
(:User {name:"Bruno"}),
(:User {name:"Carlos"}),
(:User {name:"Daniela"}),
(:User {name:"Eduardo"}),
(:User {name:"Fernanda"}),
(:User {name:"Gustavo"}),
(:User {name:"Helena"}),
(:User {name:"Igor"}),
(:User {name:"Juliana"});

// MOVIES
CREATE
(:Movie {title:"Inception"}),
(:Movie {title:"Matrix"}),
(:Movie {title:"Interstellar"}),
(:Movie {title:"Avatar"}),
(:Movie {title:"Titanic"}),
(:Movie {title:"Gladiator"}),
(:Movie {title:"Joker"}),
(:Movie {title:"Duna"}),
(:Movie {title:"Batman"}),
(:Movie {title:"Oppenheimer"});

// SERIES
CREATE
(:Series {title:"Dark"}),
(:Series {title:"Breaking Bad"}),
(:Series {title:"The Office"}),
(:Series {title:"Stranger Things"}),
(:Series {title:"The Witcher"}),
(:Series {title:"Loki"}),
(:Series {title:"Friends"}),
(:Series {title:"House"}),
(:Series {title:"Narcos"}),
(:Series {title:"Lost"});

// ACTORS
CREATE
(:Actor {name:"Leonardo DiCaprio"}),
(:Actor {name:"Keanu Reeves"}),
(:Actor {name:"Brad Pitt"}),
(:Actor {name:"Morgan Freeman"}),
(:Actor {name:"Johnny Depp"}),
(:Actor {name:"Tom Hanks"}),
(:Actor {name:"Natalie Portman"}),
(:Actor {name:"Scarlett Johansson"}),
(:Actor {name:"Christian Bale"}),
(:Actor {name:"Robert Downey Jr."});

// DIRECTORS
CREATE
(:Director {name:"Christopher Nolan"}),
(:Director {name:"James Cameron"}),
(:Director {name:"Steven Spielberg"}),
(:Director {name:"Quentin Tarantino"}),
(:Director {name:"Martin Scorsese"}),
(:Director {name:"Ridley Scott"}),
(:Director {name:"Tim Burton"}),
(:Director {name:"David Fincher"}),
(:Director {name:"Peter Jackson"}),
(:Director {name:"Denis Villeneuve"});

// GENRES
CREATE
(:Genre {name:"Action"}),
(:Genre {name:"Drama"}),
(:Genre {name:"Sci-Fi"}),
(:Genre {name:"Comedy"}),
(:Genre {name:"Romance"}),
(:Genre {name:"Fantasy"}),
(:Genre {name:"Thriller"}),
(:Genre {name:"Horror"}),
(:Genre {name:"Adventure"}),
(:Genre {name:"Crime"});

// RELATIONSHIPS
MATCH (u:User), (m:Movie)
WHERE u.name IN ["Ana","Bruno","Carlos","Daniela","Eduardo"]
  AND m.title IN ["Inception","Matrix","Titanic","Avatar","Joker"]
CREATE (u)-[:WATCHED {rating:4}]->(m);

MATCH (a:Actor), (m:Movie)
WHERE a.name IN ["Leonardo DiCaprio","Keanu Reeves","Brad Pitt","Tom Hanks","Johnny Depp"]
  AND m.title IN ["Inception","Matrix","Titanic","Gladiator","Batman"]
CREATE (a)-[:ACTED_IN]->(m);

MATCH (d:Director), (m:Movie)
WHERE d.name IN ["Christopher Nolan","James Cameron","Steven Spielberg","Quentin Tarantino","Ridley Scott"]
  AND m.title IN ["Inception","Titanic","Avatar","Joker","Gladiator"]
CREATE (d)-[:DIRECTED]->(m);

MATCH (g:Genre), (c)
WHERE (c:Movie OR c:Series)
  AND g.name IN ["Drama","Action","Sci-Fi"]
CREATE (c)-[:IN_GENRE]->(g);
