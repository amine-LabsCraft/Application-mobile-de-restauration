// Tests de l'application Burger Queen.
//
// Lancer : flutter test

import 'dart:io';
import 'dart:ui' as ui;

import 'package:burger_queen/home_screen.dart';
import 'package:burger_queen/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const _telephone = Size(390, 844);

const _sections = [
  'Mon restaurant le plus proche',
  'En ce moment',
  'Chaud devant',
  'Les accompagnements',
  'Une petite soif ?',
  'La touche sucrée pour finir en beauté',
];

void main() {
  setUpAll(_chargerRoboto);

  group('La carte', () {
    testWidgets('propose cinq burgers avec leur description et leur photo',
        (tester) async {
      await _ouvrirApp(tester);
      await _verifierListe(tester, _listeHorizontale(0), {
        'Twins': 'twins.jpg',
        'Big Queen': 'big-queen.jpg',
        'Egg Bacon': 'egg-bacon-burger.jpg',
        'Prince': 'prince.jpg',
        'Cheese': 'cheese.jpg',
      }, descriptions: {
        'Twins': 'Le burger des jumeaux qui font la paire',
        'Big Queen': 'Pour celles qui portent la couronne à la maison',
        'Egg Bacon': 'Le burger des lèves tôt',
        'Prince': 'Le préféré des futurs rois',
        'Cheese': 'Le classique pour les fans de fromage',
      });
    });

    testWidgets('propose quatre accompagnements avec leur photo',
        (tester) async {
      await _ouvrirApp(tester);
      expect(_photo(tester, 'Frites'), 'fries.jpg');
      expect(_photo(tester, 'Frites de patate douce'), 'patate-douce.jpg');
      expect(_photo(tester, 'Poutine'), 'poutine.jpg');
      expect(_photo(tester, 'Potatoes'), 'potatoes.jpg');
    });

    testWidgets('propose quatre boissons avec leur photo', (tester) async {
      await _ouvrirApp(tester);
      await _verifierListe(tester, _listeHorizontale(1), {
        'Le classique': 'classic-cola.jpg',
        'Eau gazeuse': 'sparkling.jpg',
        "A l'orange": 'orange-soda.jpg',
        'Goût fraise': 'strawberry-soda.jpg',
      });
    });

    testWidgets('propose quatre desserts avec leur photo', (tester) async {
      await _ouvrirApp(tester);
      expect(_photo(tester, 'Glace Oreo'), 'oreo-ice.jpg');
      expect(_photo(tester, 'Crêpe fraise'), 'strawberry-waffle.jpg');
      expect(_photo(tester, 'Donut'), 'donut.jpg');
      expect(_photo(tester, 'Cupcake'), 'cupcake.jpg');
    });
  });

  group("L'écran", () {
    testWidgets("garde l'AppBar rose en haut pendant le défilement",
        (tester) async {
      await _ouvrirApp(tester);
      final titre = find.widgetWithText(AppBar, 'Burger Queen');
      expect(titre, findsOneWidget);
      expect(tester.widget<AppBar>(titre).backgroundColor, kPink);
      expect(find.widgetWithIcon(AppBar, Icons.local_dining), findsOneWidget);
      expect(find.widgetWithIcon(AppBar, Icons.account_circle), findsOneWidget);

      final avant = tester.getRect(titre);
      await _allerA(tester, _sections.last);
      expect(tester.getRect(titre), avant);
    });

    testWidgets('affiche le restaurant le plus proche et le bouton Commander',
        (tester) async {
      await _ouvrirApp(tester);
      expect(find.text('Mon restaurant le plus proche').hitTestable(),
          findsOneWidget);
      expect(find.text('4 kms').hitTestable(), findsOneWidget);
      expect(find.byIcon(Icons.location_on), findsOneWidget);

      final bouton = find.ancestor(
        of: find.text('Commander'),
        matching: find.bySubtype<ElevatedButton>(),
      );
      expect(tester.widget<ElevatedButton>(bouton).enabled, isTrue);
    });

    testWidgets('fait défiler les burgers horizontalement', (tester) async {
      await _ouvrirApp(tester);
      final liste = _listeHorizontale(0);
      await tester.ensureVisible(liste);
      await tester.pumpAndSettle();
      expect(find.text('Twins').hitTestable(), findsOneWidget);
      expect(find.text('Cheese').hitTestable(), findsNothing);

      await tester.drag(liste, const Offset(-600, 0));
      await tester.pumpAndSettle();
      expect(find.text('Twins').hitTestable(), findsNothing);
      expect(find.text('Cheese').hitTestable(), findsOneWidget);
    });

    testWidgets('range les desserts dans une grille de deux colonnes',
        (tester) async {
      await _ouvrirApp(tester);
      final cartes = find.descendant(
        of: find.byType(GridView),
        matching: find.byType(Image),
      );
      expect(cartes, findsNWidgets(4));

      final places = [
        for (var i = 0; i < 4; i++) tester.getTopLeft(cartes.at(i)),
      ];
      expect(places[0].dy, places[1].dy);
      expect(places[2].dy, places[3].dy);
      expect(places[2].dy, greaterThan(places[0].dy));
      expect(places[0].dx, places[2].dx);
      expect(places[1].dx, places[3].dx);
      expect(places[1].dx, greaterThan(places[0].dx));
    });

    testWidgets('défile du restaurant aux desserts en six sections',
        (tester) async {
      await _ouvrirApp(tester);
      final hauteurs = [
        for (final titre in _sections) tester.getTopLeft(find.text(titre)).dy,
      ];
      expect(hauteurs, orderedEquals([...hauteurs]..sort()));
      expect(find.text(_sections.last).hitTestable(), findsNothing);

      await _defiler(tester, const Offset(0, -3000));
      expect(find.text('Cupcake').hitTestable(), findsOneWidget);
      expect(find.text(_sections.first).hitTestable(), findsNothing);
    });
  });

  group('La robustesse', () {
    testWidgets('charge et décode les 19 photos', (tester) async {
      await tester.runAsync(() async {
        final manifeste = await AssetManifest.loadFromAssetBundle(rootBundle);
        final photos = manifeste
            .listAssets()
            .where((chemin) => chemin.startsWith('assets/images/'))
            .toList();
        expect(photos, hasLength(19));

        for (final chemin in photos) {
          final octets = await rootBundle.load(chemin);
          final codec =
              await ui.instantiateImageCodec(octets.buffer.asUint8List());
          final image = (await codec.getNextFrame()).image;
          expect(image.width, greaterThan(0), reason: chemin);
          image.dispose();
          codec.dispose();
        }
      });
    });

    testWidgets("ne déborde sur aucune taille d'écran courante",
        (tester) async {
      const ecrans = [
        Size(360, 640),
        Size(390, 844),
        Size(412, 915),
        Size(768, 1024),
      ];
      for (final ecran in ecrans) {
        await _ouvrirApp(tester, ecran: ecran);
        for (final section in _sections) {
          await _allerA(tester, section);
          expect(tester.takeException(), isNull,
              reason: '$section, écran ${ecran.width} x ${ecran.height}');
        }
      }
    });

    testWidgets('supporte une commande et une rotation sans planter',
        (tester) async {
      await _ouvrirApp(tester);
      await tester.tap(find.text('Commander'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      tester.view.physicalSize = _telephone.flipped * 3;
      await tester.pumpAndSettle();
      await _defiler(tester, const Offset(0, -4000));
      expect(tester.takeException(), isNull);
      expect(find.text('Cupcake').hitTestable(), findsOneWidget);
    });
  });
}

/// Charge la vraie police de l'application. Celle des tests Flutter est bien
/// plus large et signalerait des débordements qui n'existent pas.
Future<void> _chargerRoboto() async {
  final dossier = Directory('${Platform.environment['FLUTTER_ROOT']}'
      '/bin/cache/artifacts/material_fonts');
  // Les majuscules de ces noms de fichiers changent selon le système.
  final fichiers = {
    for (final fichier in dossier.listSync().whereType<File>())
      fichier.uri.pathSegments.last.toLowerCase(): fichier,
  };
  final police = FontLoader('Roboto');
  for (final graisse in ['regular', 'medium', 'bold']) {
    final octets = fichiers['roboto-$graisse.ttf']!.readAsBytesSync();
    police.addFont(Future.value(ByteData.sublistView(octets)));
  }
  await police.load();
}

/// Lance l'application sur un écran de la taille donnée.
Future<void> _ouvrirApp(WidgetTester tester, {Size ecran = _telephone}) async {
  tester.view.devicePixelRatio = 3;
  tester.view.physicalSize = ecran * 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(BurgerQueenApp(key: UniqueKey()));
  await tester.pumpAndSettle();
}

Future<void> _allerA(WidgetTester tester, String texte) async {
  await tester.ensureVisible(find.text(texte));
  await tester.pumpAndSettle();
}

/// Fait glisser l'écran entier, depuis son bord gauche.
Future<void> _defiler(WidgetTester tester, Offset geste) async {
  final page = tester.getRect(find.byType(SingleChildScrollView));
  await tester.dragFrom(page.centerLeft + const Offset(4, 0), geste);
  await tester.pumpAndSettle();
}

/// Les burgers sont la première liste horizontale, les boissons la seconde.
Finder _listeHorizontale(int rang) => find
    .byWidgetPredicate(
        (w) => w is ListView && w.scrollDirection == Axis.horizontal)
    .at(rang);

/// Parcourt [liste] et vérifie chaque produit, sa photo et sa description.
Future<void> _verifierListe(
  WidgetTester tester,
  Finder liste,
  Map<String, String> photos, {
  Map<String, String> descriptions = const {},
}) async {
  await tester.ensureVisible(liste);
  await tester.pumpAndSettle();
  expect(tester.widget<ListView>(liste).semanticChildCount, photos.length);

  for (final produit in photos.entries) {
    final titre = find.text(produit.key).hitTestable();
    for (var i = 0; i < photos.length && titre.evaluate().isEmpty; i++) {
      await tester.drag(liste, const Offset(-150, 0));
      await tester.pumpAndSettle();
    }
    expect(titre, findsOneWidget);
    expect(_photo(tester, produit.key), produit.value);
    final description = descriptions[produit.key];
    if (description != null) expect(find.text(description), findsOneWidget);
  }
}

/// Nom du fichier de la photo affichée dans la même carte que [titre].
String _photo(WidgetTester tester, String titre) {
  var images = <Element>[];
  tester.element(find.text(titre)).visitAncestorElements((parent) {
    images = find
        .descendant(
          of: find.byElementPredicate((e) => identical(e, parent)),
          matching: find.byType(Image),
          skipOffstage: false,
        )
        .evaluate()
        .toList();
    return images.isEmpty;
  });
  expect(images, hasLength(1), reason: 'une seule photo pour $titre');
  final source = (images.single.widget as Image).image as AssetImage;
  return source.assetName.split('/').last;
}
