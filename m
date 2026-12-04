Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB29606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DifqDoD8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JqFmuQa/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kdJUloKA;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gFM6yV07
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NqCbCH4HTs560UlmJbSC3KeV4Nqchu9CQ803mFMKMuw=; b=DifqDoD8Xtrc3RSgC5X28ZJqeT
	CgLvJWxMJK5qtN1RqdwFSe9njtci2+gC/ZqkiiNObf7rOOCMthzX9jBgHWHiBjpwdJQ9OrK3BF++n
	M2exQ8gEpzns95LU9nVdWAmYrV5YaBQlDxlaFzKi7w1gU0K6u+6iLtuIZovep6xmlIFA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZQFL-000000002OZ-3itS;
	Fri, 04 Dec 2026 10:10:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZQFK-000000002OJ-0ign
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:10:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DR8f9uv5/Hz9956ew53LXkfdbqXr7DE5SEnIj96t5kU=; b=JqFmuQa/pbPdgO+7JFhhUFYO9T
 CLsPont1kxuIhTglYrRQkKyHdEN/dcaN18HKYkKohub2FclBredZ8iYpFTEd6GRfW5VhbiUXBZXwz
 WyCTvdz3FAWvUXpSfmvZFwGeNg0mK2gL1REBUxTPKMSBO2uLTclwBKaWIrYELq5wDv0s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DR8f9uv5/Hz9956ew53LXkfdbqXr7DE5SEnIj96t5kU=; b=kdJUloKAkLWf8Y8oQrVGpxVYKf
 0KT6zgpqnah947GV0CcxkmEglg2C2ECFeQ3TOX0bqdX0Ux+pHjLbGBMCuA2wE9psJD61qf2d35dFQ
 3RhNEGI8JtsiFihhNatzw+1huLei/m7VaoIR6fw/Q5VOKCtXgy88PVW/DNQg9kCIN3Rw=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZQFI-000000003kK-21Bt for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:10:30 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-491846221ffso635777f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 02:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796379022; x=1796983822; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DR8f9uv5/Hz9956ew53LXkfdbqXr7DE5SEnIj96t5kU=;
 b=gFM6yV07QkOBv2Mpn4YjdYEy5cw9PIWOKrm4S6bSeqidV4uRRi7VbDBBis/FX6Gr8C
 AinysNAXALYW12LJtHwv73VPyvHfo4aL2ONGOM+GdmhP82zaK0dt8hRS2eW0Q7hto80o
 XEgK4QsET0FBnh/G/4cWgrvOr/2dvKTJUm9aAcklie0x0m/Nw02dENIyCQv5/Rb4fqva
 dLk7/tsz1xBLMVSQSxCly8jfb8Yul+5LLbDcWwd/d8QhXdP/pQTWNcmoFQl3jKyHrJvp
 wUzIvOUl7MycyR3whBBasZPk0ehhp+fwuftXK6veZ3yqe59RAFNGNXvgTfw5Eha+MBWX
 wbeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796379022; x=1796983822;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=DR8f9uv5/Hz9956ew53LXkfdbqXr7DE5SEnIj96t5kU=;
 b=DVBBDWJNuXjl4sYYXfkwtiYA1OE3drfji9OHILjQwFCHSvItXKWPrd5xNPbv9LkG0l
 VZP/VZN5E1U6OfIQWeq+zs3QIsnn4ZGUDN3OHRh4Ut355LTttNm9CnULMyup8HWcs6qT
 sreJVC7SD/S8aLCsV8SshvVBTvDLq658dft/rjBO3xMAQLAevm2f3G2Cd5MRZtu//oEJ
 vQRSwA/Wfj/dZNUFuzMnEDYrgvxqVRQePGdkqXzTiQHaGJs8+iTGY3/tm/+HH7uU3/Wu
 W01NMENT9Rvu5e8ko2s2s7+/cPdHz+10gtum8LgosHbHDl5Vk4Nklk+LlV6nX4iFnG6G
 WPtw==
X-Gm-Message-State: APuU4Z+YpKsYz4fjkEF9tcdgPiULYDmw08QreC1E+ZSBMS3eu+u3lFVu
 /UhDA2gKlgpoIUHps1xd0xbbIgiR2W2umGkjUQ9OLa3vjKE+WfokzdMbJQQ3PCcfJmve6wHuHtE
 ziDPBzuOyvBPYtr6ceHDi0S9chjQ34bBHEvmz1Go6twJq8vRUBlyICkMUaSr6th2e/EHMIrmpeT
 7SmwNrmw==
X-Gm-Gg: AZFdTZdoHaIP7KfrjO2xw3pq9LCAioHP+nzmPfGMJQvQvvu80hLN75vu0jI3sh1hldn
 aqbr1NuiD0oWRhyt0LT4pDZ+httCPtG5Wpl3m27jVflUPZyp/UeXK+HaE0T/oS0nMGjADX8FVCr
 SDg41EwiSm3Rd+TpQFlpYXrxtmRMk8ZlB7bS+b1lO7t8XTFSDhmsUV39/+mdaodvDq+RelIadTA
 1o0driebuyLBWORKThI4sn2T0thTONxk3sURQYPGazCoWmas5XRe+fV5E2Vz96HyjtSLq3N5ZmD
 kqLkLZU3T1lX8U7TVPj9QEspuVn+I+AlDH7712KuGBRmO+NLKxcApF4cc2OVwWvt7oHsCTnZbIG
 OVUsZ9uvQaIw6925Q0V4LRCmux0jr2fAW366zaRd9yt/H9RUNNeAThNHTQypAiLzV3SqXe00PRS
 XpHc61j8lUa/JqBbweqza2SViDFtZq2usGT/9+5bWaUPu7b35mys8egVDrO3paCDNeVzyGePJXM
 mo1xniao/Be6qSu2GZsRdPlyJEWtrYEBqPk1277kZMLDYq18wexk5CyeE8HqxiklaZGgpkfAYov
 SzMQtyrRcaH878s1Y2KF1gM3eAs2fTqR14SfC6CDT28gQQkDAPW8B9Rf9x9QBQ4bzF30NKgLJqF
 8LD43OEOuRRqv/7lfP/wyiOlmslxg/qJP/fiahxmNTuvqRdpClDxSf0/Yz8LextinQFR33n3ORo
 QEWqaFSjjyPqH5dQ==
X-Received: by 2002:a05:6000:18a5:b0:4b9:8ac3:f5fa with SMTP id
 ffacd0b85a97d-4d1ec16d4b7mr2922877f8f.48.1796379021793; 
 Fri, 04 Dec 2026 02:10:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174d08a6fsm4465451f8f.56.2026.12.04.02.10.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 02:10:21 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 10:10:20 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768
X-Gerrit-Change-Number: 2404
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2404?usp=email>
X-Gerrit-Commit: 500ade1f86760c7a83f49889c6b79996c74e5c05
In-Reply-To: <gerrit.1796306907000.Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768@gerrit.openvpn.net>
References: <gerrit.1796306907000.Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzA2OTA3MDAwLklkYWRiZmRmYzRjMTE5MGFhOGU2MTMzZmM4MWE3Yzk3ZThhZWU5NzY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <65d5a1c4541482c960404f929c9441a6b59ecc73-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZQFI-000000003kK-21Bt
Subject: [Openvpn-devel] [S] Change in openvpn[release/2.7]: Changes: Fix
 some typos and syntax issues in 2.7.10 description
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2218896758622550377=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2218896758622550377==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="CYemyZ4xghk="; charset=UTF-8

--CYemyZ4xghk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
404?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by Arne Schwabe, Code-Review+2 by Gert Doering


Change subjec=
t: Changes: Fix some typos and syntax issues in 2=2E7=2E10 description
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Changes: Fix som=
e typos and syntax issues in 2=2E7=2E10 description

- Fix several typos re=
ported by Razvan Cojocaru
- Fix a problem with unquoted < > breaking conver=
sion
  to HTML=2E Reported by @albert-github=2E

Github: Fixes OpenVPN/open=
vpn#1171
Change-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768
Signed-off-by=
: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Gert Doering <gert@=
greenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2404
Message-Id: <20261203141401=2E32384-1-gert@greenie=2Emuc=2Ede>
URL: ht=
tps://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg4=
2414=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M Cha=
nges=2Emd
1 file changed, 5 insertions(+), 5 deletions(-)


  git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/04/2404/2

diff --git a=
/Changes=2Emd b/Changes=2Emd
index 08ed672=2E=2Ead4f695 100644
--- a/Change=
s=2Emd
+++ b/Changes=2Emd
@@ -10,7 +10,7 @@
   (Issue found & fix provided =
by Razvan Cojocaru <razvanc@mailbox=2Eorg>)
 
 - avoid CPU starvation bug i=
n TLS handshake on mbedTLS builds when
-  receiving oversized certificiates=
 (CVE-2026-135412)=2E
+  receiving oversized certificates (CVE-2026-135412)=
=2E
 
   (Issue reported by Arturs Parker and Jim Biniyaz, ResilientX Secur=
ity,
    tracked in Github: OpenVPN/openvpn-private-issues#187)
@@ -36,7 +3=
6,7 @@
 
 - dco: fix handling of "status" command on the management-interfa=
ce
   during a reconnect with no active c2=2Etls_multi=2E  In some circumst=
ances
-  it would just return "nothing" (confusing managment clients), in
+=
  it would just return "nothing" (confusing management clients), in
   othe=
r circumstances it could trigger an ASSERT() in dco_freebsd=2Ec,
   or a NU=
LL-pointer crash in dco_linux=2Ec (GH OpenVPN/openvpn#1146)=2E
 
@@ -57,8 +=
57,8 @@
 
 - ssl_openssl: don't log inline CRL contents
 
-  An inline <crl=
-verify> config would log the wrong string, ending up
-  with the full CRL =
in the log, not just the name / <<inline>> tag
+  An inline `<crl-verify>` =
config would log the wrong string, ending up
+  with the full CRL in the lo=
g, not just the name / `<<inline>>` tag
 
 - route: initialize the table of=
 block-local routes
 
@@ -72,7 +72,7 @@
   are now always rejected (CVE-202=
6-135412 fix) - this is unlikely to have
   negative effects, as RFC5280 fo=
rbids "more than 20" already=2E
 
-- implement multi-line reponses for pkcs=
11-id commands, bringing those
+- implement multi-line responses for pkcs11=
-id commands, bringing those
   in line with the normal command/response/st=
atus protocol=2E  Only activated
   for management-clients that use "versio=
n 7" management=2E
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2404?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E7
Gerri=
t-Change-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768
Gerrit-Change-Number=
: 2404
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenhel=
d=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <=
openvpn-devel@lists=2Esourceforge=2Enet>

--CYemyZ4xghk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2404?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by Arne Schwabe, Code-Review+2 by Gert =
Doering</p><pre class=3D"blocks" style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;">Changes: Fix some typos and syntax issues in 2=2E7=
=2E10 description<br><br>- Fix several typos reported by Razvan Cojocaru<br=
>- Fix a problem with unquoted &lt; &gt; breaking conversion<br>  to HTML=
=2E Reported by @albert-github=2E<br><br>Github: Fixes OpenVPN/openvpn#1171=
<br>Change-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768<br>Signed-off-by: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Gert Doering=
 &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2404<br>Message-Id: &lt;20261203141401=2E32384-1-gert@green=
ie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@li=
sts=2Esourceforge=2Enet/msg42414=2Ehtml<br>Signed-off-by: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt;<br>---<br>M Changes=2Emd<br>1 file changed, 5 i=
nsertions(+), 5 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerr=
it=2Eopenvpn=2Enet:29418/openvpn refs/changes/04/2404/2</pre><pre style=3D"=
font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git =
a/Changes=2Emd b/Changes=2Emd</span><br><span>index 08ed672=2E=2Ead4f695 10=
0644</span><br><span>--- a/Changes=2Emd</span><br><span>+++ b/Changes=2Emd<=
/span><br><span>@@ -10,7 +10,7 @@</span><br><span>   (Issue found &amp; fix=
 provided by Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;)</span><br><span=
> </span><br><span> - avoid CPU starvation bug in TLS handshake on mbedTLS =
builds when</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  receivin=
g oversized certificiates (CVE-2026-135412)=2E</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+  receiving oversized certificates (CVE-2026-135=
412)=2E</span><br><span> </span><br><span>   (Issue reported by Arturs Park=
er and Jim Biniyaz, ResilientX Security,</span><br><span>    tracked in Git=
hub: OpenVPN/openvpn-private-issues#187)</span><br><span>@@ -36,7 +36,7 @@<=
/span><br><span> </span><br><span> - dco: fix handling of &quot;status&quot=
; command on the management-interface</span><br><span>   during a reconnect=
 with no active c2=2Etls_multi=2E  In some circumstances</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-  it would just return &quot;nothing&quo=
t; (confusing managment clients), in</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+  it would just return &quot;nothing&quot; (confusing mana=
gement clients), in</span><br><span>   other circumstances it could trigger=
 an ASSERT() in dco_freebsd=2Ec,</span><br><span>   or a NULL-pointer crash=
 in dco_linux=2Ec (GH OpenVPN/openvpn#1146)=2E</span><br><span> </span><br>=
<span>@@ -57,8 +57,8 @@</span><br><span> </span><br><span> - ssl_openssl: d=
on&#39;t log inline CRL contents</span><br><span> </span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-  An inline &lt;crl-verify&gt; config would lo=
g the wrong string, ending up</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-  with the full CRL in the log, not just the name / &lt;&lt;inline&=
gt;&gt; tag</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  An inl=
ine `&lt;crl-verify&gt;` config would log the wrong string, ending up</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+  with the full CRL in th=
e log, not just the name / `&lt;&lt;inline&gt;&gt;` tag</span><br><span> </=
span><br><span> - route: initialize the table of block-local routes</span><=
br><span> </span><br><span>@@ -72,7 +72,7 @@</span><br><span>   are now alw=
ays rejected (CVE-2026-135412 fix) - this is unlikely to have</span><br><sp=
an>   negative effects, as RFC5280 forbids &quot;more than 20&quot; already=
=2E</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
- implement multi-line reponses for pkcs11-id commands, bringing those</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+- implement multi-line r=
esponses for pkcs11-id commands, bringing those</span><br><span>   in line =
with the normal command/response/status protocol=2E  Only activated</span><=
br><span>   for management-clients that use &quot;version 7&quot; managemen=
t=2E</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2404?usp=3Demail">change 2404</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2404?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: release/2=
=2E7 </div>
<div style=3D"display:none"> Gerrit-Change-Id: Idadbfdfc4c1190a=
a8e6133fc81a7c97e8aee9768 </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 2404 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>=

<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lic=
htenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
=
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lis=
ts=2Esourceforge=2Enet&gt; </div>

</body></html>
--CYemyZ4xghk=--


--===============2218896758622550377==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2218896758622550377==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2218896758622550377==--

