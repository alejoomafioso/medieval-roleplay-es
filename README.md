<p align="center"><img src="images/logo.png" alt="Medieval Roleplay" width="600"></p>

# Medieval Roleplay [ES]

Gamemode de rol medieval para **open.mp**, ambientado en un reino ficticio del siglo XIII. Esta edición incluye la **traducción completa al español** de la interfaz, los diálogos, el tutorial, los oficios, las leyes, la fe y todos los textos visibles para el jugador.

El proyecto original fue escrito desde cero para open.mp: unas 200.000 líneas de Pawn, 2.608 commits entre el 17 de agosto y el 12 de octubre de 2026, un mapa propio con alrededor de 3.800 modelos personalizados y cuatro componentes de open.mp escritos o adaptados para él. Medieval Roleplay existe desde 2018; estas fechas corresponden a la reescritura para open.mp.

Repositorio original: <https://github.com/DignitySAMP/medieval-roleplay>

Esta publicación añade la traducción completa al español y los ajustes necesarios para ejecutarla en un servidor local.

Tráiler: <https://www.youtube.com/watch?v=56eelPx1J4M>

Primera partida: <https://www.youtube.com/watch?v=qp4mTQ01Amg>

<p><img src="images/castle.webp" width="49%"> <img src="images/night-street.webp" width="49%"></p>
<p><img src="images/village.jpg" width="49%"> <img src="images/castle.jpg" width="49%"></p>

## Estado y avisos

Este proyecto se publica **tal cual**. No se ofrece soporte sobre cómo ponerlo en marcha. Está pensado para quien ya conoce open.mp, Pawn y sampctl. Depende en gran medida de **PawnPlus** y usa componentes personalizados para soportar la carga. No se recomienda adentrarse en él sin experiencia con Pawn.

Antes de arrancarlo conviene saber que:

- Estaba en **fase de pruebas privada** cuando se cerró, así que todos los jugadores cuentan como manager. Véase `gamemodes/modules/account/account-teststage.pwn`.
- El cuestionario de rol enlaza una invitación de Discord antigua que ya no funciona.
- Los diálogos de los aldeanos iban a usar Claude Haiku para generar conversación dinámica. Está desactivado por defecto y reservado al personal; el servicio no forma parte de esta publicación, aunque queda código relacionado.

El código es **BSD 3-Clause**. Consulta las licencias de cada componente en `legacy/` y `plugins/`.

---

## Traducción al español

La traducción cubre todo el texto que ve el jugador:

- Registro, inicio de sesión, aviso del launcher y **cuestionario de rol**.
- Creación y selección de personaje: aspecto, edad, cultura, atributos y rasgos.
- **Tutorial** inicial y textos de ayuda del HUD.
- HUD (salud, resistencia, hambre, sed, calor), inventario y catálogo de objetos.
- Órdenes, avisos, economía, oficios y **recetas de trabajo**.
- Diálogos de NPC, familias, fe, leyes, heridas, caballos, eventos y textos de ambientación.
- **Chat**: verbos (`dice`, `grita`, `susurra`), mensajes privados y errores de comandos.
- Comandos de jugador y respuestas visibles de administración.

Se conservan en inglés, a propósito:

- Las palabras clave de los comandos (`/house list`, `open`, `none`, `pass`…).
- Los identificadores internos de recetas, animaciones, casas, talleres y sprites.
- Las líneas litúrgicas en latín.

### Codificación y tildes

Los archivos `.pwn` están guardados en **Windows-1252 (ANSI)**, no en UTF-8. Es la codificación que necesita el cliente de SA-MP para mostrar bien las tildes y la ñ. Si los abres con VS Code, Notepad++ o similar, selecciona **Windows-1252**; si los guardas en UTF-8 volverán a verse como `Contrase��a`.

Los textdraws de GTA:SA no usan Windows-1252, sino su propia tabla de glifos. Para que las tildes y la ñ se vean también ahí, `gamemodes/bootstrap/utility/ui-gtasa.pwn` convierte las cadenas al juego de caracteres de GTA:SA antes de enviarlas con `TextDrawCreate`, `TextDrawSetString`, `CreatePlayerTextDraw` y `PlayerTextDrawSetString`. Los diálogos y el chat nativos no necesitan esta conversión.

---

## Características

> [!IMPORTANT]
> La lista siguiente no hace justicia al gamemode. El documento original [full-overview](full-overview.md) detalla cada sistema con más de 36.000 palabras.

### Cuentas y personajes

- Registro e inicio de sesión con contraseñas bcrypt, tras una escena nocturna privada sobre el castillo.
- Cuestionario de rol para cuentas nuevas: 8 preguntas de 42, con 5 aciertos necesarios; los fallos repetidos bloquean la IP.
- Dos ranuras de personaje por cuenta, con un cementerio de personajes muertos y retirados.
- Creador de personaje: sexo, aspecto, nombre, edad de 16 a 60 años, cinco atributos, dos rasgos de dieciséis, un origen y una vida inicial.
- 86 culturas en 22 grupos, cada grupo con su propio idioma. Quien no conoce un idioma lee palabras mezcladas.
- Los desconocidos aparecen como «Un desconocido» hasta que se presentan con H; cada jugador mantiene su propia lista de nombres.
- Isla tutorial que enseña a caminar, usar la bolsa, luchar y montar antes de llegar al reino.

<p><img src="images/creator.webp" width="49%"> <img src="images/languages.webp" width="49%"></p>
<p><img src="images/creator.jpg" width="49%"> <img src="images/languages.jpg" width="49%"></p>
<p><img src="images/tutorial.jpg" width="49%"> <img src="images/bag.jpg" width="49%"></p>

### Vida y muerte

- Reloj de vida fijado por la edad. Cada muerte resta uno; cuando se agota, la siguiente muerte es definitiva.
- Los personajes envejecen con el calendario, pueden retirarse, casarse, tener hasta cuatro hijos y elegir heredero.
- Los muertos se entierran con su nombre, fechas y causa, en el cementerio o la cripta, seguido de un funeral.
- Panel de personaje (Espacio + Alt) con ficha, salud, habilidades, mejoras, familia y libro de cuentas.

<p><img src="images/charpanel.webp" width="49%"> <img src="images/character-sheet.jpg" width="49%"></p>

### Supervivencia

- Hambre, sed, resistencia, calor, fatiga, suciedad y peso: todo se guarda y se muestra en el HUD.
- El calor depende de la estación, la hora, la altitud, la ropa y los fuegos cercanos.
- La fatiga crece de día y más rápido de noche; las camas y el descanso la reducen, y estar ausente cuenta como una noche de sueño.
- La suciedad atrae moscas, hace que los comerciantes cobren más y que las familias no te sienten a la mesa. Lávate en abrevaderos, ríos y pozos.
- Seis partes del cuerpo y cuatro tipos de herida en tres grados. Las heridas sangran, se infectan y necesitan vendajes, limpieza, férulas o suturas.
- Veinte dolencias con etapas, desde escalofríos y flujo hasta peste y viruela; algunas dejan marcas permanentes.
- Dieciséis rasgos que modifican el hambre, el frío, el combate y el trabajo.

<p><img src="images/hud.jpg" width="49%"> <img src="images/station.jpg" width="49%"></p>

### Chat y emotes

- `/me`, `/do`, `/my`, `/to`, `/shout`, `/whisper`, `/b`, `/pm` y el resto, con alcances y texto que se desvanece con la distancia.
- 404 variantes de emote en 137 comandos y 13 categorías, emotes emparejados y favoritos.
- Lista de amigos por cuenta.

### El mundo

- Mapa propio con 842 piezas LOD, colisión ColAndreas en cada modelo del mapa y un radar dibujado a partir del mapa.
- Calendario desde el año 1200: 12 meses de 30 días, 5 horas reales por día y fases lunares.
- Las estaciones cambian el mapa: 454 árboles cambian con la estación, la nieve se asienta en cinco etapas y los ríos se congelan.
- Nevadas, tormentas con rayos, inundaciones, sequías y pestilencia, anunciadas por el pregonero.
- Antorchas, faroles, velas, braseros y hogueras que consumen combustible.
- 44 edificios que pueden arder, con cadenas de cubos, campana de iglesia y reconstrucción por los carpinteros.
- Los edificios se deterioran y se reparan con materiales que traen los jugadores.
- Tablones de anuncios, pregonero, cartas con sellos de cera y mensajeros.
- Mercado de los sábados y feria de temporada.
- Cementerio y cripta, `/stuck` y rescate de caídas.

<p><img src="images/summer.jpg" width="49%"> <img src="images/winter.jpg" width="49%"></p>
<p><img src="images/autumn.jpg" width="49%"> <img src="images/snow-night.jpg" width="49%"></p>
<p><img src="images/winter.webp" width="49%"> <img src="images/tavern-night.jpg" width="49%"></p>
<p><img src="images/map.jpg" width="100%"></p>
<p><img src="images/fortress.webp" width="49%"> <img src="images/crafttown.jpg" width="49%"></p>
<p><img src="images/hamlet.jpg" width="49%"> <img src="images/monastery.jpg" width="49%"></p>

### Trabajo y artesanía

- 24 oficios, desde agricultura, molienda y cerveza hasta herrería, herbolaria, medicina y escribanía, cada uno hasta nivel 10.
- 198 recetas como escenas prácticas: la cámara enfoca el trabajo y pulsas teclas en orden, al ritmo o a tiempo.
- Calidad de una a cinco estrellas, con obras maestras en el nivel superior.
- 30 estaciones que construyes tú mismo, desbloqueadas con puntos de talento ganados jugando. Las estaciones de fuego consumen combustible.
- 19 tipos de nodos de recolección que vuelven a crecer; las hierbas cambian por estación y tienen imitaciones venenosas.
- Pesca en ríos, estanques, lagos y mar con cebo; unas 35 especies de peces y hielo en invierno.
- Caza con licencias de temporada, vedas, trampas y recompensa por lobos.
- Encargos de aldeanos, tareas de temporada, contratos entre jugadores y libro de cuentas.

<p><img src="images/chopping.webp" width="49%"> <img src="images/cooking.webp" width="49%"></p>
<p><img src="images/stew.webp" width="49%"> <img src="images/fruit.webp" width="49%"></p>
<p><img src="images/workstation.webp" width="49%"> <img src="images/craftpanel.webp" width="49%"></p>
<p><img src="images/felling.jpg" width="49%"> <img src="images/roasting.jpg" width="49%"></p>
<p><img src="images/gathering.jpg" width="49%"> <img src="images/crafting.jpg" width="49%"></p>

### Inventario y monedas

- Pfennig, groschen y gulden como monedas reales en la bolsa.
- Comercio cara a cara en el que ambas partes ven las dos bolsas y ambas aceptan.
- Comerciantes NPC que compran lo que recolectas y venden algunas importaciones.
- Bolsa de 18 huecos, 364 objetos, contenedores, objetos en el suelo y reclamaciones para lo que no cabe.
- El peso te ralentiza y las cargas voluminosas se llevan en brazos.
- El pescado se estropea en una hora salvo que lo cocines o lo pongas en salazón.

### Aldeanos

- 41 hogares con 131 aldeanos con rutina diaria: trabajar, comer, misa, el corro de hilado y día de mercado.
- Siéntate a comer con una familia; recordarán cómo los trataste.
- Panel de conversación con cientos de líneas, encargos y preguntas sobre el pueblo.
- Caminantes sobre un grafo de nodos y navmeshes precalculadas, mediante los componentes de rutas y peatones.
- 16 especies de animales: manadas, caza, lobos y osos.
- Bandidos en los caminos solitarios por la noche, y guardias de camino que los mantienen a raya.

<p><img src="images/skins.jpg" width="100%"></p>
<p><img src="images/villagers.jpg" width="49%"> <img src="images/horses-night.jpg" width="49%"></p>

### Caballos y caminos

- Caballos y burros como modelos animados, no vehículos, con el jinete unido.
- Alimentación, abrevado, cepillado, herraje, confianza, establos, cría con rasgos ocultos y doma de caballos salvajes.
- Carretillas, carros de caballos, carretas y un coche público entre los pueblos.
- Viaje más rápido por caminos, piedras guía en los cruces y barrera de peaje en el camino del bosque.

<p><img src="images/riding.webp" width="49%"> <img src="images/horses.webp" width="49%"></p>
<p><img src="images/riding.jpg" width="49%"> <img src="images/horses.jpg" width="49%"></p>

### La iglesia

- Misa tres veces al día con la campana, una congregación que se arrodilla y 52 textos en latín con subtítulos en español.
- Clero desde novicio hasta abad, bautismo en la pila, amonestaciones y bodas.
- Cuentas del padrenuestro en los reclinatorios.
- Enfermería donde monjes o sanadores jugadores tratan heridas y enfermedades, y extremaunción.

<p><img src="images/mass.jpg" width="32%"> <img src="images/elevation.jpg" width="32%"> <img src="images/mass.webp" width="32%"></p>
<p><img src="images/prayer.webp" width="49%"> <img src="images/prayer.jpg" width="49%"></p>
<p><img src="images/monastery-night.jpg" width="100%"></p>

### Casas

- 41 casas con interiores propios, 108 habitaciones, camas, asientos y cofres.
- Alquila una habitación por una estación en el registro del condado y compártela con otra persona.
- Amuéblala con tus propias sillas, cofres y barriles.

### Ley y reino

- 13 delitos que solo cuentan cuando alguien los ve, lista de buscados y recompensas.
- Guardias juramentados, ataduras con cuerda, picota, cepo y cárcel.
- Duque, conde y mayordomo, con 20 políticas de condado y decretos en los tablones.
- Impuestos recaudados en los pueblos y llevados al mayordomo; esa moneda puede ser robada.

### Grupos

- Gremios, hogares, bandas mercenarias, bandas de forajidos, órdenes, la guardia y la iglesia.
- Rangos, tesorería, almacén, salón, contratos y juicio de obras maestras para los gremios.

### Torneos y juegos

- Justas, combates de espada, lucha, tiro con arco, lanzamiento de tronco y concurso de bebida, dirigidos por un heraldo, con apuestas.
- Dados, Lansquenet y parroquianos de taberna que juegan por monedas.

### Combate

- Cuerpo a cuerpo direccional: golpea en la dirección que sostienes, bloquea con el botón derecho y esquiva hacia un lado.
- Los puños dejan inconsciente, pero nunca matan.
- 51 armas y 24 escudos.
- Arcos, ballestas que hay que montar, hondas y armas arrojadizas, con su propia física de proyectiles.
- Los jugadores derribados pueden ser levantados por otros.

<p><img src="images/spar.webp" width="49%"> <img src="images/brawl.webp" width="49%"></p>
<p><img src="images/spar.jpg" width="49%"> <img src="images/brawl.jpg" width="49%"></p>

### Personal e interfaz

- Panel de personal, reportes, inspección, advertencias, expulsiones, bloqueos, cárcel FP y reinicios de mantenimiento.
- Kit de textdraws para todos los paneles, con diálogos solo para contraseñas y nombres.
- `/help` con búsqueda y «quizá quisiste decir» para comandos mal escritos.

### Bajo el capó

- Pawn con PawnPlus async, MySQL con migraciones que crean todas las tablas en el primer arranque.
- Componentes propios de open.mp: ColAndreas, rutas, peatones y una versión parcheada del componente Actors.

---

## Contenido del repositorio

```
medieval-roleplay/
├── components/          componentes de open.mp (Actors, paths, pedestrians, ColAndreas…)
├── gamemodes/           código fuente Pawn del gamemode y módulos
├── legacy/              includes antiguos usados por el gamemode
├── models/              modelos personalizados del mapa (unos 1,3 GB)
├── plugins/             plugins legacy y sus fuentes
├── scriptfiles/         datos del gamemode (mapas, ColAndreas, navmeshes…)
├── images/              capturas y logotipo
├── config.json          configuración de ejemplo de open.mp
├── mysql-example.ini    ejemplo de conexión a MariaDB/MySQL
├── pawn.json            dependencias de Pawn
├── full-overview.md     documentación técnica original (en inglés)
├── LICENSE
└── README.md
```

No se incluyen la base de datos local, los ejecutables del servidor, los registros ni las credenciales de este equipo.

---

## Requisitos

- Windows 10/11 de 64 bits (el servidor es de 32 bits y funciona igual).
- **GTA: San Andreas** original de Rockstar, versión 1.0.
- **Launcher de open.mp**: <https://open.mp/es/downloads>.
- **Servidor open.mp 1.6.x** (el proyecto se probó con 1.6.7.3218).
- **MariaDB 11.x** o MySQL 8.x.
- **Compilador Pawn 3.10.11** y las dependencias de `pawn.json` para recompilar.
- Visual C++ Redistributable 2010 y 2015-2022 (x86).

---

## Puesta en marcha

1. Clona el repositorio y descarga el servidor de open.mp en la misma carpeta.
2. Copia `config.json` y ajusta el nombre, el puerto y la contraseña de RCON.
3. Copia `mysql-example.ini` a `mysql.ini` y pon los datos de tu MariaDB/MySQL.
4. Crea una base de datos vacía (por ejemplo, `mrp`) y su usuario.
5. Arranca `omp-server.exe`. El gamemode aplica las migraciones y crea todas las tablas en el primer arranque.
6. Conéctate con el launcher a `127.0.0.1:7777`.

### Compilación

El `.amx` compilado no se incluye en el repositorio. Para generarlo:

```bat
pawncc.exe gamemodes/mrp.pwn -Z- -;+ -(+ -d3 -ogamemodes/mrp.amx ^
  -ilegacy -igamemodes -idependencies/...
```

Ajusta las rutas de `-i` a las dependencias descargadas con `sampctl` o Pawn. El proyecto usa PawnPlus, streamer, MySQL, sscanf, Pawn.RakNet, tdialogs, MapFix, strlib, foreach, crashdetect y los includes de los componentes.

> **Aviso:** las credenciales incluidas en los ejemplos son solo para desarrollo local. Cámbialas antes de abrir el servidor a Internet y no expongas el puerto 3306.

---

## Créditos

- **DignitySAMP**: creador, gamemode, mapa y modelos.
- **Equipo de open.mp**: el servidor y el componente Actors que parchea `plugins/actors`.
- **Pottus y colaboradores**: ColAndreas, portado aquí a un componente de open.mp.
- **TanF12**: omp-pathfinder, del que partió el componente de rutas.
- **connysamp**: Pedestrians, del que partió el componente de caminantes.
- **danyk**: represalias, rendición y lógica de dirección de peatones, portadas a C++.
- **Mikko Mononen**: Recast y Detour, usados para las navmeshes.
- **Y-Less** (YSI y sscanf), **IS4** (PawnPlus), **Incognito** (streamer), **BlueG** (plugin MySQL), **Zeex** (crashdetect), **Nexius** (MapFix), **Southclaws** (pawn-json), **Sreyas-Sreelal** (samp-bcrypt), **JaTochNietDan** (FileManager), **katursis** (Pawn.RakNet), **YashasSamaga** (SmartCMD), **oscar-broman** (strlib), **kristoisberg** (manipulación de color y streamer de textdraws), **TommyB123** (samp-map-parser), **AGraber** (pp-mysql), **Alexander Chwojewski** (funciones de easing) y **Niels Lohmann** (nlohmann/json).

Traducción al español y adaptación para servidor local: realizada para esta publicación.

---

## Licencia

El gamemode es **BSD 3-Clause**. Consulta `LICENSE` y las licencias individuales de los componentes de `legacy/` y `plugins/`.
