Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFBB606A335
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 11:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JevBNKhj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mUTKl73x;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LHyB70k3;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KvJXPunX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=+ZOlo0QtwWcXaRzQ9UXUP0yxoyTJCkTJq/Zu57yW9lo=; b=JevBNKhjB6Cocv2ZRVSXx0XSgX
	0puMsUcXEvm1XYnbDhfPkvp+m0onEyWq0HDtkjzfhbiC9jRftFHiAS1E/sBDRZFlnU5KzIVS8VbYs
	3+wGAB/zb2qKRaIFxU9TnwnM+PLsZqhhnkGTrUj0SpPW8tlUd31Qr6y3/XBjuVCKDCbY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xirvP-000000006Ro-1N91;
	Wed, 30 Dec 2026 11:32:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xirv0-000000006RO-268H
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 11:32:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=R1CbooE6baBmgECoPzna1WTlNN3wl/tuIfbhoSm32hA=; b=mUTKl73xuGiD7ihLV6oU/YqBoh
 XZUkeVDZq2Ea2Ay8tWiHzRaIDqfI0DY6N85pUOz8PWaadJLEVtRyMNL7KzJ3UFesNQCTdlK0giUEq
 iK/S/9xUe2k5FzfW3mujkAyzxpmo0IUCR9I8aCvoVkSfDxMFspNa//vcTEobtrxgxGHo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=R1CbooE6baBmgECoPzna1WTlNN3wl/tuIfbhoSm32hA=; b=LHyB70k3phttbm3nspEPUoGvY5
 H1LS31Z2+KgxBPLt3WJ5OiNjJIhEl/GImVj4Fvp8GCnUpy30MwN/jOOe4nxdejfOrrFB8xxZRqLW+
 CA2oZujP2m3O0azRhOmfRbStMar3VVg6+h8Amhe7H7AMnmECCMtRZJSWPtCb+X4179iY=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xirut-00000000083-1eNw for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 11:32:29 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so50421925e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 03:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798630341; x=1799235141; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=R1CbooE6baBmgECoPzna1WTlNN3wl/tuIfbhoSm32hA=;
 b=KvJXPunXLT3dcGBNk0dKYAh4IWqgSfKS0gKdxe7HJOli1593fkkT/wOncK6EpjjXMk
 eg6R+bx1P4hKeZuvXwGKR4r11B9EEYwb3rXb7fC7OkYUxt1mVeYEmDDUNaRWT9A/n7H3
 AHO8WEE6HldhZc2xigqAS3DorneFI9xzFz/9/K2J+kC0j2//OkJ0mKzZu+oIY/WwYkKH
 +lQo9/SV/m+WBTfW8k2ABw3eNjrpGLfMi6fT3NZTRgScc3Tq2ND5e7FwmDWQ5IJQ5yOZ
 4XSqb32iRh6HWh1bHZB//Bg5hu8QGDRWVBN+f1bUMenrISk4dUR/4VtyXtAaDsCsfER+
 r0jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798630341; x=1799235141;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R1CbooE6baBmgECoPzna1WTlNN3wl/tuIfbhoSm32hA=;
 b=kOKbSWw86BZU4u12wkWaAshX2HtHX0w3lEGEY5JntEubQT3GKzgrsW/6R/P5wLE4gp
 qjThxkSJ8qrFYi820gy6i/gLwXF7TiNJavtq7iCll28GcsNOkBpVLzIorWpvqqTGGMET
 9BXtRedH8CEYU2eyGdd9GT0VQUjppzC6BV0JNRBI/GwAsEpUI7FtUHiW49D95rXbzMU1
 Rr7Xcucb3dJdcPgzuz/GdfReFqUmXxw7WCIAVX3vfxHeN28YWel0ZcfvT+QZ0ht8GXr2
 ar2BFlWf+Gmw2YdHXyfMgkcAWy2tFBzp6RglPg/odVw8jupbeTrTThD/SKf9B1+Og5E0
 eHAw==
X-Gm-Message-State: AB4q+uFmiGqOa3sUOZ4QxhJ1Bmbhw/3op8MsVWWB/qlYCsHxvd2Po97B
 hSj9fQsgKBkfSiWM50Hj02bCFxMLKiR4irMXDkvc89fLQeT3T0XBXj4qOcOeRV3OLwR9+UjxT1i
 ljeDgsMiEKeDLxw6Sq4wMN9Hk1bO4NqMdSYAA7PdwhNFJ7LHyI7w/a4NaPE3NIpH4+mOXZjFWsO
 c0P3ZfSg==
X-Gm-Gg: AZFdTZcCV+jBzdQF3H3Zns9+uPU0GMN5lrE34qxDey+Lp8VeG0cwnEkU6jNVr1K7p/u
 /RPtfrzyb9hrahIl1VtBY0w9o+r9WIzZ9gZmwc99QUGbi/LINqT/wXuMu+19RsPEDXYh54FDIQq
 quNClSEF7+syRZgCUXrO4NfET/9MfL1hM+BjfPwbMho1+YM7AU+PRKrd9FmUgp55g/50ZLUWh5P
 hDYyf5GX8En5mSdsFdsB/b0B0Sgx6gxf6JEF8/u8sfEsSYc7rTos0s2gKZNn7GDXikc4JJMBEeP
 LobuXfGIUFX3ysH/epvaQDhZQRbFvvW7gF1LSGN9y/3nTJ3qYIlP6frddJDiBt+L5JavWwj1b0A
 Q/JlClevkZlO/g9oswUKAcwtgY7XG7ab5UxI0eCpEKJJ2wvq7vAI3hpSW3j7jHDyDZ3teyRuWKd
 ivs24AIbvKq0UwfCc8X1SXJc9frCEril8XysEAWaazNOIiaL9hnqmTDvd4DNqGx9Kbugn//cg1P
 byIZTqvuWsUc4b6SvT3CTlhiwEVbntYbCJumYLdcBnwsWBLR1yVydn8+UQpJynjNHArhB4esROs
 kqQUxDnbjGGJjQnvfxScRW/1mRdolJbwB/3MbCeF1B84k51frU/7nXlinDAGIOtQOyOYzgbLPtS
 871ISSlzYnXtaw/iecTvbq1DZlzOnqW2JsspvPiBirQ90/9yx276T97PG+U8wEFO35JGr4R9G7U
 zIA6panvmYEM9GtakdUEPzXOs1fAbuekSz7dF1AA==
X-Received: by 2002:a05:600d:82f1:b0:4bf:3937:a9e with SMTP id
 5b1f17b1804b1-4bf39370c50mr125768425e9.3.1798630340579; 
 Wed, 30 Dec 2026 03:32:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf3baa405dsm177919175e9.14.2026.12.30.03.32.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 03:32:20 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 11:32:19 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
X-Gerrit-Change-Number: 2511
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2511?usp=email>
X-Gerrit-Commit: c36a354595ef838994852dd658c8fac33af128b1
References: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjMwMzM2MDAwLklhZWNkZGFhNWU3YTE2ZTMwNThmNzdkOGQ5NDE3YzJjYWFlNDY4MTY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8204224d608c9ca5f3d514380a4f395fefe1d6ce-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xirut-00000000083-1eNw
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tls-crypt-v2:
 default to force-cookie
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3640175177162600910=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3640175177162600910==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="aWQRs4lcc9I="; charset=UTF-8

--aWQRs4lcc9I=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2511?usp=3Demail

to review the following change=2E
=


Change subject: tls-crypt-v2: default to force-cookie
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

tls-crypt-v2: default to force-=
cookie

To support tls-crypt-v2 clients that can't resend their wrapped cli=
ent
key, a UDP server has to create state for the first packet it receives
=
from such a client=2E That enables state exhaustion attacks, which the
cook=
ie based handshake was designed to prevent=2E When we introduced that
hands=
hake in 2=2E6, we chose to accept older clients by default to not
break exi=
sting setups=2E

By now, all supported releases do support the cookie based=
 handshake=2E So
switch to the secure default, and require users that still=
 need to
support 2=2E5 and older clients to explicitly set allow-noncookie=
=2E

Refused clients will just see their connection attempts time out=2E To=

help admins figure out why, log refused connection attempts at verb 3
inst=
ead of verb 7=2E The connect-freq-initial limit prevents this from
flooding=
 the log=2E

This only changes the behaviour of UDP servers=2E TCP servers =
do not use
the cookie based handshake, and still accept older clients=2E

C=
hange-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
Signed-off-by: Steffan =
Karger <steffan@karger=2Eme>
---
M Changes=2Emd
M doc/man-sections/tls-opti=
ons=2Erst
M src/openvpn/mudp=2Ec
M src/openvpn/options=2Ec
4 files changed,=
 13 insertions(+), 5 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Ene=
t:29418/openvpn refs/changes/11/2511/1

diff --git a/Changes=2Emd b/Changes=
=2Emd
index a2f2a69=2E=2E5499dd57 100644
--- a/Changes=2Emd
+++ b/Changes=
=2Emd
@@ -57,6 +57,13 @@
   command sources `dns_vars_file`, you can remove=
 that, the variable is no
   longer set=2E
 
+* **`--tls-crypt-v2` now defa=
ults to `force-cookie`**
+
+  UDP servers using `--tls-crypt-v2` no longer =
accept tls-crypt-v2 clients that
+  do not support the cookie based handsha=
ke, i=2Ee=2E OpenVPN 2=2E5 and older=2E Use
+  `--tls-crypt-v2 keyfile allo=
w-noncookie` if you still need to support such
+  clients=2E
+
 ## Maintain=
er-visible changes
 
 - The configure-time option `--enable-debug` is no lo=
nger  available
diff --git a/doc/man-sections/tls-options=2Erst b/doc/man-s=
ections/tls-options=2Erst
index 3aa710c=2E=2E71196c2 100644
--- a/doc/man-s=
ections/tls-options=2Erst
+++ b/doc/man-sections/tls-options=2Erst
@@ -551,=
8 +551,8 @@
   clients that support a cookie based stateless three way hand=
shake that
   avoids replay attacks and state exhaustion on the server side=
 (OpenVPN
   2=2E6 and later)=2E The option :code:`allow-noncookie` explici=
tly allows
-  older tls-crypt-v2 clients=2E The default is (currently)
-  :=
code:`allow-noncookie`=2E
+  older tls-crypt-v2 clients=2E The default is :=
code:`force-cookie` (since
+  OpenVPN 2=2E8, :code:`allow-noncookie` before=
 that)=2E
 
 --tls-crypt-v2-verify cmd
   Run command ``cmd`` to verify the=
 metadata of the client-specific
diff --git a/src/openvpn/mudp=2Ec b/src/op=
envpn/mudp=2Ec
index 783daf0=2E=2E4a1575a 100644
--- a/src/openvpn/mudp=2Ec=

+++ b/src/openvpn/mudp=2Ec
@@ -193,13 +193,13 @@
         {
             /=
* For tls-crypt-v2 we need to keep the state of the first packet
          =
    * to store the unwrapped key if the client doesn't support resending
- =
            * the wrapped key=2E Unless the user specifically disallowed
- =
            * compatibility with such clients to avoid state exhaustion */
=
+             * the wrapped key=2E To avoid state exhaustion, only do so if=
 the
+             * user explicitly allowed such clients */
             i=
f (tas->tls_wrap=2Eopt=2Eflags & CO_FORCE_TLSCRYPTV2_COOKIE)
             {=

                 struct gc_arena gc =3D gc_new();
                 const c=
har *peer =3D print_link_socket_actual(&m->top=2Ec2=2Efrom, &gc);
-        =
        msg(D_MULTI_DEBUG,
+                msg(D_MULTI_LOW,
              =
       "tls-crypt-v2 force-cookie is enabled, "
                     "ignor=
ing connection attempt from old client (%s)",
                     peer);
d=
iff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 01e48ff=
=2E=2Ef41902d 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/option=
s=2Ec
@@ -833,6 +833,7 @@
     o->ce=2Emssfix =3D 0;
     o->ce=2Emssfix_de=
fault =3D true;
     o->ce=2Emssfix_encap =3D true;
+    o->ce=2Etls_crypt_=
v2_force_cookie =3D true;
     o->route_default_table_id =3D NET_ROUTE_TABL=
E_DEFAULT;
     o->route_delay_window =3D 30;
     o->resolve_retry_seconds=
 =3D RESOLV_RETRY_INFINITE;

-- 
To view, visit https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2511?usp=3Demail
To unsubscribe, or for help writing mail f=
ilters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-M=
essageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-=
Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
Gerrit-Change-Number: =
2511
Gerrit-PatchSet: 1
Gerrit-Owner: Steffan Karger <steffan@karger=2Eme>
=
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openv=
pn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>

--aWQRs4lcc9I=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Steffan Karger would like Arn=
e Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail">View Change</a></p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">tls-crypt-v2: default to force-cookie<br><br>To support tls-c=
rypt-v2 clients that can&#39;t resend their wrapped client<br>key, a UDP se=
rver has to create state for the first packet it receives<br>from such a cl=
ient=2E That enables state exhaustion attacks, which the<br>cookie based ha=
ndshake was designed to prevent=2E When we introduced that<br>handshake in =
2=2E6, we chose to accept older clients by default to not<br>break existing=
 setups=2E<br><br>By now, all supported releases do support the cookie base=
d handshake=2E So<br>switch to the secure default, and require users that s=
till need to<br>support 2=2E5 and older clients to explicitly set allow-non=
cookie=2E<br><br>Refused clients will just see their connection attempts ti=
me out=2E To<br>help admins figure out why, log refused connection attempts=
 at verb 3<br>instead of verb 7=2E The connect-freq-initial limit prevents =
this from<br>flooding the log=2E<br><br>This only changes the behaviour of =
UDP servers=2E TCP servers do not use<br>the cookie based handshake, and st=
ill accept older clients=2E<br><br>Change-Id: Iaecddaa5e7a16e3058f77d8d9417=
c2caae468168<br>Signed-off-by: Steffan Karger &lt;steffan@karger=2Eme&gt;<b=
r>---<br>M Changes=2Emd<br>M doc/man-sections/tls-options=2Erst<br>M src/op=
envpn/mudp=2Ec<br>M src/openvpn/options=2Ec<br>4 files changed, 13 insertio=
ns(+), 5 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eop=
envpn=2Enet:29418/openvpn refs/changes/11/2511/1</pre><pre style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/Chang=
es=2Emd b/Changes=2Emd</span><br><span>index a2f2a69=2E=2E5499dd57 100644</=
span><br><span>--- a/Changes=2Emd</span><br><span>+++ b/Changes=2Emd</span>=
<br><span>@@ -57,6 +57,13 @@</span><br><span>   command sources `dns_vars_f=
ile`, you can remove that, the variable is no</span><br><span>   longer set=
=2E</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+* **`--tls-crypt-v2` now defaults to `force-cookie`**</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+  UDP servers using `--tls-crypt-v2` no longer accept tls-=
crypt-v2 clients that</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  do not support the cookie based handshake, i=2Ee=2E OpenVPN 2=2E5 and o=
lder=2E Use</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  `--tls=
-crypt-v2 keyfile allow-noncookie` if you still need to support such</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+  clients=2E</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> ## Maintainer-v=
isible changes</span><br><span> </span><br><span> - The configure-time opti=
on `--enable-debug` is no longer  available</span><br><span>diff --git a/do=
c/man-sections/tls-options=2Erst b/doc/man-sections/tls-options=2Erst</span=
><br><span>index 3aa710c=2E=2E71196c2 100644</span><br><span>--- a/doc/man-=
sections/tls-options=2Erst</span><br><span>+++ b/doc/man-sections/tls-optio=
ns=2Erst</span><br><span>@@ -551,8 +551,8 @@</span><br><span>   clients tha=
t support a cookie based stateless three way handshake that</span><br><span=
>   avoids replay attacks and state exhaustion on the server side (OpenVPN<=
/span><br><span>   2=2E6 and later)=2E The option :code:`allow-noncookie` e=
xplicitly allows</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  old=
er tls-crypt-v2 clients=2E The default is (currently)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-  :code:`allow-noncookie`=2E</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+  older tls-crypt-v2 clients=2E Th=
e default is :code:`force-cookie` (since</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+  OpenVPN 2=2E8, :code:`allow-noncookie` before that)=
=2E</span><br><span> </span><br><span> --tls-crypt-v2-verify cmd</span><br>=
<span>   Run command ``cmd`` to verify the metadata of the client-specific<=
/span><br><span>diff --git a/src/openvpn/mudp=2Ec b/src/openvpn/mudp=2Ec</s=
pan><br><span>index 783daf0=2E=2E4a1575a 100644</span><br><span>--- a/src/o=
penvpn/mudp=2Ec</span><br><span>+++ b/src/openvpn/mudp=2Ec</span><br><span>=
@@ -193,13 +193,13 @@</span><br><span>         {</span><br><span>          =
   /* For tls-crypt-v2 we need to keep the state of the first packet</span>=
<br><span>              * to store the unwrapped key if the client doesn&#3=
9;t support resending</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
             * the wrapped key=2E Unless the user specifically disallowed</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-             * compatib=
ility with such clients to avoid state exhaustion */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+             * the wrapped key=2E To avoi=
d state exhaustion, only do so if the</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+             * user explicitly allowed such clients */</s=
pan><br><span>             if (tas-&gt;tls_wrap=2Eopt=2Eflags &amp; CO_FORC=
E_TLSCRYPTV2_COOKIE)</span><br><span>             {</span><br><span>       =
          struct gc_arena gc =3D gc_new();</span><br><span>                =
 const char *peer =3D print_link_socket_actual(&amp;m-&gt;top=2Ec2=2Efrom, =
&amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
    msg(D_MULTI_DEBUG,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                msg(D_MULTI_LOW,</span><br><span>                     &q=
uot;tls-crypt-v2 force-cookie is enabled, &quot;</span><br><span>          =
           &quot;ignoring connection attempt from old client (%s)&quot;,</s=
pan><br><span>                     peer);</span><br><span>diff --git a/src/=
openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>index 01e48ff=
=2E=2Ef41902d 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><b=
r><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -833,6 +833,7 @@</=
span><br><span>     o-&gt;ce=2Emssfix =3D 0;</span><br><span>     o-&gt;ce=
=2Emssfix_default =3D true;</span><br><span>     o-&gt;ce=2Emssfix_encap =
=3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    o-&gt;=
ce=2Etls_crypt_v2_force_cookie =3D true;</span><br><span>     o-&gt;route_d=
efault_table_id =3D NET_ROUTE_TABLE_DEFAULT;</span><br><span>     o-&gt;rou=
te_delay_window =3D 30;</span><br><span>     o-&gt;resolve_retry_seconds =
=3D RESOLV_RETRY_INFINITE;</span><br></pre><p>To view, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail">change 2511</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Iaec=
ddaa5e7a16e3058f77d8d9417c2caae468168 </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2511 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Steffan Karger &lt;=
steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--aWQRs4lcc9I=--


--===============3640175177162600910==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3640175177162600910==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3640175177162600910==--

