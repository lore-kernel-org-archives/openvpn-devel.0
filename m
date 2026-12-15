Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BD6606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TLjhB2Tz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=glsyaCa1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bn3fo/Ah;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DILYG+E2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nZ8TAG+WRkhQqFqJOBOwuvdT96ufQ9JQpclpmGecoNA=; b=TLjhB2TzX2KB5g2RXzRtFpdO2o
	aKeWnDe1U+LmR9RYqA1IvwP8W+RUPAyEGb/rcqtDI3IIDJ5AWuXlq/a1pGWgB5uGJk3QpzBgRIbXG
	tApsmPjwuWd2s5xfGXHd1xikvYKbP0Ji/jucGPkLW/J9Sn07w1MCeVXKAb0sotmTPA+g=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdV3O-000000003Uk-0ZAH;
	Tue, 15 Dec 2026 16:07:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdV3D-000000003UC-1C9i
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 16:06:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fSp8h8NDCnCJ6ITV6f2Qb14QBKYeeCVzzL+G+7uGuTo=; b=glsyaCa1zEqHZ/cWFqCajANlPe
 kEvnPVsuOWDmAR9Eo67N0Hh7BcHBbN6mJhOmUrkllqFUmtcX+hkvycBCBV2dbvVYDHbImsY2Irl6R
 GhJO7ifpodO1SftSl/ZnAsC+mQl5rfSwNEwdOS5DdsvxkZktVk5TvqKmzsqTzD5YEAd0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fSp8h8NDCnCJ6ITV6f2Qb14QBKYeeCVzzL+G+7uGuTo=; b=bn3fo/Ah2TelYMdVm3jJbV/LrI
 qaVJq3MkW6LgbsHp1wRiIbZlmABCTZoOQP8NZfp/k4d+fF5WpBcFwCyqAygGPcUwtw3iRur8JG6tC
 DEjY4MwPhBBn7mDpIUeJ9DyjIsFdbs9P87FQStgrYgzHI6nPm6Y82CsCKT0nWN/Ymq9c=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdV3B-000000006Yy-2ppj for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 16:06:51 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so11923795e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 08:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797350803; x=1797955603; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fSp8h8NDCnCJ6ITV6f2Qb14QBKYeeCVzzL+G+7uGuTo=;
 b=DILYG+E27ax72DSSZj2E0O7KkO0qHRS+KbnMukEpXX5WqXyqrSxtehcHpvuTwKP7C5
 mhR4kGgO18LHaPuAIMf4aa3iUwqPeyLTGYA9iGxRT4o4KGsJ0JSjLp9Ok1KmXHHY0Mho
 Qu+4iso0FZ/W5q+gDr0TA8nOnl8YhcQHgDsPWV9hJIxPhRp6nkI5Sdehkn0LyUVQDPPp
 9s/0MIMRpsHEawRkL66IP0nnwaM3+rh3t35+n3hN5dosWPBPtv6gS7zKA8lsF909q2Ve
 cIzd4ejSiM+wXE8sy7Fyreqo5s9AZo8FVO4UFcVWVRWPvJAcPZmeZlk6K51Eq6xbXFrA
 HLGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797350803; x=1797955603;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=fSp8h8NDCnCJ6ITV6f2Qb14QBKYeeCVzzL+G+7uGuTo=;
 b=F3TXQDQS5+kclZX91FM/D+z9P9kc2qPAbDPGu1v+R31PoOyPvbIRm6eus93wmXH+H6
 WPaggtSJuJVoNSlH0DGc9p2FAQwVWSHC1yfZ7d4qb7SDYnU1xopyVbSiYDC1Yoo2L2zE
 fsuPzI7eXfFL/dHRPbGJxqcKSUBAuQQ4fKPdJCrkFqtS+qzWLePp0kW1E8H22596v0g3
 jRB0A4FTzGnX2++ONVX1GdNJI9HUiQMdSpsX5PW5jh29UWMawPEIzcNit/VV1sprFsGq
 c+y+CdD+7xi9xMwka45xozRY2xTPeqDOj6kP56HEgHZGknbbPxmpeVgXUvtaFUsR1VPQ
 AECQ==
X-Gm-Message-State: AB4q+uFpJMsIuP7aOVwF2LjtpdmbM070ZpWIwe9o1QHZbs1bSb4mQUWh
 mjUhhMV4h9E69Zlxtl9jatl4xbwMJhU3QfUBFEWUsEl2t0GiUJDt39eWdEbdNqSd43oZyCmPXbN
 HyoE8zbG8RhPooQPAEcNrQX0+Ow+bOQXKfd5vLxjvh/SyTmIRkoXbzGyXuWyUFG7O1J4h
X-Gm-Gg: AZFdTZcJycbFANvr95kBcAlFKw8tl/umnkBe+zCOmZT4+RktYvH7L8KgB+humVuZk/s
 WMwAe0VcXzt9E9c5C9LDJEAx1VS/fv275bClyi4usR5D5yoXp01rZ2+iRWrhnqdIHkmbdBU4yIt
 LlFLDl95u9pZ/4VSDNled7M7IBL0/jHCu8l6vx/7eCyLwC+O19XbICRdvlb6zqIPeOyajbTD41t
 Q305FGOfqI2wuztX/+mULNuPVf/RehuK6OJPLfq3XSjpRWqszGaxeTJsT+8wW8il82QN8WDyp40
 ijCENLdYEQU24MEuiAsfcW9O5GbMbBq1LErRbKc5YdtDwxMoLiKhuu5lTTDsFGSaQ7SZd3N8gHx
 X6ojtVSIfY5/Rfh2+fgU2q9OtSA6/obJoRr1UbvcjNQc3Y1Cd2KFexr92jXCP9Yq0l1bL5OpELL
 TEd4p1IlLHPWZTmJsvdvaFgXQe38dNXtrQuseCSc4CVuXucGPno52REQYHoZFH7csEQuB6o6b24
 iYzE9t6qDZMEayUmCAc0h7DbTd/E/JcPJ2MNFfkJvEOZe1vN6J1FygViXCFx7PzqGauEu7nSBW9
 7B0d9JOhqG+1XydRzZDKbTCkqr8AT0Ss/UFRZ2rs7PoTP33DLt7pXuTrtqqqS2b0SPyx21amFkd
 7Nmob6pS9eZyh1/UyYjQOCnUT8vjcq8ijweqhapOLaqRGJpy9zbjVjllOOxzGxZ2hSDYIqkQIhl
 RypwhzAP9o013kcS8rshOB5qXo0mRhadizn7LLCw==
X-Received: by 2002:a05:600c:a49:b0:4bb:ab2c:67f7 with SMTP id
 5b1f17b1804b1-4bd8b815ebdmr51180115e9.8.1797350802894; 
 Tue, 15 Dec 2026 08:06:42 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd928a030csm80315e9.1.2026.12.15.08.06.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:06:42 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 16:06:41 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I47e133147b8ad74188fb226a8f200e05c0cedbe0
X-Gerrit-Change-Number: 2401
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2401?usp=email>
X-Gerrit-Commit: 4f2f0b7c5c4c149fad35b9639c91185c5b91d7d2
In-Reply-To: <gerrit.1796286338000.I47e133147b8ad74188fb226a8f200e05c0cedbe0@gerrit.openvpn.net>
References: <gerrit.1796286338000.I47e133147b8ad74188fb226a8f200e05c0cedbe0@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg2MzM4MDAwLkk0N2UxMzMxNDdiOGFkNzQxODhmYjIyNmE4ZjIwMGUwNWMwY2VkYmUwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cdd5712e1ff2c457788f160e1875c6435318149c-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdV3B-000000006Yy-2ppj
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5163427676264699929=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5163427676264699929==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="T4RnwPNaPxo="; charset=UTF-8

--T4RnwPNaPxo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2401?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Gert Doering


Change subject: options: reject --hand-wi=
ndow 0
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

opti=
ons: reject --hand-window 0

--hand-window was parsed with positive_atoi(),=
 which accepts 0=2E A UDP
server then divided by zero in calculate_session_=
id_hmac() when the
first client reset arrived, and no handshake could compl=
ete within 0
seconds anyway=2E

Require a value of at least 1, like --tls-t=
imeout=2E

Change-Id: I47e133147b8ad74188fb226a8f200e05c0cedbe0
Signed-off-=
by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <gert@gr=
eenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
01
Message-Id: <20261214105525=2E395-1-gert@greenie=2Emuc=2Ede>
URL: https:=
//www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42690=
=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/ope=
nvpn/options=2Ec
1 file changed, 4 insertions(+), 1 deletion(-)


  git pul=
l ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/01/2401/2

diff -=
-git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 48e8333=2E=
=2E05583c6 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=
=2Ec
@@ -7486,7 +7486,10 @@
     else if (streq(p[0], "hand-window") && p[1=
] && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_TLS_PARMS);
-        op=
tions->handshake_window =3D positive_atoi(p[1], msglevel);
+        if (!at=
oi_constrained(p[1], &options->handshake_window, p[0], 1, INT_MAX, msglevel=
))
+        {
+            goto err;
+        }
     }
     else if (streq(=
p[0], "tran-window") && p[1] && !p[2])
     {

-- 
To view, visit https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2401?usp=3Demail
To unsubscribe, or for h=
elp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: I47e133147b8ad74188fb226a8f200e05c0cedbe0
Ge=
rrit-Change-Number: 2401
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojoc=
aru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc=
2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-=
CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--T4RnwPNaPxo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2401?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Gert Doering</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">opt=
ions: reject --hand-window 0<br><br>--hand-window was parsed with positive_=
atoi(), which accepts 0=2E A UDP<br>server then divided by zero in calculat=
e_session_id_hmac() when the<br>first client reset arrived, and no handshak=
e could complete within 0<br>seconds anyway=2E<br><br>Require a value of at=
 least 1, like --tls-timeout=2E<br><br>Change-Id: I47e133147b8ad74188fb226a=
8f200e05c0cedbe0<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eor=
g&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit U=
RL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2401<br>Message-Id: &lt;2026=
1214105525=2E395-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-a=
rchive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42690=2Ehtml<br>Sig=
ned-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/op=
envpn/options=2Ec<br>1 file changed, 4 insertions(+), 1 deletion(-)<br><br>=
</pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn ref=
s/changes/01/2401/2</pre><pre style=3D"font-family: monospace,monospace; wh=
ite-space: pre-wrap;"><span>diff --git a/src/openvpn/options=2Ec b/src/open=
vpn/options=2Ec</span><br><span>index 48e8333=2E=2E05583c6 100644</span><br=
><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/src/openvpn/opti=
ons=2Ec</span><br><span>@@ -7486,7 +7486,10 @@</span><br><span>     else if=
 (streq(p[0], &quot;hand-window&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</s=
pan><br><span>     {</span><br><span>         VERIFY_PERMISSION(OPT_P_TLS_P=
ARMS);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        options=
-&gt;handshake_window =3D positive_atoi(p[1], msglevel);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (!atoi_constrained(p[1], &a=
mp;options-&gt;handshake_window, p[0], 1, INT_MAX, msglevel))</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            goto err;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span>     }</span>=
<br><span>     else if (streq(p[0], &quot;tran-window&quot;) &amp;&amp; p[1=
] &amp;&amp; !p[2])</span><br><span>     {</span><br></pre><p>To view, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2401?usp=3Demail">c=
hange 2401</a>=2E To unsubscribe, or for help writing mail filters, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2401=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: I47e133147b8ad74188fb226a8f200e05c0cedbe0 </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 2401 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gr=
eenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn=
-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></htm=
l>
--T4RnwPNaPxo=--


--===============5163427676264699929==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5163427676264699929==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5163427676264699929==--

