<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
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
					<xsl:call-template name="bodyStyleCss" />
					<!-- style.xsl -->
				</xsl:attribute>
				<xsl:call-template name="head" />
				<!-- header.xsl -->

			    
					
						<p>

							@@header@@

						</p>
					
				

				<div class="messageArea">
					<div class="messageBody">
						

							
								<xsl:if test="notification_data/recall_cancelled = 'true'">

									<p>
										<strong>@@recall_cancel_message@@</strong>
									</p>

								</xsl:if>
								<xsl:if test="notification_data/recall_cancelled != 'true'">
									<p>
										<strong>@@recall_message@@</strong>
									</p>
								</xsl:if>		

						
							
								
								
								
								
							


							
								<p>@@title@@: <strong><xsl:value-of select="notification_data/request/display/title"/></strong></p>
								<p>@@author@@: <xsl:value-of select="notification_data/request/display/author"/></p>
								<p>@@old_due_date@@: <xsl:value-of select="notification_data/original_due_date"/></p>
								<p>@@due_date@@: <xsl:value-of select="notification_data/request/due_date"/></p>
							


                		
                        <br/>
                		

						    <strong>
								<p>@@request_id@@</p>
                                <p>
									<xsl:value-of select="notification_data/request/external_request_id" />
								</p>
                                </strong>
							



						
                        <br/>


						

							
								<p>@@signature@@</p>
							
							
								<p>
									<xsl:value-of select="notification_data/library/name" />
								</p>
							
							<xsl:if test="notification_data/library/address/line1 !=''">
								
									<p>
										<xsl:value-of select="notification_data/library/address/line1" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/library/address/line2 !=''">
								
									<p>
										<xsl:value-of select="notification_data/library/address/line2" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/library/address/line3 !=''">
								
									<p>
										<xsl:value-of select="notification_data/library/address/line3" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/library/address/line4 !=''">
								
									<p>
										<xsl:value-of select="notification_data/library/address/line4" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/library/address/line5 !=''">
								
									<p>
										<xsl:value-of select="notification_data/library/address/line5" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/library/address/city !=''">
								
									<p>
										<xsl:value-of select="notification_data/library/address/city" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/library/address/country !=''">
								
									<p>
										<xsl:value-of select="notification_data/library/address/country" />
									</p>
								

							</xsl:if>
						
					</div>
				</div>
				<xsl:call-template name="lastFooter" />
				<!-- footer.xsl -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>
