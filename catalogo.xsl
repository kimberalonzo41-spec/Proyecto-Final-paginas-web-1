<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
    
    <xsl:template match="/">
        <table aria-label="Catálogo corporativo de activos tecnológicos">
            <thead>
                <tr>
                    <th scope="col">Código SKU</th>
                    <th scope="col">Activo / Descripción</th>
                    <th scope="col">Categoría</th>
                    <th scope="col">Proveedor Global</th>
                    <th scope="col">Stock Disponible</th>
                    <th scope="col">Garantía</th>
                    <th scope="col">Precio Unitario</th>
                </tr>
            </thead>
            <tbody>
                <xsl:for-each select="inventario/producto">
                    <tr>
                        <td><strong><xsl:value-of select="codigo"/></strong></td>
                        <td><xsl:value-of select="nombre"/></td>
                        <td><xsl:value-of select="categoria"/></td>
                        <td><xsl:value-of select="proveedor"/></td>
                        <td><xsl:value-of select="stock"/></td>
                        <td><xsl:value-of select="garantia"/></td>
                        <td><strong><xsl:value-of select="precio"/></strong></td>
                    </tr>
                </xsl:for-each>
            </tbody>
        </table>
    </xsl:template>
</xsl:stylesheet>