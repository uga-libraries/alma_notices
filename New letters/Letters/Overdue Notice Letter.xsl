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

			
              
              	<p>
					<!-- Change message for Miller Learning Center item. -->
					<xsl:choose>
						<xsl:when test="notification_data/loans_by_library/library_loans_for_display/organization_unit/code='MLC'">
							<p>The items listed below will be overdue soon. Please return them to the Technology Lending Desk on the 3rd Floor of the MLC. Upon return, 
              fines can be paid by calling 706-542-3256 or visiting Access Services at the Main Library. 
              <b>According to library policy, overdue cameras and laptops are reported to Campus Police after 5 days.</b></p>
						</xsl:when>
                        <xsl:otherwise> 
                            <p>We would like to remind you that the following items should be returned today. If you are in Athens, we have a drive-up book return in the parking lot at the Main Library. For your convenience, books can also be returned to any University System of Georgia Library.</p>
                        </xsl:otherwise> 
					</xsl:choose> 
                <br /><br />
</p>
              
              
              	<p><b>@@loans@@</b></p>

						
              <ol>
              <xsl:for-each select="notification_data/item_loans/item_loan">
						
							<li><strong><xsl:value-of select="title"/></strong><br/>
							@@description@@: <xsl:value-of select="description"/><br/>
							@@author@@: <xsl:value-of select="author"/><br/>
							@@due_date@@: <xsl:value-of select="new_due_date_str"/><br/>
							@@library@@: <xsl:value-of select="library_name"/></li>
						</xsl:for-each>
            </ol>
                	
              
             
				<br />
				@@additional_info_1@@
			<br />
			@@additional_info_2@@
				<br />

<p>@@sincerely@@</p>
<xsl:for-each select="notification_data/item_loans">

<xsl:choose>
<xsl:when test="item_loan/library_name='Art Library'">
<p><xsl:value-of select="item_loan/library_name" /></p>
</xsl:when>

<xsl:when test="item_loan/library_name='Griffin Georgia Experiment Station'">
<p><xsl:value-of select="item_loan/library_name" /></p>
</xsl:when>

<xsl:when test="item_loan/library_name='Music Library'">
<p><xsl:value-of select="item_loan/library_name" /></p>
</xsl:when>

<xsl:when test="item_loan/library_name='Owens Library'">
<p><xsl:value-of select="item_loan/library_name" /></p>
</xsl:when>

<xsl:when test="item_loan/library_name='Curriculum Materials Library'">
<p><xsl:value-of select="item_loan/library_name" /></p>
</xsl:when>

<xsl:when test="item_loan/library_name='Tifton Coastal Plain Experiment Station'">
<p><xsl:value-of select="item_loan/library_name" /></p>
</xsl:when>

<xsl:when test="item_loan/library_name='Science Library'">
<p><xsl:value-of select="item_loan/library_name" /></p>
</xsl:when>

<xsl:when test="item_loan/library_name='Miller Learning Center'">
<p><xsl:value-of select="item_loan/library_name" /></p>
</xsl:when>

<xsl:when test="item_loan/library_name='Media, Main Library'">
<p><xsl:value-of select="item_loan/library_name" /></p>
</xsl:when>

<xsl:otherwise>
<p>@@department@@</p>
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
