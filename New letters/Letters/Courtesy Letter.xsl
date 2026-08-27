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
      <head>
        <xsl:call-template name="generalStyle" />
      </head>
      <body>
        <xsl:attribute name="style">
          <xsl:call-template name="bodyStyleCss" /><!-- style.xsl -->
        </xsl:attribute>

        <xsl:call-template name="head" /><!-- header.xsl -->
        <xsl:call-template name="senderReceiver" /> <!-- SenderReceiver.xsl -->

		<br />
		<xsl:call-template name="toWhomIsConcerned" /> <!-- mailReason.xsl -->


        <div class="messageArea">
          <div class="messageBody">

              
              	
					<xsl:if test="notification_data/short_loans='true'">
						@@short_loans_message@@
					</xsl:if>
					<xsl:if test="notification_data/short_loans='false'">
						@@message@@
					</xsl:if>
					<br/><br/>
                
              
              
              	
					<h2>@@loans@@</h2>
						
                        <ol>
                		<xsl:for-each select="notification_data/item_loans/item_loan">
							<li>
                            <xsl:value-of select="title"/><br />
                            <xsl:if test="string(description)">
							    @@description@@: <xsl:value-of select="description"/><br />
                            </xsl:if>
                            <xsl:if test="string(author)">    
							    @@author@@: <xsl:value-of select="author"/><br />
                            </xsl:if>
							@@due_date@@: <xsl:value-of select="new_due_date_str"/><br />
							@@library@@: <xsl:value-of select="library_name"/>
                            </li>
						</xsl:for-each>
                        </ol>


				<p>@@additional_info_1@@</p>
			<p>@@additional_info_2@@</p>
				<br />

@@sincerely@@
<xsl:for-each select="notification_data">

<xsl:choose>
<xsl:when test="item_loans/item_loan/library_name='Art Library'">
<xsl:value-of select="item_loans/item_loan/library_name" />
</xsl:when>
<xsl:when test="item_loans/item_loan/library_name='Griffin Georgia Experiment Station'">
<xsl:value-of select="item_loans/item_loan/library_name" />
</xsl:when>
<xsl:when test="item_loans/item_loan/library_name='Music Library'">
<xsl:value-of select="item_loans/item_loan/library_name" />
</xsl:when>
<xsl:when test="item_loans/item_loan/library_name='Owens Library'">
<xsl:value-of select="item_loans/item_loan/library_name" />
</xsl:when>
<xsl:when test="item_loans/item_loan/library_name='Curriculum Materials Library'">
<xsl:value-of select="item_loans/item_loan/library_name" />
</xsl:when>
<xsl:when test="item_loans/item_loan/library_name='Tifton Coastal Plain Experiment Station'">
<xsl:value-of select="item_loans/item_loan/library_name" />
</xsl:when>
<xsl:when test="item_loans/item_loan/library_name='Science Library'">
<xsl:value-of select="item_loans/item_loan/library_name" />
</xsl:when>
<xsl:when test="item_loans/item_loan/library_name='Miller Learning Center'">
<xsl:value-of select="item_loans/item_loan/library_name" />
</xsl:when>
<xsl:when test="item_loans/item_loan/library_name='Media, Main Library'">
<xsl:value-of select="item_loans/item_loan/library_name" />
</xsl:when>
<xsl:otherwise>                                                 
           @@department@@
      </xsl:otherwise>
 </xsl:choose>
</xsl:for-each>


          </div>
        </div>

        <!-- footer.xsl -->
        <xsl:call-template name="lastFooter" />
        <xsl:call-template name="myAccount" />
		<xsl:call-template name="contactUs" />
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
