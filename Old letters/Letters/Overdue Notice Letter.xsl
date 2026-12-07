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

			<table cellspacing="0" cellpadding="5" border="0">
              <tr>
              	<td>
					<!-- Change message for Miller Learning Center item. -->
					<xsl:choose>
						<xsl:when test="notification_data/loans_by_library/library_loans_for_display/organization_unit/code='MLC'">
							<h>The items listed below will be overdue soon. Please return them to the Technology Lending Desk on the 3rd Floor of the MLC. Upon return, fines can be paid by calling 706-542-3256 or visiting Access Services at the Main Library. <b>According to library policy, overdue cameras and laptops are reported to Campus Police after 5 days.</b></h>
						</xsl:when>
                        <xsl:otherwise> 
                            <h><b>We would like to remind you that the following items should be returned today. If you are in Athens, we have a drive-up book return in the parking lot at the Main Library. For your convenience, books can also be returned to any University System of Georgia Library.</b></h>
                        </xsl:otherwise> 
					</xsl:choose> 
                <br /><br />
</td>
              </tr>
              <tr>
              	<td>
					<b>@@loans@@</b>
                </td>
              </tr>

              <tr>
                <td>
                	<table cellpadding="5" class="listing">
						<xsl:attribute name="style">
							<xsl:call-template name="mainTableStyleCss" /> <!-- style.xsl -->
						</xsl:attribute>
						<tr>
							<th>@@title@@</th>
							<th>@@description@@</th>
							<th>@@author@@</th>
							<th>@@due_date@@</th>
							<th>@@library@@</th>
						</tr>

                		<xsl:for-each select="notification_data/item_loans/item_loan">
						<tr>
							<td><xsl:value-of select="title"/></td>
							<td><xsl:value-of select="description"/></td>
							<td><xsl:value-of select="author"/></td>
							<td><xsl:value-of select="new_due_date_str"/></td>
							<td><xsl:value-of select="library_name"/></td>

						</tr>
						</xsl:for-each>

                	</table>
                </td>
              </tr>
             </table>
				<br />
				@@additional_info_1@@
			<br />
			@@additional_info_2@@
				<br />
<table>
<tr><td>@@sincerely@@</td></tr>
<xsl:for-each select="notification_data/item_loans">

<xsl:choose>
<xsl:when test="item_loan/library_name='Art Library'">
<tr><td><xsl:value-of select="item_loan/library_name" /></td></tr>
</xsl:when>

<xsl:when test="item_loan/library_name='Griffin Georgia Experiment Station'">
<tr><td><xsl:value-of select="item_loan/library_name" /></td></tr>
</xsl:when>

<xsl:when test="item_loan/library_name='Music Library'">
<tr><td><xsl:value-of select="item_loan/library_name" /></td></tr>
</xsl:when>

<xsl:when test="item_loan/library_name='Owens Library'">
<tr><td><xsl:value-of select="item_loan/library_name" /></td></tr>
</xsl:when>

<xsl:when test="item_loan/library_name='Curriculum Materials Library'">
<tr><td><xsl:value-of select="item_loan/library_name" /></td></tr>
</xsl:when>

<xsl:when test="item_loan/library_name='Tifton Coastal Plain Experiment Station'">
<tr><td><xsl:value-of select="item_loan/library_name" /></td></tr>
</xsl:when>

<xsl:when test="item_loan/library_name='Science Library'">
<tr><td><xsl:value-of select="item_loan/library_name" /></td></tr>
</xsl:when>

<xsl:when test="item_loan/library_name='Miller Learning Center'">
<tr><td><xsl:value-of select="item_loan/library_name" /></td></tr>
</xsl:when>

<xsl:when test="item_loan/library_name='Media, Main Library'">
<tr><td><xsl:value-of select="item_loan/library_name" /></td></tr>
</xsl:when>

<xsl:otherwise>
<tr><td>@@department@@</td></tr>
</xsl:otherwise>
</xsl:choose>
</xsl:for-each>
</table>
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
