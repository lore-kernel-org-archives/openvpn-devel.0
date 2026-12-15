Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F4A606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QgSQowtj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LOMY2O41;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=P0Dym+By;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BZ6vj7Qc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WUB2I9pgEvOkUl9kUPqhOATh1Zg9UPqXhqQofh7Jajg=; b=QgSQowtjGG7I1u+HMxzplVXArD
	2kJJkfAYQv9FSnJmeJnhPafk+nrAANHy2SLwSeAKezDyl8MIhH5GZJzdbJF/4VQ8rXcD1l2XNYs1e
	dmcbIqnRPuBe1lvMgJIXkWco64qGPqBsEVHC8XYjRpTti7hf0I4RzdtkHnC7PHBEZCtE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdTG9-000000004IF-3YOt;
	Tue, 15 Dec 2026 14:12:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdTG8-000000004I3-3fq4
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 14:12:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wrK7zOipMWGpE/dCs+TuAxTTzi0vCO1ecjwuB7yxngM=; b=LOMY2O41uiNk2KprU+iT9u0k/q
 J23n4gf1iBgMQY2wAGstFEbmGEajcVh7WHlEY9IbHAlqw1bmPMyO3NVhROIxWPCee3UqCmeAuzQOj
 BRSIcvDrxolKpNTfGBBceQSBBT+HLmIaOQhvJ7Y4iUsQRs9aHopMgLX44qXas/ix3N4w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wrK7zOipMWGpE/dCs+TuAxTTzi0vCO1ecjwuB7yxngM=; b=P0Dym+ByPWggmHaYMeeqkXCerV
 hVZs0RH02loa9kDwM7LFWjnII4GwwBxIBLMC3e6va1ylyghyKQhJA88zpeWwyu62KVg1F6PrAqRiz
 rVmPfz233Rkcm2cdvCflMIkU6KL4E6I1Yxty3ME5+fAmVr4UUPwur7fyoMFOAWSs/nVM=;
Received: from mail-ed1-f41.google.com ([209.85.208.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdTG7-000000001wd-1tsP for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 14:12:04 +0000
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fffso855110a12.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 06:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797343917; x=1797948717; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wrK7zOipMWGpE/dCs+TuAxTTzi0vCO1ecjwuB7yxngM=;
 b=BZ6vj7QcrFnshZSF49t1ATZFjcjVLEArrYO7v+C9cWs1wpOEjZe2AhI7Keq6UVn90B
 KcvFe9IL/HRDrsPdu2fqm1rI641PDAZv6UPGiKNcwgAhHZOpw+/KcJbomZG+puygUD8J
 xbxDsQf2RGYc7rokIPw98tAtDGfkukedD4auXUbjYco52Q/hJr89HkELcYplfg7Ca/p6
 pNEbVdYl3AdptXrgchGH2WVcxSUzBx6xiW2Hp9HUBoc3X34JTnmhsR3uRE4sL6O71ORG
 qDKW8gPj3pwcpAj2s4KRf9ETr+7+dMqzvKolL4Cf4HiVXyZOFZDL54zN1aCje1aJWVmH
 jasw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797343917; x=1797948717;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wrK7zOipMWGpE/dCs+TuAxTTzi0vCO1ecjwuB7yxngM=;
 b=x58KjNRVhozqy5SVSbAYgtEAiS4TVkn7XzNBPZNm3ATh1gqrz9cBQV5nzEBNTrIaOS
 SJ2IZWHNa3I+5WTswFU1et5FYKVPRoq8sNgYJ79bkQ+3Xn8X314zdxEFyO9DbZYCwciL
 jEnzkFtbyssamJ4nCSZqEjgBsmBrqyuWwott5zkK3+wSa9aqHg6oFoBKLvkEFL3H7LIC
 Xe3oRh7giVZ+Ll1umQpR3APgZyGYu+KCRg7N44ToA4c4mkpPNc5OZ6mKB+olvnWf64Gk
 8PuawviYHF37U00kM+esDG5DbDHcayH98RHTccaYxEBhqcbYsf1P2jn+wE1oGAslN4VK
 ODvQ==
X-Gm-Message-State: AB4q+uG4djY5RKgTOGN81iw+YzWuyn5GJgqqE0LOdaDBbdGQbDMzNXAn
 E0p0s+5ClYPbK6T/Beg7iL/yINQHf5a7oUk6j4HPfeDq/PHPLirN+5VKHmk92aXFu1I9I+tMbYP
 C8bBB3lfBbMLY2eXH/Qg5gy33sEmz0GFAU3xzbq4JNiykVqE2GrM2Ura0WyBi4YkRPSFy
X-Gm-Gg: AZFdTZcAT6UQvQEYWRw1tAqDZzzhLTUBAk49GxDgwKtdhnAQKgG+t+E6MB/wWWi9N2E
 nkhEBeYczs6k+XMcg2a7u0og6QapQiovsta6bCy7XPKOB14jN+0CPbu2hiSjGHWni6vDNrmugg7
 Mk4j50d4QpyT+7xM4Ail4YwX6pFpA8VnWF9uOIDvC268wd/DxBDqITqgGoClPG7n55BlicLCov9
 PrhMyHaCBo+i7n3hvKZizverVgmzklx80qNQQ5va1IaarlVETPAQNK/fxTExWCp0EkoEyLJ9T+W
 M7jyGGPpXSzDnTAjKwQ5hNPv648my6lxDrAYy0qgjKAD9V6LlRaYRmr+mn5sPxfDypFqZxDfUMX
 JN7y4DJtl8EshFA7cDr2cS/cB2UCs9F6jzsceh7n+AtgCz7yNu7vkhbqRzDyVVddouyxs2HbBRd
 MiTkIL4A7asqR8d425D4fctTcxpfDbjY04bdHGbLviqZF8T1r3G3rb+ZkWPC1CYckvJCfg+hJ2M
 03/sOMqgtszpBflIavptoJwZCNYX2IISwdN/gO903gWF7eiAEPHqSWk5ksSHQlq+KFhkfK4FdHu
 f0JeOu+VsMj/B8y9eylJUk6B0xZATpmicQtN2CZxgUI57vmC91brtu+eK30JHSdublr3FzWHavX
 tUv9lt8odI5sl6CMSvuNldAXY1zybRYamGsRVsHQluMCu4rrQKZ+Z6ZuDrMW/QTiFjZQrd9GuDl
 /9i9eR9zWvb2cbW1MkxEroJrU6lLnLM52TC6z5uA==
X-Received: by 2002:a05:6402:1e8c:b0:6c3:59dc:5723 with SMTP id
 4fb4d7f45d1cf-6c7f9dc487emr1317871a12.9.1797343916514; 
 Tue, 15 Dec 2026 06:11:56 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e42947bsm3896625f8f.16.2026.12.15.06.11.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:11:56 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 14:11:55 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I0af2c02204e46d48fbd06c479efdd0f397206e27
X-Gerrit-Change-Number: 2430
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2430?usp=email>
X-Gerrit-Commit: 92201cadc41a0ff8a171be3011836bf6a5345597
In-Reply-To: <gerrit.1797269930000.I0af2c02204e46d48fbd06c479efdd0f397206e27@gerrit.openvpn.net>
References: <gerrit.1797269930000.I0af2c02204e46d48fbd06c479efdd0f397206e27@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY5OTMwMDAwLkkwYWYyYzAyMjA0ZTQ2ZDQ4ZmJkMDZjNDc5ZWZkZDBmMzk3MjA2ZTI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <210fd5087db551ff198c8cf0414b2c463d24cb72-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdTG7-000000001wd-1tsP
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: unit_tests: Fix
 build with CMocka 2.0.5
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
Content-Type: multipart/mixed; boundary="===============5900385639186730133=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5900385639186730133==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="BXY2+BNfzRI="; charset=UTF-8

--BXY2+BNfzRI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2430?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Frank Lichtenheld


Change subject: unit_tests: Fix buil=
d with CMocka 2=2E0=2E5
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

unit_tests: Fix build with CMocka 2=2E0=2E5

CMocka 2=2E0=2E5 re=
verted the line argument of mock_assert() to int,
so use size_t only for 2=
=2E0=2E3 and 2=2E0=2E4=2E

Change-Id: I0af2c02204e46d48fbd06c479efdd0f39720=
6e27
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Frank=
 Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2430
Message-Id: <20261215123837=2E28085-1-gert@greenie=
=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Eso=
urceforge=2Enet/msg42705=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
---
M tests/unit_tests/openvpn/test_common=2Eh
1 file changed,=
 3 insertions(+), 2 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:=
29418/openvpn refs/changes/30/2430/2

diff --git a/tests/unit_tests/openvpn=
/test_common=2Eh b/tests/unit_tests/openvpn/test_common=2Eh
index e8bdf88=
=2E=2E970aea1 100644
--- a/tests/unit_tests/openvpn/test_common=2Eh
+++ b/t=
ests/unit_tests/openvpn/test_common=2Eh
@@ -61,8 +61,9 @@
 
 #include <cmoc=
ka_version=2Eh>
 
-/* handle differences in different 2=2Ex versions */
-#i=
f CMOCKA_VERSION_INT >=3D CM_VERSION_INT(2, 0, 3)
+/* mock_assert() takes a=
 size_t line only in 2=2E0=2E3 and 2=2E0=2E4 */
+#if CMOCKA_VERSION_INT >=
=3D CM_VERSION_INT(2, 0, 3) \
+    && CMOCKA_VERSION_INT < CM_VERSION_INT(2=
, 0, 5)
 typedef size_t ovpn_cmocka_line_t;
 #else
 typedef int ovpn_cmocka=
_line_t;

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/243=
0?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatc=
hset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I0af2c=
02204e46d48fbd06c479efdd0f397206e27
Gerrit-Change-Number: 2430
Gerrit-Patch=
Set: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Re=
viewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Li=
chtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel=
@lists=2Esourceforge=2Enet>

--BXY2+BNfzRI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2430?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Frank Lichtenheld</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">unit_tests: Fix build with CMocka 2=2E0=2E5<br><br>CMocka 2=2E0=2E5 rev=
erted the line argument of mock_assert() to int,<br>so use size_t only for =
2=2E0=2E3 and 2=2E0=2E4=2E<br><br>Change-Id: I0af2c02204e46d48fbd06c479efdd=
0f397206e27<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
<br>Acked-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit U=
RL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2430<br>Message-Id: &lt;2026=
1215123837=2E28085-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email=
-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42705=2Ehtml<br>S=
igned-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M test=
s/unit_tests/openvpn/test_common=2Eh<br>1 file changed, 3 insertions(+), 2 =
deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/30/2430/2</pre><pre style=3D"font-family: mon=
ospace,monospace; white-space: pre-wrap;"><span>diff --git a/tests/unit_tes=
ts/openvpn/test_common=2Eh b/tests/unit_tests/openvpn/test_common=2Eh</span=
><br><span>index e8bdf88=2E=2E970aea1 100644</span><br><span>--- a/tests/un=
it_tests/openvpn/test_common=2Eh</span><br><span>+++ b/tests/unit_tests/ope=
nvpn/test_common=2Eh</span><br><span>@@ -61,8 +61,9 @@</span><br><span> </s=
pan><br><span> #include &lt;cmocka_version=2Eh&gt;</span><br><span> </span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-/* handle differences in dif=
ferent 2=2Ex versions */</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-#if CMOCKA_VERSION_INT &gt;=3D CM_VERSION_INT(2, 0, 3)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/* mock_assert() takes a size_t line =
only in 2=2E0=2E3 and 2=2E0=2E4 */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#if CMOCKA_VERSION_INT &gt;=3D CM_VERSION_INT(2, 0, 3) \</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    &amp;&amp; CMOCKA_V=
ERSION_INT &lt; CM_VERSION_INT(2, 0, 5)</span><br><span> typedef size_t ovp=
n_cmocka_line_t;</span><br><span> #else</span><br><span> typedef int ovpn_c=
mocka_line_t;</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2430?usp=3Demail">change 2430</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2430?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Ge=
rrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: ma=
ster </div>
<div style=3D"display:none"> Gerrit-Change-Id: I0af2c02204e46d4=
8fbd06c479efdd0f397206e27 </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 2430 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>=

<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-dev=
el@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--BXY2+BNfzRI=--


--===============5900385639186730133==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5900385639186730133==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5900385639186730133==--

