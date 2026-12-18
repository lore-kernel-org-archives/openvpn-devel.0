Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2161606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cV5NJA95;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gvs+6/3S;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EFXhyhWN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fXBlzzbZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YBZ1BdilR96zDWDBkC/3lnjaPopbXSZVOSq+LI1N8rE=; b=cV5NJA95+ty75dnNagyG/5BvSb
	9bwBLk6aq1a3WGj3X0wr/1SFi8TZCDrhbU/EFxXVnGHo6EtA/VZFRwuYahrs4ZG8K34JIppzdtrao
	YfxG8p9+fKQOWfIRCISL2S4I0E0CNeS7z01OClkG5+nfeJ2cpimXC4gCKqLpF24oHL1A=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeVqz-000000004Id-1RTI;
	Fri, 18 Dec 2026 11:10:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeVqy-000000004IS-1U6u
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 11:10:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pJKvHkGfKJL9gsT6lbLx7vCJ0lSHMKW/QcmAVJ1n3NU=; b=gvs+6/3S19kB3FENJKBWJGmavP
 Gmyl/4SXQc7bomD+TLt4YMGM/9P6W6DbDUnYjOWKmXeLV4dzz7dvWKD7PEeAsMmDCYJ8R/BdjE4MA
 3LnFFhEyREuvbc8eHZkWW5n/4iBQG9iym4dWnyuYZzy/MLu1Sba3KVHRWdZU3zg2w9IQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pJKvHkGfKJL9gsT6lbLx7vCJ0lSHMKW/QcmAVJ1n3NU=; b=EFXhyhWNS8SGXPsSne0Gg6hJaP
 0Pn8yRCaMD2WgJIibnpsPI4jMYUysCPwVcAYYg3A8zJApJd7UO2j2ZfS81rgR4+pHwNuYOzohEeE1
 0WtMMPV102opL30MNU8kvUbCVYoC1XFtLR6LRgK4+GuwawU/agxaGrQS5gdO2z0M5kIQ=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeVqw-0000000025j-2c5N for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 11:10:24 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so18266675e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 03:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797592216; x=1798197016; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pJKvHkGfKJL9gsT6lbLx7vCJ0lSHMKW/QcmAVJ1n3NU=;
 b=fXBlzzbZoao/mlgGPTS3McPACdyhe7fDnqCTeAUn6jp2wbQQXfwaIs/1nwsYJ+aPqx
 y4fCi2FUHt3Gay3+WpkGxPFBMUjQM47lB7PTn8ofvzJ7cFADtG8XaaBnVIRXC0vzjD0+
 reokPAlTungCodVhHGU9vCbdQBT7J1A90NAPGIn4llivwz/w7f+wvUqxu074jHxzL5V1
 bGBR0taKkqLpEKaIckBOAmM6VRfsy4nTYD6WbbjR5UPhV2ioLxSbcW55Tm+CBByJjAF5
 gepf2FJo9USLuZTS2vPddB5tLwC+X+gjStNPfjf5z7fJn2Cmml14ZFVuqPf0Qj+s5MKk
 d7Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592216; x=1798197016;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=pJKvHkGfKJL9gsT6lbLx7vCJ0lSHMKW/QcmAVJ1n3NU=;
 b=C6BnDaVTLPqnwaNa/fBJpg7a0YIh7ogD11Eht7IOs3edkangYFE02hjqBhEUQVyM+v
 qgXSK3reb1laz6tvhiVij/6dqbGrBxy6WRzPWOeA2pa5H0Gwp8zJ6YB8SC/bjBNJwAFz
 U4Om/jQhrYPTBchZgifs/uJhIFaoKnYGf94Qj6al8nZf4fqm12sNwvJsszets/JEoXrk
 /jCFaDt65FUJJ0GJvwibj6SU41f7RYrLdgx8zd7EOt6T00WSdx/VEAhke3ltmfS5VJsp
 kHbkEa9yti6EYZjaxHR637JkNgcsUPW3AEYtI5K1dl/PYQqrcyncr8MHI94cJBZohZ+9
 VvyA==
X-Gm-Message-State: AB4q+uELxiROE5lmifIXY3Tyev6Vy9DruK3clno+1bThh20V/MxRpgP7
 itMhx7c1Wk/Rdjl/i+YXFFXAr9XcCcXB6L0asLb03HJQyeTHY5PiqBIu8cd+6tp0v/go/I7/M48
 lsY38yCNHuUSVESjNpwtPS1lywEQgHTVltj/12F+GEsH5SHJCldqTRegqZRP65xyRkiow
X-Gm-Gg: AZFdTZchYg6r/jZ8aIeUekZ8AofbsYCrWNTICWw7hgX+KxlxKWXPbbZbyRVEsvelQdf
 7NF18ORkxJL1SXstHBG2ZdIqu21MFGTdgoqFtbo1jNDreur0Qc60JjysV1zZ+7S6zUSIu1dJ/9Z
 O/P6DBeak1S2XiruPs61atAeiE1NE1y6IM2jtB6VH3TB5XzA6gpy5cRt5vaRDeNFCdYY8FA3ZDq
 XZdYqjGxnAR0Y35mrW5MST3N0ASafFmb3PKA0KEYdh+i3zYTWDSJY/tGalBGBQThgo/AzURWMQY
 A1hIqBAZwPpBhGvejO6pNTsjNT1Ag3tg5l9Pdb4de4XGRdiRR4/V0wqDNg5McfogEVeWSlTkWGl
 ye3ALDKDqRh20ItNwsui4fbVl+1dImWNinTvSKbFWa1cWVBzc9vXTaHiDUDKECxe7X1RN8YxVRn
 JP05ouHfhAWRwJTzHvehRmYhrzsfHyKLpr+3hOUjaqQ6Ux2bfx3sYITKsDknsebCZv+bgYooqPA
 gxCQG5YvJVOMv+1lZWwlDi8U/yVBXjdbfhGDMMOPem7LfUoOLBSlrNxJF803pKTx1XuU3l/m8CZ
 m/AtXfCfW9Epe8gjHV03oLJsgGUopsncyqu+6JaynkGtmN8QKmfzqfgEcZyBgx0mXn/P3OM+Jz+
 l4PXnRGMmJkcgs4wJbTyiGB3lC5ynrwpl5hTJiKSyMWm7K91oLUE8rLCCmnoUzI+mbS8yU84GBD
 i+3nE3ks8GVztRlo7PZRu6keBfGNrbiIEg1bi5cA==
X-Received: by 2002:a05:600c:1d02:b0:4bc:2e89:8cfb with SMTP id
 5b1f17b1804b1-4bd9df4516emr77275015e9.2.1797592215462; 
 Fri, 18 Dec 2026 03:10:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda36873absm38572415e9.0.2026.12.18.03.10.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:10:15 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 11:10:14 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57
X-Gerrit-Change-Number: 2397
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2397?usp=email>
X-Gerrit-Commit: a1f7c31978bf0e7676c8d4f0d8b5506b49ec91b7
In-Reply-To: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
References: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjQwMDk4MDAwLkk1ZDU3ODFjODFmYmVhNzM4MzNhOWJkNjE5NmM1ODNmYTE4OTczYTU3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bca5c3271b0d2ee361d7c633b7aac99aa3ae3e2f-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeVqw-0000000025j-2c5N
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ssl: don't report a
 missing string length as success
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4345965429310376554=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4345965429310376554==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="mkh+nFiYmgI="; charset=UTF-8

--mkh+nFiYmgI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2397?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Frank Lichtenheld


Change subject: ssl: don't report a =
missing string length as success
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

ssl: don't report a missing string length as success

r=
ead_string() negated the result of buf_read_u16(), so a length that
couldn'=
t be read (-1) came back as 1, a successful read of an empty
string=2E A ke=
y method 2 message that ended before the options, username
or password was =
accepted as if they had been sent=2E

Return -1 when the length can't be re=
ad and handle a zero length
separately=2E Document where each result leaves=
 the buffer=2E

Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57
Signed=
-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Frank Lichtenhel=
d <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2397
Message-Id: <20261215123906=2E28129-1-gert@greenie=2Emuc=2Ede>=

URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261215123906=2E28129-1-ge=
rt@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>=

---
M src/openvpn/ssl=2Ec
1 file changed, 18 insertions(+), 7 deletions(-)=



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/97/23=
97/3

diff --git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec
index acdc7e5=
=2E=2E527d056 100644
--- a/src/openvpn/ssl=2Ec
+++ b/src/openvpn/ssl=2Ec
@@=
 -1895,20 +1895,31 @@
  * buffer \c buf=2E Will return the non-negative val=
ue if reading was successful=2E
  * The returned value will include the tra=
iling 0 byte=2E
  *
- * If the message is over the capacity or could not be=
 read
- * it will return the negative length that was in the
- * header and=
 try to skip the string=2E If the string cannot be skipped, the
- * buf wil=
l stay at the current position or position + 2
+ * If the header itself can=
not be read, -1 is returned and the buffer stays
+ * at the current positio=
n=2E If the length reported by the header is zero,
+ * zero is returned and=
 the buffer is at position + 2=2E If the length reported
+ * by the header =
is bigger than @p capacity, \c -length is returned and the
+ * buffer is ei=
ther at position + 2 + length or position + 2 (depending on
+ * whether @c =
length is also bigger than the length of the buffer)=2E If the
+ * length r=
eported by the header is not bigger than @p capacity but the
+ * string can=
not be read, \c -length is returned and the buffer is at
+ * position + 2=
=2E
  */
 static int
 read_string(struct buffer *buf, char *str, const unsi=
gned int capacity)
 {
     const int len =3D buf_read_u16(buf);
-    if (le=
n < 1 || len > (int)capacity)
+    if (len < 0)
+    {
+        return -1;
=
+    }
+    if (len =3D=3D 0)
+    {
+        return 0;
+    }
+    if (len=
 > (int)capacity)
     {
         buf_advance(buf, len);
-
-        /* will=
 also return 0 for a no string being present */
         return -len;
     =
}
     if (!buf_read(buf, str, len))

-- 
To view, visit https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2397?usp=3Demail
To unsubscribe, or for help writi=
ng mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail
=

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57
Gerrit-Chan=
ge-Number: 2397
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razv=
anc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: =
openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--mkh+nFiYmgI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2397?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Frank Lichtenheld</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">ssl: don&#39;t report a missing string length as success<br><br>read_st=
ring() negated the result of buf_read_u16(), so a length that<br>couldn&#39=
;t be read (-1) came back as 1, a successful read of an empty<br>string=2E =
A key method 2 message that ended before the options, username<br>or passwo=
rd was accepted as if they had been sent=2E<br><br>Return -1 when the lengt=
h can&#39;t be read and handle a zero length<br>separately=2E Document wher=
e each result leaves the buffer=2E<br><br>Change-Id: I5d5781c81fbea73833a9b=
d6196c583fa18973a57<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt;<br>Acked-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<b=
r>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397<br>Message-Id=
: &lt;20261215123906=2E28129-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://=
lore=2Ekernel=2Eorg/openvpn-devel/20261215123906=2E28129-1-gert@greenie=2Em=
uc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>-=
--<br>M src/openvpn/ssl=2Ec<br>1 file changed, 18 insertions(+), 7 deletion=
s(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418=
/openvpn refs/changes/97/2397/3</pre><pre style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/ssl=2Ec b/=
src/openvpn/ssl=2Ec</span><br><span>index acdc7e5=2E=2E527d056 100644</span=
><br><span>--- a/src/openvpn/ssl=2Ec</span><br><span>+++ b/src/openvpn/ssl=
=2Ec</span><br><span>@@ -1895,20 +1895,31 @@</span><br><span>  * buffer \c =
buf=2E Will return the non-negative value if reading was successful=2E</spa=
n><br><span>  * The returned value will include the trailing 0 byte=2E</spa=
n><br><span>  *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * If =
the message is over the capacity or could not be read</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- * it will return the negative length that =
was in the</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * header a=
nd try to skip the string=2E If the string cannot be skipped, the</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">- * buf will stay at the current=
 position or position + 2</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * If the header itself cannot be read, -1 is returned and the buffer=
 stays</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * at the cur=
rent position=2E If the length reported by the header is zero,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * zero is returned and the buff=
er is at position + 2=2E If the length reported</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * by the header is bigger than @p capacity, \c=
 -length is returned and the</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * buffer is either at position + 2 + length or position + 2 (depe=
nding on</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * whether =
@c length is also bigger than the length of the buffer)=2E If the</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * length reported by the hea=
der is not bigger than @p capacity but the</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * string cannot be read, \c -length is returned and=
 the buffer is at</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 position + 2=2E</span><br><span>  */</span><br><span> static int</span><br=
><span> read_string(struct buffer *buf, char *str, const unsigned int capac=
ity)</span><br><span> {</span><br><span>     const int len =3D buf_read_u16=
(buf);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (len &lt=
; 1 || len &gt; (int)capacity)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    if (len &lt; 0)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     return -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (len =3D=3D=
 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        return 0;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    if (len &gt; (int)capacity)</span><br><spa=
n>     {</span><br><span>         buf_advance(buf, len);</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        /* will also return 0 for a no string being present *=
/</span><br><span>         return -len;</span><br><span>     }</span><br><s=
pan>     if (!buf_read(buf, str, len))</span><br></pre><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=3Demail">chang=
e 2397</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2397 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@=
lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvp=
n-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></ht=
ml>
--mkh+nFiYmgI=--


--===============4345965429310376554==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4345965429310376554==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4345965429310376554==--

