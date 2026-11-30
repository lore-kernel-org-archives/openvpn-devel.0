Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CE2606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eFGBSlfM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TcJLz3Q+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=idXGfz9V;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AaC1fXzz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w5s6gIfgk4JpHUASNttIbF6Vkr6YU54xyzQBCqp2ptU=; b=eFGBSlfMRK5R4DSCZQFzepVEqF
	gOYb4wIycAHAk81N/+tGcQB6zahemhp/eVM4ZiKsNYTavwyheeJaDUgNidxFA0vqogkOR5pc8eyZn
	kRGmxcaaQE5eil+qrlA6rxgL+hRdyxbRuhYFe3YtFVOCYWXqaYCglghMBXYII/jdYzoI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXxgh-000000006bm-10zb;
	Mon, 30 Nov 2026 09:28:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXxgg-000000006bf-1knD
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:28:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Y5oDK7BZrsnUE8mqFFED8nL88cN3LCzZsunDelw4Tkk=; b=TcJLz3Q+yqDET8LSmWOH8Poy1I
 zLUB9N+cxklS4NGGYpCzuazeXy8QTwkS14tvosnu7V/cRAM3JLoJy8DqPl2eW21p4PBEOoqP2ndoC
 cM8Kr+rCC2olfpNyk8zJxwl1FHjyj7lGWtpX0YZ8er76NnDv9c63mAFjirfZ7DtCKnTs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Y5oDK7BZrsnUE8mqFFED8nL88cN3LCzZsunDelw4Tkk=; b=idXGfz9VPQQ85l1peuieUNoa0J
 EOe3IDCyV0AVEma1eQVkDUDllK7rrkeozL0061iitORdxA8kaqNblFII7T26/0fXWtlFDi7XI8HUo
 u4fsQgEzdc2lpE/h7G12zXvR9vlmogryGm9myj1RTmwhV1GAJb3vGjEDUGc8tXi7IPCI=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXxge-0000000072m-334G for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:28:42 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso4513805f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 01:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796030914; x=1796635714; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Y5oDK7BZrsnUE8mqFFED8nL88cN3LCzZsunDelw4Tkk=;
 b=AaC1fXzzld9Cco8cny1/SbvOZpofMxyvq31dhvLn9fsAf7xF6zif7gXaOmGuQAeLBV
 R+Ml2FjBkVf6Ee9tnJw2w0UIL1l1IfEhNi275C1qUEYh8VlD5e6YiFkAmz7GpgHSJwoP
 jhpUYHwXioQbEE1g+geQ/CzT4wNrU6qtZNdVP5vqwDlOel3r+iO+udPyhArngy9ck/Ax
 Opfq8wnYFSqr1G5YiqEAyeibMV710rVk+v7wfljgjJiubr8uJxVetTu3iWJs5J5qtoj9
 o8yGH7/rmeDvOcDenzcW+j34zFQi8aZITRTqDayJIreAuY93LEhmSUI1Wd2aoloq9ACV
 FJ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796030914; x=1796635714;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Y5oDK7BZrsnUE8mqFFED8nL88cN3LCzZsunDelw4Tkk=;
 b=D9EMLpCHVlJJF+7TMmI+FamljzCKt4izgvQnXSI61R1+FPSmjq3v6L9Gh1XaLpwdJZ
 BiZYh81vHR6YAtI64t4w8ZBLpgs+w8kZ57Jw9n0sdlnO+3Jv6gmdRcjSvczrVFwkXeVc
 L3Jzpv2DBnXrOVnDGw620hZCw9vSnRYrjZ76YNTg0iXi0y4yV1dtUj1VAeSKrD82k/FV
 CACqe562Jp1fZOt4w1tt8+NARhgBfTlyYcLq+zQ828HKU9G/wlQIuhSm8u2kmI2weJn/
 DwLF+s3puix5/f/LbTCWCQt+juC6ScSv2Gyu8+noP/7YNPPMsTRsMSg1GBBrhT/5t+Q4
 tZdg==
X-Gm-Message-State: APuU4Z/UXNaUXYtMQ22fNgenNrJ8JwoK6RhYvOiYbC0Gl57XkwQMlyls
 DOhNBBglIVKSdP1vysCf2j9FJgON62L41zkHQnC+DGdvGHsLsi6mx7nVEEiWZUy9JpcCaivS08Z
 5osy4KHIqOLiZd7stvx3NzaT00Zt/ip4Ch2MLfmNkJGoESxHAEB48bqJcoWFA6qfLE0th
X-Gm-Gg: AZFdTZc7IcutOBOQwb0rAWdMhG0tZEmCjE4U4M+KUByRj1LeViIcr6GzIUeAD6j47fm
 QTRYJT8WttBAnyaQF6V79Qg5qIhqDmZ4iQOOHXcHndBJbTf6PbFgzctj1+aXOP9OqweSY97HfZ2
 uLCEwliTEIW0BYMjzNiTdjnaoq2I2awfl6WCdhQhCQ4c4jCoL1lAJzfvf2FwqxS5Db2RwemKN6X
 iHuptTJQErlo9YU98ec5cUDvLFSGHwbIqf4PP00PT223g1T7BqcycpO/RAadhcFSooz2bfqGy8e
 rjK+PMBe77KGa/V+YG0zKAFTMvfdM+LExyDcT9LFzAs0Mgj2uxBhcJ6mYYva5Rt3UyffpohVD7+
 KxK+DglaANgEZJ5sXjf9JGnpuptUqOCH1NhdoPgDl9wUpU36PH4QsaPKsHdz65DLDXG2IQ7Mx9e
 woITCvP/X7mNWh8oJ38pYBjPYGQKgaLeL+lAmGGBdx1RyKzWou8zFoekTrlWLx+4+pK2Onk7jfU
 kL9C6xvDyaXmxUYT26j6FeXEQY2Tta09AQ+emuG+c+qx2yr3mCnRu8agQ7XFtFcoDSnoigqzpMA
 3kkW/xC0CIiXmYoBAyKV+wsqUPd9QkqM6YmY05dTVeRfnWdOeYAS3i3Z9LjmgZafof1xIiKaTAM
 DpFF5t5E812D4/wxtVDKlipMs8tBn1VawGEiX5R8lqvieuHv830bJEDdA9unLCHloFd6d1d1MFt
 VM1qHvawMSsgeVhIs=
X-Received: by 2002:a05:6000:4808:b0:4a9:760f:1843 with SMTP id
 ffacd0b85a97d-4abb0d51e12mr64083914f8f.27.1796030913935; 
 Mon, 30 Nov 2026 01:28:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a680355sm52232542f8f.27.2026.11.30.01.28.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:28:33 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 09:28:32 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ia3af4a38709c47bf2d4e96ad545f14902c252ea5
X-Gerrit-Change-Number: 2367
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2367?usp=email>
X-Gerrit-Commit: c56cdb0acac7487ab4a03a4223b6169fa6b6a4bd
In-Reply-To: <gerrit.1795961635000.Ia3af4a38709c47bf2d4e96ad545f14902c252ea5@gerrit.openvpn.net>
References: <gerrit.1795961635000.Ia3af4a38709c47bf2d4e96ad545f14902c252ea5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTYxNjM1MDAwLklhM2FmNGEzODcwOWM0N2JmMmQ0ZTk2YWQ1NDVmMTQ5MDJjMjUyZWE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bb1951d2f1cde85708c89157ff5935bdc3197566-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXxge-0000000072m-334G
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: dco_linux: drop
 unused declarations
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
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6089098139868967537=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6089098139868967537==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="nmkKxigQ9+o="; charset=UTF-8

--nmkKxigQ9+o=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2367?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Antonio Quartulli


Change subject: dco_linux: drop unus=
ed declarations
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

dco_linux: drop unused declarations

dco_check_key_ctx() was declared =
in commit e34437c2 ("dco: introduce
low-level code for handling ovpn-dco in=
 the Linux kernel") but never
defined=2E The ovpn_nl_cb typedef lost its la=
st user in commit f353b710
("dco_linux: fix async message reception")=2E

C=
hange-Id: Ia3af4a38709c47bf2d4e96ad545f14902c252ea5
Signed-off-by: Razvan C=
ojocaru <razvanc@mailbox=2Eorg>
Acked-by: Antonio Quartulli <antonio@mandel=
bit=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2367
Mess=
age-Id: <20261129212437=2E8418-1-gert@greenie=2Emuc=2Ede>
URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42176=2Eht=
ml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/=
dco_linux=2Ec
1 file changed, 0 insertions(+), 4 deletions(-)


  git pull =
ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/67/2367/2

diff --g=
it a/src/openvpn/dco_linux=2Ec b/src/openvpn/dco_linux=2Ec
index 3a55b6e=2E=
=2Ee62308d 100644
--- a/src/openvpn/dco_linux=2Ec
+++ b/src/openvpn/dco_lin=
ux=2Ec
@@ -57,10 +57,6 @@
 
 static int ovpn_get_mcast_id(dco_context_t *dc=
o);
 
-void dco_check_key_ctx(const struct key_ctx_bi *key);
-
-typedef int=
 (*ovpn_nl_cb)(struct nl_msg *msg, void *arg);
-
 /**
  * @brief resolves t=
he netlink ID for ovpn-dco
  *

-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2367?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Ge=
rrit-Change-Id: Ia3af4a38709c47bf2d4e96ad545f14902c252ea5
Gerrit-Change-Num=
ber: 2367
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Gerrit-Reviewer: Antonio Quartulli <antonio@mandelbit=2Ecom>
G=
errit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvp=
n-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--nmkKxigQ9+o=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2367?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Antonio Quartulli</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">dco_linux: drop unused declarations<br><br>dco_check_key_ctx() was decl=
ared in commit e34437c2 (&quot;dco: introduce<br>low-level code for handlin=
g ovpn-dco in the Linux kernel&quot;) but never<br>defined=2E The ovpn_nl_c=
b typedef lost its last user in commit f353b710<br>(&quot;dco_linux: fix as=
ync message reception&quot;)=2E<br><br>Change-Id: Ia3af4a38709c47bf2d4e96ad=
545f14902c252ea5<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eor=
g&gt;<br>Acked-by: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt;<br>Ger=
rit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2367<br>Message-Id: &lt=
;20261129212437=2E8418-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2E=
mail-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42176=2Ehtml<=
br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M =
src/openvpn/dco_linux=2Ec<br>1 file changed, 0 insertions(+), 4 deletions(-=
)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monosp=
ace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/op=
envpn refs/changes/67/2367/2</pre><pre style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;"><span>diff --git a/src/openvpn/dco_linux=2Ec=
 b/src/openvpn/dco_linux=2Ec</span><br><span>index 3a55b6e=2E=2Ee62308d 100=
644</span><br><span>--- a/src/openvpn/dco_linux=2Ec</span><br><span>+++ b/s=
rc/openvpn/dco_linux=2Ec</span><br><span>@@ -57,10 +57,6 @@</span><br><span=
> </span><br><span> static int ovpn_get_mcast_id(dco_context_t *dco);</span=
><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-void dco_=
check_key_ctx(const struct key_ctx_bi *key);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-typedef int (*ovpn_nl_cb)(struct nl_msg *msg, void *arg);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /**</span><br><span=
>  * @brief resolves the netlink ID for ovpn-dco</span><br><span>  *</span>=
<br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2367?usp=3Demail">change 2367</a>=2E To unsubscribe, or for help wri=
ting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2367?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: Ia3af4a38709c47bf2d4e96ad545f14902c=
252ea5 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2367 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Antonio Quartulli &lt=
;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Rev=
iewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>

</body></html>
--nmkKxigQ9+o=--


--===============6089098139868967537==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6089098139868967537==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6089098139868967537==--

