CREATE CONSTRAINT person_id IF NOT EXISTS
FOR (p:Person) REQUIRE p.person_id IS UNIQUE;

MATCH ()-[r:FRIENDS_WITH]->()
DELETE r;

MATCH (p:Person)
DELETE p;

LOAD CSV WITH HEADERS FROM 'file:///people.csv' AS row
CREATE (:Person {
  person_id: row.person_id,
  name: row.name,
  age: toInteger(row.age),
  city: row.city,
  occupation: row.occupation,
  interests: split(row.interests, ';')
});

LOAD CSV WITH HEADERS FROM 'file:///friendships.csv' AS row
MATCH (a:Person {person_id: row.source_id})
MATCH (b:Person {person_id: row.target_id})
CREATE (a)-[:FRIENDS_WITH {
  since_year: toInteger(row.since_year),
  closeness: row.closeness
}]->(b);
