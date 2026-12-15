Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3052606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dHNo4k8L;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Mq07J8Z1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ekrxc8qj;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dgN5sZqv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9C6jcoTAVeJ8MnNhuvbKkq6R3+U5Jn7GIXwbrOJc/3U=; b=dHNo4k8L+dvzqJqd9eM4ZbSXlJ
	gkCxrfVDKfUv/Ik4Z9UYiwwy3ArcfyLgxOeuJcAEFM26QUl1SR3+trJZoHK69xzAyc9FtAMsl72ID
	l7iUWbu2oCwz+8503zwvoPJNhcTVl3Crk7n5rcBfOaX8wAPVNqF3dEzwuG5+ZIQ3mUlo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdV3P-00000000224-2LlB;
	Tue, 15 Dec 2026 16:07:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdV3D-00000000216-3BOK
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 16:06:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+oG1y/XD/084s0eIo0DN1ejfDDJY+rBwpYUyokJNCo8=; b=Mq07J8Z1qAIHzATqA1ZguCMYaN
 e6ofET1RepDKAVTie7j/6e/MqkcnrIa7YxchnmpsnKlWhTGyt26J2kcRPC+HPt+W20pvjs7/6tPFU
 DPj0nq3Ru/zk0iPNdoUMr8HyHff1LFOabLVzW+GIUcS8a2qYtymIFmQ8tsyMSqdDtCVM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+oG1y/XD/084s0eIo0DN1ejfDDJY+rBwpYUyokJNCo8=; b=ekrxc8qjKaFGF9IzUISlZj5/+U
 SkqVjyoy1SNO7NBl/OlDNYKTnfdcz4VQxGRaYpwNpYC6y1UvqA0z6xiHccThyGzp3khtSMw3aoHv6
 R2xjrgf1+gAU7sjQQ/cpDwPlcdJeAUCGZxXPwh0YRjkqAMiOMJ+u8qcSH9SLBPN79hA0=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdV3C-000000004ln-1aI0 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 16:06:51 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso887693f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 08:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797350804; x=1797955604; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+oG1y/XD/084s0eIo0DN1ejfDDJY+rBwpYUyokJNCo8=;
 b=dgN5sZqvbIXmGbQ5cL/ozQ1h0TFFnqsHlnVzRLa5U90wvf/d+3hb+ju0Eh7X/YsI+L
 L6/YXS7tnAHXW03K07GyECV2e8ryV94AB/Srql0Q0ZlTv5j/LcqLDlfauzXDqK1lO6Bp
 Z1+vMMvmcu7X2NTn3dIlo01JT455EgAJWV5ZrZu+A/kkTsVqNi/905mIbaqbobV3sAbT
 3JDpQiD7XSFL+JcRs3TCAotOMiJzYmpeDehvxbZ/RXLgEX+DuwygKqduTCzXLOmgsv9j
 TLFXnxbhO+UBua9TSg7DlXJ92KhmbHa96yjR3/eOHR3CGbG2ep4cwU637dMx6hKQjM4v
 88xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797350804; x=1797955604;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+oG1y/XD/084s0eIo0DN1ejfDDJY+rBwpYUyokJNCo8=;
 b=2404waaUyr4kQSR1yjjLbthpfEb9mq0uYAO70hgQzqInTzBQvlLXiiqA88BdyEtnut
 vLAfrUu6CJcmf4Z+MZzeu+JAIhFE0v8g8rQ1ddqdyl4eBZLkT1ZMaP1S4L0QIkm7rg1i
 VCQEFzjMO/QaUdEr73YOgXLkpSgu3DTEXOi7SIkNSoAoGS1ee4izKVJXEsf4uvZ+bN+e
 jG7u8Bu+sak+SGvfpS9bc23rDhSzF3brLjSvhwv41Uy+w669jxOZEwFRwDYiHe6P/WLH
 +mV6g4pT9eXs0ziyRSr66XsQrFT2cBy2B4KnmH3uySdz2qOtpZqa4FpgaSd5Ob9Nnwnb
 zR6A==
X-Forwarded-Encrypted: i=1;
 AL+hErEsZ6ZbmYIu8O/nXVaF83Efa4YSaQg/77ic/TpF56OmA92pr8+u9xRcD3A/6VfV+9cwR0n5NqDsc8E2uM/Y@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFcU4mwvE8aHifA+3XzV7gkxlz+dIbyAqsC+AObNlwUIpqgkkU5
 g8ZICMksVeHhzOIXDFLguhxM+ClMt1jbtE7LfJlPJKwVuoekeKFzDYFgl26RYx4IMbt/k/Jefph
 lIz3jRdFbTh39h5ufRFZZgxLQEj0KtGT1YGgzkMFF1z9x7zofKG57kWPpmvX89J3GOIPlFJrjG8
 xvoACcRw==
X-Gm-Gg: AZFdTZfLMXoTyrZA+BOnZXFtJYxedDmoGf2gZoUIWWOZ+G7VQC3xtOMv8YGiJ8ZtbBi
 n5zRxKkdtOQlnV44ZiTZFLAh6YSVdl5faXFNJ51evsyWNjE7IAUePmNr9R1z6HXNZf7kRtiRT/X
 Ehy+TDnPQfWWRGzPwVQbHzn3sPrgZGeaJGROcbwN3EGFTpMseX1ztfGx7FPocOg9e0CthkRIY2o
 Nv57rbY3mVo1CCnwcGr5xjeVLGk95bSvV8Y2bOrk3eAHiedlEACY8cYed5pYnuXK58osQznu2We
 GMggeewkMSS/Mh0xwS1EnAQ5/LN6H4GFdfONuMqmp96o9wMQBTM9uPcllgouhNToj6YSh/XR3AI
 JzusTkODvd1GD2fDqToejtVISk2L8xN91KFy1N/Z4yzfqeYxjSQR/Jt+2TCJbm+qqfv4MDaE1qu
 yGWmYoI2C8QfBvaPFlbY205Lx8i7rY5FFfuGjETIM7dsbPBKmBFYqC0iF1BCzZHptiqeuHIrDM1
 TFnpUeE4t4VMT7AEh0/szJQvuA//VXQM8YMYuwic4XSdviwp/FU6BwIF5OScfNZyqzEtChfhmEK
 5j47eCyaVgmotGmckfLUADWtgkVW6/JBzZG5z9UYL1k8TokslXagURaTWypZGnq83l12oo+CKOi
 ZfQ8PXayCMZ4wlutgNBLd9HeumUeKwOhj1dTmXESl525ogJEzu26ddQyD0KWM0vzgjvXQ2I8j5P
 uQmNqrqrfTy2a4tlTnnsHLm6dzQ0DIZycuVpiXPQ==
X-Received: by 2002:adf:ef08:0:b0:4b8:6c3e:95f5 with SMTP id
 ffacd0b85a97d-4e90626c170mr4344451f8f.30.1797350803685; 
 Tue, 15 Dec 2026 08:06:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e8f59aasm4585278f8f.30.2026.12.15.08.06.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:06:43 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 16:06:43 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I47e133147b8ad74188fb226a8f200e05c0cedbe0
X-Gerrit-Change-Number: 2401
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2401?usp=email>
X-Gerrit-Commit: 4f2f0b7c5c4c149fad35b9639c91185c5b91d7d2
In-Reply-To: <gerrit.1796286338000.I47e133147b8ad74188fb226a8f200e05c0cedbe0@gerrit.openvpn.net>
References: <gerrit.1796286338000.I47e133147b8ad74188fb226a8f200e05c0cedbe0@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg2MzM4MDAwLkk0N2UxMzMxNDdiOGFkNzQxODhmYjIyNmE4ZjIwMGUwNWMwY2VkYmUwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cdd5712e1ff2c457788f160e1875c6435318149c-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdV3C-000000004ln-1aI0
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: options: reject
 --hand-window 0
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
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0039565074430098695=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0039565074430098695==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="PQMS82scI6w="; charset=UTF-8

--PQMS82scI6w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2401?usp=3Demail )

Change subject: options: reject --hand-wind=
ow 0
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options=
: reject --hand-window 0

--hand-window was parsed with positive_atoi(), wh=
ich accepts 0=2E A UDP
server then divided by zero in calculate_session_id_=
hmac() when the
first client reset arrived, and no handshake could complete=
 within 0
seconds anyway=2E

Require a value of at least 1, like --tls-time=
out=2E

Change-Id: I47e133147b8ad74188fb226a8f200e05c0cedbe0
Signed-off-by:=
 Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <gert@green=
ie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2401
=
Message-Id: <20261214105525=2E395-1-gert@greenie=2Emuc=2Ede>
URL: https://w=
ww=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42690=2E=
html
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvp=
n/options=2Ec
1 file changed, 4 insertions(+), 1 deletion(-)




diff --git=
 a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 48e8333=2E=2E055=
83c6 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ =
-7486,7 +7486,10 @@
     else if (streq(p[0], "hand-window") && p[1] && !p[=
2])
     {
         VERIFY_PERMISSION(OPT_P_TLS_PARMS);
-        options->h=
andshake_window =3D positive_atoi(p[1], msglevel);
+        if (!atoi_const=
rained(p[1], &options->handshake_window, p[0], 1, INT_MAX, msglevel))
+    =
    {
+            goto err;
+        }
     }
     else if (streq(p[0], "t=
ran-window") && p[1] && !p[2])
     {

-- 
To view, visit https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2401?usp=3Demail
To unsubscribe, or for help writ=
ing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=


Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
=
Gerrit-Change-Id: I47e133147b8ad74188fb226a8f200e05c0cedbe0
Gerrit-Change-N=
umber: 2401
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-d=
evel <openvpn-devel@lists=2Esourceforge=2Enet>

--PQMS82scI6w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2401?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">options: reject --hand-window 0<br=
><br>--hand-window was parsed with positive_atoi(), which accepts 0=2E A UD=
P<br>server then divided by zero in calculate_session_id_hmac() when the<br=
>first client reset arrived, and no handshake could complete within 0<br>se=
conds anyway=2E<br><br>Require a value of at least 1, like --tls-timeout=2E=
<br><br>Change-Id: I47e133147b8ad74188fb226a8f200e05c0cedbe0<br>Signed-off-=
by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Gert Doering=
 &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2401<br>Message-Id: &lt;20261214105525=2E395-1-gert@greenie=
=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@list=
s=2Esourceforge=2Enet/msg42690=2Ehtml<br>Signed-off-by: Gert Doering &lt;ge=
rt@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/options=2Ec<br>1 file cha=
nged, 4 insertions(+), 1 deletion(-)<br><br></pre>
<pre style=3D"font-famil=
y: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/open=
vpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>index 48e8333=2E=
=2E05583c6 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><=
span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -7486,7 +7486,10 @@</=
span><br><span>     else if (streq(p[0], &quot;hand-window&quot;) &amp;&amp=
; p[1] &amp;&amp; !p[2])</span><br><span>     {</span><br><span>         VE=
RIFY_PERMISSION(OPT_P_TLS_PARMS);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        options-&gt;handshake_window =3D positive_atoi(p[1], ms=
glevel);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if =
(!atoi_constrained(p[1], &amp;options-&gt;handshake_window, p[0], 1, INT_MA=
X, msglevel))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            goto=
 err;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</spa=
n><br><span>     }</span><br><span>     else if (streq(p[0], &quot;tran-win=
dow&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span>     {</span><=
br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2401?usp=3Demail">change 2401</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2401?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>=

<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Id: I47e133147b8ad74188fb226a8f200e05c0cedbe0 </=
div>
<div style=3D"display:none"> Gerrit-Change-Number: 2401 </div>
<div st=
yle=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"=
> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert=
 Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"=
> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; =
</div>

</body></html>
--PQMS82scI6w=--


--===============0039565074430098695==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0039565074430098695==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0039565074430098695==--

