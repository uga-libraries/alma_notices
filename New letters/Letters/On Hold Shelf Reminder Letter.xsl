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

          <p>@@message@@</p>
          <p>@@following_items_awaiting_pickup@@</p>
                  

                  <xsl:for-each select="notification_data/requests_by_library/library_requests_for_display">
                                                          
                               
                  <xsl:value-of select="organization_unit/name" />
                                                
                                    <xsl:for-each select="requests/request_for_display">
                                        
                                            <p>@@title@@: <xsl:value-of select="phys_item_display/title"/><br/>
                                            @@author@@: <xsl:value-of select="phys_item_display/author"/><br/>
                                            @@can_picked_at@@: <xsl:value-of select="request/assigned_unit_name"/><br/>
                                            @@note_item_held_until@@<xsl:value-of select="request/work_flow_entity/expiration_date"/></p>
                                        
                                    </xsl:for-each>
                                
                    </xsl:for-each>
                    
                    <xsl:if test="notification_data/out_of_institution_requests/request_for_display">

                      <p>@@other_institutions@@</p>


                                    <xsl:for-each select="notification_data/out_of_institution_requests/request_for_display">
                                        
                                            <p>@@title@@: <xsl:value-of select="phys_item_display/title"/><br/>
                                            @@author@@: <xsl:value-of select="phys_item_display/author"/><br/>
                                            @@can_picked_at@@: <xsl:value-of select="request/assigned_unit_name"/><br/>
                                            @@note_item_held_until@@: <xsl:value-of select="request/work_flow_entity/expiration_date"/></p>
                                        
                                    </xsl:for-each>

                        
                    </xsl:if>
                    
                    <xsl:if test="notification_data/user_for_printing/blocks != ''">
                        
                            <p><b>@@notes_affect_loan@@:</b></p>
                        
                        
                            <p><xsl:value-of select="notification_data/user_for_printing/blocks"/></p>
                        
                    </xsl:if>
                  
            
      
            <br />
            
                <p>@@sincerely@@</p>
                <p>@@department@@</p>
            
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