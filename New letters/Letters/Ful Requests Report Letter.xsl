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

				
				
						<p>
							@@dear@@<br />
							@@please_find_below@@<br /><br />
						</p>
					

					<xsl:if test="notification_data/non_active_requests/ful_request_interpated">
					
						<p>@@not_active@@</p>
					
					
						<p>@@not_active_description@@</p>
					
					
						<p>
							
							<xsl:attribute name="style">
								<xsl:call-template name="mainTableStyleCss" /> <!-- style.xsl -->
							</xsl:attribute>
								
								<xsl:attribute name="style">
									<xsl:call-template name="headerTableStyleCss" /> <!-- style.xsl -->
								</xsl:attribute>
									@@type@@
									@@title@@
									@@author@@
									@@place_in_queue@@
									@@pickup_location@@
								
								<xsl:for-each select="notification_data/non_active_requests/ful_request_interpated">
								
									<p><xsl:value-of select="request_type_display"/></p>
									<p><xsl:value-of select="title_display"/></p>
									<p><xsl:value-of select="author_display"/></p>
									<p><xsl:value-of select="place_in_queue"/></p>
									<p><xsl:value-of select="pickup_location_display"/></p>
								
								</xsl:for-each>
							<hr/><br />
						</p>
					
					</xsl:if>
					<xsl:if test="notification_data/process_requests/ful_request_interpated">
					
						<p>@@in_process@@</p>
					
					
						<p>@@in_process_description@@</p>
					
					
						<p>
							
							<xsl:attribute name="style">
								<xsl:call-template name="mainTableStyleCss" /> <!-- style.xsl -->
							</xsl:attribute>
								
								<xsl:attribute name="style">
									<xsl:call-template name="headerTableStyleCss" /> <!-- style.xsl -->
								</xsl:attribute>
									@@type@@
									@@title@@
									@@author@@
									@@status@@
									@@pickup_location@@
								

								<xsl:for-each select="notification_data/process_requests/ful_request_interpated">
								
									<p><xsl:value-of select="request_type_display"/></p>
									<p><xsl:value-of select="title_display"/></p>
									<p><xsl:value-of select="author_display"/></p>
									<p><xsl:value-of select="request_status_display"/></p>
									<p><xsl:value-of select="pickup_location_display"/></p>
								
								</xsl:for-each>
							<hr/><br />
						</p>
					
					</xsl:if>

					<xsl:if test="notification_data/hold_shelf_requests/ful_request_interpated">
					
						<p>@@on_hold_shelf@@</p>
					
					
						<p>@@on_hold_shelf_description@@</p>
					
					
						<p>
							
							<xsl:attribute name="style">
								<xsl:call-template name="mainTableStyleCss" /> <!-- style.xsl -->
							</xsl:attribute>
								
								<xsl:attribute name="style">
									<xsl:call-template name="headerTableStyleCss" /> <!-- style.xsl -->
								</xsl:attribute>
									@@type@@
									@@title@@
									@@author@@
									@@status@@
									@@pickup_location@@
								
								<xsl:for-each select="notification_data/hold_shelf_requests/ful_request_interpated">
								
									<p><xsl:value-of select="request_type_display"/></p>
									<p><xsl:value-of select="title_display"/></p>
									<p><xsl:value-of select="author_display"/></p>
									<p><xsl:value-of select="request_status_display"/></p>
									<p><xsl:value-of select="pickup_location_display"/></p>
								
								</xsl:for-each>
							<hr/><br />
						</p>
					
					</xsl:if>
				

				<xsl:call-template name="lastFooter" /> <!-- footer.xsl -->
			</body>
	</html>
</xsl:template>

</xsl:stylesheet>