Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9796C606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 13:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DAoU4WHg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=R+pSeSda;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TXje7DGH;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VyfIF1vk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9s+XzKk7yhctQdDVOM/MPudLkFdphPcuRe3kHpocu6U=; b=DAoU4WHgpwEIBpSHh1QxUyL4nP
	1hMSAs5PSu7RMd2EIeOrVDB4Sj+6sHfgI4M8i33M+ZTwf8CU0rG8m/7BxW8OWziHpO44yRRkh5PAN
	moK3p4xkjbtWzbjBY9a9br0ygMQpDssrro2UW9NiUbohsI75nthTPPYyWwmb75EiLouc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xitdZ-000000003Fe-1Zvo;
	Wed, 30 Dec 2026 13:22:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xitdV-000000003FK-3zkQ
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 13:22:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8UG6iaxNtmmJ44XyXK1ta02Wq/7fPDFKsg/aD80QgBM=; b=R+pSeSdaS5g3dF1r5F+zRZKPhR
 l/fo9k/ykJAjUfKKX1iEd315Hu/nEvO98wgiUfWW6qgDhPfWf5gLpq5dGX4Y6qqeMs0Y57m3nDSwd
 0o0bCnc4psyKG48TbuQ+dBxzUZErByeTB4ykAOAmdzqRCFyPWVetWMMArDQXTBfc1LYk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8UG6iaxNtmmJ44XyXK1ta02Wq/7fPDFKsg/aD80QgBM=; b=TXje7DGHZSecfQNZi3ZeLn8JCa
 8ZtdWI9qLrCcX5CU7YV9HM07EvkQH4r2YTb4rb0A2lnOdGb2mqWXo6orxiwejF0j0bSE6brtL8VeN
 XBb8rfNxUTDqwWMqzdBhml3Ciw/f3yt8CJPXW8/PPJzGhovFQquGzBKM7o+9KuUmj37s=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xitdU-0000000019B-20Cb for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 13:22:37 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso51004505e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 05:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798636950; x=1799241750; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8UG6iaxNtmmJ44XyXK1ta02Wq/7fPDFKsg/aD80QgBM=;
 b=VyfIF1vkYWSdQXrATngOAiur3h2+f07skZ8zdRbk6CpbJ/6S3FFN7Y8xfSiRIvYMML
 LXHQmpdY09GFQaPU1QwBWnC5zBmXiHA033OxOqPPjl3Mb5CUvv39EDCl3QehXh7wmxQW
 e3yNpsfVzRZrbGlgpShBRToL5wbRP81CSbFTuzUk4fsXU+krCaq9k36qBIIxtWZQhIae
 SwKSUWaLN4VdUHHSnulcM2ZsuP2zipjxPIkDlRB5Yp/o9Qx6adQK97j9i+jLjGajxI5V
 AdAwjXTP3xDpolGqqm3YHji3fZGO6rkjLF0RZ7A9S3YRGfavDx4R/nSZ2A67uOxYau1R
 N1LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798636950; x=1799241750;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=8UG6iaxNtmmJ44XyXK1ta02Wq/7fPDFKsg/aD80QgBM=;
 b=EmVyf+jWAKj7g7ccA534WiL/x3LkJXvSLdwAig0EBuPEHwLXMC7wIHCKz3zi4d3QMw
 3wT6PL2yb5DJ0s8kGfXyKDW2MNlNdBcw5vZDVZH66dKPXT2UoAQqt7CbsUU2LxNn6sD8
 H30/iCPuCsiSO4BcMvb6yuD89+1eFdAv/pOOHa+LZCOiV0ILqEdtgjgXhNgmwy4jrII+
 tMSXzZXxaWMa0Urp27w/ZNyIWBHUI499yYdgY/E8UEYYsbAcn71m1DE7iB2DCBJzSCVa
 4hpr/d5mjjsqcukZzVFF8zabecuav82VcRHLSOtd2z6Y8CV4aNxmqH1gfNl6As2jLwJI
 Zvpw==
X-Gm-Message-State: AB4q+uEOklxxEmb7WG9j4HyWk6AEU2IijxMa+PQxZZOjctRWYzwlRyvt
 6PTROBGW01FqhJSoGbw1pSCiH4c6D+yN5cHRbvKizhDuow5lnMw/PDAWU7Mcsw1LCj4c23g0+XA
 FDtaWWBtfrQOdZiBMyDe13wZDWFMYPxEy+htz0UW7TxH7UgC52kPY8LrIGahQ9Xwh40hQ
X-Gm-Gg: AZFdTZf8NwwSHWapjIydpfOMixBopmSH024z0aKTezGiYpbbiJM3pG8mNiRhG1cjCpj
 4TPhinZVH9iMCi85SWatoCK1RqmSDqMqrnWHGKpGcL6gJ4QEuYy3jbYP+1wi0YhjYf0mbWfRMNB
 6rbuErmCy6Qr9RIFbNVV8X7DNEF0UVwNZdMorkrcs/sjv7Tt3kG6sS+ioVhX1nbvfOPO2brk9nD
 SSBhpL0RmMWPFlcvfLYeA4ie38QxIc6OfCSzLUKih/LKvp3U9MligJ5i+4Auc5V21o8ijF1TUzI
 MZknKtUMLK6Xo00rNjX8iiWkJfl8WqtiiJubLAtmzqI9oNoQqdQmJrgKddVNsjODZOPlPtgjTUH
 yLyDu1fjd/sB34MuleFLfxI/ZNiHgMDClcCJH55L+rOFPnhdAa0vKehhhXE6x1J1KaQVteB5cuI
 7CfTzPT1NzST9CQM6V4uyeK3qoP3NKILhFjcrB6r8LW53Y7+aLrdZ83PocOjvCvyilaCwQjx+2D
 QUDLI9nW5IC2iru1ThCUGgzDfl+Pw8YLdbvLixK/H+jJfc66b5S65A8RlOQmXnniZXIsUHrTwhQ
 LVh+bjxTr790237klxwXXykQM6JWcUyks7UBAoillGcdECCdSmZMnqUxomCK5/8WUW9pqFUHlyc
 gZ76ERoUEdIKKiE96/bP6UYymDu/ASYn2G3uMrgjpD00745/lQTQwQbWOzSysMk8aBZTxmNGEmU
 m29l8uZRD64DKvbfmxcGuJLGpxCOi1wXAGOe24SQ==
X-Received: by 2002:a05:600c:1384:b0:4bd:d632:4302 with SMTP id
 5b1f17b1804b1-4bdd6324795mr391157275e9.14.1798636949700; 
 Wed, 30 Dec 2026 05:22:29 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134464036sm51177330f8f.10.2026.12.30.05.22.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 05:22:29 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 13:22:28 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
X-Gerrit-Change-Number: 2511
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2511?usp=email>
X-Gerrit-Commit: 3b1090a9565f8d60d390d0c3cc20e62d01c19d93
In-Reply-To: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
References: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjMwMzM2MDAwLklhZWNkZGFhNWU3YTE2ZTMwNThmNzdkOGQ5NDE3YzJjYWFlNDY4MTY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <40524aaad79861d62bfb0ccaf0fe78d8af59f654-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xitdU-0000000019B-20Cb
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
Content-Type: multipart/mixed; boundary="===============0070707274424680578=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0070707274424680578==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="mLxfG79TPyo="; charset=UTF-8

--mLxfG79TPyo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Steffan Karger=2E

Hell=
o Arne Schwabe, 

I'd like you to reexamine a change=2E Please visit

    h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail

to look at the =
new patch set (#2)=2E

The following approvals got outdated and were remove=
d:
Code-Review+1 by Arne Schwabe


Change subject: tls-crypt-v2: default to=
 force-cookie
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


tls-crypt-v2: default to force-cookie

To support tls-crypt-v2 clients th=
at can't resend their wrapped client
key, a UDP server has to create state =
for the first packet it receives
from such a client=2E That enables state e=
xhaustion attacks, which the
cookie based handshake was designed to prevent=
=2E When we introduced that
handshake in 2=2E6, we chose to accept older cl=
ients by default to not
break existing setups=2E

By now, all supported rel=
eases do support the cookie based handshake=2E So
switch to the secure defa=
ult, and require users that still need to
support 2=2E5 and older clients t=
o explicitly set allow-noncookie, or to
set compat-mode to 2=2E5=2Ex or low=
er=2E

Refused clients will just see their connection attempts time out=2E =
To
help admins figure out why, log refused connection attempts at verb 3
in=
stead of verb 7=2E The connect-freq-initial limit prevents this from
floodi=
ng the log=2E

This only changes the behaviour of UDP servers=2E TCP server=
s do not use
the cookie based handshake, and still accept older clients=2E
=

Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
Signed-off-by: Steffa=
n Karger <steffan@karger=2Eme>
---
M Changes=2Emd
M doc/man-sections/generi=
c-options=2Erst
M doc/man-sections/tls-options=2Erst
M src/openvpn/mudp=2Ec=

M src/openvpn/options=2Ec
M src/openvpn/options=2Eh
6 files changed, 26 in=
sertions(+), 5 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418=
/openvpn refs/changes/11/2511/2

diff --git a/Changes=2Emd b/Changes=2Emd
i=
ndex a2f2a69=2E=2E627a7a4 100644
--- a/Changes=2Emd
+++ b/Changes=2Emd
@@ -=
57,6 +57,13 @@
   command sources `dns_vars_file`, you can remove that, the=
 variable is no
   longer set=2E
 
+* **`--tls-crypt-v2` now defaults to `f=
orce-cookie`**
+
+  UDP servers using `--tls-crypt-v2` no longer accept tls=
-crypt-v2 clients that
+  do not support the cookie based handshake, i=2Ee=
=2E OpenVPN 2=2E5 and older=2E Use
+  `--tls-crypt-v2 keyfile allow-noncook=
ie` or `--compat-mode 2=2E5=2E0` if you still
+  need to support such clien=
ts=2E
+
 ## Maintainer-visible changes
 
 - The configure-time option `--en=
able-debug` is no longer  available
diff --git a/doc/man-sections/generic-o=
ptions=2Erst b/doc/man-sections/generic-options=2Erst
index 17e4372=2E=2Ead=
d4e68 100644
--- a/doc/man-sections/generic-options=2Erst
+++ b/doc/man-sec=
tions/generic-options=2Erst
@@ -70,6 +70,8 @@
 
   - 2=2E5=2Ex or lower: ``=
--allow-compression asym`` is automatically added
     to the configuration=
 if no other compression options are present=2E
+  - 2=2E5=2Ex or lower: ``=
allow-noncookie`` is added to ``--tls-crypt-v2`` when
+    ``force-cookie``=
 is not explicitly set=2E
   - 2=2E4=2Ex or lower: The cipher in ``--cipher=
`` is appended to
     ``--data-ciphers``=2E
   - 2=2E3=2Ex or lower: ``--d=
ata-ciphers-fallback`` is automatically added with
diff --git a/doc/man-sec=
tions/tls-options=2Erst b/doc/man-sections/tls-options=2Erst
index 3aa710c=
=2E=2Ed2eef26 100644
--- a/doc/man-sections/tls-options=2Erst
+++ b/doc/man=
-sections/tls-options=2Erst
@@ -551,8 +551,9 @@
   clients that support a c=
ookie based stateless three way handshake that
   avoids replay attacks and=
 state exhaustion on the server side (OpenVPN
   2=2E6 and later)=2E The op=
tion :code:`allow-noncookie` explicitly allows
-  older tls-crypt-v2 client=
s=2E The default is (currently)
-  :code:`allow-noncookie`=2E
+  older tls-=
crypt-v2 clients=2E The default is :code:`force-cookie` (since
+  OpenVPN 2=
=2E8, :code:`allow-noncookie` before that), unless
+  ``--compat-mode`` is =
set to 2=2E5=2Ex or lower=2E
 
 --tls-crypt-v2-verify cmd
   Run command ``=
cmd`` to verify the metadata of the client-specific
diff --git a/src/openvp=
n/mudp=2Ec b/src/openvpn/mudp=2Ec
index 783daf0=2E=2E4a1575a 100644
--- a/s=
rc/openvpn/mudp=2Ec
+++ b/src/openvpn/mudp=2Ec
@@ -193,13 +193,13 @@
      =
   {
             /* For tls-crypt-v2 we need to keep the state of the firs=
t packet
              * to store the unwrapped key if the client doesn't s=
upport resending
-             * the wrapped key=2E Unless the user specifi=
cally disallowed
-             * compatibility with such clients to avoid s=
tate exhaustion */
+             * the wrapped key=2E To avoid state exhaus=
tion, only do so if the
+             * user explicitly allowed such client=
s */
             if (tas->tls_wrap=2Eopt=2Eflags & CO_FORCE_TLSCRYPTV2_COO=
KIE)
             {
                 struct gc_arena gc =3D gc_new();
     =
            const char *peer =3D print_link_socket_actual(&m->top=2Ec2=2Efr=
om, &gc);
-                msg(D_MULTI_DEBUG,
+                msg(D_MULTI_=
LOW,
                     "tls-crypt-v2 force-cookie is enabled, "
        =
             "ignoring connection attempt from old client (%s)",
          =
           peer);
diff --git a/src/openvpn/options=2Ec b/src/openvpn/option=
s=2Ec
index 01e48ff=2E=2Ea0b6f72 100644
--- a/src/openvpn/options=2Ec
+++ b=
/src/openvpn/options=2Ec
@@ -833,6 +833,8 @@
     o->ce=2Emssfix =3D 0;
   =
  o->ce=2Emssfix_default =3D true;
     o->ce=2Emssfix_encap =3D true;
+   =
 o->ce=2Etls_crypt_v2_force_cookie =3D true;
+    o->ce=2Etls_crypt_v2_forc=
e_cookie_default =3D true;
     o->route_default_table_id =3D NET_ROUTE_TAB=
LE_DEFAULT;
     o->route_delay_window =3D 30;
     o->resolve_retry_second=
s =3D RESOLV_RETRY_INFINITE;
@@ -2705,6 +2707,12 @@
         append_cipher_=
to_ncp_list(o, o->ciphername);
     }
 
+    /* Versions < 2=2E6=2E0 do not=
 support the tls-crypt-v2 cookie handshake */
+    if (o->ce=2Etls_crypt_v2=
_force_cookie_default && need_compatibility_before(o, 20600))
+    {
+     =
   o->ce=2Etls_crypt_v2_force_cookie =3D false;
+    }
+
 #ifdef USE_COMP
 =
    /* Compression is deprecated and we do not want to announce support for=
 it
      * by default anymore, additionally DCO breaks with compression=2E=

@@ -7597,10 +7605,12 @@
         if (p[2] && streq(p[2], "force-cookie"))
=
         {
             options->ce=2Etls_crypt_v2_force_cookie =3D true;
+=
            options->ce=2Etls_crypt_v2_force_cookie_default =3D false;
    =
     }
         else if (p[2] && streq(p[2], "allow-noncookie"))
         {=

             options->ce=2Etls_crypt_v2_force_cookie =3D false;
+         =
   options->ce=2Etls_crypt_v2_force_cookie_default =3D false;
         }
  =
       else if (p[2])
         {
diff --git a/src/openvpn/options=2Eh b/src=
/openvpn/options=2Eh
index 466b79b=2E=2E994d85f 100644
--- a/src/openvpn/op=
tions=2Eh
+++ b/src/openvpn/options=2Eh
@@ -179,6 +179,7 @@
 
     /* Allow=
 only client that support resending the wrapped client key */
     bool tls=
_crypt_v2_force_cookie;
+    bool tls_crypt_v2_force_cookie_default; /* tru=
e if not explicitly set */
 };
 
 struct remote_entry

-- 
To view, visit h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail
To unsubscribe, =
or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
G=
errit-Branch: master
Gerrit-Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae4=
68168
Gerrit-Change-Number: 2511
Gerrit-PatchSet: 2
Gerrit-Owner: Steffan K=
arger <steffan@karger=2Eme>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc=
2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2En=
et>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Atte=
ntion: Steffan Karger <steffan@karger=2Eme>

--mLxfG79TPyo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Steffan Karger=2E </p>
<p>Steffan Karge=
r <strong>uploaded patch set #2</strong> to this change=2E</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail">View Change</=
a></p><p>The following approvals got outdated and were removed:
Code-Review=
+1 by Arne Schwabe</p><pre class=3D"blocks" style=3D"font-family: monospace=
,monospace; white-space: pre-wrap;">tls-crypt-v2: default to force-cookie<b=
r><br>To support tls-crypt-v2 clients that can&#39;t resend their wrapped c=
lient<br>key, a UDP server has to create state for the first packet it rece=
ives<br>from such a client=2E That enables state exhaustion attacks, which =
the<br>cookie based handshake was designed to prevent=2E When we introduced=
 that<br>handshake in 2=2E6, we chose to accept older clients by default to=
 not<br>break existing setups=2E<br><br>By now, all supported releases do s=
upport the cookie based handshake=2E So<br>switch to the secure default, an=
d require users that still need to<br>support 2=2E5 and older clients to ex=
plicitly set allow-noncookie, or to<br>set compat-mode to 2=2E5=2Ex or lowe=
r=2E<br><br>Refused clients will just see their connection attempts time ou=
t=2E To<br>help admins figure out why, log refused connection attempts at v=
erb 3<br>instead of verb 7=2E The connect-freq-initial limit prevents this =
from<br>flooding the log=2E<br><br>This only changes the behaviour of UDP s=
ervers=2E TCP servers do not use<br>the cookie based handshake, and still a=
ccept older clients=2E<br><br>Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caa=
e468168<br>Signed-off-by: Steffan Karger &lt;steffan@karger=2Eme&gt;<br>---=
<br>M Changes=2Emd<br>M doc/man-sections/generic-options=2Erst<br>M doc/man=
-sections/tls-options=2Erst<br>M src/openvpn/mudp=2Ec<br>M src/openvpn/opti=
ons=2Ec<br>M src/openvpn/options=2Eh<br>6 files changed, 26 insertions(+), =
5 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mon=
ospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/11/2511/2</pre><pre style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;"><span>diff --git a/Changes=2E=
md b/Changes=2Emd</span><br><span>index a2f2a69=2E=2E627a7a4 100644</span><=
br><span>--- a/Changes=2Emd</span><br><span>+++ b/Changes=2Emd</span><br><s=
pan>@@ -57,6 +57,13 @@</span><br><span>   command sources `dns_vars_file`, =
you can remove that, the variable is no</span><br><span>   longer set=2E</s=
pan><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+* **=
`--tls-crypt-v2` now defaults to `force-cookie`**</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+  UDP servers using `--tls-crypt-v2` no longer accept tls-crypt-=
v2 clients that</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  do=
 not support the cookie based handshake, i=2Ee=2E OpenVPN 2=2E5 and older=
=2E Use</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  `--tls-cry=
pt-v2 keyfile allow-noncookie` or `--compat-mode 2=2E5=2E0` if you still</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+  need to support such=
 clients=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span> ## Maintainer-visible changes</span><br><span> </span><br><span> =
- The configure-time option `--enable-debug` is no longer  available</span>=
<br><span>diff --git a/doc/man-sections/generic-options=2Erst b/doc/man-sec=
tions/generic-options=2Erst</span><br><span>index 17e4372=2E=2Eadd4e68 1006=
44</span><br><span>--- a/doc/man-sections/generic-options=2Erst</span><br><=
span>+++ b/doc/man-sections/generic-options=2Erst</span><br><span>@@ -70,6 =
+70,8 @@</span><br><span> </span><br><span>   - 2=2E5=2Ex or lower: ``--all=
ow-compression asym`` is automatically added</span><br><span>     to the co=
nfiguration if no other compression options are present=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+  - 2=2E5=2Ex or lower: ``allow-nonc=
ookie`` is added to ``--tls-crypt-v2`` when</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    ``force-cookie`` is not explicitly set=2E</span=
><br><span>   - 2=2E4=2Ex or lower: The cipher in ``--cipher`` is appended =
to</span><br><span>     ``--data-ciphers``=2E</span><br><span>   - 2=2E3=2E=
x or lower: ``--data-ciphers-fallback`` is automatically added with</span><=
br><span>diff --git a/doc/man-sections/tls-options=2Erst b/doc/man-sections=
/tls-options=2Erst</span><br><span>index 3aa710c=2E=2Ed2eef26 100644</span>=
<br><span>--- a/doc/man-sections/tls-options=2Erst</span><br><span>+++ b/do=
c/man-sections/tls-options=2Erst</span><br><span>@@ -551,8 +551,9 @@</span>=
<br><span>   clients that support a cookie based stateless three way handsh=
ake that</span><br><span>   avoids replay attacks and state exhaustion on t=
he server side (OpenVPN</span><br><span>   2=2E6 and later)=2E The option :=
code:`allow-noncookie` explicitly allows</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-  older tls-crypt-v2 clients=2E The default is (currentl=
y)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  :code:`allow-nonc=
ookie`=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  older tl=
s-crypt-v2 clients=2E The default is :code:`force-cookie` (since</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+  OpenVPN 2=2E8, :code:`allow-=
noncookie` before that), unless</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+  ``--compat-mode`` is set to 2=2E5=2Ex or lower=2E</span><br><=
span> </span><br><span> --tls-crypt-v2-verify cmd</span><br><span>   Run co=
mmand ``cmd`` to verify the metadata of the client-specific</span><br><span=
>diff --git a/src/openvpn/mudp=2Ec b/src/openvpn/mudp=2Ec</span><br><span>i=
ndex 783daf0=2E=2E4a1575a 100644</span><br><span>--- a/src/openvpn/mudp=2Ec=
</span><br><span>+++ b/src/openvpn/mudp=2Ec</span><br><span>@@ -193,13 +193=
,13 @@</span><br><span>         {</span><br><span>             /* For tls-c=
rypt-v2 we need to keep the state of the first packet</span><br><span>     =
         * to store the unwrapped key if the client doesn&#39;t support res=
ending</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             * =
the wrapped key=2E Unless the user specifically disallowed</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-             * compatibility with such=
 clients to avoid state exhaustion */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+             * the wrapped key=2E To avoid state exhausti=
on, only do so if the</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+             * user explicitly allowed such clients */</span><br><span>  =
           if (tas-&gt;tls_wrap=2Eopt=2Eflags &amp; CO_FORCE_TLSCRYPTV2_COO=
KIE)</span><br><span>             {</span><br><span>                 struct=
 gc_arena gc =3D gc_new();</span><br><span>                 const char *pee=
r =3D print_link_socket_actual(&amp;m-&gt;top=2Ec2=2Efrom, &amp;gc);</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                msg(D_MULTI_=
DEBUG,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
   msg(D_MULTI_LOW,</span><br><span>                     &quot;tls-crypt-v2=
 force-cookie is enabled, &quot;</span><br><span>                     &quot=
;ignoring connection attempt from old client (%s)&quot;,</span><br><span>  =
                   peer);</span><br><span>diff --git a/src/openvpn/options=
=2Ec b/src/openvpn/options=2Ec</span><br><span>index 01e48ff=2E=2Ea0b6f72 1=
00644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/s=
rc/openvpn/options=2Ec</span><br><span>@@ -833,6 +833,8 @@</span><br><span>=
     o-&gt;ce=2Emssfix =3D 0;</span><br><span>     o-&gt;ce=2Emssfix_defaul=
t =3D true;</span><br><span>     o-&gt;ce=2Emssfix_encap =3D true;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    o-&gt;ce=2Etls_crypt_v2_=
force_cookie =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    o-&gt;ce=2Etls_crypt_v2_force_cookie_default =3D true;</span><br><sp=
an>     o-&gt;route_default_table_id =3D NET_ROUTE_TABLE_DEFAULT;</span><br=
><span>     o-&gt;route_delay_window =3D 30;</span><br><span>     o-&gt;res=
olve_retry_seconds =3D RESOLV_RETRY_INFINITE;</span><br><span>@@ -2705,6 +2=
707,12 @@</span><br><span>         append_cipher_to_ncp_list(o, o-&gt;ciphe=
rname);</span><br><span>     }</span><br><span> </span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    /* Versions &lt; 2=2E6=2E0 do not support =
the tls-crypt-v2 cookie handshake */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (o-&gt;ce=2Etls_crypt_v2_force_cookie_default &amp;=
&amp; need_compatibility_before(o, 20600))</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        o-&gt;ce=2Etls_crypt_v2_force_cookie =3D false;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span> #ifdef USE_COMP</span><br>=
<span>     /* Compression is deprecated and we do not want to announce supp=
ort for it</span><br><span>      * by default anymore, additionally DCO bre=
aks with compression=2E</span><br><span>@@ -7597,10 +7605,12 @@</span><br><=
span>         if (p[2] &amp;&amp; streq(p[2], &quot;force-cookie&quot;))</s=
pan><br><span>         {</span><br><span>             options-&gt;ce=2Etls_=
crypt_v2_force_cookie =3D true;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            options-&gt;ce=2Etls_crypt_v2_force_cookie_default =
=3D false;</span><br><span>         }</span><br><span>         else if (p[2=
] &amp;&amp; streq(p[2], &quot;allow-noncookie&quot;))</span><br><span>    =
     {</span><br><span>             options-&gt;ce=2Etls_crypt_v2_force_coo=
kie =3D false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       options-&gt;ce=2Etls_crypt_v2_force_cookie_default =3D false;</span>=
<br><span>         }</span><br><span>         else if (p[2])</span><br><spa=
n>         {</span><br><span>diff --git a/src/openvpn/options=2Eh b/src/ope=
nvpn/options=2Eh</span><br><span>index 466b79b=2E=2E994d85f 100644</span><b=
r><span>--- a/src/openvpn/options=2Eh</span><br><span>+++ b/src/openvpn/opt=
ions=2Eh</span><br><span>@@ -179,6 +179,7 @@</span><br><span> </span><br><s=
pan>     /* Allow only client that support resending the wrapped client key=
 */</span><br><span>     bool tls_crypt_v2_force_cookie;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    bool tls_crypt_v2_force_cookie_def=
ault; /* true if not explicitly set */</span><br><span> };</span><br><span>=
 </span><br><span> struct remote_entry</span><br></pre><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail">chang=
e 2511</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2511 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Steffan =
Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Eso=
urceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>=


</body></html>
--mLxfG79TPyo=--


--===============0070707274424680578==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0070707274424680578==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0070707274424680578==--

