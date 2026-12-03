Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8FD606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=idCm/YVo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hJSjT1Bl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bAlOMZpD;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=L8HdjeC3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=pIfd0sS+PMUHNoF4QW4BeCClsqN9wLl2n8NEDfwlKac=; b=idCm/YVoW1zWqwZGk7Chw7kDuN
	VsqgfejMd2dUFd/xMwB3LGWa/ixZJq9/uK5K7bt2NvlPmpOavWZhchOysd0D0rOyDQSSv53CD8ejt
	5AE36591p3JlEe6DSEtu71cb/PRAhbMhCoOtRD6LFfhcw2EdohIjhfNWr+Hz0qI/tuOs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7UJ-000000006y9-3QI7;
	Thu, 03 Dec 2026 14:08:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ7UG-000000006y0-0Jcc
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:08:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KtQ1MZ4oK53XzfjoaLTyhMHCQAH/4mtJwuRHGRvbIvs=; b=hJSjT1BlwBaTVB15V0/z9n7irl
 hb3t+p0LgIus6Q6CtqN9X43bmQOf98nMhiTLf+8c7ntCzO7bPR+3ALRFVTTRWYkZkmjSDKxBurX6Y
 KKiK93mYuOfWO6E9CEfNgY1zXJzBd2VF+zAtWe6p1Tw0G8dSkNmIZpw8eACqvRCVSiuw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KtQ1MZ4oK53XzfjoaLTyhMHCQAH/4mtJwuRHGRvbIvs=; b=bAlOMZpD+kBGLDq6rZlMvHhEeN
 XydXwyaxL+Eo7TyE5qn+qIlqil1Raq/AmoecatYUflYpDJfH0BFieWK4L53oCSeA+Mr5QtVqkqM+U
 525l/Q0jFjxvO+ZRik+aIZSp/5/Dm4GsBnYYpjU+Mq/pXLLgOU4koDlsgDQwLncrabdQ=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ7UE-000000000K7-1uzt for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:08:40 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso6711189f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 06:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796306912; x=1796911712; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KtQ1MZ4oK53XzfjoaLTyhMHCQAH/4mtJwuRHGRvbIvs=;
 b=L8HdjeC3KXGeGXmoKQkb+9HYgLc6PHdIXaJWP4Oi/JeIi3CW0KdayR4iGujqQdmldo
 gOy0qjFSvZb+ZWeyAzyqbCKSB5QbQuTvdl2unJVpuz0BV7ARUQbd7+kc2lvD+cQuQl4n
 RGhTm4EblRYhJ28iQHLMh3gquwtoWp137TGfQqBnIsid3aMwlyW0KX/4vVbG3Vuzl9Aw
 8w5bc6bb8SyvoT/YD+jZNo2QMmL6QIaSrpS8GF//NH2jWUKduKzy0ylbBgCe2KOVsDtN
 sWAIHAjvXMvkTZM7N92oTOSKs4tgRiDraF3nRH0yTEecbMPokRZN7hQs1fOLdJbQlsWS
 zg2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796306912; x=1796911712;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KtQ1MZ4oK53XzfjoaLTyhMHCQAH/4mtJwuRHGRvbIvs=;
 b=KvcTkaYMe/l/pK+4ay/Zf+bgslg6op0hsnXmtMHsGIVrLpZQsX8hxBAQyVfa7oXpe9
 4ySCUQ2Mb3V1CTZL53UA6xdxhgNF/TMqxCSGqOudnD1WZLrC0KBIemsylwpIK/lAAYkW
 nXNcEVDK0G1GKD+Cu4ZPeiVJXcpNHLQHGJcGHbiTdYMD7XZPxvNg8UU200jYOzi/byCs
 /sGgRp67EY8N5yVF2FbEgfgN4WA74guba44zclZBxIhJznqRdqQ/YAstXRn9gigbhkpn
 WHSDWSJgM84dL/qzOuQbCs4/ZyBKKPB7/9UoN31r/aDsj0tTm46s8zF0BqxTMd1sg0EB
 sHIQ==
X-Gm-Message-State: APuU4Z8vdRUUCp2UQiDBqo2ftY30J4AO5RyP5re0y91AUNZa4QLRtAiE
 u4A4BQQ67wb/KJ69AZUUgEERS+5mj7atgdjEdykP0bS0cm+9uU199WSU8NoXqq1/1OBz0ophsS/
 vzY27aSBi9+2niW30yMFnCi0JoitspEfgzvGmGdFMIR8QasOAOaM2mdkJ6im9TZS9dfB9AXKc2+
 pu3J7spA==
X-Gm-Gg: AZFdTZd7W/wZJc5k4bDlnx4HJ+tAYgTuvJ3plOYL46rrEpLf+W8CAXu4sznFJKNmjvI
 lgWQLDdBWbaH2qRWFMU0/bVIq7t8IbVVT62wIOtdTstSXQ+GZ8y9gL+HXmF0lPRzL+gdMTRBozo
 WKXtOZuMyAodVCyNcUTKd/f7zTg73bP7Xw0zcrxgmKaY24Ei+milS/z8V255kXoZqmaRvRuxAY4
 hFs6jRgrFhtVF154maS4cK3Cho5DR+y0SCivrIQlewURxIGkN6Qyhlm506b6mljskVJInP3pb5g
 s+lgtxeDDcL/+2tyf0jNFinRWEexfa5SgW+ETFoISKVaEcf9KdBTNqvmubgemtpb1FivmPyYlBw
 X0fnzNx0s6OoWP1giaNx8DKM265/jF0GogIhXnGW7ZLbf/daWZ7WKrJMWV+5DUJ/B+GmoRxHCAE
 Fh3P5eptDnQ92nwqFF+jHO+97Wk08ETVKyhNcl/2PO9O5jiZlb5+KNki85ql+sKvKt2w5IQSYxU
 nlavNgJAtJ6LKyEjkUo7LfkTaGrB+lKXAn2jNCH9hl53DfZiwoE7KbVPIRbQohH3ipypeg1/h4p
 NtauBNse3+OadutIdPA4zXdnpKYmexAMjbyw+sN6O3ccXp8Gd4JhJuFuSILhcBpQiKZ7TIogMJJ
 8+zPvFSEeVi0nByvmVQMHk+0nuFbXuvFwIewz3pleDRBicBikZrcg0FWHY6R1XGQrGkLmC5a8ZA
 u/0ev3p7jog46uTw==
X-Received: by 2002:a05:6000:4211:b0:4bf:35cf:ba89 with SMTP id
 ffacd0b85a97d-4bf35cfbaf0mr39256087f8f.19.1796306911629; 
 Thu, 03 Dec 2026 06:08:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b205443sm89965869f8f.39.2026.12.03.06.08.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 06:08:30 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 14:08:30 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768
X-Gerrit-Change-Number: 2404
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2404?usp=email>
X-Gerrit-Commit: 84f9a4feb9d83f55a364df99dc1c72295b69bee7
References: <gerrit.1796306907000.Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzA2OTA3MDAwLklkYWRiZmRmYzRjMTE5MGFhOGU2MTMzZmM4MWE3Yzk3ZThhZWU5NzY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ca6f08d9e8414fa9843fc873a1cb42c7353361f6-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ7UE-000000000K7-1uzt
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
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5962624959265859927=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5962624959265859927==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="T44oh1D3CHo="; charset=UTF-8

--T44oh1D3CHo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2404?usp=3Demail

to review the following change=2E
=


Change subject: Changes: Fix some typos and syntax issues in 2=2E7=2E10 d=
escription
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

C=
hanges: Fix some typos and syntax issues in 2=2E7=2E10 description

- Fix s=
everal typos reported by Razvan Cojocaru
- Fix a problem with unquoted < > =
breaking conversion
  to HTML=2E Reported by @albert-github=2E

Github: Fix=
es OpenVPN/openvpn#1171
Change-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee976=
8
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M Changes=
=2Emd
1 file changed, 5 insertions(+), 5 deletions(-)



  git pull ssh://g=
errit=2Eopenvpn=2Enet:29418/openvpn refs/changes/04/2404/1

diff --git a/Ch=
anges=2Emd b/Changes=2Emd
index 08ed672=2E=2Ead4f695 100644
--- a/Changes=
=2Emd
+++ b/Changes=2Emd
@@ -10,7 +10,7 @@
   (Issue found & fix provided b=
y Razvan Cojocaru <razvanc@mailbox=2Eorg>)
 
 - avoid CPU starvation bug in=
 TLS handshake on mbedTLS builds when
-  receiving oversized certificiates =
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
ype: newchange
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E7
Gerrit-=
Change-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768
Gerrit-Change-Number: =
2404
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-C=
C: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--T44oh1D3CHo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2404?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">Changes: Fix some typos and syntax issues in 2=2E7=2E10 de=
scription<br><br>- Fix several typos reported by Razvan Cojocaru<br>- Fix a=
 problem with unquoted &lt; &gt; breaking conversion<br>  to HTML=2E Report=
ed by @albert-github=2E<br><br>Github: Fixes OpenVPN/openvpn#1171<br>Change=
-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768<br>Signed-off-by: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M Changes=2Emd<br>1 file =
changed, 5 insertions(+), 5 deletions(-)<br><br></pre><pre class=3D"blocks"=
 style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pul=
l ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/04/2404/1</pre><p=
re style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span=
>diff --git a/Changes=2Emd b/Changes=2Emd</span><br><span>index 08ed672=2E=
=2Ead4f695 100644</span><br><span>--- a/Changes=2Emd</span><br><span>+++ b/=
Changes=2Emd</span><br><span>@@ -10,7 +10,7 @@</span><br><span>   (Issue fo=
und &amp; fix provided by Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;)</s=
pan><br><span> </span><br><span> - avoid CPU starvation bug in TLS handshak=
e on mbedTLS builds when</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-  receiving oversized certificiates (CVE-2026-135412)=2E</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+  receiving oversized certificates =
(CVE-2026-135412)=2E</span><br><span> </span><br><span>   (Issue reported b=
y Arturs Parker and Jim Biniyaz, ResilientX Security,</span><br><span>    t=
racked in Github: OpenVPN/openvpn-private-issues#187)</span><br><span>@@ -3=
6,7 +36,7 @@</span><br><span> </span><br><span> - dco: fix handling of &quo=
t;status&quot; command on the management-interface</span><br><span>   durin=
g a reconnect with no active c2=2Etls_multi=2E  In some circumstances</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-  it would just return &quo=
t;nothing&quot; (confusing managment clients), in</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+  it would just return &quot;nothing&quot; (c=
onfusing management clients), in</span><br><span>   other circumstances it =
could trigger an ASSERT() in dco_freebsd=2Ec,</span><br><span>   or a NULL-=
pointer crash in dco_linux=2Ec (GH OpenVPN/openvpn#1146)=2E</span><br><span=
> </span><br><span>@@ -57,8 +57,8 @@</span><br><span> </span><br><span> - s=
sl_openssl: don&#39;t log inline CRL contents</span><br><span> </span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-  An inline &lt;crl-verify&gt; co=
nfig would log the wrong string, ending up</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-  with the full CRL in the log, not just the name / &l=
t;&lt;inline&gt;&gt; tag</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+  An inline `&lt;crl-verify&gt;` config would log the wrong string, en=
ding up</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  with the f=
ull CRL in the log, not just the name / `&lt;&lt;inline&gt;&gt;` tag</span>=
<br><span> </span><br><span> - route: initialize the table of block-local r=
outes</span><br><span> </span><br><span>@@ -72,7 +72,7 @@</span><br><span> =
  are now always rejected (CVE-2026-135412 fix) - this is unlikely to have<=
/span><br><span>   negative effects, as RFC5280 forbids &quot;more than 20&=
quot; already=2E</span><br><span> </span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-- implement multi-line reponses for pkcs11-id commands, bringi=
ng those</span><br><span style=3D"color: hsl(120, 100%, 40%);">+- implement=
 multi-line responses for pkcs11-id commands, bringing those</span><br><spa=
n>   in line with the normal command/response/status protocol=2E  Only acti=
vated</span><br><span>   for management-clients that use &quot;version 7&qu=
ot; management=2E</span><br></pre><p>To view, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2404?usp=3Demail">change 2404</a>=2E To unsu=
bscribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2404?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> G=
errit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: r=
elease/2=2E7 </div>
<div style=3D"display:none"> Gerrit-Change-Id: Idadbfdf=
c4c1190aa8e6133fc81a7c97e8aee9768 </div>
<div style=3D"display:none"> Gerri=
t-Change-Number: 2404 </div>
<div style=3D"display:none"> Gerrit-PatchSet: =
1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;f=
rank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--T44oh1D3CHo=--


--===============5962624959265859927==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5962624959265859927==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5962624959265859927==--

