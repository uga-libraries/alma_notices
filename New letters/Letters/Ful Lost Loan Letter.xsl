<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:include href="header.xsl" />
<xsl:include href="senderReceiver.xsl" />
<xsl:include href="footer.xsl" />
<xsl:include href="style.xsl" />

<xsl:template match="/">
	<html>
		<head>
		<xsl:call-template name="generalStyle" />
		</head>

			<body>
			<xsl:attribute name="style">
				<xsl:call-template name="bodyStyleCss" /> <!-- style.xsl -->
			</xsl:attribute>

				<xsl:call-template name="head" /> <!-- header.xsl -->
				<xsl:call-template name="senderReceiver" /> <!-- SenderReceiver.xsl -->

				<br />


				
				
				<p>
					@@inform_you_item_below@@
					@@borrowed_by_you@@ @@decalred_as_lost@@
				</p>
				
				



				<xsl:for-each select="notification_data">
				
					
						<p>
						@@lost_item@@ : <xsl:value-of select="item_loan/title"/>
						<br />
						@@description@@ :<xsl:value-of select="item_loan/description"/>
						<br />
						 @@by@@ :<xsl:value-of select="item_loan/author"/>
						<br />
						@@library@@ :<xsl:value-of select="organization_unit/name"/>
						<br />
						@@loan_date@@ :<xsl:value-of select="item_loan/loan_date"/>
						<br />
						@@due_date@@ :<xsl:value-of select="item_loan/new_due_date_str"/>
						<br />
						@@barcode@@ :<xsl:value-of select="item_loan/barcode"/>
						<br />
						@@call_number@@ :<xsl:value-of select="phys_item_display/call_number"/>
						<br />
						</p>
						<p>
						@@charged_with_fines_fees@@ 
						</p>
					
				
				</xsl:for-each>
					
						
						@@fee_amount@@
						
					
					<ol>
					<xsl:for-each select="notification_data/fines_fees_list/user_fines_fees">
					<li>
						@@fee_type@@:  <xsl:value-of select="fine_fee_type_display"/><br/>
						@@fee_amount@@: <xsl:value-of select="fine_fee_ammount/normalized_sum"/>&#160;<xsl:value-of select="fine_fee_ammount/currency"/><br/>
						<xsl:if test="ff != ''">
						@@note@@: <xsl:value-of select="ff"/>
						</xsl:if>
					</li>
					</xsl:for-each>
					</ol>
				
				<br />
				@@additional_info_1@@
				<br />
				@@additional_info_2@@
				<br />
			
<p>@@sincerely@@</p>
<xsl:for-each select="notification_data/item_loan">
<xsl:choose>
<xsl:when test="library_name='Art Library'">
<p><xsl:value-of select="library_name" /></p>
</xsl:when>
<xsl:when test="library_name='Griffin Georgia Experiment Station'">
<p><xsl:value-of select="library_name" /></p>
</xsl:when>
<xsl:when test="library_name='Music Library'">
<p><xsl:value-of select="library_name" /></p>
</xsl:when>
<xsl:when test="library_name='Owens Library'">
<p><xsl:value-of select="library_name" /></p>
</xsl:when>
<xsl:when test="library_name='Curriculum Materials Library'">
<p><xsl:value-of select="library_name" /></p>
</xsl:when>
<xsl:when test="library_name='Tifton Coastal Plain Experiment Station'">
<p><xsl:value-of select="library_name" /></p>
</xsl:when>
<xsl:when test="library_name='Science Library'">
<p><xsl:value-of select="library_name" /></p>
</xsl:when>
<xsl:when test="library_name='Miller Learning Center'">
<p><xsl:value-of select="library_name" /></p>
</xsl:when>
<xsl:when test="library_name='Media, Main Library'">
<p><xsl:value-of select="library_name" /></p>
</xsl:when>

      <xsl:otherwise>                                                 
           <p>@@department@@</p>
      </xsl:otherwise>
 </xsl:choose>
</xsl:for-each>


				
				<br />

<!-- footer.xsl -->
        <xsl:call-template name="lastFooter" />
        <xsl:call-template name="myAccount" />
		<xsl:call-template name="contactUs" />
			</body>
	</html>
</xsl:template>

</xsl:stylesheet>