Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A5F606A336
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 19:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jag9Y0pZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kVdrFUdS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=icFxRInm;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OQAL18xQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0lFhpcYicxc8fL+XCqHd24jRzEJeJpN3V181AG+DyvQ=; b=jag9Y0pZM6k7V5AZwrVnYqMZKi
	jWLc00zcN8k6ineQ1Pr3EERH10KGepUBBNN9n3WArseiHtTsoSYD2qXakZcaCxrVSVdr4EPyTnAPW
	IFcXDzxOwAO9u0XDgSn9B+TqCDyGL6Hq7WEJJGLfuuH2ji/bhOq+iVu0FDQxYLypWUEk=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgSLR-000000007qe-2Zcj;
	Wed, 23 Dec 2026 19:49:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgSLP-000000007qX-3jZ5
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 19:49:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/PTj3Zcos8gKK6EBE5MUhaQRwzM70fWp2o2kVMKwIB4=; b=kVdrFUdSzadTn642h8AiFgE3US
 NwEQCrCbRDe6nOHRQRl+SOUUT1YU5/9EFFxW5ydhZlXsVDBq27wXJCJI0bZdfp31KHfgbuZxx4Kp9
 x4rAs4LC946Y6+iMsDj/iNU+clySJrtH6ae9lbgIHQohhJD8/Z1rnIc3kOTIFd6Fi7/8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/PTj3Zcos8gKK6EBE5MUhaQRwzM70fWp2o2kVMKwIB4=; b=icFxRInm3OVtDYCVfJ0koFVcXF
 3Rr+3AZJ8HGDGs2VAaBVrwjkAFy+cScUe/A98dOpBmbzqd5oBL0SJ7Z+ejkidmwX/CHI39jPGg52l
 +nykNQq5xL8cty2JvVHtvwWoEY2sNwMyEYdjBl3XvI9v3AfHbcUWZInvCRgxbTm/cN5M=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgSLN-000000001Dd-4BCI for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 19:49:51 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4f14dee8137so161575f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 11:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798055383; x=1798660183; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/PTj3Zcos8gKK6EBE5MUhaQRwzM70fWp2o2kVMKwIB4=;
 b=OQAL18xQL1KZOdOCf5EssrbtFkvJeqLirc5Er3W8jRc9L5cz6vZyH007ZMCluOUjmo
 UvAT0IT/0RKrAjEDUFqj16rYmZ/0Khdb3IWHj/SihiwRzFsj0NDdj/YnagyuAGl7Kbhn
 LvwGC2xMJQrmu31WBn4uZVbOp/Ni6oiT5taMLAdddBIKfhRCuo5+XWfs8vIrw5d9hkcD
 aJfUsWNdQfOOSglVhbZCzS8LxdtO81EIZ/vX1OwS4eCiBqyWZn9q1Z5FQrJ2UPiXYbpC
 knabPsY4a+PAJwDl0I6uuTB27RaRTVEH+pFFwIuzJKn8LtO7VeuHP/k9tupF0T9yAxyJ
 q7Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798055383; x=1798660183;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/PTj3Zcos8gKK6EBE5MUhaQRwzM70fWp2o2kVMKwIB4=;
 b=gCzt4x/oqOcNVbtjbfb0jqAWmYdRQqOh2J63QfPFPcIjFbxokI8E3hJG+L1r7vdwjG
 WY3GTsS2eusnUXQfs0Ce/w83tUba5/d6/oKgU7Pg+MQxOEPElLNmy/XVef8m19MtrDja
 B5d6faA3dZ7RAQ6LLG4RgZBoXVXNQaNpAOWRShlg5Wc8N+oZm1x3jq2QLrLrZPXACoUL
 8Gmx9xM/26kXcgo2FApbQ82q4Nu1pgH36mrjK9iqYbW/gvBOR0h9KeVNkDTr5vE95bUd
 28aIJcUWrUX5iaFF2rEECco4TGYYvwOct6fwp3cQjaf5JwJVFyF27zWPyGU9LopjVG2B
 UhUg==
X-Gm-Message-State: AB4q+uEPMMgZ6pbjL9K8eYOS8uZQ5p+KC5Jkf33fWNdo6HIW4Y2qyzth
 Pup8DOhg7FX0mAL4tlgbe7d0YamJYdqclS1CNsZH9GJco1OvZ0kkC3D8HosvDMH0CLeh5kHp4Vx
 lUuzQ2eS51deFCmu9wfE5P7iJsNJZwW3U4PJFffb2kcIsjMN0Kpkj/aWapo+KyMRbkrqaJsu5Vi
 N8ppdjYA==
X-Gm-Gg: AZFdTZfHsgmdEdEmOjmnwSbMZ2E+bq6QMQwmW8jtdFddAo+lUTjLegvhFB7Nnrumqy1
 50fwIgl2AF7C2N9/BX5JfC/poOM03Qlk4+/yxhEf65PJgeMP7djgKOW1JKlhZU2nMUzeAixh5/k
 BtcT203ienkzXWLjdGEZeV0YqJezPkHj/hrzZvBp+EV+epuV6YQb+xZZskD/s9ySCdLQ6yXT4Kr
 gcSNcSgEK8Pu14ViTMco+SPpySIMf2ZUQiP05fTK18E7NhgOdEcBsuDBI1m17+R5HDHcDPFYGBI
 du2PkRVrciYMQbReTse4rwjb3FzWOBwfnZ/lkqBcHBupRhS5aYzop5w3VtRHXan+Nh9U0lM7JEH
 ZCEM5pwCoXNDcrsMZVwHvbHVL2CySZShHfAm85Xu7iHtCLLkRK79jlBTQAI+ue+1GaiTMp8Rw7F
 d5YZJGbZ1pccnENSZ5r+Z15mI4ktoqhVB1IX2XXOJnbr74ycHaDurAMCmEU9b9iU1cemPjJmdIq
 FeVz2Us1L/dSOd3pTUYFIqltlaz+zrSSDPSHcjpFjYPCMi6cOUjvi/lbNvbgAkG+PDH2O2WM1fw
 BpSmsMC0P9SIs0uGJlrzWzPQsQ/4s5LEtn/px4QX8DTi+rfheGphmtlYgL/UKOrbD8oUIavgTSL
 95ExeMR4A53ltzPRiu0LfZwXOH8PGNJU74c2ah3k2qu2Q98cFQzqVC/R2pTfQprQRHzhdJqocxG
 GzgJNW4F8lRz1RFAI30qE+mLtVOPdiMIgsm08pRw==
X-Received: by 2002:a05:6000:4509:b0:4ef:9d48:1166 with SMTP id
 ffacd0b85a97d-4effb7b649emr8765796f8f.6.1798055383097; 
 Wed, 23 Dec 2026 11:49:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff6109d84sm15837856f8f.48.2026.12.23.11.49.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 11:49:42 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 19:49:41 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
X-Gerrit-Change-Number: 2472
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2472?usp=email>
X-Gerrit-Commit: f363d0c0cf840e19ed32cd57d69ec47305d1e740
In-Reply-To: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
References: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDM0MjEwMDAwLkkzZDY2ODI0NmM5MDhkM2ZhYzY0NWRhM2JhM2E2OWQ1YzYxMmExZWE0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cdfe5b0c51baf26f4ff094ace407fcd7127766dc-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgSLN-000000001Dd-4BCI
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
Content-Type: multipart/mixed; boundary="===============6316546331205536576=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6316546331205536576==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="91lzHOmn4dg="; charset=UTF-8

--91lzHOmn4dg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#5) to the change originally cre=
ated by Arne Schwabe=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?u=
sp=3Demail )

The following approvals got outdated and were removed:
Code-R=
eview+2 by R=C4=83zvan Cojocaru


Change subject: Fix argv_printf parameter=
s to correctly use unsigned for netbits
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

Fix argv_printf parameters to correctly use un=
signed for netbits

The new cppcheck correctly triggers warnings on these p=
arameters for
using %d instead of %u for unsigned parameters=2E

Change-Id:=
 I3d668246c908d3fac645da3ba3a69d5c612a1ea4
Signed-off-by: Arne Schwabe <arn=
e@rfc2549=2Eorg>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit U=
RL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472
Message-Id: <2026122316=
3907=2E31966-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ec=
om/openvpn-devel@lists=2Esourceforge=2Enet/msg42907=2Ehtml
Signed-off-by: G=
ert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/route=2Ec
1 file ch=
anged, 12 insertions(+), 12 deletions(-)


  git pull ssh://gerrit=2Eopenvp=
n=2Enet:29418/openvpn refs/changes/72/2472/5

diff --git a/src/openvpn/rout=
e=2Ec b/src/openvpn/route=2Ec
index 9836141=2E=2Ef77d55a 100644
--- a/src/o=
penvpn/route=2Ec
+++ b/src/openvpn/route=2Ec
@@ -1856,7 +1856,7 @@
      * =
use the GW addresses - it seems to still work for fe80:: addresses,
      *=
 however this is done internally=2E  NUD maybe?)
      */
-    argv_printf(=
&argv, "%s add -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway)=
;
+    argv_printf(&argv, "%s add -inet6 %s/%u %s", ROUTE_PATH, network, r6=
->netbits, gateway);
 
     /* on tun (not tap), not "elsewhere"? -> metric=
 0 */
     if (tt->type =3D=3D DEV_TYPE_TUN && !r6->iface)
@@ -1868,7 +1868=
,7 @@
 
 #elif defined(TARGET_DARWIN)
 
-    argv_printf(&argv, "%s add -in=
et6 %s -prefixlen %d", ROUTE_PATH, network, r6->netbits);
+    argv_printf(=
&argv, "%s add -inet6 %s -prefixlen %u", ROUTE_PATH, network, r6->netbits);=

 
     if (gateway_needed)
     {
@@ -1883,26 +1883,26 @@
 
 #elif defined=
(TARGET_OPENBSD)
 
-    argv_printf(&argv, "%s add -inet6 %s -prefixlen %d =
%s", ROUTE_PATH, network, r6->netbits,
+    argv_printf(&argv, "%s add -ine=
t6 %s -prefixlen %u %s", ROUTE_PATH, network, r6->netbits,
                =
 gateway);
 
     status =3D route_exec(&argv, es, "ERROR: OpenBSD route ad=
d -inet6 command failed");
 
 #elif defined(TARGET_NETBSD)
 
-    argv_prin=
tf(&argv, "%s add -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gatew=
ay);
+    argv_printf(&argv, "%s add -inet6 %s/%u %s", ROUTE_PATH, network,=
 r6->netbits, gateway);
 
     status =3D route_exec(&argv, es, "ERROR: Net=
BSD route add -inet6 command failed");
 
 #elif defined(TARGET_AIX)
 
-    =
argv_printf(&argv, "%s add -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbi=
ts, gateway);
+    argv_printf(&argv, "%s add -inet6 %s/%u %s", ROUTE_PATH,=
 network, r6->netbits, gateway);
     status =3D route_exec(&argv, es, "ERR=
OR: AIX route add command failed");
 
 #elif defined(TARGET_HAIKU)
 
     /=
* ex: route add /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */
=
-    argv_printf(&argv, "%s add %s inet6 %s gw %s prefixlen %d", ROUTE_PATH=
, r6->iface, network,
+    argv_printf(&argv, "%s add %s inet6 %s gw %s pre=
fixlen %u", ROUTE_PATH, r6->iface, network,
                 gateway, r6->n=
etbits);
     status =3D route_exec(&argv, es, "ERROR: Haiku inet6 route ad=
d command failed");
 
@@ -2163,13 +2163,13 @@
 
     /* example: route dele=
te -inet6 2001:db8::/32 somegateway */
 
-    argv_printf(&argv, "%s delete=
 -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);
+    argv_pr=
intf(&argv, "%s delete -inet6 %s/%u %s", ROUTE_PATH, network, r6->netbits, =
gateway);
 
     route_exec(&argv, es, "ERROR: Solaris route delete -inet6 =
command failed");
 
 #elif defined(TARGET_DARWIN)
 
-    argv_printf(&argv,=
 "%s delete -inet6 %s -prefixlen %d", ROUTE_PATH, network, r6->netbits);
+ =
   argv_printf(&argv, "%s delete -inet6 %s -prefixlen %u", ROUTE_PATH, netw=
ork, r6->netbits);
 
     if (gateway_needed)
     {
@@ -2184,20 +2184,20 @=
@
 
 #elif defined(TARGET_OPENBSD)
 
-    argv_printf(&argv, "%s delete -in=
et6 %s -prefixlen %d %s", ROUTE_PATH, network, r6->netbits,
+    argv_print=
f(&argv, "%s delete -inet6 %s -prefixlen %u %s", ROUTE_PATH, network, r6->n=
etbits,
                 gateway);
 
     route_exec(&argv, es, "ERROR: Ope=
nBSD route delete -inet6 command failed");
 
 #elif defined(TARGET_NETBSD)
=
 
-    argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_PATH, network,=
 r6->netbits, gateway);
+    argv_printf(&argv, "%s delete -inet6 %s/%u %s"=
, ROUTE_PATH, network, r6->netbits, gateway);
 
     route_exec(&argv, es, =
"ERROR: NetBSD route delete -inet6 command failed");
 
 #elif defined(TARGE=
T_AIX)
 
-    argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_PATH, n=
etwork, r6->netbits, gateway);
+    argv_printf(&argv, "%s delete -inet6 %s=
/%u %s", ROUTE_PATH, network, r6->netbits, gateway);
     route_exec(&argv,=
 es, "ERROR: AIX route delete command failed");
 
 #elif defined(TARGET_AND=
ROID)
@@ -2210,7 +2210,7 @@
 #elif defined(TARGET_HAIKU)
 
     /* ex: rout=
e delete /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */
-    ar=
gv_printf(&argv, "%s delete %s inet6 %s gw %s prefixlen %d", ROUTE_PATH, r6=
->iface, network,
+    argv_printf(&argv, "%s delete %s inet6 %s gw %s pref=
ixlen %u", ROUTE_PATH, r6->iface, network,
                 gateway, r6->ne=
tbits);
     route_exec(&argv, es, "ERROR: Haiku inet6 route delete command=
 failed");
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2472?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: new=
patchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3=
d668246c908d3fac645da3ba3a69d5c612a1ea4
Gerrit-Change-Number: 2472
Gerrit-P=
atchSet: 5
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zva=
n Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@=
lists=2Esourceforge=2Enet>

--91lzHOmn4dg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #5</strong> to the change originally created by Arne=
 Schwabe=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/247=
2?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">Fix=
 argv_printf parameters to correctly use unsigned for netbits<br><br>The ne=
w cppcheck correctly triggers warnings on these parameters for<br>using %d =
instead of %u for unsigned parameters=2E<br><br>Change-Id: I3d668246c908d3f=
ac645da3ba3a69d5c612a1ea4<br>Signed-off-by: Arne Schwabe &lt;arne@rfc2549=
=2Eorg&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Ge=
rrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472<br>Message-Id: &l=
t;20261223163907=2E31966-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42907=2Eht=
ml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br=
>M src/openvpn/route=2Ec<br>1 file changed, 12 insertions(+), 12 deletions(=
-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/o=
penvpn refs/changes/72/2472/5</pre><pre style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/route=2Ec b/=
src/openvpn/route=2Ec</span><br><span>index 9836141=2E=2Ef77d55a 100644</sp=
an><br><span>--- a/src/openvpn/route=2Ec</span><br><span>+++ b/src/openvpn/=
route=2Ec</span><br><span>@@ -1856,7 +1856,7 @@</span><br><span>      * use=
 the GW addresses - it seems to still work for fe80:: addresses,</span><br>=
<span>      * however this is done internally=2E  NUD maybe?)</span><br><sp=
an>      */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_p=
rintf(&amp;argv, &quot;%s add -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r=
6-&gt;netbits, gateway);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    argv_printf(&amp;argv, &quot;%s add -inet6 %s/%u %s&quot;, ROUTE_P=
ATH, network, r6-&gt;netbits, gateway);</span><br><span> </span><br><span> =
    /* on tun (not tap), not &quot;elsewhere&quot;? -&gt; metric 0 */</span=
><br><span>     if (tt-&gt;type =3D=3D DEV_TYPE_TUN &amp;&amp; !r6-&gt;ifac=
e)</span><br><span>@@ -1868,7 +1868,7 @@</span><br><span> </span><br><span>=
 #elif defined(TARGET_DARWIN)</span><br><span> </span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s add -inet6 %s=
 -prefixlen %d&quot;, ROUTE_PATH, network, r6-&gt;netbits);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s=
 add -inet6 %s -prefixlen %u&quot;, ROUTE_PATH, network, r6-&gt;netbits);</=
span><br><span> </span><br><span>     if (gateway_needed)</span><br><span> =
    {</span><br><span>@@ -1883,26 +1883,26 @@</span><br><span> </span><br><=
span> #elif defined(TARGET_OPENBSD)</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s add -in=
et6 %s -prefixlen %d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, =
&quot;%s add -inet6 %s -prefixlen %u %s&quot;, ROUTE_PATH, network, r6-&gt;=
netbits,</span><br><span>                 gateway);</span><br><span> </span=
><br><span>     status =3D route_exec(&amp;argv, es, &quot;ERROR: OpenBSD r=
oute add -inet6 command failed&quot;);</span><br><span> </span><br><span> #=
elif defined(TARGET_NETBSD)</span><br><span> </span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s add -inet6 %s/%=
d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s =
add -inet6 %s/%u %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</=
span><br><span> </span><br><span>     status =3D route_exec(&amp;argv, es, =
&quot;ERROR: NetBSD route add -inet6 command failed&quot;);</span><br><span=
> </span><br><span> #elif defined(TARGET_AIX)</span><br><span> </span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;=
%s add -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&a=
mp;argv, &quot;%s add -inet6 %s/%u %s&quot;, ROUTE_PATH, network, r6-&gt;ne=
tbits, gateway);</span><br><span>     status =3D route_exec(&amp;argv, es, =
&quot;ERROR: AIX route add command failed&quot;);</span><br><span> </span><=
br><span> #elif defined(TARGET_HAIKU)</span><br><span> </span><br><span>   =
  /* ex: route add /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 =
*/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&am=
p;argv, &quot;%s add %s inet6 %s gw %s prefixlen %d&quot;, ROUTE_PATH, r6-&=
gt;iface, network,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   argv_printf(&amp;argv, &quot;%s add %s inet6 %s gw %s prefixlen %u&quot;=
, ROUTE_PATH, r6-&gt;iface, network,</span><br><span>                 gatew=
ay, r6-&gt;netbits);</span><br><span>     status =3D route_exec(&amp;argv, =
es, &quot;ERROR: Haiku inet6 route add command failed&quot;);</span><br><sp=
an> </span><br><span>@@ -2163,13 +2163,13 @@</span><br><span> </span><br><s=
pan>     /* example: route delete -inet6 2001:db8::/32 somegateway */</span=
><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_=
printf(&amp;argv, &quot;%s delete -inet6 %s/%d %s&quot;, ROUTE_PATH, networ=
k, r6-&gt;netbits, gateway);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    argv_printf(&amp;argv, &quot;%s delete -inet6 %s/%u %s&quot;, =
ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span> </span><br>=
<span>     route_exec(&amp;argv, es, &quot;ERROR: Solaris route delete -ine=
t6 command failed&quot;);</span><br><span> </span><br><span> #elif defined(=
TARGET_DARWIN)</span><br><span> </span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    argv_printf(&amp;argv, &quot;%s delete -inet6 %s -prefixlen =
%d&quot;, ROUTE_PATH, network, r6-&gt;netbits);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s delete -ine=
t6 %s -prefixlen %u&quot;, ROUTE_PATH, network, r6-&gt;netbits);</span><br>=
<span> </span><br><span>     if (gateway_needed)</span><br><span>     {</sp=
an><br><span>@@ -2184,20 +2184,20 @@</span><br><span> </span><br><span> #el=
if defined(TARGET_OPENBSD)</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s delete -inet6 %s=
 -prefixlen %d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;=
%s delete -inet6 %s -prefixlen %u %s&quot;, ROUTE_PATH, network, r6-&gt;net=
bits,</span><br><span>                 gateway);</span><br><span> </span><b=
r><span>     route_exec(&amp;argv, es, &quot;ERROR: OpenBSD route delete -i=
net6 command failed&quot;);</span><br><span> </span><br><span> #elif define=
d(TARGET_NETBSD)</span><br><span> </span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    argv_printf(&amp;argv, &quot;%s delete -inet6 %s/%d %s&quo=
t;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s delete -=
inet6 %s/%u %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span>=
<br><span> </span><br><span>     route_exec(&amp;argv, es, &quot;ERROR: Net=
BSD route delete -inet6 command failed&quot;);</span><br><span> </span><br>=
<span> #elif defined(TARGET_AIX)</span><br><span> </span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s delete -in=
et6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &=
quot;%s delete -inet6 %s/%u %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, =
gateway);</span><br><span>     route_exec(&amp;argv, es, &quot;ERROR: AIX r=
oute delete command failed&quot;);</span><br><span> </span><br><span> #elif=
 defined(TARGET_ANDROID)</span><br><span>@@ -2210,7 +2210,7 @@</span><br><s=
pan> #elif defined(TARGET_HAIKU)</span><br><span> </span><br><span>     /* =
ex: route delete /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;=
argv, &quot;%s delete %s inet6 %s gw %s prefixlen %d&quot;, ROUTE_PATH, r6-=
&gt;iface, network,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    argv_printf(&amp;argv, &quot;%s delete %s inet6 %s gw %s prefixlen %u&q=
uot;, ROUTE_PATH, r6-&gt;iface, network,</span><br><span>                 g=
ateway, r6-&gt;netbits);</span><br><span>     route_exec(&amp;argv, es, &qu=
ot;ERROR: Haiku inet6 route delete command failed&quot;);</span><br></pre><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472=
?usp=3Demail">change 2472</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2472?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatch=
set </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div=
 style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display=
:none"> Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4 </div>
=
<div style=3D"display:none"> Gerrit-Change-Number: 2472 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 5 </div>
<div style=3D"display:none"> G=
errit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan =
Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>

</body></html>
--91lzHOmn4dg=--


--===============6316546331205536576==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6316546331205536576==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6316546331205536576==--

