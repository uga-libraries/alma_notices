<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">



<xsl:template name="toWhomIsConcerned">
<table id="mailReasonComponent" cellspacing="0" cellpadding="5" border="0">
	<tr>
<td>

<xsl:for-each select="notification_data">
<xsl:choose>
<xsl:when test="general_data/letter_type='FulReturnReceiptLetter'">
<strong>@@dear@@&#160;<xsl:value-of select="user_for_printing/first_name"/>&#160;<xsl:value-of select="user_for_printing/last_name"/></strong>
</xsl:when>

 <xsl:when test="general_data/letter_type='FulLoanReceiptLetter'">
      <strong>@@dear@@&#160;<xsl:value-of select="user_for_printing/first_name"/>&#160;<xsl:value-of select="user_for_printing/last_name"/></strong>
 </xsl:when>
<xsl:otherwise>
<strong>@@dear@@&#160;<xsl:value-of select="receivers/receiver/user/first_name"/>&#160;<xsl:value-of select="receivers/receiver/user/last_name"/></strong>
</xsl:otherwise>
</xsl:choose>
</xsl:for-each>
</td>
</tr>
</table>


</xsl:template>

<xsl:template name="acq_hello">
<table cellspacing="0" cellpadding="5" border="0">
	<tr>
<td>

<xsl:for-each select="notification_data">
<strong>Hello&#160;<xsl:value-of select="receivers/receiver/user/first_name"/>,</strong>
</xsl:for-each>
</td>
</tr>
</table>


</xsl:template>

</xsl:stylesheet>