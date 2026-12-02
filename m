Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A26606A336
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jDHB0OVN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Az9nWX6w;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=R3WGR2fg;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QwbR5Wj2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8/1cfyODmtK3M1T/niCwN4VsW8zPeKV+n1EwX/cn1Ac=; b=jDHB0OVN8Uq6cLI6qTZCwUboAy
	xTLpFmzJrnRWwLvOUbcIX7OPn4dLg/HBihImtc+yy68RNACFPK+Hy9LkdDGWW3eZR68ti7JwFp0av
	pNaaeRGEtEvY6RSevx94JvmNsQq6rQGERQBLdx8ll1llJJY/B5Y+/UEAJHAapifchNEo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYfsc-000000001E8-3PwF;
	Wed, 02 Dec 2026 08:39:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYfsa-000000001E0-3aNK
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:39:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OxaZkuhh0H4S+2UhwXrUdmLee08PEd2whvNI1iPnKF0=; b=Az9nWX6wCOkN70xwHTa67qNhjT
 yYFuFaKgX7/lkQvuKJaZWvazI2GGaKN2wRFR4h4JF6OepAWnEFGJw5udFJ2I2IB1r2aacmj+1JZ0p
 8dZ73Lv+c4pbNmjreuLqzfae6wGvgkyES0dBbPCp0DdYZimZEMlpVIbewIE4tcm5gmgY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OxaZkuhh0H4S+2UhwXrUdmLee08PEd2whvNI1iPnKF0=; b=R3WGR2fgfM6qeQfn9AW1a1MmzS
 36ZpkpxIkf/PpaylDsPY7yuyniAxRbMwLal1WQrrEboIUH+3aU2N4IUnwz2iTs2PUgFm41hArsB2v
 GTaHtvNG29iUNLGeCjZChGoEfeEb4cauAQ460CsZhwuPtSyySK6kYS1tqYOQCNkl7M4E=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYfsY-000000000Qw-2syF for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:39:56 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so7553093f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 00:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796200788; x=1796805588; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OxaZkuhh0H4S+2UhwXrUdmLee08PEd2whvNI1iPnKF0=;
 b=QwbR5Wj2c6r0IRMyBL0+aueYVd6QsSRcD4TOv9yBRzjP+syze1eEtFTdgp0m2HrYX6
 vSpwgayUZYIMxhAKRFh0Bfa0NoErzhL8WeRLR70nALPXylST8DZynMl/umqsE08udBEJ
 8NiElX3GpiazXeOxeorOhmhOt6XpqbR+09J/K4TXqYJAMMGrhs908u3kxZ7RSRXW3fGp
 8JvfTF359QE6QlsFSPFYL3JbaBDNTA+ZSD7RefWUESLtiKZhDYFYO5RUQcmwL7Cn5C4c
 WxzJscz8DMerZrEIKDC0nh7D0n9qQwG6NNxBEQFmHQBTD1QusCJbB03hSAXbJi4sMfnW
 m3FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200788; x=1796805588;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=OxaZkuhh0H4S+2UhwXrUdmLee08PEd2whvNI1iPnKF0=;
 b=pI9V1wvU1Rh/eKTkg3rMdJJcgnqQB+ZbcJqFdUAotNhDiZEp3JUs7RtHNRnrWPpQ24
 JlDwxrxQS3b7jKsBxPZE2GOndFObnhwYppSAV+I6kZ2IQjPG45kh5GHJZtxzkKw9sgiR
 bFVZYEiI8fovtvTJvdXUNMCCWSpNaUS/7Q1kx5gKylyIS1Svw9tmiidUr8/rroQ7LbeN
 uEQinhdgHmYlncRWxnXhvYcozjbpDaIedHPSHlr74OcVlqCnetrVmLkaKfLAmcMc/aX9
 a8mtqk8Zs9BshhpxA5BgngDMZoI5AdrykDaPGcnlvupyg3IxpJi1CUz1lsL5FyJrPstN
 ckRw==
X-Gm-Message-State: APuU4Z93rxmvsK1F+bHV5UgG42xZ/NtFH4A59sjrBGtxX1W+EFQ+CBto
 ZyO+E2/NzFm1a9E/cdLl4WliCTI8VmuPV9zUJRgVp84S86cZBnMzVbHIB2iQTnNgSQEAN+k3j5z
 KDOAd6Sa4JVki3I86b66W8NB/3h/LaJTqg06nDfKsi3EAXZzkME9p6Jiq0uX+44IvHc/G
X-Gm-Gg: AZFdTZeWwxgU+0Xc9jiomw5jx/BktmebnQMBuwccDto6HlEvJjhuui0A+GeQ8jVgbpa
 SDeR9WSEJIHulqzAwbQlll3JxRM9ehxsCBHclFx+N0mT2RbKZj6TOl11VhZiwmMcIrywSI79uKC
 jF4Ak03+3DyLub9Do0p/OeyfOxqT3SUadB8rRCyw+p6Ux1/3HchNmVig3dyHdOc228VmfsH1h8+
 HCKBwK7r5kKFcLfvo+76cYrPE1ETdVxWeTA6FYDAcH6td4bNkHmIw7oWr48BjkDrtM85JultFp/
 gG3tCZ4P9hRqN2unOk39yCVrnttkWqM1CIJ4zq+gaz0eqw3TFuFelUYhLvR93uJXTLLZSJSadUv
 SOj96NRKwVaTHnG50bnzdA1cuu5VQuGB1t802WmhhhFzEV5RJiAXAKgiSPgPfqfj4MpyMsGW0Wz
 tz4VaHo8MhqCpef8AveQ9Jp/M8zIBgWaXR0ws4vpX7VXhYMfF5IMr7aRdl4XAVyJdnmjofJva4b
 5NV/enOW1v8m+TPWij6pnrM0A4kmUWZpTi1YKT8lWQF0tjssiu1x4sdw2yj+kgPUb0kQGf338fZ
 j/4gkVUb6/BYNY1I13BcAQFmIQ1wIMIQw9iMBaY3w9UdqHfnY8ff+i9FpV9M71u7lJE/gx5HgcM
 3Uh1gdhPckGo6i/qBKrp5FzWEEwcE4RQZ6nFKEakqqyZB4m4189DCF/AaNpL7z50/1cYdPsc2EX
 IV7iwyFuNHms7tJA==
X-Received: by 2002:a05:6000:26ca:b0:4a7:1fca:e52b with SMTP id
 ffacd0b85a97d-4abb0e469damr80399482f8f.19.1796200787867; 
 Wed, 02 Dec 2026 00:39:47 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4bef07f9e0dsm26244823f8f.53.2026.12.02.00.39.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:39:47 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 08:39:46 +0000
To: Marvin Wunderlich <opidopiopi@gmail.com>,
 Selva Nair <selva.nair@gmail.com>, Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 10
X-Gerrit-Change-Id: I09e55085cde6dbc0040e111a42128527d59832b8
X-Gerrit-Change-Number: 2148
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2148?usp=email>
X-Gerrit-Commit: 56e0abbfab0ca9bad8105db16f77efcca8b89833
In-Reply-To: <gerrit.1794059437000.I09e55085cde6dbc0040e111a42128527d59832b8@gerrit.openvpn.net>
References: <gerrit.1794059437000.I09e55085cde6dbc0040e111a42128527d59832b8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDU5NDM3MDAwLkkwOWU1NTA4NWNkZTZkYmMwMDQwZTExMWE0MjEyODUyN2Q1OTgzMmI4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0396e86b1974b4136b99ef99d513c0d63ee7ed4c-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYfsY-000000000Qw-2syF
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Implement multiline
 responses for pkcs11-id commands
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, selva.nair@gmail.com,
 opidopiopi@gmail.com, openvpn-devel@lists.sourceforge.net,
 frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1329455213902043592=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1329455213902043592==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="XRV+1K1LaUQ="; charset=UTF-8

--XRV+1K1LaUQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#10) to the change originally cr=
eated by Marvin Wunderlich=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2148?usp=3Demail )

The following approvals got outdated and were removed:
=
Build-Request+1 by Gert Doering


Change subject: Implement multiline respo=
nses for pkcs11-id commands
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

Implement multiline responses for pkcs11-id commands

Resp=
onses to the management interface commands pkcs11-id-[get|count] did
not fo=
llow the standard syntax, but instead looked like notifications=2E

Introdu=
ce a new management interface version so that clients announcing
versions >=
=3D 7 will receive responses in the new format while keeping
compatibility =
for older client versions=2E

If a client announces a management version >=
=3D 7 the responses conform to
the common multiline + END syntax=2E At the =
same time, it is now possible
to query all PKCS#11 ids using "all" or a ran=
ge from "start" to
"end" - 1=2E Failures to retrieve an id will return a pa=
rtial response
terminated by an "ERROR" message including the erroneous ind=
ex=2E
The response format for pkcs11-id-get was changed to return a comma
s=
eparated list (index,id,cert_blob) which is easier to parse=2E

Change-Id: =
I09e55085cde6dbc0040e111a42128527d59832b8
Signed-off-by: Marvin Wunderlich =
<opidopiopi@gmail=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2148
Message-Id: <20261201224313=2E17664-1-gert@greenie=2Emuc=2Ede>
UR=
L: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet=
/msg42330=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
=
M doc/management-notes=2Etxt
M src/openvpn/manage=2Ec
M src/openvpn/manage=
=2Eh
3 files changed, 164 insertions(+), 21 deletions(-)


  git pull ssh:/=
/gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/48/2148/10

diff --git a=
/doc/management-notes=2Etxt b/doc/management-notes=2Etxt
index a98b45f=2E=
=2E8c8c52e 100644
--- a/doc/management-notes=2Etxt
+++ b/doc/management-not=
es=2Etxt
@@ -617,23 +617,109 @@
 COMMAND -- pkcs11-id-count  (OpenVPN 2=2E1=
 or higher)
 ---------------------------------------------------
 
-Retriev=
e available number of certificates=2E
+Retrieve available number of PKCS#11=
 certificates=2E
+
+For management client versions <7:
+
+     pkcs11-id-co=
unt
+
+The reply is ">PKCS11ID-COUNT:<count>"=2E
 
 Example:
 
      pkcs11=
-id-count
      >PKCS11ID-COUNT:5
 
+For management client versions >=3D 7:=

+
+     pkcs11-id-count
+
+The reply is a decimal count followed by "END" =
on a separate line=2E
+
+Example:
+
+     pkcs11-id-count
+     5
+     END=

+
 COMMAND -- pkcs11-id-get  (OpenVPN 2=2E1 or higher)
 ------------------=
-------------------------------
 
+Retrieve PKCS#11 certificates=2E
+
+For =
management client versions < 7:
+
+  pkcs11-id-get <index>
+
 Retrieve cert=
ificate by index, the ID string should be provided
 as PKCS#11 identity, th=
e blob is a base 64 encoded certificate=2E
 
 Example:
 
      pkcs11-id-ge=
t 1
-     PKCS11ID-ENTRY:'1', ID:'<snip>', BLOB:'<snip>'
+     >PKCS11ID-EN=
TRY:'1', ID:'<id>', BLOB:'<blob>'
+
+For management client versions >=3D 7:=

+
+  pkcs11-id-get <index>
+  pkcs11-id-get <start> <end>
+  pkcs11-id-get=
 all
+
+Retrieve a single PKCS#11 certificate at index <index> or multiple
=
+PKCS#11 certificates from index <start> to <end>-1=2E Alternatively
+<star=
t> =3D "all" retrieves all PKCS#11 certificates=2E A comma separated
+list =
including index, PKCS#11 id and the base 64 encoded certificate
+will be re=
turned=2E If any id retrieval results in a failure, the returned
+list will=
 be partial and terminated by "ERROR: =2E=2E" instead of "END"=2E
+The "ERR=
OR" message will include the index of failure=2E
+
+Example 1:
+
+  Managem=
ent interface client sends:
+
+    pkcs11-id-get 1
+
+  OpenVPN daemon resp=
onds with:
+
+    1,<id>,<blob>
+    END
+
+Example 2:
+
+  Management inte=
rface client sends:
+
+    pkcs11-id-get 1 3
+
+  OpenVPN daemon responds w=
ith:
+
+    1,<id_a>,<blob_a>
+    2,<id_b>,<blob_b>
+    END
+
+Example 3:=

+
+  Management interface client sends:
+
+    pkcs11-id-get all
+
+  Open=
VPN daemon with 3 PKCS#11 certificates responds with:
+
+    0,<id_a>,<blob=
_a>
+    1,<id_b>,<blob_b>
+    2,<id_c>,<blob_c>
+    END
+
+Example 4:
+
=
+  Management interface client sends:
+
+    pkcs11-id-get all
+
+  OpenVPN=
 daemon with 3 PKCS#11 certificates fails to retrieve index 1
+
+    0,<id_=
a>,<blob_a>
+    ERROR: Failed to load PKCS#11 id at index: 1
+
 
 COMMAND =
-- client-auth  (OpenVPN 2=2E1 or higher)
 --------------------------------=
---------------
@@ -1240,7 +1326,7 @@
     "ERROR: [text]"=2E
 
 (2) For co=
mmands which print multiple lines of output,
-    the last line will be "EN=
D"=2E
+    the last line will be "END" or "ERROR: [text]"=2E
 
 (3) Real-ti=
me messages will be in the form ">[source]:[text]",
     where source is "C=
LIENT", "ECHO", "FATAL", "HOLD", "INFO", "LOG",
diff --git a/src/openvpn/ma=
nage=2Ec b/src/openvpn/manage=2Ec
index 37e9b75=2E=2E6adc2c4 100644
--- a/s=
rc/openvpn/manage=2Ec
+++ b/src/openvpn/manage=2Ec
@@ -74,6 +74,7 @@
     M=
CV_USERNAME_ONLY =3D 4,
     MCV_MULTILINE_PASSWORD =3D 5,
     MCV_PREFERR=
ED_USERNAME =3D 6,
+    MCV_MULTILINE_PKCS11_RESPONSE =3D 7,
 };
 
 struct =
management *management; /* GLOBAL */
@@ -120,7 +121,8 @@
     msg(M_CLIENT,=
 "pid                    : Show process ID of the current OpenVPN process=
=2E");
 #ifdef ENABLE_PKCS11
     msg(M_CLIENT, "pkcs11-id-count        : G=
et number of available PKCS#11 identities=2E");
-    msg(M_CLIENT, "pkcs11-=
id-get index    : Get PKCS#11 identity at index=2E");
+    msg(M_CLIENT, "p=
kcs11-id-get i|all [j] : Get PKCS#11 identity at index =3D i=2E");
+    msg=
(M_CLIENT, "                          For version >=3D 7 also i to j-1 or a=
ll=2E");
 #endif
     msg(M_CLIENT, "client-auth CID KID    : Authenticate =
client-id/key-id CID/KID (MULTILINE)");
     msg(M_CLIENT, "client-auth-nt =
CID KID : Authenticate client-id/key-id CID/KID");
@@ -894,26 +896,81 @@
 s=
tatic void
 man_pkcs11_id_count(const struct management *man)
 {
-    msg(M=
_CLIENT, ">PKCS11ID-COUNT:%d", pkcs11_management_id_count());
-}
-
-static =
void
-man_pkcs11_id_get(struct management *man, const int index)
-{
-    ch=
ar *id =3D NULL;
-    char *base64 =3D NULL;
-
-    if (pkcs11_management_i=
d_get(index, &id, &base64))
+    if (man->connection=2Eclient_version >=3D =
MCV_MULTILINE_PKCS11_RESPONSE)
     {
-        msg(M_CLIENT, ">PKCS11ID-ENT=
RY:'%d', ID:'%s', BLOB:'%s'", index, id, base64);
+        msg(M_CLIENT, "%=
d", pkcs11_management_id_count());
+        msg(M_CLIENT, "END");
     }
  =
   else
     {
-        msg(M_CLIENT, ">PKCS11ID-ENTRY:'%d'", index);
+    =
    msg(M_CLIENT, ">PKCS11ID-COUNT:%d", pkcs11_management_id_count());
+   =
 }
+}
+
+static void
+man_pkcs11_id_get(struct management *man, const char =
*p1, const char *p2)
+{
+    ASSERT(p1);
+
+    if ((streq(p1, "all") || p2=
 !=3D NULL) && man->connection=2Eclient_version < MCV_MULTILINE_PKCS11_RESP=
ONSE)
+    {
+        msg(M_CLIENT, "ERROR: Listing multiple ids is only su=
pported for version >=3D %d", MCV_MULTILINE_PKCS11_RESPONSE);
+        retu=
rn;
     }
 
-    free(id);
-    free(base64);
+    if (man->connection=2Ec=
lient_version >=3D MCV_MULTILINE_PKCS11_RESPONSE)
+    {
+        int count=
 =3D pkcs11_management_id_count();
+        int from =3D atoi(p1);
+       =
 int to =3D p2 ? atoi(p2) : from + 1;
+
+        if (streq(p1, "all"))
+   =
     {
+            from =3D 0;
+            to =3D count;
+        }
+
+  =
      bool error =3D false;
+        for (int i =3D from; i < min_int(to, c=
ount) && !error; i++)
+        {
+            char *id =3D NULL;
+         =
   char *base64 =3D NULL;
+
+            if (pkcs11_management_id_get(i, &i=
d, &base64))
+            {
+                msg(M_CLIENT, "%d,%s,%s", i, i=
d, base64);
+            }
+            else
+            {
+              =
  error =3D true;
+                msg(M_CLIENT, "ERROR: Failed to load PKC=
S#11 id at index: %d", i);
+            }
+            free(id);
+         =
   free(base64);
+        }
+        if (!error)
+        {
+            ms=
g(M_CLIENT, "END");
+        }
+    }
+    else
+    {
+        int index =
=3D atoi(p1);
+
+        char *id =3D NULL;
+        char *base64 =3D NULL;=

+
+        if (pkcs11_management_id_get(index, &id, &base64))
+        {
+=
            msg(M_CLIENT, ">PKCS11ID-ENTRY:'%d', ID:'%s', BLOB:'%s'", index=
, id, base64);
+        }
+        else
+        {
+            msg(M_CLIEN=
T, ">PKCS11ID-ENTRY:'%d'", index);
+        }
+        free(id);
+        f=
ree(base64);
+    }
 }
 
 #endif /* ifdef ENABLE_PKCS11 */
@@ -1813,9 +1870=
,9 @@
     }
     else if (streq(p[0], "pkcs11-id-get"))
     {
-        if=
 (man_need(p, 1, 0))
+        if (man_need(p, 1, MN_AT_LEAST))
         {
-=
            man_pkcs11_id_get(man, atoi(p[1]));
+            man_pkcs11_id_=
get(man, p[1], p[2]);
         }
     }
 #endif
diff --git a/src/openvpn/ma=
nage=2Eh b/src/openvpn/manage=2Eh
index 697f830=2E=2E7f26a35 100644
--- a/s=
rc/openvpn/manage=2Eh
+++ b/src/openvpn/manage=2Eh
@@ -50,7 +50,7 @@
 #incl=
ude "socket_util=2Eh"
 #include "mroute=2Eh"
 
-#define MANAGEMENT_VERSION =
                 6
+#define MANAGEMENT_VERSION                  7
 #define =
MANAGEMENT_N_PASSWORD_RETRIES       3
 #define MANAGEMENT_LOG_HISTORY_INITI=
AL_SIZE 100
 #define MANAGEMENT_ECHO_BUFFER_SIZE         100

-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I09e55085cde6dbc0040e111a4212=
8527d59832b8
Gerrit-Change-Number: 2148
Gerrit-PatchSet: 10
Gerrit-Owner: M=
arvin Wunderlich <opidopiopi@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichten=
held=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-=
Reviewer: Selva Nair <selva=2Enair@gmail=2Ecom>
Gerrit-CC: Yuriy Darnobyt <=
yura=2Euddr@gmail=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>

--XRV+1K1LaUQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #10</strong> to the change originally created by Mar=
vin Wunderlich=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2148?usp=3Demail">View Change</a></p><p>The following approvals got outd=
ated and were removed:
Build-Request+1 by Gert Doering</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">Imp=
lement multiline responses for pkcs11-id commands<br><br>Responses to the m=
anagement interface commands pkcs11-id-[get|count] did<br>not follow the st=
andard syntax, but instead looked like notifications=2E<br><br>Introduce a =
new management interface version so that clients announcing<br>versions &gt=
;=3D 7 will receive responses in the new format while keeping<br>compatibil=
ity for older client versions=2E<br><br>If a client announces a management =
version &gt;=3D 7 the responses conform to<br>the common multiline + END sy=
ntax=2E At the same time, it is now possible<br>to query all PKCS#11 ids us=
ing &quot;all&quot; or a range from &quot;start&quot; to<br>&quot;end&quot;=
 - 1=2E Failures to retrieve an id will return a partial response<br>termin=
ated by an &quot;ERROR&quot; message including the erroneous index=2E<br>Th=
e response format for pkcs11-id-get was changed to return a comma<br>separa=
ted list (index,id,cert_blob) which is easier to parse=2E<br><br>Change-Id:=
 I09e55085cde6dbc0040e111a42128527d59832b8<br>Signed-off-by: Marvin Wunderl=
ich &lt;opidopiopi@gmail=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2148<br>Message-Id: &lt;20261201224313=2E17664-1-gert@gr=
eenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel=
@lists=2Esourceforge=2Enet/msg42330=2Ehtml<br>Signed-off-by: Gert Doering &=
lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M doc/management-notes=2Etxt<br>M =
src/openvpn/manage=2Ec<br>M src/openvpn/manage=2Eh<br>3 files changed, 164 =
insertions(+), 21 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"=
font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://ge=
rrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/48/2148/10</pre><pre style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --=
git a/doc/management-notes=2Etxt b/doc/management-notes=2Etxt</span><br><sp=
an>index a98b45f=2E=2E8c8c52e 100644</span><br><span>--- a/doc/management-n=
otes=2Etxt</span><br><span>+++ b/doc/management-notes=2Etxt</span><br><span=
>@@ -617,23 +617,109 @@</span><br><span> COMMAND -- pkcs11-id-count  (OpenV=
PN 2=2E1 or higher)</span><br><span> --------------------------------------=
-------------</span><br><span> </span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-Retrieve available number of certificates=2E</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+Retrieve available number of PKCS#11 cer=
tificates=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+For management client vers=
ions &lt;7:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+     pkcs11-id-count</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+The reply is &quot;&gt;PKCS11ID-COUNT:&lt;cou=
nt&gt;&quot;=2E</span><br><span> </span><br><span> Example:</span><br><span=
> </span><br><span>      pkcs11-id-count</span><br><span>      &gt;PKCS11ID=
-COUNT:5</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+For management client versions &gt;=3D 7:</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+     pkcs11-id-count</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+The repl=
y is a decimal count followed by &quot;END&quot; on a separate line=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+Example:</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+     pkcs11-id-count</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+     5</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     END=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> C=
OMMAND -- pkcs11-id-get  (OpenVPN 2=2E1 or higher)</span><br><span> -------=
------------------------------------------</span><br><span> </span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+Retrieve PKCS#11 certificates=2E</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+For management client versions &lt; 7:</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+  pkcs11-id-get &lt;index&gt;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> Retrieve cer=
tificate by index, the ID string should be provided</span><br><span> as PKC=
S#11 identity, the blob is a base 64 encoded certificate=2E</span><br><span=
> </span><br><span> Example:</span><br><span> </span><br><span>      pkcs11=
-id-get 1</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     PKCS11I=
D-ENTRY:&#39;1&#39;, ID:&#39;&lt;snip&gt;&#39;, BLOB:&#39;&lt;snip&gt;&#39;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     &gt;PKCS11ID-E=
NTRY:&#39;1&#39;, ID:&#39;&lt;id&gt;&#39;, BLOB:&#39;&lt;blob&gt;&#39;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+For management client versions &gt;=3D 7:=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  pkcs11-id-get &lt;index&gt;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+  pkcs11-id-get &lt;start&gt=
; &lt;end&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  pkcs=
11-id-get all</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+Retrieve a single PKCS#11=
 certificate at index &lt;index&gt; or multiple</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+PKCS#11 certificates from index &lt;start&gt; t=
o &lt;end&gt;-1=2E Alternatively</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+&lt;start&gt; =3D &quot;all&quot; retrieves all PKCS#11 certif=
icates=2E A comma separated</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+list including index, PKCS#11 id and the base 64 encoded certificat=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+will be returned=
=2E If any id retrieval results in a failure, the returned</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+list will be partial and terminated =
by &quot;ERROR: =2E=2E&quot; instead of &quot;END&quot;=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+The &quot;ERROR&quot; message will i=
nclude the index of failure=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+Example =
1:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+  Management interface client sends:=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    pkcs11-id-get 1</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+  OpenVPN daemon responds with:</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    1,&lt;id&gt;,&lt;blob&gt;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    END</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+Example 2:=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  Management interface client sends:</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    pkcs11-id-get 1 3</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+  OpenVPN daemon responds with:</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    1,&lt;id_a&gt;,&lt;blob_a&gt;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    2,&lt;id_b&gt;,&lt;blob_b&gt;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    END</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+Example 3:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Management interfa=
ce client sends:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    pkcs11-id-get all<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  OpenVPN daemon with 3 PKCS#11 certifi=
cates responds with:</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    0,&lt;id_a&gt;=
,&lt;blob_a&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
1,&lt;id_b&gt;,&lt;blob_b&gt;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    2,&lt;id_c&gt;,&lt;blob_c&gt;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    END</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+Example=
 4:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+  Management interface client sends=
:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    pkcs11-id-get all</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+  OpenVPN daemon with 3 PKCS#11 certificates fails to =
retrieve index 1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    0,&lt;id_a&gt;,&lt=
;blob_a&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ERRO=
R: Failed to load PKCS#11 id at index: 1</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span> </span><br><span> COMMAND -- client-=
auth  (OpenVPN 2=2E1 or higher)</span><br><span> --------------------------=
---------------------</span><br><span>@@ -1240,7 +1326,7 @@</span><br><span=
>     &quot;ERROR: [text]&quot;=2E</span><br><span> </span><br><span> (2) F=
or commands which print multiple lines of output,</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    the last line will be &quot;END&quot;=2E</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    the last line will=
 be &quot;END&quot; or &quot;ERROR: [text]&quot;=2E</span><br><span> </span=
><br><span> (3) Real-time messages will be in the form &quot;&gt;[source]:[=
text]&quot;,</span><br><span>     where source is &quot;CLIENT&quot;, &quot=
;ECHO&quot;, &quot;FATAL&quot;, &quot;HOLD&quot;, &quot;INFO&quot;, &quot;L=
OG&quot;,</span><br><span>diff --git a/src/openvpn/manage=2Ec b/src/openvpn=
/manage=2Ec</span><br><span>index 37e9b75=2E=2E6adc2c4 100644</span><br><sp=
an>--- a/src/openvpn/manage=2Ec</span><br><span>+++ b/src/openvpn/manage=2E=
c</span><br><span>@@ -74,6 +74,7 @@</span><br><span>     MCV_USERNAME_ONLY =
=3D 4,</span><br><span>     MCV_MULTILINE_PASSWORD =3D 5,</span><br><span> =
    MCV_PREFERRED_USERNAME =3D 6,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    MCV_MULTILINE_PKCS11_RESPONSE =3D 7,</span><br><span> };<=
/span><br><span> </span><br><span> struct management *management; /* GLOBAL=
 */</span><br><span>@@ -120,7 +121,8 @@</span><br><span>     msg(M_CLIENT, =
&quot;pid                    : Show process ID of the current OpenVPN proce=
ss=2E&quot;);</span><br><span> #ifdef ENABLE_PKCS11</span><br><span>     ms=
g(M_CLIENT, &quot;pkcs11-id-count        : Get number of available PKCS#11 =
identities=2E&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    msg(M_CLIENT, &quot;pkcs11-id-get index    : Get PKCS#11 identity at in=
dex=2E&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    m=
sg(M_CLIENT, &quot;pkcs11-id-get i|all [j] : Get PKCS#11 identity at index =
=3D i=2E&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 msg(M_CLIENT, &quot;                          For version &gt;=3D 7 also i=
 to j-1 or all=2E&quot;);</span><br><span> #endif</span><br><span>     msg(=
M_CLIENT, &quot;client-auth CID KID    : Authenticate client-id/key-id CID/=
KID (MULTILINE)&quot;);</span><br><span>     msg(M_CLIENT, &quot;client-aut=
h-nt CID KID : Authenticate client-id/key-id CID/KID&quot;);</span><br><spa=
n>@@ -894,26 +896,81 @@</span><br><span> static void</span><br><span> man_p=
kcs11_id_count(const struct management *man)</span><br><span> {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    msg(M_CLIENT, &quot;&gt;PKCS1=
1ID-COUNT:%d&quot;, pkcs11_management_id_count());</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static void<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-man_pkcs11_id_get(stru=
ct management *man, const int index)</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    c=
har *id =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
char *base64 =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (pkcs11_manag=
ement_id_get(index, &amp;id, &amp;base64))</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    if (man-&gt;connection=2Eclient_version &gt;=3D =
MCV_MULTILINE_PKCS11_RESPONSE)</span><br><span>     {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        msg(M_CLIENT, &quot;&gt;PKCS11ID-EN=
TRY:&#39;%d&#39;, ID:&#39;%s&#39;, BLOB:&#39;%s&#39;&quot;, index, id, base=
64);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_C=
LIENT, &quot;%d&quot;, pkcs11_management_id_count());</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        msg(M_CLIENT, &quot;END&quot;);</=
span><br><span>     }</span><br><span>     else</span><br><span>     {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_CLIENT, &quo=
t;&gt;PKCS11ID-ENTRY:&#39;%d&#39;&quot;, index);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        msg(M_CLIENT, &quot;&gt;PKCS11ID-COUNT=
:%d&quot;, pkcs11_management_id_count());</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+man_pkcs11_id_get(struct management *=
man, const char *p1, const char *p2)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   ASSERT(p1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    if ((streq(p1, &quot=
;all&quot;) || p2 !=3D NULL) &amp;&amp; man-&gt;connection=2Eclient_version=
 &lt; MCV_MULTILINE_PKCS11_RESPONSE)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        msg(M_CLIENT, &quot;ERROR: Listing multiple ids is only supporte=
d for version &gt;=3D %d&quot;, MCV_MULTILINE_PKCS11_RESPONSE);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><span=
>     }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    free(id);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
free(base64);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if=
 (man-&gt;connection=2Eclient_version &gt;=3D MCV_MULTILINE_PKCS11_RESPONSE=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        int count =3D pkcs11_man=
agement_id_count();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        int from =3D atoi(p1);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        int to =3D p2 ? atoi(p2) : from + 1;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        if (streq(p1, &quot;all&quot;))</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            from =3D 0;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            to =3D count;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        bool error =3D false;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        for (int i =3D from; i &lt; min_int(to, count) &a=
mp;&amp; !error; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    char *id =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            char *base64 =3D NULL;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           if (pkcs11_management_id_get(i, &amp;id, &amp;base64))</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                msg(M_CLIENT, &quot=
;%d,%s,%s&quot;, i, id, base64);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            else</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
              error =3D true;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                msg(M_CLIENT, &quot;ERROR: Failed to load PKCS#11=
 id at index: %d&quot;, i);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            free(id);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            free(base64);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        if (!error)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  msg(M_CLIENT, &quot;END&quot;);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        int index =3D atoi(p1);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        char *id =3D NULL;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        char *base64 =3D NULL;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (pkcs11_management_id_get(inde=
x, &amp;id, &amp;base64))</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        msg(M_CLIENT, &quot;&gt;PKCS11ID-ENTRY:&#39;%d&#39;, ID:&#39;%s&#39=
;, BLOB:&#39;%s&#39;&quot;, index, id, base64);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        else</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            msg(M_CLIENT, &quot;&gt;PKCS11ID-ENTRY:&#39;%d&#39;&quot;, ind=
ex);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        free(id);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        free(base64);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span> }<=
/span><br><span> </span><br><span> #endif /* ifdef ENABLE_PKCS11 */</span><=
br><span>@@ -1813,9 +1870,9 @@</span><br><span>     }</span><br><span>     =
else if (streq(p[0], &quot;pkcs11-id-get&quot;))</span><br><span>     {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (man_need(p, 1=
, 0))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ma=
n_need(p, 1, MN_AT_LEAST))</span><br><span>         {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            man_pkcs11_id_get(man, atoi(p[1=
]));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            man=
_pkcs11_id_get(man, p[1], p[2]);</span><br><span>         }</span><br><span=
>     }</span><br><span> #endif</span><br><span>diff --git a/src/openvpn/ma=
nage=2Eh b/src/openvpn/manage=2Eh</span><br><span>index 697f830=2E=2E7f26a3=
5 100644</span><br><span>--- a/src/openvpn/manage=2Eh</span><br><span>+++ b=
/src/openvpn/manage=2Eh</span><br><span>@@ -50,7 +50,7 @@</span><br><span> =
#include &quot;socket_util=2Eh&quot;</span><br><span> #include &quot;mroute=
=2Eh&quot;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-#define MANAGEMENT_VERSION                  6</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#define MANAGEMENT_VERSION               =
   7</span><br><span> #define MANAGEMENT_N_PASSWORD_RETRIES       3</span><=
br><span> #define MANAGEMENT_LOG_HISTORY_INITIAL_SIZE 100</span><br><span> =
#define MANAGEMENT_ECHO_BUFFER_SIZE         100</span><br></pre><p>To view,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=3Dema=
il">change 2148</a>=2E To unsubscribe, or for help writing mail filters, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setting=
s</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><d=
iv itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction=
"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2148?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div>=
</div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>=

<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"=
display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ge=
rrit-Change-Id: I09e55085cde6dbc0040e111a42128527d59832b8 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2148 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 10 </div>
<div style=3D"display:none"> Gerrit-Owner=
: Marvin Wunderlich &lt;opidopiopi@gmail=2Ecom&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &l=
t;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-CC: Yuriy Darnobyt &lt;yura=2Eud=
dr@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-d=
evel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--XRV+1K1LaUQ=--


--===============1329455213902043592==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1329455213902043592==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1329455213902043592==--

