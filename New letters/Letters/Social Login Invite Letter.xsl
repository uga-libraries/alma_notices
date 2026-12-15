<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:include href="header.xsl" />
<xsl:include href="senderReceiver.xsl" />
<xsl:include href="mailReason.xsl" />
<xsl:include href="footer.xsl" />
<xsl:include href="style.xsl" />
<xsl:include href="recordTitle.xsl" />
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
          <xsl:call-template name="bodyStyleCss" /><!-- style.xsl -->
        </xsl:attribute>
			<xsl:call-template name="head" /> <!-- header.xsl -->
			<xsl:call-template name="senderReceiver" /> <!-- SenderReceiver.xsl -->
			<br />
			<xsl:call-template name="toWhomIsConcerned" /> <!-- mailReason.xsl -->
			<div class="messageArea">
				<div class="messageBody">
					
		              
		              	<p>
							@@bodyTextBeforeLink@@
							<a>
		                        <xsl:attribute name="href">
		                          <xsl:value-of select="notification_data/attach_social_account_url" />
		                        </xsl:attribute>
								@@linkLabel@@</a>
							@@bodyTextAfterLink@@
		                </p>
		              
		              
		              	<p>
							@@line2@@
		                </p>
		              
		            
					
						
							<p>@@signature@@</p>
						
						
							<p>
								<xsl:value-of select="notification_data/institution/name" />
							</p>
						
						<xsl:if test="notification_data/institution/address/line1 !=''">
							
								<p>
									<xsl:value-of select="notification_data/institution/address/line1" />
								</p>
							
						</xsl:if>
						<xsl:if test="notification_data/institution/address/line2 !=''">
							
								<p>
									<xsl:value-of select="notification_data/institution/address/line2" />
								</p>
							
						</xsl:if>
						<xsl:if test="notification_data/institution/address/line3 !=''">
							
								<p>
									<xsl:value-of select="notification_data/institution/address/line3" />
								</p>
							
						</xsl:if>
						<xsl:if test="notification_data/institution/address/line4 !=''">
							
								<p>
									<xsl:value-of select="notification_data/institution/address/line4" />
								</p>
							
						</xsl:if>
						<xsl:if test="notification_data/institution/address/line5 !=''">
							
								<p>
									<xsl:value-of select="notification_data/institution/address/line5" />
								</p>
							
						</xsl:if>
						<xsl:if test="notification_data/institution/address/city !=''">
							
								<p>
									<xsl:value-of select="notification_data/institution/address/city" />
								</p>
							
						</xsl:if>
						<xsl:if test="notification_data/institution/address/country !=''">
							
								<p>
									<xsl:value-of select="notification_data/institution/address/country" />
								</p>
							
						</xsl:if>
					
		          </div>
				</div>
			<xsl:call-template name="lastFooter" /> <!-- footer.xsl -->
		</body>
	</html>
</xsl:template>
</xsl:stylesheet>