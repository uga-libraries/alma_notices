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


				<table cellspacing="0" cellpadding="5" border="0">
				<tr>
				<td>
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
<table cellspacing="0" cellpadding="5" border="0">
<tr>
<td>
<h>@@inform_you_item_below_type1@@ </h>
<h>@@borrowed_by_you@@ @@decalred_as_lost_type1@@</h>
</td>
</tr>
</table>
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
<table cellspacing="0" cellpadding="5" border="0">
<tr>
<td>
<h>@@inform_you_item_below_type2@@ </h>
<h>@@borrowed_by_you@@ @@decalred_as_lost_type2@@</h>
</td>
</tr>
</table>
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
<table cellspacing="0" cellpadding="5" border="0">
<tr>
<td>
<h>@@inform_you_item_below_type3@@ </h>
<h>@@borrowed_by_you@@ @@decalred_as_lost_type3@@</h>
</td>
</tr>
</table>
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
<table cellspacing="0" cellpadding="5" border="0">
<tr>
<td>
<h>@@inform_you_item_below_type4@@ </h>
<h>@@borrowed_by_you@@ @@decalred_as_lost_type4@@</h>
</td>
</tr>
</table>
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
<table cellspacing="0" cellpadding="5" border="0">
<tr>
<td>
<h>@@inform_you_item_below_type5@@ </h>
<h>@@borrowed_by_you@@ @@decalred_as_lost_type5@@</h>
</td>
</tr>
</table>
        <!--End Other text-->
    </xsl:otherwise>
    </xsl:choose>
    </xsl:if>
    </xsl:for-each>
				
				</td>
				</tr>
				</table>
<br />
				<table cellpadding="5" class="listing">
				<xsl:attribute name="style">
					<xsl:call-template name="mainTableStyleCss" /> <!-- style.xsl -->
				</xsl:attribute>

				<xsl:for-each select="notification_data">
				<table>
					<tr>
						<td>
						<b>@@lost_item@@ :</b> <xsl:value-of select="item_loan/title"/>
						<br />
						<b>@@description@@ :</b><xsl:value-of select="item_loan/description"/>
						<br />
						<b> @@by@@ :</b><xsl:value-of select="item_loan/author"/>
						<br />
						<b>@@library@@ :</b><xsl:value-of select="organization_unit/name"/>
						<br />
						<b>@@loan_date@@ :</b><xsl:value-of select="item_loan/loan_date"/>
						<br />
						<b>@@due_date@@ :</b><xsl:value-of select="item_loan/new_due_date_str"/>
						<br />
						<b>@@barcode@@ :</b><xsl:value-of select="item_loan/barcode"/>
						<br />
						<b>@@call_number@@ :</b><xsl:value-of select="phys_item_display/call_number"/>
						<br />
						<b>@@charged_with_fines_fees@@ </b>
						</td>
					</tr>
				</table>
				</xsl:for-each>

				<table cellpadding="5" class="listing">
				<xsl:attribute name="style">
					<xsl:call-template name="mainTableStyleCss" /> <!-- style.xsl -->
				</xsl:attribute>
					<tr>
						<th>@@fee_type@@</th>
						<th>@@fee_amount@@</th>
						<th>@@note@@</th>
					</tr>
					<xsl:for-each select="notification_data/fines_fees_list/user_fines_fees">
					<tr>
						<td><xsl:value-of select="fine_fee_type_display"/></td>
						<td><xsl:value-of select="fine_fee_ammount/normalized_sum"/>&#160;<xsl:value-of select="fine_fee_ammount/currency"/></td>
						<td><xsl:value-of select="ff"/></td>
					</tr>
					</xsl:for-each>

				</table>
				<br />
				<br />
				@@additional_info_1@@
				<br />
				@@additional_info_2@@
				<br />
<table>
<tr><td>@@sincerely@@</td></tr>
<xsl:for-each select="notification_data/item_loan">
<xsl:choose>
<xsl:when test="library_name='Art Library'">
<tr><td><xsl:value-of select="library_name" /></td></tr>
</xsl:when>
<xsl:when test="library_name='Griffin Georgia Experiment Station'">
<tr><td><xsl:value-of select="library_name" /></td></tr>
</xsl:when>
<xsl:when test="library_name='Music Library'">
<tr><td><xsl:value-of select="library_name" /></td></tr>
</xsl:when>
<xsl:when test="library_name='Owens Library'">
<tr><td><xsl:value-of select="library_name" /></td></tr>
</xsl:when>
<xsl:when test="library_name='Curriculum Materials Library'">
<tr><td><xsl:value-of select="library_name" /></td></tr>
</xsl:when>
<xsl:when test="library_name='Tifton Coastal Plain Experiment Station'">
<tr><td><xsl:value-of select="library_name" /></td></tr>
</xsl:when>
<xsl:when test="library_name='Science Library'">
<tr><td><xsl:value-of select="library_name" /></td></tr>
</xsl:when>
<xsl:when test="library_name='Miller Learning Center'">
<tr><td><xsl:value-of select="library_name" /></td></tr>
</xsl:when>
<xsl:when test="library_name='Media, Main Library'">
<tr><td><xsl:value-of select="library_name" /></td></tr>
</xsl:when>

      <xsl:otherwise>                                                 
           <tr><td>@@department@@</td></tr>
      </xsl:otherwise>
 </xsl:choose>
</xsl:for-each>
</table>

				</table>
				<br />

				<xsl:call-template name="lastFooter" /> <!-- footer.xsl -->
			</body>
	</html>
</xsl:template>

</xsl:stylesheet>