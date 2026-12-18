
# Diagramme

<!-- Diagramme entité-relation en Mermaid (rendu par GitHub). -->

```mermaid
erDiagram
    CINEMA ||--|{ SALLE : "possède"
    SALLE ||--o{ SEANCE : "accueille"
    FILM ||--o{ SEANCE : "est diffusé dans"

    CINEMA {
        int id_cinema PK
        string nom
    }

    SALLE {
        int id_salle PK
        string numero_nom
    }

    FILM {
        int id_film PK
        string titre
    }

    SEANCE {
        int id_seance PK
        datetime date_heure
        float prix
    }
```

## Cardinalités

- Un cinéma possède 1 à N salles.
- Une salle appartient à 1 seul cinéma.
- Une salle accueille 0 à N séances.
- Une séance se déroule dans 1 seule salle.
- Un film peut être diffusé dans 0 à N séances.
- Une séance diffuse 1 seul film.
- Un film peut être diffusé dans plusieurs cinémas grâce aux séances.
