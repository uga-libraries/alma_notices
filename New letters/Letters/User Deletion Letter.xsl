<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:include href="header.xsl" />
<xsl:include href="senderReceiver.xsl" />
<xsl:include href="mailReason.xsl" />
<xsl:include href="footer.xsl" />
<xsl:include href="style.xsl" />

<xsl:template match="/">
	<html>
			<xsl:if test="notification_data/languages/string">
				<xsl:attribute name="lang">
					<xsl:value-of select="notification_data/languages/string"/>
				</xsl:attribute>
			</xsl:if>

		<head>
				<title>
					<xsl:value-of select="notification_data/general_data/subject"/>
				</title>

		<xsl:call-template name="generalStyle" />
		</head>

			<body>
			<xsl:attribute name="style">
				<xsl:call-template name="bodyStyleCss" /> <!-- style.xsl -->
			</xsl:attribute>

				<xsl:call-template name="head" /> <!-- header.xsl -->
				<xsl:call-template name="senderReceiver" /> <!-- SenderReceiver.xsl -->

				<br />
				<xsl:call-template name="toWhomIsConcerned" /> <!-- mailReason.xsl -->
				
				
				<p>
				@@notification_message@@
				</p>
				

					<ol>
					<xsl:for-each select="notification_data/fines_fees/user_fines_fees">
					
						<li>@@fee_type@@: <xsl:value-of select="fine_fee_type_display"/><br/>
						@@fee_owner@@: <xsl:value-of select="owner"/><br/>
						@@fee_amount@@: <xsl:value-of select="fine_fee_ammount/normalized_sum"/>&#160;<xsl:value-of select="fine_fee_ammount/currency"/><br/>
						@@title@@: <xsl:value-of select="item_title"/><br/>
						@@comment@@: <xsl:value-of select="fine_comment"/></li>
					
					</xsl:for-each>
					</ol>
				
				<br />
				

						<p>@@sincerely@@</p>
						<p>@@department@@</p>

				
				
				<br />

				<xsl:call-template name="lastFooter" /> <!-- footer.xsl -->
			</body>
	</html>
</xsl:template>

</xsl:stylesheet>