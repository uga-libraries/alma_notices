<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template name="generalStyle">
 <style>
 body {@@language_related_body_css@@ background-color:#fff}
 .listing td {border-bottom: 1px solid #eee}
 .listing tr:hover td {background-color:#eee}
 .listing th {background-color:#f5f5f5 }
 h4{line-height: 0.2em}

#messageHeader h1 {
    padding: 1em;
    background-color: #E5E4E2;
}

#allMessage {
    padding: 1.75em;
}

#todaysDate {
    float: right;
}

#loanInfo h2 {
    margin-top: 1.75em;
    font-size: 1.25em;
}

#loanInfo li {
    margin-bottom: 1.5em;
}

#fineInfo li {
    margin-bottom: 1.5em;
}

#footerComponent {
    margin-top: 2em; font-size: 1.5em; color: white; background-color: dimgrey; padding: 1em;
} 

.work {
    font-weight: bold;
}

.due {
    font-weight: bold;
}
 </style>
</xsl:template>

<xsl:template name="bodyStyleCss">
font-family: arial;
</xsl:template>

<xsl:template name="listStyleCss">
list-style: none; margin:0 0 0 1em; padding:0
</xsl:template>

<xsl:template name="mainTableStyleCss">
width:100%; text-align:left
</xsl:template>

<xsl:template name="headerLogoStyleCss">
background-color:#ffffff;  width:100%;
</xsl:template>

<xsl:template name="headerTableStyleCss">
background-color:#e9e9e9;  width:100%; height:30px; text-shadow:1px 1px 1px #fff;
</xsl:template>

<xsl:template name="footerTableStyleCss">
background-color:#444;  width:100%; text-shadow:1px 1px 1px #333; color:#fff; margin-top:1em;  font-weight:700; line-height:2em; font-size:150%;
</xsl:template>


</xsl:stylesheet>