Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493B6606A325
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 15:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=m4+vyBN5;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=diNrAnt4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QOfkXpYN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FgbDACD8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P5VPqLips3ZRQQ+Ni5DeKB1vuoDsTIiDB4mCjI7kcPI=; b=m4+vyBN5Bi8TnF3wC+n0TSo7+B
	dzH/m6rxtTUh+MIjnTNnhe+dtm87rMQeO7oSf3a0eHbUyDSEBXQEZ1pTZu3+Z8oejhrwNo+K4oIqs
	g4SaZenmJmDGW23YEyJUIzhyvEStkGtlm8f0ikzHfqaQJUcg7K39vrZUmqwTfHYGFauU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfJ9I-000000005RZ-2txx;
	Sun, 20 Dec 2026 15:48:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfJ9F-000000005RR-3hM3
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 15:48:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+aadSAxvHIWKptdib/hslRGkeeVJgtCDYg7b/EGEyt8=; b=diNrAnt47q9DnbCzsw4CRyAnKC
 cCFegd4rMwfuiHxj3+5e/Ozt2U57Jj+TPgFrFZzyZVqGXdETFqpz9GuW/u9XGrF4CANS9cFdhglEq
 K9mTKLjieQcA2iI3KJ0NG3vCKtmaJ9OLx1sX3OxIvEss8smyjgPgUQs9Dcq8d5ZUY64s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+aadSAxvHIWKptdib/hslRGkeeVJgtCDYg7b/EGEyt8=; b=QOfkXpYNdAJAR9i5rBE67bd7Ps
 W6DNP4TXmo4+S5KDTWYjzh5mGD5le45wgV2gBY7sOiHNG7WXzK6zF/NQzsol7am4FXCs7SaNScHLT
 fzmiCE7B1S8bWjPz6/GOtqTdy4KLuOdB4UonfGVTNbsm86KwkYH64X3WQb/SbDYe+crQ=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfJ99-000000005f1-3W8k for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 15:48:33 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso151550f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 07:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797781701; x=1798386501; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+aadSAxvHIWKptdib/hslRGkeeVJgtCDYg7b/EGEyt8=;
 b=FgbDACD89uIDy30HgquVOXET1r9Idef8EWS56faDZksWaeWOsq/mKu88SMIkg6QopN
 Fc2VPd8Ek1kjAiByouxBmIjyRx1jrLScCqWNsDRd4LKhVBjwiXOM+55nO/K22Xb6H5Qe
 WBVQMK/ciFtUc5raU4ZTaQHVpL8VxPkTPbe6+nQk9n7ntaXXheNgcenBFlbTyeyP0aaJ
 mGajSfVDaHXqEkDPn25oTEdaNFGIxEaMYdv+dPm57IzaNP0ywFc9dlVFrRztrDiOAGuo
 G+gxbI/cq+I4b1WNNTR1ej42P5dQ6MKQf66L5yzOq29QWT6C5d3w67KEMnTPNUhb8/XV
 3suQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797781701; x=1798386501;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+aadSAxvHIWKptdib/hslRGkeeVJgtCDYg7b/EGEyt8=;
 b=mJFm2QAuzgcIEjTwgi5erTgtv5vx0GIyeDiL8ORfT4T66V+MZFZqzBU7+Wsb3EcU12
 DvDonxh24calUVMlXjzzqvFaVKMGF5r9azVLeMEkN0INiuagUViCZvBk+XPJwFBk+z4e
 2pM7P1+oZFkRMSQTpQLKTTcDdzoHEEWQX39huoaAUenG4Ic9epq96vjYqsmi/wu/nLnn
 JYu6xeymmF1uDcGBcr1KaKY8w5c4a5yJqLZe/E5LcuRT5sKyZRj+Np9Or+H1ksWoqRqg
 nMtxchS9rs1awjrkRjJIFLbD3K1r3HrizwK3vzd6BYTMk7Vy+gbH7N7yAJRSROgo+2J2
 AfLg==
X-Gm-Message-State: AB4q+uGghmTf+3bWizY2lwZ5iniW7l8SF24ToN2ssS7UhifMb6nTQSj1
 5XhL31EqNf6AKhyyXH4XPwJSf0OmZR5NR7mN5eSIIyA2DwbR0c0OY+EkStoIj2Ljw/ZyRGNUpws
 G5hzDEHN0KmtAnRbeABVGKChgSmw1mCX9TGzflKON96S3wUeH8qvfEdilB6EV238is9tNXmLnvY
 i7kA4xgQ==
X-Gm-Gg: AZFdTZeO7TJAonrdD6SLSvc/K2BvX2vd8VpKBiZrVxD5IRL3tM7jpZbAekhE8UDR9Ke
 Qi0iP2RcahwGE3Lc2O0muRiboJLLJVgkxNLqoo5eG5/dfqM5z9w8Me/vdrtwD7mNypXC77JM8n1
 2pN9KLyW3br+BV7v1X9QpzYJfFFaX9fY9HTzz1+P8zHD8KEpjvlrx/PGZMnSRq5MLsOLuEuSxHU
 8dlcZyL4T/OKcN+6S7iV2Bz3dBCP/k+hwqwVuERri3lShbJNR6S7an1A9MF88P4fK7pZKjnfG0u
 jF8P+ydqSH12I9F5bTC78ehKRlf9O+4aM+nTFVK+IH74DrZ6tz3IeFAgc5xkPNh6F1fL7HE9AE1
 LS9H+Ly2B4eqPGxfcFw2/LSdxXKEnWYCWOm9qZ4TkZHx/JEOfuBG5t9V6I6qqohLwr3FXXYYDQs
 1xyGh7FHSt6DvOE2PnRwNT4GBgDVGEw80VlqhRi7bzL2NcKQ8lpb+5atfpBSvYM8BiQNjAeb7aD
 z1906MHt8PeOWIm4+mdy5+rb5nldzuWg62cIvA5UD2DR26TLnMIxkj81QBOOWiEAiPHj0yDD922
 tapA+ira0mflFv8GpHyGZd45ZpImKZeKmE5qhHkCZItITOwCkwpWYCtDFVvlgZ1yGnS+NPOrvWZ
 lFwx6p6IH6pzrCER6AnqQ11R/S9ANpPmKxyVEYWlj308V7fSfRQSWednGqk16KlCAZAX2iMxosA
 e7xS41mSd4P4A87DquYhhRveSbLK7Wj0w7jZx99dzSONExG+LxUh4CpbES5Z0=
X-Received: by 2002:a05:600c:a46:b0:4bc:67b9:d1f1 with SMTP id
 5b1f17b1804b1-4bdb28a9dcfmr74199945e9.7.1797781700524; 
 Sun, 20 Dec 2026 07:48:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb1056a43sm120852955e9.14.2026.12.20.07.48.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 07:48:20 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 15:48:18 +0000
To: Ralf Lici <ralf@mandelbit.com>, Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 40
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: e8f1f1ea1fa382f60ba5e521277e845d5ee921b3
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a68b944cc5ee65c8834188564f36a46e317ffa81-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfJ99-000000005f1-3W8k
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 --server-probe to order client remotes by probe
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7998212351109836895=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7998212351109836895==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Goe+Q6MiX40="; charset=UTF-8

--Goe+Q6MiX40=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici, Steffan Karg=
er=2E

Hello Arne Schwabe, Ralf Lici, Steffan Karger, 

I'd like you to ree=
xamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1747?usp=3Demail

to look at the new patch set (#40)=2E

The following=
 approvals got outdated and were removed:
Code-Review-1 by Steffan Karger

=

Change subject: probe: Add --server-probe to order client remotes by probe=

=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Add=
 --server-probe to order client remotes by probe

With --server-probe, a cl=
ient sends a probe request to its UDP remotes
before the first connection a=
nd reorders the connection list by the
replies, so the best server is tried=
 first=2E Off by default=2E

The probe phase lives in probe_client=2Ec behi=
nd one call from init=2Ec=2E
Each remote is probed at its first resolved ad=
dress, from one UDP socket
per address family with the connection socket's =
options (--bind-dev,
--mark, socket flags, buffer sizes)=2E Entries that re=
solve to the same
address and port share one probe and its reply=2E

A repl=
y is accepted only from the probed address and port, and only if
it echoes =
that probe's request_id, which is random per probe=2E The probes
set probe_=
only, as the client never continues a handshake from a reply=2E

probe_repl=
y_from_packet() goes into ssl_pkt=2Ec with the other packet
framing, and th=
e reply checks into probe_reply_answers() in probe=2Ec, so
both can be unit=
 tested=2E

--server-probe is rejected with --tls-server=2E Probing is skip=
ped while
any UDP remote uses --tls-auth, --tls-crypt or --tls-crypt-v2, un=
til the
probes are wrapped, and with --ip-remote-hint=2E

One wave carries =
at most 32 probes, 5 ms apart=2E We wait for the first
reply, then listen u=
ntil 50 ms after it, or after the last probe if that
was sent later=2E The =
whole run never takes more than half a second=2E On
Windows the run asks fo=
r a 1 ms timer resolution, as the default ~15=2E6 ms
tick is coarser than b=
oth intervals; CMake now links winmm for that, as
autotools already did=2E
=

A connection list is probed once, also when no server answered:
reconnects=
 and SIGUSR1 keep the probed order, a SIGHUP probes the
reloaded list again=
=2E

Small helpers: openvpn_fd_isset() in fdmisc=2Eh, the counterpart of
op=
envpn_fd_set() without a sign conversion, and protect_fd_nonlocal() is
expo=
rted so the probe sockets on Android stay out of the tunnel=2E

Left for fo=
llow-ups: binding the probe sockets like a locally bound
connection socket =
(until then probing is skipped if any remote binds),
round-trip time and th=
e latency margin, control-channel wrapping, a
second wave for remotes beyon=
d the first, and continuing the handshake
from the CONTROL_V2 replies witho=
ut HARD_RESETs=2E

Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
Sig=
ned-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M CMakeLists=2Etxt
M doc/m=
an-sections/client-options=2Erst
M src/openvpn/Makefile=2Eam
M src/openvpn/=
fdmisc=2Eh
M src/openvpn/init=2Ec
M src/openvpn/options=2Ec
M src/openvpn/o=
ptions=2Eh
M src/openvpn/probe=2Ec
M src/openvpn/probe=2Eh
A src/openvpn/pr=
obe_client=2Ec
A src/openvpn/probe_client=2Eh
M src/openvpn/socket=2Ec
M sr=
c/openvpn/socket=2Eh
M src/openvpn/ssl_pkt=2Ec
M src/openvpn/ssl_pkt=2Eh
M =
tests/unit_tests/openvpn/test_pkt=2Ec
M tests/unit_tests/openvpn/test_probe=
=2Ec
M tests/unit_tests/openvpn/test_probe=2Eh
18 files changed, 903 insert=
ions(+), 2 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/ope=
nvpn refs/changes/47/1747/40

diff --git a/CMakeLists=2Etxt b/CMakeLists=2E=
txt
index d9a0369=2E=2Ec72ac6c 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLis=
ts=2Etxt
@@ -350,7 +350,8 @@
         if (WIN32)
             target_link_l=
ibraries(${target} PUBLIC
                 ws2_32=2Elib crypt32=2Elib fwpuc=
lnt=2Elib iphlpapi=2Elib
-                wininet=2Elib setupapi=2Elib rpcr=
t4=2Elib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib)
+                wininet=
=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib=

+                winmm=2Elib)
         endif ()
 
     endif ()
@@ -573,6 =
+574,8 @@
     src/openvpn/pool=2Eh
     src/openvpn/probe=2Ec
     src/ope=
nvpn/probe=2Eh
+    src/openvpn/probe_client=2Ec
+    src/openvpn/probe_cli=
ent=2Eh
     src/openvpn/proto=2Ec
     src/openvpn/proto=2Eh
     src/open=
vpn/proxy=2Ec
diff --git a/doc/man-sections/client-options=2Erst b/doc/man-=
sections/client-options=2Erst
index 16309f9=2E=2Ebcf834c 100644
--- a/doc/m=
an-sections/client-options=2Erst
+++ b/doc/man-sections/client-options=2Ers=
t
@@ -601,6 +601,36 @@
   seconds for a response before trying the next ser=
ver=2E The default value
   is :code:`120`=2E This timeout includes proxy a=
nd TCP connect timeouts=2E
 
+--server-probe
+  Before the first connection=
 attempt, probe the configured UDP remotes
+  out-of-band and reorder the c=
onnection list based on the replies=2E
+
+  A small probe message is sent t=
o the first resolved address of each UDP
+  remote, and each answering serv=
er replies with its advertised priority
+  and weight=2E Servers that answe=
red are tried before those that did not,
+  grouped by priority (lowest fir=
st); within a priority group, servers are
+  picked by weighted-random sele=
ction, as in DNS SRV records=2E All other
+  remotes, including TCP ones an=
d those behind a SOCKS proxy, follow in
+  their configured order=2E A repl=
y counts only if it comes from the address
+  and port the probe went to=2E=

+
+  No remote is probed if any UDP remote uses control-channel wrapping
+=
  (``--tls-auth``, ``--tls-crypt`` or ``--tls-crypt-v2``), which the probe
=
+  does not support yet, or binds a local address (``--local``,
+  ``--lpor=
t``, ``--bind``, or by default without ``--client``, ``--pull``
+  or ``--n=
obind``), nor with ``--ip-remote-hint``=2E
+
+  At most 32 addresses are pr=
obed; further remotes are not=2E The probes go
+  out 5 ms apart=2E Replies=
 are collected until 50 ms after the first reply,
+  or after the final pro=
be if that was sent later, so probing usually
+  delays the first connectio=
n attempt by the time needed to resolve each
+  remote plus a few tens of m=
illiseconds=2E Without any reply, it waits half
+  a second; the probing it=
self never takes longer=2E Probing runs before the
+  first connection with=
 a configuration: reconnects and SIGUSR1 restarts
+  keep the probed order,=
 also when nothing could be probed or no server
+  answered, and a SIGHUP p=
robes again=2E Ordering by probe
+  replaces any order that ``--remote-rand=
om`` produced=2E
+
 --static-challenge args
   Enable static challenge/resp=
onse protocol
 
diff --git a/src/openvpn/Makefile=2Eam b/src/openvpn/Makefi=
le=2Eam
index 4c8edea=2E=2E1477e11 100644
--- a/src/openvpn/Makefile=2Eam
+=
++ b/src/openvpn/Makefile=2Eam
@@ -122,6 +122,7 @@
 	plugin=2Ec plugin=2Eh =
\
 	pool=2Ec pool=2Eh \
 	probe=2Ec probe=2Eh \
+	probe_client=2Ec probe_cl=
ient=2Eh \
 	proto=2Ec proto=2Eh \
 	proxy=2Ec proxy=2Eh \
 	ps=2Ec ps=2Eh =
\
diff --git a/src/openvpn/fdmisc=2Eh b/src/openvpn/fdmisc=2Eh
index 732427=
b=2E=2Eb5079bc 100644
--- a/src/openvpn/fdmisc=2Eh
+++ b/src/openvpn/fdmisc=
=2Eh
@@ -48,6 +48,18 @@
     FD_SET(fd, setp);
 #endif
 }
+
+/* FD_ISSET() =
for an fd that was added with openvpn_fd_set() */
+static inline bool
+open=
vpn_fd_isset(socket_descriptor_t fd, const fd_set *setp)
+{
+#ifndef _WIN32=

+    return FD_ISSET((unsigned int)fd, setp); /* see openvpn_fd_set() */
+=
#else
+    return FD_ISSET(fd, setp);
+#endif
+}
+
 #undef FD_SET /* preven=
t direct use of FD_SET() */
 
 #endif        /* FD_MISC_H */
diff --git a/s=
rc/openvpn/init=2Ec b/src/openvpn/init=2Ec
index 49fcaf6=2E=2E18ca9a4 10064=
4
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -47,6 +47,7 @@
 =
#include "ssl_ncp=2Eh"
 #include "tls_crypt=2Eh"
 #include "forward=2Eh"
+#=
include "probe_client=2Eh"
 #include "auth_token=2Eh"
 #include "mss=2Eh"
 =
#include "mudp=2Eh"
@@ -4392,6 +4393,14 @@
         }
     }
 
+    /* Prob=
e configured remotes and reorder them best-first (--server-probe);
+     * =
no-op otherwise=2E Must run before next_connection_entry() picks a remote=
=2E */
+    client_probe_and_order_remotes(c);
+    if (IS_SIG(c))
+    {
+=
        goto sig;
+    }
+
     /* Resets all values to the initial values =
from the config where needed */
     pre_connect_restore(&c->options, &c->c=
2=2Egc);
 
diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
i=
ndex 48e8333=2E=2E926c168 100644
--- a/src/openvpn/options=2Ec
+++ b/src/op=
envpn/options=2Ec
@@ -159,6 +159,8 @@
     "                      udp6, tcp=
6-server, tcp6-client\n"
     "--proto-force p : only consider protocol p i=
n list of connection profiles=2E\n"
     "                  p =3D udp or tc=
p\n"
+    "--server-probe  : For client, probe the UDP remotes before conne=
cting and\n"
+    "                  try them best-first=2E\n"
     "--conn=
ect-retry n [m] : For client, number of seconds to wait between\n"
     "  =
                connection retries (default=3D%d)=2E On repeated retries\n"=

     "                  the wait time is exponentially increased to a maxi=
mum of m\n"
@@ -1994,6 +1996,11 @@
         msg(M_USAGE, "OpenVPN configura=
tion must use either --tls-server or --tls-client");
     }
 
+    if (opti=
ons->tls_server && options->server_probe)
+    {
+        msg(M_USAGE, "--s=
erver-probe can only be used with --tls-client or --client");
+    }
+
    =
 if (options->ssl_flags & (SSLF_CLIENT_CERT_NOT_REQUIRED | SSLF_CLIENT_CERT=
_OPTIONAL))
     {
         msg(M_WARN, "WARNING: POTENTIALLY DANGEROUS OPT=
ION "
@@ -4936,6 +4943,11 @@
         VERIFY_PERMISSION(OPT_P_GENERAL);
   =
      options->mtu_test =3D true;
     }
+    else if (streq(p[0], "server-=
probe") && !p[1])
+    {
+        VERIFY_PERMISSION(OPT_P_GENERAL);
+      =
  options->server_probe =3D true;
+    }
     else if (streq(p[0], "nice") =
&& p[1] && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_NICE);
diff --git=
 a/src/openvpn/options=2Eh b/src/openvpn/options=2Eh
index 0112c5f=2E=2E466=
b79b 100644
--- a/src/openvpn/options=2Eh
+++ b/src/openvpn/options=2Eh
@@ =
-204,6 +204,7 @@
     int len;
     int current;
     struct connection_ent=
ry **array;
+    bool probed; /* --server-probe has seen this list */
 };
 =

 struct remote_list
@@ -341,6 +342,8 @@
 
     bool mtu_test;
 
+    bool =
server_probe; /* client: probe remotes (--server-probe) and connect best-fi=
rst */
+
     bool mlock;
 
     int keepalive_ping; /* a proxy for ping/pi=
ng-restart */
diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec
in=
dex 138853d=2E=2E10d5f5b 100644
--- a/src/openvpn/probe=2Ec
+++ b/src/openv=
pn/probe=2Ec
@@ -29,6 +29,7 @@
 #include "probe=2Eh"
 #include "control_msg=
=2Eh"
 #include "integer=2Eh"
+#include "socket_util=2Eh"
 
 bool
 probe_re=
quest_write(struct buffer *buf, const struct probe_request *r)
@@ -163,6 +1=
64,13 @@
     return diff <=3D window_secs;
 }
 
+bool
+probe_reply_answers=
(const struct probe_reply *reply, const struct openvpn_sockaddr *from,
+   =
                 uint64_t request_id, const struct openvpn_sockaddr *dest)
=
+{
+    return reply->request_id =3D=3D request_id && addr_port_match(from,=
 dest);
+}
+
 enum probe_verdict
 probe_request_check(struct buffer *payloa=
d, uint64_t now, uint64_t window_secs,
                     struct probe_re=
quest *req)
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
inde=
x aa3f434=2E=2Ef4adc49 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn=
/probe=2Eh
@@ -188,6 +188,20 @@
  * budget the server keeps for stale reque=
sts=2E */
 #define PROBE_TIMESTAMP_WINDOW 60
 
+struct openvpn_sockaddr;
+
=
+/**
+ * Does a reply answer a probe? It must echo the probe's request_id a=
nd come
+ * from the address and port the probe went to=2E
+ *
+ * @param r=
eply       the received probe reply
+ * @param from        where the reply =
came from
+ * @param request_id  the probe's request_id
+ * @param dest    =
    where the probe went
+ */
+bool probe_reply_answers(const struct probe_=
reply *reply, const struct openvpn_sockaddr *from,
+                       =
  uint64_t request_id, const struct openvpn_sockaddr *dest);
+
 /** what pr=
obe_request_check() made of a received message */
 enum probe_verdict
 {
di=
ff --git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec
new =
file mode 100644
index 0000000=2E=2Ecf1fbc4
--- /dev/null
+++ b/src/openvpn=
/probe_client=2Ec
@@ -0,0 +1,623 @@
+/*
+ *  OpenVPN -- An application to s=
ecurely tunnel IP networks
+ *             over a single TCP/UDP port, with=
 support for SSL/TLS-based
+ *             session authentication and key e=
xchange,
+ *             packet encryption, packet authentication, and
+ * =
            packet compression=2E
+ *
+ *  Copyright (C) 2002-2026 OpenVPN =
Inc <sales@openvpn=2Enet>
+ *
+ *  This program is free software; you can r=
edistribute it and/or modify
+ *  it under the terms of the GNU General Pub=
lic License version 2
+ *  as published by the Free Software Foundation=2E
=
+ *
+ *  This program is distributed in the hope that it will be useful,
+ =
*  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERC=
HANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU Genera=
l Public License for more details=2E
+ *
+ *  You should have received a co=
py of the GNU General Public License along
+ *  with this program; if not, =
see <https://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#i=
nclude "config=2Eh"
+#endif
+
+#include "syshead=2Eh"
+
+#ifdef _WIN32
+#in=
clude <timeapi=2Eh> /* timeBeginPeriod() */
+#endif
+
+#include "probe_clie=
nt=2Eh"
+#include "openvpn=2Eh"
+#include "probe=2Eh"
+#include "ssl_pkt=2E=
h"
+#include "session_id=2Eh"
+#include "socket=2Eh"
+#include "socket_util=
=2Eh"
+#include "resolve=2Eh"
+#include "otime=2Eh"
+#include "fdmisc=2Eh"
=
+#include "crypto=2Eh"
+#include "error=2Eh"
+
+#include "memdbg=2Eh"
+
+/*=
 Ceiling on the whole probe phase, however the cut-off below falls=2E It is=

+ * also how long we wait when no remote answers=2E */
+#define PROBE_WIND=
OW_MS 500
+
+/* Gap between two consecutive probe transmissions=2E Probes g=
o out spread rather
+ * than back to back, so a long remote list does not a=
rrive at the first hop as
+ * one burst=2E The gap is not idle: replies are=
 collected during it=2E */
+#define PROBE_SPACING_MS 5
+
+/* How long we ke=
ep listening after the first reply, or after the final probe
+ * sent if th=
at came later=2E Until the first reply we wait for one, up to the
+ * windo=
w; after it the other remotes get this long to be comparable=2E */
+#define=
 PROBE_CUTOFF_MS 50
+
+/* Most probes sent in one wave=2E Remotes beyond it=
 are not probed and keep
+ * their configured order behind the ones that an=
swered=2E */
+#define PROBE_WAVE_MAX 32
+
+/* One probe socket per address =
family in use=2E */
+#define PROBE_AF_V4    0
+#define PROBE_AF_V6    1
+#d=
efine PROBE_AF_COUNT 2
+
+/* [opcode | key_id] [client session id] [probe r=
equest TLV] */
+#define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADE=
R_LEN + PROBE_REQUEST_LEN)
+
+/* One probe, to an address and port=2E Conne=
ction entries that resolve to the
+ * same address and port share it=2E */
=
+struct probe
+{
+    struct openvpn_sockaddr dest;
+    socklen_t destlen;=

+    bool sent;
+    bool answered;
+    uint64_t request_id; /* random, s=
o a reply cannot be forged without having
+                          * seen=
 the probe */
+    struct probe_reply reply;
+};
+
+struct probe_run
+{
+  =
  socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is=
 unavailable */
+    struct probe *probes;
+    int n_probes;
+    int pend=
ing; /* probes sent and not answered yet */
+    struct session_id client_s=
id;
+    struct probe_request req;
+    uint8_t packet[PROBE_PACKET_LEN];
+=
    struct timeval last_send;   /* when the most recent probe went out */
+=
    struct timeval first_reply; /* arrival of the first reply */
+    bool =
got_reply;             /* first_reply is set */
+    struct timeval window_=
end;  /* ceiling for the whole run */
+};
+
+/* Windows waits in ~15=2E6 ms=
 ticks by default, coarser than the 5 ms spacing
+ * and the 50 ms cut-off =
(32 gaps would take the whole window), so ask for 1 ms
+ * during the run=
=2E Returns whether it
+ * was raised, for probe_timer_resolution_end()=2E =
*/
+static bool
+probe_timer_resolution_begin(void)
+{
+#ifdef _WIN32
+    =
return timeBeginPeriod(1) =3D=3D TIMERR_NOERROR;
+#else
+    return false;
=
+#endif
+}
+
+static void
+probe_timer_resolution_end(bool raised)
+{
+#ifd=
ef _WIN32
+    if (raised)
+    {
+        timeEndPeriod(1);
+    }
+#else
=
+    (void)raised;
+#endif
+}
+
+/* dest =3D base + ms */
+static void
+pro=
be_tv_add_ms(struct timeval *dest, const struct timeval *base, long ms)
+{
=
+    dest->tv_sec =3D base->tv_sec + ms / 1000;
+    dest->tv_usec =3D base=
->tv_usec + (ms % 1000) * 1000;
+    if (dest->tv_usec >=3D 1000000)
+    {=

+        dest->tv_sec +=3D 1;
+        dest->tv_usec -=3D 1000000;
+    }
=
+}
+
+/* Is a strictly before b? */
+static bool
+probe_tv_before(const str=
uct timeval *a, const struct timeval *b)
+{
+    return (a->tv_sec !=3D b->=
tv_sec) ? (a->tv_sec < b->tv_sec) : (a->tv_usec < b->tv_usec);
+}
+
+/* af =
is an int so callers can pass addrinfo::ai_family without a narrowing
+ * c=
onversion=2E */
+static int
+probe_af_index(int af)
+{
+    return (af =3D=
=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;
+}
+
+/* Can this entry be probe=
d? Only a direct UDP remote can answer=2E CE_DISABLED
+ * entries are skipp=
ed by next_connection_entry(), so probing them would rank a
+ * remote we a=
re never going to use=2E */
+static bool
+probe_eligible(const struct conne=
ction_entry *ce)
+{
+    return ce->remote && proto_is_udp(ce->proto) && !c=
e->socks_proxy_server
+           && !(ce->flags & CE_DISABLED);
+}
+
+/* S=
end probe p, under a fresh random request_id=2E The packet is the
+ * plain=
text
+ *   [opcode | key_id=3D0] [client session id] [probe request TLV]
+ =
* that tls_wrap_control_v2_standalone() builds on the server, minus the
+ *=
 control-channel wrapping, which is a follow-up=2E */
+static bool
+probe_s=
end(struct probe_run *run, struct probe *p)
+{
+    const socket_descriptor=
_t sd =3D run->sd[probe_af_index(p->dest=2Eaddr=2Esa=2Esa_family)];
+    if=
 (sd =3D=3D SOCKET_UNDEFINED)
+    {
+        return false; /* family not p=
robed, see probe_sockets_open() */
+    }
+
+    struct buffer probe;
+    =
buf_set_write(&probe, run->packet, sizeof(run->packet));
+    if (!rand_byt=
es((uint8_t *)&p->request_id, sizeof(p->request_id)))
+    {
+        msg(D=
_LOW, "server-probe: no randomness available for a probe");
+        return=
 false;
+    }
+    run->req=2Erequest_id =3D p->request_id;
+    if (!buf_=
write_u8(&probe, (uint8_t)(P_CONTROL_V2 << P_OPCODE_SHIFT))
+        || !se=
ssion_id_write(&run->client_sid, &probe) || !probe_request_write(&probe, &r=
un->req))
+    {
+        msg(D_LOW, "server-probe: could not build a probe=
");
+        return false;
+    }
+    ASSERT(BLEN(&probe) =3D=3D (int)PROB=
E_PACKET_LEN);
+
+    if (sendto(sd, (const char *)BPTR(&probe), PROBE_PACK=
ET_LEN, 0,
+               (const struct sockaddr *)&p->dest, p->destlen)
+=
        < 0)
+    {
+        msg(D_LOW | M_ERRNO, "server-probe: probe send=
 failed");
+        return false;
+    }
+    openvpn_gettimeofday(&run->la=
st_send, NULL);
+    p->sent =3D true;
+    run->pending++;
+    return tru=
e;
+}
+
+/* Return the index of the probe to addr, adding one if there is n=
one yet, or
+ * -1 if the wave is full=2E */
+static int
+probe_add(struct =
probe_run *run, const struct sockaddr *addr, socklen_t addrlen)
+{
+    str=
uct openvpn_sockaddr dest;
+    CLEAR(dest);
+    memcpy(&dest, addr, (size=
_t)addrlen);
+    for (int k =3D 0; k < run->n_probes; k++)
+    {
+       =
 if (addr_port_match(&run->probes[k]=2Edest, &dest))
+        {
+          =
  return k;
+        }
+    }
+    if (run->n_probes =3D=3D PROBE_WAVE_MAX)=

+    {
+        return -1;
+    }
+    run->probes[run->n_probes] =3D (str=
uct probe){ =2Edest =3D dest, =2Edestlen =3D addrlen };
+    return run->n_=
probes++;
+}
+
+/* Open a probe socket for each address family in use, with=
 the socket options
+ * of the connection socket=2E Returns the number of s=
ockets opened=2E */
+static int
+probe_sockets_open(struct probe_run *run, =
const bool need[PROBE_AF_COUNT], const struct options *o)
+{
+    static co=
nst int families[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6 };
+    const stru=
ct socket_buffer_size sbs =3D { =2Ercvbuf =3D o->rcvbuf, =2Esndbuf =3D o->s=
ndbuf };
+    int opened =3D 0;
+
+    for (int i =3D 0; i < PROBE_AF_COUNT=
; i++)
+    {
+        if (!need[i])
+        {
+            continue;
+   =
     }
+        run->sd[i] =3D create_socket_udp_configured((sa_family_t)fa=
milies[i], o->sockflags, &sbs,
+                                           =
       o->mark, o->bind_dev, NULL, false, true);
+        if (run->sd[i] =
=3D=3D SOCKET_UNDEFINED)
+        {
+            msg(D_LOW, "server-probe: =
no usable %s socket, not probing %s remotes",
+                addr_family_=
name(families[i]), addr_family_name(families[i]));
+            continue;
+=
        }
+        /* select() can report a datagram that is then dropped, =
e=2Eg=2E for a bad
+         * checksum, so a blocking recvfrom() could wai=
t past the deadline=2E */
+        set_nonblock(run->sd[i]);
+#ifdef TARGET=
_ANDROID
+        /* Keep the probes out of the tunnel=2E Done before the w=
ave is timed,
+         * as the call waits for the GUI=2E A local peer is =
not protected, so
+         * pass a non-local one=2E */
+        for (int =
k =3D 0; k < run->n_probes; k++)
+        {
+            const struct socka=
ddr *sa =3D &run->probes[k]=2Edest=2Eaddr=2Esa;
+            if (probe_af_i=
ndex(sa->sa_family) =3D=3D i && !addr_local(sa))
+            {
+          =
      protect_fd_nonlocal(run->sd[i], sa);
+                break;
+       =
     }
+        }
+#endif
+        opened++;
+    }
+    return opened;
+}
=
+
+static void
+probe_sockets_close(struct probe_run *run)
+{
+    for (int=
 i =3D 0; i < PROBE_AF_COUNT; i++)
+    {
+        if (run->sd[i] !=3D SOCK=
ET_UNDEFINED)
+        {
+            openvpn_close_socket(run->sd[i]);
+  =
          run->sd[i] =3D SOCKET_UNDEFINED;
+        }
+    }
+}
+
+/* Recor=
d a received datagram if it answers one of our probes, from the address
+ *=
 and port that probe went to=2E */
+static void
+probe_handle_reply(struct =
probe_run *run, const uint8_t *data, int len,
+                   const str=
uct openvpn_sockaddr *from)
+{
+    struct buffer buf;
+    buf_set_read(&b=
uf, data, (size_t)len);
+    struct probe_reply reply;
+    if (!probe_repl=
y_from_packet(&buf, &reply))
+    {
+        return;
+    }
+
+    for (int=
 k =3D 0; k < run->n_probes; k++)
+    {
+        struct probe *p =3D &run-=
>probes[k];
+        if (p->sent && !p->answered && probe_reply_answers(&re=
ply, from, p->request_id, &p->dest))
+        {
+            p->answered =
=3D true;
+            p->reply =3D reply;
+            run->pending--;
+  =
          if (!run->got_reply)
+            {
+                openvpn_gett=
imeofday(&run->first_reply, NULL);
+                run->got_reply =3D true=
;
+            }
+            return;
+        }
+    }
+}
+
+/* Receive re=
plies until deadline=2E With final, also return once no probe is
+ * pendin=
g, or once the first reply arrives, as it moves the cut-off=2E */
+static v=
oid
+probe_receive_until(struct probe_run *run, const struct timeval *deadl=
ine, bool final)
+{
+    const bool had_reply =3D run->got_reply;
+    whil=
e (!final || (run->pending > 0 && run->got_reply =3D=3D had_reply))
+    {
=
+        struct timeval tnow, timeout;
+        openvpn_gettimeofday(&tnow,=
 NULL);
+        if (!probe_tv_before(&tnow, deadline))
+        {
+       =
     return;
+        }
+        tv_delta(&timeout, &tnow, deadline);
+
+  =
      fd_set readfds;
+        FD_ZERO(&readfds);
+        socket_descripto=
r_t maxsd =3D 0;
+        for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+     =
   {
+            if (run->sd[i] !=3D SOCKET_UNDEFINED)
+            {
+   =
             openvpn_fd_set(run->sd[i], &readfds);
+                if (run=
->sd[i] > maxsd)
+                {
+                    maxsd =3D run->sd[=
i];
+                }
+            }
+        }
+        const int ready =
=3D openvpn_select(maxsd + 1, &readfds, NULL, NULL, &timeout);
+        if =
(ready < 0 && openvpn_errno() =3D=3D EINTR)
+        {
+            continu=
e; /* a signal we do not act on, e=2Eg=2E SIGUSR2 */
+        }
+        if=
 (ready <=3D 0)
+        {
+            return; /* deadline reached, or err=
or */
+        }
+
+        for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+   =
     {
+            if (run->sd[i] =3D=3D SOCKET_UNDEFINED || !openvpn_fd_i=
sset(run->sd[i], &readfds))
+            {
+                continue;
+    =
        }
+            /* A reply may carry TLVs we do not know yet and mus=
t skip, so take
+             * up to a control channel packet=2E One byte =
more tells a longer,
+             * truncated datagram apart, which we can=
not read and drop=2E */
+            uint8_t data[TLS_CHANNEL_BUF_SIZE + 1]=
;
+            struct openvpn_sockaddr from;
+            CLEAR(from);
+   =
         socklen_t fromlen =3D sizeof(from);
+            int len =3D (int)=
recvfrom(run->sd[i], (char *)data, (int)sizeof(data), 0,
+                 =
                   (struct sockaddr *)&from, &fromlen);
+            if (le=
n > 0 && len <=3D TLS_CHANNEL_BUF_SIZE)
+            {
+                pro=
be_handle_reply(run, data, len, &from);
+            }
+        }
+    }
+}=

+
+/* Send one wave of probes PROBE_SPACING_MS apart, collecting replies i=
n the
+ * gaps=2E Then wait for the first reply, up to the window, and list=
en on until
+ * PROBE_CUTOFF_MS after it, or after the final probe if that =
came later=2E */
+static void
+probe_wave(struct probe_run *run, const stru=
ct signal_info *sig)
+{
+    for (int k =3D 0; k < run->n_probes && !sig->s=
ignal_received; k++)
+    {
+        if (!probe_send(run, &run->probes[k]))=

+        {
+            continue;
+        }
+
+        struct timeval gap=
_end;
+        probe_tv_add_ms(&gap_end, &run->last_send, PROBE_SPACING_MS)=
;
+        if (probe_tv_before(&run->window_end, &gap_end))
+        {
+   =
         gap_end =3D run->window_end;
+        }
+        probe_receive_unt=
il(run, &gap_end, false);
+    }
+
+    /* Before a reply the deadline is t=
he window's end; the first reply
+     * shortens it, so compute it again t=
hen=2E */
+    while (run->pending > 0 && !sig->signal_received)
+    {
+  =
      struct timeval deadline =3D run->window_end;
+        if (run->got_re=
ply)
+        {
+            const struct timeval *anchor =3D &run->last_se=
nd;
+            if (probe_tv_before(anchor, &run->first_reply))
+         =
   {
+                anchor =3D &run->first_reply;
+            }
+       =
     probe_tv_add_ms(&deadline, anchor, PROBE_CUTOFF_MS);
+            if (=
probe_tv_before(&run->window_end, &deadline))
+            {
+             =
   deadline =3D run->window_end;
+            }
+        }
+        const b=
ool had_reply =3D run->got_reply;
+        probe_receive_until(run, &deadli=
ne, true);
+        if (run->got_reply =3D=3D had_reply)
+        {
+      =
      break;
+        }
+    }
+}
+
+/* Permute the connection list so entr=
ies appear in ranked order=2E */
+static void
+probe_apply_order(struct con=
nection_list *l, const struct probe_result *ranked,
+                  stru=
ct gc_arena *gc)
+{
+    struct connection_entry **reordered =3D gc_malloc(=
sizeof(*reordered) * (size_t)l->len, false, gc);
+    for (int i =3D 0; i <=
 l->len; i++)
+    {
+        reordered[i] =3D l->array[ranked[i]=2Eindex];=

+    }
+    memcpy(l->array, reordered, sizeof(*l->array) * (size_t)l->len=
);
+}
+
+void
+client_probe_and_order_remotes(struct context *c)
+{
+    /*=
 Probe once per connection list, before its first connection attempt:
+    =
 * reconnects keep the probed order, a reloaded config is probed again=2E
+=
     * With --ip-remote-hint every entry connects to the same address=2E */=

+    struct connection_list *l =3D c->options=2Econnection_list;
+    if (=
!c->options=2Eserver_probe || !l || l->probed || l->len <=3D 1 || c->option=
s=2Eip_remote_hint)
+    {
+        return;
+    }
+
+    /* The probe sock=
ets are not bound to a local address yet, so a remote whose
+     * connect=
ion socket is would be probed from a different source=2E The probes
+     *=
 are not wrapped yet either, and must not go out in plaintext where the
+  =
   * connection is wrapped=2E */
+    for (int i =3D 0; i < l->len; i++)
+ =
   {
+        const struct connection_entry *ce =3D l->array[i];
+        i=
f (!probe_eligible(ce))
+        {
+            continue;
+        }
+     =
   if (ce->bind_local)
+        {
+            l->probed =3D true;
+       =
     msg(M_INFO, "server-probe: %s:%s binds a local address (--local, --lpo=
rt, --bind,"
+                        " or no --client/--pull/--nobind); no=
t probing, using configured order",
+                ce->remote, ce->remote=
_port);
+            return;
+        }
+        if (ce->tls_auth_file || c=
e->tls_crypt_file || ce->tls_crypt_v2_file)
+        {
+            l->prob=
ed =3D true;
+            msg(M_INFO, "server-probe: %s:%s uses --tls-auth,=
 --tls-crypt or --tls-crypt-v2;"
+                        " not probing, us=
ing configured order",
+                ce->remote, ce->remote_port);
+    =
        return;
+        }
+    }
+
+    struct gc_arena gc =3D gc_new();
+=
    struct probe_run run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFIN=
ED } };
+    run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes) * (size_t)l->=
len, true, &gc);
+    int *probe_of =3D gc_malloc(sizeof(*probe_of) * (size=
_t)l->len, false, &gc);
+    struct probe_result *results =3D gc_malloc(siz=
eof(*results) * (size_t)l->len, true, &gc);
+
+    /* Resolve every remote =
first, so only the address families in use get a
+     * probe socket=2E ce=
->af honours a udp4/udp6 remote, as the connection does=2E */
+    bool nee=
d_af[PROBE_AF_COUNT] =3D { false, false };
+    int beyond =3D 0; /* entrie=
s not probed, as the wave is full */
+    for (int i =3D 0; i < l->len; i++=
)
+    {
+        results[i]=2Eindex =3D i;
+        probe_of[i] =3D -1;
+
=
+        const struct connection_entry *ce =3D l->array[i];
+        if (!p=
robe_eligible(ce) || c->sig->signal_received)
+        {
+            conti=
nue;
+        }
+        /* with --preresolve the address is already in the=
 cache */
+        const unsigned int flags =3D GETADDR_RESOLVE | GETADDR_T=
RY_ONCE | GETADDR_DATAGRAM;
+        struct addrinfo *ai =3D NULL;
+       =
 const bool cached =3D get_cached_dns_entry(c->c1=2Edns_cache, ce->remote, =
ce->remote_port,
+                                                 ce->af, =
flags, &ai)
+                            =3D=3D 0;
+        if (!cached
+  =
          && (openvpn_getaddrinfo(flags, ce->remote, ce->remote_port, 0, c-=
>sig, ce->af, &ai) !=3D 0
+                || !ai))
+        {
+           =
 msg(M_INFO, "server-probe: %s:%s: could not resolve", ce->remote, ce->remo=
te_port);
+            continue;
+        }
+        /* the first address, =
as getaddrinfo() ordered them */
+        if (ai->ai_family =3D=3D AF_INET =
|| ai->ai_family =3D=3D AF_INET6)
+        {
+            probe_of[i] =3D p=
robe_add(&run, ai->ai_addr, (socklen_t)ai->ai_addrlen);
+            need_a=
f[probe_af_index(ai->ai_family)] |=3D probe_of[i] >=3D 0;
+            beyo=
nd +=3D probe_of[i] < 0;
+        }
+        if (!cached)
+        {
+     =
       freeaddrinfo(ai);
+        }
+    }
+
+    /* All probes carry the s=
ame session id and timestamp, taken after
+     * resolution so a slow reso=
lver cannot make it stale; only the request_id
+     * differs=2E We never =
continue a handshake from a reply, so ask for a probe
+     * only: the ser=
ver then answers connect_lifetime 0, and it does not mean
+     * the conne=
ction is refused=2E */
+    update_time();
+    session_id_random(&run=2Ecl=
ient_sid);
+    run=2Ereq =3D (struct probe_request){ =2Etimestamp =3D (uin=
t64_t)now,
+                                      =2Eflags =3D PROBE_REQUES=
T_FLAG_PROBE_ONLY };
+
+    if (c->sig->signal_received)
+    {
+        gc=
_free(&gc);
+        return; /* probe again after the restart */
+    }
+  =
  if (probe_sockets_open(&run, need_af, &c->options) =3D=3D 0)
+    {
+    =
    l->probed =3D true;
+        msg(D_LOW, "server-probe: nothing to probe=
; using configured order");
+        gc_free(&gc);
+        return;
+    }
=
+
+    struct timeval start;
+    openvpn_gettimeofday(&start, NULL);
+    =
probe_tv_add_ms(&run=2Ewindow_end, &start, PROBE_WINDOW_MS);
+
+    const b=
ool timer_raised =3D probe_timer_resolution_begin();
+    probe_wave(&run, =
c->sig);
+    probe_timer_resolution_end(timer_raised);
+    probe_sockets_=
close(&run);
+    if (c->sig->signal_received)
+    {
+        gc_free(&gc)=
;
+        return; /* probe again after the restart */
+    }
+    l->probe=
d =3D true;
+
+    /* Credit each entry with its probe's outcome and log it=
, while results[i]
+     * still maps to array[i]=2E */
+    int probed =3D=
 0, responded =3D 0, unprobed =3D 0;
+    for (int i =3D 0; i < l->len; i++=
)
+    {
+        const struct connection_entry *ce =3D l->array[i];
+     =
   const struct probe *p =3D (probe_of[i] >=3D 0) ? &run=2Eprobes[probe_of[=
i]] : NULL;
+        if (!p)
+        {
+            continue;
+        }
+=
        if (!p->sent)
+        {
+            unprobed++;
+            cont=
inue;
+        }
+        probed++;
+        if (p->answered)
+        {
+ =
           results[i]=2Eresponded =3D true;
+            results[i]=2Ereply=
 =3D p->reply;
+            responded++;
+            msg(D_LOW, "server-pr=
obe: %s:%s answered (priority %d, weight %d)", ce->remote,
+               =
 ce->remote_port, p->reply=2Epriority, p->reply=2Eweight);
+        }
+    =
    else
+        {
+            msg(D_LOW, "server-probe: %s:%s did not an=
swer", ce->remote, ce->remote_port);
+        }
+    }
+    if (unprobed ||=
 beyond)
+    {
+        msg(D_LOW, "server-probe: %d remote(s) not probed =
(no usable socket, or beyond %d probes)",
+            unprobed + beyond, P=
ROBE_WAVE_MAX);
+    }
+
+    /* Rank best-first and reorder the connection=
 list accordingly=2E Without a
+     * round-trip time every responder is a=
 candidate, so the margin is moot=2E */
+    probe_rank_results(results, l-=
>len, -1, get_random);
+    probe_apply_order(l, results, &gc);
+
+    msg(=
M_INFO, "server-probe: %d of %d probed remote(s) answered; %s", responded, =
probed,
+        responded ? "connecting best-first" : "keeping the configu=
red order");
+    for (int i =3D 0; i < l->len; i++)
+    {
+        msg(D_=
LOW, "server-probe:   %d=2E %s:%s", i + 1, l->array[i]->remote,
+          =
  l->array[i]->remote_port);
+    }
+
+    gc_free(&gc);
+}
diff --git a/sr=
c/openvpn/probe_client=2Eh b/src/openvpn/probe_client=2Eh
new file mode 100=
644
index 0000000=2E=2Ec2c40f6
--- /dev/null
+++ b/src/openvpn/probe_client=
=2Eh
@@ -0,0 +1,44 @@
+/*
+ *  OpenVPN -- An application to securely tunnel=
 IP networks
+ *             over a single TCP/UDP port, with support for S=
SL/TLS-based
+ *             session authentication and key exchange,
+ *  =
           packet encryption, packet authentication, and
+ *             pa=
cket compression=2E
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sales@ope=
nvpn=2Enet>
+ *
+ *  This program is free software; you can redistribute it=
 and/or modify
+ *  it under the terms of the GNU General Public License ve=
rsion 2
+ *  as published by the Free Software Foundation=2E
+ *
+ *  This =
program is distributed in the hope that it will be useful,
+ *  but WITHOUT=
 ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or=
 FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Public Licen=
se for more details=2E
+ *
+ *  You should have received a copy of the GNU =
General Public License along
+ *  with this program; if not, see <https://w=
ww=2Egnu=2Eorg/licenses/>=2E
+ */
+
+/**
+ * @file
+ * Client-side server-p=
robe phase: before connecting, optionally probe the
+ * configured UDP remo=
tes with a P_CONTROL_V2 probe request and order them
+ * best-first, so the=
 connection loop tries the most suitable server first=2E
+ */
+
+#ifndef PR=
OBE_CLIENT_H
+#define PROBE_CLIENT_H
+
+struct context;
+
+/**
+ * Probe th=
e configured UDP remotes and reorder the connection list best-first=2E
+ *
=
+ * Does nothing unless --server-probe is enabled=2E On any failure (or if =
no
+ * server answers), the configured remote order is left unchanged and t=
he
+ * normal connection sequence proceeds=2E
+ */
+void client_probe_and_o=
rder_remotes(struct context *c);
+
+#endif /* PROBE_CLIENT_H */
diff --git =
a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index 27b4236=2E=2Ee9f129=
f 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -374,=
7 +374,7 @@
 }
 
 #ifdef TARGET_ANDROID
-static void
+void
 protect_fd_nonl=
ocal(int fd, const struct sockaddr *addr)
 {
     if (!management)
diff --g=
it a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh
index cc9519b=2E=2E75f=
8191 100644
--- a/src/openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -3=
73,6 +373,12 @@
 void sd_close(socket_descriptor_t *sd);
 #endif
 
+#ifdef =
TARGET_ANDROID
+/* Hand fd to the VPNService API to keep it out of the tunn=
el; a no-op for a
+ * local addr=2E */
+void protect_fd_nonlocal(int fd, co=
nst struct sockaddr *addr);
+#endif
+
 void bad_address_length(int actual, =
int expected);
 
 /* IPV4_INVALID_ADDR: returned by link_socket_current_rem=
ote()
diff --git a/src/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=2Ec
index =
80e365e=2E=2E1c29849 100644
--- a/src/openvpn/ssl_pkt=2Ec
+++ b/src/openvpn=
/ssl_pkt=2Ec
@@ -34,6 +34,7 @@
 #include "siphash=2Eh"
 #include "tls_crypt=
=2Eh"
 #include "control_msg=2Eh"
+#include "probe=2Eh"
 
 /*
  * Dependent=
 on hmac size, opcode size, and session_id size=2E
@@ -478,6 +479,14 @@
   =
  return buf;
 }
 
+bool
+probe_reply_from_packet(struct buffer *packet, st=
ruct probe_reply *reply)
+{
+    /* [opcode | key_id] [server session id] [=
TLVs] */
+    return BLEN(packet) >=3D 1 + (int)SID_SIZE && (*BPTR(packet) =
>> P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2
+           && buf_advance(packet, 1=
 + SID_SIZE) && probe_reply_find(packet, reply);
+}
+
 struct session_id
 c=
alculate_session_id_hmac(struct session_id client_sid, const struct openvpn=
_sockaddr *from,
                           const uint8_t *key, int handwin=
dow, int offset)
diff --git a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=
=2Eh
index d5973691=2E=2E6965def 100644
--- a/src/openvpn/ssl_pkt=2Eh
+++ b=
/src/openvpn/ssl_pkt=2Eh
@@ -277,6 +277,19 @@
                             =
                 const struct session_id *own_sid,
                        =
                      const struct buffer *payload);
 
+struct probe_reply;=

+
+/**
+ * Read the probe reply from a received datagram: a P_CONTROL_V2 p=
acket holding
+ * one=2E Which probe it answers, by request_id and source a=
ddress and port, is
+ * for the caller to check=2E
+ *
+ * @param packet   =
the datagram; consumed as it is read
+ * @param reply    filled with the pr=
obe reply on success
+ * @return true if the datagram is a well-formed prob=
e reply
+ */
+bool probe_reply_from_packet(struct buffer *packet, struct pr=
obe_reply *reply);
+
 
 /**
  * Extracts a control channel message from buf=
 and adjusts the size of
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec=
 b/tests/unit_tests/openvpn/test_pkt=2Ec
index 2d95065=2E=2Ebda992a 100644
=
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/=
test_pkt=2Ec
@@ -898,6 +898,51 @@
     free_tas(&tas_server);
 }
 
+/* A re=
ply packet as a server sends it: [opcode | key_id] [session id] [reply TLV]=
=2E */
+static struct buffer
+reply_packet(uint8_t opcode, uint64_t request=
_id, struct gc_arena *gc)
+{
+    struct buffer buf =3D alloc_buf_gc(128, g=
c);
+    const struct session_id sid =3D { { 1, 2, 3, 4, 5, 6, 7, 8 } };
+ =
   const struct probe_reply reply =3D { =2Erequest_id =3D request_id, =2Epr=
iority =3D 3 };
+    assert_true(buf_write_u8(&buf, (uint8_t)(opcode << P_O=
PCODE_SHIFT)));
+    assert_true(session_id_write(&sid, &buf));
+    assert=
_true(probe_reply_write(&buf, &reply));
+    return buf;
+}
+
+/* A reply p=
acket is read with its request_id and values=2E */
+static void
+test_probe=
_reply_from_packet(void **ut_state)
+{
+    struct gc_arena gc =3D gc_new()=
;
+    struct probe_reply out =3D { 0 };
+
+    struct buffer buf =3D reply=
_packet(P_CONTROL_V2, 1003, &gc);
+    assert_true(probe_reply_from_packet(=
&buf, &out));
+    assert_true(out=2Erequest_id =3D=3D 1003);
+    assert_i=
nt_equal(out=2Epriority, 3);
+
+    gc_free(&gc);
+}
+
+/* Another opcode, =
or a packet too short for a session id, is no probe reply=2E */
+static voi=
d
+test_probe_reply_from_packet_rejects(void **ut_state)
+{
+    struct gc_=
arena gc =3D gc_new();
+    struct probe_reply out =3D { 0 };
+
+    struct=
 buffer buf =3D reply_packet(P_CONTROL_V1, 1000, &gc);
+    assert_false(pr=
obe_reply_from_packet(&buf, &out));
+
+    buf =3D reply_packet(P_CONTROL_V=
2, 1000, &gc);
+    buf=2Elen =3D (int)SID_SIZE; /* opcode and all but one =
session id byte */
+    assert_false(probe_reply_from_packet(&buf, &out));
=
+
+    gc_free(&gc);
+}
+
 static void
 test_extract_control_message(void *=
*ut_state)
 {
@@ -953,6 +998,8 @@
         cmocka_unit_test(test_control_v2=
_standalone_plain),
         cmocka_unit_test(test_control_v2_standalone_tl=
s_auth),
         cmocka_unit_test(test_control_v2_standalone_tls_crypt),
+=
        cmocka_unit_test(test_probe_reply_from_packet),
+        cmocka_uni=
t_test(test_probe_reply_from_packet_rejects),
         cmocka_unit_test(tes=
t_extract_control_message),
         cmocka_unit_test(test_tlv_write_u16_wi=
re_format),
         cmocka_unit_test(test_tlv_header_roundtrip),
@@ -987,6=
 +1034,8 @@
         cmocka_unit_test(test_probe_reply_find_rejects_unknown=
_mandatory),
         cmocka_unit_test(test_probe_reply_find_missing),
    =
     cmocka_unit_test(test_probe_reply_find_request_tlv),
+        cmocka_u=
nit_test(test_probe_reply_answers),
+        cmocka_unit_test(test_probe_re=
ply_answers_v6),
         cmocka_unit_test(test_rank_responder_before_nonre=
sponder),
         cmocka_unit_test(test_rank_by_priority),
         cmocka=
_unit_test(test_rank_candidate_band),
diff --git a/tests/unit_tests/openvpn=
/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec
index 594132a=2E=
=2Ee0429f4 100644
--- a/tests/unit_tests/openvpn/test_probe=2Ec
+++ b/tests=
/unit_tests/openvpn/test_probe=2Ec
@@ -32,6 +32,7 @@
 #include <cmocka=2Eh>=

 
 #include "control_msg=2Eh"
+#include "socket_util=2Eh"
 #include "probe=
=2Eh"
 #include "test_common=2Eh"
 #include "test_probe=2Eh"
@@ -719,6 +720=
,66 @@
     assert_int_equal(r[2]=2Eindex, 1);
 }
 
+static struct openvpn_=
sockaddr
+sockaddr_v4(const char *ip, uint16_t port)
+{
+    struct openvpn=
_sockaddr a;
+    CLEAR(a);
+    a=2Eaddr=2Ein4=2Esin_family =3D AF_INET;
+=
    a=2Eaddr=2Ein4=2Esin_port =3D htons(port);
+    assert_int_equal(inet_p=
ton(AF_INET, ip, &a=2Eaddr=2Ein4=2Esin_addr), 1);
+    return a;
+}
+
+stat=
ic struct openvpn_sockaddr
+sockaddr_v6(const char *ip, uint16_t port)
+{
+=
    struct openvpn_sockaddr a;
+    CLEAR(a);
+    a=2Eaddr=2Ein6=2Esin6_fa=
mily =3D AF_INET6;
+    a=2Eaddr=2Ein6=2Esin6_port =3D htons(port);
+    as=
sert_int_equal(inet_pton(AF_INET6, ip, &a=2Eaddr=2Ein6=2Esin6_addr), 1);
+ =
   return a;
+}
+
+/* A reply counts only with the probe's request_id, from=
 the address and port
+ * the probe went to=2E */
+void
+test_probe_reply_a=
nswers(void **state)
+{
+    const struct probe_reply reply =3D { =2Ereques=
t_id =3D 0x1122334455667788 };
+    const struct openvpn_sockaddr dest =3D =
sockaddr_v4("192=2E0=2E2=2E1", 1194);
+
+    struct openvpn_sockaddr from =
=3D dest;
+    assert_true(probe_reply_answers(&reply, &from, 0x11223344556=
67788, &dest));
+    assert_false(probe_reply_answers(&reply, &from, 0x1122=
334455667789, &dest));
+
+    from =3D sockaddr_v4("192=2E0=2E2=2E1", 1195)=
;
+    assert_false(probe_reply_answers(&reply, &from, 0x1122334455667788, =
&dest));
+
+    from =3D sockaddr_v4("192=2E0=2E2=2E2", 1194);
+    assert_=
false(probe_reply_answers(&reply, &from, 0x1122334455667788, &dest));
+
+  =
  from =3D sockaddr_v6("::ffff:192=2E0=2E2=2E1", 1194);
+    assert_false(p=
robe_reply_answers(&reply, &from, 0x1122334455667788, &dest));
+}
+
+void
+=
test_probe_reply_answers_v6(void **state)
+{
+    const struct probe_reply =
reply =3D { =2Erequest_id =3D 42 };
+    const struct openvpn_sockaddr dest=
 =3D sockaddr_v6("2001:db8::1", 1194);
+
+    struct openvpn_sockaddr from =
=3D sockaddr_v6("2001:db8::1", 1194);
+    assert_true(probe_reply_answers(=
&reply, &from, 42, &dest));
+
+    from =3D sockaddr_v6("2001:db8::2", 1194=
);
+    assert_false(probe_reply_answers(&reply, &from, 42, &dest));
+
+   =
 from =3D sockaddr_v6("2001:db8::1", 1195);
+    assert_false(probe_reply_a=
nswers(&reply, &from, 42, &dest));
+}
+
 /* Responders rank ahead of non-re=
sponders regardless of index order=2E */
 void
 test_rank_responder_before_=
nonresponder(void **state)
diff --git a/tests/unit_tests/openvpn/test_probe=
=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh
index 8859ede=2E=2E8558dc6 1=
00644
--- a/tests/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit_tests/=
openvpn/test_probe=2Eh
@@ -78,6 +78,10 @@
 
 void test_probe_reply_find_req=
uest_tlv(void **state);
 
+void test_probe_reply_answers(void **state);
+
+=
void test_probe_reply_answers_v6(void **state);
+
 void test_rank_responder=
_before_nonresponder(void **state);
 
 void test_rank_by_priority(void **st=
ate);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchse=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5a7e9e13=
b9f9548b7ff717daae2b4a9cde3c06f2
Gerrit-Change-Number: 1747
Gerrit-PatchSet=
: 40
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@ma=
ndelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Steffan Karger <stef=
fan@karger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>

--Goe+Q6MiX40=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici, Steffan Karger=2E </p>
<p>Le=
v Stipakov <strong>uploaded patch set #40</strong> to this change=2E</p><p>=
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">Vie=
w Change</a></p><p>The following approvals got outdated and were removed:
C=
ode-Review-1 by Steffan Karger</p><pre class=3D"blocks" style=3D"font-famil=
y: monospace,monospace; white-space: pre-wrap;">probe: Add --server-probe t=
o order client remotes by probe<br><br>With --server-probe, a client sends =
a probe request to its UDP remotes<br>before the first connection and reord=
ers the connection list by the<br>replies, so the best server is tried firs=
t=2E Off by default=2E<br><br>The probe phase lives in probe_client=2Ec beh=
ind one call from init=2Ec=2E<br>Each remote is probed at its first resolve=
d address, from one UDP socket<br>per address family with the connection so=
cket&#39;s options (--bind-dev,<br>--mark, socket flags, buffer sizes)=2E E=
ntries that resolve to the same<br>address and port share one probe and its=
 reply=2E<br><br>A reply is accepted only from the probed address and port,=
 and only if<br>it echoes that probe&#39;s request_id, which is random per =
probe=2E The probes<br>set probe_only, as the client never continues a hand=
shake from a reply=2E<br><br>probe_reply_from_packet() goes into ssl_pkt=2E=
c with the other packet<br>framing, and the reply checks into probe_reply_a=
nswers() in probe=2Ec, so<br>both can be unit tested=2E<br><br>--server-pro=
be is rejected with --tls-server=2E Probing is skipped while<br>any UDP rem=
ote uses --tls-auth, --tls-crypt or --tls-crypt-v2, until the<br>probes are=
 wrapped, and with --ip-remote-hint=2E<br><br>One wave carries at most 32 p=
robes, 5 ms apart=2E We wait for the first<br>reply, then listen until 50 m=
s after it, or after the last probe if that<br>was sent later=2E The whole =
run never takes more than half a second=2E On<br>Windows the run asks for a=
 1 ms timer resolution, as the default ~15=2E6 ms<br>tick is coarser than b=
oth intervals; CMake now links winmm for that, as<br>autotools already did=
=2E<br><br>A connection list is probed once, also when no server answered:<=
br>reconnects and SIGUSR1 keep the probed order, a SIGHUP probes the<br>rel=
oaded list again=2E<br><br>Small helpers: openvpn_fd_isset() in fdmisc=2Eh,=
 the counterpart of<br>openvpn_fd_set() without a sign conversion, and prot=
ect_fd_nonlocal() is<br>exported so the probe sockets on Android stay out o=
f the tunnel=2E<br><br>Left for follow-ups: binding the probe sockets like =
a locally bound<br>connection socket (until then probing is skipped if any =
remote binds),<br>round-trip time and the latency margin, control-channel w=
rapping, a<br>second wave for remotes beyond the first, and continuing the =
handshake<br>from the CONTROL_V2 replies without HARD_RESETs=2E<br><br>Chan=
ge-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2<br>Signed-off-by: Lev Stip=
akov &lt;lev@openvpn=2Enet&gt;<br>---<br>M CMakeLists=2Etxt<br>M doc/man-se=
ctions/client-options=2Erst<br>M src/openvpn/Makefile=2Eam<br>M src/openvpn=
/fdmisc=2Eh<br>M src/openvpn/init=2Ec<br>M src/openvpn/options=2Ec<br>M src=
/openvpn/options=2Eh<br>M src/openvpn/probe=2Ec<br>M src/openvpn/probe=2Eh<=
br>A src/openvpn/probe_client=2Ec<br>A src/openvpn/probe_client=2Eh<br>M sr=
c/openvpn/socket=2Ec<br>M src/openvpn/socket=2Eh<br>M src/openvpn/ssl_pkt=
=2Ec<br>M src/openvpn/ssl_pkt=2Eh<br>M tests/unit_tests/openvpn/test_pkt=2E=
c<br>M tests/unit_tests/openvpn/test_probe=2Ec<br>M tests/unit_tests/openvp=
n/test_probe=2Eh<br>18 files changed, 903 insertions(+), 2 deletions(-)<br>=
<br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn=
 refs/changes/47/1747/40</pre><pre style=3D"font-family: monospace,monospac=
e; white-space: pre-wrap;"><span>diff --git a/CMakeLists=2Etxt b/CMakeLists=
=2Etxt</span><br><span>index d9a0369=2E=2Ec72ac6c 100644</span><br><span>--=
- a/CMakeLists=2Etxt</span><br><span>+++ b/CMakeLists=2Etxt</span><br><span=
>@@ -350,7 +350,8 @@</span><br><span>         if (WIN32)</span><br><span>  =
           target_link_libraries(${target} PUBLIC</span><br><span>         =
        ws2_32=2Elib crypt32=2Elib fwpuclnt=2Elib iphlpapi=2Elib</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                wininet=2Elib se=
tupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                wininet=2El=
ib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                winmm=
=2Elib)</span><br><span>         endif ()</span><br><span> </span><br><span=
>     endif ()</span><br><span>@@ -573,6 +574,8 @@</span><br><span>     src=
/openvpn/pool=2Eh</span><br><span>     src/openvpn/probe=2Ec</span><br><spa=
n>     src/openvpn/probe=2Eh</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    src/openvpn/probe_client=2Ec</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    src/openvpn/probe_client=2Eh</span><br><span>    =
 src/openvpn/proto=2Ec</span><br><span>     src/openvpn/proto=2Eh</span><br=
><span>     src/openvpn/proxy=2Ec</span><br><span>diff --git a/doc/man-sect=
ions/client-options=2Erst b/doc/man-sections/client-options=2Erst</span><br=
><span>index 16309f9=2E=2Ebcf834c 100644</span><br><span>--- a/doc/man-sect=
ions/client-options=2Erst</span><br><span>+++ b/doc/man-sections/client-opt=
ions=2Erst</span><br><span>@@ -601,6 +601,36 @@</span><br><span>   seconds =
for a response before trying the next server=2E The default value</span><br=
><span>   is :code:`120`=2E This timeout includes proxy and TCP connect tim=
eouts=2E</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+--server-probe</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  Before the first connection attempt, probe the configured UDP remotes</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+  out-of-band and reo=
rder the connection list based on the replies=2E</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+  A small probe message is sent to the first resolved address of =
each UDP</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  remote, a=
nd each answering server replies with its advertised priority</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+  and weight=2E Servers that answ=
ered are tried before those that did not,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+  grouped by priority (lowest first); within a priori=
ty group, servers are</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  picked by weighted-random selection, as in DNS SRV records=2E All other=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  remotes, includin=
g TCP ones and those behind a SOCKS proxy, follow in</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  their configured order=2E A reply count=
s only if it comes from the address</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+  and port the probe went to=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+  No remote is probed if any UDP remote uses control-channel wrapp=
ing</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  (``--tls-auth`=
`, ``--tls-crypt`` or ``--tls-crypt-v2``), which the probe</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+  does not support yet, or binds a l=
ocal address (``--local``,</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+  ``--lport``, ``--bind``, or by default without ``--client``, ``--p=
ull``</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  or ``--nobin=
d``), nor with ``--ip-remote-hint``=2E</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
  At most 32 addresses are probed; further remotes are not=2E The probes go=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  out 5 ms apart=2E=
 Replies are collected until 50 ms after the first reply,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+  or after the final probe if that wa=
s sent later, so probing usually</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+  delays the first connection attempt by the time needed to re=
solve each</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  remote =
plus a few tens of milliseconds=2E Without any reply, it waits half</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  a second; the probing its=
elf never takes longer=2E Probing runs before the</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+  first connection with a configuration: reco=
nnects and SIGUSR1 restarts</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+  keep the probed order, also when nothing could be probed or no se=
rver</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  answered, and=
 a SIGHUP probes again=2E Ordering by probe</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+  replaces any order that ``--remote-random`` produ=
ced=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan> --static-challenge args</span><br><span>   Enable static challenge/res=
ponse protocol</span><br><span> </span><br><span>diff --git a/src/openvpn/M=
akefile=2Eam b/src/openvpn/Makefile=2Eam</span><br><span>index 4c8edea=2E=
=2E1477e11 100644</span><br><span>--- a/src/openvpn/Makefile=2Eam</span><br=
><span>+++ b/src/openvpn/Makefile=2Eam</span><br><span>@@ -122,6 +122,7 @@<=
/span><br><span> 	plugin=2Ec plugin=2Eh \</span><br><span> 	pool=2Ec pool=
=2Eh \</span><br><span> 	probe=2Ec probe=2Eh \</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+	probe_client=2Ec probe_client=2Eh \</span><br><=
span> 	proto=2Ec proto=2Eh \</span><br><span> 	proxy=2Ec proxy=2Eh \</span>=
<br><span> 	ps=2Ec ps=2Eh \</span><br><span>diff --git a/src/openvpn/fdmisc=
=2Eh b/src/openvpn/fdmisc=2Eh</span><br><span>index 732427b=2E=2Eb5079bc 10=
0644</span><br><span>--- a/src/openvpn/fdmisc=2Eh</span><br><span>+++ b/src=
/openvpn/fdmisc=2Eh</span><br><span>@@ -48,6 +48,18 @@</span><br><span>    =
 FD_SET(fd, setp);</span><br><span> #endif</span><br><span> }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+/* FD_ISSET() for an fd that was added with openvpn_=
fd_set() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static i=
nline bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+openvpn_f=
d_isset(socket_descriptor_t fd, const fd_set *setp)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#ifndef _WIN32</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    return FD_ISSET((unsigned int)fd, setp); /* see openvpn_fd_s=
et() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    return FD_ISSET(fd, se=
tp);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span> #undef FD_SET /* prevent dir=
ect use of FD_SET() */</span><br><span> </span><br><span> #endif        /* =
FD_MISC_H */</span><br><span>diff --git a/src/openvpn/init=2Ec b/src/openvp=
n/init=2Ec</span><br><span>index 49fcaf6=2E=2E18ca9a4 100644</span><br><spa=
n>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec</sp=
an><br><span>@@ -47,6 +47,7 @@</span><br><span> #include &quot;ssl_ncp=2Eh&=
quot;</span><br><span> #include &quot;tls_crypt=2Eh&quot;</span><br><span> =
#include &quot;forward=2Eh&quot;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#include &quot;probe_client=2Eh&quot;</span><br><span> #includ=
e &quot;auth_token=2Eh&quot;</span><br><span> #include &quot;mss=2Eh&quot;<=
/span><br><span> #include &quot;mudp=2Eh&quot;</span><br><span>@@ -4392,6 +=
4393,14 @@</span><br><span>         }</span><br><span>     }</span><br><spa=
n> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Probe con=
figured remotes and reorder them best-first (--server-probe);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+     * no-op otherwise=2E Must ru=
n before next_connection_entry() picks a remote=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    client_probe_and_order_remotes(c);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (IS_SIG(c))</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        goto sig;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span>     /* Resets all values to the ini=
tial values from the config where needed */</span><br><span>     pre_connec=
t_restore(&amp;c-&gt;options, &amp;c-&gt;c2=2Egc);</span><br><span> </span>=
<br><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</s=
pan><br><span>index 48e8333=2E=2E926c168 100644</span><br><span>--- a/src/o=
penvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br>=
<span>@@ -159,6 +159,8 @@</span><br><span>     &quot;                      =
udp6, tcp6-server, tcp6-client\n&quot;</span><br><span>     &quot;--proto-f=
orce p : only consider protocol p in list of connection profiles=2E\n&quot;=
</span><br><span>     &quot;                  p =3D udp or tcp\n&quot;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;--server-probe=
  : For client, probe the UDP remotes before connecting and\n&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;                 =
 try them best-first=2E\n&quot;</span><br><span>     &quot;--connect-retry =
n [m] : For client, number of seconds to wait between\n&quot;</span><br><sp=
an>     &quot;                  connection retries (default=3D%d)=2E On rep=
eated retries\n&quot;</span><br><span>     &quot;                  the wait=
 time is exponentially increased to a maximum of m\n&quot;</span><br><span>=
@@ -1994,6 +1996,11 @@</span><br><span>         msg(M_USAGE, &quot;OpenVPN =
configuration must use either --tls-server or --tls-client&quot;);</span><b=
r><span>     }</span><br><span> </span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (options-&gt;tls_server &amp;&amp; options-&gt;server_p=
robe)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_USAGE, &quot;-=
-server-probe can only be used with --tls-client or --client&quot;);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     if (options-&gt;ss=
l_flags &amp; (SSLF_CLIENT_CERT_NOT_REQUIRED | SSLF_CLIENT_CERT_OPTIONAL))<=
/span><br><span>     {</span><br><span>         msg(M_WARN, &quot;WARNING: =
POTENTIALLY DANGEROUS OPTION &quot;</span><br><span>@@ -4936,6 +4943,11 @@<=
/span><br><span>         VERIFY_PERMISSION(OPT_P_GENERAL);</span><br><span>=
         options-&gt;mtu_test =3D true;</span><br><span>     }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    else if (streq(p[0], &quot;s=
erver-probe&quot;) &amp;&amp; !p[1])</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        VERIFY_PERMISSION(OPT_P_GENERAL);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        options-&gt;server_probe =3D true;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span>     =
else if (streq(p[0], &quot;nice&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</s=
pan><br><span>     {</span><br><span>         VERIFY_PERMISSION(OPT_P_NICE)=
;</span><br><span>diff --git a/src/openvpn/options=2Eh b/src/openvpn/option=
s=2Eh</span><br><span>index 0112c5f=2E=2E466b79b 100644</span><br><span>---=
 a/src/openvpn/options=2Eh</span><br><span>+++ b/src/openvpn/options=2Eh</s=
pan><br><span>@@ -204,6 +204,7 @@</span><br><span>     int len;</span><br><=
span>     int current;</span><br><span>     struct connection_entry **array=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool probed; /=
* --server-probe has seen this list */</span><br><span> };</span><br><span>=
 </span><br><span> struct remote_list</span><br><span>@@ -341,6 +342,8 @@</=
span><br><span> </span><br><span>     bool mtu_test;</span><br><span> </spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool server_probe; /=
* client: probe remotes (--server-probe) and connect best-first */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     bool m=
lock;</span><br><span> </span><br><span>     int keepalive_ping; /* a proxy=
 for ping/ping-restart */</span><br><span>diff --git a/src/openvpn/probe=2E=
c b/src/openvpn/probe=2Ec</span><br><span>index 138853d=2E=2E10d5f5b 100644=
</span><br><span>--- a/src/openvpn/probe=2Ec</span><br><span>+++ b/src/open=
vpn/probe=2Ec</span><br><span>@@ -29,6 +29,7 @@</span><br><span> #include &=
quot;probe=2Eh&quot;</span><br><span> #include &quot;control_msg=2Eh&quot;<=
/span><br><span> #include &quot;integer=2Eh&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#include &quot;socket_util=2Eh&quot;</span><b=
r><span> </span><br><span> bool</span><br><span> probe_request_write(struct=
 buffer *buf, const struct probe_request *r)</span><br><span>@@ -163,6 +164=
,13 @@</span><br><span>     return diff &lt;=3D window_secs;</span><br><spa=
n> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_reply_=
answers(const struct probe_reply *reply, const struct openvpn_sockaddr *fro=
m,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 =
   uint64_t request_id, const struct openvpn_sockaddr *dest)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    return reply-&gt;request_id =3D=3D request_id &a=
mp;&amp; addr_port_match(from, dest);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span> enum probe_verdict</span><br><span> probe_request_check(s=
truct buffer *payload, uint64_t now, uint64_t window_secs,</span><br><span>=
                     struct probe_request *req)</span><br><span>diff --git =
a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>index aa3f4=
34=2E=2Ef4adc49 100644</span><br><span>--- a/src/openvpn/probe=2Eh</span><b=
r><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -188,6 +188,20 @@</s=
pan><br><span>  * budget the server keeps for stale requests=2E */</span><b=
r><span> #define PROBE_TIMESTAMP_WINDOW 60</span><br><span> </span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+struct openvpn_sockaddr;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * Does a reply answer a probe? It must echo the probe&#39;s req=
uest_id and come</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
from the address and port the probe went to=2E</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * @param reply       the received probe reply</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * @param from        where the reply =
came from</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param =
request_id  the probe&#39;s request_id</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * @param dest        where the probe went</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+bool probe_reply_answers(const struct probe_reply=
 *reply, const struct openvpn_sockaddr *from,</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                         uint64_t request_id, con=
st struct openvpn_sockaddr *dest);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span> /** what probe_request_check() made of a r=
eceived message */</span><br><span> enum probe_verdict</span><br><span> {</=
span><br><span>diff --git a/src/openvpn/probe_client=2Ec b/src/openvpn/prob=
e_client=2Ec</span><br><span>new file mode 100644</span><br><span>index 000=
0000=2E=2Ecf1fbc4</span><br><span>--- /dev/null</span><br><span>+++ b/src/o=
penvpn/probe_client=2Ec</span><br><span>@@ -0,0 +1,623 @@</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *  OpenVPN -- An application to securely tunnel IP ne=
tworks</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *           =
  over a single TCP/UDP port, with support for SSL/TLS-based</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *             session authenticat=
ion and key exchange,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ *             packet encryption, packet authentication, and</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *             packet compressio=
n=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *  Copyright (C) 2002-2026 Open=
VPN Inc &lt;sales@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*  This program is free software; you can redistribute it and/or modify</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  it under the terms =
of the GNU General Public License version 2</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *  as published by the Free Software Foundation=2E=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ *  This program is distributed in t=
he hope that it will be useful,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *  but WITHOUT ANY WARRANTY; without even the implied warranty=
 of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  MERCHANTABIL=
ITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *  GNU General Public License for more d=
etails=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ *  You should have receive=
d a copy of the GNU General Public License along</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ *  with this program; if not, see &lt;https:/=
/www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;confi=
g=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#include &quot;syshead=2Eh&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#include &lt;timeapi=2Eh&gt; /* timeBeginPeriod() */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#include &quot;probe_client=2Eh&quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#include &quot;openvpn=2Eh&quot;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;ssl_pkt=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#include &quot;session_id=2Eh&quot;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#include &quot;socket=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &quot;socket_util=2Eh&quot;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;resolve=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;otime=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#include &quot;fdmisc=2Eh&quot;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+#include &quot;crypto=2Eh&quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#include &quot;error=2Eh&quot;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#include &quot;memdbg=2Eh&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+/* Ceiling on the whole probe phase, however the cut-off below f=
alls=2E It is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * als=
o how long we wait when no remote answers=2E */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#define PROBE_WINDOW_MS 500</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* Gap between two consecutive probe transmissions=2E Prob=
es go out spread rather</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * than back to back, so a long remote list does not arrive at the firs=
t hop as</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * one burs=
t=2E The gap is not idle: replies are collected during it=2E */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_SPACING_MS 5</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* How long we keep listening after the f=
irst reply, or after the final probe</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * sent if that came later=2E Until the first reply we wai=
t for one, up to the</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * window; after it the other remotes get this long to be comparable=2E */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_CUTOF=
F_MS 50</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+/* Most probes sent in one wave=
=2E Remotes beyond it are not probed and keep</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * their configured order behind the ones that an=
swered=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define=
 PROBE_WAVE_MAX 32</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* One probe socket =
per address family in use=2E */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#define PROBE_AF_V4    0</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#define PROBE_AF_V6    1</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#define PROBE_AF_COUNT 2</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+/* [opcode | key_id] [client session id] [probe request TLV] */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_PACKET_LE=
N (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+/* One probe, to an address and port=2E Connection =
entries that resolve to the</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * same address and port share it=2E */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+struct probe</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct openvpn_sockaddr dest;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    socklen_t destlen;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    bool sent;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    bool answered;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    uint64_t request_id; /* random, so a reply cannot be forg=
ed without having</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                        * seen the probe */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    struct probe_reply reply;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
ruct probe_run</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    socket_descriptor_t=
 sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe *probes;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int n_probes;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int pending; /* p=
robes sent and not answered yet */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct session_id client_sid;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct probe_request req;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    uint8_t packet[PROBE_PACKET_LEN]=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct timeval=
 last_send;   /* when the most recent probe went out */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct timeval first_reply; /* arri=
val of the first reply */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    bool got_reply;             /* first_reply is set */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    struct timeval window_end;  =
/* ceiling for the whole run */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Windows waits in ~15=
=2E6 ms ticks by default, coarser than the 5 ms spacing</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * and the 50 ms cut-off (32 gaps would=
 take the whole window), so ask for 1 ms</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * during the run=2E Returns whether it</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * was raised, for probe_timer_res=
olution_end()=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
static bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_ti=
mer_resolution_begin(void)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN=
32</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return timeBe=
ginPeriod(1) =3D=3D TIMERR_NOERROR;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+probe_timer_resolution_end(bool raised)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#ifdef _WIN32</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (raised)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   timeEndPeriod(1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    (void)raised;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
dest =3D base + ms */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_=
tv_add_ms(struct timeval *dest, const struct timeval *base, long ms)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    dest-&gt;tv_sec =3D base-&gt;tv_sec + ms=
 / 1000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    dest-&g=
t;tv_usec =3D base-&gt;tv_usec + (ms % 1000) * 1000;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (dest-&gt;tv_usec &gt;=3D 1000000)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        dest-&gt;tv_sec +=3D 1;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        dest-&gt;tv_u=
sec -=3D 1000000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* Is a strictly before b? */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+probe_tv_before(const struct timeval *a, const st=
ruct timeval *b)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return (a-&gt;tv_=
sec !=3D b-&gt;tv_sec) ? (a-&gt;tv_sec &lt; b-&gt;tv_sec) : (a-&gt;tv_usec =
&lt; b-&gt;tv_usec);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/* af is an int so callers can pass =
addrinfo::ai_family without a narrowing</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * conversion=2E */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+static int</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+probe_af_index(int af)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
/* Can this entry be probed? Only a direct UDP remote can answer=2E CE_DISA=
BLED</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * entries are =
skipped by next_connection_entry(), so probing them would rank a</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * remote we are never going t=
o use=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static b=
ool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_eligible(c=
onst struct connection_entry *ce)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
return ce-&gt;remote &amp;&amp; proto_is_udp(ce-&gt;proto) &amp;&amp; !ce-&=
gt;socks_proxy_server</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+           &amp;&amp; !(ce-&gt;flags &amp; CE_DISABLED);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+/* Send probe p, under a fresh random request_id=2E The packet is the</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * plaintext</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *   [opcode | key_id=3D0] [cl=
ient session id] [probe request TLV]</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * that tls_wrap_control_v2_standalone() builds on the ser=
ver, minus the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * co=
ntrol-channel wrapping, which is a follow-up=2E */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+probe_send(struct probe_run *run, struct probe *p)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    const socket_descriptor_t sd =3D ru=
n-&gt;sd[probe_af_index(p-&gt;dest=2Eaddr=2Esa=2Esa_family)];</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    if (sd =3D=3D SOCKET_UNDEFINE=
D)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        return false; /* family=
 not probed, see probe_sockets_open() */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct b=
uffer probe;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf=
_set_write(&amp;probe, run-&gt;packet, sizeof(run-&gt;packet));</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (!rand_bytes((uint8_t *)=
&amp;p-&gt;request_id, sizeof(p-&gt;request_id)))</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: no randomness availa=
ble for a probe&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        return false;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    run-=
&gt;req=2Erequest_id =3D p-&gt;request_id;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    if (!buf_write_u8(&amp;probe, (uint8_t)(P_CONTRO=
L_V2 &lt;&lt; P_OPCODE_SHIFT))</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        || !session_id_write(&amp;run-&gt;client_sid, &amp;probe=
) || !probe_request_write(&amp;probe, &amp;run-&gt;req))</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: could not bui=
ld a probe&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(BL=
EN(&amp;probe) =3D=3D (int)PROBE_PACKET_LEN);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    if (sendto(sd, (const char *)BPTR(&amp;probe), PROBE_PACKET_LEN,=
 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               (=
const struct sockaddr *)&amp;p-&gt;dest, p-&gt;destlen)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        &lt; 0)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        msg(D_LOW | M_ERRNO, &quot;server-probe: probe =
send failed&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    openvpn_=
gettimeofday(&amp;run-&gt;last_send, NULL);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    p-&gt;sent =3D true;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    run-&gt;pending++;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return true;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Ret=
urn the index of the probe to addr, adding one if there is none yet, or</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * -1 if the wave is fu=
ll=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_add(struct pro=
be_run *run, const struct sockaddr *addr, socklen_t addrlen)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    struct openvpn_sockaddr dest;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    CLEAR(dest);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    memcpy(&amp;dest, addr, (size_t)addrl=
en);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int k =
=3D 0; k &lt; run-&gt;n_probes; k++)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        if (addr_port_match(&amp;run-&gt;probes[k]=2Edest, &amp;dest))</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            return k;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    if (run-&gt;n_probes =3D=3D PROBE_WAVE_MAX)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        return -1;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    run-&gt;probes[run-&gt;n_probes] =3D (struct probe=
){ =2Edest =3D dest, =2Edestlen =3D addrlen };</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    return run-&gt;n_probes++;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/* Open a probe socket for each address family in use, with the socket opt=
ions</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * of the conne=
ction socket=2E Returns the number of sockets opened=2E */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+probe_sockets_open(struct probe_run *run, con=
st bool need[PROBE_AF_COUNT], const struct options *o)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    static const int families[PROBE_AF_COUNT] =3D { AF_INE=
T, AF_INET6 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    c=
onst struct socket_buffer_size sbs =3D { =2Ercvbuf =3D o-&gt;rcvbuf, =2Esnd=
buf =3D o-&gt;sndbuf };</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    int opened =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int =
i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        if (!need[i])</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        run-&=
gt;sd[i] =3D create_socket_udp_configured((sa_family_t)families[i], o-&gt;s=
ockflags, &amp;sbs,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                                                  o-&gt;mark, o-&gt;bind_de=
v, NULL, false, true);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        if (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: no usabl=
e %s socket, not probing %s remotes&quot;,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                addr_family_name(families[i]), addr_=
family_name(families[i]));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            continue;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       /* select() can report a datagram that is then dropped, e=2Eg=2E for=
 a bad</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * ch=
ecksum, so a blocking recvfrom() could wait past the deadline=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        set_nonblock(run-&g=
t;sd[i]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TAR=
GET_ANDROID</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
/* Keep the probes out of the tunnel=2E Done before the wave is timed,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+         * as the call w=
aits for the GUI=2E A local peer is not protected, so</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+         * pass a non-local one=2E */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        for (int k =3D =
0; k &lt; run-&gt;n_probes; k++)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            const struct sockaddr *sa =3D &amp;run-&gt;probes[k]=2Edest=
=2Eaddr=2Esa;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      if (probe_af_index(sa-&gt;sa_family) =3D=3D i &amp;&amp; !addr_local(=
sa))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                prote=
ct_fd_nonlocal(run-&gt;sd[i], sa);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                break;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ope=
ned++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    return opened;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+probe_sockets_close(struct probe_run *run)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            openvpn_close_socket(=
run-&gt;sd[i]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        run-&gt;sd[i] =3D SOCKET_UNDEFINED;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/* Record a received datagram if it a=
nswers one of our probes, from the address</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * and port that probe went to=2E */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_handle_reply(struct probe_run *run,=
 const uint8_t *data, int len,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                   const struct openvpn_sockaddr *from)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct buffer buf;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    buf_set_read(&amp;buf, data, (size_t)=
len);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct pro=
be_reply reply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if (!probe_reply_from_packet(&amp;buf, &amp;reply))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int k =
=3D 0; k &lt; run-&gt;n_probes; k++)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        struct probe *p =3D &amp;run-&gt;probes[k];</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        if (p-&gt;sent &amp;&amp; !p-&gt=
;answered &amp;&amp; probe_reply_answers(&amp;reply, from, p-&gt;request_id=
, &amp;p-&gt;dest))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  p-&gt;answered =3D true;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            p-&gt;reply =3D reply;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            run-&gt;pending--;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            if (!run-&gt;got_reply)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                openvpn_gettime=
ofday(&amp;run-&gt;first_reply, NULL);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                run-&gt;got_reply =3D true;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            return;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Receive replies until=
 deadline=2E With final, also return once no probe is</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * pending, or once the first reply arriv=
es, as it moves the cut-off=2E */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+probe_receive_until(struct probe_run *run, const struct timeval *dead=
line, bool final)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const bool had_r=
eply =3D run-&gt;got_reply;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    while (!final || (run-&gt;pending &gt; 0 &amp;&amp; run-&gt;got=
_reply =3D=3D had_reply))</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
struct timeval tnow, timeout;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        openvpn_gettimeofday(&amp;tnow, NULL);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (!probe_tv_before(&amp;tnow=
, deadline))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            retur=
n;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        tv_delta(&amp;timeo=
ut, &amp;tnow, deadline);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        fd_se=
t readfds;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        F=
D_ZERO(&amp;readfds);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        socket_descriptor_t maxsd =3D 0;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            if (run-&gt;sd[i=
] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
               openvpn_fd_set(run-&gt;sd[i], &amp;readfds);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                if (run-&gt;sd[i] &=
gt; maxsd)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
       {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
         maxsd =3D run-&gt;sd[i];</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    const int ready =3D openvpn_select(maxsd + 1, &amp;readfds, NULL, NULL,=
 &amp;timeout);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    if (ready &lt; 0 &amp;&amp; openvpn_errno() =3D=3D EINTR)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            continue; /* a signal we do n=
ot act on, e=2Eg=2E SIGUSR2 */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (ready &lt;=3D 0)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            return; /* deadline reached, or error */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            if (run-&gt;sd[i] =3D=3D SOCKET_UN=
DEFINED || !openvpn_fd_isset(run-&gt;sd[i], &amp;readfds))</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                continue;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            /* A reply may carry TLVs we =
do not know yet and must skip, so take</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+             * up to a control channel packet=2E One byt=
e more tells a longer,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+             * truncated datagram apart, which we cannot read and drop=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            u=
int8_t data[TLS_CHANNEL_BUF_SIZE + 1];</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            struct openvpn_sockaddr from;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            CLEAR(from);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            socklen_t fromlen=
 =3D sizeof(from);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           int len =3D (int)recvfrom(run-&gt;sd[i], (char *)data, (int)size=
of(data), 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
                             (struct sockaddr *)&amp;from, &amp;fromlen);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (len &=
gt; 0 &amp;&amp; len &lt;=3D TLS_CHANNEL_BUF_SIZE)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                probe_handle_reply(run, data, len,=
 &amp;from);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/* Send one wave of probes PROBE_SPACING_MS apart, collecting replies in t=
he</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * gaps=2E Then w=
ait for the first reply, up to the window, and listen on until</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * PROBE_CUTOFF_MS after it, or =
after the final probe if that came later=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+probe_wave(struct probe_run *run, const struct signal_in=
fo *sig)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    for (int k =3D 0; k &lt; =
run-&gt;n_probes &amp;&amp; !sig-&gt;signal_received; k++)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        if (!probe_send(run, &amp;run-&gt;probes[k=
]))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            continue;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        struct timeval gap_end;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        probe_tv_add_ms(&amp;gap_end, &am=
p;run-&gt;last_send, PROBE_SPACING_MS);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        if (probe_tv_before(&amp;run-&gt;window_end, &a=
mp;gap_end))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            gap_e=
nd =3D run-&gt;window_end;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     probe_receive_until(run, &amp;gap_end, false);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    /* Before a reply the deadline is the window&#39;s end; the first repl=
y</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * shortens it=
, so compute it again then=2E */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    while (run-&gt;pending &gt; 0 &amp;&amp; !sig-&gt;signal_r=
eceived)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct timeval de=
adline =3D run-&gt;window_end;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        if (run-&gt;got_reply)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            const struct timeval *anchor =3D &amp;run-&gt;last_=
send;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if=
 (probe_tv_before(anchor, &amp;run-&gt;first_reply))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                anchor =3D &amp;run-&gt;first_r=
eply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            probe_tv=
_add_ms(&amp;deadline, anchor, PROBE_CUTOFF_MS);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            if (probe_tv_before(&amp;run-&gt;w=
indow_end, &amp;deadline))</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                deadline =3D run-&gt;window_end;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        const bool had_reply =3D run-&gt;got_reply;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        probe_receive_until(r=
un, &amp;deadline, true);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        if (run-&gt;got_reply =3D=3D had_reply)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            break;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+/* Permute the connection list so entr=
ies appear in ranked order=2E */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+probe_apply_order(struct connection_list *l, const struct probe_result=
 *ranked,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
        struct gc_arena *gc)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t connection_entry **reordered =3D gc_malloc(sizeof(*reordered) * (size_t)l=
-&gt;len, false, gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        reordered[i] =3D l-&gt;array[ranked[i]=2Eindex];</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    memcpy(l-&gt;array, reordered, size=
of(*l-&gt;array) * (size_t)l-&gt;len);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+client_probe_and_order_remotes(st=
ruct context *c)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Probe once per=
 connection list, before its first connection attempt:</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     * reconnects keep the probed order,=
 a reloaded config is probed again=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+     * With --ip-remote-hint every entry connects to the =
same address=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct connection_list *l =3D c-&gt;options=2Econnection_list;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    if (!c-&gt;options=2Eserv=
er_probe || !l || l-&gt;probed || l-&gt;len &lt;=3D 1 || c-&gt;options=2Eip=
_remote_hint)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    /* The probe sockets are not bound to a local address=
 yet, so a remote whose</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+     * connection socket is would be probed from a different source=2E =
The probes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * ar=
e not wrapped yet either, and must not go out in plaintext where the</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+     * connection is wrapp=
ed=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (in=
t i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        const struct connection_entry *ce =3D l-&gt;array[i];</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        if (!probe_eligible(ce))<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            continue;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (ce-&gt;bind_local)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            l-&gt;probed =3D true;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(M_INFO=
, &quot;server-probe: %s:%s binds a local address (--local, --lport, --bind=
,&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
            &quot; or no --client/--pull/--nobind); not probing, using conf=
igured order&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            return;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        if (ce-&gt;tls_auth_file || ce-&gt;tls_cryp=
t_file || ce-&gt;tls_crypt_v2_file)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            l-&gt;probed =3D true;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            msg(M_INFO, &quot;server-probe: %s:%s uses=
 --tls-auth, --tls-crypt or --tls-crypt-v2;&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                        &quot; not probing, u=
sing configured order&quot;,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                ce-&gt;remote, ce-&gt;remote_port);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            return;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct probe_run run =3D { =2Esd =3D { SOCKET_UNDEFINED,=
 SOCKET_UNDEFINED } };</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes) * (size_t)l-&gt;len=
, true, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  int *probe_of =3D gc_malloc(sizeof(*probe_of) * (size_t)l-&gt;len, false,=
 &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t probe_result *results =3D gc_malloc(sizeof(*results) * (size_t)l-&gt;len,=
 true, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Resolve every r=
emote first, so only the address families in use get a</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     * probe socket=2E ce-&gt;af honours=
 a udp4/udp6 remote, as the connection does=2E */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    bool need_af[PROBE_AF_COUNT] =3D { false,=
 false };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int be=
yond =3D 0; /* entries not probed, as the wave is full */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;le=
n; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        results[i]=2Eindex=
 =3D i;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        prob=
e_of[i] =3D -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        const struct co=
nnection_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        if (!probe_eligible(ce) || c-&gt;sig-&gt;signal_=
received)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            continue=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        /* with --preresolve=
 the address is already in the cache */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        const unsigned int flags =3D GETADDR_RESOLVE | =
GETADDR_TRY_ONCE | GETADDR_DATAGRAM;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        struct addrinfo *ai =3D NULL;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        const bool cached =3D get_cached=
_dns_entry(c-&gt;c1=2Edns_cache, ce-&gt;remote, ce-&gt;remote_port,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                           =
                      ce-&gt;af, flags, &amp;ai)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                            =3D=3D 0;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        if (!cached</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            &amp;&amp; (open=
vpn_getaddrinfo(flags, ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, ce-=
&gt;af, &amp;ai) !=3D 0</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                || !ai))</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           msg(M_INFO, &quot;server-probe: %s:%s: could not resolve&quot;, =
ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            continue;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        /* the first address, as getaddrinfo() ordered them */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ai-&gt;ai_fa=
mily =3D=3D AF_INET || ai-&gt;ai_family =3D=3D AF_INET6)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            probe_of[i] =3D probe_add(&amp;run, =
ai-&gt;ai_addr, (socklen_t)ai-&gt;ai_addrlen);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            need_af[probe_af_index(ai-&gt;ai_fam=
ily)] |=3D probe_of[i] &gt;=3D 0;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            beyond +=3D probe_of[i] &lt; 0;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        if (!cached)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            freeaddrinfo(ai);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* All pro=
bes carry the same session id and timestamp, taken after</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+     * resolution so a slow resolver c=
annot make it stale; only the request_id</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+     * differs=2E We never continue a handshake from a=
 reply, so ask for a probe</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+     * only: the server then answers connect_lifetime 0, and it does=
 not mean</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * the=
 connection is refused=2E */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    update_time();</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    session_id_random(&amp;run=2Eclient_sid);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    run=2Ereq =3D (struct probe_request){=
 =2Etimestamp =3D (uint64_t)now,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                                      =2Eflags =3D PROBE_REQUE=
ST_FLAG_PROBE_ONLY };</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (c-&gt;sig=
-&gt;signal_received)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        gc_f=
ree(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  return; /* probe again after the restart */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (probe_sockets_open(&amp;run, need_af, &amp;c-&gt;option=
s) =3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        l-&gt;probed =
=3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ms=
g(D_LOW, &quot;server-probe: nothing to probe; using configured order&quot;=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&=
amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ret=
urn;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    struct timeval start;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    openvpn_gettimeofday(&amp;start, NULL=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_tv_add_=
ms(&amp;run=2Ewindow_end, &amp;start, PROBE_WINDOW_MS);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    const bool timer_raised =3D probe_timer_resolution_beg=
in();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_wave=
(&amp;run, c-&gt;sig);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    probe_timer_resolution_end(timer_raised);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    probe_sockets_close(&amp;run);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (c-&gt;sig-&gt;signal_re=
ceived)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp;gc);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return; /* p=
robe again after the restart */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  l-&gt;probed =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Credit =
each entry with its probe&#39;s outcome and log it, while results[i]</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+     * still maps to array=
[i]=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int pr=
obed =3D 0, responded =3D 0, unprobed =3D 0;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        const struct connection_entry *=
ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        const struct probe *p =3D (probe_of[i] &gt;=3D 0) ? &amp;run=2Ep=
robes[probe_of[i]] : NULL;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (!p)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!p-=
&gt;sent)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            unprobed=
++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            cont=
inue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        probed++;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        if (p-&gt;answered=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            results[i]=2Eres=
ponded =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         results[i]=2Ereply =3D p-&gt;reply;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            responded++;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: %s=
:%s answered (priority %d, weight %d)&quot;, ce-&gt;remote,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;remote_port,=
 p-&gt;reply=2Epriority, p-&gt;reply=2Eweight);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        else</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            msg(D_LOW, &quot;server-probe: %s:%s did not answer&quot;, ce-=
&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (unp=
robed || beyond)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW=
, &quot;server-probe: %d remote(s) not probed (no usable socket, or beyond =
%d probes)&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          unprobed + beyond, PROBE_WAVE_MAX);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* =
Rank best-first and reorder the connection list accordingly=2E Without a</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+     * round-trip time=
 every responder is a candidate, so the margin is moot=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(results, l-=
&gt;len, -1, get_random);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    probe_apply_order(l, results, &amp;gc);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    msg(M_INFO, &quot;server-probe: %d of %d probed remote(s) an=
swered; %s&quot;, responded, probed,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        responded ? &quot;connecting best-first&quot; : &q=
uot;keeping the configured order&quot;);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe:   =
%d=2E %s:%s&quot;, i + 1, l-&gt;array[i]-&gt;remote,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            l-&gt;array[i]-&gt;remote_por=
t);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/src/openvpn/prob=
e_client=2Eh b/src/openvpn/probe_client=2Eh</span><br><span>new file mode 1=
00644</span><br><span>index 0000000=2E=2Ec2c40f6</span><br><span>--- /dev/n=
ull</span><br><span>+++ b/src/openvpn/probe_client=2Eh</span><br><span>@@ -=
0,0 +1,44 @@</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN -- An applic=
ation to securely tunnel IP networks</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *             over a single TCP/UDP port, with support fo=
r SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  =
           session authentication and key exchange,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *             packet encryption, packet =
authentication, and</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *             packet compression=2E</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *  Copyright (C) 2002-2026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *  This program is free software; you can r=
edistribute it and/or modify</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *  it under the terms of the GNU General Public License version 2=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as published by=
 the Free Software Foundation=2E</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  =
This program is distributed in the hope that it will be useful,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; w=
ithout even the implied warranty of</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E =
 See the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  GNU Gen=
eral Public License for more details=2E</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *  You should have received a copy of the GNU General Public License al=
ong</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with this pr=
ogram; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @fil=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Client-side ser=
ver-probe phase: before connecting, optionally probe the</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * configured UDP remotes with a P_CON=
TROL_V2 probe request and order them</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * best-first, so the connection loop tries the most suita=
ble server first=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#ifndef PROBE_CLIENT_H</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_CLIENT_H</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+struct context;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Probe the=
 configured UDP remotes and reorder the connection list best-first=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * Does nothing unless --server-probe is =
enabled=2E On any failure (or if no</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ * server answers), the configured remote order is left unc=
hanged and the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * no=
rmal connection sequence proceeds=2E</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+void client_probe_and_order_remotes(struct context *c);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#endif /* PROBE_CLIENT_H */</span><br><span>diff --git a/=
src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</span><br><span>index 27b42=
36=2E=2Ee9f129f 100644</span><br><span>--- a/src/openvpn/socket=2Ec</span><=
br><span>+++ b/src/openvpn/socket=2Ec</span><br><span>@@ -374,7 +374,7 @@</=
span><br><span> }</span><br><span> </span><br><span> #ifdef TARGET_ANDROID<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-static void</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span> protect_=
fd_nonlocal(int fd, const struct sockaddr *addr)</span><br><span> {</span><=
br><span>     if (!management)</span><br><span>diff --git a/src/openvpn/soc=
ket=2Eh b/src/openvpn/socket=2Eh</span><br><span>index cc9519b=2E=2E75f8191=
 100644</span><br><span>--- a/src/openvpn/socket=2Eh</span><br><span>+++ b/=
src/openvpn/socket=2Eh</span><br><span>@@ -373,6 +373,12 @@</span><br><span=
> void sd_close(socket_descriptor_t *sd);</span><br><span> #endif</span><br=
><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARG=
ET_ANDROID</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Hand f=
d to the VPNService API to keep it out of the tunnel; a no-op for a</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * local addr=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+void protect_fd_nonlocal(in=
t fd, const struct sockaddr *addr);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span> void bad_address_length(int actual, int expected);</sp=
an><br><span> </span><br><span> /* IPV4_INVALID_ADDR: returned by link_sock=
et_current_remote()</span><br><span>diff --git a/src/openvpn/ssl_pkt=2Ec b/=
src/openvpn/ssl_pkt=2Ec</span><br><span>index 80e365e=2E=2E1c29849 100644</=
span><br><span>--- a/src/openvpn/ssl_pkt=2Ec</span><br><span>+++ b/src/open=
vpn/ssl_pkt=2Ec</span><br><span>@@ -34,6 +34,7 @@</span><br><span> #include=
 &quot;siphash=2Eh&quot;</span><br><span> #include &quot;tls_crypt=2Eh&quot=
;</span><br><span> #include &quot;control_msg=2Eh&quot;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe=2Eh&quot;</span><b=
r><span> </span><br><span> /*</span><br><span>  * Dependent on hmac size, o=
pcode size, and session_id size=2E</span><br><span>@@ -478,6 +479,14 @@</sp=
an><br><span>     return buf;</span><br><span> }</span><br><span> </span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_reply_from_packet(struct buffer *pa=
cket, struct probe_reply *reply)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /=
* [opcode | key_id] [server session id] [TLVs] */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    return BLEN(packet) &gt;=3D 1 + (int)SID_=
SIZE &amp;&amp; (*BPTR(packet) &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           &amp;&am=
p; buf_advance(packet, 1 + SID_SIZE) &amp;&amp; probe_reply_find(packet, re=
ply);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> struct session=
_id</span><br><span> calculate_session_id_hmac(struct session_id client_sid=
, const struct openvpn_sockaddr *from,</span><br><span>                    =
       const uint8_t *key, int handwindow, int offset)</span><br><span>diff=
 --git a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh</span><br><span>=
index d5973691=2E=2E6965def 100644</span><br><span>--- a/src/openvpn/ssl_pk=
t=2Eh</span><br><span>+++ b/src/openvpn/ssl_pkt=2Eh</span><br><span>@@ -277=
,6 +277,19 @@</span><br><span>                                             =
 const struct session_id *own_sid,</span><br><span>                        =
                      const struct buffer *payload);</span><br><span> </spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+struct probe_reply;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * Read the probe reply from a received datagram: a P_CON=
TROL_V2 packet holding</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * one=2E Which probe it answers, by request_id and source address and p=
ort, is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * for the c=
aller to check=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param packet   =
the datagram; consumed as it is read</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * @param reply    filled with the probe reply on success<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return true if t=
he datagram is a well-formed probe reply</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+bool probe_reply_from_packet(struct buffer *packet, struct probe_reply=
 *reply);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span> </span><br><span> /**</span><br><span>  * Extracts a control channe=
l message from buf and adjusts the size of</span><br><span>diff --git a/tes=
ts/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec<=
/span><br><span>index 2d95065=2E=2Ebda992a 100644</span><br><span>--- a/tes=
ts/unit_tests/openvpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit_tests/o=
penvpn/test_pkt=2Ec</span><br><span>@@ -898,6 +898,51 @@</span><br><span>  =
   free_tas(&amp;tas_server);</span><br><span> }</span><br><span> </span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+/* A reply packet as a serve=
r sends it: [opcode | key_id] [session id] [reply TLV]=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+static struct buffer</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+reply_packet(uint8_t opcode, uint=
64_t request_id, struct gc_arena *gc)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct buffer buf =3D alloc_buf_gc(128, gc);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    const struct session_id sid =3D { { 1, 2, =
3, 4, 5, 6, 7, 8 } };</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    const struct probe_reply reply =3D { =2Erequest_id =3D request_id, =
=2Epriority =3D 3 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_true(buf_write_u8(&amp;buf, (uint8_t)(opcode &lt;&lt; P_OPCODE_=
SHIFT)));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_true(session_id_write(&amp;sid, &amp;buf));</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_true(probe_reply_write(&amp;buf, &amp;r=
eply));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return b=
uf;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* A reply packet is read with its request_id and val=
ues=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static voi=
d</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_f=
rom_packet(void **ut_state)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct probe_reply out =3D { 0 };</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct buffer buf =3D reply_packet(P_CONTROL_V2, 1003, &amp;gc);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(prob=
e_reply_from_packet(&amp;buf, &amp;out));</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_true(out=2Erequest_id =3D=3D 1003);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(out=
=2Epriority, 3);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+/* Another opcode, or a packet too short for a session id=
, is no probe reply=2E */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+te=
st_probe_reply_from_packet_rejects(void **ut_state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe_reply out =3D { 0 };</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D reply_packet(P_=
CONTROL_V1, 1000, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_false(probe_reply_from_packet(&amp;buf, &amp;out));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    buf =3D reply_packet(P_CONTROL_V2, 10=
00, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bu=
f=2Elen =3D (int)SID_SIZE; /* opcode and all but one session id byte */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_=
reply_from_packet(&amp;buf, &amp;out));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n> static void</span><br><span> test_extract_control_message(void **ut_stat=
e)</span><br><span> {</span><br><span>@@ -953,6 +998,8 @@</span><br><span> =
        cmocka_unit_test(test_control_v2_standalone_plain),</span><br><span=
>         cmocka_unit_test(test_control_v2_standalone_tls_auth),</span><br>=
<span>         cmocka_unit_test(test_control_v2_standalone_tls_crypt),</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test=
(test_probe_reply_from_packet),</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        cmocka_unit_test(test_probe_reply_from_packet_rejects),=
</span><br><span>         cmocka_unit_test(test_extract_control_message),</=
span><br><span>         cmocka_unit_test(test_tlv_write_u16_wire_format),</=
span><br><span>         cmocka_unit_test(test_tlv_header_roundtrip),</span>=
<br><span>@@ -987,6 +1034,8 @@</span><br><span>         cmocka_unit_test(te=
st_probe_reply_find_rejects_unknown_mandatory),</span><br><span>         cm=
ocka_unit_test(test_probe_reply_find_missing),</span><br><span>         cmo=
cka_unit_test(test_probe_reply_find_request_tlv),</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_reply_ans=
wers),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmock=
a_unit_test(test_probe_reply_answers_v6),</span><br><span>         cmocka_u=
nit_test(test_rank_responder_before_nonresponder),</span><br><span>        =
 cmocka_unit_test(test_rank_by_priority),</span><br><span>         cmocka_u=
nit_test(test_rank_candidate_band),</span><br><span>diff --git a/tests/unit=
_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec</sp=
an><br><span>index 594132a=2E=2Ee0429f4 100644</span><br><span>--- a/tests/=
unit_tests/openvpn/test_probe=2Ec</span><br><span>+++ b/tests/unit_tests/op=
envpn/test_probe=2Ec</span><br><span>@@ -32,6 +32,7 @@</span><br><span> #in=
clude &lt;cmocka=2Eh&gt;</span><br><span> </span><br><span> #include &quot;=
control_msg=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#include &quot;socket_util=2Eh&quot;</span><br><span> #include &quot;prob=
e=2Eh&quot;</span><br><span> #include &quot;test_common=2Eh&quot;</span><br=
><span> #include &quot;test_probe=2Eh&quot;</span><br><span>@@ -719,6 +720,=
66 @@</span><br><span>     assert_int_equal(r[2]=2Eindex, 1);</span><br><sp=
an> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+static struct openvpn_sockaddr</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+sockaddr_v4(const char *ip, uint16_t port)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct openvpn_sockaddr a;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    CLEAR(a);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    a=2Eaddr=2Ein4=2Esin_family =3D AF_INET;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=2Eaddr=2Ein4=2Esin_=
port =3D htons(port);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_int_equal(inet_pton(AF_INET, ip, &amp;a=2Eaddr=2Ein4=2Esin_add=
r), 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return a=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+static struct openvpn_sockaddr</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+sockaddr_v6(const char *ip, uint16_t port)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct openvpn_sockaddr a;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(a);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    a=2Eaddr=2Ein6=2Esin6_family =
=3D AF_INET6;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
=2Eaddr=2Ein6=2Esin6_port =3D htons(port);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_int_equal(inet_pton(AF_INET6, ip, &amp;a=
=2Eaddr=2Ein6=2Esin6_addr), 1);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    return a;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+/* A reply counts only with the=
 probe&#39;s request_id, from the address and port</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * the probe went to=2E */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+test_probe_reply_answers(void **state)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    const struct probe_reply reply =3D { =2Erequest=
_id =3D 0x1122334455667788 };</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    const struct openvpn_sockaddr dest =3D sockaddr_v4(&quot;192=
=2E0=2E2=2E1&quot;, 1194);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct o=
penvpn_sockaddr from =3D dest;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_true(probe_reply_answers(&amp;reply, &amp;from, 0x112=
2334455667788, &amp;dest));</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_false(probe_reply_answers(&amp;reply, &amp;from, 0x11223=
34455667789, &amp;dest));</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    from =3D =
sockaddr_v4(&quot;192=2E0=2E2=2E1&quot;, 1195);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_false(probe_reply_answers(&amp;reply=
, &amp;from, 0x1122334455667788, &amp;dest));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    from =3D sockaddr_v4(&quot;192=2E0=2E2=2E2&quot;, 1194);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_repl=
y_answers(&amp;reply, &amp;from, 0x1122334455667788, &amp;dest));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    from =3D sockaddr_v6(&quot;::ffff:192=2E0=2E=
2=2E1&quot;, 1194);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_false(probe_reply_answers(&amp;reply, &amp;from, 0x1122334455667=
788, &amp;dest));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+test_probe_reply_answers_v6(void **state)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    const struct probe_reply reply =3D { =2Ereques=
t_id =3D 42 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    c=
onst struct openvpn_sockaddr dest =3D sockaddr_v6(&quot;2001:db8::1&quot;, =
1194);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    struct openvpn_sockaddr from=
 =3D sockaddr_v6(&quot;2001:db8::1&quot;, 1194);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_true(probe_reply_answers(&amp;reply=
, &amp;from, 42, &amp;dest));</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    from =
=3D sockaddr_v6(&quot;2001:db8::2&quot;, 1194);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_false(probe_reply_answers(&amp;reply=
, &amp;from, 42, &amp;dest));</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    from =
=3D sockaddr_v6(&quot;2001:db8::1&quot;, 1195);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_false(probe_reply_answers(&amp;reply=
, &amp;from, 42, &amp;dest));</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span> /* Responders rank ahead of non-responders regardless of index or=
der=2E */</span><br><span> void</span><br><span> test_rank_responder_before=
_nonresponder(void **state)</span><br><span>diff --git a/tests/unit_tests/o=
penvpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><=
span>index 8859ede=2E=2E8558dc6 100644</span><br><span>--- a/tests/unit_tes=
ts/openvpn/test_probe=2Eh</span><br><span>+++ b/tests/unit_tests/openvpn/te=
st_probe=2Eh</span><br><span>@@ -78,6 +78,10 @@</span><br><span> </span><br=
><span> void test_probe_reply_find_request_tlv(void **state);</span><br><sp=
an> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_probe=
_reply_answers(void **state);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test=
_probe_reply_answers_v6(void **state);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span> void test_rank_responder_before_nonres=
ponder(void **state);</span><br><span> </span><br><span> void test_rank_by_=
priority(void **state);</span><br></pre><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">change 1747</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail"/><met=
a itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"di=
splay:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:n=
one"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Br=
anch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5a7e9e1=
3b9f9548b7ff717daae2b4a9cde3c06f2 </div>
<div style=3D"display:none"> Gerri=
t-Change-Number: 1747 </div>
<div style=3D"display:none"> Gerrit-PatchSet: =
40 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstip=
akov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=
=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;=
openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;steffan@karger=
=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--Goe+Q6MiX40=--


--===============7998212351109836895==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7998212351109836895==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7998212351109836895==--

