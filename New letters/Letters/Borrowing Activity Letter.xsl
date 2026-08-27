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
          <xsl:call-template name="bodyStyleCss" /><!-- style.xsl -->
        </xsl:attribute>
		<div id="allMessage">
		<div id="messageHeader">
        <xsl:call-template name="head" /><!-- header.xsl -->
        <xsl:call-template name="senderReceiver" /> <!-- SenderReceiver.xsl -->

		<br />
		<xsl:call-template name="toWhomIsConcerned" /> <!-- mailReason.xsl -->
		</div>

<div id="loanInfo">
			  <xsl:if test="notification_data/item_loans/item_loan or notification_data/overdue_item_loans/item_loan">

	              
 	
						<p>@@reminder_message@@</p>

	                
	              

	              <xsl:if test="notification_data/overdue_loans_by_library/library_loans_for_display">

		              
		              	
							<h2>@@overdue_loans@@</h2>
		                
		              

					<xsl:for-each select="notification_data/overdue_loans_by_library/library_loans_for_display">
						  
							
									<xsl:attribute name="style">
										<xsl:call-template name="mainTableStyleCss" />
									</xsl:attribute>
											<h3><xsl:value-of select="organization_unit/name" /></h3>
						
									
                                <ol>
									<xsl:for-each select="item_loans/overdue_and_lost_loan_notification_display/item_loan">
										<li>
											<span class="work"><xsl:value-of select="title"/></span><br />
											<xsl:if test="string(description)">
											@@description@@: <xsl:value-of select="description"/><br />
											</xsl:if>
											@@author@@ <xsl:value-of select="author"/><br />
											
											<span class="due">@@due_date@@:</span> <xsl:value-of select="due_date"/><br />
											<xsl:if test="string(normalized_fine)">
											@@fine@@: <xsl:value-of select="normalized_fine"/><br />
											</xsl:if>
											@@library@@: <xsl:value-of select="library_name"/><br />
										</li>
									</xsl:for-each>
							
                                </ol>
						<hr/><br/>
					</xsl:for-each>
				</xsl:if>

				<xsl:if test="notification_data/loans_by_library/library_loans_for_display">

				  
					
						<h2>@@loans@@</h2>
					
				  

					<xsl:for-each select="notification_data/loans_by_library/library_loans_for_display">
						
							
									<xsl:attribute name="style">
										<xsl:call-template name="mainTableStyleCss" />
									</xsl:attribute>
											<h3><xsl:value-of select="organization_unit/name" /></h3>
										
									
									
									<!--	@@title@@
										@@due_date@@
										@@fine@@
										@@description@@
									-->
                                <ol>
									<xsl:for-each select="item_loans/overdue_and_lost_loan_notification_display/item_loan">
										
									<li><span class="work"><xsl:value-of select="title"/></span><br/>
										@@due_date@@ <xsl:value-of select="due_date"/><br/>
										<xsl:if test="string(normalized_fine)">
											@@fine@@ <xsl:value-of select="normalized_fine"/><br/>
										</xsl:if>
										<xsl:if test="string(description)">
											@@description@@	<xsl:value-of select="description"/><br/>
										</xsl:if>
									</li>	
									</xsl:for-each>
							    </ol>
						
						<hr/><br/>
					</xsl:for-each>
				</xsl:if>

			  </xsl:if>

			  <xsl:if test="notification_data/organization_fee_list/string">
	              
	              	
						<p><strong>@@debt_message@@</strong></p>
	                
	              

	              <xsl:for-each select="notification_data/organization_fee_list/string">
	              	
						<p><xsl:value-of select="."/></p>
					
	              </xsl:for-each>

				  
	              	
						<p><strong>@@total@@<xsl:value-of select="notification_data/total_fee"/></strong></p>
	                   	<p><strong>@@please_pay_message@@</strong></p>
						<br/><br/>
	                
	              

			  </xsl:if>
</div>
			<br />

				<p>@@sincerely@@</p>
				<p>@@department@@</p>

        <!-- footer.xsl -->
        <xsl:call-template name="lastFooter" />
        <xsl:call-template name="myAccount" />
		<xsl:call-template name="contactUs" />
		</div>

      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
