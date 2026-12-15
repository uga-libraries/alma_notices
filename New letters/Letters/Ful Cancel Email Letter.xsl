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
					<xsl:call-template name="bodyStyleCss" />
					<!-- style.xsl -->
				</xsl:attribute>
				<xsl:call-template name="head" />
				<!-- header.xsl -->

				
					
						<p>

							<strong>@@header@@</strong>

						</p>
					
				

				<div class="messageArea">
					<div class="messageBody">
						
							<xsl:choose>
								<xsl:when test="notification_data/request/needed_by !=''">
									
										<p>
											@@requested_by@@:
											<xsl:value-of select="notification_data/request/needed_by"/>
										</p>

									
								</xsl:when>
								<xsl:otherwise>
									
										<p>
											@@requested@@

										</p>
										<p>
										    <xsl:value-of select="notification_data/request_sending_date" />
										</p>

									
								</xsl:otherwise>
							</xsl:choose>
						
						
							<xsl:if test="notification_data/request/display/material_type !=''">
								<p>
									@@format@@: <xsl:value-of select="notification_data/request/display/material_type" />
								</p>
							</xsl:if>
							<xsl:if test="notification_data/request/display/title !=''">
								
									<p>
										@@title@@: <xsl:value-of select="notification_data/request/display/title" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/journal_title !=''">
								
									<p>
										@@journal_title@@: <xsl:value-of select="notification_data/request/display/journal_title" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/author !=''">
								
									<p>
										@@author@@: <xsl:value-of select="notification_data/request/display/author" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/autho_initials !=''">
								
									<p>
										@@author_initials@@: <xsl:value-of select="notification_data/request/display/autho_initials" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/publisher !=''">
								
									<p>
										@@publisher@@: <xsl:value-of select="notification_data/request/display/publisher" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/place_of_publication !=''">
								
									<p>
										@@place_of_publication@@: 
										<xsl:value-of select="notification_data/request/display/place_of_publication" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/date !=''">
								
									<p>
										 @@publication_date@@: 
										<xsl:value-of select="notification_data/request/display/date" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/year !=''">
								
									<p>
										 @@year@@: 
										<xsl:value-of select="notification_data/request/display/year" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/edition !=''">
								
									<p>
										 @@edition@@: 
										<xsl:value-of select="notification_data/request/display/edition" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/call_number !=''">
								
									<p>
										 @@call_number@@: 
										<xsl:value-of select="notification_data/request/display/call_number" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/volume !=''">
								
									<p>
										 @@volume@@: 
										<xsl:value-of select="notification_data/request/display/volume" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/issue !=''">
								
									<p>
										 @@issue@@: 
										<xsl:value-of select="notification_data/request/display/issue" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/additional_person_name !=''">
								
									<p>
										 @@additional_person_name@@: 
										<xsl:value-of select="notification_data/request/display/additional_person_name" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/source !=''">
								
									<p>
										 @@source@@: 
										<xsl:value-of select="notification_data/request/display/source" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/series_title_number !=''">
								
									<p>
										 @@series_title_number@@: 
										<xsl:value-of select="notification_data/request/display/series_title_number" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/isbn !=''">
								
									<p>
										 @@isbn@@: 
										<xsl:value-of select="notification_data/request/display/isbn" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/issn !=''">
								
									<p>
										 @@issn@@: 
										<xsl:value-of select="notification_data/request/display/issn" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/doi !=''">
								
									<p>
										 @@doi@@: 
										<xsl:value-of select="notification_data/request/display/doi" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/pmid !=''">
								
									<p>
										 @@pmid@@: 
										<xsl:value-of select="notification_data/request/display/pmid" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/note !=''">
								
									<p>
										 @@note@@: 
										<xsl:value-of select="notification_data/request/display/note" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/chapter !=''">
								
									<p>
										 @@chapter@@: 
										<xsl:value-of select="notification_data/request/display/chapter" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/volume_bk !=''">
								
									<p>
										 @@volume@@: 
										<xsl:value-of select="notification_data/request/display/volume_bk" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/part !=''">
								
									<p>
										 @@part@@: 
										<xsl:value-of select="notification_data/request/display/part" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/pages !=''">
								
									<p>
										 @@pages@@: 
										<xsl:value-of select="notification_data/request/display/pages" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/start_page !=''">
								
									<p>
										 @@start_page@@: 
										<xsl:value-of select="notification_data/request/display/start_page" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/end_page !=''">
								
									<p>
										 @@end_page@@: 
										<xsl:value-of select="notification_data/request/display/end_page" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/note !=''">
								
									<p>
										 @@request_note@@: 
										<xsl:value-of select="notification_data/request/note" />
									</p>
								
							</xsl:if>

							
								<p>
									 @@date@@: 
									<xsl:value-of select="notification_data/general_data/current_date" />
								</p>
							
							<xsl:if test="notification_data/request/external_request_id !=''">
								
									<p>
										 @@request_id@@: 
										<xsl:value-of select="notification_data/request/external_request_id" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/format_display !=''">
								<p>
									 @@request_format@@: 
									<xsl:value-of select="notification_data/request/format_display" />
								</p>
							</xsl:if>

							<p>&#xA0;</p>

							<xsl:if test="notification_data/note_to_partner !=''">
								<p>
									 @@note_to_partner@@: 
									<xsl:value-of select="notification_data/note_to_partner" />

								</p>
							</xsl:if>




							<xsl:choose>
								<xsl:when test="notification_data/request/max_fee !=''">
									
										<p>
											@@maximum_fee@@: 
											<xsl:value-of select="notification_data/request/max_fee"/>
										</p>
									
								</xsl:when>
							</xsl:choose>
					

							
								<p>@@signature@@</p>
							
							
								<p>
									<xsl:value-of select="notification_data/library/name" />
								</p>
							
							<xsl:if test="notification_data/library/address/line1 !=''">
								
									<p>
										<xsl:value-of select="notification_data/library/address/line1" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/library/address/line2 !=''">
								
									<p>
										<xsl:value-of select="notification_data/library/address/line2" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/library/address/line3 !=''">
								
									<p>
										<xsl:value-of select="notification_data/library/address/line3" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/library/address/line4 !=''">
								
									<p>
										<xsl:value-of select="notification_data/library/address/line4" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/library/address/line5 !=''">
								
									<p>
										<xsl:value-of select="notification_data/library/address/line5" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/library/address/city !=''">
								
									<p>
										<xsl:value-of select="notification_data/library/address/city" />
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/library/address/country !=''">
								
									<p>
										<xsl:value-of select="notification_data/library/address/country" />
									</p>
								

							</xsl:if>
						
					</div>
				</div>
				<xsl:call-template name="lastFooter" />
				<!-- footer.xsl -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>
