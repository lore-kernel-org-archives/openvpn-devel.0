Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB34C606A323
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Cl4mpdx6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Db0EpszH;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Q9NJyiFB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dCGM2Xp2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bAcT+/QaDQBUR+yccKe6cApT/hmfvTqg+QD+OpanEDA=; b=Cl4mpdx6mHTEeKkep4cNWVchIi
	orcEus5bm8kX5ZuPYoDrs00nyN4xZ0AK3bBwODnEXU8kG6GsjJK6oD3xIaNM7TOu2l+Zk52/qcnF9
	bxq01M+a726OX79zOl92MONsl/8CA3B2bCNf6ky9cB6MRtEbXb0mDOin7r4rYfp0xuY0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYfS9-0000000065B-0oWS;
	Wed, 02 Dec 2026 08:12:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYfS7-00000000653-1zPT
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:12:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pgpOhdfZVw9E3t6CxfGRzdDeGYlDl8TvkCPZpirPl+8=; b=Db0EpszHnK3QtJeAOBBChtR8SF
 uj21zh4BLbEpAjfiKI2eFrQ2sf7enxv73xL58SHzGnFzK0Ogf1oN2e3LRKgGK9+HvXvlHJD776KpX
 e76idA4g84t27Zu0h9wgc2AuXPlLbVoiKiogBQ0F6EsfnWe5tfGmCp7hzka3F8QwHUVw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pgpOhdfZVw9E3t6CxfGRzdDeGYlDl8TvkCPZpirPl+8=; b=Q9NJyiFBCYDkLXMxcoOuVo6OXx
 055q6eTqaU+TN3xqN0u0B3AQvzsLTBSUYvmFXS/fhlylC7qeqoX/bEtnQRiVPuT8N3PI0ZeZKYX4E
 u9ZNqby2mXXorqgYNiWSCAQqpRN+E1uxUnMGVXarqS/kld6kPkQBqKH6HoFSYVqJJCyM=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYfS5-0000000014k-1iNC for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:12:35 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so64603505e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 00:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796199147; x=1796803947; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pgpOhdfZVw9E3t6CxfGRzdDeGYlDl8TvkCPZpirPl+8=;
 b=dCGM2Xp20DzSwRV5gOO2keq8TmdpTry09/8+zNyLkA4OyeISKp1N10PIN8EPwvp23E
 dqfK9RY+qHRzPXA8NRiwZuDG2b3UwfY9N5/OAKiHgntR+md4ebOumabOy/Rs/+KCvWa0
 GqM4mGFrgEKM5/NvmM34qOVhiZlwuKsUREgMxCsg498+VJ32JWBc26Ta3lvvyW/oFr3S
 ZWleWhNx/e5Qa196hNdjvyUWJTfm9e+E4z7NeFiYMAgbDsOlOnu4v3LM5oDU3VMS+TqG
 ccTcd/JP8dKEuNzlz/M7hppgql/7SEkxv7BBJiE59QxG7c9DXDa3xPTVgmphhYqlKyuG
 j3UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796199147; x=1796803947;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=pgpOhdfZVw9E3t6CxfGRzdDeGYlDl8TvkCPZpirPl+8=;
 b=tfNnEveEx9wLcNcYQSKAPbK1s4YYz/2RQkMldZEXKcMU7VXh+jHMeyYpEgKROq65I7
 vxXWBqQfxZNnxomVsJ+oqOfkMU/VpRaahgWU7GAcguHGJKZr/OQUn3Cixp/rPlV6pD1s
 vUNdOpREb9HX66mNmcbRMf6BTQwz+3im2JTbNs/vG+RrtdlVctVVgg+ybrwhYrgGwRlA
 CSEb2CUumtgM7YeyjY4aayAg3mZbOvyQ8mzGckb/VYARtMjucfqZsiEBj/990lp+gJwB
 tOXbOw3Xd9TX0WkF1YAhfLMp3M5yf5Xq1aDago1IvD0FqvpcCFhDWurqNG1gkMy3dryg
 jPyg==
X-Gm-Message-State: APuU4Z/pggWFoYjx26fXVOEGINgYZom26TqKd0l+gG68VKjxApFm5Tix
 UmhjJG2HLh2oSp4P6MAcS6E8qJvFaJohzRAfqtEISpEJLxLjoQN9tdw4HueFma0PVTPN+cHuzAA
 ulNeAbdStPFzsJ5dSqalvZGeaG8wjn9mwxpOv6a4UZNbWQVP3N7gN0Ca1Tbxy430jDC7I
X-Gm-Gg: AZFdTZeV6YJ3esP1ARjLY7jGNCi2NGDi2UQUMDWNFQ4/LLqojTwaHfPUrW/bT2yEqSu
 H734IPyMmxfTO3ve6wnqu7MDfADKdi2iCYBE1Q6Lq1CriZAxBPhHCC9MxQh0MijWJzA6Rvyc0gL
 ynPbK+6DT2DjeAJHjyvDZaSl6m2uKH53f+6ptW6IdqOC+uslTJQlVxUfI6X6Y9vv3iRhudcMioJ
 aHQk3ctewYZD4CvBdK5YiITIlTnLBj41PNrN5UnHHSjQyKysvsNPMzbnm7XGWkSxW/hWYQr7mEJ
 oOfxloGp06XsOhwG587L0TxxtWy6idWssuQKwH0i2k1sSp1uXapUpRNU6nq6jAbJFA8+ipi/pKp
 fBXwem2S2ZYGMsdtsFW5WzpSKYsZRjOH624xOTXeClieTO4KuINEfNsTtJwTCWjVE6wvfZakAwB
 goYft8a5U3BJxP7kshT99VNa7n7hAzxHb0YEZ02twG7ARKAM1MKwrSI43VRISF8JwDJnonkStZh
 XwaZeocRhE/s7MBybA/zkLJ+lyJ9n+p0aNHZYzgyFaO9wEoFnmUi62X+ttZSqnUi0ZrZpQbLno5
 6ZURKYfe+UIIyqA0/xw5hNTS2aSFwVN8DN/9zOtcRyil8qOk6e8WRvLOc3H2C/CP556tEdWqRsZ
 own8AZyxdBcga70KLIN0swpKYtBSLLtWlyiIVCgKZdmK3EXBqqvt7wOzFgI1KSCP7LJX6dGQ0S9
 8M0R9kF2HbFl8TFIbuAwQNp6fo7ZEWk65LS8U=
X-Received: by 2002:a05:600d:82d0:b0:4bb:818d:8d8f with SMTP id
 5b1f17b1804b1-4bb88818955mr977931985e9.23.1796199146383; 
 Wed, 02 Dec 2026 00:12:26 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9067a0e6sm583113095e9.4.2026.12.02.00.12.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:12:25 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 08:12:24 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6
X-Gerrit-Change-Number: 2379
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2379?usp=email>
X-Gerrit-Commit: 00976361424c91638c94b4f81f8e952f887b4b16
In-Reply-To: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
References: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkllNWQyMDllMDViNjg4MmVmNjc5ZTVjNWQ5NTcxMWM4ZjQxNjUxNWQ2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <817b30e13e40004e7d6d165985ea546cfa69e7e6-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYfS5-0000000014k-1iNC
Subject: [Openvpn-devel] [S] Change in openvpn[master]: fdmisc: Avoid sign
 conversion warning on Windows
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
Content-Type: multipart/mixed; boundary="===============5357791528909781399=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5357791528909781399==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="29utiYzxjuw="; charset=UTF-8

--29utiYzxjuw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
379?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: fdmisc: Avoid sign c=
onversion warning on Windows
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

fdmisc: Avoid sign conversion warning on Windows

ioctlsoc=
ket takes a long but at least MinGW
defines the ioctl numbers as unsigned l=
ong,
so a cast is required=2E

Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f=
416515d6
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-b=
y: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2379
Message-Id: <20261201203831=2E4783-1-gert@green=
ie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2E=
sourceforge=2Enet/msg42325=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
---
M src/openvpn/fdmisc=2Ec
1 file changed, 1 insertion(+), 1=
0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs=
/changes/79/2379/3

diff --git a/src/openvpn/fdmisc=2Ec b/src/openvpn/fdmis=
c=2Ec
index e715964=2E=2Ee9d310f 100644
--- a/src/openvpn/fdmisc=2Ec
+++ b/=
src/openvpn/fdmisc=2Ec
@@ -31,18 +31,13 @@
 
 #include "memdbg=2Eh"
 
-#if =
defined(_WIN32) && (defined(__GNUC__) || defined(__clang__))
-#pragma GCC d=
iagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
=
-
 /* Set a file descriptor to non-blocking */
 bool
 set_nonblock_action(s=
ocket_descriptor_t fd)
 {
 #ifdef _WIN32
     u_long arg =3D 1;
-    if (io=
ctlsocket(fd, FIONBIO, &arg))
+    if (ioctlsocket(fd, (long)FIONBIO, &arg)=
)
     {
         return false;
     }
@@ -55,10 +50,6 @@
     return true;=

 }
 
-#if defined(_WIN32) && (defined(__GNUC__) || defined(__clang__))
-#p=
ragma GCC diagnostic pop
-#endif
-
 /* Set a file descriptor to not be pass=
ed across execs */
 bool
 set_cloexec_action(socket_descriptor_t fd)

-- 
T=
o view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail
T=
o unsubscribe, or for help writing mail filters, visit https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Pro=
ject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie5d209e05b6882ef679e=
5c5d95711c8f416515d6
Gerrit-Change-Number: 2379
Gerrit-PatchSet: 3
Gerrit-O=
wner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <ra=
zvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esource=
forge=2Enet>

--29utiYzxjuw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2379?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">fdmisc: Avoid sign conversion warning on Windows<br><br>ioctlsocket tak=
es a long but at least MinGW<br>defines the ioctl numbers as unsigned long,=
<br>so a cast is required=2E<br><br>Change-Id: Ie5d209e05b6882ef679e5c5d957=
11c8f416515d6<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ec=
om&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit=
 URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379<br>Message-Id: &lt;20=
261201203831=2E4783-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Emai=
l-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42325=2Ehtml<br>=
Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src=
/openvpn/fdmisc=2Ec<br>1 file changed, 1 insertion(+), 10 deletions(-)<br><=
br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; w=
hite-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn =
refs/changes/79/2379/3</pre><pre style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;"><span>diff --git a/src/openvpn/fdmisc=2Ec b/src/op=
envpn/fdmisc=2Ec</span><br><span>index e715964=2E=2Ee9d310f 100644</span><b=
r><span>--- a/src/openvpn/fdmisc=2Ec</span><br><span>+++ b/src/openvpn/fdmi=
sc=2Ec</span><br><span>@@ -31,18 +31,13 @@</span><br><span> </span><br><spa=
n> #include &quot;memdbg=2Eh&quot;</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#if defined(_WIN32) &amp;&amp; (defined(__G=
NUC__) || defined(__clang__))</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-#pragma GCC diagnostic push</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /* Set a file descr=
iptor to non-blocking */</span><br><span> bool</span><br><span> set_nonbloc=
k_action(socket_descriptor_t fd)</span><br><span> {</span><br><span> #ifdef=
 _WIN32</span><br><span>     u_long arg =3D 1;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    if (ioctlsocket(fd, FIONBIO, &amp;arg))</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    if (ioctlsocket(fd, (l=
ong)FIONBIO, &amp;arg))</span><br><span>     {</span><br><span>         ret=
urn false;</span><br><span>     }</span><br><span>@@ -55,10 +50,6 @@</span>=
<br><span>     return true;</span><br><span> }</span><br><span> </span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-#if defined(_WIN32) &amp;&amp; (=
defined(__GNUC__) || defined(__clang__))</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-</span><br><span> /* Set a file descriptor to not be passed across=
 execs */</span><br><span> bool</span><br><span> set_cloexec_action(socket_=
descriptor_t fd)</span><br></pre><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail">change 2379</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ie5d209e05b68=
82ef679e5c5d95711c8f416515d6 </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 2379 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </d=
iv>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@=
lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-=
devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--29utiYzxjuw=--


--===============5357791528909781399==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5357791528909781399==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5357791528909781399==--

