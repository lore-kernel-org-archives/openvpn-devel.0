Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B86B606A33B
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 19:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=e5pgN9vw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Rkif9Rad;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=D5knaN1u;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KANemFh7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s3cvH5YRTwX5ATg3RMbWpQPnDdJpgcriSAjw87PcDY4=; b=e5pgN9vw5dvHWrUEUWF6wQ0xUF
	OpN2iGOYFvo8lU7scz18t0ftxCIZYICV++pw240q9SFmfFr9Qnml4VNI2ZCfeFCn0ynZ0+CsjQslt
	FnnHjvKtBtewocheof4Ecjl0yp3Tj0mLXoO7fSythmzDxNj+EnmyIIu1/p+HKj6R9ozs=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgSLS-000000002Al-0wo9;
	Wed, 23 Dec 2026 19:49:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgSLQ-000000002AT-2Lji
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 19:49:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TjK5X8qU0huwBwvYVWNbnuWvsv7XEI3TSPwEvOYDgLY=; b=Rkif9RadQZROMOusbqC3bqgEE1
 21DbS0uz+fOZYqCKYU56urLoNV+UnQMeShFlXbXlRhZuvJS182hcU2EhL20ln5LHvqnY5wHD6hdYj
 c2FMMs9l34Jsj7IqI7WOPpiSUzMO91IUpl1ZL/sB3vAqmnrmSEgNM/EN3hAlEA8DsS6w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TjK5X8qU0huwBwvYVWNbnuWvsv7XEI3TSPwEvOYDgLY=; b=D5knaN1ujjn8PeERzPYFAe8HnC
 qqVATzhMZT4SnY9xXCfXZaJFs3hGJPyve6WkEOnfI262Pys3r4dU/+rjrBI8yvbTfNIErGAL9hFay
 JZqErxSxSPtpNOwXs4VKN3jU8DsCraQDRXgiRNpnNa5+brAHLKUtX3euydWh4Jhd0rY8=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgSLO-000000006PS-2xWc for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 19:49:52 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso20837475e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 11:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798055384; x=1798660184; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TjK5X8qU0huwBwvYVWNbnuWvsv7XEI3TSPwEvOYDgLY=;
 b=KANemFh7F7tzXA0SeSYZVJweK4/puXtYapoeRVV79h5Pz6rHYJTNyUbc6B0Elp4kqp
 SkH9HnOwqw/Nqi6o2z4E8sP62rvvafHjQ6KXLSjyc2mE375oGwaiMVhYEGAbvA8CyB2S
 0XZseAVkrf+gRC8gKkMw3KJFzt+TXXBNjUenXQLflGp3oUmHALbQwykCG3tPR5AXU+ey
 Vyiz6BsKVw/R21B0RhUzT8RRUPuZQoa7eBmhZ1NSolzLRW8CX+urrrXiTSKDuDcxbQOn
 EXW4mnPwQozPojBiUzfBn9wtNwUSLYTS85OO7n/kd8gEh5mCGYCbtRqu6hx4RpjM3kyn
 LM7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798055384; x=1798660184;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TjK5X8qU0huwBwvYVWNbnuWvsv7XEI3TSPwEvOYDgLY=;
 b=EhyBCYzqlszP962rfH7m8iqbUAl00aCp2BG1Lw2Tt5OU7TKO6Dc8ItETZQeeCKG1zl
 b4vMoGlLsNC9jh9xzJC6ahFdQDa4UWlfIzNSzk0qDhF0YKKgqKNnnk2vwbuCjKtfEDOA
 9flMPfhTelru3kQrQuVSS+MtG96aqK2c94OVvdt2jU5jYEyRUh+OusK8vyGzzHQncNSg
 IR6EsKhf/50scKM5zTCipjpM4w4SOsk0FT0P9vgSyMR14Z3vJcIFmXAe0gAAeFs1N9MB
 ZoS4qKkd8FPVJ/HNJGSw4jpM2AkkOUy2qNY2QHM776T0DEM4+lasboqxPH+WBZ3eWEHj
 xWpw==
X-Forwarded-Encrypted: i=1;
 AL+hErEHdL+PSyFUS4lR3W5dopIJUtePJwv/CvOaKCFmoCaG+T7NYwQtn/7lOQU1ko630wnraAfFxhoh/laeympE@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGrEiNfMrsuFT7zFsspB+6vE3gYLRUG9Oh1Mna4RYL4OXaAwuVf
 K+PAQWMhOtQZ5zpUZ2Qp1ZQ1ZTusqiMWZ+Nq7PZx8mMgT3xbbDARM1ke5f+LYGij6+CSdslDwRN
 2/1S/LquFLQLb7jlhg54qo2TBf9rc3+679aJg2AzViE+qRNvsnbb/7zvkGjPdx+36VtQO
X-Gm-Gg: AZFdTZdzuO5XYv3QOObqAuV19kY15Dd3I0lhnWJCU5H/EVH2Sz/Z5EMVu3jalouZm8D
 l+pdfbQKlchsaW1P3LfWdrLHgFwTuZzg7RqqIfpC/6YwRkNyjLLseUMNHFC3UPco1q8HEtQ0pm9
 PuE++mm1xN4b58req4Xm5JkvjButOxj6AKxBZWTCiHYeePARaalGfscf294/dt9WxBnxKbgFzib
 ML2xy6YSD7Y5OE5vRaXWWBi7xWzbL6e2+Pp/c2bpk7PyD9yzph1DduZuAvDQAxOeNoQH0t6fSCq
 kRwPbZfRyjHTHzwFEi8hQflBbCYU5kiL8CIBXrLCTtlNnXjc9dNQjdXGROtQt7aJn+rrv61ddq9
 XYU9R22WT84FJhWLJu/9XrnwTBWngSbVXE3y7PS449clDaADgsgCPUMaqLo1kXVHc8yzTiw7IDl
 0QHLVBziVw/IQc45XMwtVDw+vwBOwwzK9U73zNFF6l5k5WRmAfoujAjswjsu2pBEsY7B7cRMqKY
 7s1CSLbUqVr2MBf6+OVFYGR0FAa2s4BCp3Nu+kUpAa6XeR9qooYvTUEI+9feb7FK1YfffdkNDRh
 ByH0PBOw9FJuRuBeMy7yNlPou8SheIn8/jIOcGkUtksLpXYMIKioyNih9DGawkYK5p+BBfxSMK9
 NwThNDulebsVBKbraI0TuRcBk06zohvpA21wZ2m5ff3T5zQFSQ9vjRXg1ZRv8rPC641lQ8Z7H7B
 tCfSWwZ1c2QloeeopydTo+yjqM6Mk3pGePHt/8DQ==
X-Received: by 2002:a05:600c:4e54:b0:4bc:319b:358 with SMTP id
 5b1f17b1804b1-4bdcf8b9323mr124701525e9.6.1798055383926; 
 Wed, 23 Dec 2026 11:49:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32b42sm228034995e9.1.2026.12.23.11.49.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 11:49:43 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 19:49:43 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
X-Gerrit-Change-Number: 2472
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2472?usp=email>
X-Gerrit-Commit: f363d0c0cf840e19ed32cd57d69ec47305d1e740
In-Reply-To: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
References: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDM0MjEwMDAwLkkzZDY2ODI0NmM5MDhkM2ZhYzY0NWRhM2JhM2E2OWQ1YzYxMmExZWE0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cdfe5b0c51baf26f4ff094ace407fcd7127766dc-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgSLO-000000006PS-2xWc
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2775165008593620878=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2775165008593620878==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ACEYqSlFlYQ="; charset=UTF-8

--ACEYqSlFlYQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2472?usp=3Demail )

Change subject: Fix argv_printf parameters =
to correctly use unsigned for netbits
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

Fix argv_printf parameters to correctly use unsig=
ned for netbits

The new cppcheck correctly triggers warnings on these para=
meters for
using %d instead of %u for unsigned parameters=2E

Change-Id: I3=
d668246c908d3fac645da3ba3a69d5c612a1ea4
Signed-off-by: Arne Schwabe <arne@r=
fc2549=2Eorg>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL:=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472
Message-Id: <2026122316390=
7=2E31966-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/=
openvpn-devel@lists=2Esourceforge=2Enet/msg42907=2Ehtml
Signed-off-by: Gert=
 Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/route=2Ec
1 file chang=
ed, 12 insertions(+), 12 deletions(-)




diff --git a/src/openvpn/route=2E=
c b/src/openvpn/route=2Ec
index 9836141=2E=2Ef77d55a 100644
--- a/src/openv=
pn/route=2Ec
+++ b/src/openvpn/route=2Ec
@@ -1856,7 +1856,7 @@
      * use =
the GW addresses - it seems to still work for fe80:: addresses,
      * how=
ever this is done internally=2E  NUD maybe?)
      */
-    argv_printf(&arg=
v, "%s add -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);
+ =
   argv_printf(&argv, "%s add -inet6 %s/%u %s", ROUTE_PATH, network, r6->ne=
tbits, gateway);
 
     /* on tun (not tap), not "elsewhere"? -> metric 0 *=
/
     if (tt->type =3D=3D DEV_TYPE_TUN && !r6->iface)
@@ -1868,7 +1868,7 @=
@
 
 #elif defined(TARGET_DARWIN)
 
-    argv_printf(&argv, "%s add -inet6 =
%s -prefixlen %d", ROUTE_PATH, network, r6->netbits);
+    argv_printf(&arg=
v, "%s add -inet6 %s -prefixlen %u", ROUTE_PATH, network, r6->netbits);
 
 =
    if (gateway_needed)
     {
@@ -1883,26 +1883,26 @@
 
 #elif defined(TAR=
GET_OPENBSD)
 
-    argv_printf(&argv, "%s add -inet6 %s -prefixlen %d %s",=
 ROUTE_PATH, network, r6->netbits,
+    argv_printf(&argv, "%s add -inet6 %=
s -prefixlen %u %s", ROUTE_PATH, network, r6->netbits,
                 gat=
eway);
 
     status =3D route_exec(&argv, es, "ERROR: OpenBSD route add -i=
net6 command failed");
 
 #elif defined(TARGET_NETBSD)
 
-    argv_printf(&=
argv, "%s add -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);=

+    argv_printf(&argv, "%s add -inet6 %s/%u %s", ROUTE_PATH, network, r6-=
>netbits, gateway);
 
     status =3D route_exec(&argv, es, "ERROR: NetBSD =
route add -inet6 command failed");
 
 #elif defined(TARGET_AIX)
 
-    argv=
_printf(&argv, "%s add -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, =
gateway);
+    argv_printf(&argv, "%s add -inet6 %s/%u %s", ROUTE_PATH, net=
work, r6->netbits, gateway);
     status =3D route_exec(&argv, es, "ERROR: =
AIX route add command failed");
 
 #elif defined(TARGET_HAIKU)
 
     /* ex=
: route add /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */
-   =
 argv_printf(&argv, "%s add %s inet6 %s gw %s prefixlen %d", ROUTE_PATH, r6=
->iface, network,
+    argv_printf(&argv, "%s add %s inet6 %s gw %s prefixl=
en %u", ROUTE_PATH, r6->iface, network,
                 gateway, r6->netbi=
ts);
     status =3D route_exec(&argv, es, "ERROR: Haiku inet6 route add co=
mmand failed");
 
@@ -2163,13 +2163,13 @@
 
     /* example: route delete -=
inet6 2001:db8::/32 somegateway */
 
-    argv_printf(&argv, "%s delete -in=
et6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);
+    argv_printf=
(&argv, "%s delete -inet6 %s/%u %s", ROUTE_PATH, network, r6->netbits, gate=
way);
 
     route_exec(&argv, es, "ERROR: Solaris route delete -inet6 comm=
and failed");
 
 #elif defined(TARGET_DARWIN)
 
-    argv_printf(&argv, "%s=
 delete -inet6 %s -prefixlen %d", ROUTE_PATH, network, r6->netbits);
+    a=
rgv_printf(&argv, "%s delete -inet6 %s -prefixlen %u", ROUTE_PATH, network,=
 r6->netbits);
 
     if (gateway_needed)
     {
@@ -2184,20 +2184,20 @@
 
=
 #elif defined(TARGET_OPENBSD)
 
-    argv_printf(&argv, "%s delete -inet6 =
%s -prefixlen %d %s", ROUTE_PATH, network, r6->netbits,
+    argv_printf(&a=
rgv, "%s delete -inet6 %s -prefixlen %u %s", ROUTE_PATH, network, r6->netbi=
ts,
                 gateway);
 
     route_exec(&argv, es, "ERROR: OpenBSD=
 route delete -inet6 command failed");
 
 #elif defined(TARGET_NETBSD)
 
- =
   argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_PATH, network, r6-=
>netbits, gateway);
+    argv_printf(&argv, "%s delete -inet6 %s/%u %s", RO=
UTE_PATH, network, r6->netbits, gateway);
 
     route_exec(&argv, es, "ERR=
OR: NetBSD route delete -inet6 command failed");
 
 #elif defined(TARGET_AI=
X)
 
-    argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_PATH, netwo=
rk, r6->netbits, gateway);
+    argv_printf(&argv, "%s delete -inet6 %s/%u =
%s", ROUTE_PATH, network, r6->netbits, gateway);
     route_exec(&argv, es,=
 "ERROR: AIX route delete command failed");
 
 #elif defined(TARGET_ANDROID=
)
@@ -2210,7 +2210,7 @@
 #elif defined(TARGET_HAIKU)
 
     /* ex: route de=
lete /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */
-    argv_p=
rintf(&argv, "%s delete %s inet6 %s gw %s prefixlen %d", ROUTE_PATH, r6->if=
ace, network,
+    argv_printf(&argv, "%s delete %s inet6 %s gw %s prefixle=
n %u", ROUTE_PATH, r6->iface, network,
                 gateway, r6->netbit=
s);
     route_exec(&argv, es, "ERROR: Haiku inet6 route delete command fai=
led");
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/247=
2?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3d668246c9=
08d3fac645da3ba3a69d5c612a1ea4
Gerrit-Change-Number: 2472
Gerrit-PatchSet: =
5
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: =
Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocar=
u <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Es=
ourceforge=2Enet>

--ACEYqSlFlYQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2472?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Fix argv_printf parameters to corr=
ectly use unsigned for netbits<br><br>The new cppcheck correctly triggers w=
arnings on these parameters for<br>using %d instead of %u for unsigned para=
meters=2E<br><br>Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4<br>Si=
gned-off-by: Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;<br>Acked-by: Razvan Co=
jocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2472<br>Message-Id: &lt;20261223163907=2E31966-1-gert@g=
reenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-deve=
l@lists=2Esourceforge=2Enet/msg42907=2Ehtml<br>Signed-off-by: Gert Doering =
&lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/route=2Ec<br>1 file=
 changed, 12 insertions(+), 12 deletions(-)<br><br></pre>
<pre style=3D"fon=
t-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/s=
rc/openvpn/route=2Ec b/src/openvpn/route=2Ec</span><br><span>index 9836141=
=2E=2Ef77d55a 100644</span><br><span>--- a/src/openvpn/route=2Ec</span><br>=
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
eeded)</span><br><span>     {</span><br><span>@@ -1883,26 +1883,26 @@</span=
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
an> </span><br><span>     /* ex: route add /dev/net/ipro1000/0 inet6 :: gw =
beef::cafe prefixlen 64 */</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    argv_printf(&amp;argv, &quot;%s add %s inet6 %s gw %s prefixlen %d=
&quot;, ROUTE_PATH, r6-&gt;iface, network,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s add %s inet6 %s =
gw %s prefixlen %u&quot;, ROUTE_PATH, r6-&gt;iface, network,</span><br><spa=
n>                 gateway, r6-&gt;netbits);</span><br><span>     status =
=3D route_exec(&amp;argv, es, &quot;ERROR: Haiku inet6 route add command fa=
iled&quot;);</span><br><span> </span><br><span>@@ -2163,13 +2163,13 @@</spa=
n><br><span> </span><br><span>     /* example: route delete -inet6 2001:db8=
::/32 somegateway */</span><br><span> </span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s delete -inet6 %s/%d %s=
&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s dele=
te -inet6 %s/%u %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</s=
pan><br><span> </span><br><span>     route_exec(&amp;argv, es, &quot;ERROR:=
 Solaris route delete -inet6 command failed&quot;);</span><br><span> </span=
><br><span> #elif defined(TARGET_DARWIN)</span><br><span> </span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s de=
lete -inet6 %s -prefixlen %d&quot;, ROUTE_PATH, network, r6-&gt;netbits);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;=
argv, &quot;%s delete -inet6 %s -prefixlen %u&quot;, ROUTE_PATH, network, r=
6-&gt;netbits);</span><br><span> </span><br><span>     if (gateway_needed)<=
/span><br><span>     {</span><br><span>@@ -2184,20 +2184,20 @@</span><br><s=
pan> </span><br><span> #elif defined(TARGET_OPENBSD)</span><br><span> </spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv,=
 &quot;%s delete -inet6 %s -prefixlen %d %s&quot;, ROUTE_PATH, network, r6-=
&gt;netbits,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    arg=
v_printf(&amp;argv, &quot;%s delete -inet6 %s -prefixlen %u %s&quot;, ROUTE=
_PATH, network, r6-&gt;netbits,</span><br><span>                 gateway);<=
/span><br><span> </span><br><span>     route_exec(&amp;argv, es, &quot;ERRO=
R: OpenBSD route delete -inet6 command failed&quot;);</span><br><span> </sp=
an><br><span> #elif defined(TARGET_NETBSD)</span><br><span> </span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s =
delete -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&a=
mp;argv, &quot;%s delete -inet6 %s/%u %s&quot;, ROUTE_PATH, network, r6-&gt=
;netbits, gateway);</span><br><span> </span><br><span>     route_exec(&amp;=
argv, es, &quot;ERROR: NetBSD route delete -inet6 command failed&quot;);</s=
pan><br><span> </span><br><span> #elif defined(TARGET_AIX)</span><br><span>=
 </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp=
;argv, &quot;%s delete -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;n=
etbits, gateway);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  argv_printf(&amp;argv, &quot;%s delete -inet6 %s/%u %s&quot;, ROUTE_PATH,=
 network, r6-&gt;netbits, gateway);</span><br><span>     route_exec(&amp;ar=
gv, es, &quot;ERROR: AIX route delete command failed&quot;);</span><br><spa=
n> </span><br><span> #elif defined(TARGET_ANDROID)</span><br><span>@@ -2210=
,7 +2210,7 @@</span><br><span> #elif defined(TARGET_HAIKU)</span><br><span>=
 </span><br><span>     /* ex: route delete /dev/net/ipro1000/0 inet6 :: gw =
beef::cafe prefixlen 64 */</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    argv_printf(&amp;argv, &quot;%s delete %s inet6 %s gw %s prefixlen=
 %d&quot;, ROUTE_PATH, r6-&gt;iface, network,</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s delete %s ine=
t6 %s gw %s prefixlen %u&quot;, ROUTE_PATH, r6-&gt;iface, network,</span><b=
r><span>                 gateway, r6-&gt;netbits);</span><br><span>     rou=
te_exec(&amp;argv, es, &quot;ERROR: Haiku inet6 route delete command failed=
&quot;);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2472?usp=3Demail">change 2472</a>=2E To unsubscribe, =
or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Project=
: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
=
<div style=3D"display:none"> Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a=
69d5c612a1ea4 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 247=
2 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 5 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt=
;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Rev=
iewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>

</body></html>
--ACEYqSlFlYQ=--


--===============2775165008593620878==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2775165008593620878==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2775165008593620878==--

