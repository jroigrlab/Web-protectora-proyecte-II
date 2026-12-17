<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:template match="/">
<html lang="ca">
<head>
    <meta charset="UTF-8"/>
    <title>Refugi Amic - Fitxes veterinàries</title>
    <link rel="icon" type="image/png" href="img/logo1.png"/>
    <link rel="stylesheet" href="CSS/normalize.css"/>
    <link rel="stylesheet" href="CSS/styles.css"/>
</head>
<body>

    <header class="site-header">
        <div class="contenedor barra">
            <a href="index.html">
                <img src="img/logo.png" alt="Logo Refugi Amic" class="logo-header"/>
            </a>
            <nav class="navegacion">
                <a href="index.html">Inici</a>
                <a href="adopta.html">Adopta</a>
                <a href="histories.html">Històries de vida</a>
                <a href="fitxes.xsl" class="activo">Fitxes veterinàries</a>
                <a href="contacte.html">Contacte</a>
            </nav>
        </div>
    </header>

    <main class="contenedor">
        <section class="fila-dos-columnas">
            <div class="columna-texto">
                <span class="etiqueta">Atenció sanitària integral</span>
                <h1>Cuidem la seva salut</h1>
                <p>Garantim el benestar físic de cada animal amb revisions periòdiques, vacunació al dia i un seguiment veterinari personalitzat.</p>
                <br/>
                <a href="#llistat-fitxes" class="boton boton-azul">Consultar fitxes</a>
            </div>
            <div class="columna-imagen">
                <img src="img/veterinario.jpg" alt="Revisió veterinària"/>
            </div>
        </section>

        <!-- Serveis veterinaris -->
        <h3>Serveis veterinaris</h3>
        <section class="grid-cuatro-columnas">
            <div class="tarjeta-servicio">
                <h4>Vacunació</h4>
                <p class="subtitulo-tarjeta">Protocol complet anual i desparasitació interna i externa.</p>
            </div>
            <div class="tarjeta-servicio">
                <h4>Microxip</h4>
                <p class="subtitulo-tarjeta">Identificació oficial i registre abans de formalitzar l'adopció.</p>
            </div>
            <div class="tarjeta-servicio">
                <h4>Esterilització</h4>
                <p class="subtitulo-tarjeta">Cirurgia preventiva per fomentar la tinença responsable.</p>
            </div>
            <div class="tarjeta-servicio">
                <h4>Revisions</h4>
                <p class="subtitulo-tarjeta">Analítiques generals i control de pes i salut dental.</p>
            </div>
        </section>

        <!-- Consulta de fitxes sanitàries generades des de l'XML -->
        <div id="llistat-fitxes">
            <h3>Consulta de fitxes sanitàries</h3>
            <hr class="linea-separadora"/>
        </div>

        <section class="grid-tres-columnas">
            <xsl:for-each select="mascotes/mascota">
                <div class="tarjeta">
                    <!-- Foto (opcional al DTD) -->
                    <xsl:if test="foto">
                        <img src="img/{foto}" alt="{nom}"/>
                    </xsl:if>

                    <!-- Estat segons si l'última visita té alta = true o false -->
                    <xsl:choose>
                        <xsl:when test="visites/visita[last()]/alta = 'true'">
                            <span class="etiqueta-estado">Apte (Alta)</span>
                        </xsl:when>
                        <xsl:otherwise>
                            <span class="etiqueta-estado" style="background-color: #fef3c7; color: #d97706;">En seguiment</span>
                        </xsl:otherwise>
                    </xsl:choose>

                    <!-- Nom i ID -->
                    <h3>FITXA #<xsl:value-of select="@id"/> - <xsl:value-of select="nom"/></h3>
                    <p class="subtitulo-tarjeta">
                        Xip: <xsl:value-of select="xip"/> • <xsl:value-of select="especie"/> (<xsl:value-of select="raca"/>)
                    </p>

                    <!-- Dades físiques -->
                    <p style="font-size: 13px;">
                        <strong>Sexe:</strong> <xsl:value-of select="@sexe"/> | 
                        <strong>Edat:</strong> <xsl:value-of select="edat"/> anys | 
                        <strong>Pes:</strong> <xsl:value-of select="pes"/> kg<br/>
                        <strong>Cabell:</strong> <xsl:value-of select="@tipuscabell"/>
                        <xsl:if test="color">
                            | <strong>Color:</strong> <xsl:value-of select="color"/>
                        </xsl:if>
                        | <strong>Pedigree:</strong> 
                        <xsl:choose>
                            <xsl:when test="pedigree = 'true'">Sí</xsl:when>
                            <xsl:otherwise>No</xsl:otherwise>
                        </xsl:choose>
                    </p>

                    <hr class="linea-separadora" style="margin-top: 10px; margin-bottom: 10px;"/>

                    <!-- Vacunes -->
                    <p style="font-size: 13px; margin-bottom: 5px;"><strong>Vacunes:</strong></p>
                    <ul style="font-size: 12px; padding-left: 18px; margin-top: 0;">
                        <xsl:for-each select="vacunes/vacuna">
                            <li>
                                <xsl:value-of select="nom"/> (Pròxima: <xsl:value-of select="dataproperaadministracio"/>)
                            </li>
                        </xsl:for-each>
                    </ul>

                    <!-- Visites -->
                    <p style="font-size: 13px; margin-bottom: 5px;"><strong>Última visita:</strong></p>
                    <xsl:for-each select="visites/visita">
                        <p style="font-size: 12px; margin-top: 0; color: #475569;">
                            [<xsl:value-of select="data"/>] <xsl:value-of select="motiuconsulta"/>: 
                            <em><xsl:value-of select="diagnostic"/></em> (<xsl:value-of select="tractament"/>)
                        </p>
                    </xsl:for-each>

                    <!-- Propietari -->
                    <p style="font-size: 12px; background-color: #f1f5f9; padding: 8px; border-radius: 8px;">
                        <strong>Propietari:</strong> <xsl:value-of select="propietari/nom"/>&#160;<xsl:value-of select="propietari/cognom"/><br/>
                        <strong>Ciutat:</strong> <xsl:value-of select="propietari/adreca/ciutat"/><br/>
                        <strong>Telèfon:</strong> 
                        <xsl:for-each select="propietari/telefons/telefon">
                            <xsl:value-of select="."/>
                            <xsl:if test="position() != last()"> / </xsl:if>
                        </xsl:for-each>
                    </p>

                    <a href="contacte.html" class="boton boton-azul boton-ancho">Sol·licitar historial</a>
                </div>
            </xsl:for-each>
        </section>
    </main>

    <footer class="site-footer">
        <div class="contenedor footer-contenido">
            <div class="footer-info">
                <img src="img/logo.png" alt="Logo Refugi Amic" class="logo-header"/>
                <p>© 2026 Refugi Amic. Tots els drets reservats.</p>
            </div>
            <nav class="navegacion">
                <a href="index.html">Inici</a>
                <a href="adopta.html">Adopta</a>
                <a href="histories.html">Històries de vida</a>
                <a href="fitxes.xsl">Fitxes veterinàries</a>
                <a href="contacte.html">Contacte</a>
            </nav>
        </div>
    </footer>

</body>
</html>
</xsl:template>

</xsl:stylesheet>