<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">



<xsl:template name="senderReceiver">
<div>

<!--<xsl:choose>
		<xsl:when test="notification_data/user_for_printing">
			<div> 
				<xsl:attribute name="style">
					<xsl:call-template name="listStyleCss" />
				</xsl:attribute>
				<p>
				<strong><xsl:value-of select="notification_data/user_for_printing/name"/></strong><br />
				<xsl:value-of select="notification_data/user_for_printing/address1"/><br />
				<xsl:value-of select="notification_data/user_for_printing/address2"/><br />
				<xsl:value-of select="notification_data/user_for_printing/address3"/><br />
				<xsl:value-of select="notification_data/user_for_printing/address4"/><br />
				<xsl:value-of select="notification_data/user_for_printing/address5"/><br />
				<xsl:value-of select="notification_data/user_for_printing/city"/>&#160;<xsl:value-of select="notification_data/user_for_printing/postal_code"/><br />
				<xsl:value-of select="notification_data/user_for_printing/state"/>&#160;<xsl:value-of select="notification_data/user_for_printing/country"/><br />
				</p>
			</div>
		</xsl:when>
		<xsl:when test="notification_data/receivers/receiver/user">
			<xsl:for-each select="notification_data/receivers/receiver/user">
		<xsl:attribute name="style">
			<xsl:call-template name="listStyleCss" />
		</xsl:attribute>
		<div>
			<p>
			<b><xsl:value-of select="last_name"/>&#160;<xsl:value-of select="first_name"/></b><br />
			<xsl:value-of select="user_address_list/user_address/line1"/><br />
			<xsl:value-of select="user_address_list/user_address/line2"/><br />
			<xsl:value-of select="user_address_list/user_address/city"/>&#160;<xsl:value-of select="user_address_list/user_address/postal_code"/><br />
			<xsl:value-of select="user_address_list/user_address/state_province"/>&#160;<xsl:value-of select="user_address_list/user_address/country"/><br />
			</p>
		</div>
		</xsl:for-each>

		</xsl:when>
		<xsl:otherwise>

		</xsl:otherwise>
	</xsl:choose>-->


	<xsl:for-each select="notification_data/organization_unit">
		<div id="organizationAddress">
			<p>
			<xsl:value-of select="name"/><br />
			<xsl:value-of select="address/line1"/><br />
			<xsl:value-of select="address/line2"/><br />
			<xsl:value-of select="address/city"/>&#160;<xsl:value-of select="address/state_province"/>&#160;&#160;<xsl:value-of select="address/postal_code"/><br />
			</p>
		</div>
	</xsl:for-each>
</div>
</xsl:template>
</xsl:stylesheet>