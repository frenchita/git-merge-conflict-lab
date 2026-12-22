# Laboratorio de conflictos de merge en Git

Creá dos ramas que editan la misma línea, resolvé el conflicto y comprobá qué hay en el índice antes del commit. El laboratorio usa un repositorio independiente y no publica nada.

## Requisitos

- Git 2.28 o posterior.
- Bash en Linux o macOS, o Git Bash en Windows. Todos los comandos de abajo se ejecutan igual en esas terminales.
- Un editor de texto y permiso de escritura en la carpeta del proyecto. No necesitás una cuenta para clonar ni credenciales para ejecutar el laboratorio.

## Instalación

1. Cloná el proyecto y entrá en la carpeta:

   ```bash
   git clone https://github.com/frenchita/git-merge-conflict-lab.git
   cd git-merge-conflict-lab
   ```

2. Desde la raíz, creá el repositorio de práctica y entrá en él:

   ```bash
   bash setup.sh
   cd lab
   ```

   El script crea los commits con una identidad local de ejemplo. Si ya existe `lab`, se detiene sin sobrescribirla.

## Configuración

`.env.example` es el resultado esperado por el verificador, no un archivo que tengas que cargar en la terminal ni copiar a `.env`. Su única variable, `FEATURE_FLAGS`, toma los valores del ejercicio: `search` viene del commit base, `export` de `main` y `audit` de `topic`. No hay secretos ni valores que completar.

## Ejecutar el laboratorio

Desde `lab`, iniciá el merge. Es esperable que este comando termine con un conflicto de contenido en `settings.env`:

```bash
git merge --no-commit topic
```

La salida esperada incluye:

```text
CONFLICT (content): Merge conflict in settings.env
```

Reemplazá todo el contenido de `lab/settings.env` (desde esta terminal, `settings.env`) por esta línea, con un salto de línea al final:

```bash
FEATURE_FLAGS=search,export,audit
```

Prepará el archivo y verificá la resolución:

```bash
git add -- settings.env
git status --short
git diff --cached -- settings.env
bash ../verify.sh
```

La última línea esperada es:

```text
Ready to commit.
```

Si falla alguna comprobación, corregila antes de hacer el commit. Cuando pase, confirmá el merge:

```bash
git commit -m "Merge topic and keep both flags"
```

## Comprobar el resultado

```bash
git status --short
git rev-parse --verify HEAD^2 >/dev/null && git show HEAD:settings.env
```

El estado tiene que estar limpio. La segunda línea de comandos solo muestra el archivo si el commit tiene un segundo padre. Salida visible esperada:

```text
FEATURE_FLAGS=search,export,audit
```

## Estructura del proyecto

```text
.
├── README.md         Guía para ejecutar el laboratorio.
├── .env.example      Resultado exacto esperado para settings.env.
├── .gitattributes    Mantiene los finales LF en los scripts y el resultado esperado.
├── .gitignore        Excluye el repositorio local de práctica y archivos .env.
├── setup.sh          Genera las ramas y los commits dentro de lab.
└── verify.sh         Comprueba el índice antes de confirmar el merge.
```

## Solución de problemas

- `File exists`: el setup no reutiliza `lab`. Usá el laboratorio existente si es el correcto o cloná el proyecto en otra carpeta para arrancar de cero.
- `CONFLICT (content): Merge conflict in settings.env`: es la salida esperada del merge. Editá `settings.env` y seguí con el paso de preparación.
- `Unmerged entries remain.`: todavía falta preparar alguna resolución. Revisá el estado y agregá solo los archivos ya resueltos con el paso de arriba.
- `No merge in progress.`: ejecutá el verificador desde `lab` después de iniciar el merge y antes de confirmarlo. Si ya hiciste el commit, usá la comprobación del resultado.
- `Staged settings.env does not match .env.example.`: revisá el diff del verificador. Dejá una sola asignación, el orden de valores indicado y un salto de línea al final. Guardá y volvé a preparar el archivo antes de repetir el chequeo.

## Licencia

Dominio público ([The Unlicense](https://unlicense.org)). Podés usar, copiar, modificar, distribuir y vender este código, para lo que quieras, sin pedir permiso y sin nombrar al autor. Ver [LICENSE](LICENSE).

---

📖 Tutorial completo: https://danielsegovia.com/tutoriales/resolver-conflicto-merge-git/
