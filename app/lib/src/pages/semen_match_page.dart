import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class _CatalogBubble {
  final String id;
  final String label;
  final String sublabel;
  final String catalogFile;
  final String thumb;
  final List<Color> ringColors;

  const _CatalogBubble({
    required this.id,
    required this.label,
    required this.sublabel,
    required this.catalogFile,
    required this.thumb,
    required this.ringColors,
  });
}

class _SemenProduct {
  final String id;
  final String catalogId;
  final String catalogName;
  final String name;
  final String breed;
  final String? priceCov;
  final String? priceSx;
  final bool soldOut;
  final String sire;
  final String dam;
  final String ranch;
  final String image;

  const _SemenProduct({
    required this.id,
    required this.catalogId,
    required this.catalogName,
    required this.name,
    required this.breed,
    this.priceCov,
    this.priceSx,
    this.soldOut = false,
    required this.sire,
    required this.dam,
    required this.ranch,
    required this.image,
  });
}

const List<_CatalogBubble> _kCatalogBubbles = [
  _CatalogBubble(
    id: 'dos-senores-col',
    label: 'Dos Señores COL',
    sublabel: '20 toros',
    catalogFile: 'CATALOGO DE SEMEN DOS SEÑORES COL.pdf.pdf',
    thumb: 'assets/catalogs/dos-senores-col/page-01.jpg',
    ringColors: [Color(0xFFF59E0B), Color(0xFFE31B23), Color(0xFF1D4ED8)],
  ),
  _CatalogBubble(
    id: 'dos-senores-2',
    label: 'Dos Señores (2)',
    sublabel: '25 toros',
    catalogFile: 'CATALOGO DE SEMEN DOS SEÑORES (2).pdf',
    thumb: 'assets/catalogs/dos-senores-2/page-01.jpg',
    ringColors: [Color(0xFFE31B23), Color(0xFF1F1F1F)],
  ),
  _CatalogBubble(
    id: 'all',
    label: 'Todos',
    sublabel: '45 lotes',
    catalogFile: 'Todos los catálogos',
    thumb: 'assets/catalogs/dos-senores-2/page-02.jpg',
    ringColors: [Color(0xFFE31B23), Color(0xFF9B0D14)],
  ),
  _CatalogBubble(
    id: 'brahman-rojo',
    label: 'Brahman Rojo',
    sublabel: '40 toros',
    catalogFile: 'Filtro: Brahman Rojo',
    thumb: 'assets/catalogs/dos-senores-2/page-03.jpg',
    ringColors: [Color(0xFFB91C1C), Color(0xFF7F1D1D)],
  ),
  _CatalogBubble(
    id: 'brahman-negro',
    label: 'Brahman Negro',
    sublabel: '3 toros',
    catalogFile: 'Filtro: Brahman Negro',
    thumb: 'assets/catalogs/dos-senores-2/page-21.jpg',
    ringColors: [Color(0xFF262626), Color(0xFF525252)],
  ),
  _CatalogBubble(
    id: 'gyr-guzerat',
    label: 'Gyr & Guzerat',
    sublabel: '2 toros',
    catalogFile: 'Filtro: Gyr y Guzerat',
    thumb: 'assets/catalogs/dos-senores-2/page-24.jpg',
    ringColors: [Color(0xFF0F766E), Color(0xFF115E59)],
  ),
];

const List<_SemenProduct> _kProducts = [
  // DOS SEÑORES COL (20)
  _SemenProduct(id: 'col-01', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'APOLO 078/21', breed: 'Brahman Rojo', priceCov: '\$1,500 MXN COV', sire: 'RD VENDAVAL 304/73 T.E.', dam: 'PROGRESO PRINCESA (018/47)', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-01.jpg'),
  _SemenProduct(id: 'col-02', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'RAEGAN 627/9', breed: 'Brahman Rojo', priceCov: '\$1,500 MXN COV', sire: 'RD VENDAVAL 304/73 T.E.', dam: 'MERCAGAN SARA 461/5 T.E.', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-02.jpg'),
  _SemenProduct(id: 'col-03', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'PODEROSO 423/7', breed: 'Brahman Rojo', priceCov: '\$1,500 MXN COV', sire: 'RD VENDAVAL 304/73 T.E.', dam: 'MERCAGAN SARA 461/5 T.E.', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-03.jpg'),
  _SemenProduct(id: 'col-04', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'TRUENO 972/8', breed: 'Brahman Rojo', priceCov: '\$5,000 MXN COV', sire: 'LUSITANIA MR MILLONARIO 1562/14', dam: 'MT MILLONARIO ELENA T.E. 111/6', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-04.jpg'),
  _SemenProduct(id: 'col-05', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'SMOKIN DANTE 1133/20', breed: 'Brahman Rojo', priceCov: '\$2,000 MXN COV', sire: 'TJF MR. SMOKIN GUN 109/7', dam: 'HK MISS GAROTA VISA 996', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-05.jpg'),
  _SemenProduct(id: 'col-06', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'MONARCA 650/44', breed: 'Brahman Rojo', priceCov: '\$1,200 MXN COV', sire: 'MONTERREY TANQUE TRUENO T.E. 972/8', dam: 'MONTERREY JOSEFA 258/6', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-06.jpg'),
  _SemenProduct(id: 'col-07', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'PEGASO 491/56', breed: 'Brahman Rojo', priceCov: '\$1,200 MXN COV', sire: 'LUSITANIA MR MILLONARIO 1562/14', dam: 'RG AGROVEL ENRRIQUETA T.E. 073/4', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-07.jpg'),
  _SemenProduct(id: 'col-08', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'BENDECIDO 359/7', breed: 'Brahman Rojo', priceCov: '\$1,500 MXN COV', sire: 'AGROVEL VERNON MILLONARIO T.E. 381/75', dam: 'EL CANEY PALMAR MELODIA 174/4', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-08.jpg'),
  _SemenProduct(id: 'col-09', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'CAPITAN 259/0', breed: 'Brahman Rojo', priceCov: '\$1,500 MXN COV', sire: 'RD VENDAVAL 304/73 T.E.', dam: 'ANA LUZ MILAGROS T.E. 044/8', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-09.jpg'),
  _SemenProduct(id: 'col-10', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'TANQUE 1562/14', breed: 'Brahman Rojo', priceCov: '\$2,000 MXN COV', sire: 'LUSITANIA MR MAXMILLION 513/29', dam: 'LUSITANIA 859 (859/N9)', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-10.jpg'),
  _SemenProduct(id: 'col-11', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'TITO 367/1', breed: 'Brahman Rojo', priceCov: '\$1,500 MXN COV', sire: 'RD VENDAVAL 304/73 T.E.', dam: 'ANA LUZ VICTORIA T.E. 094/9', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-11.jpg'),
  _SemenProduct(id: 'col-12', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'AMOROSO 004/12', breed: 'Brahman Rojo', priceCov: '\$1,500 MXN COV', sire: 'RD VENDAVAL 304/73 T.E.', dam: 'EL CUCHARO KML SANTAGERTRU 923/56', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-12.jpg'),
  _SemenProduct(id: 'col-13', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'TORGSON 449 RED', breed: 'Brahman Rojo', priceCov: '\$1,500 MXN COV', sire: 'LA MAZORCA MR AMERICA VERNON 1151', dam: 'JUDEA FELISA 369/8', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-13.jpg'),
  _SemenProduct(id: 'col-14', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'VERNON 381/75', breed: 'Brahman Rojo', priceCov: 'Consultar precio', sire: 'B.A. VERNON CHEROKEE 19/9', dam: 'JUDEA FELISA 369/8', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-14.jpg'),
  _SemenProduct(id: 'col-15', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'SULTAN 131/18', breed: 'Brahman Rojo', priceCov: '\$1,200 MXN COV', sire: 'MONTERREY TANQUE TRUENO T.E. 972/8', dam: 'PONDEROSA LUCY FIV T.E. 50/44', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-15.jpg'),
  _SemenProduct(id: 'col-16', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'LEONIDAS 369/9', breed: 'Brahman Rojo', priceCov: '\$1,500 MXN COV', sire: 'RD VENDAVAL 304/73 T.E.', dam: 'EL CUCHARO KML BRISNA T.E. 777/43', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-16.jpg'),
  _SemenProduct(id: 'col-17', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'DESTELLO 687/77', breed: 'Brahman Rojo', priceCov: '\$2,500 MXN COV', soldOut: true, sire: 'MONTERREY TANQUE TRUENO T.E. 972/8', dam: 'SAN JULIAN SINGIN 346', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-17.jpg'),
  _SemenProduct(id: 'col-18', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'VENDAVAL 304/73', breed: 'Brahman Rojo', priceCov: '\$7,000 MXN COV', soldOut: true, sire: 'ANDALUCIA DIOMEDES T.E. 825/5', dam: 'RD 698/3', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-18.jpg'),
  _SemenProduct(id: 'col-19', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'JALAPEÑO 465/1', breed: 'Brahman Rojo', priceCov: '\$1,500 MXN COV', soldOut: true, sire: 'RD VENDAVAL 304/73 T.E.', dam: 'MONACO TOLA 371 T.E. 371/6', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-19.jpg'),
  _SemenProduct(id: 'col-20', catalogId: 'dos-senores-col', catalogName: 'Dos Señores COL', name: 'PATRIMONIO 960/98', breed: 'Brahman Rojo', priceCov: '\$2,000 MXN COV', soldOut: true, sire: 'RD VENDAVAL 304/73 T.E.', dam: 'SJ BEDOUTH MATILDA T.E. 360/54', ranch: 'Dos Señores Agropecuaria · COL', image: 'assets/catalogs/dos-senores-col/page-20.jpg'),

  // DOS SEÑORES (2) (25)
  _SemenProduct(id: 'ds2-01', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'MR RIP 151/O', breed: 'Brahman Rojo', priceCov: '\$1,200 MXN COV', priceSx: '\$10,000 SX', sire: '+ MR. BER CASH 336', dam: '+ MS ELLA 104/6', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-01.jpg'),
  _SemenProduct(id: 'ds2-02', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'DRON 6/71', breed: 'Brahman Rojo', priceCov: '\$2,000 MXN COV', priceSx: '\$10,000 SX', sire: '+ TJF MR. SMOKIN GUN (109/7)', dam: 'MS CHAPARRAL 163', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-02.jpg'),
  _SemenProduct(id: 'ds2-03', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'PAQUIAO 192', breed: 'Brahman Rojo', priceCov: '\$1,200 MXN COV', priceSx: '\$10,000 SX', sire: '+ SRS MR. PASCO 812', dam: '+ MS CHAPARRAL 114', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-03.jpg'),
  _SemenProduct(id: 'ds2-04', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'APOLO 078/21', breed: 'Brahman Rojo', priceCov: '\$1,500 MXN COV', sire: 'RD VENDAVAL 304/73 T.E.', dam: 'PROGRESO PRINCESA (018/47)', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-04.jpg'),
  _SemenProduct(id: 'ds2-05', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'AXEL 150/0', breed: 'Brahman Rojo', priceCov: '\$1,200 MXN COV', sire: 'MR WCC MAXIMUS ROJO 82/4', dam: 'MS CHAPARRAL 114', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-05.jpg'),
  _SemenProduct(id: 'ds2-06', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'BUTTER 40/2', breed: 'Brahman Rojo', priceCov: '\$1,200 MXN COV', sire: 'NV CHIEF CHARRO 8/11', dam: 'NV MISS CHIEF APACHE BELLE 8/1', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-06.jpg'),
  _SemenProduct(id: 'ds2-07', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'PASTOR 141/1', breed: 'Brahman Rojo', priceCov: '\$1,200 MXN COV', soldOut: true, sire: 'MR. ROJO X-RAY 6/5', dam: 'RMC MS MONTE GEMA 449', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-07.jpg'),
  _SemenProduct(id: 'ds2-08', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'NEO 74/14', breed: 'Brahman Rojo', priceCov: '\$1,200 MXN COV', sire: 'TJF MR. SMOKIN GUN (109/7)', dam: 'MS CASARAY RR MAXY 11/10 ET', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-08.jpg'),
  _SemenProduct(id: 'ds2-09', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'AKINTOLA 786/1', breed: 'Brahman Rojo', priceCov: '\$1,200 MXN COV', soldOut: true, sire: 'CCC MR RIP 151/0', dam: 'MS CASARAY RR MAXY 11/110 ET', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-09.jpg'),
  _SemenProduct(id: 'ds2-10', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'BRYCE 126/2', breed: 'Brahman Rojo', priceCov: '\$1,200 MXN COV', sire: 'MR. 3H X-RAY 825', dam: 'CT LADY PASCO RHINEAUX (1/13)', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-10.jpg'),
  _SemenProduct(id: 'ds2-11', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'ROBERTH 117/2', breed: 'Brahman Rojo', priceCov: '\$2,000 MXN COV', sire: 'TJF MR. SMOKIN GUN (109/7)', dam: 'CT LADY RHINEAUX (8/19)', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-11.jpg'),
  _SemenProduct(id: 'ds2-12', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: "ROCK'N RED MAN 3", breed: 'Brahman Rojo', priceCov: '\$1,000 MXN COV', sire: 'MR. VB 195/8', dam: 'MORENO MS. ROSIE STAR (584/2)', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-12.jpg'),
  _SemenProduct(id: 'ds2-13', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'ALFREDO 164/3', breed: 'Brahman Rojo', priceCov: '\$1,000 MXN COV', sire: 'MONTERREY TANQUE TRUENO (972/8)', dam: 'EL CANEY EMPERADOR LUSA', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-13.jpg'),
  _SemenProduct(id: 'ds2-14', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'FERRO 225/4', breed: 'Brahman Rojo', priceCov: '\$1,000 MXN COV', sire: 'EL CANEY SINGIN ROJO GRANDE', dam: 'GM MISS MAGIL PANSY (145/1 FIV)', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-14.jpg'),
  _SemenProduct(id: 'ds2-15', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'ALDO 53/3', breed: 'Brahman Rojo', priceCov: '\$1,000 MXN COV', sire: 'MR WINCHESTER MAGNUM (999)', dam: 'MS JR RED LOTTO (278)', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-15.jpg'),
  _SemenProduct(id: 'ds2-16', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'MR SG JACK 111/1', breed: 'Brahman Rojo', priceSx: '\$10,000 MXN SX', sire: 'SRS MR CAPTAIN RED LEGS (834)', dam: 'MISS V8 210/7', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-16.jpg'),
  _SemenProduct(id: 'ds2-17', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'TROUBADOR 933', breed: 'Brahman Rojo', priceCov: '\$3,000 MXN COV', sire: 'MR WINCHESTER MAGNUM 999', dam: 'SRS MISS LUCY 795', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-17.jpg'),
  _SemenProduct(id: 'ds2-18', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: '3H X-RAY 825', breed: 'Brahman Rojo', priceSx: '\$10,000 MXN SX', sire: 'HK X-RAY 825/1 (CLON)', dam: 'MISS 3H 290', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-18.jpg'),
  _SemenProduct(id: 'ds2-19', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: '3X-HK ARQUITECTO', breed: 'Brahman Rojo', priceSx: '\$5,000 MXN SX', sire: 'HK BLUEPRINT', dam: 'MS. 3X RED DYNASTY 1/4', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-19.jpg'),
  _SemenProduct(id: 'ds2-20', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'ELMEAUX RHINEAUX 1/7', breed: 'Brahman Rojo', priceCov: '\$2,500 MXN COV', sire: 'JDH MR ELMO MANSO', dam: 'CT LADY RHINEAUX RAY', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-20.jpg'),
  _SemenProduct(id: 'ds2-21', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'POLLED 14/9', breed: 'Brahman Negro', priceCov: '\$100,000 MXN COV', soldOut: true, sire: 'MR +S POLLED NEGRO 626', dam: 'TSR JENNY TASCO (89/5)', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-21.jpg'),
  _SemenProduct(id: 'ds2-22', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'SHADOW 58/03', breed: 'Brahman Negro', priceCov: '\$2,000 MXN COV', soldOut: true, sire: 'MR +S POLLED NEGRO 626', dam: 'CT LADY PASCO RHINEAUX (1/13)', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-22.jpg'),
  _SemenProduct(id: 'ds2-23', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'TORETO 153/3', breed: 'Brahman Negro', priceCov: '\$1,200 MXN COV', sire: 'MR. MCC POLLED SMOKE 14/9 (P)', dam: 'MISS V8 21/8', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-23.jpg'),
  _SemenProduct(id: 'ds2-24', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'CATARRIN 115/1', breed: 'Gyr', priceCov: '\$500 MXN COV', sire: 'JAGUAR TE DO GAVIAO (GAV291)', dam: 'MUXIRA DA EPAMIG 1476', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-24.jpg'),
  _SemenProduct(id: 'ds2-25', catalogId: 'dos-senores-2', catalogName: 'Dos Señores (2)', name: 'MUÑECO 133/2', breed: 'Guzerat', priceCov: '\$500 MXN COV', sire: 'BESOURO ROES1', dam: 'NUTRIA ICL 723', ranch: 'Dos Señores Agropecuaria', image: 'assets/catalogs/dos-senores-2/page-25.jpg'),
];

class SemenMatchPage extends StatefulWidget {
  const SemenMatchPage({Key? key}) : super(key: key);

  @override
  State<SemenMatchPage> createState() => _SemenMatchPageState();
}

class _SemenMatchPageState extends State<SemenMatchPage> {
  static const String _prefsKey = 'at_semen_swipes_v1';
  String _activeBubbleId = 'dos-senores-col';
  final Map<String, String> _swipedIds = {}; // id -> 'like' | 'nope'
  final List<String> _history = [];

  Offset _dragOffset = Offset.zero;
  bool _isDragging = false;
  String? _flyDirection; // 'left' | 'right'
  _SemenProduct? _lastMatch;

  static const double _swipeThreshold = 60.0;

  @override
  void initState() {
    super.initState();
    _loadSavedSwipes();
  }

  Future<void> _loadSavedSwipes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_prefsKey);
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw) as Map<String, dynamic>;
        if (mounted) {
          setState(() {
            decoded.forEach((k, v) {
              _swipedIds[k] = v.toString();
            });
          });
        }
      }
    } catch (_) {}
  }

  Future<void> _saveSwipes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefsKey, jsonEncode(_swipedIds));
    } catch (_) {}
  }

  Future<void> _openVictoriaWhatsApp(List<_SemenProduct> items) async {
    if (items.isEmpty) return;
    final String msg;
    if (items.length == 1) {
      final p = items.first;
      msg =
          'Hola Victoria, me interesa el semental ${p.name} (${p.breed}) del catálogo ${p.catalogName} - ${p.priceCov ?? p.priceSx ?? "Consultar precio"}. ¿Me puedes dar información para negociar?';
    } else {
      final listText = items
          .map((p) => '• ${p.name} (${p.breed} - ${p.priceCov ?? p.priceSx ?? "Consultar"})')
          .join('\n');
      msg =
          'Hola Victoria, me interesan estos sementales en Animal Trader:\n$listText\n¿Me ayudas a abrir negociación?';
    }
    final uri = Uri.parse('https://wa.me/?text=${Uri.encodeComponent(msg)}');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFF1F1F1F),
          content: Text('Victoria lista para negociar: ${items.first.name}'),
        ),
      );
    }
  }

  _CatalogBubble get _activeBubble => _kCatalogBubbles.firstWhere(
        (b) => b.id == _activeBubbleId,
        orElse: () => _kCatalogBubbles.first,
      );

  List<_SemenProduct> get _filteredProducts {
    return _kProducts.where((item) {
      if (_activeBubbleId == 'all') return true;
      if (_activeBubbleId == 'dos-senores-col') return item.catalogId == 'dos-senores-col';
      if (_activeBubbleId == 'dos-senores-2') return item.catalogId == 'dos-senores-2';
      if (_activeBubbleId == 'brahman-rojo') return item.breed == 'Brahman Rojo';
      if (_activeBubbleId == 'brahman-negro') return item.breed == 'Brahman Negro';
      if (_activeBubbleId == 'gyr-guzerat') {
        return item.breed == 'Gyr' || item.breed == 'Guzerat';
      }
      return true;
    }).toList();
  }

  List<_SemenProduct> get _remainingCards =>
      _filteredProducts.where((p) => !_swipedIds.containsKey(p.id)).toList();

  List<_SemenProduct> get _likedItems =>
      _kProducts.where((p) => _swipedIds[p.id] == 'like').toList();

  int get _passedCount =>
      _swipedIds.values.where((v) => v == 'nope').length;

  void _commitSwipe(String direction) {
    final remaining = _remainingCards;
    if (remaining.isEmpty || _flyDirection != null) return;
    final current = remaining.first;

    setState(() {
      _flyDirection = direction;
    });

    Future.delayed(const Duration(milliseconds: 220), () {
      if (!mounted) return;
      final decision = direction == 'right' ? 'like' : 'nope';
      setState(() {
        _swipedIds[current.id] = decision;
        _history.add(current.id);
        _dragOffset = Offset.zero;
        _flyDirection = null;
        if (decision == 'like') {
          _lastMatch = current;
        }
      });
      _saveSwipes();

      if (decision == 'like') {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: const Color(0xFF1F1F1F),
            duration: const Duration(seconds: 3),
            content: Text(
              '¡Guardado! ${current.name} en Me interesan (${_likedItems.length})',
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5),
            ),
            action: SnackBarAction(
              label: 'WhatsApp',
              textColor: const Color(0xFF34D399),
              onPressed: () => _openVictoriaWhatsApp([current]),
            ),
          ),
        );
      }
    });
  }

  void _handleUndo() {
    if (_history.isEmpty || _flyDirection != null) return;
    final lastId = _history.removeLast();
    setState(() {
      _swipedIds.remove(lastId);
      _dragOffset = Offset.zero;
    });
    _saveSwipes();
  }

  void _resetCurrentCatalog() {
    final ids = _filteredProducts.map((e) => e.id).toSet();
    setState(() {
      _swipedIds.removeWhere((key, _) => ids.contains(key));
      _history.removeWhere((id) => ids.contains(id));
      _dragOffset = Offset.zero;
    });
    _saveSwipes();
  }

  void _openMatchesSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final liked = _likedItems;
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Me interesan (${liked.length})',
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF1F1F1F),
                              ),
                            ),
                            Text(
                              'Descartados: $_passedCount · Victoria IA activa',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(ctx),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (liked.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 28),
                        child: Center(
                          child: Text(
                            'Arrastra una tarjeta a la derecha o toca el botón verde ♥ para guardarla aquí y negociar con Victoria por WhatsApp.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                        ),
                      )
                    else ...[
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1F1F1F),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.verified_rounded,
                                color: Color(0xFF34D399), size: 22),
                            const SizedBox(width: 10),
                            const Expanded(
                              child: Text(
                                'Victoria IA abre negociación por WhatsApp con los sementales que seleccionaste.',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11.5,
                                  height: 1.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxHeight: 280),
                        child: ListView.separated(
                          shrinkWrap: true,
                          itemCount: liked.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 8),
                          itemBuilder: (_, idx) {
                            final item = liked[idx];
                            return Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF7F7F7),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      item.image,
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 13,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          '${item.breed} · ${item.priceCov ?? item.priceSx ?? ''}',
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Colors.grey.shade700,
                                          ),
                                        ),
                                        Text(
                                          item.catalogName,
                                          style: const TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFFE31B23),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () => _openVictoriaWhatsApp([item]),
                                    style: IconButton.styleFrom(
                                      backgroundColor: const Color(0xFF10B981),
                                      foregroundColor: Colors.white,
                                    ),
                                    icon: const Icon(Icons.chat_rounded, size: 18),
                                    tooltip: 'Negociar por WhatsApp',
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        _swipedIds.remove(item.id);
                                        _history.remove(item.id);
                                      });
                                      _saveSwipes();
                                      setModalState(() {});
                                    },
                                    icon: const Icon(Icons.delete_outline,
                                        size: 20, color: Colors.grey),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => _openVictoriaWhatsApp(liked),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF10B981),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          icon: const Icon(Icons.chat_rounded, size: 18),
                          label: Text(
                            'Negociar ${liked.length == 1 ? "este lote" : "los ${liked.length} lotes"} con Victoria por WhatsApp',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final remaining = _remainingCards;
    final visibleStack = remaining.take(3).toList();
    final topCard = remaining.isNotEmpty ? remaining.first : null;
    final likeOpacity = (_dragOffset.dx / _swipeThreshold).clamp(0.0, 1.0);
    final nopeOpacity = (-_dragOffset.dx / _swipeThreshold).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F4),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0.4,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        title: Row(
          children: [
            Image.asset(
              'assets/logos/logo.png',
              height: 28,
              errorBuilder: (_, __, ___) => const Text(
                'ANIMAL TRADER',
                style: TextStyle(
                  color: Color(0xFF1F1F1F),
                  fontWeight: FontWeight.w900,
                  fontSize: 17,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFE31B23).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'CATÁLOGOS',
                style: TextStyle(
                  color: Color(0xFFE31B23),
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.6,
                ),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: _openMatchesSheet,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF1F1F1F),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.favorite, size: 15, color: Color(0xFF10B981)),
                    const SizedBox(width: 5),
                    Text(
                      '${_likedItems.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // ==================== BURBUJAS CIRCULARES ====================
          Container(
            color: Colors.white,
            padding: const EdgeInsets.only(top: 10, bottom: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 98,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    itemCount: _kCatalogBubbles.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 14),
                    itemBuilder: (_, idx) {
                      final bubble = _kCatalogBubbles[idx];
                      final isActive = bubble.id == _activeBubbleId;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _activeBubbleId = bubble.id;
                            _dragOffset = Offset.zero;
                          });
                        },
                        child: SizedBox(
                          width: 74,
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(2.8),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: isActive
                                      ? LinearGradient(colors: bubble.ringColors)
                                      : null,
                                  color: isActive ? null : Colors.grey.shade300,
                                ),
                                child: Container(
                                  width: 58,
                                  height: 58,
                                  padding: const EdgeInsets.all(2),
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                  ),
                                  child: ClipOval(
                                    child: Image.asset(
                                      bubble.thumb,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                bubble.label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                  color: isActive
                                      ? const Color(0xFFE31B23)
                                      : const Color(0xFF1F1F1F),
                                ),
                              ),
                              Text(
                                bubble.sublabel,
                                style: TextStyle(
                                  fontSize: 9.5,
                                  color: Colors.grey.shade500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Etiqueta del archivo de catálogo activo
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 4, 14, 0),
                  child: Row(
                    children: [
                      const Icon(Icons.picture_as_pdf_outlined,
                          size: 13, color: Color(0xFFE31B23)),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          _activeBubble.catalogFile,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ),
                      Text(
                        '${remaining.length}/${_filteredProducts.length}',
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1F1F1F),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ==================== SWIPE DECK ====================
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 92),
              child: Column(
                children: [
                  Expanded(
                    child: visibleStack.isEmpty
                        ? _buildEmptyState()
                        : Stack(
                            alignment: Alignment.center,
                            children: visibleStack.reversed.map((card) {
                              final stackIdx = visibleStack.indexOf(card);
                              final isTop = stackIdx == 0;

                              Offset offset = Offset(0, stackIdx * 10.0);
                              double angle = 0;
                              double scale = 1.0 - (stackIdx * 0.04);

                              if (isTop) {
                                if (_flyDirection == 'right') {
                                  offset = const Offset(480, -30);
                                  angle = 0.35;
                                } else if (_flyDirection == 'left') {
                                  offset = const Offset(-480, -30);
                                  angle = -0.35;
                                } else {
                                  offset = _dragOffset;
                                  angle = (_dragOffset.dx / 300) * 0.35;
                                }
                              }

                              Widget cardWidget = AnimatedContainer(
                                key: ValueKey('card-${card.id}'),
                                duration: isTop && _isDragging
                                    ? Duration.zero
                                    : const Duration(milliseconds: 220),
                                curve: Curves.easeOutCubic,
                                transform: Matrix4.identity()
                                  ..translate(offset.dx, offset.dy)
                                  ..rotateZ(angle)
                                  ..scale(scale),
                                transformAlignment: Alignment.center,
                                child: _buildProductCard(
                                  card,
                                  isTop: isTop,
                                  likeOpacity: isTop
                                      ? (_flyDirection == 'right' ? 1.0 : likeOpacity)
                                      : 0.0,
                                  nopeOpacity: isTop
                                      ? (_flyDirection == 'left' ? 1.0 : nopeOpacity)
                                      : 0.0,
                                ),
                              );

                              if (!isTop) {
                                return IgnorePointer(
                                  key: ValueKey('wrap-${card.id}'),
                                  child: cardWidget,
                                );
                              }

                              return GestureDetector(
                                key: ValueKey('wrap-${card.id}'),
                                onPanStart: (_) {
                                  if (_flyDirection != null) return;
                                  setState(() => _isDragging = true);
                                },
                                onPanUpdate: (details) {
                                  if (_flyDirection != null) return;
                                  setState(() {
                                    _dragOffset += Offset(
                                      details.delta.dx,
                                      details.delta.dy * 0.25,
                                    );
                                  });
                                },
                                onPanEnd: (details) {
                                  if (_flyDirection != null) return;
                                  setState(() => _isDragging = false);
                                  final vx = details.velocity.pixelsPerSecond.dx;
                                  final isQuickFlick = vx.abs() > 300 && _dragOffset.dx.abs() > 24;
                                  if (_dragOffset.dx > _swipeThreshold || (isQuickFlick && vx > 0)) {
                                    _commitSwipe('right');
                                  } else if (_dragOffset.dx < -_swipeThreshold || (isQuickFlick && vx < 0)) {
                                    _commitSwipe('left');
                                  } else {
                                    setState(() => _dragOffset = Offset.zero);
                                  }
                                },
                                onPanCancel: () {
                                  if (_flyDirection != null) return;
                                  setState(() => _isDragging = false);
                                  if (_dragOffset.dx > _swipeThreshold) {
                                    _commitSwipe('right');
                                  } else if (_dragOffset.dx < -_swipeThreshold) {
                                    _commitSwipe('left');
                                  } else {
                                    setState(() => _dragOffset = Offset.zero);
                                  }
                                },
                                child: cardWidget,
                              );
                            }).toList(),
                          ),
                  ),
                  const SizedBox(height: 12),

                  // BOTONES DE ACCIÓN
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _ActionCircleButton(
                        icon: Icons.undo_rounded,
                        size: 46,
                        iconSize: 22,
                        color: Colors.amber.shade700,
                        bgColor: Colors.white,
                        onTap: _history.isEmpty ? null : _handleUndo,
                      ),
                      const SizedBox(width: 18),
                      _ActionCircleButton(
                        icon: Icons.close_rounded,
                        size: 58,
                        iconSize: 30,
                        color: const Color(0xFFE31B23),
                        bgColor: Colors.white,
                        borderColor: const Color(0xFFE31B23).withOpacity(0.35),
                        onTap: topCard == null ? null : () => _commitSwipe('left'),
                      ),
                      const SizedBox(width: 18),
                      _ActionCircleButton(
                        icon: Icons.favorite_rounded,
                        size: 58,
                        iconSize: 28,
                        color: Colors.white,
                        bgColor: const Color(0xFF10B981),
                        onTap: topCard == null ? null : () => _commitSwipe('right'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(
    _SemenProduct card, {
    required bool isTop,
    required double likeOpacity,
    required double nopeOpacity,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // FOTO DEL SEMENTAL
          Expanded(
            flex: 6,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(card.image, fit: BoxFit.cover),
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x40000000),
                        Colors.transparent,
                        Color(0xCC000000),
                      ],
                    ),
                  ),
                ),
                // Badges superiores
                Positioned(
                  top: 12,
                  left: 12,
                  right: 12,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.72),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          card.catalogName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: card.soldOut
                              ? const Color(0xFFF59E0B)
                              : const Color(0xFF10B981),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          card.soldOut ? 'AGOTADO' : 'DISPONIBLE',
                          style: TextStyle(
                            color: card.soldOut ? Colors.black : Colors.white,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Sello ME INTERESA (arrastre derecha)
                if (isTop && likeOpacity > 0.08)
                  Positioned(
                    top: 52,
                    left: 18,
                    child: Opacity(
                      opacity: likeOpacity,
                      child: Transform.rotate(
                        angle: -math.pi / 14,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.45),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFF34D399), width: 3),
                          ),
                          child: const Text(
                            'ME INTERESA',
                            style: TextStyle(
                              color: Color(0xFF34D399),
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                // Sello NO ME GUSTA (arrastre izquierda)
                if (isTop && nopeOpacity > 0.08)
                  Positioned(
                    top: 52,
                    right: 18,
                    child: Opacity(
                      opacity: nopeOpacity,
                      child: Transform.rotate(
                        angle: math.pi / 14,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.45),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFE31B23), width: 3),
                          ),
                          child: const Text(
                            'NO ME GUSTA',
                            style: TextStyle(
                              color: Color(0xFFE31B23),
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                // Nombre y raza abajo de la foto
                Positioned(
                  bottom: 12,
                  left: 14,
                  right: 14,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE31B23),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          card.breed.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        card.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.3,
                        ),
                      ),
                      Text(
                        card.ranch,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // INFO INFERIOR: GENEALOGÍA Y PRECIO
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _PedigreeBox(
                          label: 'PADRE',
                          value: card.sire,
                          accent: const Color(0xFFE31B23),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _PedigreeBox(
                          label: 'MADRE',
                          value: card.dam,
                          accent: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'PRECIO POR PAJILLA',
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.grey.shade500,
                              letterSpacing: 0.6,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              if (card.priceCov != null)
                                Text(
                                  card.priceCov!,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFF1F1F1F),
                                  ),
                                ),
                              if (card.priceSx != null) ...[
                                if (card.priceCov != null) const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE31B23).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    card.priceSx!,
                                    style: const TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFFE31B23),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                      Text(
                        '← No · Sí →',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey.shade400,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: const Color(0xFFE31B23).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check_circle_outline,
                size: 32, color: Color(0xFFE31B23)),
          ),
          const SizedBox(height: 12),
          const Text(
            '¡Terminaste este catálogo!',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          Text(
            'Revisaste todos los sementales de ${_activeBubble.label}.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _resetCurrentCatalog,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1F1F1F),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Ver de nuevo'),
          ),
        ],
      ),
    );
  }
}

class _PedigreeBox extends StatelessWidget {
  final String label;
  final String value;
  final Color accent;

  const _PedigreeBox({
    required this.label,
    required this.value,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F7),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 8.5,
              fontWeight: FontWeight.w800,
              color: accent,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F1F1F),
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionCircleButton extends StatelessWidget {
  final IconData icon;
  final double size;
  final double iconSize;
  final Color color;
  final Color bgColor;
  final Color? borderColor;
  final VoidCallback? onTap;

  const _ActionCircleButton({
    required this.icon,
    required this.size,
    required this.iconSize,
    required this.color,
    required this.bgColor,
    this.borderColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = onTap == null;
    return Opacity(
      opacity: disabled ? 0.4 : 1.0,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: bgColor,
            border: borderColor != null ? Border.all(color: borderColor!, width: 2) : null,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(icon, color: color, size: iconSize),
        ),
      ),
    );
  }
}
