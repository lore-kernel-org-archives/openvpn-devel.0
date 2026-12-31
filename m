Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743F2606A31F
	for <openvpn-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cAAlN/X7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lTP5cfiX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eCU1W1KZ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=C5arPdgi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=501no8S8fDVhpJxeAlHp1Pb3ZvQpPEtbXs0NUMumj64=; b=cAAlN/X7Tt38waivSBEOFhXH1g
	318ZgrL4H+oKRA4Mxm3e6F6pWTg1JzcZjtRpxAGFuFmgMPGPkrvsESKTOf7C7T/8qCPIDmeNlHuUY
	//0NrQ5XyqWPC+zlhdhOtQMzacN8LbGI1DlIwKKXqXydwt33ydfEip4mw0EAFAGp02is=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjAQh-000000006jv-0zby;
	Thu, 31 Dec 2026 07:18:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjAQa-000000006jm-1q3Z
 for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 07:18:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YK19sjZE1B/fZqSX4d0pA4Pb155+oOQC823+uwQzw8g=; b=lTP5cfiXYseoo1L4oJ3MwDxMHu
 Gp6cLTkGODFZpdvUXecDxSPnpEDH0C//Cwz4zPH3KtdfUaLhibQ6SQaEbvuIQLLrJEqJTDZV1BnNP
 YNy4bORae78RojPDIvCNMXMYzLD6v38uHOWGSiVjZA6YO+yWWu+oWErKcqort5tAW92M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YK19sjZE1B/fZqSX4d0pA4Pb155+oOQC823+uwQzw8g=; b=eCU1W1KZRae+o+UX/PZx7unHEn
 qOFhGROwFQCW6NsXZVOHsYOPuOnr5rA00FfsqkWP6GMoqg2SULMnExwij2pJG8PdwG7snJ4KIZ18s
 zFrfLzWM+0q+VBl6AnGJyoHVZcAcdhVyDwUJ0/pLnZrUU406BaeGf1CvK/DLN1fBKb2E=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjAQZ-0000000060z-1Uf4 for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 07:18:24 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4efce145bdbso4633765f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 23:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798701497; x=1799306297; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YK19sjZE1B/fZqSX4d0pA4Pb155+oOQC823+uwQzw8g=;
 b=C5arPdgiFkmiVn9aFIK1Y9RPuzTkfPMxqAc3nLDNVmmR+t6cvoh6iZiADdMwW26ezl
 BJfFiRJw1VXmBuXAtH7cl0BBhrSmg8Smk+qGfxIkf39hzPcoo3FIiJtrPZkO6uFEfmH4
 v+5YIFeWJ1XP/YtgG5bcvqF4OjMRdiDj6RdbsOHXOdfE8LLhS3Saa/eUvTVgi7bH1WF5
 PIHfOqURYEMUprDgXGh2P6Ayq8zIUAhSwH5ZKLG3LLNHBtmmyWEAB04oiqYOIdjY3j26
 RoxfIKrMEMg+hEbRnaffu2RvzRrqZaeYG6UTJSx8iIqYh+TYMTb8KXL5x1tMXPF0Ravc
 7dTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798701497; x=1799306297;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YK19sjZE1B/fZqSX4d0pA4Pb155+oOQC823+uwQzw8g=;
 b=W8bJlJZTen8ZSJ97Vlnj/PJEKhGcWrOtYo8x39ivySVCHPqKdMWVU3vblEAyeJYzMJ
 otfiX4Zvg4JXQVltRHR1SBIZLAt+2cLR89I46CTM1/CjRvCG49+MWlclnm/oz+IshcZ3
 08XAjiiUc9blfskaMlXiJwS72mgTDmS+5nQIFrPbMXoTx6kDJouYCywQLSilJWeEnMR6
 iE/AjjCRO+RAPSgSL6OYxS/UFuTMxRhCbJPxStptebtOOpVO0F4AQQZOiISaAo1yiLr9
 p+iIQMuaj9uqnmom+sXjoRdBinCtr56fyPjl1V99+hUx+GvWWL/jc8Gp4jw2M3pXA0An
 m4GQ==
X-Gm-Message-State: AB4q+uFigH2nC4ehposO1R0673/yJQrPnbamfRI35aGI8oVAxduwxxEu
 ROu8Zv0dAEYPY24C8qUZTUdDimiy121UdupiHfmlXf3QGD2I7fgIfV/CgQCoOm6k2yB6JsDxsPr
 wJsR87mAT5ssVo+VfiKe9YBlayqUcPe5iyXmAjpvvnyv1wjKH74rGFC6MIrnsg2zrrHP+
X-Gm-Gg: AZFdTZfKLxKkitd1APYnxUsvBfl3SBNwQmOMuLEOCU8McfD/BO11j4Vt0H5apVJSKhz
 GveVSQTiahJQF5obUpfmfP03ZbVNVhpL9Xvhh6DpWv2Dk08Jz0UJ80Rku7yTnB8Ty+SD3PIodMS
 6R3DpXGIlD5NNFNmaOmAMlv4QTC56BL+Iaml2TKT7zXgYQr3K6h3kXCtvicJ5GbxDl8hj0mDg+A
 DaSH+TO7XIOJOJWnhr9kc97CD1JKO0StcEBczYPOZEbDOF9wQuPNHEoT0XWFZPRTR8sdGPqeUZs
 z94r0ImXZsr7qJyVmtu37gQgxJzwz8/1jCV6Kfe0A10viDUG6SU70K2CfJR70P/tKCPt3PQTrgL
 IwiN4RHJSX9jc/Fb2XVAjgWOykFZQtWql7zmb06ns7Bn0x9EVtGzUZA+g6qGq4/kh+9u9IJgd4l
 xVqL3BG+JhlEnyI0LW8dnCAjBEhzkmxV9RfsJihPvpJOz5rLxKuRbMwGBUlmbnpNe8gjZCVqFMf
 zx8KnYb9mh2e0pmXmcKaADVlk/mUrE5L9JzqgG+1oKaYnDtpFuiDoCh+LKSsRFmO2jGMjZddiYn
 XhIcAsBRWb0bT25aWxiTyqteAXk7oD8isO2Y3vg+alBnz/L2MrB/WrVIESXON5Kgv+EPoRQ/cVs
 n79u4Grp/HTIBggOZaNTEgzxfjVQbLPimEwm4sGBtV602D28bkC5YdM3B7Yg7bAMvnOrOqfDtkg
 jEiaB9ggwJINN9VrzYP4Z6izCz2bRcyCVCoFvsLw==
X-Received: by 2002:a05:6000:2dc2:b0:4f1:5e0a:7c6a with SMTP id
 ffacd0b85a97d-4f15e0a7f40mr29078314f8f.54.1798701496604; 
 Wed, 30 Dec 2026 23:18:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f135d086desm53910630f8f.32.2026.12.30.23.18.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 23:18:16 -0800 (PST)
X-Google-Original-From: "Jiaxuan Guo (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 31 Dec 2026 07:18:15 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I0d0bb4cc8b01537ff47a561d152a2878c1e344ce
X-Gerrit-Change-Number: 2519
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2519?usp=email>
X-Gerrit-Commit: c48eed38cb67c1549dd43f81479c0feffd39d138
References: <gerrit.1798701495000.I0d0bb4cc8b01537ff47a561d152a2878c1e344ce@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NzAxNDk1MDAwLkkwZDBiYjRjYzhiMDE1MzdmZjQ3YTU2MWQxNTJhMjg3OGMxZTM0NGNlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bb3eb3a85123b12e9a646b6bc7242ab1f0580a30-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjAQZ-0000000060z-1Uf4
Subject: [Openvpn-devel] [S] Change in openvpn[master]: dco: keep stale data
 packets out of the UDP receive buffer
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Jiaxuan Guo \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Jiaxuan Guo \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7846051817462134758=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7846051817462134758==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="NeweiBoyXLY="; charset=UTF-8

--NeweiBoyXLY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2519?usp=3Demail

to review the following change=2E
=


Change subject: dco: keep stale data packets out of the UDP receive buffe=
r
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

dco: keep =
stale data packets out of the UDP receive buffer

With DCO, the kernel take=
s data packets off a UDP socket once a peer has
been added to it, which is =
after the handshake=2E Until then they are queued
for this process, which h=
as no key for them=2E If OpenVPN is restarted while
its peer goes on sendin=
g under the old key, these packets can fill the
receive buffer, and handsha=
ke packets are dropped too=2E

Attach a socket filter that drops P_DATA_V1 =
and P_DATA_V2 to UDP sockets
that are made with DCO enabled=2E The receive =
hook of the ovpn module runs
before the socket filter, so data packets that=
 the module takes never reach
the filter=2E If the filter cannot be attache=
d, log a warning and go on
without it=2E Linux only=2E

GitHub: closes Open=
VPN/openvpn#1228
Change-Id: I0d0bb4cc8b01537ff47a561d152a2878c1e344ce
Signe=
d-off-by: Jiaxuan Guo <guojx1998@gmail=2Ecom>
---
M src/openvpn/socket=2Ec
=
M src/openvpn/socket=2Eh
2 files changed, 44 insertions(+), 0 deletions(-)
=



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/19/25=
19/1

diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index d5=
b8be6=2E=2E74d0448 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/so=
cket=2Ec
@@ -39,6 +39,11 @@
 #include "openvpn=2Eh"
 #include "forward=2Eh"=

 #include "resolve=2Eh"
+#include "ssl_pkt=2Eh"
+
+#if defined(TARGET_LINU=
X)
+#include <linux/filter=2Eh>
+#endif
 
 #include "memdbg=2Eh"
 
@@ -205,=
6 +210,35 @@
     return sd;
 }
 
+/*
+ * With DCO, the kernel takes data p=
ackets off a socket once a peer has been
+ * added to it, which is after th=
e handshake=2E Until then they would only fill
+ * the receive buffer, and =
handshake packets would be dropped too=2E Drop them
+ * here: this process =
has no key for them, and the ovpn module sees a packet
+ * before this filt=
er does=2E
+ */
+static void
+socket_drop_data(socket_descriptor_t sd)
+{
+=
#if defined(TARGET_LINUX)
+    /* offset 0 is the UDP header, also over IPv=
6 */
+    struct sock_filter code[] =3D {
+        BPF_STMT(BPF_LD | BPF_B =
| BPF_ABS, 8),
+        BPF_STMT(BPF_ALU | BPF_RSH | BPF_K, P_OPCODE_SHIFT)=
,
+        BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, P_DATA_V2, 1, 0),
+        B=
PF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, P_DATA_V1, 0, 1),
+        BPF_STMT(BPF_=
RET | BPF_K, 0),
+        BPF_STMT(BPF_RET | BPF_K, 0xffffffff),
+    };
+ =
   const struct sock_fprog prog =3D { =2Elen =3D SIZE(code), =2Efilter =3D =
code };
+
+    if (setsockopt(sd, SOL_SOCKET, SO_ATTACH_FILTER, &prog, size=
of(prog)) !=3D 0)
+    {
+        msg(M_WARN | M_ERRNO, "NOTE: setsockopt S=
O_ATTACH_FILTER failed");
+    }
+#endif
+}
+
 static socket_descriptor_t
 =
create_socket_udp(struct addrinfo *addrinfo, const unsigned int flags, bool=
 optional)
 {
@@ -253,6 +287,11 @@
     }
 #endif /* if ENABLE_IP_PKTINFO *=
/
 
+    if (flags & SF_DROP_DATA)
+    {
+        socket_drop_data(sd); /*=
 before bind(), so that no data packet gets in */
+    }
+
     /* set sock=
et file descriptor to not pass across execs, so that
      * scripts don't =
have access to it */
     set_cloexec(sd);
@@ -1081,6 +1120,10 @@
     sock=
->socket_buffer_sizes=2Esndbuf =3D o->sndbuf;
 
     sock->sockflags =3D o-=
>sockflags;
+    if (dco_enabled(o))
+    {
+        sock->sockflags |=3D S=
F_DROP_DATA;
+    }
 
 #if PORT_SHARE
     if (o->port_share_host && o->por=
t_share_port)
diff --git a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh
=
index 678af79=2E=2E785471a 100644
--- a/src/openvpn/socket=2Eh
+++ b/src/op=
envpn/socket=2Eh
@@ -204,6 +204,7 @@
 #define SF_DCO_WIN           (1 << 5)=

 #define SF_PREPEND_SA        (1 << 6)
 #define SF_PKTINFO_COPY_IIF  (1 <<=
 7)
+#define SF_DROP_DATA         (1 << 8) /* DCO: leave data packets to th=
e kernel */
     unsigned int sockflags;
     int mark;
     const char *bi=
nd_dev;

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2519=
?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:=
//gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchang=
e
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I0d0bb4cc=
8b01537ff47a561d152a2878c1e344ce
Gerrit-Change-Number: 2519
Gerrit-PatchSet=
: 1
Gerrit-Owner: Jiaxuan Guo
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--NeweiBoyXLY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Jiaxuan Guo would like Arne S=
chwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2519?usp=3Demail">View Change</a></p><pr=
e class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;">dco: keep stale data packets out of the UDP receive buffer<br><b=
r>With DCO, the kernel takes data packets off a UDP socket once a peer has<=
br>been added to it, which is after the handshake=2E Until then they are qu=
eued<br>for this process, which has no key for them=2E If OpenVPN is restar=
ted while<br>its peer goes on sending under the old key, these packets can =
fill the<br>receive buffer, and handshake packets are dropped too=2E<br><br=
>Attach a socket filter that drops P_DATA_V1 and P_DATA_V2 to UDP sockets<b=
r>that are made with DCO enabled=2E The receive hook of the ovpn module run=
s<br>before the socket filter, so data packets that the module takes never =
reach<br>the filter=2E If the filter cannot be attached, log a warning and =
go on<br>without it=2E Linux only=2E<br><br>GitHub: closes OpenVPN/openvpn#=
1228<br>Change-Id: I0d0bb4cc8b01537ff47a561d152a2878c1e344ce<br>Signed-off-=
by: Jiaxuan Guo &lt;guojx1998@gmail=2Ecom&gt;<br>---<br>M src/openvpn/socke=
t=2Ec<br>M src/openvpn/socket=2Eh<br>2 files changed, 44 insertions(+), 0 d=
eletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monosp=
ace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Ene=
t:29418/openvpn refs/changes/19/2519/1</pre><pre style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/soc=
ket=2Ec b/src/openvpn/socket=2Ec</span><br><span>index d5b8be6=2E=2E74d0448=
 100644</span><br><span>--- a/src/openvpn/socket=2Ec</span><br><span>+++ b/=
src/openvpn/socket=2Ec</span><br><span>@@ -39,6 +39,11 @@</span><br><span> =
#include &quot;openvpn=2Eh&quot;</span><br><span> #include &quot;forward=2E=
h&quot;</span><br><span> #include &quot;resolve=2Eh&quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#include &quot;ssl_pkt=2Eh&quot;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_LINUX)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#include &lt;linux/filter=2Eh&gt;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><spa=
n> </span><br><span> #include &quot;memdbg=2Eh&quot;</span><br><span> </spa=
n><br><span>@@ -205,6 +210,35 @@</span><br><span>     return sd;</span><br>=
<span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * With DC=
O, the kernel takes data packets off a socket once a peer has been</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * added to it, which is aft=
er the handshake=2E Until then they would only fill</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * the receive buffer, and handshake pack=
ets would be dropped too=2E Drop them</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * here: this process has no key for them, and the ovpn m=
odule sees a packet</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * before this filter does=2E</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static=
 void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+socket_drop_da=
ta(socket_descriptor_t sd)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined=
(TARGET_LINUX)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /=
* offset 0 is the UDP header, also over IPv6 */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    struct sock_filter code[] =3D {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        BPF_STMT(BPF_LD | BPF_B=
 | BPF_ABS, 8),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    BPF_STMT(BPF_ALU | BPF_RSH | BPF_K, P_OPCODE_SHIFT),</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        BPF_JUMP(BPF_JMP | BPF_JEQ | B=
PF_K, P_DATA_V2, 1, 0),</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, P_DATA_V1, 0, 1),</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        BPF_STMT(BPF_RET | BP=
F_K, 0),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        BPF=
_STMT(BPF_RET | BPF_K, 0xffffffff),</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    const struct sock_fprog prog =3D { =2Elen =3D SIZE(code), =2Efilter =
=3D code };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (setsockopt(sd, SOL_=
SOCKET, SO_ATTACH_FILTER, &amp;prog, sizeof(prog)) !=3D 0)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        msg(M_WARN | M_ERRNO, &quot;NOTE: setsocko=
pt SO_ATTACH_FILTER failed&quot;);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> static socke=
t_descriptor_t</span><br><span> create_socket_udp(struct addrinfo *addrinfo=
, const unsigned int flags, bool optional)</span><br><span> {</span><br><sp=
an>@@ -253,6 +287,11 @@</span><br><span>     }</span><br><span> #endif /* i=
f ENABLE_IP_PKTINFO */</span><br><span> </span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    if (flags &amp; SF_DROP_DATA)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        socket_drop_data(sd); /* before bind(), so tha=
t no data packet gets in */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span>     /* set socket file descriptor to not pass across execs, so =
that</span><br><span>      * scripts don&#39;t have access to it */</span><=
br><span>     set_cloexec(sd);</span><br><span>@@ -1081,6 +1120,10 @@</span=
><br><span>     sock-&gt;socket_buffer_sizes=2Esndbuf =3D o-&gt;sndbuf;</sp=
an><br><span> </span><br><span>     sock-&gt;sockflags =3D o-&gt;sockflags;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (dco_enabled=
(o))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        sock-&gt;sockflags |=
=3D SF_DROP_DATA;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  }</span><br><span> </span><br><span> #if PORT_SHARE</span><br><span>     =
if (o-&gt;port_share_host &amp;&amp; o-&gt;port_share_port)</span><br><span=
>diff --git a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh</span><br><sp=
an>index 678af79=2E=2E785471a 100644</span><br><span>--- a/src/openvpn/sock=
et=2Eh</span><br><span>+++ b/src/openvpn/socket=2Eh</span><br><span>@@ -204=
,6 +204,7 @@</span><br><span> #define SF_DCO_WIN           (1 &lt;&lt; 5)</=
span><br><span> #define SF_PREPEND_SA        (1 &lt;&lt; 6)</span><br><span=
> #define SF_PKTINFO_COPY_IIF  (1 &lt;&lt; 7)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#define SF_DROP_DATA         (1 &lt;&lt; 8) /* DC=
O: leave data packets to the kernel */</span><br><span>     unsigned int so=
ckflags;</span><br><span>     int mark;</span><br><span>     const char *bi=
nd_dev;</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2519?usp=3Demail">change 2519</a>=2E To unsubscribe, o=
r for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2519?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: I0d0bb4cc8b01537ff47a561d=
152a2878c1e344ce </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
2519 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div sty=
le=3D"display:none"> Gerrit-Owner: Jiaxuan Guo </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-deve=
l@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body><=
/html>
--NeweiBoyXLY=--


--===============7846051817462134758==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7846051817462134758==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7846051817462134758==--

