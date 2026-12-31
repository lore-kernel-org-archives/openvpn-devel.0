Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02D2606A31F
	for <openvpn-devel@archiver.kernel.org>; Thu, 31 Dec 2026 17:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QtQvgNmc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=a61Zr1uo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=T9h+7Z5C;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=c2Ax5RWb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UJ9jT6+1wQhyn4QrjOosq/n3cRYFlL7j6Jiz4+e/CdI=; b=QtQvgNmcpKztfoeO/FFLUsIkXg
	gvwo5d7Xf2LrQKxpUz4Kso1dwnW8snwifESVQogAwSRVjU/l5sT/h6PZ4iPYemqU2WGap03Nk56/p
	rDnYGZcBLcZMgzuJR0UaanYkwLr2ipLUkZFzvsw11QJbHSJIZK2YWPpGmwXrmK2fHujg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjJlQ-000000002wj-2QY9;
	Thu, 31 Dec 2026 17:16:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjJlO-000000002wc-1he6
 for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 17:16:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zcOON0C9aym6Chfe303xik7J2RGIgCVMhrsUS627npM=; b=a61Zr1uopP9fQVtxLd7VYz7hEx
 qY6q5YHs+HCB3tcy6isI8A5hehh7PgXncff0PTjjfVPp1Cfc5tC2i9XW/wX/f3VwkzRMLwlwlCNuY
 cOjiu/wbkPQruUIOQtilQcTpO5WmQucQHB/NttWGIC6uUMHxXcUC61vMIToORfsBOMrg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zcOON0C9aym6Chfe303xik7J2RGIgCVMhrsUS627npM=; b=T9h+7Z5C1rsi0NPT7hKVtv3ylE
 WAqUtPDQK4/SseRRrVSy37NeN5t2dyHCTsS1CrIPbkaFEJC2kaP1i5c5QaG3jNHIA8HrcWec6W860
 m1SgOxyPqIAWZAkaF4F3eXhNSCNsWo+lUOYuyf3SLs8sDmhNPmmz4msg5wEe71ds6sKg=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjJlM-000000001Iz-09zQ for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 17:16:30 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca7c7so51393035e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 31 Dec 2026 09:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798737381; x=1799342181; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zcOON0C9aym6Chfe303xik7J2RGIgCVMhrsUS627npM=;
 b=c2Ax5RWbW6lsb0TFcAa2IJtms08nTCLpPzeWH+dO4j3bZYC/UWAzsV8PNjNVnKCKV9
 CRnNiSOLHIkn0Fv441LMTcsXN9/G2z64EyrWSzjF9/7Ct5M9FhwtBdfgF+pbWoEW9GsC
 88TmvPOE2/S/TbkfMenP0hwHq4LNCCS6wN4oevdPW7IFeoCBU8eiILBOJ/Edd7HwuUyz
 EF02heOaqxN9Lu1Ft17plcD41WqEpxBIl2WzbGv6Gbk1qmKK24KwhZ495Q/EqWeMtmcb
 Um4I2LwIkGItQ6un1PXRfctJKQb2mlDQmkcOiK5iAB2YZgu8Hw+lWsQ1GBVzwvyTTGNg
 X99g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798737381; x=1799342181;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=zcOON0C9aym6Chfe303xik7J2RGIgCVMhrsUS627npM=;
 b=DA3K3HBSI1kq4Z8xFzwTjaQjQCSRiOlpi/KGdfiZLCzRAfqaZvY33xKAvDiB8cB97E
 qS4L8QROmBYpd4sNrB7c7l76cjhIggEKX6wlOOcCdoid4mD83Gn0V8JmHiqiIvIEdU1+
 ZK6gu/IEqElJY98/SGLIxs91JnkiCKfOYW6aa66owCYQ4oWIeQ0CLy1Mqc37mluu8uOK
 rCCb4cQFQafGQMfKV3NzcXuCpZ0oPBxE3M2tyK7G1MgbTpROcftSOMqws3J64SueIDdD
 x+G3hdfcpZ3sfkModp7KJGuEqy4T+JJKhJNO9ztrIeBZ04Ey3q6eIfB6FMrq3tlAVOr2
 KIHw==
X-Forwarded-Encrypted: i=1;
 AL+hErG9YqEMKikbOZeXLGo3MuO+E8OmOl3TU7LYfvAp48kbZTL0hGsPF1vNnOf95mc0LsHjSA0Y7b4pHRjZ2igv@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEVFG3J3h8Jun8m+Lp0YnMvSPzGXo4nfA1We1oBHJoovyo0QhAJ
 aWm8d1vrHO4v0aPZln08igMsAXCDt/tIMr19XleI9AmVdcX9FKow6d4NbtzNuBEexcp1psOA9P/
 +uGmh0odePu16ABPm2Lqi2Tlb0dMlahazByhWq+IAIwGkBF/kKnPR7TpolpK/aKBXNNOP
X-Gm-Gg: AZFdTZeJm+fuRociTmJ3qycCPvsuUFULZT8i5y/UQ1x5Opx8sJShcJ7jRRZ1WBR3XTh
 8bMFqfGgwGuxCvWdhJ0BDBoqHaFxRIiXw/fhTLu2v9mEpF2IV0jYT/Khau4yD9I3DMhWvmU7hus
 w9Fjorw2MnklbkWa3ILq9RTz5kc9GpCPeoogxZlchDXT31TAxsW1vCloTJBEyb69NAfp8xzEc1r
 HXcF6gBwxpBe892iJOPfLzdCnx6q5sAOHM0uWHG25Gnphvi62WTteitmyrZvomUpjM+mNjalRJf
 tcZ8yV0Gv36R0u5UN7eB/rH9VTA1hnY64hZdZEf3OQXcpAzq0rLCV5dFpSthV/tDhcgDfQx6OQp
 O2XJwPadpp/qHJUwj8AqH/15A6HtqnxM1MIpUbo14yRJDTMyyFBr6SatsdAcfR+vACMmJb6/aEV
 AI6A2mVnUUar85HZt4R+qSwJnZhbiNWLpIn4+3FJTCnC2S1rFGWANQnjdwunEvehH+4xYi0nkYI
 aG2fkkOC01V/f56/z+OiJaIRuYOvKRXteafE7lUi/wKy+v5f4VQYECmma55rXIEfe7bdFhfFAJg
 pdcKTlIhOosBmdveFJy1eEhxxUM5Y2pdr45wYOTPE+m0ckroO2qosr9dKFeDbKBtHtFIwUy24D/
 WeKNusa2SiCa5G89N2+JSkL7l7kW6pMJqvcUeNQrpr0ktX5sbj8+zr4iAUSrxlCYPwUj9LTZ+T1
 V0JvfqgXxl4scpeI9h1Q+o1MciUmlCC9sjdFCiIdM=
X-Received: by 2002:a05:600c:3492:b0:4a2:677:ad8e with SMTP id
 5b1f17b1804b1-4bdcf8e56famr470969695e9.34.1798737381200; 
 Thu, 31 Dec 2026 09:16:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad9a82sm624031755e9.3.2026.12.31.09.16.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 09:16:20 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 31 Dec 2026 17:16:20 +0000
To: Steffan Karger <steffan@karger.me>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
X-Gerrit-Change-Number: 2511
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2511?usp=email>
X-Gerrit-Commit: cc46e0121fc9f18d962aac9f6d726146113b303f
In-Reply-To: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
References: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjMwMzM2MDAwLklhZWNkZGFhNWU3YTE2ZTMwNThmNzdkOGQ5NDE3YzJjYWFlNDY4MTY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <97ddead4665d43a64de99c9971041fd3a3c0b449-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjJlM-000000001Iz-09zQ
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, steffan@karger.me
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1341535080851645965=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1341535080851645965==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="sm7PW1MaHjk="; charset=UTF-8

--sm7PW1MaHjk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2511?usp=3Demail )

Change subject: tls-crypt-v2: default to fo=
rce-cookie
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

t=
ls-crypt-v2: default to force-cookie

To support tls-crypt-v2 clients that =
can't resend their wrapped client
key, a UDP server has to create state for=
 the first packet it receives
from such a client=2E That enables state exha=
ustion attacks, which the
cookie based handshake was designed to prevent=2E=
 When we introduced that
handshake in 2=2E6, we chose to accept older clien=
ts by default to not
break existing setups=2E

By now, all supported releas=
es do support the cookie based handshake=2E So
switch to the secure default=
, and require users that still need to
support 2=2E5 and older clients to e=
xplicitly set allow-noncookie, or to
set compat-mode to 2=2E5=2Ex or lower=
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
Acked-by: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511
Message=
-Id: <20261230214133=2E9597-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2E=
kernel=2Eorg/openvpn-devel/20261230214133=2E9597-1-gert@greenie=2Emuc=2Ede
=
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M Changes=2Emd
M =
doc/man-sections/generic-options=2Erst
M doc/man-sections/tls-options=2Erst=

M src/openvpn/mudp=2Ec
M src/openvpn/options=2Ec
M src/openvpn/options=2Eh=

6 files changed, 26 insertions(+), 5 deletions(-)




diff --git a/Changes=
=2Emd b/Changes=2Emd
index a2f2a69=2E=2E627a7a4 100644
--- a/Changes=2Emd
+=
++ b/Changes=2Emd
@@ -57,6 +57,13 @@
   command sources `dns_vars_file`, yo=
u can remove that, the variable is no
   longer set=2E
 
+* **`--tls-crypt-=
v2` now defaults to `force-cookie`**
+
+  UDP servers using `--tls-crypt-v2=
` no longer accept tls-crypt-v2 clients that
+  do not support the cookie b=
ased handshake, i=2Ee=2E OpenVPN 2=2E5 and older=2E Use
+  `--tls-crypt-v2 =
keyfile allow-noncookie` or `--compat-mode 2=2E5=2E0` if you still
+  need =
to support such clients=2E
+
 ## Maintainer-visible changes
 
 - The config=
ure-time option `--enable-debug` is no longer  available
diff --git a/doc/m=
an-sections/generic-options=2Erst b/doc/man-sections/generic-options=2Erst
=
index 17e4372=2E=2Eadd4e68 100644
--- a/doc/man-sections/generic-options=2E=
rst
+++ b/doc/man-sections/generic-options=2Erst
@@ -70,6 +70,8 @@
 
   - 2=
=2E5=2Ex or lower: ``--allow-compression asym`` is automatically added
    =
 to the configuration if no other compression options are present=2E
+  - 2=
=2E5=2Ex or lower: ``allow-noncookie`` is added to ``--tls-crypt-v2`` when
=
+    ``force-cookie`` is not explicitly set=2E
   - 2=2E4=2Ex or lower: The=
 cipher in ``--cipher`` is appended to
     ``--data-ciphers``=2E
   - 2=2E=
3=2Ex or lower: ``--data-ciphers-fallback`` is automatically added with
dif=
f --git a/doc/man-sections/tls-options=2Erst b/doc/man-sections/tls-options=
=2Erst
index 3aa710c=2E=2Ed2eef26 100644
--- a/doc/man-sections/tls-options=
=2Erst
+++ b/doc/man-sections/tls-options=2Erst
@@ -551,8 +551,9 @@
   clie=
nts that support a cookie based stateless three way handshake that
   avoid=
s replay attacks and state exhaustion on the server side (OpenVPN
   2=2E6 =
and later)=2E The option :code:`allow-noncookie` explicitly allows
-  older=
 tls-crypt-v2 clients=2E The default is (currently)
-  :code:`allow-noncook=
ie`=2E
+  older tls-crypt-v2 clients=2E The default is :code:`force-cookie`=
 (since
+  OpenVPN 2=2E8, :code:`allow-noncookie` before that), unless
+  `=
`--compat-mode`` is set to 2=2E5=2Ex or lower=2E
 
 --tls-crypt-v2-verify c=
md
   Run command ``cmd`` to verify the metadata of the client-specific
dif=
f --git a/src/openvpn/mudp=2Ec b/src/openvpn/mudp=2Ec
index 783daf0=2E=2E4a=
1575a 100644
--- a/src/openvpn/mudp=2Ec
+++ b/src/openvpn/mudp=2Ec
@@ -193,=
13 +193,13 @@
         {
             /* For tls-crypt-v2 we need to keep t=
he state of the first packet
              * to store the unwrapped key if =
the client doesn't support resending
-             * the wrapped key=2E Unl=
ess the user specifically disallowed
-             * compatibility with suc=
h clients to avoid state exhaustion */
+             * the wrapped key=2E T=
o avoid state exhaustion, only do so if the
+             * user explicitly=
 allowed such clients */
             if (tas->tls_wrap=2Eopt=2Eflags & CO_=
FORCE_TLSCRYPTV2_COOKIE)
             {
                 struct gc_arena gc=
 =3D gc_new();
                 const char *peer =3D print_link_socket_actu=
al(&m->top=2Ec2=2Efrom, &gc);
-                msg(D_MULTI_DEBUG,
+        =
        msg(D_MULTI_LOW,
                     "tls-crypt-v2 force-cookie is=
 enabled, "
                     "ignoring connection attempt from old clie=
nt (%s)",
                     peer);
diff --git a/src/openvpn/options=2Ec =
b/src/openvpn/options=2Ec
index 01e48ff=2E=2Ea0b6f72 100644
--- a/src/openv=
pn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -833,6 +833,8 @@
     o->ce=
=2Emssfix =3D 0;
     o->ce=2Emssfix_default =3D true;
     o->ce=2Emssfix_=
encap =3D true;
+    o->ce=2Etls_crypt_v2_force_cookie =3D true;
+    o->ce=
=2Etls_crypt_v2_force_cookie_default =3D true;
     o->route_default_table_=
id =3D NET_ROUTE_TABLE_DEFAULT;
     o->route_delay_window =3D 30;
     o->=
resolve_retry_seconds =3D RESOLV_RETRY_INFINITE;
@@ -2705,6 +2707,12 @@
   =
      append_cipher_to_ncp_list(o, o->ciphername);
     }
 
+    /* Version=
s < 2=2E6=2E0 do not support the tls-crypt-v2 cookie handshake */
+    if (=
o->ce=2Etls_crypt_v2_force_cookie_default && need_compatibility_before(o, 2=
0600))
+    {
+        o->ce=2Etls_crypt_v2_force_cookie =3D false;
+    }
=
+
 #ifdef USE_COMP
     /* Compression is deprecated and we do not want to =
announce support for it
      * by default anymore, additionally DCO breaks=
 with compression=2E
@@ -7597,10 +7605,12 @@
         if (p[2] && streq(p[2=
], "force-cookie"))
         {
             options->ce=2Etls_crypt_v2_forc=
e_cookie =3D true;
+            options->ce=2Etls_crypt_v2_force_cookie_def=
ault =3D false;
         }
         else if (p[2] && streq(p[2], "allow-non=
cookie"))
         {
             options->ce=2Etls_crypt_v2_force_cookie =
=3D false;
+            options->ce=2Etls_crypt_v2_force_cookie_default =3D=
 false;
         }
         else if (p[2])
         {
diff --git a/src/open=
vpn/options=2Eh b/src/openvpn/options=2Eh
index 466b79b=2E=2E994d85f 100644=

--- a/src/openvpn/options=2Eh
+++ b/src/openvpn/options=2Eh
@@ -179,6 +179=
,7 @@
 
     /* Allow only client that support resending the wrapped client=
 key */
     bool tls_crypt_v2_force_cookie;
+    bool tls_crypt_v2_force_c=
ookie_default; /* true if not explicitly set */
 };
 
 struct remote_entry
=

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3De=
mail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Pr=
oject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iaecddaa5e7a16e3058f=
77d8d9417c2caae468168
Gerrit-Change-Number: 2511
Gerrit-PatchSet: 3
Gerrit-=
Owner: Steffan Karger <steffan@karger=2Eme>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>

--sm7PW1MaHjk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2511?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">tls-crypt-v2: default to force-coo=
kie<br><br>To support tls-crypt-v2 clients that can&#39;t resend their wrap=
ped client<br>key, a UDP server has to create state for the first packet it=
 receives<br>from such a client=2E That enables state exhaustion attacks, w=
hich the<br>cookie based handshake was designed to prevent=2E When we intro=
duced that<br>handshake in 2=2E6, we chose to accept older clients by defau=
lt to not<br>break existing setups=2E<br><br>By now, all supported releases=
 do support the cookie based handshake=2E So<br>switch to the secure defaul=
t, and require users that still need to<br>support 2=2E5 and older clients =
to explicitly set allow-noncookie, or to<br>set compat-mode to 2=2E5=2Ex or=
 lower=2E<br><br>Refused clients will just see their connection attempts ti=
me out=2E To<br>help admins figure out why, log refused connection attempts=
 at verb 3<br>instead of verb 7=2E The connect-freq-initial limit prevents =
this from<br>flooding the log=2E<br><br>This only changes the behaviour of =
UDP servers=2E TCP servers do not use<br>the cookie based handshake, and st=
ill accept older clients=2E<br><br>Change-Id: Iaecddaa5e7a16e3058f77d8d9417=
c2caae468168<br>Signed-off-by: Steffan Karger &lt;steffan@karger=2Eme&gt;<b=
r>Acked-by: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;<br>Gerrit URL: =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511<br>Message-Id: &lt;20261230=
214133=2E9597-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=
=2Eorg/openvpn-devel/20261230214133=2E9597-1-gert@greenie=2Emuc=2Ede<br>Sig=
ned-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M Change=
s=2Emd<br>M doc/man-sections/generic-options=2Erst<br>M doc/man-sections/tl=
s-options=2Erst<br>M src/openvpn/mudp=2Ec<br>M src/openvpn/options=2Ec<br>M=
 src/openvpn/options=2Eh<br>6 files changed, 26 insertions(+), 5 deletions(=
-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;"><span>diff --git a/Changes=2Emd b/Changes=2Emd</span><br><spa=
n>index a2f2a69=2E=2E627a7a4 100644</span><br><span>--- a/Changes=2Emd</spa=
n><br><span>+++ b/Changes=2Emd</span><br><span>@@ -57,6 +57,13 @@</span><br=
><span>   command sources `dns_vars_file`, you can remove that, the variabl=
e is no</span><br><span>   longer set=2E</span><br><span> </span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+* **`--tls-crypt-v2` now defaults to=
 `force-cookie`**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+  UDP servers using `=
--tls-crypt-v2` no longer accept tls-crypt-v2 clients that</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+  do not support the cookie based ha=
ndshake, i=2Ee=2E OpenVPN 2=2E5 and older=2E Use</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+  `--tls-crypt-v2 keyfile allow-noncookie` or =
`--compat-mode 2=2E5=2E0` if you still</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+  need to support such clients=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> ## Maintainer-visible c=
hanges</span><br><span> </span><br><span> - The configure-time option `--en=
able-debug` is no longer  available</span><br><span>diff --git a/doc/man-se=
ctions/generic-options=2Erst b/doc/man-sections/generic-options=2Erst</span=
><br><span>index 17e4372=2E=2Eadd4e68 100644</span><br><span>--- a/doc/man-=
sections/generic-options=2Erst</span><br><span>+++ b/doc/man-sections/gener=
ic-options=2Erst</span><br><span>@@ -70,6 +70,8 @@</span><br><span> </span>=
<br><span>   - 2=2E5=2Ex or lower: ``--allow-compression asym`` is automati=
cally added</span><br><span>     to the configuration if no other compressi=
on options are present=2E</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+  - 2=2E5=2Ex or lower: ``allow-noncookie`` is added to ``--tls-crypt=
-v2`` when</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ``for=
ce-cookie`` is not explicitly set=2E</span><br><span>   - 2=2E4=2Ex or lowe=
r: The cipher in ``--cipher`` is appended to</span><br><span>     ``--data-=
ciphers``=2E</span><br><span>   - 2=2E3=2Ex or lower: ``--data-ciphers-fall=
back`` is automatically added with</span><br><span>diff --git a/doc/man-sec=
tions/tls-options=2Erst b/doc/man-sections/tls-options=2Erst</span><br><spa=
n>index 3aa710c=2E=2Ed2eef26 100644</span><br><span>--- a/doc/man-sections/=
tls-options=2Erst</span><br><span>+++ b/doc/man-sections/tls-options=2Erst<=
/span><br><span>@@ -551,8 +551,9 @@</span><br><span>   clients that support=
 a cookie based stateless three way handshake that</span><br><span>   avoid=
s replay attacks and state exhaustion on the server side (OpenVPN</span><br=
><span>   2=2E6 and later)=2E The option :code:`allow-noncookie` explicitly=
 allows</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  older tls-cr=
ypt-v2 clients=2E The default is (currently)</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-  :code:`allow-noncookie`=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  older tls-crypt-v2 clients=2E The defau=
lt is :code:`force-cookie` (since</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+  OpenVPN 2=2E8, :code:`allow-noncookie` before that), unless=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  ``--compat-mode``=
 is set to 2=2E5=2Ex or lower=2E</span><br><span> </span><br><span> --tls-c=
rypt-v2-verify cmd</span><br><span>   Run command ``cmd`` to verify the met=
adata of the client-specific</span><br><span>diff --git a/src/openvpn/mudp=
=2Ec b/src/openvpn/mudp=2Ec</span><br><span>index 783daf0=2E=2E4a1575a 1006=
44</span><br><span>--- a/src/openvpn/mudp=2Ec</span><br><span>+++ b/src/ope=
nvpn/mudp=2Ec</span><br><span>@@ -193,13 +193,13 @@</span><br><span>       =
  {</span><br><span>             /* For tls-crypt-v2 we need to keep the st=
ate of the first packet</span><br><span>              * to store the unwrap=
ped key if the client doesn&#39;t support resending</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-             * the wrapped key=2E Unless th=
e user specifically disallowed</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-             * compatibility with such clients to avoid state exha=
ustion */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
   * the wrapped key=2E To avoid state exhaustion, only do so if the</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+             * user explic=
itly allowed such clients */</span><br><span>             if (tas-&gt;tls_w=
rap=2Eopt=2Eflags &amp; CO_FORCE_TLSCRYPTV2_COOKIE)</span><br><span>       =
      {</span><br><span>                 struct gc_arena gc =3D gc_new();</=
span><br><span>                 const char *peer =3D print_link_socket_actu=
al(&amp;m-&gt;top=2Ec2=2Efrom, &amp;gc);</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                msg(D_MULTI_DEBUG,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                msg(D_MULTI_LOW,</span><b=
r><span>                     &quot;tls-crypt-v2 force-cookie is enabled, &q=
uot;</span><br><span>                     &quot;ignoring connection attempt=
 from old client (%s)&quot;,</span><br><span>                     peer);</s=
pan><br><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2E=
c</span><br><span>index 01e48ff=2E=2Ea0b6f72 100644</span><br><span>--- a/s=
rc/openvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span>=
<br><span>@@ -833,6 +833,8 @@</span><br><span>     o-&gt;ce=2Emssfix =3D 0;=
</span><br><span>     o-&gt;ce=2Emssfix_default =3D true;</span><br><span> =
    o-&gt;ce=2Emssfix_encap =3D true;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    o-&gt;ce=2Etls_crypt_v2_force_cookie =3D true;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    o-&gt;ce=2Etls_crypt_v=
2_force_cookie_default =3D true;</span><br><span>     o-&gt;route_default_t=
able_id =3D NET_ROUTE_TABLE_DEFAULT;</span><br><span>     o-&gt;route_delay=
_window =3D 30;</span><br><span>     o-&gt;resolve_retry_seconds =3D RESOLV=
_RETRY_INFINITE;</span><br><span>@@ -2705,6 +2707,12 @@</span><br><span>   =
      append_cipher_to_ncp_list(o, o-&gt;ciphername);</span><br><span>     =
}</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    /* Versions &lt; 2=2E6=2E0 do not support the tls-crypt-v2 cookie hands=
hake */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (o-&g=
t;ce=2Etls_crypt_v2_force_cookie_default &amp;&amp; need_compatibility_befo=
re(o, 20600))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        o-&gt;ce=2Et=
ls_crypt_v2_force_cookie =3D false;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span> #ifdef USE_COMP</span><br><span>     /* Compression is =
deprecated and we do not want to announce support for it</span><br><span>  =
    * by default anymore, additionally DCO breaks with compression=2E</span=
><br><span>@@ -7597,10 +7605,12 @@</span><br><span>         if (p[2] &amp;&=
amp; streq(p[2], &quot;force-cookie&quot;))</span><br><span>         {</spa=
n><br><span>             options-&gt;ce=2Etls_crypt_v2_force_cookie =3D tru=
e;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            optio=
ns-&gt;ce=2Etls_crypt_v2_force_cookie_default =3D false;</span><br><span>  =
       }</span><br><span>         else if (p[2] &amp;&amp; streq(p[2], &quo=
t;allow-noncookie&quot;))</span><br><span>         {</span><br><span>      =
       options-&gt;ce=2Etls_crypt_v2_force_cookie =3D false;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            options-&gt;ce=2Etls_c=
rypt_v2_force_cookie_default =3D false;</span><br><span>         }</span><b=
r><span>         else if (p[2])</span><br><span>         {</span><br><span>=
diff --git a/src/openvpn/options=2Eh b/src/openvpn/options=2Eh</span><br><s=
pan>index 466b79b=2E=2E994d85f 100644</span><br><span>--- a/src/openvpn/opt=
ions=2Eh</span><br><span>+++ b/src/openvpn/options=2Eh</span><br><span>@@ -=
179,6 +179,7 @@</span><br><span> </span><br><span>     /* Allow only client=
 that support resending the wrapped client key */</span><br><span>     bool=
 tls_crypt_v2_force_cookie;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    bool tls_crypt_v2_force_cookie_default; /* true if not explicit=
ly set */</span><br><span> };</span><br><span> </span><br><span> struct rem=
ote_entry</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2511?usp=3Demail">change 2511</a>=2E To unsubscribe,=
 or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D=
"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemt=
ype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail"/><meta itemprop=3D"=
name" content=3D"View Change"/></div></div>

<div style=3D"display:none"> G=
errit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: Iaecddaa5e7a16e3058f77d8d94=
17c2caae468168 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 25=
11 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Steffan Karger &lt;steffan@karger=2Eme&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>

</body></html>
--sm7PW1MaHjk=--


--===============1341535080851645965==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1341535080851645965==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1341535080851645965==--

