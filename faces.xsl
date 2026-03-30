<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
    <head>
      <title>AI Face Recognition System</title>
      <style>
        body {
          font-family: Arial, sans-serif;
          background-color: #f0f4f8;
          padding: 30px;
        }
        h1 {
          color: #2c3e50;
          text-align: center;
        }
        table {
          width: 80%;
          margin: 20px auto;
          border-collapse: collapse;
          background-color: white;
          box-shadow: 0 2px 8px rgba(0,0,0,0.1);
          border-radius: 8px;
          overflow: hidden;
        }
        th {
          background-color: #2c3e50;
          color: white;
          padding: 12px 16px;
          text-align: left;
        }
        td {
          padding: 10px 16px;
          border-bottom: 1px solid #ddd;
        }
        tr:hover {
          background-color: #f5f5f5;
        }
        .identified {
          color: green;
          font-weight: bold;
        }
        .unidentified {
          color: red;
          font-weight: bold;
        }
      </style>
    </head>
    <body>
      <h1>AI Face Recognition Results</h1>
      <table>
        <tr>
          <th>ID</th>
          <th>Name</th>
          <th>Confidence (%)</th>
          <th>Status</th>
          <th>Timestamp</th>
        </tr>
        <xsl:for-each select="facerecognition/record">
          <tr>
            <td><xsl:value-of select="id"/></td>
            <td><xsl:value-of select="name"/></td>
            <td><xsl:value-of select="confidence"/></td>
            <td>
              <xsl:choose>
                <xsl:when test="status='Identified'">
                  <span class="identified">
                    <xsl:value-of select="status"/>
                  </span>
                </xsl:when>
                <xsl:otherwise>
                  <span class="unidentified">
                    <xsl:value-of select="status"/>
                  </span>
                </xsl:otherwise>
              </xsl:choose>
            </td>
            <td><xsl:value-of select="timestamp"/></td>
          </tr>
        </xsl:for-each>
      </table>
    </body>
    </html>
  </xsl:template>

</xsl:stylesheet>