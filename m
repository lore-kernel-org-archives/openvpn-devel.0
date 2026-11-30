Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFC7606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZKMDnx80;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=emdMoThu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bTZqLj+/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=f2eV3Mo7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/g0CQclVrdnMf1cP/ZK+D4C32M9K/upWtpiL97c9W18=; b=ZKMDnx80+zKB6TZyx7hZzkNjB4
	wRENU1D12HLy86NrVQixtSCbfq892dx7i0A1a25V2fEKYYEXyBiXQwcU/0op0xIzqplC52iEMaY78
	5vY1j8t9AEu/wt25HcZP09VN2vE1VsyEWv219Uo7JD300A0Bhno/IJKYMtFp95UsV1Vg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXzTJ-000000006jz-0lWq;
	Mon, 30 Nov 2026 11:23:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXzTH-000000006js-2bdx
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:22:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OEx5e3xOT1ryF5lwuiAa2oCFObmPrnqWnCY3MdfA5Pw=; b=emdMoThuxUXri64zcRFZ8Nmgvh
 aaQalWX0o6d2cYJ9xcZfL9lyJ0eDSiY/z4GVEvk2HHGwieax+Qmc9j7idXJG8km+VVb6z5tIba/y2
 O7v3x0tHSEAVxXiU0fltWc5f7o2Nq9zkNvqz6lpPtJfaa7Wfyx0rpTnTIYSzWKBnYdyM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OEx5e3xOT1ryF5lwuiAa2oCFObmPrnqWnCY3MdfA5Pw=; b=bTZqLj+/KNe6xKn4aIBrq6DdWS
 BwNX3WHUexMtl2GTz0jcjfgDfbgjKsydxDYxVMPWULv8iKZO885ssdFvx1UYHlR4eD/t8b7LuR3+m
 +CMxFOBBdB16+eZoXxRe/Ie52YQI1DYA4OaEkIe0y04+kF1c8Ep6yXNMQL1wUalC88SM=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXzTG-000000003d6-3wZC for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:22:59 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4a2153c8525so84040845e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 03:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796037772; x=1796642572; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OEx5e3xOT1ryF5lwuiAa2oCFObmPrnqWnCY3MdfA5Pw=;
 b=f2eV3Mo7vr/ux4oAvJ3JsApvTb9/qWrJ+WIN0Et3GPfD8FE5PT9eCwCyp1bvgPCmhR
 aiM7ILzUxkvfJem5VFGsAYu2P5531Gpx7u39BAYyussLaAQfvEKKNp24aky2Ag3DGNf9
 ZS1+sFwD2KCLjSGah7Hd0dbA4bcqq9rxOlZTbgf60ajG3trx4hFWwh+f/zoRpArbZr7n
 G0fRcheDfSLYGHfyL0Jb+ioH0zl4lKm3CsEY4YYmeRZlzGIvc1JY5Q1VIXQr1yrQfLgi
 hv4bkg3ua5FoI/16Z/3WW2p2m5Aq7yt72qjTn39k1lVk8+eseMYpMas4sm4R45SQ6bVA
 1feA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037772; x=1796642572;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=OEx5e3xOT1ryF5lwuiAa2oCFObmPrnqWnCY3MdfA5Pw=;
 b=H20ewZGjyMuHIusqXUeBvzWskZJ3iD7aLVKvuydn7z7uzvQ1pR8nUvF3jDQxhJoH6p
 aAp8mrRMkPxMxQDhN10Q9cSCOfrvZK22mZljceh3HZEXXyNiedTeqUYaTLl4KhRhJWvE
 drcC76Ts7S6AtbqNSXZQQb+q2GPl+59EeC9jkBjpd/7hB3FbJUGDs914y6qGmbaywq/6
 7or9eRfIa3gvP5Wjs1mMG7guJVIgfdgEKh+i+whyBt/1S5IPblTOFmY6T5EMFt6QbNKq
 uny9+cxe2Utq6b0vNdT+n+lT4nFvVGKfYXONcoOk1EF/wDtMpKeieI+zFZyE9o9m0vXI
 ArVg==
X-Gm-Message-State: APuU4Z9mCVfSQU/cFKi7nFSlpiwZ14x+ut2ywtJ8M86FSF4Uh3cyz3B3
 tcVMw3a3elO9AyRvKq00biz+cPiQBicR9fN/kOT2/JI9exiQDf7oR7vIs902WkR3de/+n1cMcz5
 S1MH5/Oeg91ltONKWzmnzTAHQNo0zLNEaNaxh9UXzEuoH79FkOyRGTg2WsAHR2z2CawNi
X-Gm-Gg: AZFdTZcH7fZ2cLFZPJErUBumZQ+wjUpD5cZlu7Ao+MHJSxAWRZLMkB3OpTX1gq7wUv6
 UlrVNPUyAUtY5H5/oUxjGjx1za7oqSTy5NURZIQIEQoxdvfexAA+yOtwwf7sy2nO/mTpkaV9kif
 gj4wXbJAnBK035MpGqzMDL5hQUdrTRPZJmJz8jllSu9oV+z7uuJcE02fAp4kA4idbYg2d4ekx37
 DciSxRyewf+hOuqz8i6292nFJ6ca2+dSI72kacC8hWnxeSnR1O8K4WO73j8ZgXOKHkq0X1AaiaL
 gpXXh7iH1spF0ltDvlAWRT4MCD+Dva7exqsC5R5vUy8acmWMLxvw28zVI27B1PKr6NCMNR/FYn0
 XTnP5fQx8Z1UgXG+ZcoQUZ1/lNGFUP2angA3DoMgkaT6xzMVU6AmF6jQq3VRix6P9GJ4AANDkDy
 oA9IV9E/72wxnVzfsSHfslBPhvelIzrS0Hf8BLaB+38PrCaguMYmua8N38yqB83K2xPnwWOHgb0
 MHOsf6OXjgGj1m4+yXR8AndSGJx3WyYBI9SZhT0AnQ0SkharZzbYzSXTbkXrCTBZCtgOIP9eIGl
 AsjxpA8EJxiF8Y/78+L2Oe9fMvd4OREm75rh3MJE/tikbu+Taca0TeDkN/i5O9uMGukyZKUFu50
 IWPNMc2SV14ZbBkP7U2dMEjGKkgEub/DhDCtAcIxPfgmVTNgkzy/7zWG5TMhyja2ikNHdZGCKu+
 ll9Wh0ohjaOGQDSBHm
X-Received: by 2002:a05:600c:4f16:b0:4a2:47:b79c with SMTP id
 5b1f17b1804b1-4bb8882a66emr728017135e9.32.1796037772202; 
 Mon, 30 Nov 2026 03:22:52 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb90660cb4sm908887785e9.2.2026.11.30.03.22.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:22:51 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 11:22:50 +0000
To: Tommaso Bailetti <bailetti.tommaso@gmail.com>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I831224f06e2f35bfcc9d0fec7d8edfc344c59406
X-Gerrit-Change-Number: 2201
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2201?usp=email>
X-Gerrit-Commit: 6b868cd0854575a352eba77ca12dd008eaceaf18
In-Reply-To: <gerrit.1794843268000.I831224f06e2f35bfcc9d0fec7d8edfc344c59406@gerrit.openvpn.net>
References: <gerrit.1794843268000.I831224f06e2f35bfcc9d0fec7d8edfc344c59406@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0ODQzMjY4MDAwLkk4MzEyMjRmMDZlMmYzNWJmY2M5ZDBmZWM3ZDhlZGZjMzQ0YzU5NDA2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b8c5e77be9eb7c3b5f0890d3b825f674fafbc113-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXzTG-000000003d6-3wZC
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7940648460434993124=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7940648460434993124==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="nxXLwMcfLOg="; charset=UTF-8

--nxXLwMcfLOg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Tommaso Bailetti=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/22=
01?usp=3Demail )

The following approvals got outdated and were removed:
Co=
de-Review+2 by Antonio Quartulli


Change subject: dco: always print the st=
atus block
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

d=
co: always print the status block

When DCO is enabled print_status() bails=
 out if dco_get_peer_stats()
fails, without writing anything=2E On a client=
 this happens during the
whole reconnect after a ping-restart, since there'=
s no DCO interface,
so the management "status" command never gets an answer=
, not even
"END", and the --status file isn't updated either=2E

Print the =
status anyway=2E On a real DCO error SIGUSR1 is still raised
by dco_get_pee=
r_stats(), so the session restart keeps working=2E

GitHub: closes OpenVPN/=
openvpn#1146
Change-Id: I831224f06e2f35bfcc9d0fec7d8edfc344c59406
Signed-of=
f-by: Tommaso Bailetti <tommaso=2Ebailetti@nethesis=2Eit>
Acked-by: Antonio=
 Quartulli <antonio@mandelbit=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2201
Message-Id: <20261117104537=2E317440-1-tommaso=2Eba=
iletti@nethesis=2Eit>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@l=
ists=2Esourceforge=2Enet/msg41518=2Ehtml
Signed-off-by: Gert Doering <gert@=
greenie=2Emuc=2Ede>
---
M src/openvpn/sig=2Ec
1 file changed, 1 insertion(+=
), 4 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn r=
efs/changes/01/2201/2

diff --git a/src/openvpn/sig=2Ec b/src/openvpn/sig=
=2Ec
index 0cdb01a=2E=2E8ea756c 100644
--- a/src/openvpn/sig=2Ec
+++ b/src/=
openvpn/sig=2Ec
@@ -483,10 +483,7 @@
 
     if (dco_enabled(&c->options))
 =
    {
-        if (dco_get_peer_stats(c, true) < 0)
-        {
-           =
 return;
-        }
+        dco_get_peer_stats(c, true);
     }
 
     sta=
tus_printf(so, "OpenVPN STATISTICS");

-- 
To view, visit https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2201?usp=3Demail
To unsubscribe, or for help writ=
ing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=


Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: ma=
ster
Gerrit-Change-Id: I831224f06e2f35bfcc9d0fec7d8edfc344c59406
Gerrit-Cha=
nge-Number: 2201
Gerrit-PatchSet: 2
Gerrit-Owner: Tommaso Bailetti <bailett=
i=2Etommaso@gmail=2Ecom>
Gerrit-Reviewer: Antonio Quartulli <antonio@mandel=
bit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--nxXLwMcfLOg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Tomm=
aso Bailetti=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2201?usp=3Demail">View Change</a></p><p>The following approvals got outdat=
ed and were removed:
Code-Review+2 by Antonio Quartulli</p><pre class=3D"bl=
ocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">dc=
o: always print the status block<br><br>When DCO is enabled print_status() =
bails out if dco_get_peer_stats()<br>fails, without writing anything=2E On =
a client this happens during the<br>whole reconnect after a ping-restart, s=
ince there&#39;s no DCO interface,<br>so the management &quot;status&quot; =
command never gets an answer, not even<br>&quot;END&quot;, and the --status=
 file isn&#39;t updated either=2E<br><br>Print the status anyway=2E On a re=
al DCO error SIGUSR1 is still raised<br>by dco_get_peer_stats(), so the ses=
sion restart keeps working=2E<br><br>GitHub: closes OpenVPN/openvpn#1146<br=
>Change-Id: I831224f06e2f35bfcc9d0fec7d8edfc344c59406<br>Signed-off-by: Tom=
maso Bailetti &lt;tommaso=2Ebailetti@nethesis=2Eit&gt;<br>Acked-by: Antonio=
 Quartulli &lt;antonio@mandelbit=2Ecom&gt;<br>Gerrit URL: https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2201<br>Message-Id: &lt;20261117104537=2E317440-1=
-tommaso=2Ebailetti@nethesis=2Eit&gt;<br>URL: https://www=2Email-archive=2E=
com/openvpn-devel@lists=2Esourceforge=2Enet/msg41518=2Ehtml<br>Signed-off-b=
y: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/sig=
=2Ec<br>1 file changed, 1 insertion(+), 4 deletions(-)<br><br></pre><pre cl=
ass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/01/=
2201/2</pre><pre style=3D"font-family: monospace,monospace; white-space: pr=
e-wrap;"><span>diff --git a/src/openvpn/sig=2Ec b/src/openvpn/sig=2Ec</span=
><br><span>index 0cdb01a=2E=2E8ea756c 100644</span><br><span>--- a/src/open=
vpn/sig=2Ec</span><br><span>+++ b/src/openvpn/sig=2Ec</span><br><span>@@ -4=
83,10 +483,7 @@</span><br><span> </span><br><span>     if (dco_enabled(&amp=
;c-&gt;options))</span><br><span>     {</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        if (dco_get_peer_stats(c, true) &lt; 0)</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            return;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        dco_get_peer_stats(c, true);</span><br><span>=
     }</span><br><span> </span><br><span>     status_printf(so, &quot;OpenV=
PN STATISTICS&quot;);</span><br></pre><p>To view, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2201?usp=3Demail">change 2201</a>=2E To =
unsubscribe, or for help writing mail filters, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope=
 itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"a=
ction" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2201?usp=3Demail"/><meta =
itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"disp=
lay:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:non=
e"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bran=
ch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I831224f06=
e2f35bfcc9d0fec7d8edfc344c59406 </div>
<div style=3D"display:none"> Gerrit-=
Change-Number: 2201 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 =
</div>
<div style=3D"display:none"> Gerrit-Owner: Tommaso Bailetti &lt;bail=
etti=2Etommaso@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--nxXLwMcfLOg=--


--===============7940648460434993124==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7940648460434993124==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7940648460434993124==--

