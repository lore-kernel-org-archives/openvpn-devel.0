Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294E5606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=idKz1RZM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ByECyIqU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VDCxQV6P;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=C8LqvHcu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Uq1UXtp6n1gkgpT7vjNXgATSx351SGurfLvBbMFj5E=; b=idKz1RZMU/BpepO0Ha+buJvAmW
	dbEBWiuaYnSAKJC3XFju3/OD/kgef8skjdMf8TjhAs7r/LO8rLkXWmU0fC1qfg5Z0EE2bBUc8ZH1l
	pnf/xG/x/I4LirdOALLkEr6g9mlWQ60Zx54dDC8CygPP//t/zFegDr6qilxdRmDai+eA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY9dJ-000000002Rb-3SkV;
	Mon, 30 Nov 2026 22:14:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY9dI-000000002RU-3pmX
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:14:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mqS7FRdLWgnaulf4hWo/tLSXvOX8C2krKyTgV749hiI=; b=ByECyIqUjN/OSI93krgMeZnDRR
 TxGfGZ4L2gjXqbG+j2apOPbXbRbe5wvvVUwx0OqnmXGmQjISemAKsEKRbiFO299iSS218ekiCC2li
 /0ML/6z6MCL3r+us2YX5WAk431BYCRVa0G4yUhGmKisae0p/jvZ6tsKPQ+x2P9H64FsM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mqS7FRdLWgnaulf4hWo/tLSXvOX8C2krKyTgV749hiI=; b=VDCxQV6PUSa7Iia99Hly33c5/d
 YLwkGyottN3MEKVjzXyBgBcrEz9N/eQ+4/TzCTLxJOpIpG8chHEZ9+kt5mo7xhswgV/yYYQGdl31l
 qndU/UrzxvOhEi0UGVvtW8Y7M888vrs/nEgfZCYDUTW/j86Q3EGAD5cOqiH++D03CpiE=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY9dH-000000004PV-22CA for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:14:00 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so374961f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 14:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796076833; x=1796681633; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mqS7FRdLWgnaulf4hWo/tLSXvOX8C2krKyTgV749hiI=;
 b=C8LqvHcuGYOG7yny55atFZ6XQwTiCHvJm86ZUkM+QvOf2o+NocmQXtX2wZPqzYfTYA
 TNGOJrbeIxZXm2+/Jijvys8/saAfaJuhzTm1gxzdNKxhlKCRFv/lnzZ79ZogPyWMAX0q
 zSc1NE2ySMlHrvAvpo02jWZJMgw0iyc3ZxeN9JS7lbRo6PQ8sh2O38wIsI6X/bjqK+pI
 TJzF06A1YGRFBqent7ybLXtWNS+r5+ZaBc3dkn2NyqocSfew37AWE2+M205Fb1CUYXv6
 HbeYsJ6ll5V0e2HT/wqFDTj6fwM8hLIXrlooDP3CaTXgUd/Eqp1XYu/LrkgxAZIFs5u9
 UGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796076833; x=1796681633;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mqS7FRdLWgnaulf4hWo/tLSXvOX8C2krKyTgV749hiI=;
 b=sYLr8jvdgSSiRL2mDeA68iIUbtzckZbve/h1uYDz5GzTWYI6TjPTkCiiHGnfaNqh2f
 KE5oaITZxp/Dfiih8XzN/aj/nc+Y96OZ0zneyMZdvrc1WRnVnjJ3bQD8pWoWcn1FKdp2
 j3lo74ouLbJLr70mwJnAoJcSVqkh5ZuJIBgP1RhkAAbB6Nsk9Z7Qzz+OrwF2DClZpN1t
 2mzbY0z/pi+/MtpDWVSmaiamqaBU+7KkHOPp5pCNx+LGkFPKPnwZ9o2X7Ih7mXKF5tB1
 P/pq4lhcBqpghPDrBZKEJfDf71dLqNZ/ulLr6EM7J/RNe88FhQMO90GYEyvWSm9ezDAu
 3EeA==
X-Gm-Message-State: APuU4Z+S/X8L3AixigSJuhGUGU1VWBghVs0zjAfxNvRrJjKE3nekS74G
 wJKOYUjcMdK8Um1ftZUhVfnkS57mIhLVRHd82iC8yzMhff9pl8PT8uMkeA/toN/FDi90Am5LUAS
 VjxWw2H7dIdWnvB3Wa3dBFXHm67PwR4GTrGr8Hmd7YGNc2Ls93Jw3GopV46pSUpo3pSok
X-Gm-Gg: AZFdTZegojxzCg5EeXkRZNI6t18UoSpfJWeMlD/pBHtGU12AibaCOG/QURChNxGEzFx
 guRafxb3C2MgX1H0O5qwCNAvFyi30cDf+zeVS2QKHjOLe+oJAW4/SGKoP2Mb64Vzpo5corgFX+n
 p91TWXjolb1xGBo7RB5BVS+s0BuQoJoiiFtOaUgz0ZvxI9uhViRLfEmGVQ+pCjaZTkG+Bn8Itgu
 soF8QdhPGX2hyIefIAXOMlIAygy1s6OsrJtvWrizMen2epOLKiwVkuvIQxWaG3OfTFiDEcdxyxL
 3bf4jiuLkeV501HNhMFhW5eSke/Ez/WA/lpacClA0+d0lWIGokPE/0Nz4vbAugHCkmYCQA7IYLR
 UbF1mAe7zF02zOv66bs7CaxiFn3tTVcmTzPQm+v91B7zCIxABXp7hXaDWzn/IShlMWRi03zWuUu
 LbSFjxaCDH576EDLDEjNrSqjboPS4gg06BdNMjeuLBY2qht5rbSvjA1Ze64p1l3A9IsPXTi0N+r
 N6JsmCnvLhkVOJTak80R28gDH09wRhjBHVTYHUD/U9RsxKiMzK0Weqe0541JtyTqbhNCUJdIzhd
 p2OvjUCgIYfMf1CCqajTmqvJuTwxGj1ND1Ie95mSW4RFmL1sG+/b2BBOBZvoKq4+r7rKhhG7sv3
 ZTmrjFz9HO5WoMLt+iMFtxJ/58g1WHryk6QcTfM/sZakigty9XIflMo0WNqNUew+8DITuEfgclm
 IT7ZaEeYq5IDNcjHs=
X-Received: by 2002:a05:6000:2990:20b0:48c:4f6f:62e3 with SMTP id
 ffacd0b85a97d-4abb0e46a25mr50857574f8f.18.1796076832742; 
 Mon, 30 Nov 2026 14:13:52 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d1bsm69270440f8f.8.2026.11.30.14.13.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 14:13:52 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 22:13:51 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I21c051e6fa7b89904da2d4d6ec4770c94bc44af7
X-Gerrit-Change-Number: 2376
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2376?usp=email>
X-Gerrit-Commit: 14a6d88531a69da49b5fd6dcb4027d4ab5aed880
In-Reply-To: <gerrit.1796042103000.I21c051e6fa7b89904da2d4d6ec4770c94bc44af7@gerrit.openvpn.net>
References: <gerrit.1796042103000.I21c051e6fa7b89904da2d4d6ec4770c94bc44af7@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQyMTAzMDAwLkkyMWMwNTFlNmZhN2I4OTkwNGRhMmQ0ZDZlYzQ3NzBjOTRiYzQ0YWY3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9232604423200a9dd80b5dd5710db73937454feb-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY9dH-000000004PV-22CA
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tapctl: don't crash
 on a missing list --hwid value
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
Content-Type: multipart/mixed; boundary="===============1062616661177722243=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1062616661177722243==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="H7mEZVq21w4="; charset=UTF-8

--H7mEZVq21w4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2376?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Frank Lichtenheld


Change subject: tapctl: don't crash =
on a missing list --hwid value
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

tapctl: don't crash on a missing list --hwid value

"ta=
pctl list --hwid" without a value crashed in wcslen(), and a value
too long=
 for the hardware ID buffer made memcpy_s() fail=2E

Warn and ignore --hwid=
 in both cases, as the create command does=2E

Change-Id: I21c051e6fa7b8990=
4da2d4d6ec4770c94bc44af7
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2E=
org>
Acked-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit URL: http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2376
Message-Id: <20261130152742=2E1=
7661-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openv=
pn-devel@lists=2Esourceforge=2Enet/msg42244=2Ehtml
Signed-off-by: Gert Doer=
ing <gert@greenie=2Emuc=2Ede>
---
M src/tapctl/main=2Ec
1 file changed, 13 =
insertions(+), 4 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:294=
18/openvpn refs/changes/76/2376/2

diff --git a/src/tapctl/main=2Ec b/src/t=
apctl/main=2Ec
index 6697d14=2E=2E12ab270 100644
--- a/src/tapctl/main=2Ec
=
+++ b/src/tapctl/main=2Ec
@@ -512,11 +512,20 @@
     {
         if (wcsicmp=
(argv[i], L"--hwid") =3D=3D 0)
         {
+            if (++i >=3D argc)
+=
            {
+                fwprintf(stderr, L"--hwid option requires a =
value=2E Ignored=2E\n");
+                break;
+            }
+          =
  /* leave room for the two terminating zeros */
+            size_t len =
=3D wcslen(argv[i]);
+            if (len > _countof(szzHwId) - 2)
+       =
     {
+                fwprintf(stderr, L"--hwid value is too long=2E Igno=
red=2E\n");
+                continue;
+            }
             memset(s=
zzHwId, 0, sizeof(szzHwId));
-            ++i;
-            memcpy_s(szzHwI=
d,
-                     sizeof(szzHwId) - 2 * sizeof(WCHAR),
-            =
         argv[i], wcslen(argv[i]) * sizeof(WCHAR));
+            wmemcpy(sz=
zHwId, argv[i], len);
         }
         else
         {

-- 
To view, vis=
it https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2376?usp=3Demail
To unsubscri=
be, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openv=
pn
Gerrit-Branch: master
Gerrit-Change-Id: I21c051e6fa7b89904da2d4d6ec4770c=
94bc44af7
Gerrit-Change-Number: 2376
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenh=
eld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>

--H7mEZVq21w4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2376?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Frank Lichtenheld</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">tapctl: don&#39;t crash on a missing list --hwid value<br><br>&quot;tap=
ctl list --hwid&quot; without a value crashed in wcslen(), and a value<br>t=
oo long for the hardware ID buffer made memcpy_s() fail=2E<br><br>Warn and =
ignore --hwid in both cases, as the create command does=2E<br><br>Change-Id=
: I21c051e6fa7b89904da2d4d6ec4770c94bc44af7<br>Signed-off-by: Razvan Cojoca=
ru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Frank Lichtenheld &lt;frank@l=
ichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2376<br>Message-Id: &lt;20261130152742=2E17661-1-gert@greenie=2Emuc=2Ed=
e&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esource=
forge=2Enet/msg42244=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=
=2Emuc=2Ede&gt;<br>---<br>M src/tapctl/main=2Ec<br>1 file changed, 13 inser=
tions(+), 4 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-f=
amily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/76/2376/2</pre><pre style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/=
src/tapctl/main=2Ec b/src/tapctl/main=2Ec</span><br><span>index 6697d14=2E=
=2E12ab270 100644</span><br><span>--- a/src/tapctl/main=2Ec</span><br><span=
>+++ b/src/tapctl/main=2Ec</span><br><span>@@ -512,11 +512,20 @@</span><br>=
<span>     {</span><br><span>         if (wcsicmp(argv[i], L&quot;--hwid&qu=
ot;) =3D=3D 0)</span><br><span>         {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            if (++i &gt;=3D argc)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                fwprintf(stderr, L&quot;--hwi=
d option requires a value=2E Ignored=2E\n&quot;);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                break;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            /* leave room for the two terminati=
ng zeros */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    size_t len =3D wcslen(argv[i]);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            if (len &gt; _countof(szzHwId) - 2)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                fwprintf(stderr, L&qu=
ot;--hwid value is too long=2E Ignored=2E\n&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                continue;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span>     =
        memset(szzHwId, 0, sizeof(szzHwId));</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-            ++i;</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-            memcpy_s(szzHwId,</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                     sizeof(szzHwId) - 2 * sizeof=
(WCHAR),</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
        argv[i], wcslen(argv[i]) * sizeof(WCHAR));</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            wmemcpy(szzHwId, argv[i], len);<=
/span><br><span>         }</span><br><span>         else</span><br><span>  =
       {</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2376?usp=3Demail">change 2376</a>=2E To unsubscribe, =
or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2376?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Pr=
oject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </=
div>
<div style=3D"display:none"> Gerrit-Change-Id: I21c051e6fa7b89904da2d4=
d6ec4770c94bc44af7 </div>
<div style=3D"display:none"> Gerrit-Change-Number=
: 2376 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div s=
tyle=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailb=
ox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>

</body></html>
--H7mEZVq21w4=--


--===============1062616661177722243==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1062616661177722243==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1062616661177722243==--

