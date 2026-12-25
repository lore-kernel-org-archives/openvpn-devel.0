Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A19D606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LkcHy81c;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aS160C9E;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AX+mbOnM;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ALjxokXg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=7kOrNh1LGOcP2aNhxOUGOlHX5Dd/rseSrWl9Wcp111g=; b=LkcHy81cQwf83FATpyZeZ7lysa
	s935W5gl0yDYfmH97U6GHhRcFeQn85l3xaaLSRrl3xN2/92s+GmjRBARF7FLU/VqYMI1szWzdZ6NZ
	AasPFY/d3HQnUMMIbvzn1jUhhXXz+NYbl0+4q8bdfcZLbGwJfREQg4uYeQwinC9qwJT4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhEuy-000000007Av-3g2Q;
	Fri, 25 Dec 2026 23:41:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhEux-000000007Ap-1o4U
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 23:41:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:Date:From
 :Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SZtMw70bcrvZrknZvSJDqGmZtsHFZXg+fdriSytf+ss=; b=aS160C9E1Lv7DIo8hi98MyBdRL
 Dtdgve03SgG2tyyyAb3DqAFFRPoQa+52/POoisSeD9N3SmcQM3RlA4j+36thGIuBY5vA+q1pioA43
 z6sFm52+G0x+G/17L9GecluD/Z9vZWRK2ZG1c3JVUyU4gwZU0jHEklNNoQ4ojMuEfvqw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:Date:From:Sender:To:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SZtMw70bcrvZrknZvSJDqGmZtsHFZXg+fdriSytf+ss=; b=AX+mbOnMjB1AdHcxpfxk2+N2Pv
 uFK8BOPQE4BwPaLp9z3oGGvyF5mJNJZSduPlvvFB9TwThEaKFk4XaLOcS5PhMoTI+0mbztq7Es1Jv
 MlrJKeLs5qDaGYrokNUKicpn1Tp2CaCxBdF+4UICV7fpMN0eb251/tHTONBxbBF5ceI4=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhEuw-000000005Nu-2ST7 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 23:41:47 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so30632365e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 15:41:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798242100; x=1798846900; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=SZtMw70bcrvZrknZvSJDqGmZtsHFZXg+fdriSytf+ss=;
 b=ALjxokXg03qrxlQs8HaWHQJSLjrG92K/Plwx+g0FcbAwCam7tl5M6x6DCMg+LRVAqe
 WsOyejeCRGwbPpcW9K85RfCoWoLNuH1lf0Nc58LKTUcwbyhdkK1QHPZY7KAc5MZAqCJ5
 YzjcnwQ7tEXuAFYkUo8zy7+BkOqWpwhpFBpfHxXAA8nnZHo7b5dX5rZxlYYDcbWSqoiC
 ikp7gBCAPnMfvRxYECieHf8INErf3dUVd5nCj8CDwVqhn89Icn6kf2USFjPGsmXy4EEf
 5DCnfYfXIlpNOrgtgVFIMV/V6ZUxMR537eP65yqHvpveISDAwyUwyjivCT9T9FGcEt+v
 sryA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798242100; x=1798846900;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SZtMw70bcrvZrknZvSJDqGmZtsHFZXg+fdriSytf+ss=;
 b=ZwuRf9phHN79Ehm52AhwvZn19pJQBKQYV1hTV1BxTA0F4RGO/m5csmkax0PF+QSQix
 soF+xhs+3xZSYDK6602yfTlagI5ZRS+B+zOvZzw+/C9R+6g7NgonlsnX5yOq+QCddonB
 HWmkLJPRqYj4TdC5Amk71hzOU4cMD0kDlEWJnOu2GxDUY7lkh8yZgVe0hVwUPPpxdKqZ
 HRQHAfDfq7HZCJHMTcomusQoGJ9v1y/sX41c0g6GpvkH7w8jz20R+K19cmPSvUeqgcLj
 WsRjd9C20MuIkCEMrI4HUrpGTguIlxYCHPEwUNyaVtfX/BWMXrm9V1NRrXg9ttrIuZ7f
 PG0A==
X-Gm-Message-State: AB4q+uG9FMu8FaRi7qqBo7DwSA725397VZzfcYiQXDTJLOsP+QfzoUwd
 JUjObJCB1UOMnEuqC53ze4cI4RsRTigpghboGvg50hLG1hYHg/gkQ4Bu+Ix3zKxg29km6FzGQpe
 cFpEu218/WGkNLZDLgDHqwFNEogqOBufLVslGpVEqTqP/W3i4mTV/rO1bzFp60czYieZs8SJJVL
 B6mcpnGg==
X-Gm-Gg: AZFdTZduYAyDmSZoZLnnELQB73GitALtKxDPSoTEdDOxBldFb5usstwGFK1XecS5rf7
 TBWTl1xzfIsSeFFBknG45KZpzziYmTDrtEJLcMI43miljDYuuh+MLblENMts8/6XJ0ohQJJtKLM
 Y/cPzJWJlSZqhxVRNhv/Z7nGrHWU6hFUm5rxkiW6O+dILVMG2SXEVcMBl4quDFj9Ii3kwJHhG0y
 dmPM5dlXRP4/YOsF7Zne5M4BUYpnRnHZM58rJCofs0NT3UuXoUYhU0oYi5aQIOWC8fkJIkh5buB
 b+BtjRdsiUDqw4W+D+ENf2RM/UiYKI75aBJzjSb3ncdEp71RMWJsGzZHPxXeVIhk6HvcLz9xG7S
 nkITc7IaD4AQEMzhHsTZp3Gx+L4pUMDupoEnu5+3aCm575EYTVD1YiOTFWz+xr0ww6fyX22ojIu
 Drq5+vWmtHVz8jpZHzT1f+4CECza7mxxhKRofN77sepnraTm61TCUioR4KRav2AGDxDZDo24fP+
 1nZv4h4d3dCz+L6XT19lBAlmtSMKcIKPkxhyY7kZe2dHU6ESn3N+ecWy/ZkhxgN27ZaJNY0RE67
 stbZq193S3UAaU9qWsKgttZ4M4RGT9PQP6ptvunNcdeu7HO2oTcDEV5elvvyHyP/OEgzoshdl8s
 p1+96NMiVzD1qiVa2a+B5GSr6Og3paXpL+5EMFWCQzupa6LSSswoxnt2755Vb8T9tIshYcwdhbh
 d5UJ2Ehrv8R7qtDbQ6Qte7bcTaDb+e4DrE2OYTYw==
X-Received: by 2002:a05:600c:4684:b0:4bd:9135:5a95 with SMTP id
 5b1f17b1804b1-4bdcf85c88dmr226939015e9.2.1798242099786; 
 Fri, 25 Dec 2026 15:41:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm43693377f8f.30.2026.12.25.15.41.39
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:41:39 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 23:41:39 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I59e74992c6faef0900b525abcf6419df820ec806
X-Gerrit-Change-Number: 2484
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2484?usp=email>
X-Gerrit-Commit: 30a9fa4ca8b9d41af2239a9b792c8d75a2a4054e
References: <gerrit.1798242098000.I59e74992c6faef0900b525abcf6419df820ec806@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjQyMDk4MDAwLkk1OWU3NDk5MmM2ZmFlZjA5MDBiNTI1YWJjZjY0MTlkZjgyMGVjODA2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <154a90e9d86bc754049e16a51dd602699102a8ae-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhEuw-000000005Nu-2ST7
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Clarify that
 --peer-fingerprint trust model is pinning certificates
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5628629841041950923=="
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5628629841041950923==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="RdIdIPbF2fQ="; charset=UTF-8

--RdIdIPbF2fQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Arne Schwabe has uploaded this change for review=2E ( https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2484?usp=3Demail )


Change subject: Clarify that --p=
eer-fingerprint trust model is pinning certificates
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Clarify that --peer-fingerprint tr=
ust model is pinning certificates

The trust model of peer-fingerprint was =
always to pin certificates and
establish trust by the fingerprint of the ce=
rtificate=2E Explicitly state
this in the manual page and also ensure that =
--crl-verify errors out
when used with --peer-fingerpint and not being sile=
ntly ignored=2E

Reported-By: tikipiya
Change-Id: I59e74992c6faef0900b525ab=
cf6419df820ec806
Signed-off-by: Arne Schwabe <arne@rfc2549=2Eorg>
---
M doc=
/man-sections/tls-options=2Erst
M src/openvpn/options=2Ec
2 files changed, =
9 insertions(+), 0 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:=
29418/openvpn refs/changes/84/2484/1

diff --git a/doc/man-sections/tls-opt=
ions=2Erst b/doc/man-sections/tls-options=2Erst
index 3aa710c=2E=2E47aba61 =
100644
--- a/doc/man-sections/tls-options=2Erst
+++ b/doc/man-sections/tls-=
options=2Erst
@@ -676,6 +676,10 @@
   optional=2E This allows the he ``--pe=
er-fingerprint`` to be used as alternative to a PKI with
   self-signed cer=
tificates for small setups=2E See the examples section for such a setup=2E
=
 
+  Note: the ``--peer-fingerprint`` options pins certificates that are al=
lowed
+  to connect=2E This also mean that many typical conditions that inv=
alidate a
+  certificate such as certificate expiry are ignored as well=2E
=
+
 --verify-x509-name args
   Accept connections only if a host's X=2E509 n=
ame is equal to **name=2E** The
   remote host must also pass all other tes=
ts of verification=2E
diff --git a/src/openvpn/options=2Ec b/src/openvpn/op=
tions=2Ec
index 68d8062=2E=2Ed513752 100644
--- a/src/openvpn/options=2Ec
+=
++ b/src/openvpn/options=2Ec
@@ -3131,6 +3131,11 @@
         o->verify_hash=
_no_ca =3D true;
     }
 
+    if (o->crl_file && o->verify_hash_no_ca)
+  =
  {
+        msg(M_USAGE, "Option 'crl-verfy' must used together with 'ca' =
or 'capath'");
+    }
+
     if (o->config && streq(o->config, "stdin") && =
o->remap_sigusr1 =3D=3D SIGHUP)
     {
         msg(M_USAGE, "Options 'conf=
ig stdin' and 'remap-usr1 SIGHUP' are "

-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2484?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: m=
aster
Gerrit-Change-Id: I59e74992c6faef0900b525abcf6419df820ec806
Gerrit-Ch=
ange-Number: 2484
Gerrit-PatchSet: 1
Gerrit-Owner: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>

--RdIdIPbF2fQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Arne Schwabe has =
uploaded this change for <strong>review</strong>=2E</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2484?usp=3Demail">View Change</a></p><=
pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;">Clarify that --peer-fingerprint trust model is pinning certifi=
cates<br><br>The trust model of peer-fingerprint was always to pin certific=
ates and<br>establish trust by the fingerprint of the certificate=2E Explic=
itly state<br>this in the manual page and also ensure that --crl-verify err=
ors out<br>when used with --peer-fingerpint and not being silently ignored=
=2E<br><br>Reported-By: tikipiya<br>Change-Id: I59e74992c6faef0900b525abcf6=
419df820ec806<br>Signed-off-by: Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;<br>=
---<br>M doc/man-sections/tls-options=2Erst<br>M src/openvpn/options=2Ec<br=
>2 files changed, 9 insertions(+), 0 deletions(-)<br><br></pre><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/84/248=
4/1</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/doc/man-sections/tls-options=2Erst b/doc/man-secti=
ons/tls-options=2Erst</span><br><span>index 3aa710c=2E=2E47aba61 100644</sp=
an><br><span>--- a/doc/man-sections/tls-options=2Erst</span><br><span>+++ b=
/doc/man-sections/tls-options=2Erst</span><br><span>@@ -676,6 +676,10 @@</s=
pan><br><span>   optional=2E This allows the he ``--peer-fingerprint`` to b=
e used as alternative to a PKI with</span><br><span>   self-signed certific=
ates for small setups=2E See the examples section for such a setup=2E</span=
><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Note:=
 the ``--peer-fingerprint`` options pins certificates that are allowed</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+  to connect=2E This als=
o mean that many typical conditions that invalidate a</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  certificate such as certificate expiry =
are ignored as well=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span> --verify-x509-name args</span><br><span>   Accept conn=
ections only if a host&#39;s X=2E509 name is equal to **name=2E** The</span=
><br><span>   remote host must also pass all other tests of verification=2E=
</span><br><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=
=2Ec</span><br><span>index 68d8062=2E=2Ed513752 100644</span><br><span>--- =
a/src/openvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</sp=
an><br><span>@@ -3131,6 +3131,11 @@</span><br><span>         o-&gt;verify_h=
ash_no_ca =3D true;</span><br><span>     }</span><br><span> </span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (o-&gt;crl_file &amp;&amp; =
o-&gt;verify_hash_no_ca)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        m=
sg(M_USAGE, &quot;Option &#39;crl-verfy&#39; must used together with &#39;c=
a&#39; or &#39;capath&#39;&quot;);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span>     if (o-&gt;config &amp;&amp; streq(o-&gt;config, &quo=
t;stdin&quot;) &amp;&amp; o-&gt;remap_sigusr1 =3D=3D SIGHUP)</span><br><spa=
n>     {</span><br><span>         msg(M_USAGE, &quot;Options &#39;config st=
din&#39; and &#39;remap-usr1 SIGHUP&#39; are &quot;</span><br></pre><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2484?usp=
=3Demail">change 2484</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2484?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I59e74992c6faef0900b525abcf6419df820ec806 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2484 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>

</body></html>
--RdIdIPbF2fQ=--


--===============5628629841041950923==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5628629841041950923==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5628629841041950923==--

