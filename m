Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF81606A333
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hmu28KyL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fRdQjyjY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IpErc3vO;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fJruDnsY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qwWz/Q+8JOlrWGhDCc5lJnd/+kig49WI294BHpFgn/k=; b=hmu28KyL7UXvryDIsJX6QipPRb
	TxiCdKZH12X33mpiCoywc8Vm3y+5WINUqCDQntjMU9Dmahl2amnegC6v8RCcZ/pPegOLtTdSHa9Ji
	UH+Uz9iNyNaJp7eYT725vHnau1VutD25d7PggYdFRj3HAPRUa1xe0deuFx0to8u/H9Gc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYOxR-000000001ZF-3DnT;
	Tue, 01 Dec 2026 14:35:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYOxQ-000000001Z9-06Ga
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:35:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kUWUV9jr3gn0Y9nTyYxLuDciFwDd4GyJjaxZnd+xmSQ=; b=fRdQjyjYCLW9W5ax9zuGp0CaM1
 3Tk6O/fLA8FDDkDppuTKu31HT5gB8L0nCIk8CYdWH0C7tgYbNCjHKVqrZJHWm2++6OGMOreSh2KNi
 85blM5jM3xu/HNm+ixZEEVNb1pPXDMHLTjz0c41/wjLbj/f4XQ9QhiLgUpr1CdBP+D2M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kUWUV9jr3gn0Y9nTyYxLuDciFwDd4GyJjaxZnd+xmSQ=; b=IpErc3vOf4GB1ghWEVxT7NKHIL
 fRwMLM57BdzY3H5yS8EhuUPW0h61goufPhGl9qOsvfUUGt3S/PzlK57B117zGYxnn1D/ncrmXWW6D
 sgMXj3TlY2ARDv6Xghr+1ATZU1mhOVCA1WBBBMzNukE8nQVzkX5Idq5maZ0G88pMetSI=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYOxM-000000005Mu-0kji for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:35:47 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so92433695e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 06:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796135737; x=1796740537; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kUWUV9jr3gn0Y9nTyYxLuDciFwDd4GyJjaxZnd+xmSQ=;
 b=fJruDnsYZZRJjVNeUR1sJjy5k0VSIN/po1VjIVNRXbKRyGAO6Mg0vcDtGU6avXWpLi
 Vc1Gu5XtQ18EG5a4Y1W0DJ81728HM+0Dw6sjy13tUIR/pPuK9FLEwfLK2EWIw6CAn0Ow
 /QJEW6sUUL1J/FQVSD+QU7nTuQTd9VoQ9hSgb6u5B7jE5qs5SGGFJnttZCfuLnMQD3CW
 qGmRErdfd+GVDbnZi3cZ3Lliyc+dXWlDj/MqdurZ9KVjmMfkuLv1soZvcYJjCfllFycw
 PLLnU/FCATSIXXsPqQVWe5uj0z8zyMKFsA6hFfGQKA5InueVXYfiIdaA+1VgjMeprW3X
 pYbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135737; x=1796740537;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=kUWUV9jr3gn0Y9nTyYxLuDciFwDd4GyJjaxZnd+xmSQ=;
 b=2rXPJ2mzgQy1BUdxiirJefbmRJcE2CmE2vmgu7+YE/hsv3DPT7kcRHWUiejjJ8Sgu4
 sdxLtndl7pWV9qnmgsKzBAaelhNQtCDLXKw9svTSTDMQUZBrRjmTytMSHoOz6IIHTMuX
 YDWz/V1bs8G9F3+fgqf7MIHIG6fiz0P80haWIIog++92wmtNzoo+J6AIDnK8cbiKzw8B
 O26n7LOSrnkEXSZTVBGx8qVWHYo67CtWK8pOgXrffqr3LqP4IdlRziyV+6ZEj8HV0e0O
 ttNAd6xKpDSVVLpe3CgKYbJrrkWOwWq96PtMlq0KiqjGP/OgpweJNI1mDlRk3j7+Lozz
 vx2g==
X-Gm-Message-State: APuU4Z8vQfWLg012GED2iqVWJtI6PzNMtTJ4bFj0xzYjGyFIkbAdzJaZ
 60upW/WL+rHuEV9rHpu9E1SrrGHVRK19j74mnWedgHcjTigPnQKo193NEWsUOG5zrr3+lhhGNG5
 7M9r0X6l7UBahwqQAvTlR146W2Mt9lVymT4BYMX4L4LdQ/gG9JSgYQouDb9t9w8MydBVV
X-Gm-Gg: AZFdTZcUXR+V0jkQoSKn6b1HVdJTN5YY5S1BqiO2O4wojQPoJcu6+/y1vpTfnT/k8BC
 Rzl16woVoWC0mwEd92o50MShUB/HEeOVJp0eTVI/+AlSGJwZisluqrEgeEnN32OdFcg4u3uaVZX
 RrSoKkpCie89v0ZhKiB3CuP5GkDpnSu+eMJjuRmEGO4M24OexWeEPDt5l8Wk2h8LAqAYDgQPIlp
 K0HPaE0YV+JHMS0RlYoZkAUj88Sp59T9SvE8qmTDrpxWzlQQ5TfX5VEc2tiQ3vKUuD8v0kal+uu
 D2iq6Z2d2vU9GZTKHSYNGxWAaChLojiX/FFiHWrYuPJib1DWlq10g3zt6kWRDSEVuZ2pNY6HCRp
 2ZGJUv28Ymo8YkPreGtavE9acNZPaJ8CACO7O7Dfdq79BXccQn2iNraZ2qKcjYlG9d6/BN2RGfA
 FAPI3z03w29H5SJJdIiS9s2sANXi85VfoFVf/o/0lI5EZx+267i6cImc4600LY+dfe0aUIzQdQ9
 BkD+c7W2zwv41l01iLIe6xDkwFd2J2Y2KtnAgX/9+8HYTmtehpNLde4A34XlPwB23D2EWiGBQze
 eDfUFdENjnW/+l2P0ItXpb5QgpvriKaTOpg0DAmxjhxX/66CoE3jzWYObBxlr28GCkBVK/LigMT
 Fqlust15WDRl/BewAnPmAcbElYb96ZBplLyCYktHr6ik//ZlnewSwDxCwd7ocHXEhNT6ftKeWb0
 lYO1wdAS+SCGRVdA==
X-Received: by 2002:a05:600c:8210:b0:4a1:dbdf:17a8 with SMTP id
 5b1f17b1804b1-4bb887e25e8mr721708095e9.2.1796135737265; 
 Tue, 01 Dec 2026 06:35:37 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853c9170sm1071458345e9.14.2026.12.01.06.35.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:35:36 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 14:35:35 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I86381c949009cf6195255509bd3a9130cfe715ba
X-Gerrit-Change-Number: 2378
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2378?usp=email>
X-Gerrit-Commit: 51040daa9eb0a351ea0bb9f933cd319365674ae2
In-Reply-To: <gerrit.1796058651000.I86381c949009cf6195255509bd3a9130cfe715ba@gerrit.openvpn.net>
References: <gerrit.1796058651000.I86381c949009cf6195255509bd3a9130cfe715ba@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkk4NjM4MWM5NDkwMDljZjYxOTUyNTU1MDliZDNhOTEzMGNmZTcxNWJhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <95600dbf1bbf3b36750b40621b5b6b7aec7749aa-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYOxM-000000005Mu-0kji
Subject: [Openvpn-devel] [S] Change in openvpn[master]: vlan: Avoid sign
 conversion warnings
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0094938527447077129=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0094938527447077129==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="MIG2RKgY0lY="; charset=UTF-8

--MIG2RKgY0lY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
378?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: vlan: Avoid sign con=
version warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

vlan: Avoid sign conversion warnings

Since vid is limited by OPENVPN_=
8021Q_MASK_VID these
casts are always safe=2E They are required since we
us=
e -1 for error reporting=2E

Change-Id: I86381c949009cf6195255509bd3a9130cf=
e715ba
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by:=
 Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2378
Message-Id: <20261130173652=2E30889-1-gert@greeni=
e=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Es=
ourceforge=2Enet/msg42271=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
---
M src/openvpn/vlan=2Ec
1 file changed, 3 insertions(+), 12=
 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/=
changes/78/2378/2

diff --git a/src/openvpn/vlan=2Ec b/src/openvpn/vlan=2Ec=

index d44dac1=2E=2E02a9bbe 100644
--- a/src/openvpn/vlan=2Ec
+++ b/src/ope=
nvpn/vlan=2Ec
@@ -56,11 +56,6 @@
         (hdr->pcp_cfi_vid & ~OPENVPN_8021=
Q_MASK_VID) | (htons(vid) & OPENVPN_8021Q_MASK_VID);
 }
 
-#if defined(__GN=
UC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagn=
ostic ignored "-Wsign-conversion"
-#endif
-
 /*
  * vlan_decapsulate - remo=
ve 802=2E1q header and return VID
  *
@@ -110,7 +105,7 @@
         msg(D_VL=
AN_DEBUG, "assuming pvid for frame without vlan-tag, pvid: %u (proto/len 0x=
%04x)",
             c->options=2Evlan_pvid, ntohs(ethhdr->proto));
 
-    =
    return c->options=2Evlan_pvid;
+        return (int16_t)c->options=2Evl=
an_pvid;
     }
 
     /* tagged frame */
@@ -145,7 +140,7 @@
             =
if (vid =3D=3D 0)
             {
                 /* return the global VID =
for priority-tagged frames */
-                return c->options=2Evlan_pvi=
d;
+                return (int16_t)c->options=2Evlan_pvid;
             }
=
 
             /* here we have a proper VLAN tagged frame: perform decapsul=
ation
@@ -167,7 +162,7 @@
             /* restore the inner protocol value =
*/
             ethhdr->proto =3D proto;
 
-            return vid;
+      =
      return (int16_t)vid;
     }
 
 drop:
@@ -175,10 +170,6 @@
     return=
 -1;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnos=
tic pop
-#endif
-
 /*
  * vlan_encapsulate - add 802=2E1q header and set th=
e context related VID
  *

-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2378?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-=
Change-Id: I86381c949009cf6195255509bd3a9130cfe715ba
Gerrit-Change-Number: =
2378
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>

--MIG2RKgY0lY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2378?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">vlan: Avoid sign conversion warnings<br><br>Since vid is limited by OPE=
NVPN_8021Q_MASK_VID these<br>casts are always safe=2E They are required sin=
ce we<br>use -1 for error reporting=2E<br><br>Change-Id: I86381c949009cf619=
5255509bd3a9130cfe715ba<br>Signed-off-by: Frank Lichtenheld &lt;frank@licht=
enheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2378<br>Message-=
Id: &lt;20261130173652=2E30889-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https:=
//www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42271=
=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>-=
--<br>M src/openvpn/vlan=2Ec<br>1 file changed, 3 insertions(+), 12 deletio=
ns(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:2941=
8/openvpn refs/changes/78/2378/2</pre><pre style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/vlan=2Ec =
b/src/openvpn/vlan=2Ec</span><br><span>index d44dac1=2E=2E02a9bbe 100644</s=
pan><br><span>--- a/src/openvpn/vlan=2Ec</span><br><span>+++ b/src/openvpn/=
vlan=2Ec</span><br><span>@@ -56,11 +56,6 @@</span><br><span>         (hdr-&=
gt;pcp_cfi_vid &amp; ~OPENVPN_8021Q_MASK_VID) | (htons(vid) &amp; OPENVPN_8=
021Q_MASK_VID);</span><br><span> }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnosti=
c push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC dia=
gnostic ignored &quot;-Wsign-conversion&quot;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-</span><br><span> /*</span><br><span>  * vlan_decapsulate - remove=
 802=2E1q header and return VID</span><br><span>  *</span><br><span>@@ -110=
,7 +105,7 @@</span><br><span>         msg(D_VLAN_DEBUG, &quot;assuming pvid=
 for frame without vlan-tag, pvid: %u (proto/len 0x%04x)&quot;,</span><br><=
span>             c-&gt;options=2Evlan_pvid, ntohs(ethhdr-&gt;proto));</spa=
n><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
return c-&gt;options=2Evlan_pvid;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        return (int16_t)c-&gt;options=2Evlan_pvid;</span><br>=
<span>     }</span><br><span> </span><br><span>     /* tagged frame */</spa=
n><br><span>@@ -145,7 +140,7 @@</span><br><span>             if (vid =3D=3D=
 0)</span><br><span>             {</span><br><span>                 /* retu=
rn the global VID for priority-tagged frames */</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                return c-&gt;options=2Evlan_pvid;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                ret=
urn (int16_t)c-&gt;options=2Evlan_pvid;</span><br><span>             }</spa=
n><br><span> </span><br><span>             /* here we have a proper VLAN ta=
gged frame: perform decapsulation</span><br><span>@@ -167,7 +162,7 @@</span=
><br><span>             /* restore the inner protocol value */</span><br><s=
pan>             ethhdr-&gt;proto =3D proto;</span><br><span> </span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-            return vid;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            return (int16_t)vi=
d;</span><br><span>     }</span><br><span> </span><br><span> drop:</span><b=
r><span>@@ -175,10 +170,6 @@</span><br><span>     return -1;</span><br><spa=
n> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-#if defined(__GNUC__) || defined(__clang__)</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-</span><br><span> /*</span><br><span>  * vlan_encapsulate - ad=
d 802=2E1q header and set the context related VID</span><br><span>  *</span=
><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2378?usp=3Demail">change 2378</a>=2E To unsubscribe, or for help wr=
iting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2378?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I86381c949009cf6195255509bd3a9130cf=
e715ba </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2378 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>

</body></html>
--MIG2RKgY0lY=--


--===============0094938527447077129==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0094938527447077129==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0094938527447077129==--

