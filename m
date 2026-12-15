Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79156606A327
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lG5TZLmj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MaJ/PFsS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gex+FWgN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Xa873Lm3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=bF186cvU/f40gaGB3ME8VLUyGcBazKmZfoiUZ3iPDlI=; b=lG5TZLmjCPutacnCBhHgs19rM1
	9WBjQVaUxzovOK25XTbeK+Tz1yJU+w6OBBh/CrrMIjslItqMs+qnD3WQzwyyME68JTbc4Gl4X2jZK
	Y5sCaaYWaFeOko+T0on7qK+/vKhWBnTBsTfXSAN0V+vkpwdcUgG5Bx+wGKP9QUHtQqk8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdZVT-0000000047u-0Dgo;
	Tue, 15 Dec 2026 20:52:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdZVR-0000000047o-2nPM
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:52:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sqa2sGWedHgsFqkh64NJvS9j1F61LCqnYOYwc5BHuYc=; b=MaJ/PFsSb+NLsJAGFvHWMtGWFJ
 4lTkW8Zd4nnYlDwqJAUBcJJDuW+LYZ09y+raawVWFL8aWW8TT9/pa0sEb1ueiyb/uFcpF7ZYrWh4x
 yShepW8uvlTpMDIhdXlNx+HN6Zx1wMdY32sxS6+uRAKbly5B0el/CWcoHGxRyXNvlKHc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sqa2sGWedHgsFqkh64NJvS9j1F61LCqnYOYwc5BHuYc=; b=gex+FWgNSpQ8u9iO7B0/34jzD3
 oRwwkLEGXC8gP9lrncSpwCVnqZrZ9slKVhEGCZHKNgxneDrRHgfLIiV8/6SXWmiL4heEKrY36SVhN
 Lqdz59/6MCLdmJi/WbcvsyFtd4VgCuUovAZqW0ilBgGWzHsq/PkTMwBqt20V4OMhGcEM=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdZVQ-000000005tD-1ALL for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:52:17 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-48e47347279so908381f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 12:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797367930; x=1797972730; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=sqa2sGWedHgsFqkh64NJvS9j1F61LCqnYOYwc5BHuYc=;
 b=Xa873Lm3vMnXOyLhoNa84hZZJ2ih7hGVzc1tj0f0L4ORdm+uXycYNnMBINOG1qIvxS
 U5XDssRUuO87OyU8VmXqNJeqwByWSJb1kVuk5dA7XLDdfDqaT8GIPaintz68BRFK31Wz
 UGT4D5KHMCfuEGqjkbxqDC9M8HPFhhDKyIZWpY3kp6tvXZsXswBWfGPIfDhlqVF20X9L
 sixu7SFiNOYGY6CXukQ8KB8wtF2p7yJE/ZIfwdl17WqpiPcKU7DLDAXLKPYyLBnhFdfR
 BU/6IBIAZ0rhMyUGLFQYBRJSUySrWQwh52ZMXl7AC0G4PqOQuZbVsT4Iw0GEEL1lj96V
 WeTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797367930; x=1797972730;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sqa2sGWedHgsFqkh64NJvS9j1F61LCqnYOYwc5BHuYc=;
 b=kOy0FGwqzTHEFc/WE5Ls3DBLHr4y1i4tHOLXFUeztRoHP9d5XQkyb6Cy+Vi8Eih53t
 JaEBIp03K2DEarX6Jb47sbLPd9KC+3f0X4Fdtp+fwRioOJEthSNqcZYdlT2VvfLHxoGs
 YOOFfCJzuCqHD1O2FbP55SObD5kUKjtCvTXIPu4/Ux9TN7lnfpb68JAgFuGUbN5/xqoP
 Kjw+b5TJnFMfKlL8whukzlevJcgA6jm520OHtqwufcKTuZL3EH5YadAlPzyVmkSpb+Fv
 BWvyh3RUWE3hnpnrSejDiCLVSSbwUStkQE/ih8G0y1SB9P0NeoVXGJhZ2atho239d6H/
 P+Tg==
X-Gm-Message-State: AB4q+uHOo94qtUq4i+SKq6PoRBGkCjFjZF0dRsJ7d5VQW1pWuSI2vY0x
 4+n8Q/NmaU/CiEGAeYwcR1wfsIoVALnUzIxqVwfae62tsuaQMpPB14DkqYx9nCs3YyvUYpHFtqz
 CGFdm+5AGM5mJdkxjhyMk5rHbDk1U8KKm9hofvSRdRnghyCKuKgVhIGK4uw0amQegkfgiecRlzp
 KTVNl1rg==
X-Gm-Gg: AZFdTZclOdXalYTrq1uR3nkphGf2cfEQeAr2/WWQzFsqQDsePqpc0goREp+SwJ1iOCS
 alujtfnHysitSdgigbFVITugfSuM07PB31cnib8QF13zoqiPzWmZblda0noF+rTvJ3Xp3IydEj+
 eEn1E75bmM5FMTkBZXke/DLoHs14t3WKGavlp9omE02EQ4lvk9CJBpc1XPkb8j/PxEJvW6Pac2x
 L/Vjv1Hd7bjs2YutDc67PclQivjR49P4VwTjw/30AUYGZzzxPlPPyY1peSpAaY1zr1L4qW1QYDu
 FfdH50qDUh/bLkmIFq5LpVS/xd2UsUqnSAY9vXiX1Hl2OLaxm+EqfdJqlD5/bvBqcSqYtwvLu1E
 tupBuh7syU5ncej66i0JEMh7VtN2wJf++K7JdNyovCywTqwvO0ZHQRH4KznP1gyG9V/HOHvDtd/
 RwQ+tvLcbdCXXYlV8J9ApNL9YZCIzkdlgBgF3c/Xy7gsCtRvGwGWDqbrQ3K9sJSWBziVmW2ElGp
 7nfOw7i7D6ZLoSwckaT4/ZUE6MdpgqJbXxqp3cUWTGdtG+7S1VA0LhrCBs2sxYD3gZxu5fq9PuY
 WeSW9SDw+1V7exsYvOmgje0VWGDZUrUHa/nNhfnEzKqaZxxruo2fNYtxzGvTywIJO3OGCC6h/Ex
 RHfwr3fvVBN800pMFShBkBRUDXpLa1Qf4Q8UAyH9qlehJTm8RNh5qGt6iQgKW3YITDODVF0/Z/D
 6C1WTod71m55dyVWmyLwj6nBBoyjZ5T9tyU+N4TQ==
X-Received: by 2002:a05:6000:25c3:b0:4dd:1803:25e7 with SMTP id
 ffacd0b85a97d-4ea7c8517a7mr168998f8f.19.1797367929509; 
 Tue, 15 Dec 2026 12:52:09 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5848ad3csm915904f8f.6.2026.12.15.12.52.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 12:52:09 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 20:52:08 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id18f39e6310a85b372c638d982f6dfb79d697760
X-Gerrit-Change-Number: 2439
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2439?usp=email>
X-Gerrit-Commit: ed5086162fbdf40abf12cd4129deed1d2f7bd005
References: <gerrit.1797367928000.Id18f39e6310a85b372c638d982f6dfb79d697760@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzY3OTI4MDAwLklkMThmMzllNjMxMGE4NWIzNzJjNjM4ZDk4MmY2ZGZiNzlkNjk3NzYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <24f13f64f8062fee8626047984b32f440cf4a99f-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdZVQ-000000005tD-1ALL
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: options: let a
 later --crl-verify reset directory mode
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
Content-Type: multipart/mixed; boundary="===============8872115801997702546=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8872115801997702546==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="yBjjs9AI9oU="; charset=UTF-8

--yBjjs9AI9oU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2439?usp=3Demail

to review the following change=2E
=


Change subject: options: let a later --crl-verify reset directory mode
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options: let =
a later --crl-verify reset directory mode

"crl-verify <dir> dir" sets SSLF=
_CRL_VERIFY_DIR, but a later
"crl-verify <file>" only replaced the path and=
 kept the flag=2E OpenVPN
then treated the CRL file as a CRL directory: the=
 file was never
loaded, and the per-certificate lookup of "<file>/<serial>"=
 always
fails, which verify_check_crl_dir() takes as "not revoked"=2E

In m=
ost setups the startup access check catches this, because it
wants the "dir=
ectory" to be executable, so OpenVPN refuses to start
with a confusing erro=
r=2E If the CRL file happens to have an execute
bit, OpenVPN starts and acc=
epts revoked certificates=2E

Clear the flag for every --crl-verify, so the=
 last one wins, mode
included=2E

Tested with a p2p TLS server and client (=
--dev null) and a revoked
client certificate: with "crl-verify <dir> dir" f=
ollowed by
"crl-verify crl=2Epem", OpenVPN used to refuse to start, or, wit=
h
crl=2Epem made executable, accepted the revoked client=2E Now it starts,
=
loads crl=2Epem and rejects the revoked client while still accepting a
vali=
d one=2E A single --crl-verify, and file followed by dir, behave as
before=
=2E

GitHub: closes OpenVPN/openvpn#1177
Assisted-by: Claude Code:claude-op=
us-5-5
Change-Id: Id18f39e6310a85b372c638d982f6dfb79d697760
Signed-off-by: =
Robson Pereira <robsonapwork@gmail=2Ecom>
---
M src/openvpn/options=2Ec
1 f=
ile changed, 2 insertions(+), 0 deletions(-)



  git pull ssh://gerrit=2Eo=
penvpn=2Enet:29418/openvpn refs/changes/39/2439/1

diff --git a/src/openvpn=
/options=2Ec b/src/openvpn/options=2Ec
index 05583c6=2E=2E85e3576 100644
--=
- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -7307,6 +7307,=
8 @@
     else if (streq(p[0], "crl-verify") && p[1] && ((p[2] && streq(p[2=
], "dir")) || !p[2]))
     {
         VERIFY_PERMISSION(OPT_P_GENERAL | OPT=
_P_INLINE);
+        /* the last --crl-verify wins, including its mode */
+=
        options->ssl_flags &=3D ~SSLF_CRL_VERIFY_DIR;
         if (p[2] && =
streq(p[2], "dir"))
         {
             options->ssl_flags |=3D SSLF_CR=
L_VERIFY_DIR;

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2439?usp=3Demail
To unsubscribe, or for help writing mail filters, visit =
https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: ne=
wchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id1=
8f39e6310a85b372c638d982f6dfb79d697760
Gerrit-Change-Number: 2439
Gerrit-Pa=
tchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-=
Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-deve=
l <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>

--yBjjs9AI9oU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2439?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">options: let a later --crl-verify reset directory mode<br>=
<br>&quot;crl-verify &lt;dir&gt; dir&quot; sets SSLF_CRL_VERIFY_DIR, but a =
later<br>&quot;crl-verify &lt;file&gt;&quot; only replaced the path and kep=
t the flag=2E OpenVPN<br>then treated the CRL file as a CRL directory: the =
file was never<br>loaded, and the per-certificate lookup of &quot;&lt;file&=
gt;/&lt;serial&gt;&quot; always<br>fails, which verify_check_crl_dir() take=
s as &quot;not revoked&quot;=2E<br><br>In most setups the startup access ch=
eck catches this, because it<br>wants the &quot;directory&quot; to be execu=
table, so OpenVPN refuses to start<br>with a confusing error=2E If the CRL =
file happens to have an execute<br>bit, OpenVPN starts and accepts revoked =
certificates=2E<br><br>Clear the flag for every --crl-verify, so the last o=
ne wins, mode<br>included=2E<br><br>Tested with a p2p TLS server and client=
 (--dev null) and a revoked<br>client certificate: with &quot;crl-verify &l=
t;dir&gt; dir&quot; followed by<br>&quot;crl-verify crl=2Epem&quot;, OpenVP=
N used to refuse to start, or, with<br>crl=2Epem made executable, accepted =
the revoked client=2E Now it starts,<br>loads crl=2Epem and rejects the rev=
oked client while still accepting a<br>valid one=2E A single --crl-verify, =
and file followed by dir, behave as<br>before=2E<br><br>GitHub: closes Open=
VPN/openvpn#1177<br>Assisted-by: Claude Code:claude-opus-5-5<br>Change-Id: =
Id18f39e6310a85b372c638d982f6dfb79d697760<br>Signed-off-by: Robson Pereira =
&lt;robsonapwork@gmail=2Ecom&gt;<br>---<br>M src/openvpn/options=2Ec<br>1 f=
ile changed, 2 insertions(+), 0 deletions(-)<br><br></pre><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git=
 pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/39/2439/1</pr=
e><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><=
span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><=
br><span>index 05583c6=2E=2E85e3576 100644</span><br><span>--- a/src/openvp=
n/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><span=
>@@ -7307,6 +7307,8 @@</span><br><span>     else if (streq(p[0], &quot;crl-=
verify&quot;) &amp;&amp; p[1] &amp;&amp; ((p[2] &amp;&amp; streq(p[2], &quo=
t;dir&quot;)) || !p[2]))</span><br><span>     {</span><br><span>         VE=
RIFY_PERMISSION(OPT_P_GENERAL | OPT_P_INLINE);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        /* the last --crl-verify wins, including=
 its mode */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 options-&gt;ssl_flags &amp;=3D ~SSLF_CRL_VERIFY_DIR;</span><br><span>     =
    if (p[2] &amp;&amp; streq(p[2], &quot;dir&quot;))</span><br><span>     =
    {</span><br><span>             options-&gt;ssl_flags |=3D SSLF_CRL_VERI=
FY_DIR;</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2439?usp=3Demail">change 2439</a>=2E To unsubscribe, o=
r for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2439?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: Id18f39e6310a85b372c638d9=
82f6dfb79d697760 </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
2439 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div sty=
le=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-ope=
nvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--yBjjs9AI9oU=--


--===============8872115801997702546==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8872115801997702546==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8872115801997702546==--

