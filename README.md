# alma_notices

This is a repository of old and new "letters" files for  patron-facing, enabled and 'email' channel notices for UGA (minus the ones that are specific to Leganto). The preveious versions of Alma notices are not particularly accessible as they rely upon tables for layout. While some infomation in these XSL files is unique to our institution, the basic patterns behind these files could be adapted to other Alma institutions. 

Files in /Components are used in multiple notices, while those in /Letters are for individual purposes. 

See https://knowledge.ag-software.clarivate.com/alma/en-us/Product_Documentation/Administration/Configuring_Alma_Letters.html for more information on configuring notices.

Here there is also a short script 'noticeprocessor.py' to do the scutwork of removing 'table', 'tr', 'th' and 'td' elements.

General principles for the new versions:
•	Tables have been removed and individual table cells mostly replaced with paragraphs
•	Most ‘bolding’ removed, save for greetings and item titles
•	Ordered lists are used for multiple items (see note below)
•	'H3' headers have been removed (as a ‘missing’ level between h1 and h3 will likely trip up a screen reader). These could be replaced with 'h2's where you really wanted a header

Note:
For some notices, tables are used in a functional way to list several individual items. If you wanted to get rid of these as well you could use Ordered Lists instead. For example.

                        <ol>
                		<xsl:for-each select="notification_data/item_loans/item_loan">
							<li>
                            <xsl:value-of select="title"/><br />
                            <xsl:if test="string(description)">
							    @@description@@: <xsl:value-of select="description"/><br />
                            </xsl:if>
                            <xsl:if test="string(author)">    
							    @@author@@: <xsl:value-of select="author"/><br />
                            </xsl:if>
							@@due_date@@: <xsl:value-of select="new_due_date_str"/><br />
							@@library@@: <xsl:value-of select="library_name"/>
                            </li>
						</xsl:for-each>
                        </ol>





