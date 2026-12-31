#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Scope On'
EDITOR = 'ASCII'
ANIO = 1983
REPOSITORIO = 'https://github.com/antxiko/ScopeOn-disassembly'
SHA1 = 'c73d4c27aa2b0fb946e398323bd67d9e53c4f9ef'
TAM = 16384
CODIGO = 5932
DATOS = 10452
RUTINAS = 247
INSTRUCCIONES = 2715
COMENTARIOS = 1236


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Scope On</em> es un juego de ASCII de 1983 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Scope On</em> is a 1983 ASCII game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Scope On - desensamblado comentado',
        'claim': 'Una nave, siete enemigos con nombre y <b>49 oleadas</b>, de <b>Takeshi Miyaji</b>. Dentro se qued&oacute; un '
                 'trozo de <b>su c&oacute;digo fuente</b> y una m&uacute;sica que no suena nunca.',
        'ficha': ['<b>ASCII, 1983</b>', 'de <b>Takeshi Miyaji</b>', '<b>16 KB</b>', '<b>MSX</b>', 'Volcado <b>c73d4c27...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Scope On - commented disassembly',
        'claim': 'A ship, seven enemies with names and <b>49 waves</b>, by <b>Takeshi Miyaji</b>. A piece of <b>his source '
                 'code</b> was left inside, and a tune that never plays.',
        'ficha': ['<b>ASCII, 1983</b>', 'by <b>Takeshi Miyaji</b>', '<b>16 KB</b>', '<b>MSX</b>', 'Dump <b>c73d4c27...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the ship, the points and the lives',
   'la nave, los puntos y las vidas'),
  ('THE-ENEMIES.html',
   'LOS-ENEMIGOS.html',
   'The enemies',
   'Los enemigos',
   'the seven of them, and how they move',
   'los siete, y c&oacute;mo se mueven'),
  ('THE-WAVES.html', 'LAS-OLEADAS.html', 'The waves', 'Las oleadas', 'all 49, one by one', 'las 49, una a una'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'nine, one of them never heard',
   'nueve, uno de ellos in&eacute;dito')],
 [('SECRETS.html',
   'SECRETOS.html',
   'What was left inside',
   'Lo que se qued&oacute; dentro',
   'source code, and a list of programs',
   'c&oacute;digo fuente, y una lista de programas')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'enemigos.png'
