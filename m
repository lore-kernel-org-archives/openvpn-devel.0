Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1470D606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 14:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KKonfVQj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AFpd0goB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XFxg8oip;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=cVpAaM5r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ow8u6R5y00hBkkYVtyYaezVsLvmd4WklUx5RuYludeI=; b=KKonfVQjqq3wasVW/hb20Bmkp0
	Z0KaCXy2XU97EeP1C2VWHyLRwvim6JmRVFEZSg60sOLNxcvpKYeMxabQNUD+naQnnD2PUmtNc6M78
	Q/yWh9on/x3iMwItqtCelEmHwojq6bCxETRhFUXTpttLPZTUj4XlR21HNoFKk5wJeDWk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgNlI-000000003Q8-1xiK;
	Wed, 23 Dec 2026 14:56:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgNlD-000000003Py-3GeW
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 14:56:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FwVNxqR4CCa7X5EcR7DhcKvvO1pTt4ZlgPYPUl30+9A=; b=AFpd0goB55OvfWXFdshygPdttq
 ddYtqjr8/dGXdCudr7oyabuCeENzprLCVy0iUxyzVKvTGoxhetCLZNV2PO4DfKaV4nblhNoeQrvto
 JrGqMV/6fSwqd6Z9YhAFbNvCJzOgI5GtU+PxCBS+HElI0H+TJjuXJYVjBSJkaobk3NeM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FwVNxqR4CCa7X5EcR7DhcKvvO1pTt4ZlgPYPUl30+9A=; b=XFxg8oipYg+nSb7VcuPAL4remm
 Z//YELksP3p2G4jIHniVDTVX6YoSQVMolCrapKhGY38Nc3x2hNcUZ5/sFCZRLU2uv3EpUUuCW5xdB
 xfamm7zitem3C9yP1hFZtpwjbkxs1lWKS8G7ElBRwUsPY1bnY/uq+6OuMIjqIYw7Z42I=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgNlC-000000001YM-0wLX for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 14:56:11 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so14318155e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 06:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798037764; x=1798642564; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FwVNxqR4CCa7X5EcR7DhcKvvO1pTt4ZlgPYPUl30+9A=;
 b=cVpAaM5rEbOIZXe8+zL8l0L9rT8QvH2jwqu4VTBFE91bjNUvMB8n+q/jOvTWhun9d+
 76S2Mvi6Rx69uRU/nM8ZP6NXHL3YtpBh5tGG6e0Vw9QCvLISYiW3dRl6tq914hAfwZ4x
 NoX6z/yDsiOt/E/b6hgrcx8c4cqS02otMvSKGiRIMAGrIM4DSo6xiv/JItOYkx4dWQNX
 DuAIn96zShcsq4eDA7iWNVMj6/W4llVMAV4tFD6TdC+15HvF61vLtQ8MafKsz+eOMhi6
 6iTprBHu6+w+/qkcuNLqV7+jnXaDvcVUyyE67FE1idaDrPuopz5WOCum2zaqV9TBqYB3
 jDTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798037764; x=1798642564;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=FwVNxqR4CCa7X5EcR7DhcKvvO1pTt4ZlgPYPUl30+9A=;
 b=W6MfFuzXIEYotSs5j2nu4uHkWKmTAAA8rYfVl363tA029Vamw65p8WX6SSSN19Lij8
 vUdeHozs5QJdUOiDunXz6a08lVzMZty8+NABG7LtaxYJrpmzhGrCArKTxf1nvah7cXDB
 Ze0QWy0/Sfe+PMepLK98fsCMLCdfakVnau1wPUqlmJlREpfa1ADXFMv32dH0hbUR9dr6
 1GufMDn3c7HM8tYBE7H5PENFFKh/aa3KJVEBMyYLKuN+G9pgclYYQ4LUEXEhooCq2qYm
 QpJAWIKj1g82BBa7tZJudgJMXn234M5zYrxiEpV8ghSPFQ+yH3BoCfdvnnvN/A37L3TP
 w1yA==
X-Gm-Message-State: AB4q+uExBZZVQfq/uWEoiA/M5cjyJchP3cs+TEIaYxrAcd8FtpU38QnV
 i5jgKj4199ljQWfK0R663MH+BRdrK4dLDd47sQtirg9X6f5uLF3zIzfoY8VM7z/QBxh7f29kEsS
 /l/cifp/OwVxbum537NeZ6Gy7cDCFOtim7jpQ96u6Chv/+4G1r/GfSPSeDiBloX+wmGG8
X-Gm-Gg: AZFdTZdPyguuC6j0l1wczM/ggPbTAXHX7+DlqvSvCVWjoZYPCZGQTM4pwLIngpVPBWP
 e9vvCafMe0z+l5BtzIsXuu/QW6SR6JSDoGo9Y5p9AubNzlGREJ8JfJ/i1aFFE4U3pt9QnrgIfIm
 fE+ty0Gx2CovgQTS9781rlVIdmBwagFIp3Vuubd0VvEd/Cu9Icg+421jMq0iohpCpFaW6P9HfTv
 giRqmyJoNpIPU1MFg6ZxLnK9UseftgimzAGbC158WC+9y9IzBBA5Z+4D8VhDlQttLDlH7fS+Zvw
 uyPZrisuz2jLrIxC+IeRZUrlS7YA7G7raUVJwA2GKCwUtGrn9nMPUtFB2Dniw2vMHLBZ+Lxxgqo
 rj61YWM3C27wA29vx5IW/x4xp1i5v8O3woC/D0xAqqteFk+uxb0P6CiAa1sRI0f+GqwqaI6EZr5
 3b+aaboWY+6rUiHtVbVcvpchSCtnYIQyD+hgEyOYIQnEt/rH1SoaRUWWJx/hQwcm9B761wW3SuW
 J7RHAe2As2uu8U4X+lp1ycqdHfNFSkUfV10B/hieLauJxdaddoRbtHSUv8DGAbAEgqrShl9l/0T
 1zWpSE8LK5FaDU4pQB7+/VoU9/W6LaMRKNqpnZeOPxs4Ud0BXoUvyIvme6C6gsJZqqo4n3U3rGS
 QnH5OYxvnExvrMCdplIARY5hjwKez+m/IPEZvvdLpYLPaAGNb4lw5tYQKc3lFVD11ARZYxWejvV
 Ul9DDvUVxy0jPeLXSOZQ4342tQM3O0K8Vj+8+Vig==
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id
 5b1f17b1804b1-4bdcf8c0893mr92187975e9.14.1798037763392; 
 Wed, 23 Dec 2026 06:56:03 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda363559csm260377725e9.0.2026.12.23.06.56.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:56:03 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 14:56:02 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
X-Gerrit-Change-Number: 2472
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2472?usp=email>
X-Gerrit-Commit: c2481383432710b819f4686caaffed4a53aebcb3
In-Reply-To: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
References: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDM0MjEwMDAwLkkzZDY2ODI0NmM5MDhkM2ZhYzY0NWRhM2JhM2E2OWQ1YzYxMmExZWE0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2453cd9e24323130adc6338ffc53245e3521a235-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgNlC-000000001YM-0wLX
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Fix argv_printf
 parameters to correctly use unsigned for netbits
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5253402977528885108=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5253402977528885108==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="psWokjZWy44="; charset=UTF-8

--psWokjZWy44=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Gert Doering, R=C4=83zvan Cojocaru=2E=


Hello Gert Doering, R=C4=83zvan Cojocaru, 

I'd like you to reexamine a c=
hange=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?=
usp=3Demail

to look at the new patch set (#2)=2E

The following approvals =
got outdated and were removed:
Code-Review+1 by R=C4=83zvan Cojocaru, Code-=
Review+2 by Gert Doering


Change subject: Fix argv_printf parameters to co=
rrectly use unsigned for netbits
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

Fix argv_printf parameters to correctly use unsigned fo=
r netbits

The new cppcheck correctly triggers warnings on these parameters=
 for
using %d instead %u for unsigned parameters=2E

Change-Id: I3d668246c9=
08d3fac645da3ba3a69d5c612a1ea4
Signed-off-by: Arne Schwabe <arne@rfc2549=2E=
org>
---
M src/openvpn/route=2Ec
1 file changed, 11 insertions(+), 11 delet=
ions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/change=
s/72/2472/2

diff --git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec
ind=
ex 9836141=2E=2E501f45d 100644
--- a/src/openvpn/route=2Ec
+++ b/src/openvp=
n/route=2Ec
@@ -1856,7 +1856,7 @@
      * use the GW addresses - it seems t=
o still work for fe80:: addresses,
      * however this is done internally=
=2E  NUD maybe?)
      */
-    argv_printf(&argv, "%s add -inet6 %s/%d %s",=
 ROUTE_PATH, network, r6->netbits, gateway);
+    argv_printf(&argv, "%s ad=
d -inet6 %s/%u %s", ROUTE_PATH, network, r6->netbits, gateway);
 
     /* o=
n tun (not tap), not "elsewhere"? -> metric 0 */
     if (tt->type =3D=3D D=
EV_TYPE_TUN && !r6->iface)
@@ -1868,7 +1868,7 @@
 
 #elif defined(TARGET_DA=
RWIN)
 
-    argv_printf(&argv, "%s add -inet6 %s -prefixlen %d", ROUTE_PAT=
H, network, r6->netbits);
+    argv_printf(&argv, "%s add -inet6 %s -prefix=
len %u", ROUTE_PATH, network, r6->netbits);
 
     if (gateway_needed)
    =
 {
@@ -1883,20 +1883,20 @@
 
 #elif defined(TARGET_OPENBSD)
 
-    argv_pri=
ntf(&argv, "%s add -inet6 %s -prefixlen %d %s", ROUTE_PATH, network, r6->ne=
tbits,
+    argv_printf(&argv, "%s add -inet6 %s -prefixlen %u %s", ROUTE_P=
ATH, network, r6->netbits,
                 gateway);
 
     status =3D rou=
te_exec(&argv, es, "ERROR: OpenBSD route add -inet6 command failed");
 
 #e=
lif defined(TARGET_NETBSD)
 
-    argv_printf(&argv, "%s add -inet6 %s/%d %=
s", ROUTE_PATH, network, r6->netbits, gateway);
+    argv_printf(&argv, "%s=
 add -inet6 %s/%u %s", ROUTE_PATH, network, r6->netbits, gateway);
 
     s=
tatus =3D route_exec(&argv, es, "ERROR: NetBSD route add -inet6 command fai=
led");
 
 #elif defined(TARGET_AIX)
 
-    argv_printf(&argv, "%s add -inet=
6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);
+    argv_printf(&=
argv, "%s add -inet6 %s/%u %s", ROUTE_PATH, network, r6->netbits, gateway);=

     status =3D route_exec(&argv, es, "ERROR: AIX route add command failed=
");
 
 #elif defined(TARGET_HAIKU)
@@ -2163,13 +2163,13 @@
 
     /* exampl=
e: route delete -inet6 2001:db8::/32 somegateway */
 
-    argv_printf(&arg=
v, "%s delete -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);=

+    argv_printf(&argv, "%s delete -inet6 %s/%u %s", ROUTE_PATH, network, =
r6->netbits, gateway);
 
     route_exec(&argv, es, "ERROR: Solaris route d=
elete -inet6 command failed");
 
 #elif defined(TARGET_DARWIN)
 
-    argv_=
printf(&argv, "%s delete -inet6 %s -prefixlen %d", ROUTE_PATH, network, r6-=
>netbits);
+    argv_printf(&argv, "%s delete -inet6 %s -prefixlen %u", ROU=
TE_PATH, network, r6->netbits);
 
     if (gateway_needed)
     {
@@ -2184,=
20 +2184,20 @@
 
 #elif defined(TARGET_OPENBSD)
 
-    argv_printf(&argv, "=
%s delete -inet6 %s -prefixlen %d %s", ROUTE_PATH, network, r6->netbits,
+ =
   argv_printf(&argv, "%s delete -inet6 %s -prefixlen %u %s", ROUTE_PATH, n=
etwork, r6->netbits,
                 gateway);
 
     route_exec(&argv, es=
, "ERROR: OpenBSD route delete -inet6 command failed");
 
 #elif defined(TA=
RGET_NETBSD)
 
-    argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_P=
ATH, network, r6->netbits, gateway);
+    argv_printf(&argv, "%s delete -in=
et6 %s/%u %s", ROUTE_PATH, network, r6->netbits, gateway);
 
     route_exe=
c(&argv, es, "ERROR: NetBSD route delete -inet6 command failed");
 
 #elif =
defined(TARGET_AIX)
 
-    argv_printf(&argv, "%s delete -inet6 %s/%d %s", =
ROUTE_PATH, network, r6->netbits, gateway);
+    argv_printf(&argv, "%s del=
ete -inet6 %s/%u %s", ROUTE_PATH, network, r6->netbits, gateway);
     rout=
e_exec(&argv, es, "ERROR: AIX route delete command failed");
 
 #elif defin=
ed(TARGET_ANDROID)
@@ -2210,7 +2210,7 @@
 #elif defined(TARGET_HAIKU)
 
   =
  /* ex: route delete /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen =
64 */
-    argv_printf(&argv, "%s delete %s inet6 %s gw %s prefixlen %d", R=
OUTE_PATH, r6->iface, network,
+    argv_printf(&argv, "%s delete %s inet6 =
%s gw %s prefixlen %u", ROUTE_PATH, r6->iface, network,
                 ga=
teway, r6->netbits);
     route_exec(&argv, es, "ERROR: Haiku inet6 route d=
elete command failed");
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2472?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-=
Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
Gerrit-Change-Number: =
2472
Gerrit-PatchSet: 2
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2E=
org>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewe=
r: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <o=
penvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojoc=
aru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2E=
muc=2Ede>

--psWokjZWy44=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Gert Doering, R=C4=83zvan Cojocaru=2E </p>
<p>Arne Sc=
hwabe <strong>uploaded patch set #2</strong> to this change=2E</p><p><a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">View Chan=
ge</a></p><p>The following approvals got outdated and were removed:
Code-Re=
view+1 by R=C4=83zvan Cojocaru, Code-Review+2 by Gert Doering</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">Fix argv_printf parameters to correctly use unsigned for netbits<br><br=
>The new cppcheck correctly triggers warnings on these parameters for<br>us=
ing %d instead %u for unsigned parameters=2E<br><br>Change-Id: I3d668246c90=
8d3fac645da3ba3a69d5c612a1ea4<br>Signed-off-by: Arne Schwabe &lt;arne@rfc25=
49=2Eorg&gt;<br>---<br>M src/openvpn/route=2Ec<br>1 file changed, 11 insert=
ions(+), 11 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-f=
amily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/72/2472/2</pre><pre style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/=
src/openvpn/route=2Ec b/src/openvpn/route=2Ec</span><br><span>index 9836141=
=2E=2E501f45d 100644</span><br><span>--- a/src/openvpn/route=2Ec</span><br>=
<span>+++ b/src/openvpn/route=2Ec</span><br><span>@@ -1856,7 +1856,7 @@</sp=
an><br><span>      * use the GW addresses - it seems to still work for fe80=
:: addresses,</span><br><span>      * however this is done internally=2E  N=
UD maybe?)</span><br><span>      */</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    argv_printf(&amp;argv, &quot;%s add -inet6 %s/%d %s&quot;=
, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s add -inet6=
 %s/%u %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><=
span> </span><br><span>     /* on tun (not tap), not &quot;elsewhere&quot;?=
 -&gt; metric 0 */</span><br><span>     if (tt-&gt;type =3D=3D DEV_TYPE_TUN=
 &amp;&amp; !r6-&gt;iface)</span><br><span>@@ -1868,7 +1868,7 @@</span><br>=
<span> </span><br><span> #elif defined(TARGET_DARWIN)</span><br><span> </sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv=
, &quot;%s add -inet6 %s -prefixlen %d&quot;, ROUTE_PATH, network, r6-&gt;n=
etbits);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_pr=
intf(&amp;argv, &quot;%s add -inet6 %s -prefixlen %u&quot;, ROUTE_PATH, net=
work, r6-&gt;netbits);</span><br><span> </span><br><span>     if (gateway_n=
eeded)</span><br><span>     {</span><br><span>@@ -1883,20 +1883,20 @@</span=
><br><span> </span><br><span> #elif defined(TARGET_OPENBSD)</span><br><span=
> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&am=
p;argv, &quot;%s add -inet6 %s -prefixlen %d %s&quot;, ROUTE_PATH, network,=
 r6-&gt;netbits,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 argv_printf(&amp;argv, &quot;%s add -inet6 %s -prefixlen %u %s&quot;, ROUT=
E_PATH, network, r6-&gt;netbits,</span><br><span>                 gateway);=
</span><br><span> </span><br><span>     status =3D route_exec(&amp;argv, es=
, &quot;ERROR: OpenBSD route add -inet6 command failed&quot;);</span><br><s=
pan> </span><br><span> #elif defined(TARGET_NETBSD)</span><br><span> </span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, =
&quot;%s add -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, ga=
teway);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_pri=
ntf(&amp;argv, &quot;%s add -inet6 %s/%u %s&quot;, ROUTE_PATH, network, r6-=
&gt;netbits, gateway);</span><br><span> </span><br><span>     status =3D ro=
ute_exec(&amp;argv, es, &quot;ERROR: NetBSD route add -inet6 command failed=
&quot;);</span><br><span> </span><br><span> #elif defined(TARGET_AIX)</span=
><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_=
printf(&amp;argv, &quot;%s add -inet6 %s/%d %s&quot;, ROUTE_PATH, network, =
r6-&gt;netbits, gateway);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    argv_printf(&amp;argv, &quot;%s add -inet6 %s/%u %s&quot;, ROUTE_=
PATH, network, r6-&gt;netbits, gateway);</span><br><span>     status =3D ro=
ute_exec(&amp;argv, es, &quot;ERROR: AIX route add command failed&quot;);</=
span><br><span> </span><br><span> #elif defined(TARGET_HAIKU)</span><br><sp=
an>@@ -2163,13 +2163,13 @@</span><br><span> </span><br><span>     /* exampl=
e: route delete -inet6 2001:db8::/32 somegateway */</span><br><span> </span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, =
&quot;%s delete -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits,=
 gateway);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_=
printf(&amp;argv, &quot;%s delete -inet6 %s/%u %s&quot;, ROUTE_PATH, networ=
k, r6-&gt;netbits, gateway);</span><br><span> </span><br><span>     route_e=
xec(&amp;argv, es, &quot;ERROR: Solaris route delete -inet6 command failed&=
quot;);</span><br><span> </span><br><span> #elif defined(TARGET_DARWIN)</sp=
an><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    arg=
v_printf(&amp;argv, &quot;%s delete -inet6 %s -prefixlen %d&quot;, ROUTE_PA=
TH, network, r6-&gt;netbits);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    argv_printf(&amp;argv, &quot;%s delete -inet6 %s -prefixlen %=
u&quot;, ROUTE_PATH, network, r6-&gt;netbits);</span><br><span> </span><br>=
<span>     if (gateway_needed)</span><br><span>     {</span><br><span>@@ -2=
184,20 +2184,20 @@</span><br><span> </span><br><span> #elif defined(TARGET_=
OPENBSD)</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    argv_printf(&amp;argv, &quot;%s delete -inet6 %s -prefixlen %d %s&=
quot;, ROUTE_PATH, network, r6-&gt;netbits,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s delete -inet6 %=
s -prefixlen %u %s&quot;, ROUTE_PATH, network, r6-&gt;netbits,</span><br><s=
pan>                 gateway);</span><br><span> </span><br><span>     route=
_exec(&amp;argv, es, &quot;ERROR: OpenBSD route delete -inet6 command faile=
d&quot;);</span><br><span> </span><br><span> #elif defined(TARGET_NETBSD)</=
span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    a=
rgv_printf(&amp;argv, &quot;%s delete -inet6 %s/%d %s&quot;, ROUTE_PATH, ne=
twork, r6-&gt;netbits, gateway);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    argv_printf(&amp;argv, &quot;%s delete -inet6 %s/%u %s&quo=
t;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span> </span>=
<br><span>     route_exec(&amp;argv, es, &quot;ERROR: NetBSD route delete -=
inet6 command failed&quot;);</span><br><span> </span><br><span> #elif defin=
ed(TARGET_AIX)</span><br><span> </span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    argv_printf(&amp;argv, &quot;%s delete -inet6 %s/%d %s&quot;=
, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s delete -in=
et6 %s/%u %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><b=
r><span>     route_exec(&amp;argv, es, &quot;ERROR: AIX route delete comman=
d failed&quot;);</span><br><span> </span><br><span> #elif defined(TARGET_AN=
DROID)</span><br><span>@@ -2210,7 +2210,7 @@</span><br><span> #elif defined=
(TARGET_HAIKU)</span><br><span> </span><br><span>     /* ex: route delete /=
dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s del=
ete %s inet6 %s gw %s prefixlen %d&quot;, ROUTE_PATH, r6-&gt;iface, network=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&a=
mp;argv, &quot;%s delete %s inet6 %s gw %s prefixlen %u&quot;, ROUTE_PATH, =
r6-&gt;iface, network,</span><br><span>                 gateway, r6-&gt;net=
bits);</span><br><span>     route_exec(&amp;argv, es, &quot;ERROR: Haiku in=
et6 route delete command failed&quot;);</span><br></pre><p>To view, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">chan=
ge 2472</a>=2E To unsubscribe, or for help writing mail filters, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E=
</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div items=
cope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link =
itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?us=
p=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

=
<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div st=
yle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:=
none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4 </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Number: 2472 </div>
<div style=3D"display:none"> G=
errit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Sc=
hwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-de=
vel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eo=
rg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &=
lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--psWokjZWy44=--


--===============5253402977528885108==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5253402977528885108==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5253402977528885108==--

