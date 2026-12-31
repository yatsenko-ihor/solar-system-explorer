# Solar System Explorer

**English** · [Українська](#дослідник-сонячної-системи)

An interactive 3D Solar System that runs in the browser. Fly between planets, moons and spacecraft with a mouse or a keyboard. Click any object to read about it in English or Ukrainian.

![Overview of the Solar System](docs/overview.jpg)

## Features

- **29 objects:** the Sun, 8 planets, Pluto, Ceres, 11 moons and 7 spacecraft (ISS, Tiangong, Hubble, James Webb, Parker Solar Probe, Voyager 1 and 2).
- **Graphics:** animated Sun with a corona, Earth with clouds, city lights and atmosphere, Saturn’s rings with shadows, the asteroid and Kuiper belts, the Milky Way, bloom and tone mapping.
- **Info cards** with key facts and a Wikipedia link, in English or Ukrainian.
- **Object list** with groups, search by English or Ukrainian name, and animated fly-to.
- **Detailed ISS model** that loads only when you get close. The “Free memory” button unloads it.
- **No build step and no dependencies to install.** Three.js is included, so it works offline.

![The International Space Station above Earth](docs/iss.jpg)

## Run

You need Python 3 and a browser with WebGL 2.

```bash
python3 serve.py
```

Then open <http://localhost:8000>. On macOS you can double-click `start.command` instead.

Opening `index.html` as a file does not work, because the browser blocks modules and textures.

## Publish to GitHub Pages

```bash
./deploy.sh --dry-run   # check without pushing
./deploy.sh             # publish the committed files
```

The script replaces only the `solar-system-explorer/` folder in the [yatsenko-ihor.github.io](https://github.com/yatsenko-ihor/yatsenko-ihor.github.io) repository. The app address is <https://yatsenko-ihor.github.io/solar-system-explorer/>.

## Controls

| Action | Control |
| --- | --- |
| Rotate | Drag with the mouse, or arrow keys |
| Zoom | Mouse wheel, pinch, or `+` / `−` |
| Pan | Right button drag, or `Shift` + drag |
| Fly | `W` `A` `S` `D`, `Q` down, `E` up, `Shift` faster |
| Info card | Click an object |
| Fly to an object | Double-click it, or pick it in the list |
| Close the card | `Esc` |

## Scale

Sizes and distances are compressed so that the planets stay visible. Orbit speeds are not to scale either. The numbers on the info cards are real.

## Project layout

```
index.html        page markup
serve.py          small local web server
src/              scene, shaders, camera, interface and object data
textures/         planet and sky maps
models/           spacecraft models
vendor/           Three.js and the Draco decoder
```

## License

The source code of this project is released under the [MIT License](LICENSE). The license does not cover the textures, the models, Three.js or the Draco decoder. Their own terms are listed in Credits.

## Credits

- [Three.js](https://threejs.org/) 0.188, MIT License (`vendor/LICENSE`).
- [Draco](https://github.com/google/draco) decoder, Apache License 2.0.
- Sun, planet, Moon, ring and Milky Way textures: [Solar System Scope](https://www.solarsystemscope.com/textures/), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Some files are resized or converted.
- Other moon and Pluto maps, spacecraft models: [NASA 3D Resources](https://github.com/nasa/NASA-3D-Resources), see the [NASA media usage guidelines](https://www.nasa.gov/nasa-brand-center/images-and-media/). Textures of the detailed ISS model are reduced to 1024 px.

NASA does not endorse this project.

---

# Дослідник Сонячної системи

[English](#solar-system-explorer) · **Українська**

Інтерактивна тривимірна Сонячна система прямо в браузері. Літай між планетами, супутниками та космічними апаратами мишею або клавіатурою. Клікни на будь-який обʼєкт, щоб прочитати про нього українською чи англійською.

## Можливості

- **29 обʼєктів:** Сонце, 8 планет, Плутон, Церера, 11 супутників планет і 7 апаратів (МКС, «Тяньгун», «Габбл», «Джеймс Вебб», «Паркер», «Вояджер-1» і «Вояджер-2»).
- **Графіка:** анімоване Сонце з короною, Земля з хмарами, нічними вогнями та атмосферою, кільця Сатурна з тінями, пояс астероїдів і пояс Койпера, Чумацький Шлях, світіння та тональна корекція.
- **Картки** з основними фактами й посиланням на Вікіпедію, українською або англійською.
- **Список обʼєктів** із групами, пошуком за українською чи англійською назвою та анімованим перельотом.
- **Детальна модель МКС**, яка вантажиться лише зблизька. Кнопка «Очистити памʼять» вивантажує її.
- **Без збирання й встановлення залежностей.** Three.js уже в репозиторії, тому все працює без інтернету.

## Запуск

Потрібні Python 3 і браузер із WebGL 2.

```bash
python3 serve.py
```

Потім відкрий <http://localhost:8000>. На macOS можна натомість двічі клікнути `start.command`.

Просто відкрити файл `index.html` не вийде, бо браузер блокує модулі й текстури.

## Керування

| Дія | Як |
| --- | --- |
| Обертати | Перетягування мишею або стрілки |
| Наближати | Коліщатко, щипок двома пальцями або `+` / `−` |
| Зсувати | Перетягування правою кнопкою або `Shift` + перетягування |
| Летіти | `W` `A` `S` `D`, `Q` вниз, `E` вгору, `Shift` швидше |
| Картка | Клік по обʼєкту |
| Підлетіти | Подвійний клік або вибір у списку |
| Закрити картку | `Esc` |

## Масштаб

Розміри та відстані стиснуті, щоб планети було видно. Швидкості обертання також умовні. Числа в картках справжні.

## Джерела та ліцензії

Вихідний код цього проєкту поширюється за [ліцензією MIT](LICENSE). Вона не стосується текстур, моделей, Three.js і декодера Draco. Їхні умови наведені в розділі [Credits](#credits). NASA не підтримує й не схвалює цей проєкт.
