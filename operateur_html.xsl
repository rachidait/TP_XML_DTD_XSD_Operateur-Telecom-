<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>
<xsl:template match="/">
<html>
<head><title>Opérateur Télécom - Rachid Ait Brahim</title></head>
<body>

<!-- PARTIE 1 : CLIENTS -->
<h1>Clients</h1>
<table border="1" cellpadding="5">
  <tr><th>Code</th><th>Nom</th></tr>
  <xsl:for-each select="operateur/client">
    <tr>
      <td><xsl:value-of select="@code"/></td>
      <td><xsl:value-of select="@nom"/></td>
    </tr>
  </xsl:for-each>
</table>
<hr/>

<!-- PARTIE 2 : ABONNEMENTS -->
<h1>Abonnements</h1>
<xsl:for-each select="operateur/client">
  <h2>Client - <xsl:value-of select="@nom"/> :</h2>
  <table border="1" cellpadding="5">
    <tr><th>NUM Abonnement</th><th>NUM Facture</th><th>Date Facture</th><th>Montant</th><th>Reglee ?</th></tr>
    <xsl:for-each select="abonnement">
      <xsl:for-each select="facture">
        <tr>
          <td><xsl:value-of select="../@num"/></td>
          <td><xsl:value-of select="@numFact"/></td>
          <td><xsl:value-of select="@dateFact"/></td>
          <td><xsl:value-of select="@montant"/></td>
          <td><xsl:value-of select="@reglee"/></td>
        </tr>
      </xsl:for-each>
    </xsl:for-each>
    <tr><td colspan="3"><b>Total factures : <xsl:value-of select="count(abonnement/facture)"/></b></td><td colspan="2"><b><xsl:value-of select="sum(abonnement/facture/@montant)"/></b></td></tr>
  </table>
  <br/>
</xsl:for-each>

<p><b>Réalisé par : Rachid Ait Brahim</b></p>
</body>
</html>
</xsl:template>
</xsl:stylesheet>