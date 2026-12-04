Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA32606A330
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BQg2C8B7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZD8bCBvM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=F61dNjkH;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=T3+6aqix
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bnUhmROklMYfRr2GNbj83MbSYWuSTF0r4jxmW9aF5BE=; b=BQg2C8B7ItvgHqhS8aOkDpSbdD
	NjwODXHkm+/BTnK9P/nDtV3j7OxyAKn3tWVoYGL7dFpT+bKjP9/n82rDLCeJuYOQPF5DTqxvGJ1bv
	aIcDlX6iIWpOCtREE5fBrEDyG5FnObYrHa2SQ2CHt1u7v9jIpjryxK/SytBdvnraNkUc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZQFO-000000007w4-3h0k;
	Fri, 04 Dec 2026 10:10:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZQFM-000000007vw-48wj
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:10:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cGvOjPRgpHZtx2g+ChuVeJ9oVX+lFvhb1xL3cWKfDtA=; b=ZD8bCBvMbPDEUTLDOLyC7fj+wL
 tAmfdrsC8dV2fepX4Eors9+WqeRwYCVbNSH9Qx2R2kiNT9lp2yLD1lt4j9HPEOldvNLI9MMWnmsgH
 sH1/7viaMK33+xVULfKuxYLOBOIQYx2KCEsENy56hnqCopwDf07zNrONBb1Q2RKuKVSk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cGvOjPRgpHZtx2g+ChuVeJ9oVX+lFvhb1xL3cWKfDtA=; b=F61dNjkHNXzXjjRHDYii89PD6Q
 5RHn0J2wolH9VklipQdMUEVqhTbCOCVfkiLi/xwd8034nUHci8GCFDzF0NSUkIdXkUCpXyAu142vY
 gm64dBakIQTiBMXR8pJmejqYXYv2GdGpt49LU0DCabhLWfA9b+4x8TmjytqXuNGu9H4o=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZQFJ-000000005AA-0nuP for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:10:32 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo516922f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 02:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796379023; x=1796983823; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cGvOjPRgpHZtx2g+ChuVeJ9oVX+lFvhb1xL3cWKfDtA=;
 b=T3+6aqixExqcSN1Gg+ZznSkRDePaNtC2THhJidk799jYjXRM5lz6eY67M5VlfYns+U
 m8WMIx5JQn5Dz0dKOMMeaBtAw+7LVyc6u7ygJcc8EuZolLnfhK9LPsIUoIHbjM7f5S0t
 46M5SGC2ondafTdIBkjn4d3hxsZ8Yk4+ziKvGcH3EBRA9RTgINDNcA9bpfaVzmmORS2O
 JreyZeCFaa4MKBpxQgz/wNXKDR2r+Vf72Ir2jmQeTTd48SUG7F0pq5VriCCDtIwpi3T7
 JrzYfhgIPJ6zSdm1B0h4QJYZ9K6tivwELvgwufGn2s1Y3oFIeAlqifB5fxLqLyjcxjxg
 sgzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796379023; x=1796983823;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=cGvOjPRgpHZtx2g+ChuVeJ9oVX+lFvhb1xL3cWKfDtA=;
 b=MdT2cJC0VgEqDrYKQvcM1FXpE3Tfq7etPXPiVi8+UeRcm2h5wOlMPTI7lic7CinmmG
 mOuedqg26c1yWQvE56EtGx43X8avX2zwsOX7C/0f6ctzjumKUrwb8Yq9jL0LcrvEAkcg
 tVTqoBbkc7qdIFgqp8LI2SGALqxC8FDQblcyKkOnVF4qIY+RjrXTi18rzXdRRd60Hool
 yTYlsG4HOennxxRcFUUVCrwAWd+m1RDF8IA0xg1Ydv3Z3jpY+45jRYX+VEpssJ6LQsJl
 EwCrpofx9pcBEZ+wJQVM+uLQP/iTX+dMoBSmgNgZEVZEHYqdaMcP/W+TUM2GeX3j0NF9
 e1Ww==
X-Forwarded-Encrypted: i=1;
 AL+hErH3C1mYvSou3Are/AX+pQaVk0RyZJweu6nNJlo+ooJuyRShhTnT1vA8cglS0Wdhf3mWoyOIXnpD2HpHYHBl@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/h1AxTs1csGKeJuBOhlZUca/QR2+eQ5WXNQF9kqYV3XqQ9A6g2
 4I6PGjRKIc8T+zmzX1lBId3MeLobBQMmQH7q2YPE7ul2yaoC7n/EDexjEAoteTks72az4OPuEkJ
 XzQcyL/PYaDttHm3x9VoBXOf9t3vCvm1mZ01tC3Xc4DoctKtqYMWvGGWafoC8nKVrJ6Y5
X-Gm-Gg: AZFdTZchGWdlRC3FmnFT0HSnIrcgzqIKOpvEI8wbVmqo2VTj6ApXLZHPfJMITNmpGyR
 FIfNt6bJDg0i5r6x6WcmtuDu3ynf9kaJiBaKtugAtHpTa1USLiyWDfbieS+XPVeftcBvmf+51Ni
 NSdGz4NrOhdKfmo0kuFGxGu6GC56PTEz7SYw6KoQQ/PFB6c64fsxNUN38XPYyNCNatL5be2EhQZ
 1lp87cCQos9rrj5/uzUI0rZzQuqDmGdIDISxxRZUWwbKcOECNPCTol3EgFsxhzdVVssovHxx5iJ
 8xfN8jKdf1h4vQL54/EzT/64GE7pejDueG6/8NqaKGmm+bDdyddeI1vQk1YXAhmqmpttUKrpZzk
 zX/MzUMYP6Jup0W21rHYaaonTdbJIBcYC6rm+MfAAGVlacOjbBLN4KFdIdYyGCakYRY7bJ69dgT
 NlTPPvOXVkPOsdQUSRfHmO2xI+YFXPfVpiMOMtYMmzmehKdD2eI8MXHK7obGFlEgCLB/SpCSaq2
 inyp4/5BlvfGVQeL9fbjsGk/I7rFPhB3Ay6PjxGx42W0BTU5NmOVVNcA5YVW+xd0Q0V4AKqDu0J
 LqSSk6RKqfD64KKsZIEnJJhwWZZJwRl96o22qOBndUey6qFalgEpk6jme+urqXNjKSQ5ruZEYE+
 vbybwfJLnI5hhTLQzp1W5qXsKCwTKSG22xq7ykKC2prQgg5z4rtsHiRSepnp7bR8Sj9AUimodH8
 gvfREZr48ViiIfmg==
X-Received: by 2002:a05:6000:18a5:b0:4b8:6c3e:95f5 with SMTP id
 ffacd0b85a97d-4cf4cb7f9fbmr10873034f8f.30.1796379022434; 
 Fri, 04 Dec 2026 02:10:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0d4sm4604984f8f.29.2026.12.04.02.10.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 02:10:22 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 10:10:21 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768
X-Gerrit-Change-Number: 2404
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2404?usp=email>
X-Gerrit-Commit: 500ade1f86760c7a83f49889c6b79996c74e5c05
In-Reply-To: <gerrit.1796306907000.Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768@gerrit.openvpn.net>
References: <gerrit.1796306907000.Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzA2OTA3MDAwLklkYWRiZmRmYzRjMTE5MGFhOGU2MTMzZmM4MWE3Yzk3ZThhZWU5NzY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <65d5a1c4541482c960404f929c9441a6b59ecc73-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZQFJ-000000005AA-0nuP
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2966143867414057271=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2966143867414057271==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="GYZFCBP2tZ4="; charset=UTF-8

--GYZFCBP2tZ4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2404?usp=3Demail )

Change subject: Changes: Fix some typos and=
 syntax issues in 2=2E7=2E10 description
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

Changes: Fix some typos and syntax issues in 2=
=2E7=2E10 description

- Fix several typos reported by Razvan Cojocaru
- Fi=
x a problem with unquoted < > breaking conversion
  to HTML=2E Reported by =
@albert-github=2E

Github: Fixes OpenVPN/openvpn#1171
Change-Id: Idadbfdfc4=
c1190aa8e6133fc81a7c97e8aee9768
Signed-off-by: Frank Lichtenheld <frank@lic=
htenheld=2Ecom>
Acked-by: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit URL=
: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2404
Message-Id: <202612031414=
01=2E32384-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom=
/openvpn-devel@lists=2Esourceforge=2Enet/msg42414=2Ehtml
Signed-off-by: Ger=
t Doering <gert@greenie=2Emuc=2Ede>
---
M Changes=2Emd
1 file changed, 5 in=
sertions(+), 5 deletions(-)




diff --git a/Changes=2Emd b/Changes=2Emd
in=
dex 08ed672=2E=2Ead4f695 100644
--- a/Changes=2Emd
+++ b/Changes=2Emd
@@ -1=
0,7 +10,7 @@
   (Issue found & fix provided by Razvan Cojocaru <razvanc@mai=
lbox=2Eorg>)
 
 - avoid CPU starvation bug in TLS handshake on mbedTLS buil=
ds when
-  receiving oversized certificiates (CVE-2026-135412)=2E
+  receiv=
ing oversized certificates (CVE-2026-135412)=2E
 
   (Issue reported by Art=
urs Parker and Jim Biniyaz, ResilientX Security,
    tracked in Github: Ope=
nVPN/openvpn-private-issues#187)
@@ -36,7 +36,7 @@
 
 - dco: fix handling o=
f "status" command on the management-interface
   during a reconnect with n=
o active c2=2Etls_multi=2E  In some circumstances
-  it would just return "=
nothing" (confusing managment clients), in
+  it would just return "nothing=
" (confusing management clients), in
   other circumstances it could trigge=
r an ASSERT() in dco_freebsd=2Ec,
   or a NULL-pointer crash in dco_linux=
=2Ec (GH OpenVPN/openvpn#1146)=2E
 
@@ -57,8 +57,8 @@
 
 - ssl_openssl: don=
't log inline CRL contents
 
-  An inline <crl-verify> config would log the=
 wrong string, ending up
-  with the full CRL in the log, not just the name=
 / <<inline>> tag
+  An inline `<crl-verify>` config would log the wrong st=
ring, ending up
+  with the full CRL in the log, not just the name / `<<inl=
ine>>` tag
 
 - route: initialize the table of block-local routes
 
@@ -72,=
7 +72,7 @@
   are now always rejected (CVE-2026-135412 fix) - this is unlik=
ely to have
   negative effects, as RFC5280 forbids "more than 20" already=
=2E
 
-- implement multi-line reponses for pkcs11-id commands, bringing tho=
se
+- implement multi-line responses for pkcs11-id commands, bringing those=

   in line with the normal command/response/status protocol=2E  Only activ=
ated
   for management-clients that use "version 7" management=2E
 

-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2404?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: =
openvpn
Gerrit-Branch: release/2=2E7
Gerrit-Change-Id: Idadbfdfc4c1190aa8e6=
133fc81a7c97e8aee9768
Gerrit-Change-Number: 2404
Gerrit-PatchSet: 2
Gerrit-=
Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@gree=
nie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>

--GYZFCBP2tZ4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2404?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Changes: Fix some typos and syntax=
 issues in 2=2E7=2E10 description<br><br>- Fix several typos reported by Ra=
zvan Cojocaru<br>- Fix a problem with unquoted &lt; &gt; breaking conversio=
n<br>  to HTML=2E Reported by @albert-github=2E<br><br>Github: Fixes OpenVP=
N/openvpn#1171<br>Change-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768<br>S=
igned-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by=
: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2404<br>Message-Id: &lt;20261203141401=2E3238=
4-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/op=
envpn-devel@lists=2Esourceforge=2Enet/msg42414=2Ehtml<br>Signed-off-by: Ger=
t Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M Changes=2Emd<br>1 fil=
e changed, 5 insertions(+), 5 deletions(-)<br><br></pre>
<pre style=3D"font=
-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/Ch=
anges=2Emd b/Changes=2Emd</span><br><span>index 08ed672=2E=2Ead4f695 100644=
</span><br><span>--- a/Changes=2Emd</span><br><span>+++ b/Changes=2Emd</spa=
n><br><span>@@ -10,7 +10,7 @@</span><br><span>   (Issue found &amp; fix pro=
vided by Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;)</span><br><span> </=
span><br><span> - avoid CPU starvation bug in TLS handshake on mbedTLS buil=
ds when</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  receiving ov=
ersized certificiates (CVE-2026-135412)=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+  receiving oversized certificates (CVE-2026-135412)=
=2E</span><br><span> </span><br><span>   (Issue reported by Arturs Parker a=
nd Jim Biniyaz, ResilientX Security,</span><br><span>    tracked in Github:=
 OpenVPN/openvpn-private-issues#187)</span><br><span>@@ -36,7 +36,7 @@</spa=
n><br><span> </span><br><span> - dco: fix handling of &quot;status&quot; co=
mmand on the management-interface</span><br><span>   during a reconnect wit=
h no active c2=2Etls_multi=2E  In some circumstances</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-  it would just return &quot;nothing&quot; =
(confusing managment clients), in</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+  it would just return &quot;nothing&quot; (confusing managem=
ent clients), in</span><br><span>   other circumstances it could trigger an=
 ASSERT() in dco_freebsd=2Ec,</span><br><span>   or a NULL-pointer crash in=
 dco_linux=2Ec (GH OpenVPN/openvpn#1146)=2E</span><br><span> </span><br><sp=
an>@@ -57,8 +57,8 @@</span><br><span> </span><br><span> - ssl_openssl: don&=
#39;t log inline CRL contents</span><br><span> </span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-  An inline &lt;crl-verify&gt; config would log t=
he wrong string, ending up</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-  with the full CRL in the log, not just the name / &lt;&lt;inline&gt;=
&gt; tag</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  An inline=
 `&lt;crl-verify&gt;` config would log the wrong string, ending up</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+  with the full CRL in the l=
og, not just the name / `&lt;&lt;inline&gt;&gt;` tag</span><br><span> </spa=
n><br><span> - route: initialize the table of block-local routes</span><br>=
<span> </span><br><span>@@ -72,7 +72,7 @@</span><br><span>   are now always=
 rejected (CVE-2026-135412 fix) - this is unlikely to have</span><br><span>=
   negative effects, as RFC5280 forbids &quot;more than 20&quot; already=2E=
</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-- i=
mplement multi-line reponses for pkcs11-id commands, bringing those</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+- implement multi-line resp=
onses for pkcs11-id commands, bringing those</span><br><span>   in line wit=
h the normal command/response/status protocol=2E  Only activated</span><br>=
<span>   for management-clients that use &quot;version 7&quot; management=
=2E</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2404?usp=3Demail">change 2404</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2404?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Project: =
openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: release/2=2E7 </=
div>
<div style=3D"display:none"> Gerrit-Change-Id: Idadbfdfc4c1190aa8e6133=
fc81a7c97e8aee9768 </div>
<div style=3D"display:none"> Gerrit-Change-Number=
: 2404 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div s=
tyle=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenhel=
d=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Eso=
urceforge=2Enet&gt; </div>

</body></html>
--GYZFCBP2tZ4=--


--===============2966143867414057271==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2966143867414057271==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2966143867414057271==--

