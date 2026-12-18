# 🎬 DESCRIPTION FONCTIONNELLE

---

## Ce que la base doit permettre

<!-- Décrire ce que la base doit permettre. -->

---

## Entités et règles métier

<!-- Une règle par ligne, écrite comme un gérant de cinéma la dirait. -->

### **Entités**

- **Cinéma**
- **Film**
- **Séance**
- **Salle**

### **Règles métier**

- Deux salles ne peuvent pas avoir le même nom au sein d'un même cinéma.
- Deux séances ne peuvent pas avoir lieu dans la même salle au même moment.
- Chaque cinéma possède un nom.
- Une salle possède un numéro ou un nom.
- Une séance diffuse un seul film.
- Un film peut être diffusé dans plusieurs cinémas.
- Prix superieur a 0€

---

## Hypothèses

<!-- Ce que le sujet ne dit pas et que vous avez décidé. Une hypothèse = une phrase + pourquoi. Exemple : « Une séance ne projette qu'un film : les doubles programmes sont hors sujet. » -->

- Une salle accueille une seule séance à la fois, car deux films ne peuvent pas être projetés simultanément dans la même salle.
- Un film peut être diffusé plusieurs fois dans différents cinémas, car plusieurs établissements peuvent proposer le même film.

---

## Limites connues

<!-- Ce que votre modèle ne gère pas (encore). -->

- **Un seul prix par séance :** pas de tarifs réduits.
- **On peut prendre  plus de place qu'il y en a dans la salle**
