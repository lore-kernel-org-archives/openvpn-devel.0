Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 519D5606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VfU7EV2Y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TKGkc6Kj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IUjBYSze;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SZXTIUNb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QOo0Vp9cUpTNcy6sdyK/8FtcJQBAULq+c++6m3I2jVE=; b=VfU7EV2Y1nmEwfP0gQhbGyym/7
	xwfnkmdGkIEMfbOEOJNk+u71AspvoaIK49UddTHttfhhC+VmtR0hC1nbUxp0V/ffyYn2ZqwGXAcC7
	YA6FCV8nOyh3gfb/3PJ7dg19dNjXU7rCQNd6MRRZA4OoiqHs/vAUsHvHoauCZ+ekCRbQ=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgOVx-000000004SF-15rc;
	Wed, 23 Dec 2026 15:44:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgOVv-000000004S7-498g
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 15:44:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=g3ULSvM7Z2a0Mr3eHqVjy7PKn7zAeyPn62QnpTei4Ac=; b=TKGkc6Kj53cvCtM13MhkwS+oax
 Ziu6bCjRBUbnm8gpfZ9xzJ5BjtDdxBKBZd1+nf+9mIYPB9SUEiC2YSPjSX/rTQmyywkFRk4CeRPDk
 kjhgWlj1sNegQzDiTNNMoMPT9Qy9c23F7Y2iB9bNRBSP6uxKcotMhGGVhghfwqfUKEkE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=g3ULSvM7Z2a0Mr3eHqVjy7PKn7zAeyPn62QnpTei4Ac=; b=IUjBYSzeFouFBET86g0hUi1iLZ
 CGQP8ch37A4KIjpOzJthu9wGTtmtbuYp7Kc6vgrlB0/6VK0UklgNMpFxKNh3E2YpJEU0VNk23dL9n
 hlOfTdK7zhujvekdo0P7d2csrTWYpq1+JVZFFR4Wg51EWLjejl2ROY3Mgh0ulhUg76sY=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgOVu-000000002ms-3xrt for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 15:44:27 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so18660025e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 07:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798040660; x=1798645460; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=g3ULSvM7Z2a0Mr3eHqVjy7PKn7zAeyPn62QnpTei4Ac=;
 b=SZXTIUNbmH9IEzpEwvMvWoPwHtB473fMctys0aJ7hQy6G3S4n41HEgCb3XGcBM8pah
 hJtCSV8iBdqGSb9G8uOQ2q/4WwHrOcAzPD2EchC8DD429Jw2cY9NgmYfbcAnOF6o/1fH
 O1N1P6ITllNXYTRmF3Pd8qNmYWq7QRsvD208A3pAy+UYC0xOR+sTGMbO4eKK199lO9Rc
 bffD4SQO+Zbwj3lBCLcuZAB/44xMLGTPfEh48cmpyd5pqo4JxrAHLjtr2gtwcArM5waq
 IeER2JKaJM4FUZcPO/toTj6+B+c60qhwoM3HLlM/mB6c/m8c84Dpx4v6Y8h2AlQN14cg
 kXnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798040660; x=1798645460;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=g3ULSvM7Z2a0Mr3eHqVjy7PKn7zAeyPn62QnpTei4Ac=;
 b=sMmzbRQPIr9gNRFtbKDaza4MrBnGHPaDtmyf3HDo2L/PGP1NaKAr24XwcPCX+sPs8N
 coed8hm1yUAY16Dlw3efmOX68HP+LfQCKHHs9q8FFPow8t8IxaspWzpP/dGuzBJRIwxd
 lvzg7DuGV3PsoRpMfIZsN93cfK8aQSidxjVM9B5B2p5Hr553IOdRELACba8K1ySjERlg
 pjj1xuVBS8T7XdoqBSdj8qW1IbrTe3V5WwjDy6Y3o+sd38lAfwdUU5t9BJ1V0kpugtlt
 cA8nOeIJzuzIs31GR42PeBhC1h/4uJHpSpaCJxkeIjLN7egTE/EDN+24+/RsbXI4/64i
 DsWQ==
X-Gm-Message-State: AB4q+uFx5FzgPYvLorHcfOt52naH5qnBF4NuxFIw1l2cZx3wY/gflXRH
 5iqImabwycrH77/3DSk/ph7Ki9pRrky9cgvPYke/R1hxOvp5Eca71GrtVfy0xHP4wUeQcfFbJ4y
 XpUvLRnst8To429p0uFPsmsYq5MDYjHdK0+r5zozr1dxxsSq65IVCCdy3PgcdDFkXv5pehBzitQ
 seL4/TkA==
X-Gm-Gg: AZFdTZchMajQyBVqfidX3iOL3b2UFHloHeFPVd+hheKB4CSgjUazW0zRewEr8p7KuGU
 VHD4V/CYDNGUhZXHSpoj8gh4pzIgYZfOGpu9Ljd7HQkVeQBOnUCYVSYyNSiQHhzi5lsUQOWP/ve
 bUApHXGfnVHQZE9Amin7yf6gXn+O8uPQ/4wt15jHAvComXhxU/dAosQ4QhIJYH5o5ICsKJZ8Akf
 slrsN57LRHJddzRAr+elewhzVGB0KyJ+l3tfJqP61OzVL4vGXJ73POnBtCRrQ6roiF56aj7iMX6
 8isyO/026ZiBGczj05d9iBoyAcZbeqkTbhd+9PtsFQk4VRwsJqNMg2/68E4zzrGoat4xXVP4Fzd
 kYK6XM6JBadE/PiVVRXJ4qM3jjeEuuBzBQk2hQryJSUe9y9T0PMwhaEtTxIsX2VV/jvKwE/oJyd
 GNKniDl1OBh25JTNxdAAgTFLXeV/qy2eyHcD1nE6/ytT9xD3w2Yq0Bb9TSj0soE7pgqQ3ayTaZA
 Kkci3fiAbzjUwqX2ggNx0HtX4ZHlk4ntTK9IlFgNQMFW8Yg78fCYW2ripLJy7vTY4NzLeO23Y7L
 qdGTCM8L13QuRsF2HrnUPigSkiF3zryWDTIHmMNxgmlLM3lQvDY7j7i8K7BvEbdNeNE/wJz2eky
 zdlmSoAUORytfybYBDqu7ZPi0LXKwuX2GcHZEXvAaEHJrSzSoRJmIc0biDmgxC1MMAUcizkJL+0
 3aIbNcHLb9ft8iozD3wK8I+WEGQO9BpBZZAHuA2x4QaE35lW6zpydwPuKCv1/6
X-Received: by 2002:a05:600c:4f4e:b0:4bd:c1f8:d00 with SMTP id
 5b1f17b1804b1-4bdcf8bcae4mr109222545e9.26.1798040660189; 
 Wed, 23 Dec 2026 07:44:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e934bsm369790155e9.3.2026.12.23.07.44.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:44:19 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 15:44:19 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
X-Gerrit-Change-Number: 2472
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2472?usp=email>
X-Gerrit-Commit: 6786b2dd759ca5ff073ba8d2c277df30f32df9bc
In-Reply-To: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
References: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDM0MjEwMDAwLkkzZDY2ODI0NmM5MDhkM2ZhYzY0NWRhM2JhM2E2OWQ1YzYxMmExZWE0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <49f031da7f4ad9eb32d2931caa3186436499a04c-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgOVu-000000002ms-3xrt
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
Content-Type: multipart/mixed; boundary="===============1719531443568216278=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1719531443568216278==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="0zVG0R6/e4g="; charset=UTF-8

--0zVG0R6/e4g=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, R=C4=83zv=
an Cojocaru=2E

Hello Gert Doering, R=C4=83zvan Cojocaru, 

I'd like you to=
 reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2472?usp=3Demail

to look at the new patch set (#4)=2E


Change su=
bject: Fix argv_printf parameters to correctly use unsigned for netbits
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Fix argv_printf =
parameters to correctly use unsigned for netbits

The new cppcheck correctl=
y triggers warnings on these parameters for
using %d instead of %u for unsi=
gned parameters=2E

Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
Si=
gned-off-by: Arne Schwabe <arne@rfc2549=2Eorg>
---
M src/openvpn/route=2Ec
=
1 file changed, 12 insertions(+), 12 deletions(-)


  git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/72/2472/4

diff --git a/src/ope=
nvpn/route=2Ec b/src/openvpn/route=2Ec
index 9836141=2E=2Ef77d55a 100644
--=
- a/src/openvpn/route=2Ec
+++ b/src/openvpn/route=2Ec
@@ -1856,7 +1856,7 @@=

      * use the GW addresses - it seems to still work for fe80:: addresses=
,
      * however this is done internally=2E  NUD maybe?)
      */
-    arg=
v_printf(&argv, "%s add -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits,=
 gateway);
+    argv_printf(&argv, "%s add -inet6 %s/%u %s", ROUTE_PATH, ne=
twork, r6->netbits, gateway);
 
     /* on tun (not tap), not "elsewhere"? =
-> metric 0 */
     if (tt->type =3D=3D DEV_TYPE_TUN && !r6->iface)
@@ -186=
8,7 +1868,7 @@
 
 #elif defined(TARGET_DARWIN)
 
-    argv_printf(&argv, "%=
s add -inet6 %s -prefixlen %d", ROUTE_PATH, network, r6->netbits);
+    arg=
v_printf(&argv, "%s add -inet6 %s -prefixlen %u", ROUTE_PATH, network, r6->=
netbits);
 
     if (gateway_needed)
     {
@@ -1883,26 +1883,26 @@
 
 #eli=
f defined(TARGET_OPENBSD)
 
-    argv_printf(&argv, "%s add -inet6 %s -pref=
ixlen %d %s", ROUTE_PATH, network, r6->netbits,
+    argv_printf(&argv, "%s=
 add -inet6 %s -prefixlen %u %s", ROUTE_PATH, network, r6->netbits,
       =
          gateway);
 
     status =3D route_exec(&argv, es, "ERROR: OpenBSD=
 route add -inet6 command failed");
 
 #elif defined(TARGET_NETBSD)
 
-    =
argv_printf(&argv, "%s add -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbi=
ts, gateway);
+    argv_printf(&argv, "%s add -inet6 %s/%u %s", ROUTE_PATH,=
 network, r6->netbits, gateway);
 
     status =3D route_exec(&argv, es, "E=
RROR: NetBSD route add -inet6 command failed");
 
 #elif defined(TARGET_AIX=
)
 
-    argv_printf(&argv, "%s add -inet6 %s/%d %s", ROUTE_PATH, network, =
r6->netbits, gateway);
+    argv_printf(&argv, "%s add -inet6 %s/%u %s", RO=
UTE_PATH, network, r6->netbits, gateway);
     status =3D route_exec(&argv,=
 es, "ERROR: AIX route add command failed");
 
 #elif defined(TARGET_HAIKU)=

 
     /* ex: route add /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixl=
en 64 */
-    argv_printf(&argv, "%s add %s inet6 %s gw %s prefixlen %d", R=
OUTE_PATH, r6->iface, network,
+    argv_printf(&argv, "%s add %s inet6 %s =
gw %s prefixlen %u", ROUTE_PATH, r6->iface, network,
                 gatew=
ay, r6->netbits);
     status =3D route_exec(&argv, es, "ERROR: Haiku inet6=
 route add command failed");
 
@@ -2163,13 +2163,13 @@
 
     /* example: r=
oute delete -inet6 2001:db8::/32 somegateway */
 
-    argv_printf(&argv, "=
%s delete -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);
+  =
  argv_printf(&argv, "%s delete -inet6 %s/%u %s", ROUTE_PATH, network, r6->=
netbits, gateway);
 
     route_exec(&argv, es, "ERROR: Solaris route delet=
e -inet6 command failed");
 
 #elif defined(TARGET_DARWIN)
 
-    argv_prin=
tf(&argv, "%s delete -inet6 %s -prefixlen %d", ROUTE_PATH, network, r6->net=
bits);
+    argv_printf(&argv, "%s delete -inet6 %s -prefixlen %u", ROUTE_P=
ATH, network, r6->netbits);
 
     if (gateway_needed)
     {
@@ -2184,20 +=
2184,20 @@
 
 #elif defined(TARGET_OPENBSD)
 
-    argv_printf(&argv, "%s d=
elete -inet6 %s -prefixlen %d %s", ROUTE_PATH, network, r6->netbits,
+    a=
rgv_printf(&argv, "%s delete -inet6 %s -prefixlen %u %s", ROUTE_PATH, netwo=
rk, r6->netbits,
                 gateway);
 
     route_exec(&argv, es, "E=
RROR: OpenBSD route delete -inet6 command failed");
 
 #elif defined(TARGET=
_NETBSD)
 
-    argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_PATH,=
 network, r6->netbits, gateway);
+    argv_printf(&argv, "%s delete -inet6 =
%s/%u %s", ROUTE_PATH, network, r6->netbits, gateway);
 
     route_exec(&a=
rgv, es, "ERROR: NetBSD route delete -inet6 command failed");
 
 #elif defi=
ned(TARGET_AIX)
 
-    argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUT=
E_PATH, network, r6->netbits, gateway);
+    argv_printf(&argv, "%s delete =
-inet6 %s/%u %s", ROUTE_PATH, network, r6->netbits, gateway);
     route_ex=
ec(&argv, es, "ERROR: AIX route delete command failed");
 
 #elif defined(T=
ARGET_ANDROID)
@@ -2210,7 +2210,7 @@
 #elif defined(TARGET_HAIKU)
 
     /*=
 ex: route delete /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 *=
/
-    argv_printf(&argv, "%s delete %s inet6 %s gw %s prefixlen %d", ROUTE=
_PATH, r6->iface, network,
+    argv_printf(&argv, "%s delete %s inet6 %s g=
w %s prefixlen %u", ROUTE_PATH, r6->iface, network,
                 gatewa=
y, r6->netbits);
     route_exec(&argv, es, "ERROR: Haiku inet6 route delet=
e command failed");
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2472?usp=3Demail
To unsubscribe, or for help writing mail filters=
, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Message=
Type: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
Gerrit-Change-Number: 2472=

Gerrit-PatchSet: 4
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openv=
pn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru =
<razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>

--0zVG0R6/e4g=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru=2E <=
/p>
<p>Arne Schwabe <strong>uploaded patch set #4</strong> to this change=
=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3D=
email">View Change</a></p><pre class=3D"blocks" style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;">Fix argv_printf parameters to corre=
ctly use unsigned for netbits<br><br>The new cppcheck correctly triggers wa=
rnings on these parameters for<br>using %d instead of %u for unsigned param=
eters=2E<br><br>Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4<br>Sig=
ned-off-by: Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;<br>---<br>M src/openvpn=
/route=2Ec<br>1 file changed, 12 insertions(+), 12 deletions(-)<br><br></pr=
e><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/ch=
anges/72/2472/4</pre><pre style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;"><span>diff --git a/src/openvpn/route=2Ec b/src/openvpn/ro=
ute=2Ec</span><br><span>index 9836141=2E=2Ef77d55a 100644</span><br><span>-=
-- a/src/openvpn/route=2Ec</span><br><span>+++ b/src/openvpn/route=2Ec</spa=
n><br><span>@@ -1856,7 +1856,7 @@</span><br><span>      * use the GW addres=
ses - it seems to still work for fe80:: addresses,</span><br><span>      * =
however this is done internally=2E  NUD maybe?)</span><br><span>      */</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;arg=
v, &quot;%s add -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits,=
 gateway);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_=
printf(&amp;argv, &quot;%s add -inet6 %s/%u %s&quot;, ROUTE_PATH, network, =
r6-&gt;netbits, gateway);</span><br><span> </span><br><span>     /* on tun =
(not tap), not &quot;elsewhere&quot;? -&gt; metric 0 */</span><br><span>   =
  if (tt-&gt;type =3D=3D DEV_TYPE_TUN &amp;&amp; !r6-&gt;iface)</span><br><=
span>@@ -1868,7 +1868,7 @@</span><br><span> </span><br><span> #elif defined=
(TARGET_DARWIN)</span><br><span> </span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    argv_printf(&amp;argv, &quot;%s add -inet6 %s -prefixlen %d=
&quot;, ROUTE_PATH, network, r6-&gt;netbits);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s add -inet6 %s=
 -prefixlen %u&quot;, ROUTE_PATH, network, r6-&gt;netbits);</span><br><span=
> </span><br><span>     if (gateway_needed)</span><br><span>     {</span><b=
r><span>@@ -1883,26 +1883,26 @@</span><br><span> </span><br><span> #elif de=
fined(TARGET_OPENBSD)</span><br><span> </span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s add -inet6 %s -prefix=
len %d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s add -=
inet6 %s -prefixlen %u %s&quot;, ROUTE_PATH, network, r6-&gt;netbits,</span=
><br><span>                 gateway);</span><br><span> </span><br><span>   =
  status =3D route_exec(&amp;argv, es, &quot;ERROR: OpenBSD route add -inet=
6 command failed&quot;);</span><br><span> </span><br><span> #elif defined(T=
ARGET_NETBSD)</span><br><span> </span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    argv_printf(&amp;argv, &quot;%s add -inet6 %s/%d %s&quot;, RO=
UTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s add -inet6 %s/=
%u %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span=
> </span><br><span>     status =3D route_exec(&amp;argv, es, &quot;ERROR: N=
etBSD route add -inet6 command failed&quot;);</span><br><span> </span><br><=
span> #elif defined(TARGET_AIX)</span><br><span> </span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s add -inet6 =
%s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot=
;%s add -inet6 %s/%u %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway=
);</span><br><span>     status =3D route_exec(&amp;argv, es, &quot;ERROR: A=
IX route add command failed&quot;);</span><br><span> </span><br><span> #eli=
f defined(TARGET_HAIKU)</span><br><span> </span><br><span>     /* ex: route=
 add /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;=
%s add %s inet6 %s gw %s prefixlen %d&quot;, ROUTE_PATH, r6-&gt;iface, netw=
ork,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_printf=
(&amp;argv, &quot;%s add %s inet6 %s gw %s prefixlen %u&quot;, ROUTE_PATH, =
r6-&gt;iface, network,</span><br><span>                 gateway, r6-&gt;net=
bits);</span><br><span>     status =3D route_exec(&amp;argv, es, &quot;ERRO=
R: Haiku inet6 route add command failed&quot;);</span><br><span> </span><br=
><span>@@ -2163,13 +2163,13 @@</span><br><span> </span><br><span>     /* ex=
ample: route delete -inet6 2001:db8::/32 somegateway */</span><br><span> </=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;ar=
gv, &quot;%s delete -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;netb=
its, gateway);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
rgv_printf(&amp;argv, &quot;%s delete -inet6 %s/%u %s&quot;, ROUTE_PATH, ne=
twork, r6-&gt;netbits, gateway);</span><br><span> </span><br><span>     rou=
te_exec(&amp;argv, es, &quot;ERROR: Solaris route delete -inet6 command fai=
led&quot;);</span><br><span> </span><br><span> #elif defined(TARGET_DARWIN)=
</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 argv_printf(&amp;argv, &quot;%s delete -inet6 %s -prefixlen %d&quot;, ROUT=
E_PATH, network, r6-&gt;netbits);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    argv_printf(&amp;argv, &quot;%s delete -inet6 %s -prefixl=
en %u&quot;, ROUTE_PATH, network, r6-&gt;netbits);</span><br><span> </span>=
<br><span>     if (gateway_needed)</span><br><span>     {</span><br><span>@=
@ -2184,20 +2184,20 @@</span><br><span> </span><br><span> #elif defined(TAR=
GET_OPENBSD)</span><br><span> </span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    argv_printf(&amp;argv, &quot;%s delete -inet6 %s -prefixlen %d=
 %s&quot;, ROUTE_PATH, network, r6-&gt;netbits,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s delete -ine=
t6 %s -prefixlen %u %s&quot;, ROUTE_PATH, network, r6-&gt;netbits,</span><b=
r><span>                 gateway);</span><br><span> </span><br><span>     r=
oute_exec(&amp;argv, es, &quot;ERROR: OpenBSD route delete -inet6 command f=
ailed&quot;);</span><br><span> </span><br><span> #elif defined(TARGET_NETBS=
D)</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   argv_printf(&amp;argv, &quot;%s delete -inet6 %s/%d %s&quot;, ROUTE_PATH=
, network, r6-&gt;netbits, gateway);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s delete -inet6 %s/%u %s=
&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span> </s=
pan><br><span>     route_exec(&amp;argv, es, &quot;ERROR: NetBSD route dele=
te -inet6 command failed&quot;);</span><br><span> </span><br><span> #elif d=
efined(TARGET_AIX)</span><br><span> </span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s delete -inet6 %s/%d %s&q=
uot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s delet=
e -inet6 %s/%u %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</sp=
an><br><span>     route_exec(&amp;argv, es, &quot;ERROR: AIX route delete c=
ommand failed&quot;);</span><br><span> </span><br><span> #elif defined(TARG=
ET_ANDROID)</span><br><span>@@ -2210,7 +2210,7 @@</span><br><span> #elif de=
fined(TARGET_HAIKU)</span><br><span> </span><br><span>     /* ex: route del=
ete /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%=
s delete %s inet6 %s gw %s prefixlen %d&quot;, ROUTE_PATH, r6-&gt;iface, ne=
twork,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_prin=
tf(&amp;argv, &quot;%s delete %s inet6 %s gw %s prefixlen %u&quot;, ROUTE_P=
ATH, r6-&gt;iface, network,</span><br><span>                 gateway, r6-&g=
t;netbits);</span><br><span>     route_exec(&amp;argv, es, &quot;ERROR: Hai=
ku inet6 route delete command failed&quot;);</span><br></pre><p>To view, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail"=
>change 2472</a>=2E To unsubscribe, or for help writing mail filters, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</=
a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div =
itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><=
link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
72?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></d=
iv>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<d=
iv style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"dis=
play:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerri=
t-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4 </div>
<div style=3D=
"display:none"> Gerrit-Change-Number: 2472 </div>
<div style=3D"display:non=
e"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openv=
pn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailb=
ox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</b=
ody></html>
--0zVG0R6/e4g=--


--===============1719531443568216278==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1719531443568216278==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1719531443568216278==--

