<picture>
  <source media="(max-width: 700px)" srcset="docs/hero-m.svg">
  <img src="docs/hero.svg" width="100%" alt="Burger Queen, une application mobile de restauration en Flutter, pour Android et iOS. Le titre est un burger dont les couches tombent une à une.">
</picture>

<p align="center">
  <a href="#lapp"><img src="docs/btn-app.svg" height="46" alt="L'app"></a>
  <a href="#la-carte"><img src="docs/btn-carte.svg" height="46" alt="La carte"></a>
  <a href="#en-cuisine"><img src="docs/btn-cuisine.svg" height="46" alt="En cuisine"></a>
  <a href="#commander"><img src="docs/btn-commander.svg" height="46" alt="Commander"></a>
  <a href="#laddition"><img src="docs/btn-addition.svg" height="46" alt="L'addition"></a>
</p>

## L'app

<picture>
  <source media="(max-width: 700px)" srcset="docs/app-m.webp">
  <img src="docs/app.webp" width="100%" alt="L'application filmée en vrai : l'écran défile du restaurant le plus proche jusqu'aux desserts, et la liste à gauche indique la section affichée.">
</picture>

**Burger Queen** reproduit l'expérience d'une application de restauration rapide : repérer le restaurant le plus proche, voir l'offre du moment, parcourir toute la carte. Un seul code source Flutter sert Android et iOS. L'animation ci-dessus montre l'application réelle, filmée depuis le code de ce dépôt.

Projet réalisé pour le module **Développement Mobile**, filière Ingénierie Informatique et Digitalisation, à l'**ENSA Khouribga**, en 2025-2026.

## La carte

<picture>
  <source media="(max-width: 700px)" srcset="docs/burgers-m.webp">
  <img src="docs/burgers.webp" width="100%" alt="Chaud devant, les burgers : Big Queen, Twins, Egg Bacon, Prince et Cheese.">
</picture>

<picture>
  <source media="(max-width: 700px)" srcset="docs/accompagnements-m.webp">
  <img src="docs/accompagnements.webp" width="100%" alt="Les accompagnements : patate douce, poutine, potatoes et frites.">
</picture>

<picture>
  <source media="(max-width: 700px)" srcset="docs/boissons-m.webp">
  <img src="docs/boissons.webp" width="100%" alt="Une petite soif ? Le classique, eau gazeuse, à l'orange et goût fraise.">
</picture>

<picture>
  <source media="(max-width: 700px)" srcset="docs/desserts-m.webp">
  <img src="docs/desserts.webp" width="100%" alt="La touche sucrée pour finir en beauté : crêpe fraise, donut, cupcake et glace Oreo.">
</picture>

## En cuisine

<picture>
  <source media="(max-width: 700px)" srcset="docs/cuisine-m.svg">
  <img src="docs/cuisine.svg" width="100%" alt="Le code se lit comme un burger. Pain du dessus : main.dart lance l'application et pose le thème rose. Salade : AppBar, le titre et les icônes. Tomate : SingleChildScrollView, un seul défilement pour tout l'écran. Steak et cheddar : home_screen.dart, les six sections. Pain du dessous : assets/images, les 19 photos de l'application.">
</picture>

<details>
<summary><b>La recette complète, widget par widget</b></summary>
<br/>

```mermaid
flowchart TB
    app["MaterialApp"] --> home["HomeScreen"] --> sc["Scaffold"]
    sc --> bar["AppBar"]
    sc --> scroll["SingleChildScrollView"] --> col["Column"]
    col --> s1["Restaurant<br/>le plus proche"]
    col --> s2["En ce moment"]
    col --> s3["Burgers<br/>ListView"]
    col --> s4["Accompagnements<br/>Row"]
    col --> s5["Boissons<br/>ListView"]
    col --> s6["Desserts<br/>GridView"]

    classDef base fill:#FCE4EC,stroke:#C2185B,color:#3A0E22
    classDef section fill:#C2185B,stroke:#7d0f3a,color:#ffffff
    class app,home,sc,scroll,col base
    class bar,s1,s2,s3,s4,s5,s6 section
```

</details>

<details>
<summary><b>Les ingrédients et leurs versions</b></summary>
<br/>

| Technologie | Utilisation |
|---|---|
| Flutter 3.41.9 | Développement mobile cross-platform |
| Dart 3.11.5 | Langage principal |
| Material Design 3 | Design system |
| VS Code | Environnement de développement |
| Mobile Device Preview | Prévisualisation mobile |
| pub.dev | Gestion des packages |

</details>

<details>
<summary><b>Le plan de travail, dossier par dossier</b></summary>
<br/>

```text
Application-mobile-de-restauration/
├── lib/
│   ├── main.dart            # thème et point d'entrée
│   └── home_screen.dart     # les sections de l'écran d'accueil
├── assets/
│   └── images/              # 19 photos JPEG, 1,67 Mo
├── docs/                    # visuels de cette page
├── test/                    # 12 tests automatisés
├── pubspec.yaml
├── LICENSE
└── README.md
```

</details>

### Les sauces

<picture>
  <source media="(max-width: 700px)" srcset="docs/palette-m.svg">
  <img src="docs/palette.svg" width="100%" alt="La palette de l'application, coulée comme des sauces : rose principal #E8759A, rose foncé #C2185B, rose clair #FCE4EC, blanc #FFFFFF, gris texte #505050.">
</picture>

À copier : `#E8759A` `#C2185B` `#FCE4EC` `#FFFFFF` `#505050`

## Commander

Il faut [Flutter](https://docs.flutter.dev/get-started/install), puis un téléphone, un émulateur ou un navigateur.

**1. Passer commande**

```bash
git clone https://github.com/amine-LabsCraft/Application-mobile-de-restauration.git
cd Application-mobile-de-restauration
```

**2. Réunir les ingrédients**

```bash
flutter pub get
```

**3. Servir chaud**

```bash
flutter run
```

Pas de téléphone sous la main ? L'application se lance aussi dans Chrome :

```bash
flutter run -d chrome
```

<details>
<summary><b>Goûter avant de servir : 12 tests automatisés</b></summary>
<br/>

```bash
flutter test
```

| Groupe | Tests | Ce qui est vérifié |
|---|:---:|---|
| La carte | 4 | Chaque burger, accompagnement, boisson et dessert s'affiche avec la bonne photo |
| L'écran | 5 | AppBar fixe, carte du restaurant, défilement horizontal des burgers, grille des desserts, défilement vertical complet |
| La robustesse | 3 | Chargement des 19 photos, aucun débordement de 360 à 768 px de large, commande et rotation sans plantage |

Contrôle visuel réalisé pendant le projet : 8 critères de la maquette validés sur 8.

</details>

## Prochains plats

<picture>
  <source media="(max-width: 700px)" srcset="docs/commandes-m.svg">
  <img src="docs/commandes.svg" width="100%" alt="Écran de commandes. En préparation : panier, connexion, API REST, géolocalisation, paiement, animations. Prêt : le plus proche, en ce moment, burgers, accompagnements, boissons, desserts.">
</picture>

<details>
<summary><b>Comment ces plats seront préparés</b></summary>
<br/>

| À venir | Piste technique |
|---|---|
| Panier | Provider, Riverpod ou Bloc |
| Connexion | Firebase Auth |
| API REST | FastAPI ou Node.js |
| Géolocalisation réelle | Package Geolocator |
| Paiement en ligne | Stripe ou CMI Maroc |
| Animations avancées | Hero Animations, AnimatedContainer |

</details>

## L'addition

<picture>
  <source media="(max-width: 700px)" srcset="docs/addition-m.svg">
  <img src="docs/addition.svg" width="100%" alt="Bon appétit ! Ticket de caisse Burger Queen. Chef : Amine Ait Ali. Poste : Data &amp; AI Engineer. Recette : Flutter et Dart. Licence : MIT. Total : offert.">
</picture>

<p align="center">
  <a href="https://github.com/amine-LabsCraft"><img src="docs/btn-github.svg" height="46" alt="GitHub d'Amine Ait Ali"></a>
  <a href="https://amine-aitali-5752.netlify.app/"><img src="docs/btn-portfolio.svg" height="46" alt="Portfolio d'Amine Ait Ali"></a>
  <a href="LICENSE"><img src="docs/btn-licence.svg" height="46" alt="Licence MIT"></a>
</p>
