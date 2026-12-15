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
					@@inform_returned_items@@ <xsl:value-of select="notification_data/organization_unit/name"/>&#44;&#160;<xsl:value-of select="notification_data/circ_desk_name"/>
				</p>
				

				
              	<p><strong>@@loans@@</strong></p>
              	

              	<xsl:for-each select="notification_data/loans_by_library/library_loans_for_display">
					
								
               <p><xsl:value-of select="organization_unit/name" /></p>


               <!--<xsl:if test="notification_data/items/item_loan/library_name='Miller Learning Center'">
                                             @@author@@
                                             </xsl:if>
                                             <xsl:if test="notification_data/items/item_loan/library_name!='Miller Learning Center'">
                                             
                                             </xsl:if> -->

									
								
                                        <ol>
								<xsl:for-each select="item_loans/overdue_and_lost_loan_notification_display/item_loan">
									
										<li><xsl:value-of select="title"/><br/>
										@@description@@: <xsl:value-of select="description"/><br/>
										@@author@@: <xsl:value-of select="author"/><br/>
										@@due_date@@: <xsl:value-of select="new_due_date_str"/><br/>
										@@return_date@@: <xsl:value-of select="return_date_str"/><br/>
										@@fine@@: <xsl:value-of select="fine"/><br/>
										@@library@@: <xsl:value-of select="library_name"/></li>
									
								</xsl:for-each>
                                        </ol>
							
					
					<hr/><br/>
				</xsl:for-each>
				<br />
				<br />
			

			 
<p>@@sincerely@@</p>
<xsl:for-each select="notification_data">

<xsl:choose>
<xsl:when test="items/item_loan/library_name='Art Library'">
<p><xsl:value-of select="items/item_loan/library_name" /></p>
</xsl:when>

 <xsl:when test="items/item_loan/library_name='Griffin Georgia Experiment Station'">
      <p><xsl:value-of select="items/item_loan/library_name" /></p>
 </xsl:when>

 <xsl:when test="items/item_loan/library_name='Music Library'">
      <p><xsl:value-of select="items/item_loan/library_name" /></p>
 </xsl:when>

 <xsl:when test="items/item_loan/library_name='Owens Library'">
      <p><xsl:value-of select="items/item_loan/library_name" /></p>
 </xsl:when>

 <xsl:when test="items/item_loan/library_name='Curriculum Materials Library'">
      <p><xsl:value-of select="items/item_loan/library_name" /></p>
 </xsl:when>

 <xsl:when test="items/item_loan/library_name='Tifton Coastal Plain Experiment Station'">
      <p><xsl:value-of select="items/item_loan/library_name" /></p>
 </xsl:when>

 <xsl:when test="items/item_loan/library_name='Science Library'">
      <p><xsl:value-of select="items/item_loan/library_name" /></p>
 </xsl:when>

 <xsl:when test="items/item_loan/library_name='Miller Learning Center'">
      <p><xsl:value-of select="items/item_loan/library_name" /></p>
 </xsl:when>

  <xsl:when test="items/item_loan/library_name='Media, Main Library'">
       <p><xsl:value-of select="items/item_loan/library_name" /></p>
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
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
