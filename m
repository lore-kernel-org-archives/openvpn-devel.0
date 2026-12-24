Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96137606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 15:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aHgDPHBy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HspA/QP6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LiHSuCoy;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RgsGZxY2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ibliopoN5xlqzFytTHI/AQrrdm1y+DuupHaS2XngsCc=; b=aHgDPHBy7J0mS53JShw+etM2P3
	AMjLwJ9kYgh7E9w9PY58xgncS7yeL+xzQ+vGHBTM5AZHQ63pSVO315mi2+ieX0TNccj2JXOLVOuk8
	WxBp0Cc+UdOY6WGo9uRhqqzVCGoLWJjmd++rxxvSAr7HH6CU/8E6J4Sl8f/y3QGyPeFA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgl7G-00000000546-3vWy;
	Thu, 24 Dec 2026 15:52:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgl7F-00000000540-3fGJ
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 15:52:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UIzK8o4VIvXuQUSQe8qVsHAalk2/tCv81r3guwINv7E=; b=HspA/QP6l5Pp/1teToDffdzD+e
 qQXKTP2RWBUl1gWNQClD/vuveHdJZ6YvXWc75O67Q4o3ksrNQR50xpwx2aURoVdD4k1SqX33j6J5E
 hcuxxowm6C8eTVCf94UVn4ca6m8/QafvpH0y6mWtm41w+efqcasN7ApvfQHGK3HNKtmw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UIzK8o4VIvXuQUSQe8qVsHAalk2/tCv81r3guwINv7E=; b=LiHSuCoyq1//SmuC/xavAlx8Oo
 CQCHse7p+FGYLK1gku9w0Zvu+ZwNJ4JX84R5kFWyqN+nEeKszVqP+ajythncsr07B8twP3m+Kdvpo
 iIV9Mq1wVsslfrGqC9L7G1nE9p3TqFg7uuZih2EgN4/CqKr8WoHJvf0dS/8XW/iUaNOM=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgl7E-000000000gy-2hJo for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 15:52:29 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so1015072f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 07:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798127542; x=1798732342; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UIzK8o4VIvXuQUSQe8qVsHAalk2/tCv81r3guwINv7E=;
 b=RgsGZxY2Co/4NVg6j9jjOButO/WGTQRgnwKapOp3mjBc65+xk6bv3xTbvlBhKuasHD
 VWrDmOZd7d4Ou9Oud0B3OM5aCwp8EuovkNHKmgSAnaD1QyBXcpC4GEmWyzFq492yvuHS
 G94jqlzErg9HplMFXzQftWxPxGstwbWTYc4dkXO76KNfyjKt3MSrbTerXer5n6nkiJCl
 I/LpzqvY6cpghgyiH/WgsfcT0NmZqlLzDQKznyq6pEjVAq9fA03nT2lz8Z5raVs9i3DR
 56IU30UdaJf2MIq5R+aDwGN+8m65kUCnOwu4OR9YVidNpW0eH1KSt/MWsDmKxS3wpkDE
 DW9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798127542; x=1798732342;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=UIzK8o4VIvXuQUSQe8qVsHAalk2/tCv81r3guwINv7E=;
 b=MTvYZcrJxovhd4r/2QzlY7fmYW/+f4n9ZP3CiJnJTbLpqU4fjteoxz6NxJivH+rIaq
 nuywBbOVtdKD3wmTY4pAbo0uMp9WpDLJIxlCdXgTA7jGVrt4WoujeZ/VhyyZZLxYaOcw
 39E1ZLAZqvdm5vohD3gIwFUpIHe/4S9Ap2B2rtfzVmD9nyaunKVasApHLYHZHpYsHm2L
 jNPl3cC8wDD1lPrzKePYi/kqYTH8djms3K4/th5idwrt6Pg1w3Z81XHp89BZ/SZu5Gzl
 0vtbt4f5+1UPG/DCPXktqnFyeduTtoh/mQEy7npaegu1D71Jzr9lGJljhIPder4ioYiP
 WUsw==
X-Gm-Message-State: AB4q+uFi/j4TQCc0+eSuqFSEEhoIC0C1Hq+ZHwOTffQRKs/z3T4WonDg
 6EGtyVn18ki7BiH3+9wcNhDt6HaJ2vJ+NlbpiMj2YpEwGhM5fpVmPjxw01ionvLCvqg7wfYALzm
 Ya0YiCqi2aTe5j+E4yVQlncBcjqEz/eyA2isijW9gRVjeNwVw3Tcwirvd1IIrWQ0rQc9oyz4qHh
 UrPE1UDQ==
X-Gm-Gg: AZFdTZer1QVcQrtIVkwgu08XeyFiaH73rszCymoDoGdbg5ntyu5ccboiK+5jYTinwfF
 1kK46U6Io/ZP36gnfBzhZkecsu66KAPRCufRGuMHNSr05rSM0IxU/uC89/hlF2ocIWi71bG3zXe
 VG1XBUlq1gJVy4mq1PtNUYhrxoCquPEGeW0Smig29aOv5Bn0c0aiX82bRHpF+QSDdwDCE/VqGoZ
 DmkhM+3FgrKR1jU2XGiO0hK4l103S024CBFe+COgTj+DyLsE/9Rd5B5QUmQ92SA1Ai6PU4mWAS+
 1qPTIn6C5zk5ZYJzA1UAuvy4sJ/SgCMU3+w9S5789ohvrXWFlIIrPu4clcySE9QqG/dkb17s6/6
 x2sdUbsI1m8m+KCUdBTidOOuYewOyZJrqX2NjQtY3tX4QAgscYbuiykzvlYsHP1K2+I9DOfgK1Z
 R3cATz22HDOOBEJ3oleZ3kK2QYV3b3A9a9WgwVU3rlU65QUrVY8U/QwD/w5OI5TgmQDnu5cpuMh
 LiUpIATJSeC3QwKZFIUw2yOkIUjwTTYZY3B/K5GRE57NHiZp2Xu80wtLJeBtcx/3vYjhFNxLT2K
 ApsUYNlJaWpBH9w5iauI2KDO/MIR7WhggnrpWhBqUycbpDjiyk/jWgdHjYnnLF1hvfrWNXQnBfA
 2mNNxgknUUzP0LcxWiQRFnJjsCXO02UeNIlVXCXdcWVYzBVHZic7SoGKiZhIIf65GKZFN3VtYD4
 2eKplq1Q6FM3nyeevw63CdDLIVhggq2tEX0/Ziew==
X-Received: by 2002:a05:6000:4805:b0:4f1:348f:358b with SMTP id
 ffacd0b85a97d-4f1348f380dmr16406264f8f.29.1798127541634; 
 Thu, 24 Dec 2026 07:52:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef44748f1dsm35230346f8f.21.2026.12.24.07.52.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 07:52:21 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 24 Dec 2026 15:52:20 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44
X-Gerrit-Change-Number: 2192
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2192?usp=email>
X-Gerrit-Commit: d6641e809aea115dd4ac3af00b453276602f3107
In-Reply-To: <gerrit.1794832614000.Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44@gerrit.openvpn.net>
References: <gerrit.1794832614000.Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0ODMyNjE0MDAwLkljM2UxM2U0MTRiM2M2NGNkYWZiNTdkY2ZlOWQzOTYxNTlmOGY1ZjQ0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f73d082d9b77cde51340733463f3d53e3d3a1ae3-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgl7E-000000000gy-2hJo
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2727336343816519431=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2727336343816519431==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4ALMROLyqBc="; charset=UTF-8

--4ALMROLyqBc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#4) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2192?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Gert Doering


Change subject: socks: convert service po=
rt to host byte order
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

socks: convert service port to host byte order

getservbyname() =
returns s_port in network byte order, but the caller
splits the port as a h=
ost-order value=2E On little-endian hosts a remote
port given as a service =
name (e=2Eg=2E "https") was sent byte-swapped in the
SOCKS5 CONNECT request=
=2E

To test, connect with "--remote foobar https --socks-proxy <host> <por=
t>"
and check the port the SOCKS proxy is asked to connect to: 443 with the=

fix, 47873 (0xbb01) without it=2E

Also reported in Github: OpenVPN/openvp=
n#1211

Change-Id: Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44
Signed-off-by:=
 Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <gert@green=
ie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2192
=
Message-Id: <20261224124910=2E26523-1-gert@greenie=2Emuc=2Ede>
URL: https:/=
/lore=2Ekernel=2Eorg/openvpn-devel/20261224124910=2E26523-1-gert@greenie=2E=
muc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/op=
envpn/socks=2Ec
1 file changed, 1 insertion(+), 1 deletion(-)


  git pull =
ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/92/2192/4

diff --g=
it a/src/openvpn/socks=2Ec b/src/openvpn/socks=2Ec
index 36d397c=2E=2Ead79a=
dd 100644
--- a/src/openvpn/socks=2Ec
+++ b/src/openvpn/socks=2Ec
@@ -323,7=
 +323,7 @@
     const struct servent *service =3D getservbyname(servname, N=
ULL);
     if (service)
     {
-        return service->s_port;
+        re=
turn ntohs((uint16_t)service->s_port);
     }
 
     return 0;

-- 
To view=
, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2192?usp=3Demail
To unsu=
bscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic3e13e414b3c64cdafb57dcf=
e9d396159f8f5f44
Gerrit-Change-Number: 2192
Gerrit-PatchSet: 4
Gerrit-Owner=
: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>

--4ALMROLyqBc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #4</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2192?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Gert Doering</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">soc=
ks: convert service port to host byte order<br><br>getservbyname() returns =
s_port in network byte order, but the caller<br>splits the port as a host-o=
rder value=2E On little-endian hosts a remote<br>port given as a service na=
me (e=2Eg=2E &quot;https&quot;) was sent byte-swapped in the<br>SOCKS5 CONN=
ECT request=2E<br><br>To test, connect with &quot;--remote foobar https --s=
ocks-proxy &lt;host&gt; &lt;port&gt;&quot;<br>and check the port the SOCKS =
proxy is asked to connect to: 443 with the<br>fix, 47873 (0xbb01) without i=
t=2E<br><br>Also reported in Github: OpenVPN/openvpn#1211<br><br>Change-Id:=
 Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44<br>Signed-off-by: Razvan Cojocar=
u &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=
=2Emuc=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
192<br>Message-Id: &lt;20261224124910=2E26523-1-gert@greenie=2Emuc=2Ede&gt;=
<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261224124910=2E26523-1=
-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2E=
muc=2Ede&gt;<br>---<br>M src/openvpn/socks=2Ec<br>1 file changed, 1 inserti=
on(+), 1 deletion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-famil=
y: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eope=
nvpn=2Enet:29418/openvpn refs/changes/92/2192/4</pre><pre style=3D"font-fam=
ily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/op=
envpn/socks=2Ec b/src/openvpn/socks=2Ec</span><br><span>index 36d397c=2E=2E=
ad79add 100644</span><br><span>--- a/src/openvpn/socks=2Ec</span><br><span>=
+++ b/src/openvpn/socks=2Ec</span><br><span>@@ -323,7 +323,7 @@</span><br><=
span>     const struct servent *service =3D getservbyname(servname, NULL);<=
/span><br><span>     if (service)</span><br><span>     {</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        return service-&gt;s_port;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        return ntohs((uin=
t16_t)service-&gt;s_port);</span><br><span>     }</span><br><span> </span><=
br><span>     return 0;</span><br></pre><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2192?usp=3Demail">change 2192</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2192?usp=3Demail"/><met=
a itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"di=
splay:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:n=
one"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Br=
anch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ic3e13e4=
14b3c64cdafb57dcfe9d396159f8f5f44 </div>
<div style=3D"display:none"> Gerri=
t-Change-Number: 2192 </div>
<div style=3D"display:none"> Gerrit-PatchSet: =
4 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"=
display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt=
; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-=
devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--4ALMROLyqBc=--


--===============2727336343816519431==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2727336343816519431==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2727336343816519431==--

