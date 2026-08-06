<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">



<xsl:template name="toWhomIsConcerned">

	<xsl:for-each select="notification_data">
		<xsl:choose>
			<xsl:when test="general_data/letter_type='FulReturnReceiptLetter'">
				<p><strong>@@dear@@&#160;<xsl:value-of select="user_for_printing/first_name"/>&#160;<xsl:value-of select="user_for_printing/last_name"/></strong></p>
			</xsl:when>

			<xsl:when test="general_data/letter_type='FulLoanReceiptLetter'">
				<p><strong>@@dear@@&#160;<xsl:value-of select="user_for_printing/first_name"/>&#160;<xsl:value-of select="user_for_printing/last_name"/></strong></p>
			</xsl:when>
			<xsl:otherwise>
				<p><strong>@@dear@@ &#160;<xsl:value-of select="receivers/receiver/user/first_name"/>&#160;<xsl:value-of select="receivers/receiver/user/last_name"/></strong></p>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:for-each>

</xsl:template>

<xsl:template name="acq_hello">

	<xsl:for-each select="notification_data">
		<p><strong>Hello&#160;<xsl:value-of select="receivers/receiver/user/first_name"/>,</strong></p>
	</xsl:for-each>

</xsl:template>

</xsl:stylesheet>