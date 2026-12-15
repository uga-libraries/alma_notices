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

                <xsl:call-template name="head" /><!-- header.xsl -->
                <xsl:call-template name="senderReceiver" /> <!-- SenderReceiver.xsl -->

                <br />
                <xsl:call-template name="toWhomIsConcerned" /> <!-- mailReason.xsl -->


                <div class="messageArea">
                    <div class="messageBody">

                        
                            
                                <p>
                                        <strong>@@message@@</strong>
                                    <br/><br/>
                                </p>
                            
                            
                                <p>
                                    <strong>@@loans@@</strong>
                                </p>
                            

                            

                                    <ol>
                                        <xsl:for-each select="notification_data/item_loans/item_loan">
                                            <li>
                                                <strong><xsl:value-of select="title"/><br/></strong>
                                                <xsl:if test="string(description)">
                                                    @@description@@: <xsl:value-of select="description"/><br/>
                                                </xsl:if>
                                                <xsl:if test="string(author)">  
                                                    @@author@@: <xsl:value-of select="author"/><br/>
                                                </xsl:if>
                                                @@due_date@@: <xsl:value-of select="due_date"/><br/>
                                                @@library@@: <xsl:value-of select="library_name"/><br/>
                                            </li>
                                            
                                        </xsl:for-each>
                                    </ol>
                                    

                        
                        <br />
                        <br />
                        @@additional_info_1@@
                        <br />
                        @@additional_info_2@@
                        <br />
                        
                            <p>@@sincerely@@</p>
                            <p>@@department@@</p>
                        

                    </div>
                </div>

                <!-- footer.xsl -->
                <xsl:call-template name="lastFooter" />
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
