Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F270D606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MKNCY9J4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GS2sa/qn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lSFqCczU;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bBx145Ib
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iia3tyjZPsb0r7BGED3x9sLC/Y/i1U24PXMVKlZ5ilo=; b=MKNCY9J4UfEdxTkYa8JDnXSZRv
	q41nQX+BpOKE7rAEzDGFziJ6UofP5TMVZ8nUJBsQ6lfYG0xrW/z6buMezqvlOTIvk7Cp9dH9ejDKg
	pw9GLCk57FH4YvJaLxAAyM/2ldFab4NI11e4f/9io9LAJ5yIIu8o0iWyzdtY3zwHr65Q=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXzTN-000000005Qb-2qiM;
	Mon, 30 Nov 2026 11:23:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXzTL-000000005QK-2rCc
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:23:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4fQbyXQ5DMnn5VxZL46QeYXHfOfqGzVOKhypTVlYigE=; b=GS2sa/qnQ0mrLU02NF0a/whG1e
 3XfYioh7SnAaasW9TCO3HaS9UtV5zEmNaGU10j6e/awmDOQ99N4P7b2EAQsRXpr5WFRXY6P3N+Sdh
 Iy7Gu1KNDhmWkoMnaz0NsbqKzdWpCJJs7mv3iCYv7eontpI1R569afKasp5TKSj13ADY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4fQbyXQ5DMnn5VxZL46QeYXHfOfqGzVOKhypTVlYigE=; b=lSFqCczUjfCpbi43xOX+9iaAi8
 GQAiX7iuqYmwhq/JpNd1EV2pU0yWN9PzTCUkcrasxXWOurCsqdVXTvjULe9yCCuSsa9Q3K10xVm1q
 Nm6uR/l1/3sxVwHN9YcLXVQ7KzqsGnNhfV8T7X6CkovH/rKjSkjqz72WzoVJYaJE81C8=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXzTI-000000003da-3f6q for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:23:03 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so60905e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 03:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796037774; x=1796642574; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4fQbyXQ5DMnn5VxZL46QeYXHfOfqGzVOKhypTVlYigE=;
 b=bBx145IbByBkJIGH6QZ5fMYwA44PZh9/n6CEEswO6+QpC4i5iUb4QgQrC6BD/xwRN+
 ytZGfDTm0Ver/zpuN+CUVWcl9uodtXS4Iyi+rNX+8FpWfVKhdKpgWI+3p2fvNI7q4AZP
 MvnSU0uC5U/xcNtShsFnSdiwxQfpPLPZDVdMRW2UWkRwsgmetAZCS48K93sVcgsSNrAG
 CAmU1/3cC9ZLdzFSHUJ8/pJedqi4KKJwcP1sbkcdxWao6H9CftmApUJLrHTpmDzMz51p
 OzL58clX19qkVYsfeL4jY6ITPCs0Hef7rFE66IXD2gHQb9zdwyciEHYpNOZTl96vfdJ5
 Odpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037774; x=1796642574;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=4fQbyXQ5DMnn5VxZL46QeYXHfOfqGzVOKhypTVlYigE=;
 b=iSUgdTIVHcmv56+PTdzjwl2pK7HsvZVL+/cUAtlFt21tszrTKL6kK2zomgw06aIsQl
 Wkg9J60tdqZZCCyu7yDJFF4qa2aEiYKX+CzuRRDu98mzP7NRyjVoqqwSaouY6/41hyfB
 DeHvTUu/A4O0+jtnDNfbenBDMBk5Vn3Mzfpd3c1LvCqI0K0FVdqangqoOlQ4DgeaZD1Y
 qGUaDewnfyZ6MSgpnMc+eysF2MIylpASLxv0QeKJUqRkbXQhNtKH2olvGxt6cs/ysjeu
 p9xqmGdCc+ur39HWuisIYI3S7RTGJApekTjuZ7pUo6R6EAs2LY/+/BP4E5F65MgqbTWw
 eTHw==
X-Forwarded-Encrypted: i=1;
 AL+hErEVMpL6eSI7RMI/op7fSzaKAYIiQTdo4utqtav2cOMzROg1gqFVm0jF6NMq1VKHvm+9TMxg2qvZexyK4n/c@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+K7ZRy8yfCQGFnTNnJKCYyvuB6eG6hVRH5ZGUVJyGxgKu7fVZX
 Mnovygr8A8C6OXG72woaV+auJ6sKaML0IPPBwtrkRyjr/wPCphYs0GJ9r9eFWKRnEsT1QQVe8Mw
 epRfT9iqU9TLSdCBYSa0cAikhWjpGFN//AfH5rwzzOzkUgnrMUpkcDIP8gJKY9Q/ipkvg591bPN
 m0AtIgMQ==
X-Gm-Gg: AZFdTZdLSCtUIhG2sEg2HJW6YZBMz0qHHnZfPxo2oF218RJ+mudzxioR2/IUrNdZe9t
 6FQKAwM3He6qv6YlxNrU+PRRW5wBdFAV8S1gyx8swrsE5JDb3jVSWqVeUm+Pw9vN/JqmwD2g2f3
 jz4AtPgUXkQOCfzJseFtpn4SAhZ1ZAL1La6V2VnVv7Om7l8tAzImq3XOKV781u2eku6bImNCQXo
 rFSuVIQH7a1d0rCRRQV9n5MOcsVSlLeM5H7JJ4izEd+oQfL7PgduT+MSJQWZ72uP8T7qIhJ/waj
 v6UF3Ye1F8cXAHfiR3eHCajM1kXqdF3GSmSLqZKnDkke9XA0stSvYcsJhREC2CKJHUY2Gugjp4V
 hi2qiyXvEQWrDQ4Achyy6wIEj1WOS67ztTjxntiUkVUoEOK5lFO1cVPFtS0Fi9AAdTZF8Q8Dsrw
 gUZ3hvMXG67l1WCSKQJFAUh/borpZZbkJAVN1AX7D/7ZMF6nqZ7B+H/jKX1XXqx6YMcAOErKsZC
 RufCDFZeJJuGda2PYrTP61Dxvv3xlkNjVEV4v0y4uE7oYy4rTXc7fqmc3RhkTNve2PTr2jjugAq
 dc+v6squlrYbMtaobxIzhcijeEzIi6qRnPD7Rd9P1ea3hJ38rVC/BY5Wv8ZG3PcAdXi8E1SxUYP
 5V/GJSKb1uDTAKJALJ47dQYD/X2qNPonQVhTKubknj5EPF8MUNlg6HgHEy4wsaIfqGrFupPT4El
 yMSJdneN8DIAl5Tqk=
X-Received: by 2002:a05:600c:b8a:b0:4a0:20b4:ba93 with SMTP id
 5b1f17b1804b1-4bb88818156mr662409425e9.16.1796037774085; 
 Mon, 30 Nov 2026 03:22:54 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb85399d52sm869806935e9.6.2026.11.30.03.22.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:22:53 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 11:22:52 +0000
To: Tommaso Bailetti <bailetti.tommaso@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I831224f06e2f35bfcc9d0fec7d8edfc344c59406
X-Gerrit-Change-Number: 2201
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2201?usp=email>
X-Gerrit-Commit: 6b868cd0854575a352eba77ca12dd008eaceaf18
In-Reply-To: <gerrit.1794843268000.I831224f06e2f35bfcc9d0fec7d8edfc344c59406@gerrit.openvpn.net>
References: <gerrit.1794843268000.I831224f06e2f35bfcc9d0fec7d8edfc344c59406@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0ODQzMjY4MDAwLkk4MzEyMjRmMDZlMmYzNWJmY2M5ZDBmZWM3ZDhlZGZjMzQ0YzU5NDA2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b8c5e77be9eb7c3b5f0890d3b825f674fafbc113-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXzTI-000000003da-3f6q
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: dco: always print
 the status block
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, bailetti.tommaso@gmail.com,
 antonio@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7210534620228638136=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7210534620228638136==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="UMR/J8ZEG4E="; charset=UTF-8

--UMR/J8ZEG4E=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2201?usp=3Demail )

Change subject: dco: always print the statu=
s block
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

dco:=
 always print the status block

When DCO is enabled print_status() bails ou=
t if dco_get_peer_stats()
fails, without writing anything=2E On a client th=
is happens during the
whole reconnect after a ping-restart, since there's n=
o DCO interface,
so the management "status" command never gets an answer, n=
ot even
"END", and the --status file isn't updated either=2E

Print the sta=
tus anyway=2E On a real DCO error SIGUSR1 is still raised
by dco_get_peer_s=
tats(), so the session restart keeps working=2E

GitHub: closes OpenVPN/ope=
nvpn#1146
Change-Id: I831224f06e2f35bfcc9d0fec7d8edfc344c59406
Signed-off-b=
y: Tommaso Bailetti <tommaso=2Ebailetti@nethesis=2Eit>
Acked-by: Antonio Qu=
artulli <antonio@mandelbit=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2201
Message-Id: <20261117104537=2E317440-1-tommaso=2Ebailett=
i@nethesis=2Eit>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=
=2Esourceforge=2Enet/msg41518=2Ehtml
Signed-off-by: Gert Doering <gert@gree=
nie=2Emuc=2Ede>
---
M src/openvpn/sig=2Ec
1 file changed, 1 insertion(+), 4=
 deletions(-)




diff --git a/src/openvpn/sig=2Ec b/src/openvpn/sig=2Ec
in=
dex 0cdb01a=2E=2E8ea756c 100644
--- a/src/openvpn/sig=2Ec
+++ b/src/openvpn=
/sig=2Ec
@@ -483,10 +483,7 @@
 
     if (dco_enabled(&c->options))
     {
-=
        if (dco_get_peer_stats(c, true) < 0)
-        {
-            return=
;
-        }
+        dco_get_peer_stats(c, true);
     }
 
     status_pri=
ntf(so, "OpenVPN STATISTICS");

-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2201?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-=
Change-Id: I831224f06e2f35bfcc9d0fec7d8edfc344c59406
Gerrit-Change-Number: =
2201
Gerrit-PatchSet: 2
Gerrit-Owner: Tommaso Bailetti <bailetti=2Etommaso@=
gmail=2Ecom>
Gerrit-Reviewer: Antonio Quartulli <antonio@mandelbit=2Ecom>
G=
errit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvp=
n-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--UMR/J8ZEG4E=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2201?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">dco: always print the status block=
<br><br>When DCO is enabled print_status() bails out if dco_get_peer_stats(=
)<br>fails, without writing anything=2E On a client this happens during the=
<br>whole reconnect after a ping-restart, since there&#39;s no DCO interfac=
e,<br>so the management &quot;status&quot; command never gets an answer, no=
t even<br>&quot;END&quot;, and the --status file isn&#39;t updated either=
=2E<br><br>Print the status anyway=2E On a real DCO error SIGUSR1 is still =
raised<br>by dco_get_peer_stats(), so the session restart keeps working=2E<=
br><br>GitHub: closes OpenVPN/openvpn#1146<br>Change-Id: I831224f06e2f35bfc=
c9d0fec7d8edfc344c59406<br>Signed-off-by: Tommaso Bailetti &lt;tommaso=2Eba=
iletti@nethesis=2Eit&gt;<br>Acked-by: Antonio Quartulli &lt;antonio@mandelb=
it=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2201=
<br>Message-Id: &lt;20261117104537=2E317440-1-tommaso=2Ebailetti@nethesis=
=2Eit&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Eso=
urceforge=2Enet/msg41518=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@gre=
enie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/sig=2Ec<br>1 file changed, 1 in=
sertion(+), 4 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospa=
ce,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/sig=2E=
c b/src/openvpn/sig=2Ec</span><br><span>index 0cdb01a=2E=2E8ea756c 100644</=
span><br><span>--- a/src/openvpn/sig=2Ec</span><br><span>+++ b/src/openvpn/=
sig=2Ec</span><br><span>@@ -483,10 +483,7 @@</span><br><span> </span><br><s=
pan>     if (dco_enabled(&amp;c-&gt;options))</span><br><span>     {</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        if (dco_get_peer_sta=
ts(c, true) &lt; 0)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            re=
turn;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        dco_get_peer_stats=
(c, true);</span><br><span>     }</span><br><span> </span><br><span>     st=
atus_printf(so, &quot;OpenVPN STATISTICS&quot;);</span><br></pre><p>To view=
, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2201?usp=3Dem=
ail">change 2201</a>=2E To unsubscribe, or for help writing mail filters, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settin=
gs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><=
div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActio=
n"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2201?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div=
></div>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<di=
v style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"disp=
lay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit=
-Change-Id: I831224f06e2f35bfcc9d0fec7d8edfc344c59406 </div>
<div style=3D"=
display:none"> Gerrit-Change-Number: 2201 </div>
<div style=3D"display:none=
"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Tom=
maso Bailetti &lt;bailetti=2Etommaso@gmail=2Ecom&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Antonio Quartulli &lt;antonio@mandelbit=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

<=
/body></html>
--UMR/J8ZEG4E=--


--===============7210534620228638136==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7210534620228638136==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7210534620228638136==--

