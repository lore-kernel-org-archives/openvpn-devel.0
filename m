Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB172606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=B22eQtFt;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UTG7Lk/F;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Q5PUeTAK;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=V0dy3EsK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=SCcpciQrk0P3iZTvZfuPxUXqp0OSPNzJUIw6fbY++0A=; b=B22eQtFtlVQpRzfUl6BFEvqsdu
	wcP4moCKSTQXV56G46TnkFf8JMakAcVO7fgXVqyUZk6POY6HAvopyWe8AQaFvsZ9py7OAGwxmgZCF
	PTw2/wpqVYzbD/3IbY5B6L5cMblC9ZZSUL4TSft8/en/rMpnF+xv2HRnIaFrBNyZrzRI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdafY-0000000062f-3vXD;
	Tue, 15 Dec 2026 22:06:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdafX-0000000062Z-0zpE
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 22:06:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rtZusBW8LlMd0BqipyodDXGsWQRjdfCJ/8e3wNkCMIA=; b=UTG7Lk/FXziBVXv0E77brCS5h8
 qUYIGiJ7qgqg1wei8ccQB5DclwsvkxpVnHDNPtGFFQMApOiROrBmIP/PBfwTdXgZjzzFlQ/Ol7Ysr
 xDpy+74sICIkxdDSItzslcFVgsxpEh8T+9bJGNy5GUUfoW3vilGFAOe6Cd3LB9EjO0wU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rtZusBW8LlMd0BqipyodDXGsWQRjdfCJ/8e3wNkCMIA=; b=Q5PUeTAKG9jjK7ronvdQEKt+jy
 qU7C4hyK+1PATk1Ij0MdU+AQZV61QwpoKw8DyKbrnAYnboziV+IeuCZjkPcygzayDiSNRbW75zY8u
 AK9g30yutPSkkygTCRgjEtxcjkDZNJQnuoFeWVhXBcPigaDcKv7WpB2g7RDjkZcMb3Vc=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdafU-0000000014A-0NDC for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 22:06:47 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso1079200f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 14:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797372397; x=1797977197; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rtZusBW8LlMd0BqipyodDXGsWQRjdfCJ/8e3wNkCMIA=;
 b=V0dy3EsK0GxFczWV06ojSoJKgIFV176caj24icNurZR/iFKR5JUTjjWNnSf5gz9+8e
 pAEsOxkvK30kv9ejMwavlQQqwoUwaUwNVZWWoG4QoYGuvMSSg2pWAMgocAlDhhsTVr50
 SSl19BUpyLuQzk/+MvTowjzbFH1gNrRqngV33VeQA74JEekyNORz1Xc6Pa/aS4zMOfGy
 8Cr8kLz48s35IWQsE7L3ID2yvYArg3FZyQv6oBdV9DYeJBDVzyozmjHCfDRAGFDY7tRV
 IWivMiQkXwJj//QiFQemP73e4bCKarLeEZ7XfxObM1UO8cZR2lDy0Su+swlAjAKEU/Hh
 CEDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797372397; x=1797977197;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rtZusBW8LlMd0BqipyodDXGsWQRjdfCJ/8e3wNkCMIA=;
 b=TdGv4Mgkgb87IDjnRZt2st7XgdW8+mva9aiDNFElr+w8G628d58Fww9Mvp0DFXove5
 Ix5kVM/V/VrS893bLQ4cmjn4joUjB9JCWLJuzpJvpz7wToKQsH1UY81kLOgK5eOnIiyz
 SFW5RJ0EM7nb1rLNfUyc8zSfUZslt4u7vNPeT85vO2Np/hgkcAldHj/BF8BvbQbOa612
 4B7+EyBV6aruKJnx0c2jyzJ51AROTCbYuDlFAfhVPebkDDFn8VuOTzKXSn05OXIjAfQe
 4P9g2Z1ucfvm2horfZiQu4SSakEeCU+rkDbiqQSNyrvUcNMlbUC6Lj9fr3b0b+mUSrMD
 GnJQ==
X-Gm-Message-State: AB4q+uE1IWjnx7eCCdI4scOYl/Tubi/zaQbSe+l9y93jkUKS1MGDWtnm
 RKFUg/LHlykPVyxxYAJRKTK56md7g4JaOUXQG1XSVbfB7oCQ0RwqYBKKBP/D/IEbaXUXLv5pVAh
 T94Y6dSbZtnzZVfulAJACVEuILhIjt1EOYkecIl6m5KyOGtR2G7PDRDlC+9Rq0vieIy4MTMUhF1
 ESeTJ18w==
X-Gm-Gg: AZFdTZdULf1JI7KdgwnIkxlenetuVLBt/ZLwnmLgi6mxeT6ljurwJBy3IIayTGe3Jak
 BMzMxruwpbzVRzj6lTeeMg1pGp9gt7y89gEEEMzXF+mug9MHHWeVrufn69FmwhGAEtzHVorduD7
 aFHaxqeVucKAD0kfoBz0J5FWkGhoJaYfApMWkx/dn9umPWDtDGhMZnZ5J84rMZpTG8QZzjPNTsa
 mdbxkjU8br3l/W1ZlMPidqVJrhwTKkFRVcD/7qPfRMfMH1U6UqF7uVAoQFsfqP5FqGzxdB15OUx
 q/ttlfXpGGDt9jb66jnSc+rWcSqmjA1yQ+i77Bya3X5eIVIVjUw/k7nvh0HrKtGP3OjhqHER5QH
 RbEGTTGTCKuzTqdWV+4htN1TOYgdZWys76S2KXR70jsFtizQpEfr4nj87jvGtvO4yGECKgk7I+F
 fCoX7e4BaHjli260YZDRg3iGOJEK3IlbKEEI0GHERv7nbqInGHaGkf3JifD+5cOjPxxxrb3mlp+
 K80nrhHP9JnmAhBU7LOoVZq6YJNL3MpTYMAcy0Etm2F5HnibgFyfuQJVTPzfSPy1Nrc6kHuYJKI
 p0LZ3lMoLEXR4Hgp+7UmcKuAioISJ0p5PDKHBccmUGsE31dacMxTyhk+OMDGLv5IXwLfXT8h2In
 BATStNjQ54guIdZvLtcxo3K8R5E6hJhhXcVX2XM/ltFOmkT7MiEEtN2rwSUm/MdlfZMwrfkb70C
 TvNHFsHiZhLNB5tAXjkLn+rBJvUXjL5+VW54q/8g==
X-Received: by 2002:adf:e84a:0:b0:4e3:842:23a7 with SMTP id
 ffacd0b85a97d-4ea82b32880mr286749f8f.12.1797372397373; 
 Tue, 15 Dec 2026 14:06:37 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c7fdsm1235334f8f.30.2026.12.15.14.06.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:06:37 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 22:06:36 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I33575c7918c07d717abc152b5b2bab583a31781a
X-Gerrit-Change-Number: 2440
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2440?usp=email>
X-Gerrit-Commit: 6a710539a8388f66e4c646b7f52b37c6ed652c7c
References: <gerrit.1797372395000.I33575c7918c07d717abc152b5b2bab583a31781a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzcyMzk1MDAwLkkzMzU3NWM3OTE4YzA3ZDcxN2FiYzE1MmI1YjJiYWI1ODNhMzE3ODFhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0a0be0f5c6070c98e0c7aa4e7fcd1480860e526a-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdafU-0000000014A-0NDC
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options_show: Fix a
 sign-conversion warning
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
Content-Type: multipart/mixed; boundary="===============8381998818074683388=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8381998818074683388==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="fmdsNybrH6g="; charset=UTF-8

--fmdsNybrH6g=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2440?usp=3Demail

to review the following change=2E
=


Change subject: options_show: Fix a sign-conversion warning
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options_show: Fix a sign-=
conversion warning

Trivial one=2E

Change-Id: I33575c7918c07d717abc152b5b2=
bab583a31781a
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
--=
-
M src/openvpn/options_show=2Ec
1 file changed, 1 insertion(+), 10 deletio=
ns(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes=
/40/2440/1

diff --git a/src/openvpn/options_show=2Ec b/src/openvpn/options=
_show=2Ec
index af9321d=2E=2E0296fc7 100644
--- a/src/openvpn/options_show=
=2Ec
+++ b/src/openvpn/options_show=2Ec
@@ -341,11 +341,6 @@
     }
 }
 
-#=
if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#p=
ragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 void
 show_sett=
ings(const struct options *o)
 {
@@ -560,7 +555,7 @@
         SHOW_INT(veri=
fy_hash_depth);
         struct gc_arena gc =3D gc_new();
         const st=
ruct verify_hash_list *hl =3D o->verify_hash;
-        int digest_len =3D
+=
        const size_t digest_len =3D
             (o->verify_hash_algo =3D=
=3D MD_SHA1) ? SHA_DIGEST_LENGTH : SHA256_DIGEST_LENGTH;
         while (hl=
)
         {
@@ -633,8 +628,4 @@
 #endif
 }
 
-#if defined(__GNUC__) || def=
ined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 #endif /* ifndef ENA=
BLE_SMALL */

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2440?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: new=
change
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I335=
75c7918c07d717abc152b5b2bab583a31781a
Gerrit-Change-Number: 2440
Gerrit-Pat=
chSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-R=
eviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel=
 <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>

--fmdsNybrH6g=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2440?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">options_show: Fix a sign-conversion warning<br><br>Trivial=
 one=2E<br><br>Change-Id: I33575c7918c07d717abc152b5b2bab583a31781a<br>Sign=
ed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M sr=
c/openvpn/options_show=2Ec<br>1 file changed, 1 insertion(+), 10 deletions(=
-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/o=
penvpn refs/changes/40/2440/1</pre><pre style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/options_show=
=2Ec b/src/openvpn/options_show=2Ec</span><br><span>index af9321d=2E=2E0296=
fc7 100644</span><br><span>--- a/src/openvpn/options_show=2Ec</span><br><sp=
an>+++ b/src/openvpn/options_show=2Ec</span><br><span>@@ -341,11 +341,6 @@<=
/span><br><span>     }</span><br><span> }</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__cl=
ang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC dia=
gnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma G=
CC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span> void</span><br><span> show_settings(cons=
t struct options *o)</span><br><span> {</span><br><span>@@ -560,7 +555,7 @@=
</span><br><span>         SHOW_INT(verify_hash_depth);</span><br><span>    =
     struct gc_arena gc =3D gc_new();</span><br><span>         const struct=
 verify_hash_list *hl =3D o-&gt;verify_hash;</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        int digest_len =3D</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        const size_t digest_len =3D</span><br=
><span>             (o-&gt;verify_hash_algo =3D=3D MD_SHA1) ? SHA_DIGEST_LE=
NGTH : SHA256_DIGEST_LENGTH;</span><br><span>         while (hl)</span><br>=
<span>         {</span><br><span>@@ -633,8 +628,4 @@</span><br><span> #endi=
f</span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-</span><br><span> #endif /* ifndef ENABLE_SMAL=
L */</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2440?usp=3Demail">change 2440</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2440?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: I33575c7918c07d717abc152b5b=
2bab583a31781a </div>
<div style=3D"display:none"> Gerrit-Change-Number: 24=
40 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>

</body></html>
--fmdsNybrH6g=--


--===============8381998818074683388==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8381998818074683388==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8381998818074683388==--

