Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF70B606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Nmm36jLF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XpPzoifj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KZGOt/M8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XnHcF/+k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nmhNlyP2hnrtMrWmk0CC03rtszGoLa3cjo7P/sdiJHY=; b=Nmm36jLFksyjR3p1c/GxOrD4Sx
	UBS9yDrOWKZVINOaXJmOMovxODEMFVuceZfo3Beq4/wou7r5WAg+QbHxkVbZicn/WheYHqeUH7fdV
	BA7w3dvS/BrV5b6NVQkcQJK+l3qF1FjnBfX6oNscV/7ggL8IUQbNu65ZWnLxvUm4q1vs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgOVu-000000004Tv-3ihY;
	Wed, 23 Dec 2026 15:44:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgOVh-000000004Tg-2ZFf
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 15:44:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=z762PqnaTtub4bNbxhO/x+m902fvWdeLF8tpHHKeBG0=; b=XpPzoifjUehCsltaBMh1HLHA4M
 sjI84nEY1sGSm4N9DzFj5OxHF16btnoYCj3ot4aGGiza6K9Z2pMkqVJa4CqT9aMGtDF+/UxVW8cre
 Q5RjCwjU205gTVeG1hbIHKofLfJqqxdNjRtJS845MjBZoCTd6v8UNWoEZjzzAtdudgvY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=z762PqnaTtub4bNbxhO/x+m902fvWdeLF8tpHHKeBG0=; b=KZGOt/M8dIGW6yC/TyiLiilzkk
 EKAfbyoS3qd51OE61YDMii73Sw5l3GmE7vwJKKEE3xB6wGoZ2nQo+zo1WMmCKQYfyqy2Wa3/+2UJn
 ruloNch8/thm1DGLruFxx2QaJE/q1P750jfH09V7AkJdry6CsyMSEwOF4nb3FwAM9GFc=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgOVg-000000002mX-2Ebb for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 15:44:13 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso19292795e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 07:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798040646; x=1798645446; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=z762PqnaTtub4bNbxhO/x+m902fvWdeLF8tpHHKeBG0=;
 b=XnHcF/+k7GWfET/3Vz6c4kM3UumP8lq7bB+wIof90p3zFoXLkN933Xcx59p8motCUk
 1ZlgC4nJMPiT10brHsGMzTR8LLVI7B6A4ogbBG+nItQO+udDcB0ZkAsrC44MG0GTdrWK
 fwaGwIvDlMq4B+dih+um4u9u4BByb68bzt7qNLnJpDFPHkKDOyra/THRjg9gnnKAMv5G
 XTkW1TrzjqEShkuSqyjfrbzhoMGoo6YjDiyh2dgvnzWOtD3X+QLGquzai/ry031PqVI5
 4odXRF43wUTRin1XQTPQMlDIqex/iiSG+Opj4R/2JPBU1oR4WnT8xSRxuGFnFZXIUg5r
 4jMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798040646; x=1798645446;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=z762PqnaTtub4bNbxhO/x+m902fvWdeLF8tpHHKeBG0=;
 b=OdqYLWmjSWhYSX6Kq5oxN8Ka856rSgI2mrPAFyiHn4ShZHNI+ur/C5RyuOoV7st7eg
 cWTa91ugizDWNFWdaguSXiFXEQadxu0MjJonWcHBb5yJnlziHP7F7VL9CiJOwaYuWZcb
 6lHpdDvK4976Ag25bqvfY2KGUYtwO3BDcPdhP9t6ZaBl/KxKyU1ic+pgm6l6Ld7nK/7w
 lYUC5e5kr9dzeJrWSPndLvBwfrvA0tm4fU3EuEtfqFjoBZ8bCMhmdC3RIxryhBS4CDOz
 QZU3R/fXjl4df2DSWXSD51JbBXydptExp+0k35fmY5Jl6O2/duexx02RacqB3yqLSnCn
 eg1Q==
X-Gm-Message-State: AB4q+uHsDhD+t2SXrH1AQ5airQWfStfhzM/d2Kqetz+PFIH1YtHGIlkf
 MlPpcCODXvHztG6JQSmM6DnyAsc4EtTJN/tOvAANeCKqbq2CBaZhT2BaDbzJfogepHpiRCD3tWZ
 Ht4CuWbelwHQBnFPEkBMpkGtllLszrs00CjZrYtJOhDFMFx8GBiX0GTKUZnAiEuoRnaV2
X-Gm-Gg: AZFdTZeSumSysq7yhOoXXNj+KUSW4lENVk1QbZgvzsZivpLN76j3xcf84ofOSPqwuxq
 jBxgfiCpBDMoTZ8XXPb6eo1nDi6+BlOBN12Bj40uDdKjx5XQZ9W3gjSldw1WfwC0ANqPU7h831z
 UqLnd6ryUCiSUcOk+1Jns2k18Xuh1m/LSBy44fDfdxNS7tC8dc3qz01URCHeHug4QspSy8AXSEB
 OEDBLUTGHSR6W9t6y8MAgCYws/wRZu7EwXQAHPLnYnjxJsPe6T7D3Bypp3XDGixb89ZffulbPIX
 msIcwKBXtdFJgXO0BgRNht9km63hGQ26BjnRgbv84P0IWogn9HXFET68bsSVEC1B/7faoxUDWeb
 3XaKo2by+dRCfEEF+Z6wyUuPScgKK35kahyA2az+v6vPWCg82h8Jv9DDp9EYGQVhEpdjUO5mvi5
 6cSnYh5V96MV5vATu4S8j7tfqxxSIwmkDk2pOjj3nMAOTWBd/wFug9x6raf8jlaj/XrzWuJ+P6z
 kXJ/t4+OT+rQi27GmmBYvt9qpTLiaq4w1z2YdRZZ5t3dycCt4S5iDWq9d4VhXxWLxjR8W7PRbZO
 Hyxc5qdS4n+bF2vLsPaZX+aVfLGIg1vTxYOJ8pGhUGN19HPFiXST8zgS8uTu/AKTAHxrp3vkE2g
 4EuPE30ra9qy+9Khhqg7PQsJN9d9xWrLcgBwLHTf4woPUu8lxYZ5LAM6cDdxpGfPQZxxrgcvlax
 utN/GSfEkKGLhy0G1LI2gk0g9mWhmM1mfbZeNeV+0=
X-Received: by 2002:a05:600d:6507:10b0:4bd:b035:9cc4 with SMTP id
 5b1f17b1804b1-4bdcf85c89amr75364335e9.1.1798040645848; 
 Wed, 23 Dec 2026 07:44:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d3a5f4sm318403425e9.15.2026.12.23.07.44.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:44:05 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 15:44:04 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
X-Gerrit-Change-Number: 2472
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2472?usp=email>
X-Gerrit-Commit: 38a3428f001dd39a7b2d1765f0db45e18eec3d81
In-Reply-To: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
References: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDM0MjEwMDAwLkkzZDY2ODI0NmM5MDhkM2ZhYzY0NWRhM2JhM2E2OWQ1YzYxMmExZWE0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bab34093cee9a2262a061d2f9234f73ca595e969-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgOVg-000000002mX-2Ebb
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
Content-Type: multipart/mixed; boundary="===============8404958882367576331=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8404958882367576331==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="QsJnBP/kpYk="; charset=UTF-8

--QsJnBP/kpYk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, R=C4=83zv=
an Cojocaru=2E

Hello Gert Doering, R=C4=83zvan Cojocaru, 

I'd like you to=
 reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2472?usp=3Demail

to look at the new patch set (#3)=2E

The follow=
ing approvals got outdated and were removed:
Code-Review+1 by R=C4=83zvan C=
ojocaru


Change subject: Fix argv_printf parameters to correctly use unsig=
ned for netbits
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

Fix argv_printf parameters to correctly use unsigned for netbits

The =
new cppcheck correctly triggers warnings on these parameters for
using %d i=
nstead of %u for unsigned parameters=2E

Change-Id: I3d668246c908d3fac645da=
3ba3a69d5c612a1ea4
Signed-off-by: Arne Schwabe <arne@rfc2549=2Eorg>
---
M s=
rc/openvpn/route=2Ec
1 file changed, 11 insertions(+), 11 deletions(-)


  =
git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/72/2472/3
=

diff --git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec
index 9836141=
=2E=2E501f45d 100644
--- a/src/openvpn/route=2Ec
+++ b/src/openvpn/route=2E=
c
@@ -1856,7 +1856,7 @@
      * use the GW addresses - it seems to still wo=
rk for fe80:: addresses,
      * however this is done internally=2E  NUD ma=
ybe?)
      */
-    argv_printf(&argv, "%s add -inet6 %s/%d %s", ROUTE_PATH=
, network, r6->netbits, gateway);
+    argv_printf(&argv, "%s add -inet6 %s=
/%u %s", ROUTE_PATH, network, r6->netbits, gateway);
 
     /* on tun (not =
tap), not "elsewhere"? -> metric 0 */
     if (tt->type =3D=3D DEV_TYPE_TUN=
 && !r6->iface)
@@ -1868,7 +1868,7 @@
 
 #elif defined(TARGET_DARWIN)
 
-  =
  argv_printf(&argv, "%s add -inet6 %s -prefixlen %d", ROUTE_PATH, network,=
 r6->netbits);
+    argv_printf(&argv, "%s add -inet6 %s -prefixlen %u", RO=
UTE_PATH, network, r6->netbits);
 
     if (gateway_needed)
     {
@@ -1883=
,20 +1883,20 @@
 
 #elif defined(TARGET_OPENBSD)
 
-    argv_printf(&argv, =
"%s add -inet6 %s -prefixlen %d %s", ROUTE_PATH, network, r6->netbits,
+   =
 argv_printf(&argv, "%s add -inet6 %s -prefixlen %u %s", ROUTE_PATH, networ=
k, r6->netbits,
                 gateway);
 
     status =3D route_exec(&ar=
gv, es, "ERROR: OpenBSD route add -inet6 command failed");
 
 #elif defined=
(TARGET_NETBSD)
 
-    argv_printf(&argv, "%s add -inet6 %s/%d %s", ROUTE_P=
ATH, network, r6->netbits, gateway);
+    argv_printf(&argv, "%s add -inet6=
 %s/%u %s", ROUTE_PATH, network, r6->netbits, gateway);
 
     status =3D r=
oute_exec(&argv, es, "ERROR: NetBSD route add -inet6 command failed");
 
 #=
elif defined(TARGET_AIX)
 
-    argv_printf(&argv, "%s add -inet6 %s/%d %s"=
, ROUTE_PATH, network, r6->netbits, gateway);
+    argv_printf(&argv, "%s a=
dd -inet6 %s/%u %s", ROUTE_PATH, network, r6->netbits, gateway);
     statu=
s =3D route_exec(&argv, es, "ERROR: AIX route add command failed");
 
 #eli=
f defined(TARGET_HAIKU)
@@ -2163,13 +2163,13 @@
 
     /* example: route de=
lete -inet6 2001:db8::/32 somegateway */
 
-    argv_printf(&argv, "%s dele=
te -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);
+    argv_=
printf(&argv, "%s delete -inet6 %s/%u %s", ROUTE_PATH, network, r6->netbits=
, gateway);
 
     route_exec(&argv, es, "ERROR: Solaris route delete -inet=
6 command failed");
 
 #elif defined(TARGET_DARWIN)
 
-    argv_printf(&arg=
v, "%s delete -inet6 %s -prefixlen %d", ROUTE_PATH, network, r6->netbits);
=
+    argv_printf(&argv, "%s delete -inet6 %s -prefixlen %u", ROUTE_PATH, ne=
twork, r6->netbits);
 
     if (gateway_needed)
     {
@@ -2184,20 +2184,20=
 @@
 
 #elif defined(TARGET_OPENBSD)
 
-    argv_printf(&argv, "%s delete -=
inet6 %s -prefixlen %d %s", ROUTE_PATH, network, r6->netbits,
+    argv_pri=
ntf(&argv, "%s delete -inet6 %s -prefixlen %u %s", ROUTE_PATH, network, r6-=
>netbits,
                 gateway);
 
     route_exec(&argv, es, "ERROR: O=
penBSD route delete -inet6 command failed");
 
 #elif defined(TARGET_NETBSD=
)
 
-    argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_PATH, networ=
k, r6->netbits, gateway);
+    argv_printf(&argv, "%s delete -inet6 %s/%u %=
s", ROUTE_PATH, network, r6->netbits, gateway);
 
     route_exec(&argv, es=
, "ERROR: NetBSD route delete -inet6 command failed");
 
 #elif defined(TAR=
GET_AIX)
 
-    argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_PATH,=
 network, r6->netbits, gateway);
+    argv_printf(&argv, "%s delete -inet6 =
%s/%u %s", ROUTE_PATH, network, r6->netbits, gateway);
     route_exec(&arg=
v, es, "ERROR: AIX route delete command failed");
 
 #elif defined(TARGET_A=
NDROID)
@@ -2210,7 +2210,7 @@
 #elif defined(TARGET_HAIKU)
 
     /* ex: ro=
ute delete /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */
-    =
argv_printf(&argv, "%s delete %s inet6 %s gw %s prefixlen %d", ROUTE_PATH, =
r6->iface, network,
+    argv_printf(&argv, "%s delete %s inet6 %s gw %s pr=
efixlen %u", ROUTE_PATH, r6->iface, network,
                 gateway, r6->=
netbits);
     route_exec(&argv, es, "ERROR: Haiku inet6 route delete comma=
nd failed");
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2472?usp=3Demail
To unsubscribe, or for help writing mail filters, visit=
 https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: n=
ewpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: =
I3d668246c908d3fac645da3ba3a69d5c612a1ea4
Gerrit-Change-Number: 2472
Gerrit=
-PatchSet: 3
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit=
-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83z=
van Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-deve=
l@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvan=
c@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>

--QsJnBP/kpYk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru=2E <=
/p>
<p>Arne Schwabe <strong>uploaded patch set #3</strong> to this change=
=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3D=
email">View Change</a></p><p>The following approvals got outdated and were =
removed:
Code-Review+1 by R=C4=83zvan Cojocaru</p><pre class=3D"blocks" sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;">Fix argv_pr=
intf parameters to correctly use unsigned for netbits<br><br>The new cppche=
ck correctly triggers warnings on these parameters for<br>using %d instead =
of %u for unsigned parameters=2E<br><br>Change-Id: I3d668246c908d3fac645da3=
ba3a69d5c612a1ea4<br>Signed-off-by: Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;=
<br>---<br>M src/openvpn/route=2Ec<br>1 file changed, 11 insertions(+), 11 =
deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/72/2472/3</pre><pre style=3D"font-family: mon=
ospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/ro=
ute=2Ec b/src/openvpn/route=2Ec</span><br><span>index 9836141=2E=2E501f45d =
100644</span><br><span>--- a/src/openvpn/route=2Ec</span><br><span>+++ b/sr=
c/openvpn/route=2Ec</span><br><span>@@ -1856,7 +1856,7 @@</span><br><span> =
     * use the GW addresses - it seems to still work for fe80:: addresses,<=
/span><br><span>      * however this is done internally=2E  NUD maybe?)</sp=
an><br><span>      */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    argv_printf(&amp;argv, &quot;%s add -inet6 %s/%d %s&quot;, ROUTE_PATH, =
network, r6-&gt;netbits, gateway);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s add -inet6 %s/%u %s&quot=
;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span> </span><=
br><span>     /* on tun (not tap), not &quot;elsewhere&quot;? -&gt; metric =
0 */</span><br><span>     if (tt-&gt;type =3D=3D DEV_TYPE_TUN &amp;&amp; !r=
6-&gt;iface)</span><br><span>@@ -1868,7 +1868,7 @@</span><br><span> </span>=
<br><span> #elif defined(TARGET_DARWIN)</span><br><span> </span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s add=
 -inet6 %s -prefixlen %d&quot;, ROUTE_PATH, network, r6-&gt;netbits);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv=
, &quot;%s add -inet6 %s -prefixlen %u&quot;, ROUTE_PATH, network, r6-&gt;n=
etbits);</span><br><span> </span><br><span>     if (gateway_needed)</span><=
br><span>     {</span><br><span>@@ -1883,20 +1883,20 @@</span><br><span> </=
span><br><span> #elif defined(TARGET_OPENBSD)</span><br><span> </span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;=
%s add -inet6 %s -prefixlen %d %s&quot;, ROUTE_PATH, network, r6-&gt;netbit=
s,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&=
amp;argv, &quot;%s add -inet6 %s -prefixlen %u %s&quot;, ROUTE_PATH, networ=
k, r6-&gt;netbits,</span><br><span>                 gateway);</span><br><sp=
an> </span><br><span>     status =3D route_exec(&amp;argv, es, &quot;ERROR:=
 OpenBSD route add -inet6 command failed&quot;);</span><br><span> </span><b=
r><span> #elif defined(TARGET_NETBSD)</span><br><span> </span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s add -=
inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv,=
 &quot;%s add -inet6 %s/%u %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, g=
ateway);</span><br><span> </span><br><span>     status =3D route_exec(&amp;=
argv, es, &quot;ERROR: NetBSD route add -inet6 command failed&quot;);</span=
><br><span> </span><br><span> #elif defined(TARGET_AIX)</span><br><span> </=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;ar=
gv, &quot;%s add -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits=
, gateway);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv=
_printf(&amp;argv, &quot;%s add -inet6 %s/%u %s&quot;, ROUTE_PATH, network,=
 r6-&gt;netbits, gateway);</span><br><span>     status =3D route_exec(&amp;=
argv, es, &quot;ERROR: AIX route add command failed&quot;);</span><br><span=
> </span><br><span> #elif defined(TARGET_HAIKU)</span><br><span>@@ -2163,13=
 +2163,13 @@</span><br><span> </span><br><span>     /* example: route delet=
e -inet6 2001:db8::/32 somegateway */</span><br><span> </span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s delet=
e -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;ar=
gv, &quot;%s delete -inet6 %s/%u %s&quot;, ROUTE_PATH, network, r6-&gt;netb=
its, gateway);</span><br><span> </span><br><span>     route_exec(&amp;argv,=
 es, &quot;ERROR: Solaris route delete -inet6 command failed&quot;);</span>=
<br><span> </span><br><span> #elif defined(TARGET_DARWIN)</span><br><span> =
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&amp;=
argv, &quot;%s delete -inet6 %s -prefixlen %d&quot;, ROUTE_PATH, network, r=
6-&gt;netbits);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
argv_printf(&amp;argv, &quot;%s delete -inet6 %s -prefixlen %u&quot;, ROUTE=
_PATH, network, r6-&gt;netbits);</span><br><span> </span><br><span>     if =
(gateway_needed)</span><br><span>     {</span><br><span>@@ -2184,20 +2184,2=
0 @@</span><br><span> </span><br><span> #elif defined(TARGET_OPENBSD)</span=
><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_=
printf(&amp;argv, &quot;%s delete -inet6 %s -prefixlen %d %s&quot;, ROUTE_P=
ATH, network, r6-&gt;netbits,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    argv_printf(&amp;argv, &quot;%s delete -inet6 %s -prefixlen %=
u %s&quot;, ROUTE_PATH, network, r6-&gt;netbits,</span><br><span>          =
       gateway);</span><br><span> </span><br><span>     route_exec(&amp;arg=
v, es, &quot;ERROR: OpenBSD route delete -inet6 command failed&quot;);</spa=
n><br><span> </span><br><span> #elif defined(TARGET_NETBSD)</span><br><span=
> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    argv_printf(&am=
p;argv, &quot;%s delete -inet6 %s/%d %s&quot;, ROUTE_PATH, network, r6-&gt;=
netbits, gateway);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   argv_printf(&amp;argv, &quot;%s delete -inet6 %s/%u %s&quot;, ROUTE_PATH=
, network, r6-&gt;netbits, gateway);</span><br><span> </span><br><span>    =
 route_exec(&amp;argv, es, &quot;ERROR: NetBSD route delete -inet6 command =
failed&quot;);</span><br><span> </span><br><span> #elif defined(TARGET_AIX)=
</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 argv_printf(&amp;argv, &quot;%s delete -inet6 %s/%d %s&quot;, ROUTE_PATH, =
network, r6-&gt;netbits, gateway);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s delete -inet6 %s/%u %s&q=
uot;, ROUTE_PATH, network, r6-&gt;netbits, gateway);</span><br><span>     r=
oute_exec(&amp;argv, es, &quot;ERROR: AIX route delete command failed&quot;=
);</span><br><span> </span><br><span> #elif defined(TARGET_ANDROID)</span><=
br><span>@@ -2210,7 +2210,7 @@</span><br><span> #elif defined(TARGET_HAIKU)=
</span><br><span> </span><br><span>     /* ex: route delete /dev/net/ipro10=
00/0 inet6 :: gw beef::cafe prefixlen 64 */</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    argv_printf(&amp;argv, &quot;%s delete %s inet6 %=
s gw %s prefixlen %d&quot;, ROUTE_PATH, r6-&gt;iface, network,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot=
;%s delete %s inet6 %s gw %s prefixlen %u&quot;, ROUTE_PATH, r6-&gt;iface, =
network,</span><br><span>                 gateway, r6-&gt;netbits);</span><=
br><span>     route_exec(&amp;argv, es, &quot;ERROR: Haiku inet6 route dele=
te command failed&quot;);</span><br></pre><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">change 2472</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"displa=
y:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit=
-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I3d66=
8246c908d3fac645da3ba3a69d5c612a1ea4 </div>
<div style=3D"display:none"> Ge=
rrit-Change-Number: 2472 </div>
<div style=3D"display:none"> Gerrit-PatchSe=
t: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt;arn=
e-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg=
&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openv=
pn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> =
Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--QsJnBP/kpYk=--


--===============8404958882367576331==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8404958882367576331==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8404958882367576331==--

