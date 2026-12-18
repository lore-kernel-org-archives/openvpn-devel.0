Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7756606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CDdkHca5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FP+JLA7D;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FT/B1nll;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LHEcvHHx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dKXaeDyiE95fumPOVsNHjmEwmmihjizqNTBMi8OL/Rs=; b=CDdkHca5jZp44eaSz8TaKuDOhc
	aSv/XAu3/EmZ8ZHthkGbrYxOMIqVMApgAtftWF53tPnJxEMViQHhXzVPvJG9GMn+W8TDbZ+JF6gBk
	QqER5dMF0XWFmjD9ZO2TeQ/LHZzRiiDzXe8oWWx8nG84/pGhnwfsfG29TmH7C8CZ0RjU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeVr1-000000003IX-1YvY;
	Fri, 18 Dec 2026 11:10:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeVqz-000000003IP-2xCK
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 11:10:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1ogrEzTkwAhEtu8B7RwgyOVc0JcfMd9+IiHhOC/Vu1s=; b=FP+JLA7DrO4KKu8mQDkctcikJb
 g3h0+OXjUvZyFnF+wzezHPqBX3ZBa/zzVe4AYh5kRdZTZYrn3VrPjD6sicn6hIc3b19Za3V039nXM
 mGW20ApBV/nfwlVm3o+AW/xo/w73prarTadCl0cV+aeMipBbAiTMICh1oh4t7MOwvHOw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1ogrEzTkwAhEtu8B7RwgyOVc0JcfMd9+IiHhOC/Vu1s=; b=FT/B1nll04VLCNxHNBfSNqg0QP
 Z8taAT66BIzKUif6pg1FyVqQyTKEYhfVbC+W4bAU+2HGJLxXfBgN6kVLCidKUmhxqPFAdUTpFt0mx
 c3kH3kL4qMg+Ldi02kUea2rzTsb5X4kYUFk0x0UuTeLIKNh/LGcwY2aXTBHynbUZk56I=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeVqy-000000003tW-0jWp for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 11:10:25 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so18004325e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 03:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797592217; x=1798197017; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1ogrEzTkwAhEtu8B7RwgyOVc0JcfMd9+IiHhOC/Vu1s=;
 b=LHEcvHHxC3+so9PJ7soGrWFkf2U/er+aF5V8WXZ9FoZmDuGUEdtJujULUrANYTL3MX
 CmEocQRv3fHRzwwTJD6HQl07vjpWsTQ53ajt79W56boUB1bXrqH6xfT7uLevyS0rlXRZ
 mq3LTpUGPKGPqIAmhAbhFaXhqatEUHnQMiBXLlhBVq8+XKe3+jZy3G0nhdQ7dE9U+MLG
 /TV5r/tS6AhTlPC9lk7ZYnbm14UXm7BM0Ju51zvLfkLIvEOcO9s90BHx9IEtL7UjvrJ1
 im73NT2QZ2+4LV9whFx95L+6zZwxQCkZpKAwbf0+CMkH0oUvz1ChipoQm8fjmq9kn0me
 4alw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592217; x=1798197017;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1ogrEzTkwAhEtu8B7RwgyOVc0JcfMd9+IiHhOC/Vu1s=;
 b=t5Lw5roUbJ2BbwSH+7QMVsWqu10mO5plN3qCoS2lkYLDbkPuhsHPmhVq9lcdG6YSTm
 0/efYJd76/feIHCnpo+wFLGtQXY4lzE1usiLdYqIGgxGyKkq7O6TwV2D45bXeWnydDhb
 7IVsL4d8vq0TjRjcsvH/2dqeicQtD+9KsH/LxhHdotYezI3JV0WWjzIxVc2Wc8xPTxOq
 KE/PUXQhGBVs2lRGcxUeXU6Gr6BKo+v829lxdqCIrYBdgLvNsDHJwmcz6BSf7srDAd1Q
 gm074W9dAI8TuihB4AY3lTrC66dpnuvp/384Y14YY/xru5HWONUDWfHyMiEjKwkLKM8k
 arLQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGgcT6wDea8cA2Xxw3f96aV/sRX96Mzyb5d2AcSq7iBpsOVXqJUic7R2bQQCE8QqR42YF1w0ns+dkcYAGTP@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFrYswTTO0DdavuHMvcKx+w5+8Hj6GLAKeDEY/EdjaAgplCwwfj
 c+4VrZhmgCNWUZI5ky5rxNvKKiKqvkejPZh6WUKmIT16PIunLSJvM3GzAQ/geCkqM5RRsg83f+W
 EeMKcVsBC53FV96at0impep4WwQTjOmnBZQFbVaRJCo+zG0D0UpcW4R7eRicYW8y4dGlh
X-Gm-Gg: AZFdTZd24ZrXXORBo9BvycR0NLnafUgBRP4iGtGDfYBEIc3YbOQRmP28iVWsBRaGAdS
 AhtU+wUed7+/s0Mv17BvszY62uvLbthb89HOfGbuLmJtlr88TS84149m7PteZHs9gxrRJ4fvr0o
 RCB34iQpCeXdezGzB+flCMlHOrZEX5qUOlxcP9Rfp8OKLqhH7Dfp8ptXlLaminGmg/w6eVswAIs
 YgHmLboZw8EK4ViuzIksYXWvheqqP66edbeX4ZjaKCxQfrH9iC9Dp0aN9aa3QOVqgHhe2xfgB+A
 dwybqaN4HPLOV+4pd0F21MOm2ScqQUTpsBuure8BX0HNerQFvXBiL8lfIax3CuqzKmqWR0os26J
 eG7/I1p6TpvygC0tQTQJHCu0X8IN/xJwIbflytuwEETgGHDTbWL7Lp2kUloSfQTxa2l8cH/XGid
 H6gHs66v4aOBoL7EGmgGZ6BMhu4tUq41G9Aiq97GwG4zunYimzwZJi4jmljW4rv4tu6GsYmUj6/
 1fIaDH/Ff1UuUOS3uyEWkpLKFODftHVxOWWLayW+/d9ugrrsvT8wxlASMUvX6PFYAHf/31qdAv5
 QIfG7/PQQ8NMcZ9cDog1hEXMp2bwTqR3c8/Ju54+4K1fRh8415ohtmis4xvdlzrO7L7REfY4S9J
 fdesopBjQ+Avr9lR23LTwIxCua2avU2j6H4ncX92rq6Ofe1Qlpt0uuj3mmhWOjorDiISpO5Wd9d
 CAC0kUKeP6tDexIF6elW4MWzElsJ7acDK33LC0fg==
X-Received: by 2002:a05:600c:628d:b0:4bc:245f:67ab with SMTP id
 5b1f17b1804b1-4bd9e0dfc90mr86873805e9.35.1797592216918; 
 Fri, 18 Dec 2026 03:10:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e60bsm17921914f8f.11.2026.12.18.03.10.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:10:16 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 11:10:15 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57
X-Gerrit-Change-Number: 2397
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2397?usp=email>
X-Gerrit-Commit: a1f7c31978bf0e7676c8d4f0d8b5506b49ec91b7
In-Reply-To: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
References: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjQwMDk4MDAwLkk1ZDU3ODFjODFmYmVhNzM4MzNhOWJkNjE5NmM1ODNmYTE4OTczYTU3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bca5c3271b0d2ee361d7c633b7aac99aa3ae3e2f-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeVqy-000000003tW-0jWp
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6832552091458475192=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6832552091458475192==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="+sqI7ErH61g="; charset=UTF-8

--+sqI7ErH61g=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2397?usp=3Demail )

Change subject: ssl: don't report a missing=
 string length as success
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

ssl: don't report a missing string length as success

read_st=
ring() negated the result of buf_read_u16(), so a length that
couldn't be r=
ead (-1) came back as 1, a successful read of an empty
string=2E A key meth=
od 2 message that ended before the options, username
or password was accept=
ed as if they had been sent=2E

Return -1 when the length can't be read and=
 handle a zero length
separately=2E Document where each result leaves the b=
uffer=2E

Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57
Signed-off-b=
y: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Frank Lichtenheld <fra=
nk@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2397
Message-Id: <20261215123906=2E28129-1-gert@greenie=2Emuc=2Ede>
URL: =
https://lore=2Ekernel=2Eorg/openvpn-devel/20261215123906=2E28129-1-gert@gre=
enie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M=
 src/openvpn/ssl=2Ec
1 file changed, 18 insertions(+), 7 deletions(-)




d=
iff --git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec
index acdc7e5=2E=2E52=
7d056 100644
--- a/src/openvpn/ssl=2Ec
+++ b/src/openvpn/ssl=2Ec
@@ -1895,2=
0 +1895,31 @@
  * buffer \c buf=2E Will return the non-negative value if re=
ading was successful=2E
  * The returned value will include the trailing 0 =
byte=2E
  *
- * If the message is over the capacity or could not be read
- =
* it will return the negative length that was in the
- * header and try to =
skip the string=2E If the string cannot be skipped, the
- * buf will stay a=
t the current position or position + 2
+ * If the header itself cannot be r=
ead, -1 is returned and the buffer stays
+ * at the current position=2E If =
the length reported by the header is zero,
+ * zero is returned and the buf=
fer is at position + 2=2E If the length reported
+ * by the header is bigge=
r than @p capacity, \c -length is returned and the
+ * buffer is either at =
position + 2 + length or position + 2 (depending on
+ * whether @c length i=
s also bigger than the length of the buffer)=2E If the
+ * length reported =
by the header is not bigger than @p capacity but the
+ * string cannot be r=
ead, \c -length is returned and the buffer is at
+ * position + 2=2E
  */
 =
static int
 read_string(struct buffer *buf, char *str, const unsigned int c=
apacity)
 {
     const int len =3D buf_read_u16(buf);
-    if (len < 1 || l=
en > (int)capacity)
+    if (len < 0)
+    {
+        return -1;
+    }
+  =
  if (len =3D=3D 0)
+    {
+        return 0;
+    }
+    if (len > (int)ca=
pacity)
     {
         buf_advance(buf, len);
-
-        /* will also retu=
rn 0 for a no string being present */
         return -len;
     }
     if =
(!buf_read(buf, str, len))

-- 
To view, visit https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2397?usp=3Demail
To unsubscribe, or for help writing mail fi=
lters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Me=
ssageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57
Gerrit-Change-Number: 2397=

Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eo=
rg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Revie=
wer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <=
openvpn-devel@lists=2Esourceforge=2Enet>

--+sqI7ErH61g=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2397?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">ssl: don&#39;t report a missing st=
ring length as success<br><br>read_string() negated the result of buf_read_=
u16(), so a length that<br>couldn&#39;t be read (-1) came back as 1, a succ=
essful read of an empty<br>string=2E A key method 2 message that ended befo=
re the options, username<br>or password was accepted as if they had been se=
nt=2E<br><br>Return -1 when the length can&#39;t be read and handle a zero =
length<br>separately=2E Document where each result leaves the buffer=2E<br>=
<br>Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57<br>Signed-off-by: =
Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Frank Lichtenhel=
d &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2397<br>Message-Id: &lt;20261215123906=2E28129-1-gert@gr=
eenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/2026=
1215123906=2E28129-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering=
 &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/ssl=2Ec<br>1 file =
changed, 18 insertions(+), 7 deletions(-)<br><br></pre>
<pre style=3D"font-=
family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src=
/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec</span><br><span>index acdc7e5=2E=2E5=
27d056 100644</span><br><span>--- a/src/openvpn/ssl=2Ec</span><br><span>+++=
 b/src/openvpn/ssl=2Ec</span><br><span>@@ -1895,20 +1895,31 @@</span><br><s=
pan>  * buffer \c buf=2E Will return the non-negative value if reading was =
successful=2E</span><br><span>  * The returned value will include the trail=
ing 0 byte=2E</span><br><span>  *</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">- * If the message is over the capacity or could not be read</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">- * it will return the neg=
ative length that was in the</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">- * header and try to skip the string=2E If the string cannot be skip=
ped, the</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * buf will s=
tay at the current position or position + 2</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * If the header itself cannot be read, -1 is retur=
ned and the buffer stays</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * at the current position=2E If the length reported by the header is =
zero,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * zero is ret=
urned and the buffer is at position + 2=2E If the length reported</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * by the header is bigger th=
an @p capacity, \c -length is returned and the</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * buffer is either at position + 2 + length or =
position + 2 (depending on</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * whether @c length is also bigger than the length of the buffer)=
=2E If the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * length=
 reported by the header is not bigger than @p capacity but the</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * string cannot be read, \c -le=
ngth is returned and the buffer is at</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * position + 2=2E</span><br><span>  */</span><br><span> =
static int</span><br><span> read_string(struct buffer *buf, char *str, cons=
t unsigned int capacity)</span><br><span> {</span><br><span>     const int =
len =3D buf_read_u16(buf);</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    if (len &lt; 1 || len &gt; (int)capacity)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    if (len &lt; 0)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        return -1;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    if (len =3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        re=
turn 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    if (len &gt; (int)capa=
city)</span><br><span>     {</span><br><span>         buf_advance(buf, len)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        /* will also return 0 for a no st=
ring being present */</span><br><span>         return -len;</span><br><span=
>     }</span><br><span>     if (!buf_read(buf, str, len))</span><br></pre>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/239=
7?usp=3Demail">change 2397</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2397?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: merged =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57 </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2397 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-=
Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>

</body></html>
--+sqI7ErH61g=--


--===============6832552091458475192==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6832552091458475192==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6832552091458475192==--

