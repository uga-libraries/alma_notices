<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">



<xsl:template name="head">
<div>
	<xsl:attribute name="style">
		<xsl:call-template name="headerTableStyleCss" /> <!-- style.xsl -->
	</xsl:attribute>
	<!-- LOGO INSERT -->

	<xsl:attribute name="style">
		<xsl:call-template name="headerLogoStyleCss" /> <!-- style.xsl -->
	</xsl:attribute>
		<div id="mailHeader">
              <div id="logoContainer" class="alignLeft">
                    <img src="cid:logo.jpg" alt="logo for UGA University Libraries"/>
               </div>
		</div>

<!-- END OF LOGO INSERT -->

  <xsl:for-each select="notification_data/general_data">
		<h1><xsl:value-of select="letter_name"/></h1>
	<div id="todaysDate">
		<xsl:value-of select="current_date"/>
	</div>
  </xsl:for-each>

</div>


</xsl:template>

<xsl:template name="purchase_status">
<div>
	<xsl:attribute name="style">
		<xsl:call-template name="headerTableStyleCss" /> <!-- style.xsl -->
	</xsl:attribute>
	<!-- LOGO INSERT -->
	
	<xsl:attribute name="style">
		<xsl:call-template name="headerLogoStyleCss" /> <!-- style.xsl -->
	</xsl:attribute>
		<div id="mailHeader">
              <div id="logoContainer" class="alignLeft">
                    <img src="cid:logo.jpg" alt="logo for UGA University Libraries"/>
               </div>
		</div>
<!-- END OF LOGO INSERT -->


  <xsl:for-each select="notification_data/general_data">
		<h1>Alma Purchase Request Status Update</h1>
	<div id="todaysDate">
		<xsl:value-of select="current_date"/>
	</div>
  </xsl:for-each>

</div>


</xsl:template>

</xsl:stylesheet>