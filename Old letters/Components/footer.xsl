<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">


<xsl:template name="salutation">
</xsl:template>

<xsl:template name="lastFooter">
	<table id="footerComponent">
	<xsl:attribute name="style">
		<xsl:call-template name="footerTableStyleCss" /> <!-- style.xsl -->
	</xsl:attribute>
	<tr>
	<xsl:for-each select="notification_data/organization_unit">

		<xsl:attribute name="style">
			<xsl:call-template name="listStyleCss" /> <!-- style.xsl -->
		</xsl:attribute>
			<td align="center"><xsl:value-of select="name"/>&#160;<xsl:value-of select="line1"/>&#160;<xsl:value-of select="line2"/>&#160;<xsl:value-of select="city"/>&#160;<xsl:value-of select="postal_code"/>&#160;<xsl:value-of select="country"/></td>

	</xsl:for-each>
	</tr>
	</table>
</xsl:template>

<xsl:template name="contactUs">
<table align="left">
  <tr>
  <td align="left">
  <a>
<xsl:for-each select="notification_data">
  <xsl:choose>
     <xsl:when test="item_loans/item_loan/library_name='Miller Learning Center'">
        <xsl:attribute name="href">
                    <xsl:call-template name="replace-string">
                    <xsl:with-param name="text" select="general_data/address_from"/>
                    <xsl:with-param name="replace" select="'maincirc'" />
                    <xsl:with-param name="with" select="'mailto:mlctechinfo'"/>
                    </xsl:call-template>
                    </xsl:attribute>
      </xsl:when>

      <xsl:when test="item_loans/item_loan/library_name='Curriculum Materials Library'">
        <xsl:attribute name="href">
                    <xsl:call-template name="replace-string">
                    <xsl:with-param name="text" select="general_data/address_from"/>
                    <xsl:with-param name="replace" select="'maincirc'" />
                    <xsl:with-param name="with" select="'mailto:cml'"/>
                    </xsl:call-template>
                    </xsl:attribute>
      </xsl:when>

      <xsl:when test="item_loans/item_loan/library_name='Science Library'">
        <xsl:attribute name="href">
                    <xsl:call-template name="replace-string">
                    <xsl:with-param name="text" select="general_data/address_from"/>
                    <xsl:with-param name="replace" select="'maincirc'" />
                    <xsl:with-param name="with" select="'mailto:science'"/>
                    </xsl:call-template>
                    </xsl:attribute>
      </xsl:when>

      <xsl:when test="item_loans/item_loan/library_name='Media, Main Library'">
        <xsl:attribute name="href">
                    <xsl:call-template name="replace-string">
                    <xsl:with-param name="text" select="general_data/address_from"/>
                    <xsl:with-param name="replace" select="'maincirc'" />
                    <xsl:with-param name="with" select="'mailto:mediadep'"/>
                    </xsl:call-template>
                    </xsl:attribute>
      </xsl:when>

      <xsl:otherwise>
                    <xsl:attribute name="href">
                    <xsl:call-template name="replace-string">
                    <xsl:with-param name="text" select="general_data/address_from"/>
                    <xsl:with-param name="replace" select="'maincirc'" />
                    <xsl:with-param name="with" select="'mailto:maincirc'"/>
                    </xsl:call-template>
                    </xsl:attribute>
          </xsl:otherwise>
  </xsl:choose>            
                 @@contact_us@@
</xsl:for-each>
  </a>
  </td>
  </tr>
</table>
</xsl:template>

<xsl:template name="myAccount">
<table align="right">
     <tr>
     <td align="right">
     <a>
          <xsl:attribute name="href">
               @@email_my_account@@
          </xsl:attribute>
	       @@my_account@@
     </a>
     </td>
     </tr>
</table>
</xsl:template>

<xsl:template name="replace-string">
                <xsl:param name="text"/>
                <xsl:param name="replace"/>
                <xsl:param name="with"/>
                <xsl:choose>
                        <xsl:when test="contains($text,$replace)">
                                <xsl:value-of select="substring-before($text,$replace)"/>
                                <xsl:value-of select="$with"/>
                                <xsl:call-template name="replace-string">
                                        <xsl:with-param name="text" select="substring-after($text,$replace)"/>
                                        <xsl:with-param name="replace" select="$replace"/>
                                        <xsl:with-param name="with" select="$with"/>
                                </xsl:call-template>
                        </xsl:when>
                        <xsl:otherwise>
                                <xsl:value-of select="$text"/>
                        </xsl:otherwise>
                </xsl:choose>

</xsl:template>

</xsl:stylesheet>