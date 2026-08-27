<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:include href="header.xsl" />
<xsl:include href="senderReceiver.xsl" />
<xsl:include href="mailReason.xsl" />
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
				<xsl:call-template name="toWhomIsConcerned" /> <!-- mailReason.xsl -->

				<xsl:if  test="notification_data/transaction_id != ''" >
					<strong>@@transaction_id@@: <xsl:value-of select="/notification_data/transaction_id"/></strong>
				</xsl:if>

				<xsl:for-each select="notification_data/labels_list">
					
						<xsl:value-of select="letter.fineFeePaymentReceiptLetter.message"/>
					
				<br />


				</xsl:for-each>	
                <div id="fineInfo">             					
                    <ol>
					<xsl:for-each select="notification_data/user_fines_fees_list/user_fines_fees">
					    <li>@@fee_type@@: <xsl:value-of select="fine_fee_type_display"/><br />
						@@payment_date@@: <xsl:value-of select="create_date"/><br />
						@@paid_amount@@: <xsl:value-of select="fines_fee_transactions/fines_fee_transaction/transaction_amount_display"/> (<xsl:value-of select="fines_fee_transactions/fines_fee_transaction/transaction_method"/>)<br />
						<xsl:if test="string(fines_fee_transactions/fines_fee_transaction/transaction_note)">
						    @@note@@: <xsl:value-of select="fines_fee_transactions/fines_fee_transaction/transaction_note"/><br />
                        </xsl:if>
                        </li>
					</xsl:for-each>
                    </ol>
                </div>

						 
						<strong>@@total@@:</strong>
						<xsl:value-of select="notification_data/total_amount_paid"/>
					
				<br />

						<p>@@sincerely@@</p>
						<p>@@department@@</p>


				<xsl:call-template name="lastFooter" /> <!-- footer.xsl -->
				<xsl:call-template name="contactUs" />
			</body>
	</html>
</xsl:template>

</xsl:stylesheet>