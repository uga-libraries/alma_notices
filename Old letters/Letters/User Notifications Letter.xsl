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
					<xsl:call-template name="bodyStyleCss" />
					<!-- style.xsl -->
				</xsl:attribute>
				<xsl:call-template name="head" />
				<!-- header.xsl -->
                                <xsl:choose>
                                <xsl:when test="notification_data/notification_type != 'libQUAL' ">
				<table>

							<tr>
								<td>
									<h3>@@Dear@@</h3>
								</td>
							</tr>

				</table>
                                </xsl:when>
                                </xsl:choose>

				<div class="messageArea">
					<div class="messageBody">



						<table cellspacing="0" cellpadding="5" border="0">
							<xsl:choose>
								<xsl:when test="notification_data/notification_type = 'NOTIFY_PASSWORD_CHANGE' ">
									<tr>
										<td>
											<h3>@@Line_1@@</h3>
											<xsl:value-of select="notification_data/temp_password" />
										</td>

									</tr>
									<tr>

										<td>
											<h3>@@Line_2@@</h3>
										</td>
									</tr>
								</xsl:when>

                                                                <xsl:when test="notification_data/notification_type = 'libQUAL' ">
                                                               <xsl:call-template name="toWhomIsConcerned" /> <!-- mailReason.xsl -->
									<tr>
										<td>
											<p>I am contacting you because you have been selected to serve as a representative voice for all UGA faculty, staff, and students. The UGA Libraries, along with other national and international libraries, are participating in LibQUAL, a survey designed to gather and act upon patrons' opinions on the quality of library services. </p>
											<br/>
											<p>The survey will be open from September 19 - September 30 and will take around 5-10 minutes to complete. We encourage you to add comments at the end of the survey in addition to answering the survey questions. <b>Completion of the survey will automatically enter you in a drawing to win one of ten $25 gift certificates to Walmart.</b> </p>
											<br/> 
 											<p>If you would like to participate in this voluntary survey, you can access it online here: </p>
											<a href="https://www.libqual.org/preview/RWSLDA22TQ88648HK85EKM6V">https://www.libqual.org/preview/RWSLDA22TQ88648HK85EKM6V</a>
											<br/>
											<br/>
											<p>Your responses will be completely confidential. No identifying links between responses and the individual responding will be retained. Please be assured that there is no foreseeable risk involved in taking this survey. The Libraries will store this data along with data from earlier and later editions of this survey for comparison purposes to determine if we are successfully continuing to improve the services you need.</p>
											<br/>
											<p>We appreciate your time and input. Past LibQUAL+® data helped guide recent improvements in service, such as greater access to study spaces, enhancements to Interlibrary Loan Service, addition of improved search tools such as the Multi-Search, and renovations at both Main and Science Libraries.</p>
											<br/>
											<p>If you have any questions about the survey or any difficulty in accessing it, please contact Diana Hartle at dhartle@uga.edu, or by phone at 706-542-6399.  You can learn more about LibQUAL+TM at <a href="http://www.libqual.org">http://www.libqual.org</a></p>
											<br/>
											<p>Thank you in advance for participating.</p>
										</td>

									</tr>
								</xsl:when>

							</xsl:choose>
						</table>
						<br />
						<table>

							<tr>
								<td>@@Sincerely@@</td>
							</tr>
							<tr>
								<td>
									<xsl:value-of select="notification_data/organization_unit/name" />
								</td>
							</tr>
							<xsl:if test="notification_data/organization_unit/address/line1 !=''">
								<tr>
									<td>
										<xsl:value-of select="notification_data/organization_unit/address/line1" />
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="notification_data/organization_unit/address/line2 !=''">
								<tr>
									<td>
										<xsl:value-of select="notification_data/organization_unit/address/line2" />
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="notification_data/organization_unit/address/line3 !=''">
								<tr>
									<td>
										<xsl:value-of select="notification_data/organization_unit/address/line3" />
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="notification_data/organization_unit/address/line4 !=''">
								<tr>
									<td>
										<xsl:value-of select="notification_data/organization_unit/address/line4" />
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="notification_data/organization_unit/address/line5 !=''">
								<tr>
									<td>
										<xsl:value-of select="notification_data/organization_unit/address/line5" />
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="notification_data/organization_unit/address/city !=''">
								<tr>
									<td>
										<xsl:value-of select="notification_data/organization_unit/address/city" />
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="notification_data/organization_unit/address/country !=''">
								<tr>
									<td>
										<xsl:value-of select="notification_data/organization_unit/address/country" />
									</td>
								</tr>

							</xsl:if>

						</table>
					</div>
				</div>
				<xsl:call-template name="lastFooter" />
				<!-- footer.xsl -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>



