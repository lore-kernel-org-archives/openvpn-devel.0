Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D8C606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=R4Q2zw83;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UF5sfV1Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LnRgSsVI;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Euc97R65
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q99WX5iI48o4HzInr1CYPbn9qeX4Fi/07Gqlw0SC70c=; b=R4Q2zw83BRsx+Qo2OL1/N4+QLZ
	oudpXUwGJa9oGJUKR6Q+jnPFe966xzSbo2jJXXSkQjTN+ZU+S+4CVOOq5/2/ENPLBlDWIFHrzUEK+
	X8EOw4wys6g2/ZRyWJbDFu0dL0/iB1fHuvBn+uT+Kie+pS/J2Ah3ytPkp8oprkANwMNI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdTGA-000000005uh-3VqV;
	Tue, 15 Dec 2026 14:12:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdTG9-000000005ub-1EXf
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 14:12:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7MdLt2gZIXqn120v3aLmH+rJWK/NwCUabqHvVj0zQ7c=; b=UF5sfV1QjUDTA4CI9Xu0UDfdSm
 NTgI+ARcQwIH5XnbaEYlzFer9RWhQyioPvIZuWwbjF3UdQRwXnBz2B4q2tyG9x9MXkQ77Y8X31c9F
 2Tn8CKPP0Rl8tDCEQqc4o9ir992FuFcVH7kmvhQW5QjmrItQZbSQgddhrWK29bD+fVXM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7MdLt2gZIXqn120v3aLmH+rJWK/NwCUabqHvVj0zQ7c=; b=LnRgSsVIh32MbwAmm81WlNWqtK
 ZZInDx+a2Hc9wFkwpIkQWSeWEHwTtuQmSlaLIVQ46mDms29ymCSmzTBy6frUr/bLNl8rhokfPuDGd
 zZwE7i4svYG2ekD1kEg9oHtvAoU5VZKfSPAZQQ1yiKXAPqx1S3rYQElo1GIdguPWXfRM=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdTG8-000000000Bh-2YUZ for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 14:12:05 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so622934f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 06:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797343918; x=1797948718; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7MdLt2gZIXqn120v3aLmH+rJWK/NwCUabqHvVj0zQ7c=;
 b=Euc97R65TzTF0cUEtHtGC0kwYXc9JevVL/uw7VBbZyXmvOQkMfqhjjUn1krYi+faXD
 nlZWkvYgX7xildFEzOOgS63XIxWwASmDLPJphmBiX+rGJ9DSd1cuVh9D80qoLLX9MsCS
 186mNcz3Iqw8ytUss3gObYIe/2gLNLA/7lXWXxK9jw6rieNT0rZGc7UtRIKNFrhehhWN
 YNNYs/axfZbP9QvkaUFnfsZgaNhv/zozTCYB+T5LYUs0fSZXPmKRKznPjxzCR+xKapA1
 M5n+NPMhjqOswAr741jB0QodN9Top5sIsREP9tqB9/lSvxyx4ljyb9Kgp5acpRJS0VV2
 mdhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797343918; x=1797948718;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=7MdLt2gZIXqn120v3aLmH+rJWK/NwCUabqHvVj0zQ7c=;
 b=sqjcJRtnBzKc5HLS97xY23KR2GimLNAye8quRwuhZZwb3HdtotM7lfrz2ofZJW/fle
 TGU2PMjVMIR0EY6VRQeLZEtlv1ontzaSkzTTE2X9Rlp1DxcOrWzpN+FkB6LHpMT1iqnC
 ZxF2Y9bX0dZH7e3HimHw6wVvhtQpxMsPnbcwEPGoZ32XMJ1U5hotu0MRci2n8MWdnr0q
 UuhJLOrRrMhI9jMm/e22cBW0tk3SsXR8Kky15rECJz8Vd/0fv7dCszvMkYp1cLVZWhv8
 FrWA+ZgHQ/OB5+9Txrv6h/Qa6TY2V5wwFPw1v3Ha6DsaOVzeil1RN/ddtLHYNJjDabOw
 8byQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHoBKSMbDNVPxt7cjmtoKzYY+6ILKESAdZb8ice+rZCQYmQazXoCZhrcoqkdz/YZM3IHkBy8CKxX68HmwmV@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGB7kPSpPxwSl12MIZAxlL1cQN7rXSzTkLSvBwTOf3g+/JEepet
 3W+gEtEuQ+dr5uztYm9WdGk3SYlrHqoXH2YB6uuRaBt1/0wmjPSLcyVyLND6GIht9gxJe6IjLEa
 OP0UX+fdhdBliyOCDu/M20d9pkoDk6McmbLdT8ktTf0rfAKWJvzVM0z2ROX4MGdkerjGKCzO4Pf
 VJ3eUgnA==
X-Gm-Gg: AZFdTZd9fzK5R+jPhLeadZ5XgoD+gR/JUEgNKkRlPeoaUzx3DZ4D1p09xkvFapEiLP5
 QyLna5JrX/7Grr1o8M0vhO2jxsZ1ZXw0kqUayLQvevvdl84tQfn/xV553z0Kzz4xMZ+MklSzgRu
 mtAdvev4fPNOk96Xu1toCH9OvjptWsgN3BFreZvHGgjWUS7+95Iq56JSNm9Pg1GNzdyUYbn/dCQ
 5gVdj71O8BtGqK9se2NSJyit9d6/FpPBccWzoR7lcBqW4IJCBAgu7mMcr8XUnaD9DqPP3/oM5pQ
 91MVG9mFNDfkIsKoddG8oWX7XroiSaguavuq+EPKQmI0+TVm7cyFsL4hdcdmGRaPRrRgkU+fNKr
 RDiKlSnzW6fYcUD9cZolwSoV6laIL4syewq3iVptQ2QcwAX0kju7g9qMiPdmmy+LZFJlYY99A6m
 IDuFhdyiIB+mYZJ2l1nmFD9ekmTWr/ioCCKgsZiCy5ViAgo683ugpAfA9JAYCmVLm4/rNTvaQh2
 tG0IJCgwgilDYHCPdAb9bLEVM/zIrnpxlTC6QhctlVE/9FKRS0wuhgvWNdBANIMt+nU4SfkRR06
 nzbe3epywyc2ryOJ2HzAxk+XRuXv6LEhHeTZvPrTWd7XRdkqQqNW2nywQPActmVXUlnzo03W7I4
 Uh0n3kfbt6P+tMIebPuS3E8EH/sebKqWbKrVLAuQqqfrfvIxVSiw+/HqXNTYyCuUEXlvUE+Fsez
 WiqxGhSHhL3RG/ntn9LbEY9b5DpV+r+I5Zxwmm2X8=
X-Received: by 2002:a05:6000:4907:b0:4cd:ce7d:f3c with SMTP id
 ffacd0b85a97d-4e924c51b39mr4420448f8f.9.1797343917394; 
 Tue, 15 Dec 2026 06:11:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm3854676f8f.15.2026.12.15.06.11.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:11:57 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 14:11:56 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I0af2c02204e46d48fbd06c479efdd0f397206e27
X-Gerrit-Change-Number: 2430
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2430?usp=email>
X-Gerrit-Commit: 92201cadc41a0ff8a171be3011836bf6a5345597
In-Reply-To: <gerrit.1797269930000.I0af2c02204e46d48fbd06c479efdd0f397206e27@gerrit.openvpn.net>
References: <gerrit.1797269930000.I0af2c02204e46d48fbd06c479efdd0f397206e27@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY5OTMwMDAwLkkwYWYyYzAyMjA0ZTQ2ZDQ4ZmJkMDZjNDc5ZWZkZDBmMzk3MjA2ZTI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <210fd5087db551ff198c8cf0414b2c463d24cb72-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdTG8-000000000Bh-2YUZ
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5943382574606768475=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5943382574606768475==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qroHUvIYBWs="; charset=UTF-8

--qroHUvIYBWs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2430?usp=3Demail )

Change subject: unit_tests: Fix build with =
CMocka 2=2E0=2E5
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

unit_tests: Fix build with CMocka 2=2E0=2E5

CMocka 2=2E0=2E5 reverted=
 the line argument of mock_assert() to int,
so use size_t only for 2=2E0=2E=
3 and 2=2E0=2E4=2E

Change-Id: I0af2c02204e46d48fbd06c479efdd0f397206e27
Si=
gned-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Frank Lichte=
nheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2430
Message-Id: <20261215123837=2E28085-1-gert@greenie=2Emuc=
=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcefo=
rge=2Enet/msg42705=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=
=2Ede>
---
M tests/unit_tests/openvpn/test_common=2Eh
1 file changed, 3 ins=
ertions(+), 2 deletions(-)




diff --git a/tests/unit_tests/openvpn/test_c=
ommon=2Eh b/tests/unit_tests/openvpn/test_common=2Eh
index e8bdf88=2E=2E970=
aea1 100644
--- a/tests/unit_tests/openvpn/test_common=2Eh
+++ b/tests/unit=
_tests/openvpn/test_common=2Eh
@@ -61,8 +61,9 @@
 
 #include <cmocka_versio=
n=2Eh>
 
-/* handle differences in different 2=2Ex versions */
-#if CMOCKA_=
VERSION_INT >=3D CM_VERSION_INT(2, 0, 3)
+/* mock_assert() takes a size_t l=
ine only in 2=2E0=2E3 and 2=2E0=2E4 */
+#if CMOCKA_VERSION_INT >=3D CM_VERS=
ION_INT(2, 0, 3) \
+    && CMOCKA_VERSION_INT < CM_VERSION_INT(2, 0, 5)
 ty=
pedef size_t ovpn_cmocka_line_t;
 #else
 typedef int ovpn_cmocka_line_t;

-=
- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2430?usp=3Dema=
il
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Pr=
oject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I0af2c02204e46d48fbd=
06c479efdd0f397206e27
Gerrit-Change-Number: 2430
Gerrit-PatchSet: 2
Gerrit-=
Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <fra=
nk@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>

--qroHUvIYBWs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2430?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">unit_tests: Fix build with CMocka =
2=2E0=2E5<br><br>CMocka 2=2E0=2E5 reverted the line argument of mock_assert=
() to int,<br>so use size_t only for 2=2E0=2E3 and 2=2E0=2E4=2E<br><br>Chan=
ge-Id: I0af2c02204e46d48fbd06c479efdd0f397206e27<br>Signed-off-by: Razvan C=
ojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Frank Lichtenheld &lt;fr=
ank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2430<br>Message-Id: &lt;20261215123837=2E28085-1-gert@greenie=2Emu=
c=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Es=
ourceforge=2Enet/msg42705=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@gr=
eenie=2Emuc=2Ede&gt;<br>---<br>M tests/unit_tests/openvpn/test_common=2Eh<b=
r>1 file changed, 3 insertions(+), 2 deletions(-)<br><br></pre>
<pre style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --=
git a/tests/unit_tests/openvpn/test_common=2Eh b/tests/unit_tests/openvpn/t=
est_common=2Eh</span><br><span>index e8bdf88=2E=2E970aea1 100644</span><br>=
<span>--- a/tests/unit_tests/openvpn/test_common=2Eh</span><br><span>+++ b/=
tests/unit_tests/openvpn/test_common=2Eh</span><br><span>@@ -61,8 +61,9 @@<=
/span><br><span> </span><br><span> #include &lt;cmocka_version=2Eh&gt;</spa=
n><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* handl=
e differences in different 2=2Ex versions */</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-#if CMOCKA_VERSION_INT &gt;=3D CM_VERSION_INT(2, 0, =
3)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* mock_assert() =
takes a size_t line only in 2=2E0=2E3 and 2=2E0=2E4 */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#if CMOCKA_VERSION_INT &gt;=3D CM_VERSIO=
N_INT(2, 0, 3) \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 &amp;&amp; CMOCKA_VERSION_INT &lt; CM_VERSION_INT(2, 0, 5)</span><br><span=
> typedef size_t ovpn_cmocka_line_t;</span><br><span> #else</span><br><span=
> typedef int ovpn_cmocka_line_t;</span><br></pre><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2430?usp=3Demail">change 243=
0</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2430?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D"disp=
lay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerr=
it-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I0a=
f2c02204e46d48fbd06c479efdd0f397206e27 </div>
<div style=3D"display:none"> =
Gerrit-Change-Number: 2430 </div>
<div style=3D"display:none"> Gerrit-Patch=
Set: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojoca=
ru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenhel=
d=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--qroHUvIYBWs=--


--===============5943382574606768475==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5943382574606768475==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5943382574606768475==--

