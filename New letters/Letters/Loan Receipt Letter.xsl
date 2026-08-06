<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:include href="header.xsl" />
  <xsl:include href="senderReceiver.xsl" />
  <xsl:include href="mailReason.xsl" />
  <xsl:include href="footer.xsl" />
  <xsl:include href="style.xsl" />
  <xsl:include href="recordTitle.xsl" />

  <xsl:template match="/">
    <html lang="en">
      <head>
	  	<title><xsl:value-of select="/notification_data/general_data/letter_name"/></title>
        <xsl:call-template name="generalStyle" />
        <style>
            #messageHeader h1 {
              padding: 1em;
              background-color: #E5E4E2;
            }
            
            #allMessage {
              padding: 1.75em;
            }
            
            #todaysDate {
              float: right;
            }
            
            #loanInfo h2 {
              margin-top: 1.75em;
              font-size: 1.25em;
            }
            
            #loanInfo li {
              margin-bottom: 1.5em;
            }


            #footerComponent {
                margin-top: 2em; font-size: 1.5em; color: white; background-color: dimgrey; padding: 1em;
            } 
            
            .work {
                font-weight: bold;
            }
            
            .due {
                font-weight: bold;
            }
            
        </style>
      </head>
      <body>
        <xsl:attribute name="style">
          <xsl:call-template name="bodyStyleCss" />
        </xsl:attribute>
		<div id="allMessage">
		<div id="messageHeader">
		<header>
			<xsl:call-template name="head" /><!-- header.xsl -->
			<xsl:call-template name="senderReceiver" /> <!-- SenderReceiver.xsl -->
		

			<xsl:call-template name="toWhomIsConcerned" /> <!-- mailReason.xsl -->
		</header>
		</div>
		<div id="loanInfo">
		<main>
			<p>@@inform_loaned_items@@ <xsl:value-of select="notification_data/organization_unit/name" />&#44;&#160;<xsl:value-of select="notification_data/circ_desk_name"/></p>

			<xsl:for-each select="notification_data/loans_by_library/library_loans_for_display">
				<h2><xsl:value-of select="organization_unit/name" /> Loans</h2>
				<div>
					<xsl:attribute name="style">
						<xsl:call-template name="mainTableStyleCss" />
					</xsl:attribute>
                    <ol>
					<xsl:for-each select="item_loans/overdue_and_lost_loan_notification_display/item_loan">
                        <li><span class="work"><xsl:value-of select="title"/></span><br />
                        Borrowed: <xsl:value-of select="loan_date"/><br />
                        <span class="due">Due: </span><xsl:value-of select="new_due_date_str"/></li>
                        <!--<td><xsl:value-of select="library_name"/></td>-->
                        <!--<td><xsl:value-of select="description"/></td>-->
					</xsl:for-each>
                    </ol>
				</div>

			</xsl:for-each>
			</main>

		</div>
<footer>

<div>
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

        <!-- footer.xsl -->
        <xsl:call-template name="lastFooter" />
		</footer>
		</div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>