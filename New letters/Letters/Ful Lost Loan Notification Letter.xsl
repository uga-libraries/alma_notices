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
<xsl:for-each select="notification_data">
    <xsl:if test="/notification_data/notification_type='OverdueNotificationType1'">
    <xsl:choose>
    <xsl:when test="(/notification_data/organization_unit/code='MLC')">
        <!--Begin overdue_notice_1 text for MLC-->
        <xsl:text>The items listed below are overdue. <b>According to library policy, overdue cameras and laptops will block your Library and Banner accounts after 7 days. </b>
        <p> 
        If you have these items, please return them to the Technology Lending Desk on the 3rd Floor of the MLC. If not, please <a href= "https://answers.libs.uga.edu/form.php?queue_id=5037" target="_blank">contact us</a>,  call 706-542-3256, or visit Access Services at the Main Library to pay replacement costs. 
        </p>
        </xsl:text>
        <!--End MLC text-->
    </xsl:when>
    <xsl:otherwise>
        <!--Begin overdue_notice_1 text for all Other patrons-->


<p>
<h>@@inform_you_item_below_type1@@ </h>
<h>@@borrowed_by_you@@ @@decalred_as_lost_type1@@</h>
</p>


        <!--End Other text-->
    </xsl:otherwise>
    </xsl:choose>
    </xsl:if>
    </xsl:for-each>
<xsl:for-each select="notification_data">
    <xsl:if test="/notification_data/notification_type='OverdueNotificationType2'">
    <xsl:choose>
    <xsl:when test="(/notification_data/organization_unit/code='MLC')">
        <!--Begin overdue_notice_2 text for MLC-->
        <xsl:text>The items listed below are overdue. <b>According to library policy, overdue tech lending items will block your Library and Banner accounts after 1 day. </b>
        <p> 
        If you have these items, please return them to the desk from which they were borrowed. If not, please <a href= "https://answers.libs.uga.edu/form.php?queue_id=5037" target="_blank">contact us</a>,  call 706-542-3256, or visit Access Services at the Main Library to pay replacement costs. 
        </p>
        </xsl:text>
        <!--End MLC text-->
    </xsl:when>
    <xsl:otherwise>
        <!--Begin overdue_notice_2 text for all Other patrons-->


<p>
<h>@@inform_you_item_below_type2@@ </h>
<h>@@borrowed_by_you@@ @@decalred_as_lost_type2@@</h>
</p>


        <!--End Other text-->
    </xsl:otherwise>
    </xsl:choose>
    </xsl:if>
    </xsl:for-each>
<xsl:for-each select="notification_data">
    <xsl:if test="/notification_data/notification_type='OverdueNotificationType3'">
    <xsl:choose>
    <xsl:when test="(/notification_data/organization_unit/code='MLC')">
        <!--Begin overdue_notice_3 text for MLC-->
         <xsl:text>The items listed below are overdue. <b>According to library policy, overdue cameras and laptops will block your Library and Banner accounts after 1 day. </b>
        <p> 
        If you have these items, please return them to the desk from which they were borrowed. If not, please <a href= "https://answers.libs.uga.edu/form.php?queue_id=5037" target="_blank">contact us</a>,  call 706-542-3256, or visit Access Services at the Main Library to pay replacement costs. 
        </p>
        </xsl:text>
        <!--End MLC text-->
    </xsl:when>
    <xsl:otherwise>
        <!--Begin overdue_notice_3 text for all Other patrons-->


<p>
<h>@@inform_you_item_below_type3@@ </h>
<h>@@borrowed_by_you@@ @@decalred_as_lost_type3@@</h>
</p>


        <!--End Other text-->
    </xsl:otherwise>
    </xsl:choose>
    </xsl:if>
    </xsl:for-each>
<xsl:for-each select="notification_data">
    <xsl:if test="/notification_data/notification_type='OverdueNotificationType4'">
    <xsl:choose>
    <xsl:when test="(/notification_data/organization_unit/code='MLC')">
        <!--Begin overdue_notice_4 text for MLC-->
         <xsl:text>The items listed below are overdue. <b>According to library policy, overdue cameras and laptops will block your Library and Banner accounts after 7 days </b>
        <p> 
        If you have these items, please return them to the Technology Lending Desk on the 3rd Floor of the MLC. If not, please <a href= "https://answers.libs.uga.edu/form.php?queue_id=5037" target="_blank">contact us</a>,  call 706-542-3256, or visit Access Services at the Main Library to pay replacement costs. 
        </p>
        </xsl:text>
        <!--End MLC text-->
    </xsl:when>
    <xsl:otherwise>
        <!--Begin overdue_notice_4 text for all Other patrons-->


<p>
<h>@@inform_you_item_below_type4@@ </h>
<h>@@borrowed_by_you@@ @@decalred_as_lost_type4@@</h>
</p>


        <!--End Other text-->
    </xsl:otherwise>
    </xsl:choose>
    </xsl:if>
    </xsl:for-each>
					 <xsl:for-each select="notification_data">
    <xsl:if test="/notification_data/notification_type='OverdueNotificationType5'">
    <xsl:choose>
    <xsl:when test="(/notification_data/organization_unit/code='MLC')">
        <!--Begin overdue_notice_5 text for MLC-->
         <xsl:text>The items listed below are overdue. <b>According to library policy, overdue cameras and laptops will block your Library and Banner accounts after 7 days </b>
        <p> 
        If you have these items, please return them to the Technology Lending Desk on the 3rd Floor of the MLC. If not, please <a href= "https://answers.libs.uga.edu/form.php?queue_id=5037" target="_blank">contact us</a>,  call 706-542-3256, or visit Access Services at the Main Library to pay replacement costs. 
        </p>
        </xsl:text>
        <!--End MLC text-->
    </xsl:when>
    <xsl:otherwise>
        <!--Begin overdue_notice_5 text for all Other patrons-->


<p>
<h>@@inform_you_item_below_type5@@ </h>
<h>@@borrowed_by_you@@ @@decalred_as_lost_type5@@</h>
</p>


        <!--End Other text-->
    </xsl:otherwise>
    </xsl:choose>
    </xsl:if>
    </xsl:for-each>
				
				</p>

                <ol>
				<xsl:for-each select="notification_data">	
						<li>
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
						<br /></li>

				</xsl:for-each>
                </ol>
                        <p>
						@@charged_with_fines_fees@@ 
						</p>

					<ol>
					<xsl:for-each select="notification_data/fines_fees_list/user_fines_fees">
					
						<li>@@fee_type@@: <xsl:value-of select="fine_fee_type_display"/><br/>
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

				<xsl:call-template name="lastFooter" /> <!-- footer.xsl -->
			</body>
	</html>
</xsl:template>

</xsl:stylesheet>