<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:include href="header.xsl" />
<xsl:include href="senderReceiver.xsl" />
<xsl:include href="footer.xsl" />
<xsl:include href="style.xsl" />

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
				<xsl:call-template name="bodyStyleCss" /> <!-- style.xsl -->
			</xsl:attribute>

				<xsl:call-template name="head" /> <!-- header.xsl -->
				<xsl:call-template name="senderReceiver" /> <!-- SenderReceiver.xsl -->

				<br />


				
				
				<p>
					@@inform_you_item_below@@
					@@borrowed_by_you@@ @@decalred_as_lost@@
				</p>
				
				

				

					<xsl:for-each select="notification_data/loans_by_library/library_loans_for_display">
						
							<p>
							<xsl:value-of select="organization_unit/name" />
										</p>
									
									
										

										
										
										
										
										
										
									
									<ol>
									<xsl:for-each select="item_loans/overdue_and_lost_loan_notification_display">
										
											<li><strong><xsl:value-of select="item_loan/title"/></strong><br/>
											@@description@@: <xsl:value-of select="item_loan/description"/><br/>
											@@library@@: <xsl:value-of select="physical_item_display_for_printing/library_name"/><br/>
											@@loan_date@@: <xsl:value-of select="item_loan/loan_date"/><br/>
											@@due_date@@: <xsl:value-of select="item_loan/due_date"/><br/>
											@@barcode@@: <xsl:value-of select="item_loan/barcode"/><br/>
											@@call_number@@: <xsl:value-of select="physical_item_display_for_printing/call_number"/><br/>
											<p>@@charged_with_fines_fees@@</p>
											<p><xsl:for-each select="fines_fees_list/user_fines_fees">
													<xsl:value-of select="fine_fee_type_display"/>: <xsl:value-of select="fine_fee_ammount/normalized_sum"/>&#160;<xsl:value-of select="fine_fee_ammount/currency"/>&#160;<xsl:value-of select="ff"/>
													<br />
												</xsl:for-each>
											</p>
											</li>
									</xsl:for-each>
								</ol>
						
									</xsl:for-each>		
						<hr/><br/>

					<xsl:if test="notification_data/overdue_notification_fee_amount/sum !=''">
						
							<p>
								<strong>@@overdue_notification_fee@@</strong>
								<xsl:value-of select="notification_data/overdue_notification_fee_amount/normalized_sum"/>&#160;<xsl:value-of select="notification_data/overdue_notification_fee_amount/currency"/>&#160;<xsl:value-of select="ff"/>
							</p>
						
					</xsl:if>
					<br />
					<br />
					@@additional_info_1@@
					<br />
					@@additional_info_2@@
					<br />

					
						<p>@@sincerely@@</p>
						<p>@@department@@</p>
					
				
				<br />

				<xsl:call-template name="lastFooter" /> <!-- footer.xsl -->
			</body>
	</html>
</xsl:template>

</xsl:stylesheet>