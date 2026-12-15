Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDBF606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BpKAPijq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WYzTZCHn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XV4Ije4d;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WJoE7ygW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yaPYbpFdD4oMiTox1cCx0zNQN8DHMva5EYKKlu8k+QM=; b=BpKAPijquTNH26XvJM91cObDOy
	P1U4f4aRbGVJVW9Df2Bs+L8ghFER1nFjQoLhxBxVqOTTFkj3bip7TTEu+chMo1zXs4q7SNN+HC5yB
	RmfFBkw7bbZXHp9231z5dFfgw5uaF+kyJqyt5i6d7THtxIYGa6/3IbUvZz2QI6ZxfTxY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdSvW-0000000035Z-0Wmr;
	Tue, 15 Dec 2026 13:50:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdSvU-0000000035T-1cp3
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 13:50:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qmyTMpXey7x6x8jCt9RuQKB95iENM8v0GayNlBrXG2A=; b=WYzTZCHna0r0hpqenFeIDj7JQk
 CgGIHDuPtEEuB0HaVgFSdqUHcOKavcKABO3SjnWkqOdCLm2dliURdZmV22vlqwZlbeF4z7Us13Uzz
 iBbWsp7+WjxSpRa5/qa49I0yRDV5MVjZQmqL5d3KOcyqA8wyvYkh7nzpvlO7lMIghmm0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qmyTMpXey7x6x8jCt9RuQKB95iENM8v0GayNlBrXG2A=; b=XV4Ije4djA4mJW66+BhsjaqQfC
 ZySJmD/Yc4UBSQg9aNJxzUgJury+uTrlutGOMTjypYiG9RfUMTW7jrcSUvRuM7AT3w0VivtDy7qUs
 VUzdbZFcNvqT2OP8JYl1kE+7tAzLUph7Zy6H/9n+2yD6U8QSqF/OG45iXO19pG3x49g8=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdSvP-00000000641-0QZW for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 13:50:44 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so9990175e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 05:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797342632; x=1797947432; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qmyTMpXey7x6x8jCt9RuQKB95iENM8v0GayNlBrXG2A=;
 b=WJoE7ygWikGW6vpHsrBznN4vOuhzP7VhQuJxZsl5ItnFGolI7i84ZHnhbDbcIwtz4p
 J8uc1nkd7UwfjtOQ/guuuidW0LydqcrbTl/vAWrgtotaht5V+LZBm35V0ShtO6065UOk
 D0an+pFefD/kVk3t9/Vl2gUSUiIAohqL3whXM0Fq3+MoZ68YoD0+K0mCUbG1aRt36L0S
 HoJzhxDS+4o026C2YYW/3sdZIZhvxLiYKrvILeH33O4Ya7+2Kndn1O3aBD5Os1q0wEa6
 XAuhLVSZNijQQBBv2FozdAB92SQH1OvDEkIO4ocjiyoSk+NyE+h8iXAgTKN9JHQV9Hx5
 I26Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797342632; x=1797947432;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=qmyTMpXey7x6x8jCt9RuQKB95iENM8v0GayNlBrXG2A=;
 b=XcIbnau1pRSVltLt3XZlGWxmgEHWhA3ztB21+VJdjWMNy8S0nRNz0GZGRVlsjAFZTX
 e8xjRFICFIePlDM5WSn0K2krNA1YqlYHpswqq/EkQ4bEhaX7ygY6S3Tw6H8LkACZPXv1
 od+ug2udyuVvGx3yFeEzMcLAP3KXFpfTl7371FYGjJcIyVQ3EqaR6e6JKw2qwg5riKh4
 pMJ92tVCvtHOUmvv6cOEC+yp14yzGT6T1DhB6pQJIqdF9a5HNeAineNtz//ADe464v/U
 SxqrfLyY3cbEqgI7u7FPM/RLY8HElPPkMjUm7BRnZwZf230/7PfAi0gPMesDcGoTqNtw
 s8+w==
X-Gm-Message-State: AB4q+uG8W9DIOoG5MZ3O4KGXVR+rID1wj68N8L0c4aMaLeKNSUOZ0vC6
 uJVsqguKOkh4DMeQpC6Z2FqfMlCzP1sDIQJ7vUl9/1Ecep9RbLJ1zVUPc7krJyE7V0wld26gyqy
 kgts/rE2c21h8jlGXGy9rYVGgL20/HCZ3ie5B8K9UseS+y9CwQtBhNFmMcxBa1uf7s2aC
X-Gm-Gg: AZFdTZeuo6TPw5OfGEwgsxGe7v/fp0GY2H/jAZkCOrWfNGI8oYtNP+VA2Exq1UAVML2
 Mau0+Lqn+/ye449qv0bZ1DTu2XByBAzJpQOsLbQlwJAl98BXQV64K6V4x/q5z5c5eMumo4NF/q+
 qMlrq9mjS8PdQlR7VzQtjP3CVDsTL1yMCap/jf2FIo8fpw67tQOG5moMzIMwhPJc0uspT26E8ba
 8nzmj6buqU16C8lqMN2E5PLSQGMdcEFLwajYl880WWXHNq0QNqjRxody4ThI6RpMwmdcl3hdvgx
 t8LCEUs6j5K+l+EHBFNAG4XaoiiBaLAqCF8iogYVKnmfH5TQQNDh5jIWISZPgTmY6TPl3G4TOLU
 BIn6ZMsDLHysXD8+2y5CQ24w5ZWaI3mf8CYIOwPmfx58axtl+/8A9wUxypecKCH6LZbw5JuSyK5
 Rc3drj6Gl/M0QMAe8f6iZRhDJ/ddAMzw0Sbd7RhQV8eEGJFHDdzzjWk6tgiZhMlSxjGZB/QGDAT
 CwMKCpHEos4Q+4IIEAY95r326L8PVvqDjZM+f2yOp0rHeZy2gZfRmzF7Ueeom+lS0A0u0/Ne3Mq
 Hw8YLCcKxERyK8HnXPrM3VOWAqHjubt2WJi72txJo/DCv1tk/NesjtsiMjiadi3cr6rBewx/USb
 MIMviehtN1wwVh0WvdgPGNvvw9FATrjhVuvMGjY0/A6XF781FBIsycR+klyAjeHFMV9BIWoUWzh
 6EDxgVuL/YnR+2REspfaQKMV10DAYWxOs7kmkvyw==
X-Received: by 2002:a05:600c:a49:b0:4bc:1be9:99bc with SMTP id
 5b1f17b1804b1-4bd8b91b734mr43660325e9.12.1797342631849; 
 Tue, 15 Dec 2026 05:50:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc1d61sm46092645e9.7.2026.12.15.05.50.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:50:29 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 13:50:27 +0000
To: Ralf Lici <ralf@mandelbit.com>, Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 38
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: 6bc2b1f5fce0779da860c0526021f203097b87d4
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a98e67609333e1fb800e25588fe8accc585358c4-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdSvP-00000000641-0QZW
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
Content-Type: multipart/mixed; boundary="===============3248904999219484342=="
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3248904999219484342==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="0CmERf+9Nq4="; charset=UTF-8

--0CmERf+9Nq4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici, Steffan Karg=
er=2E

Hello Arne Schwabe, Ralf Lici, Steffan Karger, 

I'd like you to ree=
xamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1747?usp=3Demail

to look at the new patch set (#38)=2E


Change subje=
ct: probe: Add --server-probe to order client remotes by probe
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Add --server-probe=
 to order client remotes by probe

With --server-probe, a client sends a pr=
obe request to its UDP remotes
before the first connection and reorders the=
 connection list by the
replies, so the best server is tried first=2E Off b=
y default=2E

The probe phase lives in probe_client=2Ec behind one call fro=
m init=2Ec=2E
Each remote is probed at its first resolved address, from one=
 UDP socket
per address family with the connection socket's options (--bind=
-dev,
--mark, buffer sizes)=2E An address shared by several entries is prob=
ed
once and its reply credited to each=2E

A reply is accepted only from th=
e probed address and only if it echoes
that probe's request_id, which is ra=
ndom per probe=2E The probes set
probe_only, as the client never continues =
a handshake from a reply=2E

One wave carries at most 32 probes, 5 ms apart=
=2E We listen until 50 ms
after the last probe or the first reply, whicheve=
r is later, and for at
most one second, not counting name resolution=2E On =
Windows the run asks
for a 1 ms timer resolution, as the default ~15=2E6 ms=
 tick is coarser
than both intervals=2E

Left for follow-ups: binding the p=
robe sockets like a locally bound
connection socket (until then probing is =
skipped if any remote binds),
round-trip time and the latency margin, contr=
ol-channel wrapping (until
then the probe only works without tls-auth/tls-c=
rypt), and a second
wave for remotes beyond the first=2E

Change-Id: I5a7e9=
e13b9f9548b7ff717daae2b4a9cde3c06f2
Signed-off-by: Lev Stipakov <lev@openvp=
n=2Enet>
---
M CMakeLists=2Etxt
M doc/man-sections/client-options=2Erst
M s=
rc/openvpn/Makefile=2Eam
M src/openvpn/init=2Ec
M src/openvpn/options=2Ec
M=
 src/openvpn/options=2Eh
M src/openvpn/probe=2Ec
M src/openvpn/probe=2Eh
A =
src/openvpn/probe_client=2Ec
A src/openvpn/probe_client=2Eh
M src/openvpn/s=
ocket=2Ec
M src/openvpn/socket=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
=
M tests/unit_tests/openvpn/test_probe=2Ec
M tests/unit_tests/openvpn/test_p=
robe=2Eh
15 files changed, 740 insertions(+), 2 deletions(-)


  git pull s=
sh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/47/1747/38

diff --g=
it a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index d9a0369=2E=2Ec72ac6c 100644
=
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -350,7 +350,8 @@
         =
if (WIN32)
             target_link_libraries(${target} PUBLIC
            =
     ws2_32=2Elib crypt32=2Elib fwpuclnt=2Elib iphlpapi=2Elib
-            =
    wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2Elib b=
crypt=2Elib)
+                wininet=2Elib setupapi=2Elib rpcrt4=2Elib wts=
api32=2Elib ncrypt=2Elib bcrypt=2Elib
+                winmm=2Elib)
       =
  endif ()
 
     endif ()
@@ -573,6 +574,8 @@
     src/openvpn/pool=2Eh
  =
   src/openvpn/probe=2Ec
     src/openvpn/probe=2Eh
+    src/openvpn/probe_=
client=2Ec
+    src/openvpn/probe_client=2Eh
     src/openvpn/proto=2Ec
   =
  src/openvpn/proto=2Eh
     src/openvpn/proxy=2Ec
diff --git a/doc/man-sec=
tions/client-options=2Erst b/doc/man-sections/client-options=2Erst
index 16=
309f9=2E=2Ec5c8e40 100644
--- a/doc/man-sections/client-options=2Erst
+++ b=
/doc/man-sections/client-options=2Erst
@@ -601,6 +601,34 @@
   seconds for =
a response before trying the next server=2E The default value
   is :code:`=
120`=2E This timeout includes proxy and TCP connect timeouts=2E
 
+--server=
-probe
+  Before the first connection attempt, probe the configured UDP rem=
otes
+  out-of-band and reorder the connection list based on the replies=2E=

+
+  A small probe message is sent to the first resolved address of each U=
DP
+  remote, and each answering server replies with its advertised priorit=
y
+  and weight=2E Servers that answered are tried before those that did no=
t,
+  grouped by priority (lowest first); within a priority group, servers =
are
+  picked by weighted-random selection, as in DNS SRV records=2E All ot=
her
+  remotes, including TCP ones and those behind a SOCKS proxy, follow i=
n
+  their configured order=2E
+
+  The probe is currently sent without con=
trol-channel wrapping, so it only
+  works against a server configured with=
out ``--tls-auth``,
+  ``--tls-crypt`` or ``--tls-crypt-v2``=2E Probing is =
skipped when a remote
+  binds a local address (``--local``, ``--lport``, `=
`--bind``, or by
+  default without ``--client``, ``--pull`` or ``--nobind`=
`)=2E
+
+  At most 32 addresses are probed; further remotes are not=2E The =
probes go
+  out 5 ms apart and replies are collected until 50 ms after whi=
chever came
+  last, the final probe sent or the first reply received, so p=
robing
+  usually delays the first connection attempt by the time needed to=

+  resolve each remote plus a few tens of milliseconds; the probing itself=

+  never takes more than one second=2E Probing runs only before the first
=
+  connection of the process: reconnects and SIGUSR1 restarts keep the
+  p=
robed order, and a SIGHUP restores the configured order=2E Ordering by
+  p=
robe replaces any order that ``--remote-random`` produced=2E
+
 --static-ch=
allenge args
   Enable static challenge/response protocol
 
diff --git a/sr=
c/openvpn/Makefile=2Eam b/src/openvpn/Makefile=2Eam
index 4c8edea=2E=2E1477=
e11 100644
--- a/src/openvpn/Makefile=2Eam
+++ b/src/openvpn/Makefile=2Eam
=
@@ -122,6 +122,7 @@
 	plugin=2Ec plugin=2Eh \
 	pool=2Ec pool=2Eh \
 	probe=
=2Ec probe=2Eh \
+	probe_client=2Ec probe_client=2Eh \
 	proto=2Ec proto=2E=
h \
 	proxy=2Ec proxy=2Eh \
 	ps=2Ec ps=2Eh \
diff --git a/src/openvpn/init=
=2Ec b/src/openvpn/init=2Ec
index 49fcaf6=2E=2E18ca9a4 100644
--- a/src/ope=
nvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -47,6 +47,7 @@
 #include "ssl_n=
cp=2Eh"
 #include "tls_crypt=2Eh"
 #include "forward=2Eh"
+#include "probe_=
client=2Eh"
 #include "auth_token=2Eh"
 #include "mss=2Eh"
 #include "mudp=
=2Eh"
@@ -4392,6 +4393,14 @@
         }
     }
 
+    /* Probe configured r=
emotes and reorder them best-first (--server-probe);
+     * no-op otherwis=
e=2E Must run before next_connection_entry() picks a remote=2E */
+    clie=
nt_probe_and_order_remotes(c);
+    if (IS_SIG(c))
+    {
+        goto sig=
;
+    }
+
     /* Resets all values to the initial values from the config =
where needed */
     pre_connect_restore(&c->options, &c->c2=2Egc);
 
diff =
--git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 48e8333=2E=
=2Ee10d36b 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=
=2Ec
@@ -159,6 +159,8 @@
     "                      udp6, tcp6-server, tcp=
6-client\n"
     "--proto-force p : only consider protocol p in list of con=
nection profiles=2E\n"
     "                  p =3D udp or tcp\n"
+    "--=
server-probe  : For client, probe the UDP remotes before connecting and\n"
=
+    "                  try them best-first=2E\n"
     "--connect-retry n [=
m] : For client, number of seconds to wait between\n"
     "               =
   connection retries (default=3D%d)=2E On repeated retries\n"
     "      =
            the wait time is exponentially increased to a maximum of m\n"
@=
@ -4936,6 +4938,11 @@
         VERIFY_PERMISSION(OPT_P_GENERAL);
         o=
ptions->mtu_test =3D true;
     }
+    else if (streq(p[0], "server-probe")=
 && !p[1])
+    {
+        VERIFY_PERMISSION(OPT_P_GENERAL);
+        optio=
ns->server_probe =3D true;
+    }
     else if (streq(p[0], "nice") && p[1]=
 && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_NICE);
diff --git a/src/=
openvpn/options=2Eh b/src/openvpn/options=2Eh
index 0112c5f=2E=2E0306a6c 10=
0644
--- a/src/openvpn/options=2Eh
+++ b/src/openvpn/options=2Eh
@@ -341,6 =
+341,8 @@
 
     bool mtu_test;
 
+    bool server_probe; /* client: probe =
remotes (--server-probe) and connect best-first */
+
     bool mlock;
 
   =
  int keepalive_ping; /* a proxy for ping/ping-restart */
diff --git a/src/=
openvpn/probe=2Ec b/src/openvpn/probe=2Ec
index 138853d=2E=2E2121d74 100644=

--- a/src/openvpn/probe=2Ec
+++ b/src/openvpn/probe=2Ec
@@ -29,6 +29,8 @@
=
 #include "probe=2Eh"
 #include "control_msg=2Eh"
 #include "integer=2Eh"
+=
#include "ssl_pkt=2Eh"
+#include "session_id=2Eh"
 
 bool
 probe_request_wr=
ite(struct buffer *buf, const struct probe_request *r)
@@ -155,6 +157,14 @@=

 }
 
 bool
+probe_reply_from_packet(struct buffer *packet, struct probe_re=
ply *reply)
+{
+    /* [opcode | key_id] [server session id] [TLVs] */
+   =
 return BLEN(packet) >=3D 1 + (int)SID_SIZE && (*BPTR(packet) >> P_OPCODE_S=
HIFT) =3D=3D P_CONTROL_V2
+           && buf_advance(packet, 1 + SID_SIZE) =
&& probe_reply_find(packet, reply);
+}
+
+bool
 probe_timestamp_in_window(u=
int64_t probe_ts, uint64_t now, uint64_t window_secs)
 {
     /* both clock=
s are unsigned and either may be ahead, so subtract the
diff --git a/src/op=
envpn/probe=2Eh b/src/openvpn/probe=2Eh
index aa3f434=2E=2E2806762 100644
-=
-- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@@ -167,6 +167,17 @@=

 bool probe_reply_find(struct buffer *payload, struct probe_reply *reply);=

 
 /**
+ * Read the probe reply from a received datagram: a P_CONTROL_V2 p=
acket holding
+ * one=2E Which probe it answers, by request_id and source a=
ddress, is for the
+ * caller to check=2E
+ *
+ * @param packet   the datag=
ram; consumed as it is read
+ * @param reply    filled with the probe reply=
 on success
+ * @return true if the datagram is a well-formed probe reply
+=
 */
+bool probe_reply_from_packet(struct buffer *packet, struct probe_reply=
 *reply);
+
+/**
  * Is the timestamp of a probe request close enough to ou=
r own clock?
  *
  * This is how a server bounds the age of the requests it=
 answers, and with it
diff --git a/src/openvpn/probe_client=2Ec b/src/openv=
pn/probe_client=2Ec
new file mode 100644
index 0000000=2E=2E4738877
--- /de=
v/null
+++ b/src/openvpn/probe_client=2Ec
@@ -0,0 +1,566 @@
+/*
+ *  OpenVP=
N -- An application to securely tunnel IP networks
+ *             over a s=
ingle TCP/UDP port, with support for SSL/TLS-based
+ *             session =
authentication and key exchange,
+ *             packet encryption, packet =
authentication, and
+ *             packet compression=2E
+ *
+ *  Copyrigh=
t (C) 2002-2026 OpenVPN Inc <sales@openvpn=2Enet>
+ *
+ *  This program is =
free software; you can redistribute it and/or modify
+ *  it under the term=
s of the GNU General Public License version 2
+ *  as published by the Free=
 Software Foundation=2E
+ *
+ *  This program is distributed in the hope th=
at it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the impli=
ed warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E =
 See the
+ *  GNU General Public License for more details=2E
+ *
+ *  You s=
hould have received a copy of the GNU General Public License along
+ *  wit=
h this program; if not, see <https://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+=
#ifdef HAVE_CONFIG_H
+#include "config=2Eh"
+#endif
+
+#include "syshead=2E=
h"
+
+#ifdef _WIN32
+#include <mmsystem=2Eh> /* timeBeginPeriod() */
+#endi=
f
+
+#include "probe_client=2Eh"
+#include "openvpn=2Eh"
+#include "probe=
=2Eh"
+#include "ssl_pkt=2Eh"
+#include "session_id=2Eh"
+#include "socket=
=2Eh"
+#include "socket_util=2Eh"
+#include "resolve=2Eh"
+#include "otime=
=2Eh"
+#include "fdmisc=2Eh"
+#include "crypto=2Eh"
+#include "error=2Eh"
+=

+#include "memdbg=2Eh"
+
+/* Ceiling on the whole probe phase, however the=
 cut-off below falls=2E */
+#define PROBE_WINDOW_MS 1000
+
+/* Gap between =
two consecutive probe transmissions=2E Probes go out spread rather
+ * than=
 back to back, so a long remote list does not arrive at the first hop as
+ =
* one burst=2E The gap is not idle: replies are collected during it=2E */
+=
#define PROBE_SPACING_MS 5
+
+/* How long we keep listening after whichever=
 came last, the final probe sent or
+ * the first reply received=2E The fir=
st reply tells us that servers are
+ * answering, so the rest get that long=
 to be comparable; with none we stop soon
+ * after the last send instead o=
f waiting out the window=2E */
+#define PROBE_CUTOFF_MS 50
+
+/* Most probe=
s sent in one wave=2E Remotes beyond it are not probed and keep
+ * their c=
onfigured order behind the ones that answered=2E */
+#define PROBE_WAVE_MAX=
 32
+
+/* One probe socket per address family in use=2E */
+#define PROBE_A=
F_V4    0
+#define PROBE_AF_V6    1
+#define PROBE_AF_COUNT 2
+
+/* [opcode=
 | key_id] [client session id] [probe request TLV] */
+#define PROBE_PACKET=
_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)
+
+/* Whe=
re the client probes one connection entry=2E */
+struct probe_target
+{
+  =
  struct openvpn_sockaddr dest;
+    socklen_t destlen;   /* 0: not resolve=
d, not probed */
+    bool sent;           /* probed, by its own probe or o=
ne to the same address */
+    uint64_t request_id; /* of that probe; rando=
m, so a reply cannot be forged
+                          * without having =
seen the probe */
+};
+
+struct probe_run
+{
+    socket_descriptor_t sd[PR=
OBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable */
+    struct=
 session_id client_sid;
+    struct probe_request req;
+    uint8_t packet[=
PROBE_PACKET_LEN];
+    struct timeval last_send;          /* when the most=
 recent probe went out */
+    struct timeval first_reply;        /* arriva=
l of the first reply */
+    bool got_reply;                    /* first_re=
ply is set */
+    struct timeval window_end;         /* ceiling for the wh=
ole run */
+#ifdef TARGET_ANDROID
+    bool fd_protected[PROBE_AF_COUNT]; /=
* VPNService protect(), once per socket */
+#endif
+};
+
+/* Windows waits =
in ~15=2E6 ms ticks by default, coarser than the 5 ms spacing
+ * and the 5=
0 ms cut-off, so ask for 1 ms during the run=2E Returns whether it
+ * was =
raised, for probe_timer_resolution_end()=2E */
+static bool
+probe_timer_re=
solution_begin(void)
+{
+#ifdef _WIN32
+    return timeBeginPeriod(1) =3D=
=3D TIMERR_NOERROR;
+#else
+    return false;
+#endif
+}
+
+static void
+pr=
obe_timer_resolution_end(bool raised)
+{
+#ifdef _WIN32
+    if (raised)
+ =
   {
+        timeEndPeriod(1);
+    }
+#else
+    (void)raised;
+#endif
+}=

+
+/* dest =3D base + ms */
+static void
+probe_tv_add_ms(struct timeval *=
dest, const struct timeval *base, long ms)
+{
+    dest->tv_sec =3D base->t=
v_sec + ms / 1000;
+    dest->tv_usec =3D base->tv_usec + (ms % 1000) * 100=
0;
+    if (dest->tv_usec >=3D 1000000)
+    {
+        dest->tv_sec +=3D 1=
;
+        dest->tv_usec -=3D 1000000;
+    }
+}
+
+/* Is a strictly before=
 b? */
+static bool
+probe_tv_before(const struct timeval *a, const struct =
timeval *b)
+{
+    return (a->tv_sec !=3D b->tv_sec) ? (a->tv_sec < b->tv_=
sec) : (a->tv_usec < b->tv_usec);
+}
+
+/* af is an int so callers can pass=
 addrinfo::ai_family without a narrowing
+ * conversion=2E */
+static int
+=
probe_af_index(int af)
+{
+    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : =
PROBE_AF_V4;
+}
+
+/* Can this entry be probed? Only a direct UDP remote ca=
n answer=2E CE_DISABLED
+ * entries are skipped by next_connection_entry(),=
 so probing them would rank a
+ * remote we are never going to use=2E */
+s=
tatic bool
+probe_eligible(const struct connection_entry *ce)
+{
+    retur=
n ce->remote && proto_is_udp(ce->proto) && !ce->socks_proxy_server
+       =
    && !(ce->flags & CE_DISABLED);
+}
+
+/* Send t its probe, under a fresh=
 random request_id=2E The packet is the
+ * plaintext
+ *   [opcode | key_i=
d=3D0] [client session id] [probe request TLV]
+ * that tls_wrap_control_v2=
_standalone() builds on the server, minus the
+ * control-channel wrapping,=
 which is a follow-up=2E */
+static bool
+probe_send(struct probe_run *run,=
 struct probe_target *t)
+{
+    const int af =3D probe_af_index(t->dest=2E=
addr=2Esa=2Esa_family);
+    const socket_descriptor_t sd =3D run->sd[af];
=
+    if (sd =3D=3D SOCKET_UNDEFINED)
+    {
+        return false; /* famil=
y not probed, see probe_sockets_open() */
+    }
+#ifdef TARGET_ANDROID
+  =
  /* Keep the probe out of an active tunnel, as the connection socket is=2E=

+     * protect_fd_nonlocal() declines a local peer, so only a non-local o=
ne
+     * actually protects the socket and may latch the flag=2E */
+    i=
f (!run->fd_protected[af] && !addr_local(&t->dest=2Eaddr=2Esa))
+    {
+   =
     protect_fd_nonlocal(sd, &t->dest=2Eaddr=2Esa);
+        run->fd_protec=
ted[af] =3D true;
+    }
+#endif
+
+    struct buffer probe;
+    buf_set_w=
rite(&probe, run->packet, sizeof(run->packet));
+    if (!rand_bytes((uint8=
_t *)&t->request_id, sizeof(t->request_id)))
+    {
+        msg(D_LOW, "se=
rver-probe: no randomness available for a probe");
+        return false;
+=
    }
+    run->req=2Erequest_id =3D t->request_id;
+    /* the packet is f=
ixed-size, so its length is the constant PROBE_PACKET_LEN */
+    if (!buf_=
write_u8(&probe, (uint8_t)(P_CONTROL_V2 << P_OPCODE_SHIFT))
+        || !se=
ssion_id_write(&run->client_sid, &probe) || !probe_request_write(&probe, &r=
un->req)
+        || BLEN(&probe) !=3D (int)PROBE_PACKET_LEN
+        || se=
ndto(sd, (const char *)BPTR(&probe), PROBE_PACKET_LEN, 0,
+                =
  (const struct sockaddr *)&t->dest, t->destlen)
+               < 0)
+    =
{
+        msg(D_LOW, "server-probe: probe send failed");
+        return f=
alse;
+    }
+    openvpn_gettimeofday(&run->last_send, NULL);
+    return =
true;
+}
+
+/* Open a probe socket for each address family in use, with the=
 socket options
+ * of the connection socket=2E Returns the number of socke=
ts opened=2E */
+static int
+probe_sockets_open(struct probe_run *run, cons=
t bool need[PROBE_AF_COUNT], const struct options *o)
+{
+    static const =
int families[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6 };
+    const struct s=
ocket_buffer_size sbs =3D { =2Ercvbuf =3D o->rcvbuf, =2Esndbuf =3D o->sndbu=
f };
+    int opened =3D 0;
+
+    for (int i =3D 0; i < PROBE_AF_COUNT; i+=
+)
+    {
+        if (!need[i])
+        {
+            continue;
+       =
 }
+        run->sd[i] =3D create_socket_udp_configured((sa_family_t)famili=
es[i], o->sockflags, &sbs,
+                                               =
   o->mark, o->bind_dev, NULL, false, true);
+        if (run->sd[i] =3D=3D=
 SOCKET_UNDEFINED)
+        {
+            msg(D_LOW, "server-probe: no usa=
ble %s socket, not probing %s remotes",
+                addr_family_name(f=
amilies[i]), addr_family_name(families[i]));
+            continue;
+      =
  }
+        opened++;
+    }
+    return opened;
+}
+
+static void
+probe_=
sockets_close(struct probe_run *run)
+{
+    for (int i =3D 0; i < PROBE_AF=
_COUNT; i++)
+    {
+        if (run->sd[i] !=3D SOCKET_UNDEFINED)
+       =
 {
+            openvpn_close_socket(run->sd[i]);
+            run->sd[i] =
=3D SOCKET_UNDEFINED;
+        }
+    }
+}
+
+/* Record a received datagram=
 if it answers one of our probes from the address
+ * that probe went to=2E=
 Several entries can resolve to that address; each takes
+ * the reply=2E R=
eturns how many entries it answered=2E */
+static int
+probe_handle_reply(s=
truct probe_run *run, const uint8_t *data, int len,
+                   con=
st struct openvpn_sockaddr *from, const struct probe_target *targets,
+    =
               struct probe_result *results, int n)
+{
+    struct buffer b=
uf;
+    buf_set_read(&buf, data, (size_t)len);
+    struct probe_reply rep=
ly;
+    if (!probe_reply_from_packet(&buf, &reply))
+    {
+        return=
 0;
+    }
+
+    /* Entries sharing a probe carry its request_id, so they =
all match=2E */
+    int answered =3D 0;
+    for (int j =3D 0; j < n; j++)=

+    {
+        if (targets[j]=2Esent && !results[j]=2Eresponded && target=
s[j]=2Erequest_id =3D=3D reply=2Erequest_id
+            && addr_port_match=
(from, &targets[j]=2Edest))
+        {
+            results[j]=2Eresponded =
=3D true;
+            results[j]=2Ereply =3D reply;
+            answered+=
+;
+        }
+    }
+    if (answered && !run->got_reply)
+    {
+        =
openvpn_gettimeofday(&run->first_reply, NULL);
+        run->got_reply =3D =
true;
+    }
+    return answered;
+}
+
+/* Receive replies until deadline,=
 counting down *pending, the entries still
+ * waiting for an answer=2E Wit=
h stop_when_done, also return once it reaches 0=2E */
+static void
+probe_r=
eceive_until(struct probe_run *run, const struct timeval *deadline,
+      =
              const struct probe_target *targets, struct probe_result *resu=
lts, int n,
+                    int *pending, bool stop_when_done)
+{
+   =
 while (!stop_when_done || *pending > 0)
+    {
+        struct timeval tno=
w, timeout;
+        openvpn_gettimeofday(&tnow, NULL);
+        if (!probe=
_tv_before(&tnow, deadline))
+        {
+            return;
+        }
+  =
      tv_delta(&timeout, &tnow, deadline);
+
+        fd_set readfds;
+    =
    FD_ZERO(&readfds);
+        socket_descriptor_t maxsd =3D 0;
+        f=
or (int i =3D 0; i < PROBE_AF_COUNT; i++)
+        {
+            if (run->=
sd[i] !=3D SOCKET_UNDEFINED)
+            {
+                openvpn_fd_set=
(run->sd[i], &readfds);
+                if (run->sd[i] > maxsd)
+         =
       {
+                    maxsd =3D run->sd[i];
+                }
+   =
         }
+        }
+        if (openvpn_select(maxsd + 1, &readfds, NULL=
, NULL, &timeout) <=3D 0)
+        {
+            return; /* deadline reach=
ed, or error */
+        }
+
+        for (int i =3D 0; i < PROBE_AF_COUNT;=
 i++)
+        {
+            if (run->sd[i] =3D=3D SOCKET_UNDEFINED || !FD=
_ISSET(run->sd[i], &readfds))
+            {
+                continue;
+  =
          }
+            /* A reply may carry TLVs we do not know yet and m=
ust skip, so take
+             * up to a control channel packet=2E One byt=
e more tells a longer,
+             * truncated datagram apart, which we c=
annot read and drop=2E */
+            uint8_t data[TLS_CHANNEL_BUF_SIZE + =
1];
+            struct openvpn_sockaddr from;
+            socklen_t froml=
en =3D sizeof(from);
+            int len =3D (int)recvfrom(run->sd[i], (ch=
ar *)data, (int)sizeof(data), 0,
+                                    (stru=
ct sockaddr *)&from, &fromlen);
+            if (len > 0 && len <=3D TLS_CH=
ANNEL_BUF_SIZE)
+            {
+                *pending -=3D probe_handle_=
reply(run, data, len, &from, targets, results, n);
+            }
+        =
}
+    }
+}
+
+/* Send one wave of probes PROBE_SPACING_MS apart, collectin=
g replies in the
+ * gaps, then listen until PROBE_CUTOFF_MS after whicheve=
r came last, the final
+ * probe sent or the first reply received, never pa=
st the window=2E */
+static void
+probe_wave(struct probe_run *run, struct =
probe_target *targets, struct probe_result *results, int n,
+           con=
st struct signal_info *sig)
+{
+    int probes =3D 0;
+    int pending =3D =
0;
+    for (int i =3D 0; i < n && !sig->signal_received; i++)
+    {
+    =
    if (targets[i]=2Edestlen =3D=3D 0)
+        {
+            continue;
+ =
       }
+        /* An address several entries resolve to is probed once; =
the others
+         * share its probe and its reply, which may already be =
in=2E */
+        int owner =3D -1;
+        for (int j =3D 0; j < i && own=
er < 0; j++)
+        {
+            owner =3D (targets[j]=2Esent && addr_p=
ort_match(&targets[j]=2Edest, &targets[i]=2Edest)) ? j : -1;
+        }
+  =
      if (owner >=3D 0)
+        {
+            targets[i]=2Esent =3D true;=

+            targets[i]=2Erequest_id =3D targets[owner]=2Erequest_id;
+   =
         results[i]=2Eresponded =3D results[owner]=2Eresponded;
+          =
  results[i]=2Ereply =3D results[owner]=2Ereply;
+            pending +=3D =
results[i]=2Eresponded ? 0 : 1;
+            continue;
+        }
+        =
if (probes =3D=3D PROBE_WAVE_MAX || !probe_send(run, &targets[i]))
+       =
 {
+            continue;
+        }
+        probes++;
+        targets[i]=
=2Esent =3D true;
+        pending++;
+
+        struct timeval gap_end;
+ =
       probe_tv_add_ms(&gap_end, &run->last_send, PROBE_SPACING_MS);
+     =
   if (probe_tv_before(&run->window_end, &gap_end))
+        {
+           =
 gap_end =3D run->window_end;
+        }
+        probe_receive_until(run, =
&gap_end, targets, results, n, &pending, false);
+    }
+
+    /* The first=
 reply moves the cut-off out, so listen again only if it
+     * arrived me=
anwhile=2E */
+    while (pending > 0 && !sig->signal_received)
+    {
+   =
     const struct timeval *anchor =3D &run->last_send;
+        if (run->go=
t_reply && probe_tv_before(anchor, &run->first_reply))
+        {
+        =
    anchor =3D &run->first_reply;
+        }
+        struct timeval deadli=
ne, tnow;
+        probe_tv_add_ms(&deadline, anchor, PROBE_CUTOFF_MS);
+  =
      if (probe_tv_before(&run->window_end, &deadline))
+        {
+       =
     deadline =3D run->window_end;
+        }
+        openvpn_gettimeofday=
(&tnow, NULL);
+        if (!probe_tv_before(&tnow, &deadline))
+        {
=
+            break;
+        }
+        const bool had_reply =3D run->got_r=
eply;
+        probe_receive_until(run, &deadline, targets, results, n, &pe=
nding, true);
+        if (run->got_reply =3D=3D had_reply)
+        {
+   =
         break;
+        }
+    }
+}
+
+/* Permute the connection list so e=
ntries appear in ranked order=2E */
+static void
+probe_apply_order(struct =
connection_list *l, const struct probe_result *ranked,
+                  s=
truct gc_arena *gc)
+{
+    struct connection_entry **reordered =3D gc_mall=
oc(sizeof(*reordered) * (size_t)l->len, false, gc);
+    for (int i =3D 0; =
i < l->len; i++)
+    {
+        reordered[i] =3D l->array[ranked[i]=2Einde=
x];
+    }
+    memcpy(l->array, reordered, sizeof(*l->array) * (size_t)l->=
len);
+}
+
+void
+client_probe_and_order_remotes(struct context *c)
+{
+   =
 /* Probe only once, before the first connection attempt=2E */
+    if (!c-=
>options=2Eserver_probe || !c->first_time)
+    {
+        return;
+    }
+=

+    struct connection_list *l =3D c->options=2Econnection_list;
+    if (=
!l || l->len <=3D 1)
+    {
+        return; /* nothing to choose between *=
/
+    }
+
+    /* The probe sockets are not bound to a local address yet, =
so a remote whose
+     * connection socket is would be probed from a diffe=
rent source=2E */
+    for (int i =3D 0; i < l->len; i++)
+    {
+        c=
onst struct connection_entry *ce =3D l->array[i];
+        if (probe_eligib=
le(ce) && ce->bind_local)
+        {
+            msg(M_INFO, "server-probe=
: %s:%s binds a local address (--local, --lport, --bind,"
+                =
        " or no --client/--pull/--nobind); not probing, using configured or=
der",
+                ce->remote, ce->remote_port);
+            return;
+=
        }
+    }
+
+    struct gc_arena gc =3D gc_new();
+    struct probe_=
run run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };
+    stru=
ct probe_target *targets =3D gc_malloc(sizeof(*targets) * (size_t)l->len, t=
rue, &gc);
+    struct probe_result *results =3D gc_malloc(sizeof(*results)=
 * (size_t)l->len, true, &gc);
+
+    /* Resolve every remote first, so onl=
y the address families in use get a
+     * probe socket=2E ce->af honours =
a udp4/udp6 remote, as the connection does=2E */
+    bool need_af[PROBE_AF=
_COUNT] =3D { false, false };
+    for (int i =3D 0; i < l->len; i++)
+    =
{
+        results[i]=2Eindex =3D i;
+
+        const struct connection_ent=
ry *ce =3D l->array[i];
+        if (!probe_eligible(ce) || c->sig->signal_=
received)
+        {
+            continue;
+        }
+        struct addr=
info *ai =3D NULL;
+        int status =3D openvpn_getaddrinfo(GETADDR_RESO=
LVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM,
+                               =
          ce->remote, ce->remote_port, 0, c->sig, ce->af, &ai);
+        if=
 (status !=3D 0 || !ai)
+        {
+            msg(D_LOW, "server-probe: %=
s:%s: could not resolve", ce->remote, ce->remote_port);
+            contin=
ue;
+        }
+        /* the first address, as getaddrinfo() ordered them=
 */
+        memcpy(&targets[i]=2Edest, ai->ai_addr, ai->ai_addrlen);
+    =
    targets[i]=2Edestlen =3D (socklen_t)ai->ai_addrlen;
+        need_af[pr=
obe_af_index(ai->ai_family)] =3D true;
+        freeaddrinfo(ai);
+    }
+
=
+    /* All probes carry the same session id and timestamp, taken after
+  =
   * resolution so a slow resolver cannot make it stale; only the request_i=
d
+     * differs=2E We never continue a handshake from a reply, so ask for=
 a probe
+     * only: the server then answers connect_lifetime 0, and it d=
oes not mean
+     * the connection is refused=2E */
+    update_time();
+ =
   session_id_random(&run=2Eclient_sid);
+    run=2Ereq =3D (struct probe_r=
equest){ =2Etimestamp =3D (uint64_t)now,
+                                 =
     =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY };
+
+    if (c->sig->signa=
l_received || probe_sockets_open(&run, need_af, &c->options) =3D=3D 0)
+   =
 {
+        msg(D_LOW, "server-probe: nothing to probe; using configured or=
der");
+        gc_free(&gc);
+        return;
+    }
+
+    struct timeval=
 start;
+    openvpn_gettimeofday(&start, NULL);
+    probe_tv_add_ms(&run=
=2Ewindow_end, &start, PROBE_WINDOW_MS);
+
+    const bool timer_raised =3D=
 probe_timer_resolution_begin();
+    probe_wave(&run, targets, results, l-=
>len, c->sig);
+    probe_timer_resolution_end(timer_raised);
+    probe_so=
ckets_close(&run);
+    if (c->sig->signal_received)
+    {
+        gc_fre=
e(&gc);
+        return;
+    }
+
+    /* Log each remote's outcome while r=
esults[i] still maps to array[i]=2E */
+    int probed =3D 0, responded =3D=
 0, unprobed =3D 0;
+    for (int i =3D 0; i < l->len; i++)
+    {
+       =
 const struct connection_entry *ce =3D l->array[i];
+        if (results[i]=
=2Eresponded)
+        {
+            responded++;
+            msg(D_LOW, =
"server-probe: %s:%s answered (priority %d, weight %d)", ce->remote,
+     =
           ce->remote_port, results[i]=2Ereply=2Epriority, results[i]=2Erep=
ly=2Eweight);
+        }
+        else if (targets[i]=2Esent)
+        {
+ =
           msg(D_LOW, "server-probe: %s:%s did not answer", ce->remote, ce-=
>remote_port);
+        }
+        probed +=3D targets[i]=2Esent ? 1 : 0;
+=
        unprobed +=3D (targets[i]=2Edestlen && !targets[i]=2Esent) ? 1 : 0;=

+    }
+    if (unprobed)
+    {
+        msg(D_LOW, "server-probe: %d rem=
ote(s) not probed (no usable socket, or beyond %d probes)",
+            un=
probed, PROBE_WAVE_MAX);
+    }
+
+    /* Rank best-first and reorder the c=
onnection list accordingly=2E Without a
+     * round-trip time every respo=
nder is a candidate, so the margin is moot=2E */
+    probe_rank_results(re=
sults, l->len, -1, get_random);
+    probe_apply_order(l, results, &gc);
+
=
+    msg(M_INFO, "server-probe: %d of %d probed remote(s) answered; %s", re=
sponded, probed,
+        responded ? "connecting best-first" : "keeping th=
e configured order");
+    for (int i =3D 0; i < l->len; i++)
+    {
+     =
   msg(D_LOW, "server-probe:   %d=2E %s:%s", i + 1, l->array[i]->remote,
+ =
           l->array[i]->remote_port);
+    }
+
+    gc_free(&gc);
+}
diff -=
-git a/src/openvpn/probe_client=2Eh b/src/openvpn/probe_client=2Eh
new file=
 mode 100644
index 0000000=2E=2Ead3a658
--- /dev/null
+++ b/src/openvpn/pro=
be_client=2Eh
@@ -0,0 +1,44 @@
+/*
+ *  OpenVPN -- An application to secure=
ly tunnel IP networks
+ *             over a single TCP/UDP port, with supp=
ort for SSL/TLS-based
+ *             session authentication and key exchan=
ge,
+ *             packet encryption, packet authentication, and
+ *      =
       packet compression=2E
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <=
sales@openvpn=2Enet>
+ *
+ *  This program is free software; you can redist=
ribute it and/or modify
+ *  it under the terms of the GNU General Public L=
icense version 2
+ *  as published by the Free Software Foundation=2E
+ *
+=
 *  This program is distributed in the hope that it will be useful,
+ *  bu=
t WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTA=
BILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Pub=
lic License for more details=2E
+ *
+ *  You should have received a copy of=
 the GNU General Public License along
+ *  with this program; if not, see <=
https://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+/**
+ * @file
+ * Client-side=
 server-probe phase: before connecting, optionally probe the
+ * configured=
 remotes with a P_CONTROL_V2 probe request and order them
+ * best-first, s=
o the connection loop tries the most suitable server first=2E
+ */
+
+#ifnd=
ef PROBE_CLIENT_H
+#define PROBE_CLIENT_H
+
+struct context;
+
+/**
+ * Pro=
be the configured UDP remotes and reorder the connection list best-first=2E=

+ *
+ * Does nothing unless --server-probe is enabled=2E On any failure (o=
r if no
+ * server answers), the configured remote order is left unchanged =
and the
+ * normal connection sequence proceeds=2E
+ */
+void client_probe_=
and_order_remotes(struct context *c);
+
+#endif /* PROBE_CLIENT_H */
diff -=
-git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index 27b4236=2E=2Ee=
9f129f 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ =
-374,7 +374,7 @@
 }
 
 #ifdef TARGET_ANDROID
-static void
+void
 protect_fd=
_nonlocal(int fd, const struct sockaddr *addr)
 {
     if (!management)
dif=
f --git a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh
index cc9519b=2E=
=2E75f8191 100644
--- a/src/openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh=

@@ -373,6 +373,12 @@
 void sd_close(socket_descriptor_t *sd);
 #endif
 
+#=
ifdef TARGET_ANDROID
+/* Hand fd to the VPNService API to keep it out of th=
e tunnel; a no-op for a
+ * local addr=2E */
+void protect_fd_nonlocal(int =
fd, const struct sockaddr *addr);
+#endif
+
 void bad_address_length(int ac=
tual, int expected);
 
 /* IPV4_INVALID_ADDR: returned by link_socket_curre=
nt_remote()
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit=
_tests/openvpn/test_pkt=2Ec
index 2d95065=2E=2E8b5bc22 100644
--- a/tests/u=
nit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=2Ec
=
@@ -987,6 +987,8 @@
         cmocka_unit_test(test_probe_reply_find_rejects=
_unknown_mandatory),
         cmocka_unit_test(test_probe_reply_find_missin=
g),
         cmocka_unit_test(test_probe_reply_find_request_tlv),
+        =
cmocka_unit_test(test_probe_reply_from_packet),
+        cmocka_unit_test(t=
est_probe_reply_from_packet_rejects),
         cmocka_unit_test(test_rank_r=
esponder_before_nonresponder),
         cmocka_unit_test(test_rank_by_prior=
ity),
         cmocka_unit_test(test_rank_candidate_band),
diff --git a/tes=
ts/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=
=2Ec
index 594132a=2E=2E104f72f7 100644
--- a/tests/unit_tests/openvpn/test=
_probe=2Ec
+++ b/tests/unit_tests/openvpn/test_probe=2Ec
@@ -33,6 +33,8 @@
=
 
 #include "control_msg=2Eh"
 #include "probe=2Eh"
+#include "ssl_pkt=2Eh"=

+#include "session_id=2Eh"
 #include "test_common=2Eh"
 #include "test_pro=
be=2Eh"
 
@@ -682,6 +684,51 @@
     gc_free(&gc);
 }
 
+/* A reply packet a=
s a server sends it: [opcode | key_id] [session id] [reply TLV]=2E */
+stat=
ic struct buffer
+reply_packet(uint8_t opcode, uint64_t request_id, struct =
gc_arena *gc)
+{
+    struct buffer buf =3D alloc_buf_gc(128, gc);
+    con=
st struct session_id sid =3D { { 1, 2, 3, 4, 5, 6, 7, 8 } };
+    const str=
uct probe_reply reply =3D { =2Erequest_id =3D request_id, =2Epriority =3D 3=
 };
+    assert_true(buf_write_u8(&buf, (uint8_t)(opcode << P_OPCODE_SHIFT)=
));
+    assert_true(session_id_write(&sid, &buf));
+    assert_true(probe_=
reply_write(&buf, &reply));
+    return buf;
+}
+
+/* A reply packet is rea=
d with its request_id and values=2E */
+void
+test_probe_reply_from_packet(=
void **state)
+{
+    struct gc_arena gc =3D gc_new();
+    struct probe_re=
ply out =3D { 0 };
+
+    struct buffer buf =3D reply_packet(P_CONTROL_V2, =
1003, &gc);
+    assert_true(probe_reply_from_packet(&buf, &out));
+    ass=
ert_true(out=2Erequest_id =3D=3D 1003);
+    assert_int_equal(out=2Epriorit=
y, 3);
+
+    gc_free(&gc);
+}
+
+/* Another opcode, or a packet too short =
for a session id, is no probe reply=2E */
+void
+test_probe_reply_from_pack=
et_rejects(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+    stru=
ct probe_reply out =3D { 0 };
+
+    struct buffer buf =3D reply_packet(P_C=
ONTROL_V1, 1000, &gc);
+    assert_false(probe_reply_from_packet(&buf, &out=
));
+
+    buf =3D reply_packet(P_CONTROL_V2, 1000, &gc);
+    buf=2Elen =
=3D (int)SID_SIZE; /* opcode and all but one session id byte */
+    assert=
_false(probe_reply_from_packet(&buf, &out));
+
+    gc_free(&gc);
+}
+
 /* =
Deterministic RNG stubs for the weighted-selection ordering=2E rank_rng_zer=
o
  * makes the weighted draw always pick the first remaining candidate, pr=
eserving
  * order; rank_rng_fixed returns a value we set to land in a chos=
en weight slice=2E */
diff --git a/tests/unit_tests/openvpn/test_probe=2Eh =
b/tests/unit_tests/openvpn/test_probe=2Eh
index 8859ede=2E=2E730b7b9 100644=

--- a/tests/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit_tests/openv=
pn/test_probe=2Eh
@@ -77,6 +77,8 @@
 void test_probe_reply_find_missing(voi=
d **state);
 
 void test_probe_reply_find_request_tlv(void **state);
+void =
test_probe_reply_from_packet(void **state);
+void test_probe_reply_from_pac=
ket_rejects(void **state);
 
 void test_rank_responder_before_nonresponder(=
void **state);
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1747?usp=3Demail
To unsubscribe, or for help writing mail filters, vis=
it https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType:=
 newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
Gerrit-Change-Number: 1747
Gerr=
it-PatchSet: 38
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-R=
eviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Li=
ci <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=
=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
G=
errit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Steffan=
 Karger <steffan@karger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>

--0CmERf+9Nq4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici, Steffan Karger=2E </p>
<p>Le=
v Stipakov <strong>uploaded patch set #38</strong> to this change=2E</p><p>=
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">Vie=
w Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">probe: Add --server-probe to order client rem=
otes by probe<br><br>With --server-probe, a client sends a probe request to=
 its UDP remotes<br>before the first connection and reorders the connection=
 list by the<br>replies, so the best server is tried first=2E Off by defaul=
t=2E<br><br>The probe phase lives in probe_client=2Ec behind one call from =
init=2Ec=2E<br>Each remote is probed at its first resolved address, from on=
e UDP socket<br>per address family with the connection socket&#39;s options=
 (--bind-dev,<br>--mark, buffer sizes)=2E An address shared by several entr=
ies is probed<br>once and its reply credited to each=2E<br><br>A reply is a=
ccepted only from the probed address and only if it echoes<br>that probe&#3=
9;s request_id, which is random per probe=2E The probes set<br>probe_only, =
as the client never continues a handshake from a reply=2E<br><br>One wave c=
arries at most 32 probes, 5 ms apart=2E We listen until 50 ms<br>after the =
last probe or the first reply, whichever is later, and for at<br>most one s=
econd, not counting name resolution=2E On Windows the run asks<br>for a 1 m=
s timer resolution, as the default ~15=2E6 ms tick is coarser<br>than both =
intervals=2E<br><br>Left for follow-ups: binding the probe sockets like a l=
ocally bound<br>connection socket (until then probing is skipped if any rem=
ote binds),<br>round-trip time and the latency margin, control-channel wrap=
ping (until<br>then the probe only works without tls-auth/tls-crypt), and a=
 second<br>wave for remotes beyond the first=2E<br><br>Change-Id: I5a7e9e13=
b9f9548b7ff717daae2b4a9cde3c06f2<br>Signed-off-by: Lev Stipakov &lt;lev@ope=
nvpn=2Enet&gt;<br>---<br>M CMakeLists=2Etxt<br>M doc/man-sections/client-op=
tions=2Erst<br>M src/openvpn/Makefile=2Eam<br>M src/openvpn/init=2Ec<br>M s=
rc/openvpn/options=2Ec<br>M src/openvpn/options=2Eh<br>M src/openvpn/probe=
=2Ec<br>M src/openvpn/probe=2Eh<br>A src/openvpn/probe_client=2Ec<br>A src/=
openvpn/probe_client=2Eh<br>M src/openvpn/socket=2Ec<br>M src/openvpn/socke=
t=2Eh<br>M tests/unit_tests/openvpn/test_pkt=2Ec<br>M tests/unit_tests/open=
vpn/test_probe=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Eh<br>15 files=
 changed, 740 insertions(+), 2 deletions(-)<br><br></pre><pre class=3D"bloc=
ks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git =
pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/47/1747/38</pr=
e><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><=
span>diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><br><span>index=
 d9a0369=2E=2Ec72ac6c 100644</span><br><span>--- a/CMakeLists=2Etxt</span><=
br><span>+++ b/CMakeLists=2Etxt</span><br><span>@@ -350,7 +350,8 @@</span><=
br><span>         if (WIN32)</span><br><span>             target_link_libra=
ries(${target} PUBLIC</span><br><span>                 ws2_32=2Elib crypt32=
=2Elib fwpuclnt=2Elib iphlpapi=2Elib</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-                wininet=2Elib setupapi=2Elib rpcrt4=2Elib wt=
sapi32=2Elib ncrypt=2Elib bcrypt=2Elib)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                wininet=2Elib setupapi=2Elib rpcrt4=2El=
ib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                winmm=2Elib)</span><br><span>      =
   endif ()</span><br><span> </span><br><span>     endif ()</span><br><span=
>@@ -573,6 +574,8 @@</span><br><span>     src/openvpn/pool=2Eh</span><br><s=
pan>     src/openvpn/probe=2Ec</span><br><span>     src/openvpn/probe=2Eh</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    src/openvpn/probe=
_client=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    src/=
openvpn/probe_client=2Eh</span><br><span>     src/openvpn/proto=2Ec</span><=
br><span>     src/openvpn/proto=2Eh</span><br><span>     src/openvpn/proxy=
=2Ec</span><br><span>diff --git a/doc/man-sections/client-options=2Erst b/d=
oc/man-sections/client-options=2Erst</span><br><span>index 16309f9=2E=2Ec5c=
8e40 100644</span><br><span>--- a/doc/man-sections/client-options=2Erst</sp=
an><br><span>+++ b/doc/man-sections/client-options=2Erst</span><br><span>@@=
 -601,6 +601,34 @@</span><br><span>   seconds for a response before trying =
the next server=2E The default value</span><br><span>   is :code:`120`=2E T=
his timeout includes proxy and TCP connect timeouts=2E</span><br><span> </s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+--server-probe</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  Before the first connecti=
on attempt, probe the configured UDP remotes</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+  out-of-band and reorder the connection list base=
d on the replies=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  A small probe mes=
sage is sent to the first resolved address of each UDP</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+  remote, and each answering server repl=
ies with its advertised priority</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+  and weight=2E Servers that answered are tried before those t=
hat did not,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  group=
ed by priority (lowest first); within a priority group, servers are</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  picked by weighted-random=
 selection, as in DNS SRV records=2E All other</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+  remotes, including TCP ones and those behind a=
 SOCKS proxy, follow in</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+  their configured order=2E</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  The p=
robe is currently sent without control-channel wrapping, so it only</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  works against a server co=
nfigured without ``--tls-auth``,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+  ``--tls-crypt`` or ``--tls-crypt-v2``=2E Probing is skipped =
when a remote</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  bind=
s a local address (``--local``, ``--lport``, ``--bind``, or by</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+  default without ``--client``, =
``--pull`` or ``--nobind``)=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  At mos=
t 32 addresses are probed; further remotes are not=2E The probes go</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  out 5 ms apart and replie=
s are collected until 50 ms after whichever came</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+  last, the final probe sent or the first repl=
y received, so probing</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+  usually delays the first connection attempt by the time needed to</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+  resolve each remote pl=
us a few tens of milliseconds; the probing itself</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+  never takes more than one second=2E Probing=
 runs only before the first</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+  connection of the process: reconnects and SIGUSR1 restarts keep t=
he</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  probed order, a=
nd a SIGHUP restores the configured order=2E Ordering by</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  probe replaces any order that ``--re=
mote-random`` produced=2E</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span> --static-challenge args</span><br><span>   Enable s=
tatic challenge/response protocol</span><br><span> </span><br><span>diff --=
git a/src/openvpn/Makefile=2Eam b/src/openvpn/Makefile=2Eam</span><br><span=
>index 4c8edea=2E=2E1477e11 100644</span><br><span>--- a/src/openvpn/Makefi=
le=2Eam</span><br><span>+++ b/src/openvpn/Makefile=2Eam</span><br><span>@@ =
-122,6 +122,7 @@</span><br><span> 	plugin=2Ec plugin=2Eh \</span><br><span>=
 	pool=2Ec pool=2Eh \</span><br><span> 	probe=2Ec probe=2Eh \</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+	probe_client=2Ec probe_client=2E=
h \</span><br><span> 	proto=2Ec proto=2Eh \</span><br><span> 	proxy=2Ec pro=
xy=2Eh \</span><br><span> 	ps=2Ec ps=2Eh \</span><br><span>diff --git a/src=
/openvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><span>index 49fcaf6=2E=
=2E18ca9a4 100644</span><br><span>--- a/src/openvpn/init=2Ec</span><br><spa=
n>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -47,6 +47,7 @@</span><br><s=
pan> #include &quot;ssl_ncp=2Eh&quot;</span><br><span> #include &quot;tls_c=
rypt=2Eh&quot;</span><br><span> #include &quot;forward=2Eh&quot;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe_client=2E=
h&quot;</span><br><span> #include &quot;auth_token=2Eh&quot;</span><br><spa=
n> #include &quot;mss=2Eh&quot;</span><br><span> #include &quot;mudp=2Eh&qu=
ot;</span><br><span>@@ -4392,6 +4393,14 @@</span><br><span>         }</span=
><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    /* Probe configured remotes and reorder them best-first=
 (--server-probe);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
    * no-op otherwise=2E Must run before next_connection_entry() picks a re=
mote=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    clien=
t_probe_and_order_remotes(c);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    if (IS_SIG(c))</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   goto sig;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>    =
 /* Resets all values to the initial values from the config where needed */=
</span><br><span>     pre_connect_restore(&amp;c-&gt;options, &amp;c-&gt;c2=
=2Egc);</span><br><span> </span><br><span>diff --git a/src/openvpn/options=
=2Ec b/src/openvpn/options=2Ec</span><br><span>index 48e8333=2E=2Ee10d36b 1=
00644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/s=
rc/openvpn/options=2Ec</span><br><span>@@ -159,6 +159,8 @@</span><br><span>=
     &quot;                      udp6, tcp6-server, tcp6-client\n&quot;</sp=
an><br><span>     &quot;--proto-force p : only consider protocol p in list =
of connection profiles=2E\n&quot;</span><br><span>     &quot;              =
    p =3D udp or tcp\n&quot;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    &quot;--server-probe  : For client, probe the UDP remotes befo=
re connecting and\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    &quot;                  try them best-first=2E\n&quot;</span><br>=
<span>     &quot;--connect-retry n [m] : For client, number of seconds to w=
ait between\n&quot;</span><br><span>     &quot;                  connection=
 retries (default=3D%d)=2E On repeated retries\n&quot;</span><br><span>    =
 &quot;                  the wait time is exponentially increased to a maxi=
mum of m\n&quot;</span><br><span>@@ -4936,6 +4938,11 @@</span><br><span>   =
      VERIFY_PERMISSION(OPT_P_GENERAL);</span><br><span>         options-&g=
t;mtu_test =3D true;</span><br><span>     }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    else if (streq(p[0], &quot;server-probe&quot;) =
&amp;&amp; !p[1])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        VERIFY_P=
ERMISSION(OPT_P_GENERAL);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        options-&gt;server_probe =3D true;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    }</span><br><span>     else if (streq(p[0]=
, &quot;nice&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span>     =
{</span><br><span>         VERIFY_PERMISSION(OPT_P_NICE);</span><br><span>d=
iff --git a/src/openvpn/options=2Eh b/src/openvpn/options=2Eh</span><br><sp=
an>index 0112c5f=2E=2E0306a6c 100644</span><br><span>--- a/src/openvpn/opti=
ons=2Eh</span><br><span>+++ b/src/openvpn/options=2Eh</span><br><span>@@ -3=
41,6 +341,8 @@</span><br><span> </span><br><span>     bool mtu_test;</span>=
<br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool=
 server_probe; /* client: probe remotes (--server-probe) and connect best-f=
irst */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span>     bool mlock;</span><br><span> </span><br><span>     int keepalive_=
ping; /* a proxy for ping/ping-restart */</span><br><span>diff --git a/src/=
openvpn/probe=2Ec b/src/openvpn/probe=2Ec</span><br><span>index 138853d=2E=
=2E2121d74 100644</span><br><span>--- a/src/openvpn/probe=2Ec</span><br><sp=
an>+++ b/src/openvpn/probe=2Ec</span><br><span>@@ -29,6 +29,8 @@</span><br>=
<span> #include &quot;probe=2Eh&quot;</span><br><span> #include &quot;contr=
ol_msg=2Eh&quot;</span><br><span> #include &quot;integer=2Eh&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;ssl_pkt=2Eh&q=
uot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;=
session_id=2Eh&quot;</span><br><span> </span><br><span> bool</span><br><spa=
n> probe_request_write(struct buffer *buf, const struct probe_request *r)</=
span><br><span>@@ -155,6 +157,14 @@</span><br><span> }</span><br><span> </s=
pan><br><span> bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
probe_reply_from_packet(struct buffer *packet, struct probe_reply *reply)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    /* [opcode | key_id] [server sessio=
n id] [TLVs] */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
return BLEN(packet) &gt;=3D 1 + (int)SID_SIZE &amp;&amp; (*BPTR(packet) &gt=
;&gt; P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+           &amp;&amp; buf_advance(packet, 1 + SID_SIZ=
E) &amp;&amp; probe_reply_find(packet, reply);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span=
><br><span> probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint=
64_t window_secs)</span><br><span> {</span><br><span>     /* both clocks ar=
e unsigned and either may be ahead, so subtract the</span><br><span>diff --=
git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>index a=
a3f434=2E=2E2806762 100644</span><br><span>--- a/src/openvpn/probe=2Eh</spa=
n><br><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -167,6 +167,17 @=
@</span><br><span> bool probe_reply_find(struct buffer *payload, struct pro=
be_reply *reply);</span><br><span> </span><br><span> /**</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * Read the probe reply from a receive=
d datagram: a P_CONTROL_V2 packet holding</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * one=2E Which probe it answers, by request_id and s=
ource address, is for the</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * caller to check=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param=
 packet   the datagram; consumed as it is read</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * @param reply    filled with the probe reply o=
n success</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return=
 true if the datagram is a well-formed probe reply</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+bool probe_reply_from_packet(struct buffer *packet, struct p=
robe_reply *reply);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span=
>  * Is the timestamp of a probe request close enough to our own clock?</sp=
an><br><span>  *</span><br><span>  * This is how a server bounds the age of=
 the requests it answers, and with it</span><br><span>diff --git a/src/open=
vpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec</span><br><span>new fil=
e mode 100644</span><br><span>index 0000000=2E=2E4738877</span><br><span>--=
- /dev/null</span><br><span>+++ b/src/openvpn/probe_client=2Ec</span><br><s=
pan>@@ -0,0 +1,566 @@</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN -- =
An application to securely tunnel IP networks</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *             over a single TCP/UDP port, with s=
upport for SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ *             session authentication and key exchange,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *             packet encryption, =
packet authentication, and</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *             packet compression=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *  Copyright (C) 2002-2026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *  This program is free software; yo=
u can redistribute it and/or modify</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ *  it under the terms of the GNU General Public License ve=
rsion 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as publi=
shed by the Free Software Foundation=2E</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *  This program is distributed in the hope that it will be useful,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARR=
ANTY; without even the implied warranty of</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURP=
OSE=2E  See the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  =
GNU General Public License for more details=2E</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *  You should have received a copy of the GNU General Public Lic=
ense along</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with =
this program; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#include &quot;config=2Eh&quot;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#in=
clude &quot;syshead=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef _W=
IN32</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;mm=
system=2Eh&gt; /* timeBeginPeriod() */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quo=
t;probe_client=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#include &quot;openvpn=2Eh&quot;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#include &quot;probe=2Eh&quot;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#include &quot;ssl_pkt=2Eh&quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#include &quot;session_id=2Eh&quo=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;so=
cket=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#incl=
ude &quot;socket_util=2Eh&quot;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#include &quot;resolve=2Eh&quot;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#include &quot;otime=2Eh&quot;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#include &quot;fdmisc=2Eh&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;crypto=2Eh&q=
uot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;=
error=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;memdbg=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+/* Ceiling on the whole prob=
e phase, however the cut-off below falls=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#define PROBE_WINDOW_MS 1000</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* Gap between two consecutive probe transmissions=2E Prob=
es go out spread rather</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * than back to back, so a long remote list does not arrive at the firs=
t hop as</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * one burs=
t=2E The gap is not idle: replies are collected during it=2E */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_SPACING_MS 5</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* How long we keep listening after which=
ever came last, the final probe sent or</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * the first reply received=2E The first reply tells us=
 that servers are</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 answering, so the rest get that long to be comparable; with none we stop s=
oon</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * after the las=
t send instead of waiting out the window=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#define PROBE_CUTOFF_MS 50</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* Most probes sent in one wave=2E Remotes beyond it are not=
 probed and keep</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
their configured order behind the ones that answered=2E */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_WAVE_MAX 32</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/* One probe socket per address family in use=2E =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_AF_=
V4    0</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROB=
E_AF_V6    1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define=
 PROBE_AF_COUNT 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* [opcode | key_id] =
[client session id] [probe request TLV] */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TL=
V_HEADER_LEN + PROBE_REQUEST_LEN)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Wh=
ere the client probes one connection entry=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+struct probe_target</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct openvpn_sockaddr dest;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    socklen_t destlen;   /* 0: not resolved, not p=
robed */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool se=
nt;           /* probed, by its own probe or one to the same address */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint64_t request_id=
; /* of that probe; random, so a reply cannot be forged</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                          * without hav=
ing seen the probe */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+struct probe_run</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_U=
NDEFINED if that AF is unavailable */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    struct session_id client_sid;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe_request req;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    uint8_t packet[PROBE_PACKET=
_LEN];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ti=
meval last_send;          /* when the most recent probe went out */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct timeval first_re=
ply;        /* arrival of the first reply */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    bool got_reply;                    /* first_re=
ply is set */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct timeval window_end;         /* ceiling for the whole run */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_ANDROID</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    bool fd_protected[PROBE_=
AF_COUNT]; /* VPNService protect(), once per socket */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Windows wai=
ts in ~15=2E6 ms ticks by default, coarser than the 5 ms spacing</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * and the 50 ms cut-off, so a=
sk for 1 ms during the run=2E Returns whether it</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * was raised, for probe_timer_resolution_end(=
)=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_timer_resoluti=
on_begin(void)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    return timeBeginPeriod(1)=
 =3D=3D TIMERR_NOERROR;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return=
 false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+probe_timer_resolution_end(bool raised)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#ifdef _WIN32</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    if (raised)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        timeEnd=
Period(1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    (void)raised;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* dest =3D ba=
se + ms */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static vo=
id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_tv_add_ms(s=
truct timeval *dest, const struct timeval *base, long ms)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    dest-&gt;tv_sec =3D base-&gt;tv_sec + ms / 1000;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    dest-&gt;tv_usec =
=3D base-&gt;tv_usec + (ms % 1000) * 1000;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    if (dest-&gt;tv_usec &gt;=3D 1000000)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        dest-&gt;tv_sec +=3D 1;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        dest-&gt;tv_usec -=3D 10=
00000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+/* Is a strictly before b? */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+probe_tv_before(const struct timeval *a, const struct timeval =
*b)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    return (a-&gt;tv_sec !=3D b-&g=
t;tv_sec) ? (a-&gt;tv_sec &lt; b-&gt;tv_sec) : (a-&gt;tv_usec &lt; b-&gt;tv=
_usec);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/* af is an int so callers can pass addrinfo::ai_=
family without a narrowing</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * conversion=2E */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+static int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+pr=
obe_af_index(int af)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return (af =
=3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Can this=
 entry be probed? Only a direct UDP remote can answer=2E CE_DISABLED</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * entries are skipped by =
next_connection_entry(), so probing them would rank a</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * remote we are never going to use=2E */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+probe_eligible(const struct=
 connection_entry *ce)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return ce-&=
gt;remote &amp;&amp; proto_is_udp(ce-&gt;proto) &amp;&amp; !ce-&gt;socks_pr=
oxy_server</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
  &amp;&amp; !(ce-&gt;flags &amp; CE_DISABLED);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Send t=
 its probe, under a fresh random request_id=2E The packet is the</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * plaintext</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *   [opcode | key_id=3D0] [client se=
ssion id] [probe request TLV]</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * that tls_wrap_control_v2_standalone() builds on the server, mi=
nus the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * control-c=
hannel wrapping, which is a follow-up=2E */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+probe_send(struct probe_run *run, struct probe_target *t)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    const int af =3D probe_af_index(t-&=
gt;dest=2Eaddr=2Esa=2Esa_family);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    const socket_descriptor_t sd =3D run-&gt;sd[af];</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (sd =3D=3D SOCKET_UND=
EFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        return false; /* f=
amily not probed, see probe_sockets_open() */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#ifdef TARGET_ANDROID</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    /* Keep the probe out of an active tunnel, as the connect=
ion socket is=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
  * protect_fd_nonlocal() declines a local peer, so only a non-local one</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+     * actually protec=
ts the socket and may latch the flag=2E */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    if (!run-&gt;fd_protected[af] &amp;&amp; !addr_l=
ocal(&amp;t-&gt;dest=2Eaddr=2Esa))</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        protect_fd_nonlocal(sd, &amp;t-&gt;dest=2Eaddr=2Esa);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        run-&gt;fd_protected[af]=
 =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct buffer probe;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    buf_set_write(&amp;probe, run-&gt;packet, size=
of(run-&gt;packet));</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    if (!rand_bytes((uint8_t *)&amp;t-&gt;request_id, sizeof(t-&gt;request=
_id)))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;se=
rver-probe: no randomness available for a probe&quot;);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        return false;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    run-&gt;req=2Erequest_id =3D t-&gt;request_id;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the packet is=
 fixed-size, so its length is the constant PROBE_PACKET_LEN */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    if (!buf_write_u8(&amp;probe=
, (uint8_t)(P_CONTROL_V2 &lt;&lt; P_OPCODE_SHIFT))</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        || !session_id_write(&amp;run-&gt;cl=
ient_sid, &amp;probe) || !probe_request_write(&amp;probe, &amp;run-&gt;req)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        || BLEN(&am=
p;probe) !=3D (int)PROBE_PACKET_LEN</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        || sendto(sd, (const char *)BPTR(&amp;probe), PROBE=
_PACKET_LEN, 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
              (const struct sockaddr *)&amp;t-&gt;dest, t-&gt;destlen)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+               &lt; 0)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-pro=
be: probe send failed&quot;);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        return false;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  openvpn_gettimeofday(&amp;run-&gt;last_send, NULL);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return true;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Ope=
n a probe socket for each address family in use, with the socket options</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * of the connection s=
ocket=2E Returns the number of sockets opened=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static int</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+probe_sockets_open(struct probe_run *run, const bo=
ol need[PROBE_AF_COUNT], const struct options *o)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    static const int families[PROBE_AF_COUNT] =3D { AF_INET, AF=
_INET6 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const =
struct socket_buffer_size sbs =3D { =2Ercvbuf =3D o-&gt;rcvbuf, =2Esndbuf =
=3D o-&gt;sndbuf };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    int opened =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =
=3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (!need[i])</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        run-&gt=
;sd[i] =3D create_socket_udp_configured((sa_family_t)families[i], o-&gt;soc=
kflags, &amp;sbs,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                                                o-&gt;mark, o-&gt;bind_dev,=
 NULL, false, true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: no usabl=
e %s socket, not probing %s remotes&quot;,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                addr_family_name(families[i]), addr_=
family_name(families[i]));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            continue;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       opened++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return opened=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+probe_sockets_close(struct probe_run *run)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (run-&gt;sd[i] !=3D SOCKET_UND=
EFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            openvpn_cl=
ose_socket(run-&gt;sd[i]);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            run-&gt;sd[i] =3D SOCKET_UNDEFINED;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+/* Record a received datag=
ram if it answers one of our probes from the address</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * that probe went to=2E Several entries =
can resolve to that address; each takes</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * the reply=2E Returns how many entries it answered=2E=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_handle_reply(struct=
 probe_run *run, const uint8_t *data, int len,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                   const struct openvpn_sockaddr=
 *from, const struct probe_target *targets,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                   struct probe_result *results, in=
t n)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    buf_set_read(&amp;buf, dat=
a, (size_t)len);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct probe_reply reply;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    if (!probe_reply_from_packet(&amp;buf, &amp;reply))</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        return 0;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /*=
 Entries sharing a probe carry its request_id, so they all match=2E */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    int answered =3D 0;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int j =3D 0=
; j &lt; n; j++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (targe=
ts[j]=2Esent &amp;&amp; !results[j]=2Eresponded &amp;&amp; targets[j]=2Ereq=
uest_id =3D=3D reply=2Erequest_id</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            &amp;&amp; addr_port_match(from, &amp;targets[j]=
=2Edest))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            results[=
j]=2Eresponded =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            results[j]=2Ereply =3D reply;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            answered++;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    if (answered &amp;&amp; !run-&gt;got_reply)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        openvpn_gettimeofday(&amp;run-&gt;first_reply,=
 NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        run-=
&gt;got_reply =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return=
 answered;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+/* Receive replies until deadline, counting do=
wn *pending, the entries still</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * waiting for an answer=2E With stop_when_done, also return onc=
e it reaches 0=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_r=
eceive_until(struct probe_run *run, const struct timeval *deadline,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                    const s=
truct probe_target *targets, struct probe_result *results, int n,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                    int *pend=
ing, bool stop_when_done)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    while (!=
stop_when_done || *pending &gt; 0)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        struct timeval tnow, timeout;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        openvpn_gettimeofday(&amp;tnow, NULL);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        if (!probe_tv_before(=
&amp;tnow, deadline))</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        tv_delta(&=
amp;timeout, &amp;tnow, deadline);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    fd_set readfds;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        FD_ZERO(&amp;readfds);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        socket_descriptor_t maxsd =3D 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; PROBE_AF=
_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (r=
un-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                openvpn_fd_set(run-&gt;sd[i], &amp;readfds);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                if (run-=
&gt;sd[i] &gt; maxsd)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                    maxsd =3D run-&gt;sd[i];</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (openvpn_select(maxsd + 1, &amp;readfds, NULL, NULL, &amp=
;timeout) &lt;=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   return; /* deadline reached, or error */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            if (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED ||=
 !FD_ISSET(run-&gt;sd[i], &amp;readfds))</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                continue;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            /* A reply may carry TLVs we do not know yet and=
 must skip, so take</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
             * up to a control channel packet=2E One byte more tells a long=
er,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             * t=
runcated datagram apart, which we cannot read and drop=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            uint8_t data[TLS_CHANN=
EL_BUF_SIZE + 1];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          struct openvpn_sockaddr from;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            socklen_t fromlen =3D sizeof(from);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            int len =3D (in=
t)recvfrom(run-&gt;sd[i], (char *)data, (int)sizeof(data), 0,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                                 =
   (struct sockaddr *)&amp;from, &amp;fromlen);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            if (len &gt; 0 &amp;&amp; len &lt;=
=3D TLS_CHANNEL_BUF_SIZE)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                *pending -=3D probe_handle_reply(run, data, len, &amp;from,=
 targets, results, n);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+/* Send one wave of probes PROBE_SPACING_MS apart, collecting re=
plies in the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * gaps=
, then listen until PROBE_CUTOFF_MS after whichever came last, the final</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * probe sent or the f=
irst reply received, never past the window=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+probe_wave(struct probe_run *run, struct probe_target =
*targets, struct probe_result *results, int n,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+           const struct signal_info *sig)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    int probes =3D 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    int pending =3D 0;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; n &amp;&a=
mp; !sig-&gt;signal_received; i++)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (targets[i]=2Edestlen =3D=3D 0)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            continue;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        /* An address several entries resolve to is probed once; the =
others</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * sh=
are its probe and its reply, which may already be in=2E */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        int owner =3D -1;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        for (int j =3D 0; j &l=
t; i &amp;&amp; owner &lt; 0; j++)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            owner =3D (targets[j]=2Esent &amp;&amp; addr_port_match(&a=
mp;targets[j]=2Edest, &amp;targets[i]=2Edest)) ? j : -1;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        if (owner &gt;=3D 0)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            targets[i]=2Esent =3D true;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            targets[i]=2Erequ=
est_id =3D targets[owner]=2Erequest_id;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            results[i]=2Eresponded =3D results[owner]=
=2Eresponded;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      results[i]=2Ereply =3D results[owner]=2Ereply;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            pending +=3D results[i]=2Eres=
ponded ? 0 : 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (=
probes =3D=3D PROBE_WAVE_MAX || !probe_send(run, &amp;targets[i]))</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        probes++;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        targets[i]=2Esent =3D true;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        pending++;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        struct timeval gap_end;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        probe_tv_add_ms(&amp;gap_end, &a=
mp;run-&gt;last_send, PROBE_SPACING_MS);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        if (probe_tv_before(&amp;run-&gt;window_end, &=
amp;gap_end))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            gap_=
end =3D run-&gt;window_end;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      probe_receive_until(run, &amp;gap_end, targets, results, n, &amp;pend=
ing, false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    /* The first reply moves the cut-off=
 out, so listen again only if it</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+     * arrived meanwhile=2E */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    while (pending &gt; 0 &amp;&amp; !sig-&gt;signa=
l_received)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        const struct t=
imeval *anchor =3D &amp;run-&gt;last_send;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        if (run-&gt;got_reply &amp;&amp; probe_tv_be=
fore(anchor, &amp;run-&gt;first_reply))</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            anchor =3D &amp;run-&gt;first_reply;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        struct timeval deadline, tnow;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        probe_tv_add_ms(&am=
p;deadline, anchor, PROBE_CUTOFF_MS);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        if (probe_tv_before(&amp;run-&gt;window_end, &amp=
;deadline))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            deadli=
ne =3D run-&gt;window_end;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     openvpn_gettimeofday(&amp;tnow, NULL);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        if (!probe_tv_before(&amp;tnow, &amp;deadli=
ne))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            break;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        const bool had_reply =3D run=
-&gt;got_reply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    probe_receive_until(run, &amp;deadline, targets, results, n, &amp;pendi=
ng, true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        i=
f (run-&gt;got_reply =3D=3D had_reply)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            break;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* Permute the connection list so entries appear in r=
anked order=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
atic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_appl=
y_order(struct connection_list *l, const struct probe_result *ranked,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                  struct =
gc_arena *gc)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct connection_en=
try **reordered =3D gc_malloc(sizeof(*reordered) * (size_t)l-&gt;len, false=
, gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int =
i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      reordered[i] =3D l-&gt;array[ranked[i]=2Eindex];</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    memcpy(l-&gt;array, reordered, sizeof(*l-&gt;array=
) * (size_t)l-&gt;len);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+client_probe_and_order_remotes(struct context *c=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    /* Probe only once, before the f=
irst connection attempt=2E */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    if (!c-&gt;options=2Eserver_probe || !c-&gt;first_time)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    struct connection_list *l =3D c-&gt;options=2Econnection_list;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!l || l-&gt;len &lt=
;=3D 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        return; /* nothing=
 to choose between */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    /* The probe sockets are no=
t bound to a local address yet, so a remote whose</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+     * connection socket is would be probed f=
rom a different source=2E */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        const struct connection_entry *ce =3D l-&gt;arr=
ay[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (p=
robe_eligible(ce) &amp;&amp; ce-&gt;bind_local)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            msg(M_INFO, &quot;server-probe: %s:%s binds a=
 local address (--local, --lport, --bind,&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                        &quot; or no --client/-=
-pull/--nobind); not probing, using configured order&quot;,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;remote, ce-&=
gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_run run =3D =
{ =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe_target *targets =3D gc_m=
alloc(sizeof(*targets) * (size_t)l-&gt;len, true, &amp;gc);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    struct probe_result *results =
=3D gc_malloc(sizeof(*results) * (size_t)l-&gt;len, true, &amp;gc);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    /* Resolve every remote first, so only the=
 address families in use get a</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+     * probe socket=2E ce-&gt;af honours a udp4/udp6 remote, as =
the connection does=2E */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    bool need_af[PROBE_AF_COUNT] =3D { false, false };</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt=
;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        results[i]=2Ein=
dex =3D i;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        const struct connect=
ion_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        if (!probe_eligible(ce) || c-&gt;sig-&gt;signal_recei=
ved)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            continue;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        struct addrinfo *ai =3D N=
ULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        int sta=
tus =3D openvpn_getaddrinfo(GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DA=
TAGRAM,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
                             ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;si=
g, ce-&gt;af, &amp;ai);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        if (status !=3D 0 || !ai)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            msg(D_LOW, &quot;server-probe: %s:%s: could not resolve=
&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            continue;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        /* the first address, as getaddrinfo() ordered them=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        memcpy(&=
amp;targets[i]=2Edest, ai-&gt;ai_addr, ai-&gt;ai_addrlen);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        targets[i]=2Edestlen =3D (so=
cklen_t)ai-&gt;ai_addrlen;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        need_af[probe_af_index(ai-&gt;ai_family)] =3D true;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        freeaddrinfo(ai);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    /* All probes carry the same session id and timesta=
mp, taken after</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
 * resolution so a slow resolver cannot make it stale; only the request_id<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * differs=2E We=
 never continue a handshake from a reply, so ask for a probe</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+     * only: the server then answe=
rs connect_lifetime 0, and it does not mean</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+     * the connection is refused=2E */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    update_time();</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    session_id_random(&amp;run=2E=
client_sid);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    run=
=2Ereq =3D (struct probe_request){ =2Etimestamp =3D (uint64_t)now,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                            =
          =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY };</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (c-&gt;sig-&gt;signal_received || probe_sockets_ope=
n(&amp;run, need_af, &amp;c-&gt;options) =3D=3D 0)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: nothing to probe; u=
sing configured order&quot;);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        return;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct timeval st=
art;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    openvpn_get=
timeofday(&amp;start, NULL);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    probe_tv_add_ms(&amp;run=2Ewindow_end, &amp;start, PROBE_WINDO=
W_MS);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    const bool timer_raised =3D =
probe_timer_resolution_begin();</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    probe_wave(&amp;run, targets, results, l-&gt;len, c-&gt;sig=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_timer_r=
esolution_end(timer_raised);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    probe_sockets_close(&amp;run);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (c-&gt;sig-&gt;signal_received)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        gc_free(&amp;gc);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  /* Log each remote&#39;s outcome while results[i] still maps to array[i]=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int probe=
d =3D 0, responded =3D 0, unprobed =3D 0;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        const struct connection_entry *ce=
 =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (results[i]=2Eresponded)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            responded++;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:%s answered (prio=
rity %d, weight %d)&quot;, ce-&gt;remote,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                ce-&gt;remote_port, results[i]=2Erepl=
y=2Epriority, results[i]=2Ereply=2Eweight);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        else if (targets[i]=2Esent)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:%s did no=
t answer&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        probed +=3D targets[i]=2Esent ? 1 : 0;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        unprobed +=3D (t=
argets[i]=2Edestlen &amp;&amp; !targets[i]=2Esent) ? 1 : 0;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    if (unprobed)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        msg(D_LOW, &quot;server-probe: %d remote(s) not probed (n=
o usable socket, or beyond %d probes)&quot;,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            unprobed, PROBE_WAVE_MAX);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    /* Rank best-first and reorder the connection list according=
ly=2E Without a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
 * round-trip time every responder is a candidate, so the margin is moot=2E=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_r=
esults(results, l-&gt;len, -1, get_random);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    probe_apply_order(l, results, &amp;gc);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    msg(M_INFO, &quot;server-probe: %d of %d p=
robed remote(s) answered; %s&quot;, responded, probed,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        responded ? &quot;connecting bes=
t-first&quot; : &quot;keeping the configured order&quot;);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;l=
en; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;=
server-probe:   %d=2E %s:%s&quot;, i + 1, l-&gt;array[i]-&gt;remote,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            l-&gt;array[i]=
-&gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/s=
rc/openvpn/probe_client=2Eh b/src/openvpn/probe_client=2Eh</span><br><span>=
new file mode 100644</span><br><span>index 0000000=2E=2Ead3a658</span><br><=
span>--- /dev/null</span><br><span>+++ b/src/openvpn/probe_client=2Eh</span=
><br><span>@@ -0,0 +1,44 @@</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenV=
PN -- An application to securely tunnel IP networks</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *             over a single TCP/UDP port=
, with support for SSL/TLS-based</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *             session authentication and key exchange,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *             packet encr=
yption, packet authentication, and</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ *             packet compression=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *  Copyright (C) 2002-2026 OpenVPN Inc &lt;sales@openvpn=
=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This program is free s=
oftware; you can redistribute it and/or modify</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *  it under the terms of the GNU General Public=
 License version 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*  as published by the Free Software Foundation=2E</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ *  This program is distributed in the hope that it will be u=
seful,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHO=
UT ANY WARRANTY; without even the implied warranty of</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PART=
ICULAR PURPOSE=2E  See the</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *  GNU General Public License for more details=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *  You should have received a copy of the GNU General=
 Public License along</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ *  with this program; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&=
gt;=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * @file</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * Client-side server-probe phase: before connecting, optionally probe the<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * configured remote=
s with a P_CONTROL_V2 probe request and order them</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * best-first, so the connection loop tries =
the most suitable server first=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef PROBE_CLIENT_=
H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_CLIE=
NT_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+struct context;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * Probe the configured UDP remotes and reorder the connection list best-=
first=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * Does nothing unless --ser=
ver-probe is enabled=2E On any failure (or if no</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * server answers), the configured remote orde=
r is left unchanged and the</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * normal connection sequence proceeds=2E</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+void client_probe_and_order_remotes(struct context *c);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#endif /* PROBE_CLIENT_H */</span><br><span>=
diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</span><br><spa=
n>index 27b4236=2E=2Ee9f129f 100644</span><br><span>--- a/src/openvpn/socke=
t=2Ec</span><br><span>+++ b/src/openvpn/socket=2Ec</span><br><span>@@ -374,=
7 +374,7 @@</span><br><span> }</span><br><span> </span><br><span> #ifdef TA=
RGET_ANDROID</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static vo=
id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><s=
pan> protect_fd_nonlocal(int fd, const struct sockaddr *addr)</span><br><sp=
an> {</span><br><span>     if (!management)</span><br><span>diff --git a/sr=
c/openvpn/socket=2Eh b/src/openvpn/socket=2Eh</span><br><span>index cc9519b=
=2E=2E75f8191 100644</span><br><span>--- a/src/openvpn/socket=2Eh</span><br=
><span>+++ b/src/openvpn/socket=2Eh</span><br><span>@@ -373,6 +373,12 @@</s=
pan><br><span> void sd_close(socket_descriptor_t *sd);</span><br><span> #en=
dif</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#ifdef TARGET_ANDROID</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/* Hand fd to the VPNService API to keep it out of the tunnel; a no-op =
for a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * local addr=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void protect_=
fd_nonlocal(int fd, const struct sockaddr *addr);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span> void bad_address_length(int actual, int =
expected);</span><br><span> </span><br><span> /* IPV4_INVALID_ADDR: returne=
d by link_socket_current_remote()</span><br><span>diff --git a/tests/unit_t=
ests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br=
><span>index 2d95065=2E=2E8b5bc22 100644</span><br><span>--- a/tests/unit_t=
ests/openvpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/te=
st_pkt=2Ec</span><br><span>@@ -987,6 +987,8 @@</span><br><span>         cmo=
cka_unit_test(test_probe_reply_find_rejects_unknown_mandatory),</span><br><=
span>         cmocka_unit_test(test_probe_reply_find_missing),</span><br><s=
pan>         cmocka_unit_test(test_probe_reply_find_request_tlv),</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test=
_probe_reply_from_packet),</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        cmocka_unit_test(test_probe_reply_from_packet_rejects),</spa=
n><br><span>         cmocka_unit_test(test_rank_responder_before_nonrespond=
er),</span><br><span>         cmocka_unit_test(test_rank_by_priority),</spa=
n><br><span>         cmocka_unit_test(test_rank_candidate_band),</span><br>=
<span>diff --git a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tes=
ts/openvpn/test_probe=2Ec</span><br><span>index 594132a=2E=2E104f72f7 10064=
4</span><br><span>--- a/tests/unit_tests/openvpn/test_probe=2Ec</span><br><=
span>+++ b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>@@ -33,6=
 +33,8 @@</span><br><span> </span><br><span> #include &quot;control_msg=2Eh=
&quot;</span><br><span> #include &quot;probe=2Eh&quot;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#include &quot;ssl_pkt=2Eh&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;session_id=
=2Eh&quot;</span><br><span> #include &quot;test_common=2Eh&quot;</span><br>=
<span> #include &quot;test_probe=2Eh&quot;</span><br><span> </span><br><spa=
n>@@ -682,6 +684,51 @@</span><br><span>     gc_free(&amp;gc);</span><br><sp=
an> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/* A reply packet as a server sends it: [opcode | key_id] [session id] =
[reply TLV]=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
atic struct buffer</span><br><span style=3D"color: hsl(120, 100%, 40%);">+r=
eply_packet(uint8_t opcode, uint64_t request_id, struct gc_arena *gc)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf_gc(12=
8, gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const st=
ruct session_id sid =3D { { 1, 2, 3, 4, 5, 6, 7, 8 } };</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    const struct probe_reply reply =3D =
{ =2Erequest_id =3D request_id, =2Epriority =3D 3 };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_write_u8(&amp;buf, (u=
int8_t)(opcode &lt;&lt; P_OPCODE_SHIFT)));</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_true(session_id_write(&amp;sid, &amp;buf)=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(p=
robe_reply_write(&amp;buf, &amp;reply));</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    return buf;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A reply packet is=
 read with its request_id and values=2E */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+test_probe_reply_from_packet(void **state)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct probe_reply out =3D { 0 };</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct buffer buf =3D reply_packet(P_CONTR=
OL_V2, 1003, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_true(probe_reply_from_packet(&amp;buf, &amp;out));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(out=2Erequest_=
id =3D=3D 1003);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_int_equal(out=2Epriority, 3);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/* Another opcode, or a packet too s=
hort for a session id, is no probe reply=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+test_probe_reply_from_packet_rejects(void **state)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    struct probe_reply out =3D { =
0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D reply_pa=
cket(P_CONTROL_V1, 1000, &amp;gc);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_false(probe_reply_from_packet(&amp;buf, &amp;out)=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    buf =3D reply_packet(P_CONTROL_V=
2, 1000, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   buf=2Elen =3D (int)SID_SIZE; /* opcode and all but one session id byte *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(p=
robe_reply_from_packet(&amp;buf, &amp;out));</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span> /* Deterministic RNG stubs for the weighted-selection ordering=2E r=
ank_rng_zero</span><br><span>  * makes the weighted draw always pick the fi=
rst remaining candidate, preserving</span><br><span>  * order; rank_rng_fix=
ed returns a value we set to land in a chosen weight slice=2E */</span><br>=
<span>diff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/tests/unit_tes=
ts/openvpn/test_probe=2Eh</span><br><span>index 8859ede=2E=2E730b7b9 100644=
</span><br><span>--- a/tests/unit_tests/openvpn/test_probe=2Eh</span><br><s=
pan>+++ b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>@@ -77,6 =
+77,8 @@</span><br><span> void test_probe_reply_find_missing(void **state);=
</span><br><span> </span><br><span> void test_probe_reply_find_request_tlv(=
void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void =
test_probe_reply_from_packet(void **state);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+void test_probe_reply_from_packet_rejects(void **st=
ate);</span><br><span> </span><br><span> void test_rank_responder_before_no=
nresponder(void **state);</span><br></pre><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">change 1747</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"displa=
y:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit=
-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5a7e=
9e13b9f9548b7ff717daae2b4a9cde3c06f2 </div>
<div style=3D"display:none"> Ge=
rrit-Change-Number: 1747 </div>
<div style=3D"display:none"> Gerrit-PatchSe=
t: 38 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;ls=
tipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@kar=
ger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;steffan@karg=
er=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--0CmERf+9Nq4=--


--===============3248904999219484342==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3248904999219484342==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3248904999219484342==--

