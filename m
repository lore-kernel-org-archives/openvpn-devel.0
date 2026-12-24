Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53753606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 15:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bTlPHmnS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZO7y45kG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iKXB8Gvk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NRVDrcK+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NY7ZJ7qAjEpKJZkrBaRCLeg1lBDWeO3GAk5wRWpUNBQ=; b=bTlPHmnS0WT/R4LfA8/mUU6PMx
	LI/nZ8ZpGVNKn8h7+MrzskIe9MhbvJxjk0bRWQhiUtN9Anb9az0sBtzcBdrcTLIFvxkX66GYFJ/td
	+zO72MHz5rXJXUni00BecSB1AfeaFWFYZNv52JEaU/ECudYIEIIY0+1+GWqS0e/TLGO8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgl7I-000000001pk-05Oq;
	Thu, 24 Dec 2026 15:52:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgl7G-000000001pU-0Raz
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 15:52:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Fi93PoELvVXZbfYj2rtJWSds9Bm7lxI+IJwL19BDFrc=; b=ZO7y45kGchYtjQO+eDBFyP8RSN
 DcdB0thmm4zeupvXK1oRAjYhUAWuzJyaoIOoL2xuvMCgPmcO/r29jxMzjlHGylSrlGI4sfunHBDVl
 ihvzPcme3cK/EQLOCLdMhhP/rmjhY7nYM+wyupoNfAZObH5x9Bf51rVVZozfub7uBSXw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Fi93PoELvVXZbfYj2rtJWSds9Bm7lxI+IJwL19BDFrc=; b=iKXB8GvkvNCJhddZkeLaHYqM9w
 pGX9j4JGRZ4HZlwdaHsm92WZj02jRUek55kTFLAMj6ZpImtCd8/d8yKpsbcdHLP5J4pgXLcO+Jkox
 5aJmWbOvjL7RzL1lYVazp+tYVReIuy+dNw7HxY2oCX2hlM//4npGE85VjmK36kVJThoY=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgl7F-000000005Iz-038t for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 15:52:30 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso28038295e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 07:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798127542; x=1798732342; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Fi93PoELvVXZbfYj2rtJWSds9Bm7lxI+IJwL19BDFrc=;
 b=NRVDrcK+sRGSntykZqTiv+w0NQVYbkUjmhmt64klFCfJxcDuyeMkEJlyoIN9s+Xb6h
 jG/aolsySC78e2KdShQ/OE3TsldaLMME274fhLq1Nit9bXQ5DkJOOKA4mz4zRQbi8TF8
 ORtdd9oC6BsZrk49/XgA0kllAXBwmpQhWrf1IsmUBNRdzYwd3dzN5I/I3Ow2PHVEz87+
 5wL24S8K5gbyf1fdeFdouLCCYoMBWPSTczEDkJzfchKeh+l9m1fgGIvqSX4TQOQcte7A
 sl8wrMOGBNJzP8WUbxltQNWosGRzwwNQEPj87ccL78D8pwQxkiGlmMo6CiVnsBibXl7b
 5mhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798127542; x=1798732342;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Fi93PoELvVXZbfYj2rtJWSds9Bm7lxI+IJwL19BDFrc=;
 b=khFmoNctGrs4NHsOqBx/t6H/m5RVnXzZ7HHYex557f7Bvp2sLaG3R/RphZx8YdeM2Z
 KyAn3LQWblNU0Bg8xKVWcBUyzvJH+TDGoYIoSqNw3e6LmnW3BOJwoYPhRklM9VAJYOm+
 11zil2aRi0oZwwqZ2autZo9d4QrBA3LugFitVEAgYU8eCSe1o6BWC+xjbVOvVz9oi5HM
 NHyJ2aQAtmS1gDhkqW/KbBXJI6XDkPufiLRoE+GSlAVIurI531U8vTNO11esJrIJUr/u
 +jU/uO1gefcSjOUmYWJws2C8h417eHfBBgx2UyO61Y4queV3hjP7dHrqbX4vAh7LEoJg
 6ctg==
X-Forwarded-Encrypted: i=1;
 AL+hErH7ibFx/CbLG6ANgjFsQtjrdOaX7VVmlriWSkM994Vl0BMzvabDOS131rPiCxecSJatX+gTL/bTDDNEqply@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGwO8OSMRwC8o1jUFShd9qcbfV+fAaIdvzEuGgGBe648PPd3pa3
 fBtxr0MReQlnrCkmw5Z/lh+mFZ1GG3Zee7hHzAKhRb2l2ti2UR4WC0QOfHKsWD/aYnAJUjM9g42
 bu5rABdgF8STmQJLikyZKpa+K7siXuboVfd+hnRWtOz49wlc1XyX5k7ZyPM9iwPMZSMjo
X-Gm-Gg: AZFdTZcTrcF/sb5e+796z2hAQ8F1BRVvRasdkCDXwYIdyk6wcdu11w6eCncyrxrf375
 mCVSo2gNa2d6mu2VUh/tsYsuhOebucbV45KJq/5JdqJ2biRyi65DiFWYWpbj10ceUKfZLfnLrOj
 6m77Hvp/Ic5vyatrrGKERZRbMogWffFs+u1tcpQsZRdS3VnODKBv2iJijX87etCxwSarmVCnSDy
 s80/nvoFjfN+/day2SEz7u9OofM/0AzlSxbiW2oDOAN8atiyggVpwLy3VvM1xvfJEDKDStiM8nb
 LGZ1lq523CRRjGNH1dPaccdHhPMuguKcEO8ZPqAagVN980ufMjVikYASoVZCep0dfJFJIRneSB4
 XMMOx0nLBptl0RnDLi5FnAmojbio9f080nVR9SlKF9H0qM2fvk1W9OJdq8e0Pkhjld+cA+aqPUG
 uOb0PorSHkaq1NFd/tL3w2tdzkZ92sR59TSZ8Tjh8ZU9Mn5YLTuIOT8g59ByDCid4M+rb1xyiy4
 X1qpfTf/JkJ2O8YVDmnvi8oQFR4lcjBul92BxSr7XaiXfyeVYaRA49q8ExNUJVRNHcPhxOL7OdX
 js2f9cmTax85/nE9ssnG9SNb6dnfzs0CTMjOpvHlw3fbEaxLTazr611skragTM7evBhFbLVAvEi
 IJpOQO5AxLYHCxUapQSsHLqx97hCdlB/HcfVm45PJKGL96uFjEy9u4jZ6IrxeE/AQ163GZ46kEJ
 TwnAD7rz4RiIW79sRFCSfaizglY1ZLKet9ittXQQ==
X-Received: by 2002:a05:600c:5246:b0:4bd:c0ee:2050 with SMTP id
 5b1f17b1804b1-4bdcf8e35ffmr156012435e9.28.1798127542352; 
 Thu, 24 Dec 2026 07:52:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb95c42e5sm287064235e9.10.2026.12.24.07.52.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 07:52:22 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 24 Dec 2026 15:52:21 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44
X-Gerrit-Change-Number: 2192
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2192?usp=email>
X-Gerrit-Commit: d6641e809aea115dd4ac3af00b453276602f3107
In-Reply-To: <gerrit.1794832614000.Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44@gerrit.openvpn.net>
References: <gerrit.1794832614000.Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0ODMyNjE0MDAwLkljM2UxM2U0MTRiM2M2NGNkYWZiNTdkY2ZlOWQzOTYxNTlmOGY1ZjQ0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f73d082d9b77cde51340733463f3d53e3d3a1ae3-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgl7F-000000005Iz-038t
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: socks: convert
 service port to host byte order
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
Content-Type: multipart/mixed; boundary="===============3319526406261559567=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3319526406261559567==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="5VNAqYq+wJA="; charset=UTF-8

--5VNAqYq+wJA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2192?usp=3Demail )

Change subject: socks: convert service port=
 to host byte order
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E

socks: convert service port to host byte order

getservbyname() ret=
urns s_port in network byte order, but the caller
splits the port as a host=
-order value=2E On little-endian hosts a remote
port given as a service nam=
e (e=2Eg=2E "https") was sent byte-swapped in the
SOCKS5 CONNECT request=2E=


To test, connect with "--remote foobar https --socks-proxy <host> <port>"=

and check the port the SOCKS proxy is asked to connect to: 443 with the
fi=
x, 47873 (0xbb01) without it=2E

Also reported in Github: OpenVPN/openvpn#1=
211

Change-Id: Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44
Signed-off-by: Ra=
zvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2192
Me=
ssage-Id: <20261224124910=2E26523-1-gert@greenie=2Emuc=2Ede>
URL: https://l=
ore=2Ekernel=2Eorg/openvpn-devel/20261224124910=2E26523-1-gert@greenie=2Emu=
c=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/open=
vpn/socks=2Ec
1 file changed, 1 insertion(+), 1 deletion(-)




diff --git =
a/src/openvpn/socks=2Ec b/src/openvpn/socks=2Ec
index 36d397c=2E=2Ead79add =
100644
--- a/src/openvpn/socks=2Ec
+++ b/src/openvpn/socks=2Ec
@@ -323,7 +3=
23,7 @@
     const struct servent *service =3D getservbyname(servname, NULL=
);
     if (service)
     {
-        return service->s_port;
+        retur=
n ntohs((uint16_t)service->s_port);
     }
 
     return 0;

-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2192?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
=
Gerrit-Branch: master
Gerrit-Change-Id: Ic3e13e414b3c64cdafb57dcfe9d396159f=
8f5f44
Gerrit-Change-Number: 2192
Gerrit-PatchSet: 4
Gerrit-Owner: R=C4=83z=
van Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede=
>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--5VNAqYq+wJA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2192?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">socks: convert service port to hos=
t byte order<br><br>getservbyname() returns s_port in network byte order, b=
ut the caller<br>splits the port as a host-order value=2E On little-endian =
hosts a remote<br>port given as a service name (e=2Eg=2E &quot;https&quot;)=
 was sent byte-swapped in the<br>SOCKS5 CONNECT request=2E<br><br>To test, =
connect with &quot;--remote foobar https --socks-proxy &lt;host&gt; &lt;por=
t&gt;&quot;<br>and check the port the SOCKS proxy is asked to connect to: 4=
43 with the<br>fix, 47873 (0xbb01) without it=2E<br><br>Also reported in Gi=
thub: OpenVPN/openvpn#1211<br><br>Change-Id: Ic3e13e414b3c64cdafb57dcfe9d39=
6159f8f5f44<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2192<br>Message-Id: &lt;202612241=
24910=2E26523-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=
=2Eorg/openvpn-devel/20261224124910=2E26523-1-gert@greenie=2Emuc=2Ede<br>Si=
gned-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/o=
penvpn/socks=2Ec<br>1 file changed, 1 insertion(+), 1 deletion(-)<br><br></=
pre>
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;=
"><span>diff --git a/src/openvpn/socks=2Ec b/src/openvpn/socks=2Ec</span><b=
r><span>index 36d397c=2E=2Ead79add 100644</span><br><span>--- a/src/openvpn=
/socks=2Ec</span><br><span>+++ b/src/openvpn/socks=2Ec</span><br><span>@@ -=
323,7 +323,7 @@</span><br><span>     const struct servent *service =3D gets=
ervbyname(servname, NULL);</span><br><span>     if (service)</span><br><spa=
n>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        retur=
n service-&gt;s_port;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        return ntohs((uint16_t)service-&gt;s_port);</span><br><span>     =
}</span><br><span> </span><br><span>     return 0;</span><br></pre><p>To vi=
ew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2192?usp=3D=
email">change 2192</a>=2E To unsubscribe, or for help writing mail filters,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">sett=
ings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"=
><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAct=
ion"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2192?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></d=
iv></div>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<=
div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"di=
splay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerr=
it-Change-Id: Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2192 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;ge=
rt@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body>=
</html>
--5VNAqYq+wJA=--


--===============3319526406261559567==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3319526406261559567==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3319526406261559567==--

