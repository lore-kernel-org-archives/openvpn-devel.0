Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D94606A69F
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Hd8PGGDm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ah+hlrHw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Tqwr0NKl;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=I7GfUYKR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mkt4Kyr3N7YXAqdGNjcB2oAJ/YQvLLkMqTQrW7tSLWE=; b=Hd8PGGDmQ8IYeVhOEEqTa0kOkv
	VIVPCVnD11+sSL3qLSkvdOQP37Bx8Aw4f8QEkgNwUivQfruInO4jQdfMpjawJ8uk4ZnDwrJqgjGAd
	9GAqyIqBHrky1carP1jfz2K2uS9Rhndn43Ks3KW/sne3N5ZTjGYlPiOg0o8CUV9V+Txk=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd43N-000000002kY-1FDH;
	Mon, 14 Dec 2026 11:17:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd43L-000000002kS-2lxd
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:17:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sFBD6Zc31h8umkN8FIcsWUo5bYw1iTwDv6qquyHWrWg=; b=ah+hlrHwHffkDwiOrpCFpq/xHW
 kLM1IJGoEPyY36b6bRqWq5p5+P83DWewkpH2Wj38ZnKul1UsOW7zttKKyyXL79thvb6JLwdu+IRYB
 ohEvaq3vYvsBmSYe17J7z5K+0BLeMgwBY74ceaYByS3UyvdN25MI4xrHPLcsln7cMXnQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sFBD6Zc31h8umkN8FIcsWUo5bYw1iTwDv6qquyHWrWg=; b=Tqwr0NKlPazQFKnOwbMfOFR4sl
 DgHtZCcs/ywG4uDuBSaQRsF9Ng3NgYPrjSYiRIM/B3FT6O9h86MzczZAfprV099kaDBUHJDUCjqSc
 xQ1EitsfbLoahMv/pnKQkIlgMclim0riHbcd4LCI2d7MLbAEOqcMyejROZCCu+d6VcaA=;
Received: from mail-ej1-f44.google.com ([209.85.218.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd43J-000000004U0-3SFL for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:17:11 +0000
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c5588e01920so442474466b.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 03:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797247023; x=1797851823; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=sFBD6Zc31h8umkN8FIcsWUo5bYw1iTwDv6qquyHWrWg=;
 b=I7GfUYKRXKuzSdMxZPc+evw5VmoVrzMqRE+jwbhC9NJ6ZjYVicaPnzc+iG1Agy1Hnq
 nVziVjQHLh4YYwuhHsFyhgGWcPNDFLV0xyuLpCQhLsVPnG9dHUf7q29kRFi15AvzNVUT
 c1RIxQL9tk1INLgFFtcfppYOBOOSnBFQsBvFAzi3JHbJEz0emZo7HFgoIvU45CmjPNlT
 LNL68PBSxUgNQQi/WOEd69ifuPVJ67geP1eni6cMWUmPk8c5oIggAZhuOc7SIDgLqkAV
 09McGYdS3vrC7nvkPgXaBNMhGa9uDdW4H+F9T2ZZLSbLHKdDCej6Hhp7lPJ3Fp+AwyB9
 0maQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797247023; x=1797851823;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=sFBD6Zc31h8umkN8FIcsWUo5bYw1iTwDv6qquyHWrWg=;
 b=tOiPUXm+MO2izK46ebR61m4hERNoLOIwvHNvqU1rm1RlU5IHGBa7mkntjj2mZ0uAZU
 iCmgmYo0CRFGejstPQMjzEgFNfyT6V3wesiATkme5/oNFM+K77Lpc24i2Qqls9Xlsixu
 27NabiwmGyv5X6H/pqCa+HpXQZJzqs2A+y171+Q2SlGDUw6tWKKtmyNcVjKHzSLssgpN
 lgIatt040UO4V8d/FxfkF3jlOlJCtavwOS64GSWccT5JOlFEi+p2ZNU0cVcpceXVbkbL
 Fvyfd61q9vKbFmpBErMwg4wTGPM/r9nPvDIzXz4S+Uw1a2TFJxASbQpR3/w8Vc/ilJP4
 RCeg==
X-Gm-Message-State: AB4q+uEnb+Xn0eVZ+UuaKGmwy+m8vzdx2ijDVPxB4GldnjB9m3PtzzHm
 ITvWQK+jDopnz13qFIAAkcmu6S8pWEDqbs2ulmrhA05AlhveEGLirQDMisZO7PYIFyeJL6Fz/xY
 sQVLbv4McADLAkGWEL7tfR9UEfPFHTQheBfMRk1qj4S2OxUS1mEyW7YMl4DZjpWXIhs+ERFFThs
 n+st+FMg==
X-Gm-Gg: AZFdTZcpQ/QvtqB4iTEVHh226xAkcgWI2HZJl8EOGFFmw31a7c3s4llqVu8INSfg3iA
 sjF8lkFTNrUO9dlgEfYlQZlTrAAhv23mjf8fxh3sNcHPu/sGw0tWCjJ3KwXu3HhsWyPJtVDmvVd
 Koq5rnqsXPGbmrds0jIuTFwzI4/R8iVUVrthopyGbNOHUKzEhLhMjfm9gnxi+94smTmwQoqP6s5
 YDQMasjX+CBhB++FaDXWstpdN7K2g4dcV/jw6LkjXfLNraszgYTRM16l7WIvp8Pji750BI3VWHN
 pFdGyhRsS03wSqthxF2k9ts4lAZ7OqDBAoCRlmm21TDQNDHbBn2j23BOlb8bo29kIEEbpp9883J
 JYb0mZza+1xtrsTsltjUWsIjJm7vjOT2zqNo1pfbulPh1v1quEj0i1TeaBahl4RNHCu2JAhuKiw
 X0d+3a4ub5pkb+nAPz94DmbgNKfHYJVyJzzjDsHoaEAkQsMorkzKw2AEjQF8F58+Qt+OdNQ4uVt
 xIF090oB6wJxUX8DwIrfF51K/WZ94lYCrCALRIxKx6LJ+OxmB+ksI4e/oMyocmlzywrnCrzacNX
 W+zzYRazR8QOuOiNffrEL7Iw2i273BcMJ+K8mH7J74r19H5Ar16vyuGQrgIBBXxAE29fo0YoEXO
 zg5ZzwknND8Hj84dq3mKlaGV3sq6aNCfbRAEYXrrNZtKeyadvv9y8B1V3vLQFCs1qyI3FyCu8iH
 BZt1FtiFoGatW7jHxUIcSmjgF2ANd0wVeMTOathw==
X-Received: by 2002:a17:906:c102:b0:c55:45b4:e7b1 with SMTP id
 a640c23a62f3a-c55e936c1c0mr417442566b.1.1797247023123; 
 Mon, 14 Dec 2026 03:17:03 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e873ca1ed7sm355122f8f.19.2026.12.14.03.17.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:17:02 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 11:17:01 +0000
To: Lev Stipakov <lstipakov@gmail.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I94e38b62d2429d0a0a596cdab0e419af870d1e78
X-Gerrit-Change-Number: 2427
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2427?usp=email>
X-Gerrit-Commit: dedaff73820f788c54b95cbc199ce54b168087ab
In-Reply-To: <gerrit.1797243837000.I94e38b62d2429d0a0a596cdab0e419af870d1e78@gerrit.openvpn.net>
References: <gerrit.1797243837000.I94e38b62d2429d0a0a596cdab0e419af870d1e78@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQzODM3MDAwLkk5NGUzOGI2MmQyNDI5ZDBhMGE1OTZjZGFiMGU0MTlhZjg3MGQxZTc4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b2081ef58a9cf98de52eb4870764b6a80af1185f-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd43J-000000004U0-3SFL
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: probe: Initialize
 the TLV value buffer in probe_*_find()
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
 openvpn-devel@lists.sourceforge.net, lstipakov@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1231152083509442756=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1231152083509442756==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="n143golr37c="; charset=UTF-8

--n143golr37c=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Lev Stipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427?u=
sp=3Demail )

The following approvals got outdated and were removed:
Code-R=
eview+2 by Gert Doering, Code-Review+2 by R=C4=83zvan Cojocaru


Change sub=
ject: probe: Initialize the TLV value buffer in probe_*_find()
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Initialize the TLV=
 value buffer in probe_*_find()

probe_tlv_find() sets the value only when =
it returns true, but gcc 13
for mingw at -O3 does not see that and fails th=
e Release build with
-Werror=3Dmaybe-uninitialized=2E

Change-Id: I94e38b62=
d2429d0a0a596cdab0e419af870d1e78
Signed-off-by: Lev Stipakov <lev@openvpn=
=2Enet>
Acked-by: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit URL: https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427
Message-Id: <20261214102514=2E294=
97-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn=
-devel@lists=2Esourceforge=2Enet/msg42666=2Ehtml
Signed-off-by: Gert Doerin=
g <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/probe=2Ec
1 file changed, 2 i=
nsertions(+), 2 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:2941=
8/openvpn refs/changes/27/2427/2

diff --git a/src/openvpn/probe=2Ec b/src/=
openvpn/probe=2Ec
index f7d8f12=2E=2E138853d 100644
--- a/src/openvpn/probe=
=2Ec
+++ b/src/openvpn/probe=2Ec
@@ -141,7 +141,7 @@
 bool
 probe_request_f=
ind(struct buffer *payload, struct probe_request *req)
 {
-    struct buffe=
r value;
+    struct buffer value =3D { 0 };
     return probe_tlv_find(pay=
load, TLV_TYPE_PROBE_REQUEST, &value)
            && probe_request_read(&va=
lue, req);
 }
@@ -149,7 +149,7 @@
 bool
 probe_reply_find(struct buffer *pa=
yload, struct probe_reply *reply)
 {
-    struct buffer value;
+    struct =
buffer value =3D { 0 };
     return probe_tlv_find(payload, TLV_TYPE_PROBE_=
REPLY, &value)
            && probe_reply_read(&value, reply);
 }

-- 
To v=
iew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427?usp=3Demail
To u=
nsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Projec=
t: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I94e38b62d2429d0a0a596cd=
ab0e419af870d1e78
Gerrit-Change-Number: 2427
Gerrit-PatchSet: 2
Gerrit-Owne=
r: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--n143golr37c=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Lev =
Stipakov=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/242=
7?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review+2 by Gert Doering, Code-Review+2 by R=C4=83zva=
n Cojocaru</p><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">probe: Initialize the TLV value buffer in probe=
_*_find()<br><br>probe_tlv_find() sets the value only when it returns true,=
 but gcc 13<br>for mingw at -O3 does not see that and fails the Release bui=
ld with<br>-Werror=3Dmaybe-uninitialized=2E<br><br>Change-Id: I94e38b62d242=
9d0a0a596cdab0e419af870d1e78<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=
=2Enet&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Ger=
rit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427<br>Message-Id: &lt=
;20261214102514=2E29497-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42666=2Eht=
ml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br=
>M src/openvpn/probe=2Ec<br>1 file changed, 2 insertions(+), 2 deletions(-)=
<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/ope=
nvpn refs/changes/27/2427/2</pre><pre style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/probe=2Ec b/sr=
c/openvpn/probe=2Ec</span><br><span>index f7d8f12=2E=2E138853d 100644</span=
><br><span>--- a/src/openvpn/probe=2Ec</span><br><span>+++ b/src/openvpn/pr=
obe=2Ec</span><br><span>@@ -141,7 +141,7 @@</span><br><span> bool</span><br=
><span> probe_request_find(struct buffer *payload, struct probe_request *re=
q)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    struct buffer value;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    struct buffer value =3D { 0 };</span><br><span>     return probe_t=
lv_find(payload, TLV_TYPE_PROBE_REQUEST, &amp;value)</span><br><span>      =
      &amp;&amp; probe_request_read(&amp;value, req);</span><br><span> }</s=
pan><br><span>@@ -149,7 +149,7 @@</span><br><span> bool</span><br><span> pr=
obe_reply_find(struct buffer *payload, struct probe_reply *reply)</span><br=
><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct b=
uffer value;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct buffer value =3D { 0 };</span><br><span>     return probe_tlv_find(payl=
oad, TLV_TYPE_PROBE_REPLY, &amp;value)</span><br><span>            &amp;&am=
p; probe_reply_read(&amp;value, reply);</span><br><span> }</span><br></pre>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/242=
7?usp=3Demail">change 2427</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2427?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatc=
hset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<di=
v style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"displa=
y:none"> Gerrit-Change-Id: I94e38b62d2429d0a0a596cdab0e419af870d1e78 </div>=

<div style=3D"display:none"> Gerrit-Change-Number: 2427 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> G=
errit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2E=
sourceforge=2Enet&gt; </div>

</body></html>
--n143golr37c=--


--===============1231152083509442756==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1231152083509442756==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1231152083509442756==--

