Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D04606BE9F
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BrmEN39k;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Om3hl73C;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SoVmJ0O1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XP2PUgmP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=srNdGixv0D1scwgny29clgzfdAEHeK1/7fAiRX3Dmwo=; b=BrmEN39kg5doI1wJgLVkS5UY7X
	0lHI/rsoV2DAFXPA0w6u80DX6c1MrIe68KFqEI5wXaqGHOqn9sGMudr2UpeLiAXVf8XhZ7lCt4CeN
	sKF5cJ1byXYxI/ysgR9ZnPM4uu05gI9xnpi7yom2k3nxFMIvidBqQon1rAMlb4t232p0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg2RA-000000007Y4-0x8o;
	Tue, 22 Dec 2026 16:10:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg2R7-000000007Wc-0ovU
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:10:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7UuVj8+9KhAaiWdgg5EFlYuU7ScqAU5cExmDPg8lBc8=; b=Om3hl73Cn7hRnU8AxzFDBdLg11
 uwtlIu7DX2LoR4oSO5GaRD6S8/5klkVydbzAHAjPClihsKpgSKq92SVSx/rc4zhRljIRiRc8ZwP5l
 qYePg5zsCRpXxYVwNUUJaKg7blmjkP4/P91u6T7PToq08yP2dim3dzJ1MK737zn7nEyA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7UuVj8+9KhAaiWdgg5EFlYuU7ScqAU5cExmDPg8lBc8=; b=SoVmJ0O11zmSLdE+PKdBMS1DV+
 ij3Xahji6C8MYcNJSCUaiAJKJCayuEX5QvzLAnFfioep6RhpSBjzrq9EKvm8EWCXTDr5v5jdeGdew
 43srRhVU6TU+owyoihHq/VTbovLYdMBwwBMgmmK54bd7RV/Lx6BwZq6a0PUd1HgZZL3Q=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg2Qk-000000005mN-2xrn for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:09:48 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4ec2f1f8ebcso503084f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 08:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797955772; x=1798560572; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7UuVj8+9KhAaiWdgg5EFlYuU7ScqAU5cExmDPg8lBc8=;
 b=XP2PUgmPC/wM6dVSrGI1A/hyLfeHhso4ca/guAfImL8A6kfkhyLl4HkCwHK4HFgiCo
 Cfj+HDuOJoi5D7Bv9byL9rJeOYRctKGPOzXlXAb+6ON839iFnwS/d2FOF7x6axptdP+j
 CnA9MHw5thpMXJP8llgB6MraEqMkHzucN7xxQuv42VxAW11dKQWPbcnYSGuDa02DiUkt
 qtYtB5zW8fcr5uYlMcrv8ZCzv+WtLOGw/3GI7RtRWbsMCT+glpCfy1gW3T4FZp4AUaSU
 +OjKS0GSqLCGZMhy1LMQsFS3FWMVgB75frz7dxT6FHlEfhQw8j3bpxv2d0mrWFaKo7aw
 GBDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797955772; x=1798560572;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=7UuVj8+9KhAaiWdgg5EFlYuU7ScqAU5cExmDPg8lBc8=;
 b=rL2oLE4NB0jQLELiFJHrpZ+heHu+G5su+Py4DVFYlqNkFvfB/g5rhSLedKypWts5NB
 XUn0ALQ3GC4sL2iKOWqa41Wk+kH1J/OFT48xNU5vNe4aS+X+BA/MX5ZbnDrgL0MRg5lu
 PTK+aBHvaL1K7TuKTMkJgCLdo6XwgX63kB3teZXXMp2aIR7RM3kMfabWvLVyvIaJDhrZ
 ksXEQWCmIW2Px/wrJCsOYsn2OVgkhtr4iKiwRwfl9em57fxwItFSmgL+jfgpifysmsMO
 +8KHWEMs2pTFzNpybDYmNa41mzEOiEbmJ1NYbZ+zGN234uB6iFc9XLadxPP+XFjAFWom
 K0Cg==
X-Gm-Message-State: AB4q+uHbnRMuOHqZ9aqQA4kLTK2ou3fMfO42Em6hzA8RKx1Tf1Tr3Qh/
 TGtMX8X/ozC8hwEazl6yWZxebHYDBrNfohoT7f8GxL/vvy25N5Mwz1xhBqCIQp5gv2/iMoSdfsp
 zR/tb5pBrhdvkhUUYZF6p3n8Hqt/m9MU6m2cFV2tNt1ossbQDZwoJLmPA9/YmvJOHYJyt
X-Gm-Gg: AZFdTZeofUlxeoTPQLetuZqjaNo8J/O9jMOxd+/Wxv2mRwGjGLlo9/UlqZqClEdJdFp
 MOI32jmi0CCoPKs0sZoIXMvD5U/VFO6cGM7z7MC9rCiwCszUwRPFLKZbnJgXHrpTTrj4DK4i9Ab
 dgRU6HWATsGiBf5NUwgjPDwTM5FeeydF8dQ+DTypVtq8M8kzwIy4A1UjRhEg0bCL1aT4fralYDG
 HPa2zqQFBaaBfN/2p+OFb6bebZdbKPwAHO0kgZxeDACfvVtIYTSrgQ5a2TM9JmOQFa4JdJfh/bX
 /iyZZ9PQlyDTmdOcpS6jwQuee5McsrNnMXelTncStFhBufMHd62LNjLkm8ooONyaX0kZm/W8jF2
 bFFovavAoIh/iadU16TS7rZqfKH9NnWnvK0hO9wp+rwtLM5+3Gp5MPCgchNgtBY5X/3btcLQAvk
 J0C3fpF2Kl9DS7iZfOLr3fDsWP9tSoPGGt0h026Gl5k7kdKpymP+MMSb5YdEBHqKzQctRoKhweN
 JdkVX+gB0EEU+NmxhPSfZbJ7aAt/Cl5+ss6KX7c+2T0dDzm8W663RtKLdNxbhTqEnw/8dn4RZCQ
 7dmJD4AIfJKva9YSdoSGrpuNE5OH8kHhieti3R1PShlT350hRm55JCphz7PigtrEa8sngtaP0A1
 w4jqIergYSsyWz2y23LELkE9pUOauz6ES24AIb56iuVe25vPCqY+bIriE8ZWQQuep4JKOeFCVen
 5Mme73PrqZZyTmLmGtFpEyTJkXxslFvNwqKmSdBg==
X-Received: by 2002:a5d:5f89:0:b0:4b3:e605:15d6 with SMTP id
 ffacd0b85a97d-4f00e1e8c27mr5094730f8f.55.1797955771224; 
 Tue, 22 Dec 2026 08:09:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0bcc1ee7bsm4399856f8f.8.2026.12.22.08.09.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:09:30 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 16:09:28 +0000
To: Ralf Lici <ralf@mandelbit.com>, Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 42
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: 70fa438a56b3234ab26db003c47d0c9a5ebd02f6
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d7f0078ad5bb1b47366d04af41c40e658db8abe2-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg2Qk-000000005mN-2xrn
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
Content-Type: multipart/mixed; boundary="===============7629617995712117129=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7629617995712117129==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Zzp1M33KK6Q="; charset=UTF-8

--Zzp1M33KK6Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
, Steffan Karger=2E

Hello Arne Schwabe, Ralf Lici, Steffan Karger, 

I'd l=
ike you to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1747?usp=3Demail

to look at the new patch set (#42)=2E
=

The following approvals got outdated and were removed:
Code-Review+2 by St=
effan Karger

The change is no longer submittable: Code-Review and checks~C=
hecksSubmitRule are unsatisfied now=2E


Change subject: probe: Add --serve=
r-probe to order client remotes by probe
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Add --server-probe to order client remo=
tes by probe

With --server-probe, a client sends a probe request to its UD=
P remotes
before the first connection and reorders the connection list by t=
he
replies, so the best server is tried first=2E Off by default=2E

The pro=
be phase lives in probe_client=2Ec behind one call from init=2Ec=2E
Each re=
mote is probed at its first resolved address, from one UDP socket
per addre=
ss family with the connection socket's options (--bind-dev,
--mark, socket =
flags, buffer sizes)=2E Entries that resolve to the same
address and port s=
hare one probe and its reply=2E

A reply is accepted only from the probed a=
ddress and port, and only if
it echoes that probe's request_id, which is ra=
ndom per probe=2E The probes
set probe_only, as the client never continues =
a handshake from a reply=2E

probe_reply_from_packet() goes into ssl_pkt=2E=
c with the other packet
framing, and the reply checks into probe_reply_answ=
ers() in probe=2Ec, so
both can be unit tested=2E

--server-probe is reject=
ed with --tls-server=2E Probing is skipped while
any UDP remote uses --tls-=
auth, --tls-crypt or --tls-crypt-v2, until the
probes are wrapped, and with=
 --ip-remote-hint or --remote-random-hostname=2E

One wave carries at most =
32 probes, 5 ms apart=2E We wait for the first
reply, then listen until 50 =
ms after it, or after the last probe if that
was sent later=2E The whole ru=
n never takes more than half a second=2E On
Windows the run asks for a 1 ms=
 timer resolution, as the default ~15=2E6 ms
tick is coarser than both inte=
rvals; CMake now links winmm for that, as
autotools already did=2E

A conne=
ction list is probed once, also when no server answered:
reconnects and SIG=
USR1 keep the probed order, a SIGHUP probes the
reloaded list again=2E

Sma=
ll helpers: openvpn_fd_isset() in fdmisc=2Eh, the counterpart of
openvpn_fd=
_set() without a sign conversion, and protect_fd_nonlocal() is
exported so =
the probe sockets on Android stay out of the tunnel=2E

Left for follow-ups=
: binding the probe sockets like a locally bound
connection socket (until t=
hen probing is skipped if any remote binds),
round-trip time and the latenc=
y margin, control-channel wrapping, a
second wave for remotes beyond the fi=
rst, and continuing the handshake
from the CONTROL_V2 replies without HARD_=
RESETs=2E

Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
Signed-off-=
by: Lev Stipakov <lev@openvpn=2Enet>
---
M CMakeLists=2Etxt
M doc/man-secti=
ons/client-options=2Erst
M src/openvpn/Makefile=2Eam
M src/openvpn/fdmisc=
=2Eh
M src/openvpn/init=2Ec
M src/openvpn/options=2Ec
M src/openvpn/options=
=2Eh
M src/openvpn/probe=2Ec
M src/openvpn/probe=2Eh
A src/openvpn/probe_cl=
ient=2Ec
A src/openvpn/probe_client=2Eh
M src/openvpn/socket=2Ec
M src/open=
vpn/socket=2Eh
M src/openvpn/ssl_pkt=2Ec
M src/openvpn/ssl_pkt=2Eh
M tests/=
unit_tests/openvpn/test_pkt=2Ec
M tests/unit_tests/openvpn/test_probe=2Ec
M=
 tests/unit_tests/openvpn/test_probe=2Eh
18 files changed, 907 insertions(+=
), 2 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn r=
efs/changes/47/1747/42

diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
in=
dex 97aa81b=2E=2E81d100c 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Et=
xt
@@ -358,7 +358,8 @@
         if (WIN32)
             target_link_librari=
es(${target} PUBLIC
                 ws2_32=2Elib crypt32=2Elib fwpuclnt=2E=
lib iphlpapi=2Elib
-                wininet=2Elib setupapi=2Elib rpcrt4=2El=
ib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib)
+                wininet=2Elib=
 setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib
+    =
            winmm=2Elib)
         endif ()
 
     endif ()
@@ -581,6 +582,8=
 @@
     src/openvpn/pool=2Eh
     src/openvpn/probe=2Ec
     src/openvpn/p=
robe=2Eh
+    src/openvpn/probe_client=2Ec
+    src/openvpn/probe_client=2E=
h
     src/openvpn/proto=2Ec
     src/openvpn/proto=2Eh
     src/openvpn/pr=
oxy=2Ec
diff --git a/doc/man-sections/client-options=2Erst b/doc/man-sectio=
ns/client-options=2Erst
index 16309f9=2E=2E4960308 100644
--- a/doc/man-sec=
tions/client-options=2Erst
+++ b/doc/man-sections/client-options=2Erst
@@ -=
601,6 +601,37 @@
   seconds for a response before trying the next server=2E=
 The default value
   is :code:`120`=2E This timeout includes proxy and TCP=
 connect timeouts=2E
 
+--server-probe
+  Before the first connection attem=
pt, probe the configured UDP remotes
+  out-of-band and reorder the connect=
ion list based on the replies=2E
+
+  A small probe message is sent to the =
first resolved address of each UDP
+  remote, and each answering server rep=
lies with its advertised priority
+  and weight=2E Servers that answered ar=
e tried before those that did not,
+  grouped by priority (lowest first); w=
ithin a priority group, servers are
+  picked by weighted-random selection,=
 as in DNS SRV records=2E All other
+  remotes, including TCP ones and thos=
e behind a SOCKS proxy, follow in
+  their configured order=2E A reply coun=
ts only if it comes from the address
+  and port the probe went to=2E
+
+  =
No remote is probed if any UDP remote uses control-channel wrapping
+  (``-=
-tls-auth``, ``--tls-crypt`` or ``--tls-crypt-v2``), which the probe
+  doe=
s not support yet, or binds a local address (``--local``,
+  ``--lport``, `=
`--bind``, or by default without ``--client``, ``--pull``
+  or ``--nobind`=
`), nor with ``--ip-remote-hint`` or
+  ``--remote-random-hostname``=2E
+
+=
  At most 32 addresses are probed; further remotes are not=2E The probes go=

+  out 5 ms apart=2E Replies are collected until 50 ms after the first rep=
ly,
+  or after the final probe if that was sent later, so probing usually
=
+  delays the first connection attempt by the time needed to resolve each
+=
  remote plus a few tens of milliseconds=2E Without any reply, it waits hal=
f
+  a second; the probing itself never takes longer=2E Probing runs once p=
er
+  configuration, before its first connection: reconnects and SIGUSR1
+ =
 restarts keep the probed order, also when nothing could be probed or no
+ =
 server answered, and a SIGHUP probes again=2E Ordering by probe replaces
+=
  any order that ``--remote-random`` produced=2E
+
 --static-challenge args=

   Enable static challenge/response protocol
 
diff --git a/src/openvpn/Ma=
kefile=2Eam b/src/openvpn/Makefile=2Eam
index 4c8edea=2E=2E1477e11 100644
-=
-- a/src/openvpn/Makefile=2Eam
+++ b/src/openvpn/Makefile=2Eam
@@ -122,6 +1=
22,7 @@
 	plugin=2Ec plugin=2Eh \
 	pool=2Ec pool=2Eh \
 	probe=2Ec probe=
=2Eh \
+	probe_client=2Ec probe_client=2Eh \
 	proto=2Ec proto=2Eh \
 	prox=
y=2Ec proxy=2Eh \
 	ps=2Ec ps=2Eh \
diff --git a/src/openvpn/fdmisc=2Eh b/s=
rc/openvpn/fdmisc=2Eh
index 732427b=2E=2Eb5079bc 100644
--- a/src/openvpn/f=
dmisc=2Eh
+++ b/src/openvpn/fdmisc=2Eh
@@ -48,6 +48,18 @@
     FD_SET(fd, s=
etp);
 #endif
 }
+
+/* FD_ISSET() for an fd that was added with openvpn_fd_=
set() */
+static inline bool
+openvpn_fd_isset(socket_descriptor_t fd, cons=
t fd_set *setp)
+{
+#ifndef _WIN32
+    return FD_ISSET((unsigned int)fd, s=
etp); /* see openvpn_fd_set() */
+#else
+    return FD_ISSET(fd, setp);
+#e=
ndif
+}
+
 #undef FD_SET /* prevent direct use of FD_SET() */
 
 #endif    =
    /* FD_MISC_H */
diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2E=
c
index fdb26ab=2E=2E82bf105 100644
--- a/src/openvpn/init=2Ec
+++ b/src/op=
envpn/init=2Ec
@@ -47,6 +47,7 @@
 #include "ssl_ncp=2Eh"
 #include "tls_cry=
pt=2Eh"
 #include "forward=2Eh"
+#include "probe_client=2Eh"
 #include "aut=
h_token=2Eh"
 #include "mss=2Eh"
 #include "mudp=2Eh"
@@ -4379,6 +4380,14 @=
@
         }
     }
 
+    /* Probe configured remotes and reorder them bes=
t-first (--server-probe);
+     * no-op otherwise=2E Must run before next_c=
onnection_entry() picks a remote=2E */
+    client_probe_and_order_remotes(=
c);
+    if (IS_SIG(c))
+    {
+        goto sig;
+    }
+
     /* Resets a=
ll values to the initial values from the config where needed */
     pre_co=
nnect_restore(&c->options, &c->c2=2Egc);
 
diff --git a/src/openvpn/options=
=2Ec b/src/openvpn/options=2Ec
index 68d8062=2E=2E060288e 100644
--- a/src/=
openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -159,6 +159,8 @@
     =
"                      udp6, tcp6-server, tcp6-client\n"
     "--proto-forc=
e p : only consider protocol p in list of connection profiles=2E\n"
     " =
                 p =3D udp or tcp\n"
+    "--server-probe  : For client, pr=
obe the UDP remotes before connecting and\n"
+    "                  try th=
em best-first=2E\n"
     "--connect-retry n [m] : For client, number of sec=
onds to wait between\n"
     "                  connection retries (default=
=3D%d)=2E On repeated retries\n"
     "                  the wait time is e=
xponentially increased to a maximum of m\n"
@@ -1994,6 +1996,11 @@
        =
 msg(M_USAGE, "OpenVPN configuration must use either --tls-server or --tls-=
client");
     }
 
+    if (options->tls_server && options->server_probe)
+=
    {
+        msg(M_USAGE, "--server-probe can only be used with --tls-cli=
ent or --client");
+    }
+
     if (options->ssl_flags & (SSLF_CLIENT_CERT=
_NOT_REQUIRED | SSLF_CLIENT_CERT_OPTIONAL))
     {
         msg(M_WARN, "WA=
RNING: POTENTIALLY DANGEROUS OPTION "
@@ -4944,6 +4951,11 @@
         VERIF=
Y_PERMISSION(OPT_P_GENERAL);
         options->mtu_test =3D true;
     }
+ =
   else if (streq(p[0], "server-probe") && !p[1])
+    {
+        VERIFY_PE=
RMISSION(OPT_P_GENERAL);
+        options->server_probe =3D true;
+    }
  =
   else if (streq(p[0], "nice") && p[1] && !p[2])
     {
         VERIFY_PE=
RMISSION(OPT_P_NICE);
diff --git a/src/openvpn/options=2Eh b/src/openvpn/op=
tions=2Eh
index 0112c5f=2E=2E466b79b 100644
--- a/src/openvpn/options=2Eh
+=
++ b/src/openvpn/options=2Eh
@@ -204,6 +204,7 @@
     int len;
     int cur=
rent;
     struct connection_entry **array;
+    bool probed; /* --server-p=
robe has seen this list */
 };
 
 struct remote_list
@@ -341,6 +342,8 @@
 
=
     bool mtu_test;
 
+    bool server_probe; /* client: probe remotes (--s=
erver-probe) and connect best-first */
+
     bool mlock;
 
     int keepal=
ive_ping; /* a proxy for ping/ping-restart */
diff --git a/src/openvpn/prob=
e=2Ec b/src/openvpn/probe=2Ec
index 138853d=2E=2E10d5f5b 100644
--- a/src/o=
penvpn/probe=2Ec
+++ b/src/openvpn/probe=2Ec
@@ -29,6 +29,7 @@
 #include "p=
robe=2Eh"
 #include "control_msg=2Eh"
 #include "integer=2Eh"
+#include "so=
cket_util=2Eh"
 
 bool
 probe_request_write(struct buffer *buf, const struc=
t probe_request *r)
@@ -163,6 +164,13 @@
     return diff <=3D window_secs;=

 }
 
+bool
+probe_reply_answers(const struct probe_reply *reply, const str=
uct openvpn_sockaddr *from,
+                    uint64_t request_id, const=
 struct openvpn_sockaddr *dest)
+{
+    return reply->request_id =3D=3D req=
uest_id && addr_port_match(from, dest);
+}
+
 enum probe_verdict
 probe_req=
uest_check(struct buffer *payload, uint64_t now, uint64_t window_secs,
    =
                 struct probe_request *req)
diff --git a/src/openvpn/probe=
=2Eh b/src/openvpn/probe=2Eh
index aa3f434=2E=2Eccfebea 100644
--- a/src/op=
envpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@@ -188,6 +188,21 @@
  * budget=
 the server keeps for stale requests=2E */
 #define PROBE_TIMESTAMP_WINDOW =
60
 
+struct openvpn_sockaddr;
+
+/**
+ * Does a reply answer a probe? It m=
ust echo the probe's request_id and come
+ * from the address and port the =
probe went to=2E
+ *
+ * @param reply       the received probe reply
+ * @p=
aram from        where the reply came from
+ * @param request_id  the probe=
's request_id
+ * @param dest        where the probe went
+ * @return true =
if the reply answers that probe
+ */
+bool probe_reply_answers(const struct=
 probe_reply *reply, const struct openvpn_sockaddr *from,
+                =
         uint64_t request_id, const struct openvpn_sockaddr *dest);
+
 /** =
what probe_request_check() made of a received message */
 enum probe_verdic=
t
 {
diff --git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_client=
=2Ec
new file mode 100644
index 0000000=2E=2Ef65a9f7
--- /dev/null
+++ b/sr=
c/openvpn/probe_client=2Ec
@@ -0,0 +1,625 @@
+/*
+ *  OpenVPN -- An applica=
tion to securely tunnel IP networks
+ *             over a single TCP/UDP p=
ort, with support for SSL/TLS-based
+ *             session authentication =
and key exchange,
+ *             packet encryption, packet authentication,=
 and
+ *             packet compression=2E
+ *
+ *  Copyright (C) 2002-2026=
 OpenVPN Inc <sales@openvpn=2Enet>
+ *
+ *  This program is free software; =
you can redistribute it and/or modify
+ *  it under the terms of the GNU Ge=
neral Public License version 2
+ *  as published by the Free Software Found=
ation=2E
+ *
+ *  This program is distributed in the hope that it will be u=
seful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
=
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  G=
NU General Public License for more details=2E
+ *
+ *  You should have rece=
ived a copy of the GNU General Public License along
+ *  with this program;=
 if not, see <https://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+#ifdef HAVE_CON=
FIG_H
+#include "config=2Eh"
+#endif
+
+#include "syshead=2Eh"
+
+#ifdef _W=
IN32
+#include <timeapi=2Eh> /* timeBeginPeriod() */
+#endif
+
+#include "p=
robe_client=2Eh"
+#include "openvpn=2Eh"
+#include "probe=2Eh"
+#include "s=
sl_pkt=2Eh"
+#include "session_id=2Eh"
+#include "socket=2Eh"
+#include "so=
cket_util=2Eh"
+#include "resolve=2Eh"
+#include "otime=2Eh"
+#include "fdm=
isc=2Eh"
+#include "crypto=2Eh"
+#include "error=2Eh"
+
+#include "memdbg=
=2Eh"
+
+/* Ceiling on the whole probe phase, however the cut-off below fal=
ls=2E It is
+ * also how long we wait when no remote answers=2E */
+#define=
 PROBE_WINDOW_MS 500
+
+/* Gap between two consecutive probe transmissions=
=2E Probes go out spread rather
+ * than back to back, so a long remote lis=
t does not arrive at the first hop as
+ * one burst=2E The gap is not idle:=
 replies are collected during it=2E */
+#define PROBE_SPACING_MS 5
+
+/* Ho=
w long we keep listening after the first reply, or after the final probe
+ =
* sent if that came later=2E Until the first reply we wait for one, up to t=
he
+ * window; after it the other remotes get this long to be comparable=2E=
 */
+#define PROBE_CUTOFF_MS 50
+
+/* Most probes sent in one wave=2E Remot=
es beyond it are not probed and keep
+ * their configured order behind the =
ones that answered=2E */
+#define PROBE_WAVE_MAX 32
+
+/* One probe socket =
per address family in use=2E */
+#define PROBE_AF_V4    0
+#define PROBE_AF=
_V6    1
+#define PROBE_AF_COUNT 2
+
+/* [opcode | key_id] [client session =
id] [probe request TLV] */
+#define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_M=
SG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)
+
+/* One probe, to an address and p=
ort=2E Connection entries that resolve to the
+ * same address and port sha=
re it=2E */
+struct probe
+{
+    struct openvpn_sockaddr dest;
+    sockle=
n_t destlen;
+    bool sent;
+    bool answered;
+    uint64_t request_id; =
/* random, so a reply cannot be forged without having
+                    =
      * seen the probe */
+    struct probe_reply reply;
+};
+
+struct prob=
e_run
+{
+    socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED i=
f that AF is unavailable */
+    struct probe *probes;
+    int n_probes;
+=
    int pending; /* probes sent and not answered yet */
+    struct session=
_id client_sid;
+    struct probe_request req;
+    uint8_t packet[PROBE_PA=
CKET_LEN];
+    struct timeval last_send;   /* when the most recent probe w=
ent out */
+    struct timeval first_reply; /* arrival of the first reply *=
/
+    bool got_reply;             /* first_reply is set */
+    struct tim=
eval window_end;  /* ceiling for the whole run */
+};
+
+/* Windows waits i=
n ~15=2E6 ms ticks by default, coarser than the 5 ms spacing
+ * and the 50=
 ms cut-off (32 gaps would take the whole window), so ask for 1 ms
+ * duri=
ng the run=2E Returns whether it was raised, for
+ * probe_timer_resolution=
_end()=2E */
+static bool
+probe_timer_resolution_begin(void)
+{
+#ifdef _W=
IN32
+    return timeBeginPeriod(1) =3D=3D TIMERR_NOERROR;
+#else
+    retu=
rn false;
+#endif
+}
+
+static void
+probe_timer_resolution_end(bool raised=
)
+{
+#ifdef _WIN32
+    if (raised)
+    {
+        timeEndPeriod(1);
+   =
 }
+#else
+    (void)raised;
+#endif
+}
+
+/* dest =3D base + ms */
+static=
 void
+probe_tv_add_ms(struct timeval *dest, const struct timeval *base, lo=
ng ms)
+{
+    dest->tv_sec =3D base->tv_sec + ms / 1000;
+    dest->tv_use=
c =3D base->tv_usec + (ms % 1000) * 1000;
+    if (dest->tv_usec >=3D 10000=
00)
+    {
+        dest->tv_sec +=3D 1;
+        dest->tv_usec -=3D 100000=
0;
+    }
+}
+
+/* Is a strictly before b? */
+static bool
+probe_tv_before=
(const struct timeval *a, const struct timeval *b)
+{
+    return (a->tv_se=
c !=3D b->tv_sec) ? (a->tv_sec < b->tv_sec) : (a->tv_usec < b->tv_usec);
+}=

+
+/* af is an int so callers can pass addrinfo::ai_family without a narro=
wing
+ * conversion=2E */
+static int
+probe_af_index(int af)
+{
+    retur=
n (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;
+}
+
+/* Can this entry=
 be probed? Only a direct UDP remote can answer=2E CE_DISABLED
+ * entries =
are skipped by next_connection_entry(), so probing them would rank a
+ * re=
mote we are never going to use=2E */
+static bool
+probe_eligible(const str=
uct connection_entry *ce)
+{
+    return ce->remote && proto_is_udp(ce->pro=
to) && !ce->socks_proxy_server
+           && !(ce->flags & CE_DISABLED);
+=
}
+
+/* Send probe p, under a fresh random request_id=2E The packet is the
=
+ * plaintext
+ *   [opcode | key_id=3D0] [client session id] [probe reques=
t TLV]
+ * that tls_wrap_control_v2_standalone() builds on the server, minu=
s the
+ * control-channel wrapping, which is a follow-up=2E */
+static bool=

+probe_send(struct probe_run *run, struct probe *p)
+{
+    const socket_d=
escriptor_t sd =3D run->sd[probe_af_index(p->dest=2Eaddr=2Esa=2Esa_family)]=
;
+    if (sd =3D=3D SOCKET_UNDEFINED)
+    {
+        return false; /* fam=
ily not probed, see probe_sockets_open() */
+    }
+
+    struct buffer pro=
be;
+    buf_set_write(&probe, run->packet, sizeof(run->packet));
+    if (=
!rand_bytes((uint8_t *)&p->request_id, sizeof(p->request_id)))
+    {
+    =
    msg(D_LOW, "server-probe: no randomness available for a probe");
+     =
   return false;
+    }
+    run->req=2Erequest_id =3D p->request_id;
+    =
if (!buf_write_u8(&probe, (uint8_t)(P_CONTROL_V2 << P_OPCODE_SHIFT))
+     =
   || !session_id_write(&run->client_sid, &probe) || !probe_request_write(&=
probe, &run->req))
+    {
+        msg(D_LOW, "server-probe: could not buil=
d a probe");
+        return false;
+    }
+    ASSERT(BLEN(&probe) =3D=3D =
(int)PROBE_PACKET_LEN);
+
+    if (sendto(sd, (const char *)BPTR(&probe), P=
ROBE_PACKET_LEN, 0,
+               (const struct sockaddr *)&p->dest, p->d=
estlen)
+        < 0)
+    {
+        msg(D_LOW | M_ERRNO, "server-probe: p=
robe send failed");
+        return false;
+    }
+    openvpn_gettimeofday=
(&run->last_send, NULL);
+    p->sent =3D true;
+    run->pending++;
+    r=
eturn true;
+}
+
+/* Return the probe to addr, adding one if there is none =
yet, or NULL if the
+ * wave is full=2E */
+static struct probe *
+probe_ad=
d(struct probe_run *run, const struct sockaddr *addr, socklen_t addrlen)
+{=

+    struct openvpn_sockaddr dest;
+    CLEAR(dest);
+    memcpy(&dest, ad=
dr, (size_t)addrlen);
+    for (int k =3D 0; k < run->n_probes; k++)
+    {=

+        if (addr_port_match(&run->probes[k]=2Edest, &dest))
+        {
+ =
           return &run->probes[k];
+        }
+    }
+    if (run->n_probes=
 =3D=3D PROBE_WAVE_MAX)
+    {
+        return NULL;
+    }
+    struct pro=
be *p =3D &run->probes[run->n_probes++];
+    *p =3D (struct probe){ =2Edes=
t =3D dest, =2Edestlen =3D addrlen };
+    return p;
+}
+
+/* Open a probe =
socket for each address family in use, with the socket options
+ * of the c=
onnection socket=2E Returns the number of sockets opened=2E */
+static int
=
+probe_sockets_open(struct probe_run *run, const bool need[PROBE_AF_COUNT],=
 const struct options *o)
+{
+    static const int families[PROBE_AF_COUNT]=
 =3D { AF_INET, AF_INET6 };
+    const struct socket_buffer_size sbs =3D { =
=2Ercvbuf =3D o->rcvbuf, =2Esndbuf =3D o->sndbuf };
+    int opened =3D 0;
=
+
+    for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    {
+        if (!need=
[i])
+        {
+            continue;
+        }
+        run->sd[i] =3D c=
reate_socket_udp_configured((sa_family_t)families[i], o->sockflags, &sbs,
+=
                                                  o->mark, o->bind_dev, NUL=
L, false, true);
+        if (run->sd[i] =3D=3D SOCKET_UNDEFINED)
+        =
{
+            msg(D_LOW, "server-probe: no usable %s socket, not probing %=
s remotes",
+                addr_family_name(families[i]), addr_family_nam=
e(families[i]));
+            continue;
+        }
+        /* select() can=
 report a datagram that is then dropped, e=2Eg=2E for a bad
+         * che=
cksum, so a blocking recvfrom() could wait past the deadline=2E */
+       =
 set_nonblock(run->sd[i]);
+#ifdef TARGET_ANDROID
+        /* Keep the prob=
es out of the tunnel=2E Done before the wave is timed,
+         * as the c=
all waits for the GUI=2E A local peer is not protected, so
+         * pass=
 a non-local one=2E */
+        for (int k =3D 0; k < run->n_probes; k++)
+=
        {
+            const struct sockaddr *sa =3D &run->probes[k]=2Edest=
=2Eaddr=2Esa;
+            if (probe_af_index(sa->sa_family) =3D=3D i && !a=
ddr_local(sa))
+            {
+                protect_fd_nonlocal(run->sd[=
i], sa);
+                break;
+            }
+        }
+#endif
+       =
 opened++;
+    }
+    return opened;
+}
+
+static void
+probe_sockets_clos=
e(struct probe_run *run)
+{
+    for (int i =3D 0; i < PROBE_AF_COUNT; i++)=

+    {
+        if (run->sd[i] !=3D SOCKET_UNDEFINED)
+        {
+        =
    openvpn_close_socket(run->sd[i]);
+            run->sd[i] =3D SOCKET_UN=
DEFINED;
+        }
+    }
+}
+
+/* Record a received datagram if it answer=
s one of our probes, from the address
+ * and port that probe went to=2E */=

+static void
+probe_handle_reply(struct probe_run *run, const uint8_t *dat=
a, int len,
+                   const struct openvpn_sockaddr *from)
+{
+  =
  struct buffer buf;
+    buf_set_read(&buf, data, (size_t)len);
+    struc=
t probe_reply reply;
+    if (!probe_reply_from_packet(&buf, &reply))
+    =
{
+        return;
+    }
+
+    for (int k =3D 0; k < run->n_probes; k++)
=
+    {
+        struct probe *p =3D &run->probes[k];
+        if (p->sent &=
& !p->answered && probe_reply_answers(&reply, from, p->request_id, &p->dest=
))
+        {
+            p->answered =3D true;
+            p->reply =3D =
reply;
+            run->pending--;
+            if (!run->got_reply)
+    =
        {
+                openvpn_gettimeofday(&run->first_reply, NULL);
+=
                run->got_reply =3D true;
+            }
+            return=
;
+        }
+    }
+}
+
+/* Receive replies until deadline=2E With final, =
also return once no probe is
+ * pending, or once the first reply arrives, =
as it moves the cut-off=2E */
+static void
+probe_receive_until(struct prob=
e_run *run, const struct timeval *deadline, bool final)
+{
+    const bool =
had_reply =3D run->got_reply;
+    while (!final || (run->pending > 0 && ru=
n->got_reply =3D=3D had_reply))
+    {
+        struct timeval tnow, timeou=
t;
+        openvpn_gettimeofday(&tnow, NULL);
+        if (!probe_tv_befor=
e(&tnow, deadline))
+        {
+            return;
+        }
+        tv_=
delta(&timeout, &tnow, deadline);
+
+        fd_set readfds;
+        FD_ZE=
RO(&readfds);
+        socket_descriptor_t maxsd =3D 0;
+        for (int i=
 =3D 0; i < PROBE_AF_COUNT; i++)
+        {
+            if (run->sd[i] !=
=3D SOCKET_UNDEFINED)
+            {
+                openvpn_fd_set(run->s=
d[i], &readfds);
+                if (run->sd[i] > maxsd)
+                =
{
+                    maxsd =3D run->sd[i];
+                }
+          =
  }
+        }
+        const int ready =3D openvpn_select(maxsd + 1, &read=
fds, NULL, NULL, &timeout);
+        if (ready < 0 && openvpn_errno() =3D=
=3D EINTR)
+        {
+            continue; /* a signal we do not act on, =
e=2Eg=2E SIGUSR2 */
+        }
+        if (ready <=3D 0)
+        {
+     =
       return; /* deadline reached, or error */
+        }
+
+        for (=
int i =3D 0; i < PROBE_AF_COUNT; i++)
+        {
+            if (run->sd[i=
] =3D=3D SOCKET_UNDEFINED || !openvpn_fd_isset(run->sd[i], &readfds))
+    =
        {
+                continue;
+            }
+            /* A reply=
 may carry TLVs we do not know yet and must skip, so take
+             * u=
p to a control channel packet=2E One byte more tells a longer,
+           =
  * truncated datagram apart, which we cannot read and drop=2E */
+        =
    uint8_t data[TLS_CHANNEL_BUF_SIZE + 1];
+            struct openvpn_soc=
kaddr from;
+            CLEAR(from);
+            socklen_t fromlen =3D si=
zeof(from);
+            int len =3D (int)recvfrom(run->sd[i], (char *)data=
, (int)sizeof(data), 0,
+                                    (struct sockad=
dr *)&from, &fromlen);
+            if (len > 0 && len <=3D TLS_CHANNEL_BUF=
_SIZE)
+            {
+                probe_handle_reply(run, data, len, &=
from);
+            }
+        }
+    }
+}
+
+/* Send one wave of probes PR=
OBE_SPACING_MS apart, collecting replies in the
+ * gaps=2E Then wait for t=
he first reply, up to the window, and listen on until
+ * PROBE_CUTOFF_MS a=
fter it, or after the final probe if that came later=2E */
+static void
+pr=
obe_wave(struct probe_run *run, const struct signal_info *sig)
+{
+    for =
(int k =3D 0; k < run->n_probes && !sig->signal_received; k++)
+    {
+    =
    if (!probe_send(run, &run->probes[k]))
+        {
+            continue=
;
+        }
+
+        struct timeval gap_end;
+        probe_tv_add_ms(&g=
ap_end, &run->last_send, PROBE_SPACING_MS);
+        if (probe_tv_before(&r=
un->window_end, &gap_end))
+        {
+            gap_end =3D run->window_=
end;
+        }
+        probe_receive_until(run, &gap_end, false);
+    }
=
+
+    /* Before a reply the deadline is the window's end; the first reply
=
+     * shortens it, so compute it again then=2E */
+    while (run->pendin=
g > 0 && !sig->signal_received)
+    {
+        struct timeval deadline =3D=
 run->window_end;
+        if (run->got_reply)
+        {
+            cons=
t struct timeval *anchor =3D &run->last_send;
+            if (probe_tv_bef=
ore(anchor, &run->first_reply))
+            {
+                anchor =3D =
&run->first_reply;
+            }
+            probe_tv_add_ms(&deadline, a=
nchor, PROBE_CUTOFF_MS);
+            if (probe_tv_before(&run->window_end,=
 &deadline))
+            {
+                deadline =3D run->window_end;
=
+            }
+        }
+        const bool had_reply =3D run->got_reply;=

+        probe_receive_until(run, &deadline, true);
+        if (run->got_=
reply =3D=3D had_reply)
+        {
+            break;
+        }
+    }
+}=

+
+/* Permute the connection list so entries appear in ranked order=2E */
=
+static void
+probe_apply_order(struct connection_list *l, const struct pro=
be_result *ranked,
+                  struct gc_arena *gc)
+{
+    struct c=
onnection_entry **reordered =3D gc_malloc(sizeof(*reordered) * (size_t)l->l=
en, false, gc);
+    for (int i =3D 0; i < l->len; i++)
+    {
+        reo=
rdered[i] =3D l->array[ranked[i]=2Eindex];
+    }
+    memcpy(l->array, reo=
rdered, sizeof(*l->array) * (size_t)l->len);
+}
+
+void
+client_probe_and_o=
rder_remotes(struct context *c)
+{
+    /* Probe once per connection list, =
before its first connection attempt:
+     * reconnects keep the probed ord=
er, a reloaded config is probed again=2E
+     * With --ip-remote-hint ever=
y entry connects to the same address, and with
+     * --remote-random-host=
name not to the one we would resolve=2E */
+    struct connection_list *l =
=3D c->options=2Econnection_list;
+    if (!c->options=2Eserver_probe || !l=
 || l->probed || l->len <=3D 1 || c->options=2Eip_remote_hint
+        || (=
c->options=2Esockflags & SF_HOST_RANDOMIZE))
+    {
+        return;
+    }=

+
+    /* The probe sockets are not bound to a local address yet, so a rem=
ote whose
+     * connection socket is would be probed from a different sou=
rce=2E The probes
+     * are not wrapped yet either, and must not go out i=
n plaintext where the
+     * connection is wrapped=2E */
+    for (int i =
=3D 0; i < l->len; i++)
+    {
+        const struct connection_entry *ce =
=3D l->array[i];
+        if (!probe_eligible(ce))
+        {
+            =
continue;
+        }
+        if (ce->bind_local)
+        {
+            l=
->probed =3D true;
+            msg(M_INFO, "server-probe: %s:%s binds a lo=
cal address (--local, --lport, --bind,"
+                        " or no --=
client/--pull/--nobind); not probing, using configured order",
+           =
     ce->remote, ce->remote_port);
+            return;
+        }
+       =
 if (ce->tls_auth_file || ce->tls_crypt_file || ce->tls_crypt_v2_file)
+   =
     {
+            l->probed =3D true;
+            msg(M_INFO, "server-pr=
obe: %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2;"
+              =
          " not probing, using configured order",
+                ce->remo=
te, ce->remote_port);
+            return;
+        }
+    }
+
+    struct =
gc_arena gc =3D gc_new();
+    struct probe_run run =3D { =2Esd =3D { SOCKE=
T_UNDEFINED, SOCKET_UNDEFINED } };
+    run=2Eprobes =3D gc_malloc(sizeof(*=
run=2Eprobes) * (size_t)l->len, true, &gc);
+    struct probe **probe_of =
=3D gc_malloc(sizeof(*probe_of) * (size_t)l->len, true, &gc);
+    struct p=
robe_result *results =3D gc_malloc(sizeof(*results) * (size_t)l->len, true,=
 &gc);
+
+    /* Resolve every remote first, so only the address families i=
n use get a
+     * probe socket=2E ce->af honours a udp4/udp6 remote, as t=
he connection does=2E */
+    bool need_af[PROBE_AF_COUNT] =3D { false, fal=
se };
+    int beyond =3D 0; /* entries not probed, as the wave is full */
=
+    for (int i =3D 0; i < l->len; i++)
+    {
+        results[i]=2Eindex =
=3D i;
+
+        const struct connection_entry *ce =3D l->array[i];
+     =
   if (!probe_eligible(ce) || c->sig->signal_received)
+        {
+        =
    continue;
+        }
+        /* with --preresolve the address is alrea=
dy in the cache */
+        const unsigned int flags =3D GETADDR_RESOLVE | =
GETADDR_TRY_ONCE | GETADDR_DATAGRAM;
+        struct addrinfo *ai =3D NULL;=

+        const bool cached =3D get_cached_dns_entry(c->c1=2Edns_cache, ce-=
>remote, ce->remote_port,
+                                                =
 ce->af, flags, &ai)
+                            =3D=3D 0;
+        if (!c=
ached
+            && (openvpn_getaddrinfo(flags, ce->remote, ce->remote_po=
rt, 0, c->sig, ce->af, &ai) !=3D 0
+                || !ai))
+        {
+  =
          msg(D_LOW, "server-probe: %s:%s: could not resolve", ce->remote, =
ce->remote_port);
+            continue;
+        }
+        /* the first a=
ddress, as getaddrinfo() ordered them */
+        if (ai->ai_family =3D=3D =
AF_INET || ai->ai_family =3D=3D AF_INET6)
+        {
+            probe_of[=
i] =3D probe_add(&run, ai->ai_addr, (socklen_t)ai->ai_addrlen);
+          =
  need_af[probe_af_index(ai->ai_family)] |=3D probe_of[i] !=3D NULL;
+     =
       beyond +=3D probe_of[i] =3D=3D NULL;
+        }
+        if (!cached=
)
+        {
+            freeaddrinfo(ai);
+        }
+    }
+
+    /* All=
 probes carry the same session id and timestamp, taken after
+     * resolu=
tion so a slow resolver cannot make it stale; only the request_id
+     * d=
iffers=2E We never continue a handshake from a reply, so ask for a probe
+ =
    * only: the server then answers connect_lifetime 0, and it does not mea=
n
+     * the connection is refused=2E */
+    update_time();
+    session_=
id_random(&run=2Eclient_sid);
+    run=2Ereq =3D (struct probe_request){ =
=2Etimestamp =3D (uint64_t)now,
+                                      =2Ef=
lags =3D PROBE_REQUEST_FLAG_PROBE_ONLY };
+
+    if (c->sig->signal_receive=
d)
+    {
+        gc_free(&gc);
+        return; /* probe again after the =
restart */
+    }
+    if (probe_sockets_open(&run, need_af, &c->options) =
=3D=3D 0)
+    {
+        l->probed =3D true;
+        msg(M_INFO, "server-=
probe: nothing to probe; using configured order");
+        gc_free(&gc);
+=
        return;
+    }
+
+    struct timeval start;
+    openvpn_gettimeofd=
ay(&start, NULL);
+    probe_tv_add_ms(&run=2Ewindow_end, &start, PROBE_WIN=
DOW_MS);
+
+    const bool timer_raised =3D probe_timer_resolution_begin();=

+    probe_wave(&run, c->sig);
+    probe_timer_resolution_end(timer_raise=
d);
+    probe_sockets_close(&run);
+    if (c->sig->signal_received)
+    =
{
+        gc_free(&gc);
+        return; /* probe again after the restart =
*/
+    }
+    l->probed =3D true;
+
+    /* Credit each entry with its pro=
be's outcome and log it, while results[i]
+     * still maps to array[i]=2E=
 */
+    int probed =3D 0, responded =3D 0, unprobed =3D 0;
+    for (int i=
 =3D 0; i < l->len; i++)
+    {
+        const struct connection_entry *ce =
=3D l->array[i];
+        const struct probe *p =3D probe_of[i];
+        i=
f (!p)
+        {
+            continue;
+        }
+        if (!p->sent)
=
+        {
+            unprobed++;
+            continue;
+        }
+    =
    probed++;
+        if (p->answered)
+        {
+            results[i]=
=2Eresponded =3D true;
+            results[i]=2Ereply =3D p->reply;
+     =
       responded++;
+            msg(D_LOW, "server-probe: %s:%s answered (=
priority %d, weight %d)", ce->remote,
+                ce->remote_port, p->=
reply=2Epriority, p->reply=2Eweight);
+        }
+        else
+        {
+=
            msg(D_LOW, "server-probe: %s:%s did not answer", ce->remote, ce=
->remote_port);
+        }
+    }
+    if (unprobed || beyond)
+    {
+    =
    msg(D_LOW, "server-probe: %d remote(s) not probed (no usable socket, or=
 beyond %d probes)",
+            unprobed + beyond, PROBE_WAVE_MAX);
+    =
}
+
+    /* Rank best-first and reorder the connection list accordingly=2E =
Without a
+     * round-trip time every responder is a candidate, so the ma=
rgin is moot=2E */
+    probe_rank_results(results, l->len, -1, get_random)=
;
+    probe_apply_order(l, results, &gc);
+
+    msg(M_INFO, "server-probe=
: %d of %d probed remote(s) answered; %s", responded, probed,
+        resp=
onded ? "connecting best-first" : "keeping the configured order");
+    for=
 (int i =3D 0; i < l->len; i++)
+    {
+        msg(D_LOW, "server-probe:  =
 %d=2E %s:%s", i + 1, l->array[i]->remote,
+            l->array[i]->remote=
_port);
+    }
+
+    gc_free(&gc);
+}
diff --git a/src/openvpn/probe_clien=
t=2Eh b/src/openvpn/probe_client=2Eh
new file mode 100644
index 0000000=2E=
=2Ec2c40f6
--- /dev/null
+++ b/src/openvpn/probe_client=2Eh
@@ -0,0 +1,44 @=
@
+/*
+ *  OpenVPN -- An application to securely tunnel IP networks
+ *    =
         over a single TCP/UDP port, with support for SSL/TLS-based
+ *    =
         session authentication and key exchange,
+ *             packet en=
cryption, packet authentication, and
+ *             packet compression=2E
=
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sales@openvpn=2Enet>
+ *
+ * =
 This program is free software; you can redistribute it and/or modify
+ *  =
it under the terms of the GNU General Public License version 2
+ *  as publ=
ished by the Free Software Foundation=2E
+ *
+ *  This program is distribut=
ed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; witho=
ut even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTI=
CULAR PURPOSE=2E  See the
+ *  GNU General Public License for more details=
=2E
+ *
+ *  You should have received a copy of the GNU General Public Lice=
nse along
+ *  with this program; if not, see <https://www=2Egnu=2Eorg/lice=
nses/>=2E
+ */
+
+/**
+ * @file
+ * Client-side server-probe phase: before =
connecting, optionally probe the
+ * configured UDP remotes with a P_CONTRO=
L_V2 probe request and order them
+ * best-first, so the connection loop tr=
ies the most suitable server first=2E
+ */
+
+#ifndef PROBE_CLIENT_H
+#defi=
ne PROBE_CLIENT_H
+
+struct context;
+
+/**
+ * Probe the configured UDP re=
motes and reorder the connection list best-first=2E
+ *
+ * Does nothing un=
less --server-probe is enabled=2E On any failure (or if no
+ * server answe=
rs), the configured remote order is left unchanged and the
+ * normal conne=
ction sequence proceeds=2E
+ */
+void client_probe_and_order_remotes(struct=
 context *c);
+
+#endif /* PROBE_CLIENT_H */
diff --git a/src/openvpn/socke=
t=2Ec b/src/openvpn/socket=2Ec
index 27b4236=2E=2Ee9f129f 100644
--- a/src/=
openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -374,7 +374,7 @@
 }
 
 #=
ifdef TARGET_ANDROID
-static void
+void
 protect_fd_nonlocal(int fd, const =
struct sockaddr *addr)
 {
     if (!management)
diff --git a/src/openvpn/so=
cket=2Eh b/src/openvpn/socket=2Eh
index cc9519b=2E=2E75f8191 100644
--- a/s=
rc/openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -373,6 +373,12 @@
 vo=
id sd_close(socket_descriptor_t *sd);
 #endif
 
+#ifdef TARGET_ANDROID
+/* =
Hand fd to the VPNService API to keep it out of the tunnel; a no-op for a
+=
 * local addr=2E */
+void protect_fd_nonlocal(int fd, const struct sockaddr=
 *addr);
+#endif
+
 void bad_address_length(int actual, int expected);
 
 /=
* IPV4_INVALID_ADDR: returned by link_socket_current_remote()
diff --git a/=
src/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=2Ec
index 2949b2e=2E=2E36f03f=
2 100644
--- a/src/openvpn/ssl_pkt=2Ec
+++ b/src/openvpn/ssl_pkt=2Ec
@@ -34=
,6 +34,7 @@
 #include "siphash=2Eh"
 #include "tls_crypt=2Eh"
 #include "co=
ntrol_msg=2Eh"
+#include "probe=2Eh"
 
 /*
  * Dependent on hmac size, opco=
de size, and session_id size=2E
@@ -488,6 +489,14 @@
     return buf;
 }
 
=
+bool
+probe_reply_from_packet(struct buffer *packet, struct probe_reply *r=
eply)
+{
+    /* [opcode | key_id] [server session id] [TLVs] */
+    retur=
n BLEN(packet) >=3D 1 + (int)SID_SIZE && (*BPTR(packet) >> P_OPCODE_SHIFT) =
=3D=3D P_CONTROL_V2
+           && buf_advance(packet, 1 + SID_SIZE) && pro=
be_reply_find(packet, reply);
+}
+
 struct session_id
 calculate_session_id=
_hmac(struct session_id client_sid, const struct openvpn_sockaddr *from,
  =
                         const uint8_t *key, int handwindow, int offset)
di=
ff --git a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh
index 4390b3f=
=2E=2Efd99325 100644
--- a/src/openvpn/ssl_pkt=2Eh
+++ b/src/openvpn/ssl_pk=
t=2Eh
@@ -296,6 +296,19 @@
                                              co=
nst struct session_id *own_sid,
                                           =
   const struct buffer *payload);
 
+struct probe_reply;
+
+/**
+ * Read th=
e probe reply from a received datagram: a P_CONTROL_V2 packet holding
+ * o=
ne=2E Which probe it answers, by request_id and source address and port, is=

+ * for the caller to check=2E
+ *
+ * @param packet   the datagram; consu=
med as it is read
+ * @param reply    filled with the probe reply on succes=
s
+ * @return true if the datagram is a well-formed probe reply
+ */
+bool =
probe_reply_from_packet(struct buffer *packet, struct probe_reply *reply);
=
+
 
 /**
  * Extracts a control channel message from buf and adjusts the si=
ze of
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests=
/openvpn/test_pkt=2Ec
index 9b12bdb=2E=2E23f28b2 100644
--- a/tests/unit_te=
sts/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=2Ec
@@ -10=
00,6 +1000,51 @@
     free_tas(&tas_server);
 }
 
+/* A reply packet as a s=
erver sends it: [opcode | key_id] [session id] [reply TLV]=2E */
+static st=
ruct buffer
+reply_packet(uint8_t opcode, uint64_t request_id, struct gc_ar=
ena *gc)
+{
+    struct buffer buf =3D alloc_buf_gc(128, gc);
+    const st=
ruct session_id sid =3D { { 1, 2, 3, 4, 5, 6, 7, 8 } };
+    const struct p=
robe_reply reply =3D { =2Erequest_id =3D request_id, =2Epriority =3D 3 };
+=
    assert_true(buf_write_u8(&buf, (uint8_t)(opcode << P_OPCODE_SHIFT)));
+=
    assert_true(session_id_write(&sid, &buf));
+    assert_true(probe_reply=
_write(&buf, &reply));
+    return buf;
+}
+
+/* A reply packet is read wit=
h its request_id and values=2E */
+static void
+test_probe_reply_from_packe=
t(void **ut_state)
+{
+    struct gc_arena gc =3D gc_new();
+    struct pro=
be_reply out =3D { 0 };
+
+    struct buffer buf =3D reply_packet(P_CONTROL=
_V2, 1003, &gc);
+    assert_true(probe_reply_from_packet(&buf, &out));
+  =
  assert_true(out=2Erequest_id =3D=3D 1003);
+    assert_int_equal(out=2Epr=
iority, 3);
+
+    gc_free(&gc);
+}
+
+/* Another opcode, or a packet too s=
hort for a session id, is no probe reply=2E */
+static void
+test_probe_rep=
ly_from_packet_rejects(void **ut_state)
+{
+    struct gc_arena gc =3D gc_n=
ew();
+    struct probe_reply out =3D { 0 };
+
+    struct buffer buf =3D r=
eply_packet(P_CONTROL_V1, 1000, &gc);
+    assert_false(probe_reply_from_pa=
cket(&buf, &out));
+
+    buf =3D reply_packet(P_CONTROL_V2, 1000, &gc);
+ =
   buf=2Elen =3D (int)SID_SIZE; /* opcode and all but one session id byte *=
/
+    assert_false(probe_reply_from_packet(&buf, &out));
+
+    gc_free(&g=
c);
+}
+
 static void
 test_extract_control_message(void **ut_state)
 {
@@ =
-1056,6 +1101,8 @@
         cmocka_unit_test(test_control_v2_standalone_tls=
_auth),
         cmocka_unit_test(test_control_v2_standalone_tls_crypt),
  =
       cmocka_unit_test(test_write_control_auth_out_buf),
+        cmocka_u=
nit_test(test_probe_reply_from_packet),
+        cmocka_unit_test(test_prob=
e_reply_from_packet_rejects),
         cmocka_unit_test(test_extract_contro=
l_message),
         cmocka_unit_test(test_tlv_write_u16_wire_format),
    =
     cmocka_unit_test(test_tlv_header_roundtrip),
@@ -1090,6 +1137,8 @@
   =
      cmocka_unit_test(test_probe_reply_find_rejects_unknown_mandatory),
  =
       cmocka_unit_test(test_probe_reply_find_missing),
         cmocka_uni=
t_test(test_probe_reply_find_request_tlv),
+        cmocka_unit_test(test_p=
robe_reply_answers),
+        cmocka_unit_test(test_probe_reply_answers_v6)=
,
         cmocka_unit_test(test_rank_responder_before_nonresponder),
     =
    cmocka_unit_test(test_rank_by_priority),
         cmocka_unit_test(test=
_rank_candidate_band),
diff --git a/tests/unit_tests/openvpn/test_probe=2Ec=
 b/tests/unit_tests/openvpn/test_probe=2Ec
index 594132a=2E=2Ee0429f4 10064=
4
--- a/tests/unit_tests/openvpn/test_probe=2Ec
+++ b/tests/unit_tests/open=
vpn/test_probe=2Ec
@@ -32,6 +32,7 @@
 #include <cmocka=2Eh>
 
 #include "co=
ntrol_msg=2Eh"
+#include "socket_util=2Eh"
 #include "probe=2Eh"
 #include =
"test_common=2Eh"
 #include "test_probe=2Eh"
@@ -719,6 +720,66 @@
     asse=
rt_int_equal(r[2]=2Eindex, 1);
 }
 
+static struct openvpn_sockaddr
+sockad=
dr_v4(const char *ip, uint16_t port)
+{
+    struct openvpn_sockaddr a;
+  =
  CLEAR(a);
+    a=2Eaddr=2Ein4=2Esin_family =3D AF_INET;
+    a=2Eaddr=2Ei=
n4=2Esin_port =3D htons(port);
+    assert_int_equal(inet_pton(AF_INET, ip,=
 &a=2Eaddr=2Ein4=2Esin_addr), 1);
+    return a;
+}
+
+static struct openvp=
n_sockaddr
+sockaddr_v6(const char *ip, uint16_t port)
+{
+    struct openv=
pn_sockaddr a;
+    CLEAR(a);
+    a=2Eaddr=2Ein6=2Esin6_family =3D AF_INET=
6;
+    a=2Eaddr=2Ein6=2Esin6_port =3D htons(port);
+    assert_int_equal(i=
net_pton(AF_INET6, ip, &a=2Eaddr=2Ein6=2Esin6_addr), 1);
+    return a;
+}
=
+
+/* A reply counts only with the probe's request_id, from the address and=
 port
+ * the probe went to=2E */
+void
+test_probe_reply_answers(void **st=
ate)
+{
+    const struct probe_reply reply =3D { =2Erequest_id =3D 0x11223=
34455667788 };
+    const struct openvpn_sockaddr dest =3D sockaddr_v4("192=
=2E0=2E2=2E1", 1194);
+
+    struct openvpn_sockaddr from =3D dest;
+    as=
sert_true(probe_reply_answers(&reply, &from, 0x1122334455667788, &dest));
+=
    assert_false(probe_reply_answers(&reply, &from, 0x1122334455667789, &de=
st));
+
+    from =3D sockaddr_v4("192=2E0=2E2=2E1", 1195);
+    assert_fal=
se(probe_reply_answers(&reply, &from, 0x1122334455667788, &dest));
+
+    f=
rom =3D sockaddr_v4("192=2E0=2E2=2E2", 1194);
+    assert_false(probe_reply=
_answers(&reply, &from, 0x1122334455667788, &dest));
+
+    from =3D sockad=
dr_v6("::ffff:192=2E0=2E2=2E1", 1194);
+    assert_false(probe_reply_answer=
s(&reply, &from, 0x1122334455667788, &dest));
+}
+
+void
+test_probe_reply_=
answers_v6(void **state)
+{
+    const struct probe_reply reply =3D { =2Ere=
quest_id =3D 42 };
+    const struct openvpn_sockaddr dest =3D sockaddr_v6(=
"2001:db8::1", 1194);
+
+    struct openvpn_sockaddr from =3D sockaddr_v6("=
2001:db8::1", 1194);
+    assert_true(probe_reply_answers(&reply, &from, 42=
, &dest));
+
+    from =3D sockaddr_v6("2001:db8::2", 1194);
+    assert_fa=
lse(probe_reply_answers(&reply, &from, 42, &dest));
+
+    from =3D sockadd=
r_v6("2001:db8::1", 1195);
+    assert_false(probe_reply_answers(&reply, &f=
rom, 42, &dest));
+}
+
 /* Responders rank ahead of non-responders regardle=
ss of index order=2E */
 void
 test_rank_responder_before_nonresponder(void=
 **state)
diff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/tests/unit=
_tests/openvpn/test_probe=2Eh
index 8859ede=2E=2E8558dc6 100644
--- a/tests=
/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit_tests/openvpn/test_prob=
e=2Eh
@@ -78,6 +78,10 @@
 
 void test_probe_reply_find_request_tlv(void **s=
tate);
 
+void test_probe_reply_answers(void **state);
+
+void test_probe_r=
eply_answers_v6(void **state);
+
 void test_rank_responder_before_nonrespon=
der(void **state);
 
 void test_rank_by_priority(void **state);

-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717da=
ae2b4a9cde3c06f2
Gerrit-Change-Number: 1747
Gerrit-PatchSet: 42
Gerrit-Owne=
r: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
G=
errit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-dev=
el <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <r=
alf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>=

Gerrit-Attention: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>

--Zzp1M33KK6Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici, Steffan Karger=
=2E </p>
<p>Lev Stipakov <strong>uploaded patch set #42</strong> to this ch=
ange=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?us=
p=3Demail">View Change</a></p><p>The following approvals got outdated and w=
ere removed:
Code-Review+2 by Steffan Karger</p><p>The change is no longer =
submittable: Code-Review and checks~ChecksSubmitRule are unsatisfied now=2E=
</p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;">probe: Add --server-probe to order client remotes by prob=
e<br><br>With --server-probe, a client sends a probe request to its UDP rem=
otes<br>before the first connection and reorders the connection list by the=
<br>replies, so the best server is tried first=2E Off by default=2E<br><br>=
The probe phase lives in probe_client=2Ec behind one call from init=2Ec=2E<=
br>Each remote is probed at its first resolved address, from one UDP socket=
<br>per address family with the connection socket&#39;s options (--bind-dev=
,<br>--mark, socket flags, buffer sizes)=2E Entries that resolve to the sam=
e<br>address and port share one probe and its reply=2E<br><br>A reply is ac=
cepted only from the probed address and port, and only if<br>it echoes that=
 probe&#39;s request_id, which is random per probe=2E The probes<br>set pro=
be_only, as the client never continues a handshake from a reply=2E<br><br>p=
robe_reply_from_packet() goes into ssl_pkt=2Ec with the other packet<br>fra=
ming, and the reply checks into probe_reply_answers() in probe=2Ec, so<br>b=
oth can be unit tested=2E<br><br>--server-probe is rejected with --tls-serv=
er=2E Probing is skipped while<br>any UDP remote uses --tls-auth, --tls-cry=
pt or --tls-crypt-v2, until the<br>probes are wrapped, and with --ip-remote=
-hint or --remote-random-hostname=2E<br><br>One wave carries at most 32 pro=
bes, 5 ms apart=2E We wait for the first<br>reply, then listen until 50 ms =
after it, or after the last probe if that<br>was sent later=2E The whole ru=
n never takes more than half a second=2E On<br>Windows the run asks for a 1=
 ms timer resolution, as the default ~15=2E6 ms<br>tick is coarser than bot=
h intervals; CMake now links winmm for that, as<br>autotools already did=2E=
<br><br>A connection list is probed once, also when no server answered:<br>=
reconnects and SIGUSR1 keep the probed order, a SIGHUP probes the<br>reload=
ed list again=2E<br><br>Small helpers: openvpn_fd_isset() in fdmisc=2Eh, th=
e counterpart of<br>openvpn_fd_set() without a sign conversion, and protect=
_fd_nonlocal() is<br>exported so the probe sockets on Android stay out of t=
he tunnel=2E<br><br>Left for follow-ups: binding the probe sockets like a l=
ocally bound<br>connection socket (until then probing is skipped if any rem=
ote binds),<br>round-trip time and the latency margin, control-channel wrap=
ping, a<br>second wave for remotes beyond the first, and continuing the han=
dshake<br>from the CONTROL_V2 replies without HARD_RESETs=2E<br><br>Change-=
Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2<br>Signed-off-by: Lev Stipako=
v &lt;lev@openvpn=2Enet&gt;<br>---<br>M CMakeLists=2Etxt<br>M doc/man-secti=
ons/client-options=2Erst<br>M src/openvpn/Makefile=2Eam<br>M src/openvpn/fd=
misc=2Eh<br>M src/openvpn/init=2Ec<br>M src/openvpn/options=2Ec<br>M src/op=
envpn/options=2Eh<br>M src/openvpn/probe=2Ec<br>M src/openvpn/probe=2Eh<br>=
A src/openvpn/probe_client=2Ec<br>A src/openvpn/probe_client=2Eh<br>M src/o=
penvpn/socket=2Ec<br>M src/openvpn/socket=2Eh<br>M src/openvpn/ssl_pkt=2Ec<=
br>M src/openvpn/ssl_pkt=2Eh<br>M tests/unit_tests/openvpn/test_pkt=2Ec<br>=
M tests/unit_tests/openvpn/test_probe=2Ec<br>M tests/unit_tests/openvpn/tes=
t_probe=2Eh<br>18 files changed, 907 insertions(+), 2 deletions(-)<br><br><=
/pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white=
-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs=
/changes/47/1747/42</pre><pre style=3D"font-family: monospace,monospace; wh=
ite-space: pre-wrap;"><span>diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etx=
t</span><br><span>index 97aa81b=2E=2E81d100c 100644</span><br><span>--- a/C=
MakeLists=2Etxt</span><br><span>+++ b/CMakeLists=2Etxt</span><br><span>@@ -=
358,7 +358,8 @@</span><br><span>         if (WIN32)</span><br><span>       =
      target_link_libraries(${target} PUBLIC</span><br><span>              =
   ws2_32=2Elib crypt32=2Elib fwpuclnt=2Elib iphlpapi=2Elib</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-                wininet=2Elib setupap=
i=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                wininet=2Elib se=
tupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                winmm=2Elib)=
</span><br><span>         endif ()</span><br><span> </span><br><span>     e=
ndif ()</span><br><span>@@ -581,6 +582,8 @@</span><br><span>     src/openvp=
n/pool=2Eh</span><br><span>     src/openvpn/probe=2Ec</span><br><span>     =
src/openvpn/probe=2Eh</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    src/openvpn/probe_client=2Ec</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    src/openvpn/probe_client=2Eh</span><br><span>     src/op=
envpn/proto=2Ec</span><br><span>     src/openvpn/proto=2Eh</span><br><span>=
     src/openvpn/proxy=2Ec</span><br><span>diff --git a/doc/man-sections/cl=
ient-options=2Erst b/doc/man-sections/client-options=2Erst</span><br><span>=
index 16309f9=2E=2E4960308 100644</span><br><span>--- a/doc/man-sections/cl=
ient-options=2Erst</span><br><span>+++ b/doc/man-sections/client-options=2E=
rst</span><br><span>@@ -601,6 +601,37 @@</span><br><span>   seconds for a r=
esponse before trying the next server=2E The default value</span><br><span>=
   is :code:`120`=2E This timeout includes proxy and TCP connect timeouts=
=2E</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+--server-probe</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  B=
efore the first connection attempt, probe the configured UDP remotes</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+  out-of-band and reorder =
the connection list based on the replies=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+  A small probe message is sent to the first resolved address of each =
UDP</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  remote, and ea=
ch answering server replies with its advertised priority</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  and weight=2E Servers that answered =
are tried before those that did not,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+  grouped by priority (lowest first); within a priority gr=
oup, servers are</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  p=
icked by weighted-random selection, as in DNS SRV records=2E All other</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+  remotes, including TCP=
 ones and those behind a SOCKS proxy, follow in</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+  their configured order=2E A reply counts only=
 if it comes from the address</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+  and port the probe went to=2E</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+  No remote is probed if any UDP remote uses control-channel wrapping</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+  (``--tls-auth``, ``-=
-tls-crypt`` or ``--tls-crypt-v2``), which the probe</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  does not support yet, or binds a local =
address (``--local``,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  ``--lport``, ``--bind``, or by default without ``--client``, ``--pull``=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  or ``--nobind``),=
 nor with ``--ip-remote-hint`` or</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+  ``--remote-random-hostname``=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+  At most 32 addresses are probed; further remotes are not=2E The =
probes go</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  out 5 ms=
 apart=2E Replies are collected until 50 ms after the first reply,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+  or after the final probe i=
f that was sent later, so probing usually</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+  delays the first connection attempt by the time nee=
ded to resolve each</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
  remote plus a few tens of milliseconds=2E Without any reply, it waits hal=
f</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  a second; the pr=
obing itself never takes longer=2E Probing runs once per</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  configuration, before its first conn=
ection: reconnects and SIGUSR1</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+  restarts keep the probed order, also when nothing could be pro=
bed or no</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  server a=
nswered, and a SIGHUP probes again=2E Ordering by probe replaces</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+  any order that ``--remote-ra=
ndom`` produced=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span> --static-challenge args</span><br><span>   Enable static c=
hallenge/response protocol</span><br><span> </span><br><span>diff --git a/s=
rc/openvpn/Makefile=2Eam b/src/openvpn/Makefile=2Eam</span><br><span>index =
4c8edea=2E=2E1477e11 100644</span><br><span>--- a/src/openvpn/Makefile=2Eam=
</span><br><span>+++ b/src/openvpn/Makefile=2Eam</span><br><span>@@ -122,6 =
+122,7 @@</span><br><span> 	plugin=2Ec plugin=2Eh \</span><br><span> 	pool=
=2Ec pool=2Eh \</span><br><span> 	probe=2Ec probe=2Eh \</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+	probe_client=2Ec probe_client=2Eh \</s=
pan><br><span> 	proto=2Ec proto=2Eh \</span><br><span> 	proxy=2Ec proxy=2Eh=
 \</span><br><span> 	ps=2Ec ps=2Eh \</span><br><span>diff --git a/src/openv=
pn/fdmisc=2Eh b/src/openvpn/fdmisc=2Eh</span><br><span>index 732427b=2E=2Eb=
5079bc 100644</span><br><span>--- a/src/openvpn/fdmisc=2Eh</span><br><span>=
+++ b/src/openvpn/fdmisc=2Eh</span><br><span>@@ -48,6 +48,18 @@</span><br><=
span>     FD_SET(fd, setp);</span><br><span> #endif</span><br><span> }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* FD_ISSET() for an fd that was added wi=
th openvpn_fd_set() */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+static inline bool</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+openvpn_fd_isset(socket_descriptor_t fd, const fd_set *setp)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#ifndef _WIN32</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return FD_ISSET((unsigned int)fd, setp); /* see ope=
nvpn_fd_set() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#el=
se</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return FD_ISS=
ET(fd, setp);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #undef FD_SET /* pr=
event direct use of FD_SET() */</span><br><span> </span><br><span> #endif  =
      /* FD_MISC_H */</span><br><span>diff --git a/src/openvpn/init=2Ec b/s=
rc/openvpn/init=2Ec</span><br><span>index fdb26ab=2E=2E82bf105 100644</span=
><br><span>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/ini=
t=2Ec</span><br><span>@@ -47,6 +47,7 @@</span><br><span> #include &quot;ssl=
_ncp=2Eh&quot;</span><br><span> #include &quot;tls_crypt=2Eh&quot;</span><b=
r><span> #include &quot;forward=2Eh&quot;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#include &quot;probe_client=2Eh&quot;</span><br><span=
> #include &quot;auth_token=2Eh&quot;</span><br><span> #include &quot;mss=
=2Eh&quot;</span><br><span> #include &quot;mudp=2Eh&quot;</span><br><span>@=
@ -4379,6 +4380,14 @@</span><br><span>         }</span><br><span>     }</sp=
an><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /=
* Probe configured remotes and reorder them best-first (--server-probe);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+     * no-op otherwise=
=2E Must run before next_connection_entry() picks a remote=2E */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    client_probe_and_order_rem=
otes(c);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (IS_=
SIG(c))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        goto sig;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     /* Resets all value=
s to the initial values from the config where needed */</span><br><span>   =
  pre_connect_restore(&amp;c-&gt;options, &amp;c-&gt;c2=2Egc);</span><br><s=
pan> </span><br><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/op=
tions=2Ec</span><br><span>index 68d8062=2E=2E060288e 100644</span><br><span=
>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2E=
c</span><br><span>@@ -159,6 +159,8 @@</span><br><span>     &quot;          =
            udp6, tcp6-server, tcp6-client\n&quot;</span><br><span>     &qu=
ot;--proto-force p : only consider protocol p in list of connection profile=
s=2E\n&quot;</span><br><span>     &quot;                  p =3D udp or tcp\=
n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;--=
server-probe  : For client, probe the UDP remotes before connecting and\n&q=
uot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;     =
             try them best-first=2E\n&quot;</span><br><span>     &quot;--co=
nnect-retry n [m] : For client, number of seconds to wait between\n&quot;</=
span><br><span>     &quot;                  connection retries (default=3D%=
d)=2E On repeated retries\n&quot;</span><br><span>     &quot;              =
    the wait time is exponentially increased to a maximum of m\n&quot;</spa=
n><br><span>@@ -1994,6 +1996,11 @@</span><br><span>         msg(M_USAGE, &q=
uot;OpenVPN configuration must use either --tls-server or --tls-client&quot=
;);</span><br><span>     }</span><br><span> </span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    if (options-&gt;tls_server &amp;&amp; options-=
&gt;server_probe)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_US=
AGE, &quot;--server-probe can only be used with --tls-client or --client&qu=
ot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     if (op=
tions-&gt;ssl_flags &amp; (SSLF_CLIENT_CERT_NOT_REQUIRED | SSLF_CLIENT_CERT=
_OPTIONAL))</span><br><span>     {</span><br><span>         msg(M_WARN, &qu=
ot;WARNING: POTENTIALLY DANGEROUS OPTION &quot;</span><br><span>@@ -4944,6 =
+4951,11 @@</span><br><span>         VERIFY_PERMISSION(OPT_P_GENERAL);</spa=
n><br><span>         options-&gt;mtu_test =3D true;</span><br><span>     }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if (streq(p=
[0], &quot;server-probe&quot;) &amp;&amp; !p[1])</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        VERIFY_PERMISSION(OPT_P_GENERAL);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        options-&gt;server_probe =3D t=
rue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span>     else if (streq(p[0], &quot;nice&quot;) &amp;&amp; p[1] &amp;&am=
p; !p[2])</span><br><span>     {</span><br><span>         VERIFY_PERMISSION=
(OPT_P_NICE);</span><br><span>diff --git a/src/openvpn/options=2Eh b/src/op=
envpn/options=2Eh</span><br><span>index 0112c5f=2E=2E466b79b 100644</span><=
br><span>--- a/src/openvpn/options=2Eh</span><br><span>+++ b/src/openvpn/op=
tions=2Eh</span><br><span>@@ -204,6 +204,7 @@</span><br><span>     int len;=
</span><br><span>     int current;</span><br><span>     struct connection_e=
ntry **array;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bo=
ol probed; /* --server-probe has seen this list */</span><br><span> };</spa=
n><br><span> </span><br><span> struct remote_list</span><br><span>@@ -341,6=
 +342,8 @@</span><br><span> </span><br><span>     bool mtu_test;</span><br>=
<span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool ser=
ver_probe; /* client: probe remotes (--server-probe) and connect best-first=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
>     bool mlock;</span><br><span> </span><br><span>     int keepalive_ping=
; /* a proxy for ping/ping-restart */</span><br><span>diff --git a/src/open=
vpn/probe=2Ec b/src/openvpn/probe=2Ec</span><br><span>index 138853d=2E=2E10=
d5f5b 100644</span><br><span>--- a/src/openvpn/probe=2Ec</span><br><span>++=
+ b/src/openvpn/probe=2Ec</span><br><span>@@ -29,6 +29,7 @@</span><br><span=
> #include &quot;probe=2Eh&quot;</span><br><span> #include &quot;control_ms=
g=2Eh&quot;</span><br><span> #include &quot;integer=2Eh&quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#include &quot;socket_util=2Eh&qu=
ot;</span><br><span> </span><br><span> bool</span><br><span> probe_request_=
write(struct buffer *buf, const struct probe_request *r)</span><br><span>@@=
 -163,6 +164,13 @@</span><br><span>     return diff &lt;=3D window_secs;</s=
pan><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
probe_reply_answers(const struct probe_reply *reply, const struct openvpn_s=
ockaddr *from,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
               uint64_t request_id, const struct openvpn_sockaddr *dest)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    return reply-&gt;request_id =3D=3D r=
equest_id &amp;&amp; addr_port_match(from, dest);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span> enum probe_verdict</span><br><span> probe_req=
uest_check(struct buffer *payload, uint64_t now, uint64_t window_secs,</spa=
n><br><span>                     struct probe_request *req)</span><br><span=
>diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span=
>index aa3f434=2E=2Eccfebea 100644</span><br><span>--- a/src/openvpn/probe=
=2Eh</span><br><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -188,6 =
+188,21 @@</span><br><span>  * budget the server keeps for stale requests=
=2E */</span><br><span> #define PROBE_TIMESTAMP_WINDOW 60</span><br><span> =
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct openvpn_sock=
addr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * Does a reply answer a probe? It must echo the =
probe&#39;s request_id and come</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * from the address and port the probe went to=2E</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * @param reply       the received probe reply</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param from        w=
here the reply came from</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * @param request_id  the probe&#39;s request_id</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @param dest        where the probe wen=
t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return true if=
 the reply answers that probe</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool p=
robe_reply_answers(const struct probe_reply *reply, const struct openvpn_so=
ckaddr *from,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
                   uint64_t request_id, const struct openvpn_sockaddr *dest=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>=
 /** what probe_request_check() made of a received message */</span><br><sp=
an> enum probe_verdict</span><br><span> {</span><br><span>diff --git a/src/=
openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec</span><br><span>new=
 file mode 100644</span><br><span>index 0000000=2E=2Ef65a9f7</span><br><spa=
n>--- /dev/null</span><br><span>+++ b/src/openvpn/probe_client=2Ec</span><b=
r><span>@@ -0,0 +1,625 @@</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN=
 -- An application to securely tunnel IP networks</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ *             over a single TCP/UDP port, wi=
th support for SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *             session authentication and key exchange,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *             packet encrypti=
on, packet authentication, and</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *             packet compression=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *  Copyright (C) 2002-2026 OpenVPN Inc &lt;sales@openvpn=2Enet&=
gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *  This program is free software=
; you can redistribute it and/or modify</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *  it under the terms of the GNU General Public Licens=
e version 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as p=
ublished by the Free Software Foundation=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *  This program is distributed in the hope that it will be useful,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY =
WARRANTY; without even the implied warranty of</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR =
PURPOSE=2E  See the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *  GNU General Public License for more details=2E</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ *  You should have received a copy of the GNU General Public=
 License along</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  w=
ith this program; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#include &quot;config=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#include &quot;syshead=2Eh&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifd=
ef _WIN32</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &=
lt;timeapi=2Eh&gt; /* timeBeginPeriod() */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;probe_client=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#include &quot;openvpn=2Eh&quot;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#include &quot;probe=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &quot;ssl_pkt=2Eh&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;session_id=2E=
h&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &qu=
ot;socket=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#include &quot;socket_util=2Eh&quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#include &quot;resolve=2Eh&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#include &quot;otime=2Eh&quot;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#include &quot;fdmisc=2Eh&quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;crypto=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;error=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;me=
mdbg=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Ceiling on the whole =
probe phase, however the cut-off below falls=2E It is</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * also how long we wait when no remote a=
nswers=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define=
 PROBE_WINDOW_MS 500</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Gap between two=
 consecutive probe transmissions=2E Probes go out spread rather</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * than back to back, so a long=
 remote list does not arrive at the first hop as</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * one burst=2E The gap is not idle: replies a=
re collected during it=2E */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#define PROBE_SPACING_MS 5</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
How long we keep listening after the first reply, or after the final probe<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * sent if that came=
 later=2E Until the first reply we wait for one, up to the</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * window; after it the other remote=
s get this long to be comparable=2E */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#define PROBE_CUTOFF_MS 50</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+/* Most probes sent in one wave=2E Remotes beyond it are not probed =
and keep</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * their co=
nfigured order behind the ones that answered=2E */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#define PROBE_WAVE_MAX 32</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+/* One probe socket per address family in use=2E */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_AF_V4    0<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_AF_V6 =
   1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_A=
F_COUNT 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+/* [opcode | key_id] [client =
session id] [probe request TLV] */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER=
_LEN + PROBE_REQUEST_LEN)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* One probe,=
 to an address and port=2E Connection entries that resolve to the</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * same address and port shar=
e it=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct pr=
obe</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    struct openvpn_sockaddr dest;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    socklen_t destle=
n;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool sent;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool answered;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint64_t request_id=
; /* random, so a reply cannot be forged without having</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                          * seen the pr=
obe */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct pr=
obe_reply reply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+struct probe_run</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEF=
INED if that AF is unavailable */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    struct probe *probes;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    int n_probes;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    int pending; /* probes sent and not answered yet */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct session_id=
 client_sid;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct probe_request req;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    uint8_t packet[PROBE_PACKET_LEN];</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    struct timeval last_send;   /* when the most recen=
t probe went out */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct timeval first_reply; /* arrival of the first reply */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    bool got_reply;           =
  /* first_reply is set */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct timeval window_end;  /* ceiling for the whole run */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* Windows waits in ~15=2E6 ms ticks by default, coarser tha=
n the 5 ms spacing</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* and the 50 ms cut-off (32 gaps would take the whole window), so ask for 1=
 ms</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * during the ru=
n=2E Returns whether it was raised, for</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * probe_timer_resolution_end()=2E */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+probe_timer_resolution_begin(void)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    return timeBeginPeriod(1) =3D=3D TIMERR_NOERROR;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    return false;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_timer_resoluti=
on_end(bool raised)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN32</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (raised)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        timeEndPeriod(1);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    (void)raised;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/* dest =3D base + ms */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_tv_add_ms(struct timeval *dest, con=
st struct timeval *base, long ms)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
dest-&gt;tv_sec =3D base-&gt;tv_sec + ms / 1000;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    dest-&gt;tv_usec =3D base-&gt;tv_usec + (m=
s % 1000) * 1000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  if (dest-&gt;tv_usec &gt;=3D 1000000)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        dest-&gt;tv_sec +=3D 1;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        dest-&gt;tv_usec -=3D 1000000;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Is a strict=
ly before b? */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stat=
ic bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_tv_bef=
ore(const struct timeval *a, const struct timeval *b)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    return (a-&gt;tv_sec !=3D b-&gt;tv_sec) ? (a-&gt;tv_sec=
 &lt; b-&gt;tv_sec) : (a-&gt;tv_usec &lt; b-&gt;tv_usec);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/* af is an int so callers can pass addrinfo::ai_family without a narrowin=
g</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * conversion=2E *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+probe_af_index(int af)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return (af =3D=3D AF_INET6) ? PROBE_A=
F_V6 : PROBE_AF_V4;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/* Can this entry be probed? Only a d=
irect UDP remote can answer=2E CE_DISABLED</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * entries are skipped by next_connection_entry(), s=
o probing them would rank a</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * remote we are never going to use=2E */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+probe_eligible(const struct connection_entry *ce)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return ce-&gt;remote &amp;&amp; proto=
_is_udp(ce-&gt;proto) &amp;&amp; !ce-&gt;socks_proxy_server</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+           &amp;&amp; !(ce-&gt;flag=
s &amp; CE_DISABLED);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+/* Send probe p, under a fresh rand=
om request_id=2E The packet is the</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * plaintext</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *   [opcode | key_id=3D0] [client session id] [probe request TLV]<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * that tls_wrap_con=
trol_v2_standalone() builds on the server, minus the</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * control-channel wrapping, which is a f=
ollow-up=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stati=
c bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_send(st=
ruct probe_run *run, struct probe *p)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    const socket_descriptor_t sd =3D run-&gt;sd[probe_af_index(p-&gt;dest=
=2Eaddr=2Esa=2Esa_family)];</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    if (sd =3D=3D SOCKET_UNDEFINED)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        return false; /* family not probed, see probe_sockets_ope=
n() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct buffer probe;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    buf_set_write(&amp;probe, run-&gt;pac=
ket, sizeof(run-&gt;packet));</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    if (!rand_bytes((uint8_t *)&amp;p-&gt;request_id, sizeof(p-&g=
t;request_id)))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW,=
 &quot;server-probe: no randomness available for a probe&quot;);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        return false;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    run-&gt;req=2Erequest_id =3D p-&gt;re=
quest_id;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!b=
uf_write_u8(&amp;probe, (uint8_t)(P_CONTROL_V2 &lt;&lt; P_OPCODE_SHIFT))</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        || !session_id=
_write(&amp;run-&gt;client_sid, &amp;probe) || !probe_request_write(&amp;pr=
obe, &amp;run-&gt;req))</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ms=
g(D_LOW, &quot;server-probe: could not build a probe&quot;);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        return false;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    ASSERT(BLEN(&amp;probe) =3D=3D (int)PROBE_=
PACKET_LEN);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    if (sendto(sd, (const =
char *)BPTR(&amp;probe), PROBE_PACKET_LEN, 0,</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+               (const struct sockaddr *)&amp;p-&g=
t;dest, p-&gt;destlen)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_L=
OW | M_ERRNO, &quot;server-probe: probe send failed&quot;);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        return false;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    openvpn_gettimeofday(&amp;run-&gt;last_send=
, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p-&gt;s=
ent =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ru=
n-&gt;pending++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 return true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Return the probe to addr, adding one i=
f there is none yet, or NULL if the</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ * wave is full=2E */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+static struct probe *</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+probe_add(struct probe_run *run, const struct sockaddr =
*addr, socklen_t addrlen)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct o=
penvpn_sockaddr dest;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    CLEAR(dest);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   memcpy(&amp;dest, addr, (size_t)addrlen);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    for (int k =3D 0; k &lt; run-&gt;n_probes; k++=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        if (addr_port_match(&amp=
;run-&gt;probes[k]=2Edest, &amp;dest))</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            return &amp;run-&gt;probes[k];</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    if (run-&gt;n_probes =3D=3D PROBE_WAVE_MAX)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        return NULL;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct probe *p =3D &amp;run-&gt;probes[run-&gt;n_probes++];=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    *p =3D (struct =
probe){ =2Edest =3D dest, =2Edestlen =3D addrlen };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return p;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Open a=
 probe socket for each address family in use, with the socket options</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * of the connection sock=
et=2E Returns the number of sockets opened=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+static int</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+probe_sockets_open(struct probe_run *run, const bool ne=
ed[PROBE_AF_COUNT], const struct options *o)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    static const int families[PROBE_AF_COUNT] =3D { AF_INET, AF_INET=
6 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struc=
t socket_buffer_size sbs =3D { =2Ercvbuf =3D o-&gt;rcvbuf, =2Esndbuf =3D o-=
&gt;sndbuf };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    in=
t opened =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i=
 &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 if (!need[i])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            con=
tinue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        run-&gt;sd[i] =
=3D create_socket_udp_configured((sa_family_t)families[i], o-&gt;sockflags,=
 &amp;sbs,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
                                         o-&gt;mark, o-&gt;bind_dev, NULL, =
false, true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  if (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            msg(D_LOW, &quot;server-probe: no usable %s sock=
et, not probing %s remotes&quot;,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                addr_family_name(families[i]), addr_family_na=
me(families[i]));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /*=
 select() can report a datagram that is then dropped, e=2Eg=2E for a bad</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+         * checksum, s=
o a blocking recvfrom() could wait past the deadline=2E */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        set_nonblock(run-&gt;sd[i]);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_ANDRO=
ID</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* Keep t=
he probes out of the tunnel=2E Done before the wave is timed,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+         * as the call waits for =
the GUI=2E A local peer is not protected, so</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+         * pass a non-local one=2E */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        for (int k =3D 0; k &lt;=
 run-&gt;n_probes; k++)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      const struct sockaddr *sa =3D &amp;run-&gt;probes[k]=2Edest=2Eaddr=2E=
sa;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (=
probe_af_index(sa-&gt;sa_family) =3D=3D i &amp;&amp; !addr_local(sa))</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                protect_fd_nonl=
ocal(run-&gt;sd[i], sa);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                break;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        opened++;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    return opened;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_so=
ckets_close(struct probe_run *run)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            openvpn_close_socket(run-&gt;=
sd[i]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
run-&gt;sd[i] =3D SOCKET_UNDEFINED;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+/* Record a received datagram if it answers o=
ne of our probes, from the address</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * and port that probe went to=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+probe_handle_reply(struct probe_run *run, const u=
int8_t *data, int len,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                   const struct openvpn_sockaddr *from)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    struct buffer buf;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    buf_set_read(&amp;buf, data, (size_t)len);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_reply r=
eply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!probe=
_reply_from_packet(&amp;buf, &amp;reply))</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        return;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    for (int k =3D 0; k &lt; =
run-&gt;n_probes; k++)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        str=
uct probe *p =3D &amp;run-&gt;probes[k];</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        if (p-&gt;sent &amp;&amp; !p-&gt;answered &amp=
;&amp; probe_reply_answers(&amp;reply, from, p-&gt;request_id, &amp;p-&gt;d=
est))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            p-&gt;answer=
ed =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     p-&gt;reply =3D reply;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            run-&gt;pending--;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            if (!run-&gt;got_reply)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                openvpn_gettimeofday(&amp;run-=
&gt;first_reply, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                run-&gt;got_reply =3D true;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            return;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/* Receive replies until deadline=2E Wi=
th final, also return once no probe is</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * pending, or once the first reply arrives, as it moves=
 the cut-off=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
tatic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_rec=
eive_until(struct probe_run *run, const struct timeval *deadline, bool fina=
l)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    const bool had_reply =3D run-&g=
t;got_reply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    whi=
le (!final || (run-&gt;pending &gt; 0 &amp;&amp; run-&gt;got_reply =3D=3D h=
ad_reply))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct timeval =
tnow, timeout;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   openvpn_gettimeofday(&amp;tnow, NULL);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        if (!probe_tv_before(&amp;tnow, deadline))</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            return;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        tv_delta(&amp;timeout, &amp;tnow,=
 deadline);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        fd_set readfds;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        FD_ZERO(&amp;re=
adfds);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        sock=
et_descriptor_t maxsd =3D 0;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            if (run-&gt;sd[i] !=3D SOCKET=
_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
  openvpn_fd_set(run-&gt;sd[i], &amp;readfds);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                if (run-&gt;sd[i] &gt; maxsd)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                    maxs=
d =3D run-&gt;sd[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const int=
 ready =3D openvpn_select(maxsd + 1, &amp;readfds, NULL, NULL, &amp;timeout=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ready=
 &lt; 0 &amp;&amp; openvpn_errno() =3D=3D EINTR)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            continue; /* a signal we do not act on, e=2E=
g=2E SIGUSR2 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (re=
ady &lt;=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            ret=
urn; /* deadline reached, or error */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        for=
 (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            if (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED || !open=
vpn_fd_isset(run-&gt;sd[i], &amp;readfds))</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                continue;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            /* A reply may carry TLVs we do not know yet a=
nd must skip, so take</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+             * up to a control channel packet=2E One byte more tells a lo=
nger,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             *=
 truncated datagram apart, which we cannot read and drop=2E */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            uint8_t data[TLS_CHA=
NNEL_BUF_SIZE + 1];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            struct openvpn_sockaddr from;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            CLEAR(from);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            socklen_t fromlen =3D sizeof(from);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            int len =
=3D (int)recvfrom(run-&gt;sd[i], (char *)data, (int)sizeof(data), 0,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                          =
          (struct sockaddr *)&amp;from, &amp;fromlen);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            if (len &gt; 0 &amp;&amp; le=
n &lt;=3D TLS_CHANNEL_BUF_SIZE)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                probe_handle_reply(run, data, len, &amp;from);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Send one wave =
of probes PROBE_SPACING_MS apart, collecting replies in the</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * gaps=2E Then wait for the first =
reply, up to the window, and listen on until</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * PROBE_CUTOFF_MS after it, or after the final pr=
obe if that came later=2E */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+probe_wave(struct probe_run *run, const struct signal_info *sig)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    for (int k =3D 0; k &lt; run-&gt;n_probes &=
amp;&amp; !sig-&gt;signal_received; k++)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (!probe_send(run, &amp;run-&gt;probes[k]))</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            continue;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        struct timeval gap_end;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        probe_tv_add_ms(&amp;gap_end, &amp;run-&gt;last_se=
nd, PROBE_SPACING_MS);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        if (probe_tv_before(&amp;run-&gt;window_end, &amp;gap_end))</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            gap_end =3D run-&gt;wi=
ndow_end;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        probe_receiv=
e_until(run, &amp;gap_end, false);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Before a re=
ply the deadline is the window&#39;s end; the first reply</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+     * shortens it, so compute it aga=
in then=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    wh=
ile (run-&gt;pending &gt; 0 &amp;&amp; !sig-&gt;signal_received)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        struct timeval deadline =3D run-&gt;=
window_end;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
if (run-&gt;got_reply)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     const struct timeval *anchor =3D &amp;run-&gt;last_send;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            if (probe_tv_before(a=
nchor, &amp;run-&gt;first_reply))</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                anchor =3D &amp;run-&gt;first_reply;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            probe_tv_add_ms(&amp;deadlin=
e, anchor, PROBE_CUTOFF_MS);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            if (probe_tv_before(&amp;run-&gt;window_end, &amp;dead=
line))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                dea=
dline =3D run-&gt;window_end;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  const bool had_reply =3D run-&gt;got_reply;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        probe_receive_until(run, &amp;deadline, t=
rue);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ru=
n-&gt;got_reply =3D=3D had_reply)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            break;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* Permute the connection list so entries appear in ranked=
 order=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_apply_ord=
er(struct connection_list *l, const struct probe_result *ranked,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                  struct gc_ar=
ena *gc)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct connection_entry *=
*reordered =3D gc_malloc(sizeof(*reordered) * (size_t)l-&gt;len, false, gc)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D=
 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 reordered[i] =3D l-&gt;array[ranked[i]=2Eindex];</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    memcpy(l-&gt;array, reordered, sizeof(*l-&gt;array) * (=
size_t)l-&gt;len);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+client_probe_and_order_remotes(struct context *c)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* Probe once per connection list, be=
fore its first connection attempt:</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+     * reconnects keep the probed order, a reloaded config i=
s probed again=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
   * With --ip-remote-hint every entry connects to the same address, and wi=
th</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * --remote-r=
andom-hostname not to the one we would resolve=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct connection_list *l =3D c-&gt;o=
ptions=2Econnection_list;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    if (!c-&gt;options=2Eserver_probe || !l || l-&gt;probed || l-&gt;=
len &lt;=3D 1 || c-&gt;options=2Eip_remote_hint</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        || (c-&gt;options=2Esockflags &amp; SF_=
HOST_RANDOMIZE))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* The probe sockets are not bound to a local addr=
ess yet, so a remote whose</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+     * connection socket is would be probed from a different source=
=2E The probes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
* are not wrapped yet either, and must not go out in plaintext where the</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+     * connection is w=
rapped=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for=
 (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        const struct connection_entry *ce =3D l-&gt;array[i];</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        if (!probe_eligible(c=
e))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            continue;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        if (ce-&gt;bind_local)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            l-&gt;probed =3D true=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(M_=
INFO, &quot;server-probe: %s:%s binds a local address (--local, --lport, --=
bind,&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
                &quot; or no --client/--pull/--nobind); not probing, using =
configured order&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                ce-&gt;remote, ce-&gt;remote_port);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            return;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        if (ce-&gt;tls_auth_file || ce-&gt;tls_cr=
ypt_file || ce-&gt;tls_crypt_v2_file)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            l-&gt;probed =3D true;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            msg(M_INFO, &quot;server-probe: %s:%s us=
es --tls-auth, --tls-crypt or --tls-crypt-v2;&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                        &quot; not probin=
g, using configured order&quot;,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                ce-&gt;remote, ce-&gt;remote_port);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            return;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    struct probe_run run =3D { =2Esd =3D { SOCKET_UNDEFI=
NED, SOCKET_UNDEFINED } };</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes) * (size_t)l-&gt=
;len, true, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct probe **probe_of =3D gc_malloc(sizeof(*probe_of) * (size_t)l-&=
gt;len, true, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct probe_result *results =3D gc_malloc(sizeof(*results) * (size=
_t)l-&gt;len, true, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Re=
solve every remote first, so only the address families in use get a</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+     * probe socket=2E ce-&=
gt;af honours a udp4/udp6 remote, as the connection does=2E */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    bool need_af[PROBE_AF_COUNT]=
 =3D { false, false };</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    int beyond =3D 0; /* entries not probed, as the wave is full */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i =
&lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        resul=
ts[i]=2Eindex =3D i;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const stru=
ct connection_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        if (!probe_eligible(ce) || c-&gt;sig-&gt;si=
gnal_received)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            con=
tinue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* with --prere=
solve the address is already in the cache */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        const unsigned int flags =3D GETADDR_RESOL=
VE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        struct addrinfo *ai =3D NULL;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        const bool cached =3D get_c=
ached_dns_entry(c-&gt;c1=2Edns_cache, ce-&gt;remote, ce-&gt;remote_port,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                      =
                           ce-&gt;af, flags, &amp;ai)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                            =3D=3D 0;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!cached</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            &amp;&amp; =
(openvpn_getaddrinfo(flags, ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig=
, ce-&gt;af, &amp;ai) !=3D 0</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                || !ai))</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            msg(D_LOW, &quot;server-probe: %s:%s: could not resolve&quo=
t;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            continue;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        /* the first address, as getaddrinfo() ordered them */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ai-&gt;a=
i_family =3D=3D AF_INET || ai-&gt;ai_family =3D=3D AF_INET6)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            probe_of[i] =3D probe_add(&amp;r=
un, ai-&gt;ai_addr, (socklen_t)ai-&gt;ai_addrlen);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            need_af[probe_af_index(ai-&gt;ai=
_family)] |=3D probe_of[i] !=3D NULL;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            beyond +=3D probe_of[i] =3D=3D NULL;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (!cached)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            freeaddrinfo(ai);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /=
* All probes carry the same session id and timestamp, taken after</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+     * resolution so a slow r=
esolver cannot make it stale; only the request_id</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+     * differs=2E We never continue a handsha=
ke from a reply, so ask for a probe</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+     * only: the server then answers connect_lifetime 0, an=
d it does not mean</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
    * the connection is refused=2E */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    update_time();</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    session_id_random(&amp;run=2Eclient_sid);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    run=2Ereq =3D (struct probe_=
request){ =2Etimestamp =3D (uint64_t)now,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                                      =2Eflags =3D PR=
OBE_REQUEST_FLAG_PROBE_ONLY };</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (=
c-&gt;sig-&gt;signal_received)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        return; /* probe again after the restart */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    if (probe_sockets_open(&amp;run, need_af, &amp;c-&=
gt;options) =3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        l-&g=
t;probed =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       msg(M_INFO, &quot;server-probe: nothing to probe; using configured o=
rder&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    struct timeval start;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    openvpn_gettimeofday(&amp;st=
art, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    prob=
e_tv_add_ms(&amp;run=2Ewindow_end, &amp;start, PROBE_WINDOW_MS);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    const bool timer_raised =3D probe_timer_resol=
ution_begin();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p=
robe_wave(&amp;run, c-&gt;sig);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    probe_timer_resolution_end(timer_raised);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    probe_sockets_close(&amp;run);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (c-&gt;sig-&gt;=
signal_received)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&=
amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ret=
urn; /* probe again after the restart */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    l-&gt;probed =3D true;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /=
* Credit each entry with its probe&#39;s outcome and log it, while results[=
i]</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * still maps=
 to array[i]=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   int probed =3D 0, responded =3D 0, unprobed =3D 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i=
++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        const struct connectio=
n_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        const struct probe *p =3D probe_of[i];</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        if (!p)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            continue;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        if (!p-&gt;sent)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            unprobed++;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            continue;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        probed++;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        if (p-&gt;answered)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            results[i]=2Eresponded =3D true;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            results[i]=2Ereply =3D p-&gt;reply=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            respon=
ded++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            m=
sg(D_LOW, &quot;server-probe: %s:%s answered (priority %d, weight %d)&quot;=
, ce-&gt;remote,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
             ce-&gt;remote_port, p-&gt;reply=2Epriority, p-&gt;reply=2Eweig=
ht);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        else</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe=
: %s:%s did not answer&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    if (unprobed || beyond)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: %d remote(s) not pro=
bed (no usable socket, or beyond %d probes)&quot;,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            unprobed + beyond, PROBE_WAVE_MA=
X);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    /* Rank best-first and reorder the connection=
 list accordingly=2E Without a</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+     * round-trip time every responder is a candidate, so the ma=
rgin is moot=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   probe_rank_results(results, l-&gt;len, -1, get_random);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    probe_apply_order(l, results, &a=
mp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    msg(M_INFO, &quot;server-pr=
obe: %d of %d probed remote(s) answered; %s&quot;, responded, probed,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        responded ? &quot=
;connecting best-first&quot; : &quot;keeping the configured order&quot;);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0;=
 i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ms=
g(D_LOW, &quot;server-probe:   %d=2E %s:%s&quot;, i + 1, l-&gt;array[i]-&gt=
;remote,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 l-&gt;array[i]-&gt;remote_port);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span=
>diff --git a/src/openvpn/probe_client=2Eh b/src/openvpn/probe_client=2Eh</=
span><br><span>new file mode 100644</span><br><span>index 0000000=2E=2Ec2c4=
0f6</span><br><span>--- /dev/null</span><br><span>+++ b/src/openvpn/probe_c=
lient=2Eh</span><br><span>@@ -0,0 +1,44 @@</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *  OpenVPN -- An application to securely tunnel IP networks</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ *             over a single=
 TCP/UDP port, with support for SSL/TLS-based</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *             session authentication and key exc=
hange,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *           =
  packet encryption, packet authentication, and</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *             packet compression=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *  Copyright (C) 2002-2026 OpenVPN Inc &lt;sal=
es@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This program=
 is free software; you can redistribute it and/or modify</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ *  it under the terms of the GNU Gene=
ral Public License version 2</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *  as published by the Free Software Foundation=2E</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *  This program is distributed in the hope that it=
 will be useful,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
 but WITHOUT ANY WARRANTY; without even the implied warranty of</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS =
FOR A PARTICULAR PURPOSE=2E  See the</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *  GNU General Public License for more details=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *  You should have received a copy of the G=
NU General Public License along</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *  with this program; if not, see &lt;https://www=2Egnu=2Eorg/=
licenses/&gt;=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * @file</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * Client-side server-probe phase: before connecting, optionally =
probe the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * configu=
red UDP remotes with a P_CONTROL_V2 probe request and order them</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * best-first, so the connecti=
on loop tries the most suitable server first=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef=
 PROBE_CLIENT_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#def=
ine PROBE_CLIENT_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct context;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * Probe the configured UDP remotes and reorder the conne=
ction list best-first=2E</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Does noth=
ing unless --server-probe is enabled=2E On any failure (or if no</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * server answers), the config=
ured remote order is left unchanged and the</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * normal connection sequence proceeds=2E</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+void client_probe_and_order_remotes(struct co=
ntext *c);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#endif /* PROBE_CLIENT_H */<=
/span><br><span>diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2E=
c</span><br><span>index 27b4236=2E=2Ee9f129f 100644</span><br><span>--- a/s=
rc/openvpn/socket=2Ec</span><br><span>+++ b/src/openvpn/socket=2Ec</span><b=
r><span>@@ -374,7 +374,7 @@</span><br><span> }</span><br><span> </span><br>=
<span> #ifdef TARGET_ANDROID</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+v=
oid</span><br><span> protect_fd_nonlocal(int fd, const struct sockaddr *add=
r)</span><br><span> {</span><br><span>     if (!management)</span><br><span=
>diff --git a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh</span><br><sp=
an>index cc9519b=2E=2E75f8191 100644</span><br><span>--- a/src/openvpn/sock=
et=2Eh</span><br><span>+++ b/src/openvpn/socket=2Eh</span><br><span>@@ -373=
,6 +373,12 @@</span><br><span> void sd_close(socket_descriptor_t *sd);</spa=
n><br><span> #endif</span><br><span> </span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#ifdef TARGET_ANDROID</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+/* Hand fd to the VPNService API to keep it out of the =
tunnel; a no-op for a</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * local addr=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+void protect_fd_nonlocal(int fd, const struct sockaddr *addr);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> void bad_address_length=
(int actual, int expected);</span><br><span> </span><br><span> /* IPV4_INVA=
LID_ADDR: returned by link_socket_current_remote()</span><br><span>diff --g=
it a/src/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=2Ec</span><br><span>inde=
x 2949b2e=2E=2E36f03f2 100644</span><br><span>--- a/src/openvpn/ssl_pkt=2Ec=
</span><br><span>+++ b/src/openvpn/ssl_pkt=2Ec</span><br><span>@@ -34,6 +34=
,7 @@</span><br><span> #include &quot;siphash=2Eh&quot;</span><br><span> #i=
nclude &quot;tls_crypt=2Eh&quot;</span><br><span> #include &quot;control_ms=
g=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include=
 &quot;probe=2Eh&quot;</span><br><span> </span><br><span> /*</span><br><spa=
n>  * Dependent on hmac size, opcode size, and session_id size=2E</span><br=
><span>@@ -488,6 +489,14 @@</span><br><span>     return buf;</span><br><spa=
n> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_reply_=
from_packet(struct buffer *packet, struct probe_reply *reply)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    /* [opcode | key_id] [server session id] [TLVs]=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return BLEN(=
packet) &gt;=3D 1 + (int)SID_SIZE &amp;&amp; (*BPTR(packet) &gt;&gt; P_OPCO=
DE_SHIFT) =3D=3D P_CONTROL_V2</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+           &amp;&amp; buf_advance(packet, 1 + SID_SIZE) &amp;&amp=
; probe_reply_find(packet, reply);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span> struct session_id</span><br><span> calculate_session_id_hmac=
(struct session_id client_sid, const struct openvpn_sockaddr *from,</span><=
br><span>                           const uint8_t *key, int handwindow, int=
 offset)</span><br><span>diff --git a/src/openvpn/ssl_pkt=2Eh b/src/openvpn=
/ssl_pkt=2Eh</span><br><span>index 4390b3f=2E=2Efd99325 100644</span><br><s=
pan>--- a/src/openvpn/ssl_pkt=2Eh</span><br><span>+++ b/src/openvpn/ssl_pkt=
=2Eh</span><br><span>@@ -296,6 +296,19 @@</span><br><span>                 =
                             const struct session_id *own_sid,</span><br><s=
pan>                                              const struct buffer *payl=
oad);</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+struct probe_reply;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * Read the probe reply from a =
received datagram: a P_CONTROL_V2 packet holding</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * one=2E Which probe it answers, by request_i=
d and source address and port, is</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * for the caller to check=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * @param packet   the datagram; consumed as it is read</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * @param reply    filled with t=
he probe reply on success</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * @return true if the datagram is a well-formed probe reply</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+bool probe_reply_from_packet(struct buffer *=
packet, struct probe_reply *reply);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span> </span><br><span> /**</span><br><span>  *=
 Extracts a control channel message from buf and adjusts the size of</span>=
<br><span>diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_t=
ests/openvpn/test_pkt=2Ec</span><br><span>index 9b12bdb=2E=2E23f28b2 100644=
</span><br><span>--- a/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><spa=
n>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>@@ -1000,6 +1=
000,51 @@</span><br><span>     free_tas(&amp;tas_server);</span><br><span> =
}</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
/* A reply packet as a server sends it: [opcode | key_id] [session id] [rep=
ly TLV]=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static=
 struct buffer</span><br><span style=3D"color: hsl(120, 100%, 40%);">+reply=
_packet(uint8_t opcode, uint64_t request_id, struct gc_arena *gc)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf_gc(128, gc)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct s=
ession_id sid =3D { { 1, 2, 3, 4, 5, 6, 7, 8 } };</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    const struct probe_reply reply =3D { =2Er=
equest_id =3D request_id, =2Epriority =3D 3 };</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_true(buf_write_u8(&amp;buf, (uint8_t)=
(opcode &lt;&lt; P_OPCODE_SHIFT)));</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_true(session_id_write(&amp;sid, &amp;buf));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_re=
ply_write(&amp;buf, &amp;reply));</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    return buf;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+/* A reply packet is read w=
ith its request_id and values=2E */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+test_probe_reply_from_packet(void **ut_state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe_reply out =3D { 0 };</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D reply_packet(P_=
CONTROL_V2, 1003, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_true(probe_reply_from_packet(&amp;buf, &amp;out));</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(out=2Ereq=
uest_id =3D=3D 1003);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_int_equal(out=2Epriority, 3);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+/* Another opcode, or a packet =
too short for a session id, is no probe reply=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+test_probe_reply_from_packet_rejects(void **ut_st=
ate)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new=
();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe=
_reply out =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer=
 buf =3D reply_packet(P_CONTROL_V1, 1000, &amp;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_reply_from_packet(=
&amp;buf, &amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf =3D reply=
_packet(P_CONTROL_V2, 1000, &amp;gc);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    buf=2Elen =3D (int)SID_SIZE; /* opcode and all but on=
e session id byte */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_false(probe_reply_from_packet(&amp;buf, &amp;out));</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span> static void</span><br><span> test_extract_contro=
l_message(void **ut_state)</span><br><span> {</span><br><span>@@ -1056,6 +1=
101,8 @@</span><br><span>         cmocka_unit_test(test_control_v2_standalo=
ne_tls_auth),</span><br><span>         cmocka_unit_test(test_control_v2_sta=
ndalone_tls_crypt),</span><br><span>         cmocka_unit_test(test_write_co=
ntrol_auth_out_buf),</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        cmocka_unit_test(test_probe_reply_from_packet),</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_re=
ply_from_packet_rejects),</span><br><span>         cmocka_unit_test(test_ex=
tract_control_message),</span><br><span>         cmocka_unit_test(test_tlv_=
write_u16_wire_format),</span><br><span>         cmocka_unit_test(test_tlv_=
header_roundtrip),</span><br><span>@@ -1090,6 +1137,8 @@</span><br><span>  =
       cmocka_unit_test(test_probe_reply_find_rejects_unknown_mandatory),</=
span><br><span>         cmocka_unit_test(test_probe_reply_find_missing),</s=
pan><br><span>         cmocka_unit_test(test_probe_reply_find_request_tlv),=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit=
_test(test_probe_reply_answers),</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        cmocka_unit_test(test_probe_reply_answers_v6),</span><=
br><span>         cmocka_unit_test(test_rank_responder_before_nonresponder)=
,</span><br><span>         cmocka_unit_test(test_rank_by_priority),</span><=
br><span>         cmocka_unit_test(test_rank_candidate_band),</span><br><sp=
an>diff --git a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/=
openvpn/test_probe=2Ec</span><br><span>index 594132a=2E=2Ee0429f4 100644</s=
pan><br><span>--- a/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span=
>+++ b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>@@ -32,6 +32=
,7 @@</span><br><span> #include &lt;cmocka=2Eh&gt;</span><br><span> </span>=
<br><span> #include &quot;control_msg=2Eh&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#include &quot;socket_util=2Eh&quot;</span><br>=
<span> #include &quot;probe=2Eh&quot;</span><br><span> #include &quot;test_=
common=2Eh&quot;</span><br><span> #include &quot;test_probe=2Eh&quot;</span=
><br><span>@@ -719,6 +720,66 @@</span><br><span>     assert_int_equal(r[2]=
=2Eindex, 1);</span><br><span> }</span><br><span> </span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+static struct openvpn_sockaddr</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+sockaddr_v4(const char *ip, uint1=
6_t port)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct openvpn_sockaddr =
a;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(a);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=2Eaddr=2Ein4=2Esi=
n_family =3D AF_INET;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    a=2Eaddr=2Ein4=2Esin_port =3D htons(port);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_int_equal(inet_pton(AF_INET, ip, &a=
mp;a=2Eaddr=2Ein4=2Esin_addr), 1);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    return a;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+static struct openvpn_sockad=
dr</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sockaddr_v6(const=
 char *ip, uint16_t port)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct o=
penvpn_sockaddr a;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   CLEAR(a);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
=2Eaddr=2Ein6=2Esin6_family =3D AF_INET6;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    a=2Eaddr=2Ein6=2Esin6_port =3D htons(port);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(inet=
_pton(AF_INET6, ip, &amp;a=2Eaddr=2Ein6=2Esin6_addr), 1);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    return a;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
A reply counts only with the probe&#39;s request_id, from the address and p=
ort</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * the probe wen=
t to=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_answers=
(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct probe_=
reply reply =3D { =2Erequest_id =3D 0x1122334455667788 };</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    const struct openvpn_sockaddr des=
t =3D sockaddr_v4(&quot;192=2E0=2E2=2E1&quot;, 1194);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct openvpn_sockaddr from =3D dest;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_answers(&=
amp;reply, &amp;from, 0x1122334455667788, &amp;dest));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_reply_answers(&am=
p;reply, &amp;from, 0x1122334455667789, &amp;dest));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    from =3D sockaddr_v4(&quot;192=2E0=2E2=2E1&quot;, 1195);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(pr=
obe_reply_answers(&amp;reply, &amp;from, 0x1122334455667788, &amp;dest));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    from =3D sockaddr_v4(&quot;192=2E0=
=2E2=2E2&quot;, 1194);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_false(probe_reply_answers(&amp;reply, &amp;from, 0x1122334455=
667788, &amp;dest));</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    from =3D socka=
ddr_v6(&quot;::ffff:192=2E0=2E2=2E1&quot;, 1194);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_false(probe_reply_answers(&amp;rep=
ly, &amp;from, 0x1122334455667788, &amp;dest));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_answers=
_v6(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct pro=
be_reply reply =3D { =2Erequest_id =3D 42 };</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    const struct openvpn_sockaddr dest =3D sockadd=
r_v6(&quot;2001:db8::1&quot;, 1194);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct openvpn_sockaddr from =3D sockaddr_v6(&quot;2001:db8::1&quot;, 119=
4);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(=
probe_reply_answers(&amp;reply, &amp;from, 42, &amp;dest));</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    from =3D sockaddr_v6(&quot;2001:db8::2&quot;, 1194=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(=
probe_reply_answers(&amp;reply, &amp;from, 42, &amp;dest));</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    from =3D sockaddr_v6(&quot;2001:db8::1&quot;, 1195=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(=
probe_reply_answers(&amp;reply, &amp;from, 42, &amp;dest));</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span> /* Responders rank ahead of non-res=
ponders regardless of index order=2E */</span><br><span> void</span><br><sp=
an> test_rank_responder_before_nonresponder(void **state)</span><br><span>d=
iff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/tests/unit_tests/open=
vpn/test_probe=2Eh</span><br><span>index 8859ede=2E=2E8558dc6 100644</span>=
<br><span>--- a/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>+++=
 b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>@@ -78,6 +78,10 =
@@</span><br><span> </span><br><span> void test_probe_reply_find_request_tl=
v(void **state);</span><br><span> </span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+void test_probe_reply_answers(void **state);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+void test_probe_reply_answers_v6(void **state);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> void tes=
t_rank_responder_before_nonresponder(void **state);</span><br><span> </span=
><br><span> void test_rank_by_priority(void **state);</span><br></pre><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=
=3Demail">change 1747</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1747?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2 </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 1747 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 42 </div>
<div style=3D"display:none"> Gerrit=
-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@m=
andelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ste=
ffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@man=
delbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Lev =
Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-Attention: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>

</body></html>
--Zzp1M33KK6Q=--


--===============7629617995712117129==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7629617995712117129==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7629617995712117129==--

