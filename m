Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56B2606A32F
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QHL5+Xz3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Oach9hC+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OGUp+hbz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HVpVpOws
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=GYelIgPPEqG5vt1VW/SXqgPKUAXg52R6GqaFyON0hnY=; b=QHL5+Xz3YEyP6CvibPpDBI8Z+9
	Rx4f/ITx18Nw/ii1foAVKtL8L/LRwCsr/GbokizgC7Lt06IPgulcErruY09AhXNKTopt92KXy0SAC
	am21o101ji+f7o7aIQq/ky/2J6xkTLk+K6P5nIIOPn6I3fy8OB4PPIHM9w6NX/0oV5g4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ2rn-000000005qE-27RC;
	Thu, 03 Dec 2026 09:12:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ2rl-000000005q6-40hm
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 09:12:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4JDDEb1PVBp64sevuxuySSN+2X+2qhwOfx+J8+hlkyg=; b=Oach9hC+JWBPirBfkQTonncpg5
 P1z15zfBV6LmZPeJyNB7bXdeLSkLihwtPk8vps8rB0/DsksO5rOeISuYKkkeWQS9msGRw+xZUuCIh
 WylPxM4WLHvJ1x8VdFmiJZ3WFrKFrknBLiK5zos08rW6u7oRuoqVU05yebxDh/4YiN0s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4JDDEb1PVBp64sevuxuySSN+2X+2qhwOfx+J8+hlkyg=; b=OGUp+hbzb4yvBGBpKgZNXbnmXM
 3DQZuiTs6fG/EhoI6zT9ytKcbrBldv5KtnFz30v7t0FvwtJkWAkjWbzsv9D9ThPrkmQ79D7UGtlts
 NK2ZCSG5xY+tpoiWFFejMT1wDa6wN93bo4TbVWUsXluHgkEM1g5fcZjPX5u9PJFHXAE0=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ2rk-000000001Wd-0hEL for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 09:12:37 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so7728068f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 01:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796289149; x=1796893949; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4JDDEb1PVBp64sevuxuySSN+2X+2qhwOfx+J8+hlkyg=;
 b=HVpVpOwsfJZmk1yGZ7KiP79Zv5io9Odtv/AFw2ZkEDkL0nRbRPVMMxjC/a/FmJ0XPK
 /7qRZ2jyL3zP/ugfxW1xXIcTMan9ci02P1LPKODw8Qpc8/ynY2SMZpDbOV5TZD3cEUAu
 Y7QuH5CL+dUwynjb1KLWuLiALDyKyYh9uFLs5lP+x5ScNGRuDAR5lz5CdibHRFWhECmL
 dox1i/QlS68vV3gilYduNe93Tpt2NL28NPYvf1rvXHrtwZbaOuS4AnrbPdaW43euDUhe
 f52luyaN1hkqfcdD5I0Z/95coXTyZQGtubMHii+zuhjW4Rv0qTxwIE/KEy1e1VAlmql6
 QIzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796289149; x=1796893949;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4JDDEb1PVBp64sevuxuySSN+2X+2qhwOfx+J8+hlkyg=;
 b=bmZnArpNWy3u/eMNfZT29nbhLLM+7KGpTH99odbgWgSNlMtRU5v7SKTnxUes0DS/oa
 X8eu4srF9zukZM65FMck3VqjquN21p1OdxRYNqiEBjVc0AYimO0eGvyJwOJsyeMiZZcx
 OzzOCODudJRhcs/okqp9+rnPEPm9hDAddE6K+7mBAKwdnthb+fqX9OnC7XcyHOQJlQCk
 Ty4WwYsGSTijl6TH0zdfrIoMyQtyt7nCIwgmurvEIgHs7uruZnwUE1aBxNYixb7wNsyr
 DIgMbk+tuyUufq0QLhHa/TbOtGrMwhrSyfMC51CsA9svX8lf5VI/4LqhrgHYIrlDex3R
 HBTg==
X-Gm-Message-State: APuU4Z8YD3XKUnUdlJ4ZCZq4LyqdRhgFs383JT5zTqhiYEsiadsEQiXx
 O76YFWmPnFF6VfiFs4mfMD0SR/APiYlHwgUMi+zkUvw8Ge96JHl9z/D6eQLtGOqsd9u1a7yL4qP
 rQYRqq4C/Afi+Bami9qcFfoYXevY0uvXOqM/Vib9CFIAYGLV+WThWa+FJYUoSTGXBriOCOu46gc
 QUsdQ/eQ==
X-Gm-Gg: AZFdTZdp2fciRj8O3Jc4l6PBoEHyM2frlenOgJryOpAXMv05gqAaNclcFZ46I5OiZYj
 opuXO5CdCif9klWTT7X6vFZurmQVT99XXQQ2Kv33Ydk5ZVcI6Cjr7xJvE0DrKsxnAoaXAKnGXEz
 WceDiEsB8ctAmO6XB6nGQwzqx83sJQdEJHTDvDq+ACuioZblAQfgY7GtOK+xga2O8UfmpAqhruP
 RBheohbaxN9PIRP2dJCa74sjFIptYnp2ptKanp20httJorP+KyZZbJiq2zhTEAWAHFd9ez7gJTC
 EM0H5ZfCALamEtdac4DI1+SXMwHKxeT1Ckp7ZRZhe2ID6Iw2F+ZLsZos8aLCAyV5sQixeSExvtg
 TcUBhxVotLYiQL2JBK/hzR/KS4yZ8WJtCXR+3e9yKxFW6ga4Qp2AN61x1ltBE3JcpNAaIRBAhIq
 iGE5ZZZ6JjsWXNLIKWzye8CZ2hrBtJwiMmCDaUhW2CQCqb3a5Fg+qirWgcjahjpJuZlP4Wf4EZY
 0KM3QO0EzoQ5imfFfwNVkNBto/blcribDPVAaIUL3lMD7Fts+FvYNOFvov68nYrEnmycEZkk3tN
 CWWrI2zwOM3ueBieU0q3d42RFtikF43h2tuxhxkWdFB9xXRVtxbwLa9mJtmwcJtz0iVAubPziqN
 xn6KuNT1QJdjuzi+vYrzQnIGRgIwUCUrKh6zv9+0Vduu/+zHPKB5nyqYam542fwwx45f1BjjiOp
 TtWb14lZHtR2TlGw==
X-Received: by 2002:a05:6000:40c9:b0:4b4:510c:519e with SMTP id
 ffacd0b85a97d-4bdfa714d92mr47177525f8f.27.1796289149445; 
 Thu, 03 Dec 2026 01:12:29 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b1ed8b6a05sm55484031f8f.43.2026.12.03.01.12.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 01:12:29 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 09:12:28 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I5b552e6bd00db911163f7a82a798271ff4bb94ee
X-Gerrit-Change-Number: 2402
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2402?usp=email>
X-Gerrit-Commit: 9115d05d13b5df86b006adf329ff09f62202bd2a
References: <gerrit.1796289145000.I5b552e6bd00db911163f7a82a798271ff4bb94ee@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg5MTQ1MDAwLkk1YjU1MmU2YmQwMGRiOTExMTYzZjdhODJhNzk4MjcxZmY0YmI5NGVlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a8916d47bf1d480c202ad8dfa673d91d7717599e-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ2rk-000000001Wd-0hEL
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socket: use an IPv4
 data socket for SOCKS over UDP
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3101229236059224420=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3101229236059224420==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1wHPQak8zPs="; charset=UTF-8

--1wHPQak8zPs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2402?usp=3Demail

to review the following change=2E
=


Change subject: socket: use an IPv4 data socket for SOCKS over UDP
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

socket: use an IPv4=
 data socket for SOCKS over UDP

SOCKS over UDP only handles IPv4: the rela=
y address and the server
address in the UDP header=2E options=2Ec already f=
orces IPv4 for it, but
create_socket() then set info=2Eaf to the family of =
the proxy address=2E
With an IPv6 proxy the data socket was IPv6, so:

- th=
e server was resolved as IPv6, and a hostname with only an A
  record didn'=
t resolve
- the relayed source was written into the in4 fields of an IPv6
 =
 address, so every reply was rejected
- sending to the IPv4 relay over the =
IPv6 socket fails on platforms
  other than Linux

Create the data socket a=
s IPv4=2E The control socket to the proxy keeps
the proxy's family, so bind=
_local() now gets the family of the socket
it binds=2E

Change-Id: I5b552e6=
bd00db911163f7a82a798271ff4bb94ee
Signed-off-by: Razvan Cojocaru <razvanc@m=
ailbox=2Eorg>
---
M src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
2 files=
 changed, 18 insertions(+), 11 deletions(-)



  git pull ssh://gerrit=2Eop=
envpn=2Enet:29418/openvpn refs/changes/02/2402/1

diff --git a/src/openvpn/=
socket=2Ec b/src/openvpn/socket=2Ec
index 27b4236=2E=2Ed3411d8 100644
--- a=
/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -174,7 +174,7 @@
  =
*/
 
 socket_descriptor_t
-create_socket_tcp(struct addrinfo *addrinfo)
+cr=
eate_socket_tcp(const struct addrinfo *addrinfo)
 {
     socket_descriptor_=
t sd;
 
@@ -260,20 +260,21 @@
     return sd;
 }
 
+/* af is the family of =
the socket to bind, which for SOCKS over UDP is the
+ * control socket's */=

 static void
-bind_local(const struct link_socket *sock)
+bind_local(const=
 struct link_socket *sock, const sa_family_t af)
 {
     /* bind to local a=
ddress/port */
     if (sock->bind_local)
     {
         if (sock->socks_p=
roxy && sock->info=2Eproto =3D=3D PROTO_UDP)
         {
-            socket=
_bind(sock->ctrl_sd, sock->info=2Elsa->bind_local, sock->info=2Eaf, "SOCKS"=
, false,
-                        M_FATAL);
+            socket_bind(sock->=
ctrl_sd, sock->info=2Elsa->bind_local, af, "SOCKS", false, M_FATAL);
      =
   }
         else
         {
-            socket_bind(sock->sd, sock->info=
=2Elsa->bind_local, sock->info=2Eaf, "TCP/UDP",
+            socket_bind(so=
ck->sd, sock->info=2Elsa->bind_local, af, "TCP/UDP",
                      =
   sock->info=2Ebind_ipv6_only, M_FATAL);
         }
     }
@@ -330,7 +331,=
7 @@
 }
 
 static void
-create_socket(struct link_socket *sock, struct addr=
info *addr)
+create_socket(struct link_socket *sock, const struct addrinfo =
*addr)
 {
     /* Set af field of sock->info, so it always reflects the add=
ress family
      * of the created socket */
@@ -338,6 +339,13 @@
 
     if=
 (addr->ai_protocol =3D=3D IPPROTO_UDP || addr->ai_socktype =3D=3D SOCK_DGR=
AM)
     {
+        /* SOCKS over UDP only carries IPv4 (relay and server a=
ddresses), so
+         * the data socket is IPv4 whatever the proxy's fami=
ly is */
+        if (sock->socks_proxy)
+        {
+            sock->info=
=2Eaf =3D AF_INET;
+        }
+
         /* With a SOCKS proxy the local bi=
nd goes on the control socket instead
          * (see bind_local()), so th=
e UDP socket is created unbound then=2E */
         struct addrinfo *bind_a=
ddr =3D
@@ -347,8 +355,7 @@
                                               =
  sock->info=2Ebind_ipv6_only, false);
         sock->sockflags |=3D SF_GET=
ADDRINFO_DGRAM;
 
-        /* Assume that control socket and data socket to=
 the socks proxy
-         * are using the same IP family */
+        /* Th=
e control socket uses the proxy's family */
         if (sock->socks_proxy)=

         {
             /* Construct a temporary addrinfo to create the so=
cket,
@@ -358,14 +365,14 @@
             addrinfo_tmp=2Eai_socktype =3D SOC=
K_STREAM;
             addrinfo_tmp=2Eai_protocol =3D IPPROTO_TCP;
        =
     sock->ctrl_sd =3D create_socket_tcp(&addrinfo_tmp);
-            bind_=
local(sock);
+            bind_local(sock, (sa_family_t)addr->ai_family);
 =
        }
     }
     else if (addr->ai_protocol =3D=3D IPPROTO_TCP || addr=
->ai_socktype =3D=3D SOCK_STREAM)
     {
         sock->sd =3D create_socke=
t_tcp(addr);
         socket_apply_options(sock->sd, &sock->socket_buffer_s=
izes, sock->mark, sock->bind_dev);
-        bind_local(sock);
+        bind=
_local(sock, sock->info=2Eaf);
     }
     else
     {
diff --git a/src/ope=
nvpn/socket=2Eh b/src/openvpn/socket=2Eh
index cc9519b=2E=2E84ad8b5 100644
=
--- a/src/openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -402,7 +402,7 =
@@
  * Low-level functions
  */
 
-socket_descriptor_t create_socket_tcp(st=
ruct addrinfo *);
+socket_descriptor_t create_socket_tcp(const struct addri=
nfo *);
 
 /**
  * Create a UDP socket for @p af set up the way a link sock=
et is: --sndbuf/--rcvbuf,

-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2402?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Ch=
ange-Id: I5b552e6bd00db911163f7a82a798271ff4bb94ee
Gerrit-Change-Number: 24=
02
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-C=
C: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--1wHPQak8zPs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2402?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">socket: use an IPv4 data socket for SOCKS over UDP<br><=
br>SOCKS over UDP only handles IPv4: the relay address and the server<br>ad=
dress in the UDP header=2E options=2Ec already forces IPv4 for it, but<br>c=
reate_socket() then set info=2Eaf to the family of the proxy address=2E<br>=
With an IPv6 proxy the data socket was IPv6, so:<br><br>- the server was re=
solved as IPv6, and a hostname with only an A<br>  record didn&#39;t resolv=
e<br>- the relayed source was written into the in4 fields of an IPv6<br>  a=
ddress, so every reply was rejected<br>- sending to the IPv4 relay over the=
 IPv6 socket fails on platforms<br>  other than Linux<br><br>Create the dat=
a socket as IPv4=2E The control socket to the proxy keeps<br>the proxy&#39;=
s family, so bind_local() now gets the family of the socket<br>it binds=2E<=
br><br>Change-Id: I5b552e6bd00db911163f7a82a798271ff4bb94ee<br>Signed-off-b=
y: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/so=
cket=2Ec<br>M src/openvpn/socket=2Eh<br>2 files changed, 18 insertions(+), =
11 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mo=
nospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/02/2402/1</pre><pre style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvp=
n/socket=2Ec b/src/openvpn/socket=2Ec</span><br><span>index 27b4236=2E=2Ed3=
411d8 100644</span><br><span>--- a/src/openvpn/socket=2Ec</span><br><span>+=
++ b/src/openvpn/socket=2Ec</span><br><span>@@ -174,7 +174,7 @@</span><br><=
span>  */</span><br><span> </span><br><span> socket_descriptor_t</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-create_socket_tcp(struct addrinf=
o *addrinfo)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+create_=
socket_tcp(const struct addrinfo *addrinfo)</span><br><span> {</span><br><s=
pan>     socket_descriptor_t sd;</span><br><span> </span><br><span>@@ -260,=
20 +260,21 @@</span><br><span>     return sd;</span><br><span> }</span><br>=
<span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* af is the=
 family of the socket to bind, which for SOCKS over UDP is the</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * control socket&#39;s */</span=
><br><span> static void</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-bind_local(const struct link_socket *sock)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+bind_local(const struct link_socket *sock, const s=
a_family_t af)</span><br><span> {</span><br><span>     /* bind to local add=
ress/port */</span><br><span>     if (sock-&gt;bind_local)</span><br><span>=
     {</span><br><span>         if (sock-&gt;socks_proxy &amp;&amp; sock-&g=
t;info=2Eproto =3D=3D PROTO_UDP)</span><br><span>         {</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-            socket_bind(sock-&gt;ctrl=
_sd, sock-&gt;info=2Elsa-&gt;bind_local, sock-&gt;info=2Eaf, &quot;SOCKS&qu=
ot;, false,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
              M_FATAL);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            socket_bind(sock-&gt;ctrl_sd, sock-&gt;info=2Elsa-&gt;bind_=
local, af, &quot;SOCKS&quot;, false, M_FATAL);</span><br><span>         }</=
span><br><span>         else</span><br><span>         {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            socket_bind(sock-&gt;sd, sock=
-&gt;info=2Elsa-&gt;bind_local, sock-&gt;info=2Eaf, &quot;TCP/UDP&quot;,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            socket_bin=
d(sock-&gt;sd, sock-&gt;info=2Elsa-&gt;bind_local, af, &quot;TCP/UDP&quot;,=
</span><br><span>                         sock-&gt;info=2Ebind_ipv6_only, M=
_FATAL);</span><br><span>         }</span><br><span>     }</span><br><span>=
@@ -330,7 +331,7 @@</span><br><span> }</span><br><span> </span><br><span> s=
tatic void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-create_sock=
et(struct link_socket *sock, struct addrinfo *addr)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+create_socket(struct link_socket *sock, c=
onst struct addrinfo *addr)</span><br><span> {</span><br><span>     /* Set =
af field of sock-&gt;info, so it always reflects the address family</span><=
br><span>      * of the created socket */</span><br><span>@@ -338,6 +339,13=
 @@</span><br><span> </span><br><span>     if (addr-&gt;ai_protocol =3D=3D =
IPPROTO_UDP || addr-&gt;ai_socktype =3D=3D SOCK_DGRAM)</span><br><span>    =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* SOCKS =
over UDP only carries IPv4 (relay and server addresses), so</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+         * the data socket is IPv4 =
whatever the proxy&#39;s family is */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        if (sock-&gt;socks_proxy)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            sock-&gt;info=2Eaf =3D AF_INET;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span>         /* With a S=
OCKS proxy the local bind goes on the control socket instead</span><br><spa=
n>          * (see bind_local()), so the UDP socket is created unbound then=
=2E */</span><br><span>         struct addrinfo *bind_addr =3D</span><br><s=
pan>@@ -347,8 +355,7 @@</span><br><span>                                   =
              sock-&gt;info=2Ebind_ipv6_only, false);</span><br><span>     =
    sock-&gt;sockflags |=3D SF_GETADDRINFO_DGRAM;</span><br><span> </span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        /* Assume that contro=
l socket and data socket to the socks proxy</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-         * are using the same IP family */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        /* The control socket =
uses the proxy&#39;s family */</span><br><span>         if (sock-&gt;socks_=
proxy)</span><br><span>         {</span><br><span>             /* Construct=
 a temporary addrinfo to create the socket,</span><br><span>@@ -358,14 +365=
,14 @@</span><br><span>             addrinfo_tmp=2Eai_socktype =3D SOCK_STR=
EAM;</span><br><span>             addrinfo_tmp=2Eai_protocol =3D IPPROTO_TC=
P;</span><br><span>             sock-&gt;ctrl_sd =3D create_socket_tcp(&amp=
;addrinfo_tmp);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
      bind_local(sock);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            bind_local(sock, (sa_family_t)addr-&gt;ai_family);</span><b=
r><span>         }</span><br><span>     }</span><br><span>     else if (add=
r-&gt;ai_protocol =3D=3D IPPROTO_TCP || addr-&gt;ai_socktype =3D=3D SOCK_ST=
REAM)</span><br><span>     {</span><br><span>         sock-&gt;sd =3D creat=
e_socket_tcp(addr);</span><br><span>         socket_apply_options(sock-&gt;=
sd, &amp;sock-&gt;socket_buffer_sizes, sock-&gt;mark, sock-&gt;bind_dev);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        bind_local(sock=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        bind_loca=
l(sock, sock-&gt;info=2Eaf);</span><br><span>     }</span><br><span>     el=
se</span><br><span>     {</span><br><span>diff --git a/src/openvpn/socket=
=2Eh b/src/openvpn/socket=2Eh</span><br><span>index cc9519b=2E=2E84ad8b5 10=
0644</span><br><span>--- a/src/openvpn/socket=2Eh</span><br><span>+++ b/src=
/openvpn/socket=2Eh</span><br><span>@@ -402,7 +402,7 @@</span><br><span>  *=
 Low-level functions</span><br><span>  */</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-socket_descriptor_t create_socket_tcp=
(struct addrinfo *);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+socket_descriptor_t create_socket_tcp(const struct addrinfo *);</span><br>=
<span> </span><br><span> /**</span><br><span>  * Create a UDP socket for @p=
 af set up the way a link socket is: --sndbuf/--rcvbuf,</span><br></pre><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2402?u=
sp=3Demail">change 2402</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2402?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: I5b552e6bd00db911163f7a82a798271ff4bb94ee </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2402 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-=
Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--1wHPQak8zPs=--


--===============3101229236059224420==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3101229236059224420==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3101229236059224420==--

