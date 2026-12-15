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

						@@header@@

						</p>
					
				

				<div class="messageArea">
					<div class="messageBody">
						
							<xsl:choose>
								<xsl:when test="notification_data/request/needed_by !=''">
									
										<p>
											<strong>@@requested_by@@: </strong>
											<xsl:value-of select="notification_data/request/needed_by"/>
										</p>

									
								</xsl:when>
								<xsl:otherwise>
									
										<p>
											@@requested@@ 

										</p>

									
								</xsl:otherwise>
							</xsl:choose>
						
						


							
								<p>
									 @@format@@:  
									<xsl:value-of select="notification_data/request/display/material_type" />
									<!-- recordTitle.xsl -->
								</p>
							
							<xsl:if test="notification_data/request/display/title !=''">
								
									<p>
										 @@title@@: 
										<xsl:value-of select="notification_data/request/display/title" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/journal_title !=''">
								
									<p>
										 @@journal_title@@: 
										<xsl:value-of select="notification_data/request/display/journal_title" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/author !=''">
								
									<p>
										 @@author@@: 
										<xsl:value-of select="notification_data/request/display/author" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/autho_initials !=''">
								
									<p>
										 @@author_initials@@: 
										<xsl:value-of select="notification_data/request/display/autho_initials" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/publisher !=''">
								
									<p>
										 @@publisher@@: 
										<xsl:value-of select="notification_data/request/display/publisher" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/place_of_publication !=''">
								
									<p>
										 @@place_of_publication@@: 
										<xsl:value-of select="notification_data/request/display/place_of_publication" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/date !=''">
								
									<p>
										 @@publication_date@@: 
										<xsl:value-of select="notification_data/request/display/date" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/year !=''">
								
									<p>
										 @@year@@: 
										<xsl:value-of select="notification_data/request/display/year" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/edition !=''">
								
									<p>
										 @@edition@@: 
										<xsl:value-of select="notification_data/request/display/edition" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/call_number !=''">
								
									<p>
										 @@call_number@@: 
										<xsl:value-of select="notification_data/request/display/call_number" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/volume !=''">
								
									<p>
										 @@volume@@: 
										<xsl:value-of select="notification_data/request/display/volume" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/issue !=''">
								
									<p>
										 @@issue@@: 
										<xsl:value-of select="notification_data/request/display/issue" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/additional_person_name !=''">
								
									<p>
										 @@additional_person_name@@: 
										<xsl:value-of select="notification_data/request/display/additional_person_name" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/source !=''">
								
									<p>
										 @@source@@: 
										<xsl:value-of select="notification_data/request/display/source" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/series_title_number !=''">
								
									<p>
										 @@series_title_number@@: 
										<xsl:value-of select="notification_data/request/display/series_title_number" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/isbn !=''">
								
									<p>
										 @@isbn@@: 
										<xsl:value-of select="notification_data/request/display/isbn" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/issn !=''">
								
									<p>
										 @@issn@@: 
										<xsl:value-of select="notification_data/request/display/issn" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/doi !=''">
								
									<p>
										 @@doi@@: 
										<xsl:value-of select="notification_data/request/display/doi" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/pmid !=''">
								
									<p>
										 @@pmid@@: 
										<xsl:value-of select="notification_data/request/display/pmid" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/note !=''">
								
									<p>
										 @@note@@: 
										<xsl:value-of select="notification_data/request/display/note" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/chapter !=''">
								
									<p>
										 @@chapter@@: 
										<xsl:value-of select="notification_data/request/display/chapter" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/volume_bk !=''">
								
									<p>
										 @@volume@@: 
										<xsl:value-of select="notification_data/request/display/volume_bk" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/part !=''">
								
									<p>
										 @@part@@: 
										<xsl:value-of select="notification_data/request/display/part" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/pages !=''">
								
									<p>
										 @@pages@@: 
										<xsl:value-of select="notification_data/request/display/pages" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/start_page !=''">
								
									<p>
										 @@start_page@@: 
										<xsl:value-of select="notification_data/request/display/start_page" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/display/end_page !=''">
								
									<p>
										 @@end_page@@: 
										<xsl:value-of select="notification_data/request/display/end_page" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							<xsl:if test="notification_data/request/note !=''">
								
									<p>
										 @@request_note@@: 
										<xsl:value-of select="notification_data/request/note" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>

							
								<p>
									 @@date@@: 
									<xsl:value-of select="notification_data/general_data/current_date" />
									<!-- recordTitle.xsl -->
								</p>
							
							<xsl:if test="notification_data/request/external_request_id !=''">
								
									<p>
										 @@request_id@@: 
										<xsl:value-of select="notification_data/request/external_request_id" />
										<!-- recordTitle.xsl -->
									</p>
								
							</xsl:if>
							
								<p>
									 @@request_format@@: 
									<xsl:value-of select="notification_data/request/format_display" />
									<!-- recordTitle.xsl -->
								</p>
							
							
								<p>
									 @@receiving_date@@: 
									<xsl:value-of select="notification_data/request/item_arrival_date" />
									<!-- recordTitle.xsl -->
								</p>
							

							<p>&#xA0;</p>

							
								<p>
									 @@original_due_date@@: 
									<xsl:value-of select="notification_data/request/due_date" />
									<!-- recordTitle.xsl -->
								</p>
							
							
								<p>
									 @@desired_due_date@@: 
									<xsl:value-of select="notification_data/request/desired_due_date " />
									<!-- recordTitle.xsl -->
								</p>
							

							<p>&#xA0;</p>

							
								<p>
									 @@note_to_partner@@: 
									<xsl:value-of select="notification_data/note_to_partner  " />
									<!-- recordTitle.xsl -->
								</p>
							

							<xsl:choose>
								<xsl:when test="notification_data/request/max_fee !=''">
									
										<p>
											@@maximum_fee@@: 
											<xsl:value-of select="notification_data/request/max_fee"/>
										</p>

									
								</xsl:when>
							</xsl:choose>


						
						<br />
						

							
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
