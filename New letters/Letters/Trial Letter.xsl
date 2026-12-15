<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:include href="header.xsl" />
  <xsl:include href="senderReceiver.xsl" />
  <xsl:include href="mailReason.xsl" />
  <xsl:include href="footer.xsl" />
  <xsl:include href="style.xsl" />

  <xsl:variable name="conta1">0</xsl:variable>
  <xsl:variable name="stepType" select="/notification_data/request/work_flow_entity/step_type" />
  <xsl:variable name="externalRequestId" select="/notification_data/external_request_id" />
  <xsl:variable name="externalSystem" select="/notification_data/external_system" />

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
        <xsl:call-template name="senderReceiver" />
        <!-- SenderReceiver.xsl -->
		<xsl:call-template name="toWhomIsConcerned" /> <!-- mailReason.xsl -->
        <div class="messageArea">
          <div class="messageBody">
            
				
					<p>@@introduction_body_thanks@@ : <xsl:value-of select="notification_data/trial/title" /> .</p>
				
				
					<p>@@link@@ :
					<a>
                        <xsl:attribute name="href">
                          <xsl:value-of select="notification_data/participant_url" />
                        </xsl:attribute>
						<xsl:value-of select="notification_data/trial/title" />
					</a>
					</p>
				
				<xsl:if  test="notification_data/trial/electronic_collection != ''" >
					
						<p>@@linkToCollection@@ :
						<a>
                        	<xsl:attribute name="href">
                          	  <xsl:value-of select="notification_data/trial/electronic_collection" />
                        	</xsl:attribute>
							<xsl:value-of select="notification_data/poline_description" />
						</a>
						</p>
					
				</xsl:if>
					
						<p>@@schedule@@ <xsl:value-of select="notification_data/trial/start_date" />  - <xsl:value-of select="notification_data/trial/end_date" />  .</p>
					
					<xsl:choose >
						<xsl:when test="/notification_data/reminder='true'">
							<p>@@reminder_end_thanks@@</p>
							<p>@@reminder_register_opinion@@</p>
						</xsl:when>
					</xsl:choose>

			
			<br />
				

						<p>@@sincerely@@</p>
						<p>@@department@@</p>

				
          </div>
        </div>
        <xsl:call-template name="lastFooter" />
        <!-- footer.xsl -->
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
