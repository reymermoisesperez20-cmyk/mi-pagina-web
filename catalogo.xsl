<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

	<xsl:output method="html" encoding="UTF-8" indent="yes"/>

	<xsl:template match="/">

		<html lang="es">
			<head>
				<meta charset="UTF-8"/>
				<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
				<title>Catálogo TechStore</title>
				<link rel="stylesheet" href="styles.css"/>
			</head>

			<body>

				<header>
					<h1>TechStore</h1>
					<p>Los mejores productos tecnológicos</p>
				</header>

				<nav>
					<a href="index.html">Inicio</a>
					<a href="about.html">Nosotros</a>
					<a href="catalog.html">Catálogo</a>
					<a href="contact.html">Contacto</a>
				</nav>

				<main>
					<section>
						<h2>Nuestro catálogo de productos</h2>
						<p>Descubre nuestros productos y sus precios.</p>

						<div class="catalogo">

							<xsl:for-each select="productos/producto">

								<article class="producto">

									<div class="producto-icono">
										<xsl:choose>
											<xsl:when test="id='1'">💻</xsl:when>
											<xsl:when test="id='2'">📱</xsl:when>
											<xsl:when test="id='3'">📲</xsl:when>
											<xsl:when test="id='4'">🎧</xsl:when>
											<xsl:when test="id='5'">⌨️</xsl:when>
											<xsl:otherwise>🖱️</xsl:otherwise>
										</xsl:choose>
									</div>

									<h3>
										<xsl:value-of select="nombre"/>
									</h3>

									<p class="categoria">
										<xsl:value-of select="categoria"/>
									</p>

									<p class="precio">
										RD$ <xsl:value-of select="precio"/>
									</p>

									<p>
										Unidades disponibles:
										<xsl:value-of select="cantidad"/>
									</p>

									<span class="disponible">
										Disponible
									</span>

								</article>

							</xsl:for-each>

						</div>
					</section>
				</main>

				<footer>
					<p>© 2026 TechStore - Todos los derechos reservados.</p>
				</footer>

			</body>
		</html>

	</xsl:template>
</xsl:stylesheet>
