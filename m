Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A7B606A322
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=L2vsSggE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DsXkj59S;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bj8CMvm4;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=IudgSAmz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fqc6MCjOPx+e/XC1B/ToZsL7AN67mRNk4opWDCOWukA=; b=L2vsSggE+pfkhECxC8xBLWiVe+
	U3gaiX1YgJ3W5f8vKrL5aSEO9F54xnQ+aEBzIbj0W57oDWC6hWgRGMk1FX3Bw7p2ZFJMVhx08tXqU
	CG1gEWK/WfaMwZGat8ZSkxUI2eZaM3WfwrwpKHAIwiE6VsjjeUUry2CAAeYDb+vkGXwA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdVdq-000000004uk-3y2K;
	Tue, 15 Dec 2026 16:44:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdVdp-000000004uV-0b6X
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 16:44:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qee/rNcIlHDl+jQUpz5zkDyibD5fDZ0XIXKIe9TmN8g=; b=DsXkj59Swx5MbM0rm2gJCtJ+bV
 6PXOmenIdjH2QsDftSyNkmqH0WXCYwGHuQAjsmfuZR6oOV/q4NN/pHJxYqJmaBQpu/JoXBdyPxH8Q
 I/hlWrWgnlE9HZ+73nwbbgmsdi3uR0EL7C03AsDvxNaRSYQlhJ3r7AEExL0QxO0KSAT8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qee/rNcIlHDl+jQUpz5zkDyibD5fDZ0XIXKIe9TmN8g=; b=bj8CMvm4oBRgh9Gb7qzJeHWSym
 78k1W1ZTMoXlTmj9pwoLBxCREfl0BzI8n+GbkV3KMDShkjZGrhVM/kE++Kkwbok1C9WXDFumZFJlC
 NYTQI+JjDfuituzfRntoqudH4g3WuSukVTL8uCduoBC4oM2+FT8uVqisI04bou7eetHc=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdVdh-000000000kS-2XJZ for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 16:44:41 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso6304225e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 08:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797353067; x=1797957867; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qee/rNcIlHDl+jQUpz5zkDyibD5fDZ0XIXKIe9TmN8g=;
 b=IudgSAmzMsi0IIkJYx8NUAP+1NQUuyIHKES1VTNUU+h2bWxRxi8Z4oWGOYJ+iig6Bg
 9w78/2D+U4ZX6qBuOnXheaTEp/G+1vmXyHeD4A2mBSNxNFMfbmrS619ZnVpR8Ct9nKbZ
 AVl+7189CJXtCXDQY4zY7rgEuT/5ZZ3d/HSasOcS+n99FASAzdfn5K4jNEzOzn1gpoGl
 RZpOZISir81Qa2ky54osDJM1faQ0p8XAohenbm0ftdZxgZAUbppCNoQWGMw5pY1/n8kf
 00G6GSMQtDaikNdu1QWsU68IlV8Q4eMBYoBFBrsWe9AwEwfHqNqdp17euIui5o+grTXu
 gJ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797353067; x=1797957867;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=qee/rNcIlHDl+jQUpz5zkDyibD5fDZ0XIXKIe9TmN8g=;
 b=16u8wmZM6jd45hrVv6O2O/C+1LzfgWnFMMaffntAELLgrGwaWtp+wtkY+bpyQUwdTH
 a3qoz3oSxXGSb9v2JFwz/1r7i1XkJxFPPCq6U0DNsfegqq5KY1mv4p5E/oMUrl3wzu32
 tS80wceq/qWn7QBVwKMEuI6hxb2oFAqlEByXxcL7PkfIB8Bp9cPtNj/28rUaoLTYOC5p
 /z2Hl07GvVW2UJ2HQ1I2pxpw4JClPuu8B1fELRsyWInHSNON/KMBk8ANwTjfY17JFcMC
 tNNEkzhsAsrdJbl6FrFQOHuEbWgYiCntTv8pru6vl6ixmWqV4fBWFsmVyLA3HNIqBB0D
 jvGQ==
X-Gm-Message-State: AB4q+uGpma1dCuXCuadoGKSDg3uOrSKSMI7KSuRL43OkZeMhzeWIdBK4
 u895rPF2ocpQqWoHYykvh0BbhRFdbBFJHxXS/XOcw9Qz1x+8/8tQVLQlwMwZnwcFkG6E9Z00lui
 1UHnPvwchAN5kAWuc7IKqOv6BWsjA5ahkyVwI1ba3C6CsgaKnfcM+EbS3IxrQOA+fwDTI
X-Gm-Gg: AZFdTZer4lseC69mLpK/zpW4SoKgxJtKp8xyHqB2cQFRnOn0JRtEzUnt1l8sw6Hd69U
 iAnzxc0T8FeUps5BkwCi3jZyXAa9GjAL2ku3rpAFNlo+BXrLB5lv9qxxho+bvh+qCTG/63wjWC8
 +/EM4cY+/PG+PcKOh2F3rTBNTixumLim959zApWi4P/y1HqQy0MMehtptX2+8rqjWC/eYW5p35m
 HGLpTj51Rv2tK8gAAnhuQg5foQhwb2VeVORfGsu2XImeG/TLdducB8qKmMrRBRerI5CsgWldrbc
 JZl5V3iKYBzPwOxR8Ohi4I9UWamQSjJWqD6g9gDoUd7aspMn886QjIJuYG4q5arCozY7E18gStb
 o5pDXnZ76PqWQfRiqCubScAN44FG0r86xh/tYif/+Iyn1QM4Pqa8RN7j3vneHcmC+oG/owf+4DW
 u21kRISUr1iWRlPHTMVb5JnFFiC9Fx0XmggIhQ2GkaJQmLrsKrqO+8xHuyeUdKLPytoIWmlxTmN
 g2vkueL/waHV4Ub8pIRMq9k81vndvoUhPfiNukWIFqVbpJmYdIsD4kQMwR4Tu9Pr0RlljWHCCTk
 ggA8+jf/E1zqlWCQHO9kVV8qmCdk6PflnNZ9L188gObeTM4l5E/3GRN+z1cfQGpYUYMs7AtE9vf
 5rWC/H5LsiX+/xsbOkpE2w8IdJjrin6X821d5CyYGO/eNiikScXd31Pg4Cu4m1Jv3O6VOZvmCpz
 g40Cdb3Z9uzVeoe7dgT7PEzj/ekk7zmV6XJqnUww==
X-Received: by 2002:a05:600c:3b19:b0:4bd:84dc:6b3c with SMTP id
 5b1f17b1804b1-4bd8c1d8249mr53611865e9.27.1797353066263; 
 Tue, 15 Dec 2026 08:44:26 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95edc6f32sm4504387f8f.40.2026.12.15.08.44.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:44:25 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 16:44:24 +0000
To: Ralf Lici <ralf@mandelbit.com>, Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 39
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: 769e6e95835a99d72ca5505a938a1c447f851488
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <11fee1279c12ced6af138b88a91ff021f70f64b2-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdVdh-000000000kS-2XJZ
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
Content-Type: multipart/mixed; boundary="===============4399954899395407911=="
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4399954899395407911==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="uGRWOceX3jg="; charset=UTF-8

--uGRWOceX3jg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici, Steffan Karg=
er=2E

Hello Arne Schwabe, Ralf Lici, Steffan Karger, 

I'd like you to ree=
xamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1747?usp=3Demail

to look at the new patch set (#39)=2E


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

probe_reply_from_packet() goes into probe=2Ec =
so it can be unit tested=2E
probe=2Ec then sees the global 'now', so its 'n=
ow' arguments become
now_secs=2E

One wave carries at most 32 probes, 5 ms =
apart=2E We listen until 50 ms
after the last probe or the first reply, whi=
chever is later, and for at
most one second, not counting name resolution=
=2E On Windows the run asks
for a 1 ms timer resolution, as the default ~15=
=2E6 ms tick is coarser
than both intervals=2E

Left for follow-ups: bindin=
g the probe sockets like a locally bound
connection socket (until then prob=
ing is skipped if any remote binds),
round-trip time and the latency margin=
, control-channel wrapping (until
then the probe only works without tls-aut=
h/tls-crypt), and a second
wave for remotes beyond the first=2E

Change-Id:=
 I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
Signed-off-by: Lev Stipakov <lev=
@openvpn=2Enet>
---
M CMakeLists=2Etxt
M doc/man-sections/client-options=2E=
rst
M src/openvpn/Makefile=2Eam
M src/openvpn/fdmisc=2Eh
M src/openvpn/init=
=2Ec
M src/openvpn/options=2Ec
M src/openvpn/options=2Eh
M src/openvpn/prob=
e=2Ec
M src/openvpn/probe=2Eh
A src/openvpn/probe_client=2Ec
A src/openvpn/=
probe_client=2Eh
M src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
M tests/=
unit_tests/openvpn/test_pkt=2Ec
M tests/unit_tests/openvpn/test_probe=2Ec
M=
 tests/unit_tests/openvpn/test_probe=2Eh
16 files changed, 775 insertions(+=
), 25 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn =
refs/changes/47/1747/39

diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
i=
ndex d9a0369=2E=2Ec72ac6c 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2E=
txt
@@ -350,7 +350,8 @@
         if (WIN32)
             target_link_librar=
ies(${target} PUBLIC
                 ws2_32=2Elib crypt32=2Elib fwpuclnt=
=2Elib iphlpapi=2Elib
-                wininet=2Elib setupapi=2Elib rpcrt4=
=2Elib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib)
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
index 16309f9=2E=2Ec5c8e40 100644
--- a/doc/m=
an-sections/client-options=2Erst
+++ b/doc/man-sections/client-options=2Ers=
t
@@ -601,6 +601,34 @@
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
+  their configured order=2E
+
+  T=
he probe is currently sent without control-channel wrapping, so it only
+  =
works against a server configured without ``--tls-auth``,
+  ``--tls-crypt`=
` or ``--tls-crypt-v2``=2E Probing is skipped when a remote
+  binds a loca=
l address (``--local``, ``--lport``, ``--bind``, or by
+  default without `=
`--client``, ``--pull`` or ``--nobind``)=2E
+
+  At most 32 addresses are p=
robed; further remotes are not=2E The probes go
+  out 5 ms apart and repli=
es are collected until 50 ms after whichever came
+  last, the final probe =
sent or the first reply received, so probing
+  usually delays the first co=
nnection attempt by the time needed to
+  resolve each remote plus a few te=
ns of milliseconds; the probing itself
+  never takes more than one second=
=2E Probing runs only before the first
+  connection of the process: reconn=
ects and SIGUSR1 restarts keep the
+  probed order, and a SIGHUP restores t=
he configured order=2E Ordering by
+  probe replaces any order that ``--rem=
ote-random`` produced=2E
+
 --static-challenge args
   Enable static challe=
nge/response protocol
 
diff --git a/src/openvpn/Makefile=2Eam b/src/openvp=
n/Makefile=2Eam
index 4c8edea=2E=2E1477e11 100644
--- a/src/openvpn/Makefil=
e=2Eam
+++ b/src/openvpn/Makefile=2Eam
@@ -122,6 +122,7 @@
 	plugin=2Ec plu=
gin=2Eh \
 	pool=2Ec pool=2Eh \
 	probe=2Ec probe=2Eh \
+	probe_client=2Ec =
probe_client=2Eh \
 	proto=2Ec proto=2Eh \
 	proxy=2Ec proxy=2Eh \
 	ps=2Ec=
 ps=2Eh \
diff --git a/src/openvpn/fdmisc=2Eh b/src/openvpn/fdmisc=2Eh
inde=
x 732427b=2E=2Eb5079bc 100644
--- a/src/openvpn/fdmisc=2Eh
+++ b/src/openvp=
n/fdmisc=2Eh
@@ -48,6 +48,18 @@
     FD_SET(fd, setp);
 #endif
 }
+
+/* FD_=
ISSET() for an fd that was added with openvpn_fd_set() */
+static inline bo=
ol
+openvpn_fd_isset(socket_descriptor_t fd, const fd_set *setp)
+{
+#ifnde=
f _WIN32
+    return FD_ISSET((unsigned int)fd, setp); /* see openvpn_fd_se=
t() */
+#else
+    return FD_ISSET(fd, setp);
+#endif
+}
+
 #undef FD_SET /=
* prevent direct use of FD_SET() */
 
 #endif        /* FD_MISC_H */
diff -=
-git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
index 49fcaf6=2E=2E18ca9=
a4 100644
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -47,6 +4=
7,7 @@
 #include "ssl_ncp=2Eh"
 #include "tls_crypt=2Eh"
 #include "forward=
=2Eh"
+#include "probe_client=2Eh"
 #include "auth_token=2Eh"
 #include "ms=
s=2Eh"
 #include "mudp=2Eh"
@@ -4392,6 +4393,14 @@
         }
     }
 
+   =
 /* Probe configured remotes and reorder them best-first (--server-probe);
=
+     * no-op otherwise=2E Must run before next_connection_entry() picks a =
remote=2E */
+    client_probe_and_order_remotes(c);
+    if (IS_SIG(c))
+ =
   {
+        goto sig;
+    }
+
     /* Resets all values to the initial v=
alues from the config where needed */
     pre_connect_restore(&c->options,=
 &c->c2=2Egc);
 
diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=
=2Ec
index 48e8333=2E=2Ee10d36b 100644
--- a/src/openvpn/options=2Ec
+++ b/=
src/openvpn/options=2Ec
@@ -159,6 +159,8 @@
     "                      udp=
6, tcp6-server, tcp6-client\n"
     "--proto-force p : only consider protoc=
ol p in list of connection profiles=2E\n"
     "                  p =3D udp=
 or tcp\n"
+    "--server-probe  : For client, probe the UDP remotes before=
 connecting and\n"
+    "                  try them best-first=2E\n"
     "=
--connect-retry n [m] : For client, number of seconds to wait between\n"
  =
   "                  connection retries (default=3D%d)=2E On repeated retr=
ies\n"
     "                  the wait time is exponentially increased to =
a maximum of m\n"
@@ -4936,6 +4938,11 @@
         VERIFY_PERMISSION(OPT_P_G=
ENERAL);
         options->mtu_test =3D true;
     }
+    else if (streq(p[=
0], "server-probe") && !p[1])
+    {
+        VERIFY_PERMISSION(OPT_P_GENER=
AL);
+        options->server_probe =3D true;
+    }
     else if (streq(p[=
0], "nice") && p[1] && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_NICE)=
;
diff --git a/src/openvpn/options=2Eh b/src/openvpn/options=2Eh
index 0112=
c5f=2E=2E0306a6c 100644
--- a/src/openvpn/options=2Eh
+++ b/src/openvpn/opt=
ions=2Eh
@@ -341,6 +341,8 @@
 
     bool mtu_test;
 
+    bool server_probe=
; /* client: probe remotes (--server-probe) and connect best-first */
+
   =
  bool mlock;
 
     int keepalive_ping; /* a proxy for ping/ping-restart *=
/
diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec
index 138853d=
=2E=2E71eeadb 100644
--- a/src/openvpn/probe=2Ec
+++ b/src/openvpn/probe=2E=
c
@@ -29,6 +29,8 @@
 #include "probe=2Eh"
 #include "control_msg=2Eh"
 #inc=
lude "integer=2Eh"
+#include "ssl_pkt=2Eh"
+#include "session_id=2Eh"
 
 bo=
ol
 probe_request_write(struct buffer *buf, const struct probe_request *r)
=
@@ -155,23 +157,31 @@
 }
 
 bool
-probe_timestamp_in_window(uint64_t probe_=
ts, uint64_t now, uint64_t window_secs)
+probe_reply_from_packet(struct buf=
fer *packet, struct probe_reply *reply)
+{
+    /* [opcode | key_id] [serve=
r session id] [TLVs] */
+    return BLEN(packet) >=3D 1 + (int)SID_SIZE && =
(*BPTR(packet) >> P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2
+           && buf_ad=
vance(packet, 1 + SID_SIZE) && probe_reply_find(packet, reply);
+}
+
+bool
=
+probe_timestamp_in_window(uint64_t probe_ts, uint64_t now_secs, uint64_t w=
indow_secs)
 {
     /* both clocks are unsigned and either may be ahead, so=
 subtract the
      * smaller from the larger rather than letting the diffe=
rence wrap */
-    uint64_t diff =3D (now > probe_ts) ? (now - probe_ts) : =
(probe_ts - now);
+    uint64_t diff =3D (now_secs > probe_ts) ? (now_secs =
- probe_ts) : (probe_ts - now_secs);
     return diff <=3D window_secs;
 }
=
 
 enum probe_verdict
-probe_request_check(struct buffer *payload, uint64_t=
 now, uint64_t window_secs,
+probe_request_check(struct buffer *payload, ui=
nt64_t now_secs, uint64_t window_secs,
                     struct probe_re=
quest *req)
 {
     if (!probe_request_find(payload, req))
     {
         =
return PROBE_INVALID;
     }
-    return probe_timestamp_in_window(req->tim=
estamp, now, window_secs) ? PROBE_OK : PROBE_STALE;
+    return probe_times=
tamp_in_window(req->timestamp, now_secs, window_secs) ? PROBE_OK : PROBE_ST=
ALE;
 }
 
 /* Base ordering: responders before non-responders, then by prio=
rity (lower
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
inde=
x aa3f434=2E=2Ecce6964 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn=
/probe=2Eh
@@ -167,6 +167,17 @@
 bool probe_reply_find(struct buffer *paylo=
ad, struct probe_reply *reply);
 
 /**
+ * Read the probe reply from a rece=
ived datagram: a P_CONTROL_V2 packet holding
+ * one=2E Which probe it answ=
ers, by request_id and source address, is for the
+ * caller to check=2E
+ =
*
+ * @param packet   the datagram; consumed as it is read
+ * @param reply=
    filled with the probe reply on success
+ * @return true if the datagram=
 is a well-formed probe reply
+ */
+bool probe_reply_from_packet(struct buf=
fer *packet, struct probe_reply *reply);
+
+/**
  * Is the timestamp of a p=
robe request close enough to our own clock?
  *
  * This is how a server bo=
unds the age of the requests it answers, and with it
@@ -175,11 +186,11 @@
=
  * proper clock synchronisation, so it cannot be tight=2E
  *
  * @param p=
robe_ts     the timestamp from the probe request, UNIX seconds
- * @param n=
ow          the current time, UNIX seconds
+ * @param now_secs     the curr=
ent time, UNIX seconds
  * @param window_secs  the largest difference allow=
ed, in either direction
- * @return true if probe_ts and now are no more th=
an window_secs apart
+ * @return true if probe_ts and now_secs are no more =
than window_secs apart
  */
-bool probe_timestamp_in_window(uint64_t probe_=
ts, uint64_t now, uint64_t window_secs);
+bool probe_timestamp_in_window(ui=
nt64_t probe_ts, uint64_t now_secs, uint64_t window_secs);
 
 /* How far a =
probe request's timestamp may be from ours for the request to
  * count as =
current=2E The protocol leaves this to the server and gives 10
@@ -207,13 +=
218,13 @@
  * do instead is left to the caller, which also builds the reply=
=2E
  *
  * @param payload      the message payload, consumed as it is read=

- * @param now          the current time, UNIX seconds
+ * @param now_secs=
     the current time, UNIX seconds
  * @param window_secs  the largest dif=
ference allowed, in either direction
  * @param req          filled with th=
e probe request unless the verdict is
  *                     PROBE_INVALID=
, so that a reply can echo its request_id
  * @return what the payload turn=
ed out to be
  */
-enum probe_verdict probe_request_check(struct buffer *pa=
yload, uint64_t now, uint64_t window_secs,
+enum probe_verdict probe_reques=
t_check(struct buffer *payload, uint64_t now_secs, uint64_t window_secs,
  =
                                      struct probe_request *req);
 
 /**
di=
ff --git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec
new =
file mode 100644
index 0000000=2E=2Edce04b6
--- /dev/null
+++ b/src/openvpn=
/probe_client=2Ec
@@ -0,0 +1,566 @@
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
clude <mmsystem=2Eh> /* timeBeginPeriod() */
+#endif
+
+#include "probe_cli=
ent=2Eh"
+#include "openvpn=2Eh"
+#include "probe=2Eh"
+#include "ssl_pkt=
=2Eh"
+#include "session_id=2Eh"
+#include "socket=2Eh"
+#include "socket_u=
til=2Eh"
+#include "resolve=2Eh"
+#include "otime=2Eh"
+#include "fdmisc=2E=
h"
+#include "crypto=2Eh"
+#include "error=2Eh"
+
+#include "memdbg=2Eh"
+
=
+/* Ceiling on the whole probe phase, however the cut-off below falls=2E */=

+#define PROBE_WINDOW_MS 1000
+
+/* Gap between two consecutive probe tran=
smissions=2E Probes go out spread rather
+ * than back to back, so a long r=
emote list does not arrive at the first hop as
+ * one burst=2E The gap is =
not idle: replies are collected during it=2E */
+#define PROBE_SPACING_MS 5=

+
+/* How long we keep listening after whichever came last, the final prob=
e sent or
+ * the first reply received=2E The first reply tells us that ser=
vers are
+ * answering, so the rest get that long to be comparable; with no=
ne we stop soon
+ * after the last send instead of waiting out the window=
=2E */
+#define PROBE_CUTOFF_MS 50
+
+/* Most probes sent in one wave=2E Re=
motes beyond it are not probed and keep
+ * their configured order behind t=
he ones that answered=2E */
+#define PROBE_WAVE_MAX 32
+
+/* One probe sock=
et per address family in use=2E */
+#define PROBE_AF_V4    0
+#define PROBE=
_AF_V6    1
+#define PROBE_AF_COUNT 2
+
+/* [opcode | key_id] [client sessi=
on id] [probe request TLV] */
+#define PROBE_PACKET_LEN (1 + SID_SIZE + CTR=
L_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)
+
+/* Where the client probes one=
 connection entry=2E */
+struct probe_target
+{
+    struct openvpn_sockadd=
r dest;
+    socklen_t destlen;   /* 0: not resolved, not probed */
+    bo=
ol sent;           /* probed, by its own probe or one to the same address *=
/
+    uint64_t request_id; /* of that probe; random, so a reply cannot be =
forged
+                          * without having seen the probe */
+};
+
=
+struct probe_run
+{
+    socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET=
_UNDEFINED if that AF is unavailable */
+    struct session_id client_sid;
=
+    struct probe_request req;
+    uint8_t packet[PROBE_PACKET_LEN];
+    =
struct timeval last_send;          /* when the most recent probe went out *=
/
+    struct timeval first_reply;        /* arrival of the first reply */
=
+    bool got_reply;                    /* first_reply is set */
+    struc=
t timeval window_end;         /* ceiling for the whole run */
+#ifdef TARGE=
T_ANDROID
+    bool fd_protected[PROBE_AF_COUNT]; /* VPNService protect(), =
once per socket */
+#endif
+};
+
+/* Windows waits in ~15=2E6 ms ticks by d=
efault, coarser than the 5 ms spacing
+ * and the 50 ms cut-off, so ask for=
 1 ms during the run=2E Returns whether it
+ * was raised, for probe_timer_=
resolution_end()=2E */
+static bool
+probe_timer_resolution_begin(void)
+{
=
+#ifdef _WIN32
+    return timeBeginPeriod(1) =3D=3D TIMERR_NOERROR;
+#else=

+    return false;
+#endif
+}
+
+static void
+probe_timer_resolution_end(b=
ool raised)
+{
+#ifdef _WIN32
+    if (raised)
+    {
+        timeEndPerio=
d(1);
+    }
+#else
+    (void)raised;
+#endif
+}
+
+/* dest =3D base + ms =
*/
+static void
+probe_tv_add_ms(struct timeval *dest, const struct timeval=
 *base, long ms)
+{
+    dest->tv_sec =3D base->tv_sec + ms / 1000;
+    de=
st->tv_usec =3D base->tv_usec + (ms % 1000) * 1000;
+    if (dest->tv_usec =
>=3D 1000000)
+    {
+        dest->tv_sec +=3D 1;
+        dest->tv_usec -=
=3D 1000000;
+    }
+}
+
+/* Is a strictly before b? */
+static bool
+probe=
_tv_before(const struct timeval *a, const struct timeval *b)
+{
+    return=
 (a->tv_sec !=3D b->tv_sec) ? (a->tv_sec < b->tv_sec) : (a->tv_usec < b->tv=
_usec);
+}
+
+/* af is an int so callers can pass addrinfo::ai_family witho=
ut a narrowing
+ * conversion=2E */
+static int
+probe_af_index(int af)
+{
=
+    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;
+}
+
+/* Can =
this entry be probed? Only a direct UDP remote can answer=2E CE_DISABLED
+ =
* entries are skipped by next_connection_entry(), so probing them would ran=
k a
+ * remote we are never going to use=2E */
+static bool
+probe_eligible=
(const struct connection_entry *ce)
+{
+    return ce->remote && proto_is_u=
dp(ce->proto) && !ce->socks_proxy_server
+           && !(ce->flags & CE_DI=
SABLED);
+}
+
+/* Send t its probe, under a fresh random request_id=2E The =
packet is the
+ * plaintext
+ *   [opcode | key_id=3D0] [client session id]=
 [probe request TLV]
+ * that tls_wrap_control_v2_standalone() builds on th=
e server, minus the
+ * control-channel wrapping, which is a follow-up=2E *=
/
+static bool
+probe_send(struct probe_run *run, struct probe_target *t)
+=
{
+    const int af =3D probe_af_index(t->dest=2Eaddr=2Esa=2Esa_family);
+ =
   const socket_descriptor_t sd =3D run->sd[af];
+    if (sd =3D=3D SOCKET_=
UNDEFINED)
+    {
+        return false; /* family not probed, see probe_so=
ckets_open() */
+    }
+#ifdef TARGET_ANDROID
+    /* Keep the probe out of=
 an active tunnel, as the connection socket is=2E
+     * protect_fd_nonloc=
al() declines a local peer, so only a non-local one
+     * actually protec=
ts the socket and may latch the flag=2E */
+    if (!run->fd_protected[af] =
&& !addr_local(&t->dest=2Eaddr=2Esa))
+    {
+        protect_fd_nonlocal(s=
d, &t->dest=2Eaddr=2Esa);
+        run->fd_protected[af] =3D true;
+    }
+=
#endif
+
+    struct buffer probe;
+    buf_set_write(&probe, run->packet, =
sizeof(run->packet));
+    if (!rand_bytes((uint8_t *)&t->request_id, sizeo=
f(t->request_id)))
+    {
+        msg(D_LOW, "server-probe: no randomness =
available for a probe");
+        return false;
+    }
+    run->req=2Erequ=
est_id =3D t->request_id;
+    /* the packet is fixed-size, so its length i=
s the constant PROBE_PACKET_LEN */
+    if (!buf_write_u8(&probe, (uint8_t)=
(P_CONTROL_V2 << P_OPCODE_SHIFT))
+        || !session_id_write(&run->clien=
t_sid, &probe) || !probe_request_write(&probe, &run->req)
+        || BLEN(=
&probe) !=3D (int)PROBE_PACKET_LEN
+        || sendto(sd, (const char *)BPT=
R(&probe), PROBE_PACKET_LEN, 0,
+                  (const struct sockaddr *=
)&t->dest, t->destlen)
+               < 0)
+    {
+        msg(D_LOW, "ser=
ver-probe: probe send failed");
+        return false;
+    }
+    openvpn_=
gettimeofday(&run->last_send, NULL);
+    return true;
+}
+
+/* Open a prob=
e socket for each address family in use, with the socket options
+ * of the=
 connection socket=2E Returns the number of sockets opened=2E */
+static in=
t
+probe_sockets_open(struct probe_run *run, const bool need[PROBE_AF_COUNT=
], const struct options *o)
+{
+    static const int families[PROBE_AF_COUN=
T] =3D { AF_INET, AF_INET6 };
+    const struct socket_buffer_size sbs =3D =
{ =2Ercvbuf =3D o->rcvbuf, =2Esndbuf =3D o->sndbuf };
+    int opened =3D 0=
;
+
+    for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    {
+        if (!ne=
ed[i])
+        {
+            continue;
+        }
+        run->sd[i] =3D=
 create_socket_udp_configured((sa_family_t)families[i], o->sockflags, &sbs,=

+                                                  o->mark, o->bind_dev, N=
ULL, false, true);
+        if (run->sd[i] =3D=3D SOCKET_UNDEFINED)
+      =
  {
+            msg(D_LOW, "server-probe: no usable %s socket, not probing=
 %s remotes",
+                addr_family_name(families[i]), addr_family_n=
ame(families[i]));
+            continue;
+        }
+        opened++;
+  =
  }
+    return opened;
+}
+
+static void
+probe_sockets_close(struct probe=
_run *run)
+{
+    for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    {
+     =
   if (run->sd[i] !=3D SOCKET_UNDEFINED)
+        {
+            openvpn_cl=
ose_socket(run->sd[i]);
+            run->sd[i] =3D SOCKET_UNDEFINED;
+    =
    }
+    }
+}
+
+/* Record a received datagram if it answers one of our p=
robes from the address
+ * that probe went to=2E Several entries can resolv=
e to that address; each takes
+ * the reply=2E Returns how many entries it =
answered=2E */
+static int
+probe_handle_reply(struct probe_run *run, const=
 uint8_t *data, int len,
+                   const struct openvpn_sockaddr =
*from, const struct probe_target *targets,
+                   struct probe=
_result *results, int n)
+{
+    struct buffer buf;
+    buf_set_read(&buf,=
 data, (size_t)len);
+    struct probe_reply reply;
+    if (!probe_reply_f=
rom_packet(&buf, &reply))
+    {
+        return 0;
+    }
+
+    /* Entrie=
s sharing a probe carry its request_id, so they all match=2E */
+    int an=
swered =3D 0;
+    for (int j =3D 0; j < n; j++)
+    {
+        if (target=
s[j]=2Esent && !results[j]=2Eresponded && targets[j]=2Erequest_id =3D=3D re=
ply=2Erequest_id
+            && addr_port_match(from, &targets[j]=2Edest))=

+        {
+            results[j]=2Eresponded =3D true;
+            resu=
lts[j]=2Ereply =3D reply;
+            answered++;
+        }
+    }
+    i=
f (answered && !run->got_reply)
+    {
+        openvpn_gettimeofday(&run->=
first_reply, NULL);
+        run->got_reply =3D true;
+    }
+    return an=
swered;
+}
+
+/* Receive replies until deadline, counting down *pending, th=
e entries still
+ * waiting for an answer=2E With stop_when_done, also retu=
rn once it reaches 0=2E */
+static void
+probe_receive_until(struct probe_r=
un *run, const struct timeval *deadline,
+                    const struct =
probe_target *targets, struct probe_result *results, int n,
+              =
      int *pending, bool stop_when_done)
+{
+    while (!stop_when_done || =
*pending > 0)
+    {
+        struct timeval tnow, timeout;
+        openvp=
n_gettimeofday(&tnow, NULL);
+        if (!probe_tv_before(&tnow, deadline)=
)
+        {
+            return;
+        }
+        tv_delta(&timeout, &t=
now, deadline);
+
+        fd_set readfds;
+        FD_ZERO(&readfds);
+   =
     socket_descriptor_t maxsd =3D 0;
+        for (int i =3D 0; i < PROBE_=
AF_COUNT; i++)
+        {
+            if (run->sd[i] !=3D SOCKET_UNDEFINED=
)
+            {
+                openvpn_fd_set(run->sd[i], &readfds);
+  =
              if (run->sd[i] > maxsd)
+                {
+                 =
   maxsd =3D run->sd[i];
+                }
+            }
+        }
+    =
    if (openvpn_select(maxsd + 1, &readfds, NULL, NULL, &timeout) <=3D 0)
+=
        {
+            return; /* deadline reached, or error */
+        }
=
+
+        for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+        {
+         =
   if (run->sd[i] =3D=3D SOCKET_UNDEFINED || !openvpn_fd_isset(run->sd[i], =
&readfds))
+            {
+                continue;
+            }
+      =
      /* A reply may carry TLVs we do not know yet and must skip, so take
+=
             * up to a control channel packet=2E One byte more tells a long=
er,
+             * truncated datagram apart, which we cannot read and drop=
=2E */
+            uint8_t data[TLS_CHANNEL_BUF_SIZE + 1];
+            st=
ruct openvpn_sockaddr from;
+            socklen_t fromlen =3D sizeof(from)=
;
+            int len =3D (int)recvfrom(run->sd[i], (char *)data, (int)siz=
eof(data), 0,
+                                    (struct sockaddr *)&from=
, &fromlen);
+            if (len > 0 && len <=3D TLS_CHANNEL_BUF_SIZE)
+  =
          {
+                *pending -=3D probe_handle_reply(run, data, le=
n, &from, targets, results, n);
+            }
+        }
+    }
+}
+
+/* S=
end one wave of probes PROBE_SPACING_MS apart, collecting replies in the
+ =
* gaps, then listen until PROBE_CUTOFF_MS after whichever came last, the fi=
nal
+ * probe sent or the first reply received, never past the window=2E */=

+static void
+probe_wave(struct probe_run *run, struct probe_target *targe=
ts, struct probe_result *results, int n,
+           const struct signal_in=
fo *sig)
+{
+    int probes =3D 0;
+    int pending =3D 0;
+    for (int i =
=3D 0; i < n && !sig->signal_received; i++)
+    {
+        if (targets[i]=
=2Edestlen =3D=3D 0)
+        {
+            continue;
+        }
+        =
/* An address several entries resolve to is probed once; the others
+      =
   * share its probe and its reply, which may already be in=2E */
+        =
int owner =3D -1;
+        for (int j =3D 0; j < i && owner < 0; j++)
+    =
    {
+            owner =3D (targets[j]=2Esent && addr_port_match(&targets=
[j]=2Edest, &targets[i]=2Edest)) ? j : -1;
+        }
+        if (owner >=
=3D 0)
+        {
+            targets[i]=2Esent =3D true;
+            tar=
gets[i]=2Erequest_id =3D targets[owner]=2Erequest_id;
+            results[=
i]=2Eresponded =3D results[owner]=2Eresponded;
+            results[i]=2Ere=
ply =3D results[owner]=2Ereply;
+            pending +=3D results[i]=2Eresp=
onded ? 0 : 1;
+            continue;
+        }
+        if (probes =3D=3D=
 PROBE_WAVE_MAX || !probe_send(run, &targets[i]))
+        {
+            c=
ontinue;
+        }
+        probes++;
+        targets[i]=2Esent =3D true;=

+        pending++;
+
+        struct timeval gap_end;
+        probe_tv_a=
dd_ms(&gap_end, &run->last_send, PROBE_SPACING_MS);
+        if (probe_tv_b=
efore(&run->window_end, &gap_end))
+        {
+            gap_end =3D run-=
>window_end;
+        }
+        probe_receive_until(run, &gap_end, targets=
, results, n, &pending, false);
+    }
+
+    /* The first reply moves the =
cut-off out, so listen again only if it
+     * arrived meanwhile=2E */
+  =
  while (pending > 0 && !sig->signal_received)
+    {
+        const struct=
 timeval *anchor =3D &run->last_send;
+        if (run->got_reply && probe_=
tv_before(anchor, &run->first_reply))
+        {
+            anchor =3D &r=
un->first_reply;
+        }
+        struct timeval deadline, tnow;
+      =
  probe_tv_add_ms(&deadline, anchor, PROBE_CUTOFF_MS);
+        if (probe_t=
v_before(&run->window_end, &deadline))
+        {
+            deadline =3D=
 run->window_end;
+        }
+        openvpn_gettimeofday(&tnow, NULL);
+ =
       if (!probe_tv_before(&tnow, &deadline))
+        {
+            brea=
k;
+        }
+        const bool had_reply =3D run->got_reply;
+        pr=
obe_receive_until(run, &deadline, targets, results, n, &pending, true);
+  =
      if (run->got_reply =3D=3D had_reply)
+        {
+            break;
+=
        }
+    }
+}
+
+/* Permute the connection list so entries appear in =
ranked order=2E */
+static void
+probe_apply_order(struct connection_list *=
l, const struct probe_result *ranked,
+                  struct gc_arena *g=
c)
+{
+    struct connection_entry **reordered =3D gc_malloc(sizeof(*reorde=
red) * (size_t)l->len, false, gc);
+    for (int i =3D 0; i < l->len; i++)
=
+    {
+        reordered[i] =3D l->array[ranked[i]=2Eindex];
+    }
+    m=
emcpy(l->array, reordered, sizeof(*l->array) * (size_t)l->len);
+}
+
+void
=
+client_probe_and_order_remotes(struct context *c)
+{
+    /* Probe only on=
ce, before the first connection attempt=2E */
+    if (!c->options=2Eserver=
_probe || !c->first_time)
+    {
+        return;
+    }
+
+    struct conn=
ection_list *l =3D c->options=2Econnection_list;
+    if (!l || l->len <=3D=
 1)
+    {
+        return; /* nothing to choose between */
+    }
+
+    /=
* The probe sockets are not bound to a local address yet, so a remote whose=

+     * connection socket is would be probed from a different source=2E */=

+    for (int i =3D 0; i < l->len; i++)
+    {
+        const struct conne=
ction_entry *ce =3D l->array[i];
+        if (probe_eligible(ce) && ce->bin=
d_local)
+        {
+            msg(M_INFO, "server-probe: %s:%s binds a l=
ocal address (--local, --lport, --bind,"
+                        " or no -=
-client/--pull/--nobind); not probing, using configured order",
+          =
      ce->remote, ce->remote_port);
+            return;
+        }
+    }
=
+
+    struct gc_arena gc =3D gc_new();
+    struct probe_run run =3D { =2E=
sd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };
+    struct probe_target *=
targets =3D gc_malloc(sizeof(*targets) * (size_t)l->len, true, &gc);
+    s=
truct probe_result *results =3D gc_malloc(sizeof(*results) * (size_t)l->len=
, true, &gc);
+
+    /* Resolve every remote first, so only the address fam=
ilies in use get a
+     * probe socket=2E ce->af honours a udp4/udp6 remot=
e, as the connection does=2E */
+    bool need_af[PROBE_AF_COUNT] =3D { fal=
se, false };
+    for (int i =3D 0; i < l->len; i++)
+    {
+        result=
s[i]=2Eindex =3D i;
+
+        const struct connection_entry *ce =3D l->arr=
ay[i];
+        if (!probe_eligible(ce) || c->sig->signal_received)
+      =
  {
+            continue;
+        }
+        struct addrinfo *ai =3D NULL=
;
+        int status =3D openvpn_getaddrinfo(GETADDR_RESOLVE | GETADDR_TRY=
_ONCE | GETADDR_DATAGRAM,
+                                         ce->rem=
ote, ce->remote_port, 0, c->sig, ce->af, &ai);
+        if (status !=3D 0 |=
| !ai)
+        {
+            msg(D_LOW, "server-probe: %s:%s: could not r=
esolve", ce->remote, ce->remote_port);
+            continue;
+        }
+ =
       /* the first address, as getaddrinfo() ordered them */
+        memc=
py(&targets[i]=2Edest, ai->ai_addr, ai->ai_addrlen);
+        targets[i]=2E=
destlen =3D (socklen_t)ai->ai_addrlen;
+        need_af[probe_af_index(ai->=
ai_family)] =3D true;
+        freeaddrinfo(ai);
+    }
+
+    /* All probe=
s carry the same session id and timestamp, taken after
+     * resolution s=
o a slow resolver cannot make it stale; only the request_id
+     * differs=
=2E We never continue a handshake from a reply, so ask for a probe
+     * =
only: the server then answers connect_lifetime 0, and it does not mean
+   =
  * the connection is refused=2E */
+    update_time();
+    session_id_ran=
dom(&run=2Eclient_sid);
+    run=2Ereq =3D (struct probe_request){ =2Etimes=
tamp =3D (uint64_t)now,
+                                      =2Eflags =3D=
 PROBE_REQUEST_FLAG_PROBE_ONLY };
+
+    if (c->sig->signal_received || pro=
be_sockets_open(&run, need_af, &c->options) =3D=3D 0)
+    {
+        msg(D=
_LOW, "server-probe: nothing to probe; using configured order");
+        g=
c_free(&gc);
+        return;
+    }
+
+    struct timeval start;
+    open=
vpn_gettimeofday(&start, NULL);
+    probe_tv_add_ms(&run=2Ewindow_end, &st=
art, PROBE_WINDOW_MS);
+
+    const bool timer_raised =3D probe_timer_resol=
ution_begin();
+    probe_wave(&run, targets, results, l->len, c->sig);
+  =
  probe_timer_resolution_end(timer_raised);
+    probe_sockets_close(&run);=

+    if (c->sig->signal_received)
+    {
+        gc_free(&gc);
+        r=
eturn;
+    }
+
+    /* Log each remote's outcome while results[i] still ma=
ps to array[i]=2E */
+    int probed =3D 0, responded =3D 0, unprobed =3D 0=
;
+    for (int i =3D 0; i < l->len; i++)
+    {
+        const struct conn=
ection_entry *ce =3D l->array[i];
+        if (results[i]=2Eresponded)
+   =
     {
+            responded++;
+            msg(D_LOW, "server-probe: %s:=
%s answered (priority %d, weight %d)", ce->remote,
+                ce->rem=
ote_port, results[i]=2Ereply=2Epriority, results[i]=2Ereply=2Eweight);
+   =
     }
+        else if (targets[i]=2Esent)
+        {
+            msg(D_L=
OW, "server-probe: %s:%s did not answer", ce->remote, ce->remote_port);
+  =
      }
+        probed +=3D targets[i]=2Esent ? 1 : 0;
+        unprobed +=
=3D (targets[i]=2Edestlen && !targets[i]=2Esent) ? 1 : 0;
+    }
+    if (u=
nprobed)
+    {
+        msg(D_LOW, "server-probe: %d remote(s) not probed =
(no usable socket, or beyond %d probes)",
+            unprobed, PROBE_WAVE=
_MAX);
+    }
+
+    /* Rank best-first and reorder the connection list acc=
ordingly=2E Without a
+     * round-trip time every responder is a candidat=
e, so the margin is moot=2E */
+    probe_rank_results(results, l->len, -1,=
 get_random);
+    probe_apply_order(l, results, &gc);
+
+    msg(M_INFO, "=
server-probe: %d of %d probed remote(s) answered; %s", responded, probed,
+=
        responded ? "connecting best-first" : "keeping the configured order=
");
+    for (int i =3D 0; i < l->len; i++)
+    {
+        msg(D_LOW, "ser=
ver-probe:   %d=2E %s:%s", i + 1, l->array[i]->remote,
+            l->arra=
y[i]->remote_port);
+    }
+
+    gc_free(&gc);
+}
diff --git a/src/openvpn=
/probe_client=2Eh b/src/openvpn/probe_client=2Eh
new file mode 100644
index=
 0000000=2E=2Ead3a658
--- /dev/null
+++ b/src/openvpn/probe_client=2Eh
@@ -=
0,0 +1,44 @@
+/*
+ *  OpenVPN -- An application to securely tunnel IP netwo=
rks
+ *             over a single TCP/UDP port, with support for SSL/TLS-ba=
sed
+ *             session authentication and key exchange,
+ *           =
  packet encryption, packet authentication, and
+ *             packet comp=
ression=2E
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sales@openvpn=2Ene=
t>
+ *
+ *  This program is free software; you can redistribute it and/or m=
odify
+ *  it under the terms of the GNU General Public License version 2
+=
 *  as published by the Free Software Foundation=2E
+ *
+ *  This program i=
s distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARR=
ANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS =
FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Public License for mo=
re details=2E
+ *
+ *  You should have received a copy of the GNU General P=
ublic License along
+ *  with this program; if not, see <https://www=2Egnu=
=2Eorg/licenses/>=2E
+ */
+
+/**
+ * @file
+ * Client-side server-probe pha=
se: before connecting, optionally probe the
+ * configured remotes with a P=
_CONTROL_V2 probe request and order them
+ * best-first, so the connection =
loop tries the most suitable server first=2E
+ */
+
+#ifndef PROBE_CLIENT_H=

+#define PROBE_CLIENT_H
+
+struct context;
+
+/**
+ * Probe the configured=
 UDP remotes and reorder the connection list best-first=2E
+ *
+ * Does not=
hing unless --server-probe is enabled=2E On any failure (or if no
+ * serve=
r answers), the configured remote order is left unchanged and the
+ * norma=
l connection sequence proceeds=2E
+ */
+void client_probe_and_order_remotes=
(struct context *c);
+
+#endif /* PROBE_CLIENT_H */
diff --git a/src/openvp=
n/socket=2Ec b/src/openvpn/socket=2Ec
index 27b4236=2E=2Ee9f129f 100644
---=
 a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -374,7 +374,7 @@
=
 }
 
 #ifdef TARGET_ANDROID
-static void
+void
 protect_fd_nonlocal(int fd,=
 const struct sockaddr *addr)
 {
     if (!management)
diff --git a/src/ope=
nvpn/socket=2Eh b/src/openvpn/socket=2Eh
index cc9519b=2E=2E75f8191 100644
=
--- a/src/openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -373,6 +373,12=
 @@
 void sd_close(socket_descriptor_t *sd);
 #endif
 
+#ifdef TARGET_ANDRO=
ID
+/* Hand fd to the VPNService API to keep it out of the tunnel; a no-op =
for a
+ * local addr=2E */
+void protect_fd_nonlocal(int fd, const struct s=
ockaddr *addr);
+#endif
+
 void bad_address_length(int actual, int expected=
);
 
 /* IPV4_INVALID_ADDR: returned by link_socket_current_remote()
diff -=
-git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/tes=
t_pkt=2Ec
index 2d95065=2E=2E8b5bc22 100644
--- a/tests/unit_tests/openvpn/=
test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=2Ec
@@ -987,6 +987,8 @=
@
         cmocka_unit_test(test_probe_reply_find_rejects_unknown_mandatory=
),
         cmocka_unit_test(test_probe_reply_find_missing),
         cmock=
a_unit_test(test_probe_reply_find_request_tlv),
+        cmocka_unit_test(t=
est_probe_reply_from_packet),
+        cmocka_unit_test(test_probe_reply_fr=
om_packet_rejects),
         cmocka_unit_test(test_rank_responder_before_no=
nresponder),
         cmocka_unit_test(test_rank_by_priority),
         cmo=
cka_unit_test(test_rank_candidate_band),
diff --git a/tests/unit_tests/open=
vpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec
index 594132a=
=2E=2E000b73f 100644
--- a/tests/unit_tests/openvpn/test_probe=2Ec
+++ b/te=
sts/unit_tests/openvpn/test_probe=2Ec
@@ -33,6 +33,8 @@
 
 #include "contro=
l_msg=2Eh"
 #include "probe=2Eh"
+#include "ssl_pkt=2Eh"
+#include "session=
_id=2Eh"
 #include "test_common=2Eh"
 #include "test_probe=2Eh"
 
@@ -505,1=
9 +507,19 @@
 void
 test_probe_timestamp_in_window(void **state)
 {
-    co=
nst uint64_t now =3D 1000000;
+    const uint64_t now_secs =3D 1000000;
   =
  const uint64_t window =3D 30;
 
-    assert_true(probe_timestamp_in_windo=
w(now, now, window));
-    assert_true(probe_timestamp_in_window(now - wind=
ow, now, window));
-    assert_true(probe_timestamp_in_window(now + window,=
 now, window));
-    assert_false(probe_timestamp_in_window(now - window - =
1, now, window));
-    assert_false(probe_timestamp_in_window(now + window =
+ 1, now, window));
+    assert_true(probe_timestamp_in_window(now_secs, no=
w_secs, window));
+    assert_true(probe_timestamp_in_window(now_secs - win=
dow, now_secs, window));
+    assert_true(probe_timestamp_in_window(now_sec=
s + window, now_secs, window));
+    assert_false(probe_timestamp_in_window=
(now_secs - window - 1, now_secs, window));
+    assert_false(probe_timesta=
mp_in_window(now_secs + window + 1, now_secs, window));
 
     /* a timesta=
mp of 0, and one near the end of the range, must not wrap into
      * the =
window */
-    assert_false(probe_timestamp_in_window(0, now, window));
-  =
  assert_false(probe_timestamp_in_window(UINT64_MAX, now, window));
+    as=
sert_false(probe_timestamp_in_window(0, now_secs, window));
+    assert_fal=
se(probe_timestamp_in_window(UINT64_MAX, now_secs, window));
 }
 
 /* A wel=
l-formed request with a timestamp inside the window=2E */
@@ -527,12 +529,1=
2 @@
     struct gc_arena gc =3D gc_new();
     struct buffer buf =3D alloc=
_buf_gc(128, &gc);
 
-    const uint64_t now =3D 1000000;
-    const struct=
 probe_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D now };
+    c=
onst uint64_t now_secs =3D 1000000;
+    const struct probe_request in =3D =
{ =2Erequest_id =3D 1, =2Etimestamp =3D now_secs };
     assert_true(probe_=
request_write(&buf, &in));
 
     struct probe_request req =3D { 0 };
-    =
assert_int_equal(probe_request_check(&buf, now, 30, &req), PROBE_OK);
+    =
assert_int_equal(probe_request_check(&buf, now_secs, 30, &req), PROBE_OK);
=
     assert_true(req=2Erequest_id =3D=3D 1);
 
     gc_free(&gc);
@@ -546,1=
2 +548,12 @@
     struct gc_arena gc =3D gc_new();
     struct buffer buf =
=3D alloc_buf_gc(128, &gc);
 
-    const uint64_t now =3D 1000000;
-    con=
st struct probe_request in =3D { =2Erequest_id =3D 7, =2Etimestamp =3D now =
- 1000 };
+    const uint64_t now_secs =3D 1000000;
+    const struct probe=
_request in =3D { =2Erequest_id =3D 7, =2Etimestamp =3D now_secs - 1000 };
=
     assert_true(probe_request_write(&buf, &in));
 
     struct probe_reque=
st req =3D { 0 };
-    assert_int_equal(probe_request_check(&buf, now, 30, =
&req), PROBE_STALE);
+    assert_int_equal(probe_request_check(&buf, now_se=
cs, 30, &req), PROBE_STALE);
     assert_true(req=2Erequest_id =3D=3D 7);
 =

     gc_free(&gc);
@@ -682,6 +684,51 @@
     gc_free(&gc);
 }
 
+/* A repl=
y packet as a server sends it: [opcode | key_id] [session id] [reply TLV]=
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
+void
+test_probe_reply_=
from_packet(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+    str=
uct probe_reply out =3D { 0 };
+
+    struct buffer buf =3D reply_packet(P_=
CONTROL_V2, 1003, &gc);
+    assert_true(probe_reply_from_packet(&buf, &out=
));
+    assert_true(out=2Erequest_id =3D=3D 1003);
+    assert_int_equal(o=
ut=2Epriority, 3);
+
+    gc_free(&gc);
+}
+
+/* Another opcode, or a packe=
t too short for a session id, is no probe reply=2E */
+void
+test_probe_rep=
ly_from_packet_rejects(void **state)
+{
+    struct gc_arena gc =3D gc_new(=
);
+    struct probe_reply out =3D { 0 };
+
+    struct buffer buf =3D repl=
y_packet(P_CONTROL_V1, 1000, &gc);
+    assert_false(probe_reply_from_packe=
t(&buf, &out));
+
+    buf =3D reply_packet(P_CONTROL_V2, 1000, &gc);
+    =
buf=2Elen =3D (int)SID_SIZE; /* opcode and all but one session id byte */
+=
    assert_false(probe_reply_from_packet(&buf, &out));
+
+    gc_free(&gc);=

+}
+
 /* Deterministic RNG stubs for the weighted-selection ordering=2E ra=
nk_rng_zero
  * makes the weighted draw always pick the first remaining can=
didate, preserving
  * order; rank_rng_fixed returns a value we set to land=
 in a chosen weight slice=2E */
diff --git a/tests/unit_tests/openvpn/test_=
probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh
index 8859ede=2E=2E730b=
7b9 100644
--- a/tests/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit_t=
ests/openvpn/test_probe=2Eh
@@ -77,6 +77,8 @@
 void test_probe_reply_find_m=
issing(void **state);
 
 void test_probe_reply_find_request_tlv(void **stat=
e);
+void test_probe_reply_from_packet(void **state);
+void test_probe_repl=
y_from_packet_rejects(void **state);
 
 void test_rank_responder_before_non=
responder(void **state);
 

-- 
To view, visit https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1747?usp=3Demail
To unsubscribe, or for help writing mail fi=
lters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Me=
ssageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit=
-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
Gerrit-Change-Number:=
 1747
Gerrit-PatchSet: 39
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom=
>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewe=
r: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffa=
n@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention=
: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>

--uGRWOceX3jg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici, Steffan Karger=2E </p>
<p>Le=
v Stipakov <strong>uploaded patch set #39</strong> to this change=2E</p><p>=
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
as the client never continues a handshake from a reply=2E<br><br>probe_repl=
y_from_packet() goes into probe=2Ec so it can be unit tested=2E<br>probe=2E=
c then sees the global &#39;now&#39;, so its &#39;now&#39; arguments become=
<br>now_secs=2E<br><br>One wave carries at most 32 probes, 5 ms apart=2E We=
 listen until 50 ms<br>after the last probe or the first reply, whichever i=
s later, and for at<br>most one second, not counting name resolution=2E On =
Windows the run asks<br>for a 1 ms timer resolution, as the default ~15=2E6=
 ms tick is coarser<br>than both intervals=2E<br><br>Left for follow-ups: b=
inding the probe sockets like a locally bound<br>connection socket (until t=
hen probing is skipped if any remote binds),<br>round-trip time and the lat=
ency margin, control-channel wrapping (until<br>then the probe only works w=
ithout tls-auth/tls-crypt), and a second<br>wave for remotes beyond the fir=
st=2E<br><br>Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2<br>Signed=
-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M CMakeLists=2Etx=
t<br>M doc/man-sections/client-options=2Erst<br>M src/openvpn/Makefile=2Eam=
<br>M src/openvpn/fdmisc=2Eh<br>M src/openvpn/init=2Ec<br>M src/openvpn/opt=
ions=2Ec<br>M src/openvpn/options=2Eh<br>M src/openvpn/probe=2Ec<br>M src/o=
penvpn/probe=2Eh<br>A src/openvpn/probe_client=2Ec<br>A src/openvpn/probe_c=
lient=2Eh<br>M src/openvpn/socket=2Ec<br>M src/openvpn/socket=2Eh<br>M test=
s/unit_tests/openvpn/test_pkt=2Ec<br>M tests/unit_tests/openvpn/test_probe=
=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Eh<br>16 files changed, 775 =
insertions(+), 25 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"=
font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://ge=
rrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/47/1747/39</pre><pre style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --=
git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><br><span>index d9a0369=2E=
=2Ec72ac6c 100644</span><br><span>--- a/CMakeLists=2Etxt</span><br><span>++=
+ b/CMakeLists=2Etxt</span><br><span>@@ -350,7 +350,8 @@</span><br><span>  =
       if (WIN32)</span><br><span>             target_link_libraries(${targ=
et} PUBLIC</span><br><span>                 ws2_32=2Elib crypt32=2Elib fwpu=
clnt=2Elib iphlpapi=2Elib</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-                wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Eli=
b ncrypt=2Elib bcrypt=2Elib)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=
=2Elib ncrypt=2Elib bcrypt=2Elib</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                winmm=2Elib)</span><br><span>         endif ()=
</span><br><span> </span><br><span>     endif ()</span><br><span>@@ -573,6 =
+574,8 @@</span><br><span>     src/openvpn/pool=2Eh</span><br><span>     sr=
c/openvpn/probe=2Ec</span><br><span>     src/openvpn/probe=2Eh</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    src/openvpn/probe_client=2Ec=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    src/openvpn/pro=
be_client=2Eh</span><br><span>     src/openvpn/proto=2Ec</span><br><span>  =
   src/openvpn/proto=2Eh</span><br><span>     src/openvpn/proxy=2Ec</span><=
br><span>diff --git a/doc/man-sections/client-options=2Erst b/doc/man-secti=
ons/client-options=2Erst</span><br><span>index 16309f9=2E=2Ec5c8e40 100644<=
/span><br><span>--- a/doc/man-sections/client-options=2Erst</span><br><span=
>+++ b/doc/man-sections/client-options=2Erst</span><br><span>@@ -601,6 +601=
,34 @@</span><br><span>   seconds for a response before trying the next ser=
ver=2E The default value</span><br><span>   is :code:`120`=2E This timeout =
includes proxy and TCP connect timeouts=2E</span><br><span> </span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+--server-probe</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  Before the first connection attempt, =
probe the configured UDP remotes</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+  out-of-band and reorder the connection list based on the rep=
lies=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+  A small probe message is sent=
 to the first resolved address of each UDP</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+  remote, and each answering server replies with its=
 advertised priority</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+  and weight=2E Servers that answered are tried before those that did not,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  grouped by priori=
ty (lowest first); within a priority group, servers are</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  picked by weighted-random selection, =
as in DNS SRV records=2E All other</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+  remotes, including TCP ones and those behind a SOCKS proxy=
, follow in</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  their =
configured order=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  The probe is curr=
ently sent without control-channel wrapping, so it only</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  works against a server configured wit=
hout ``--tls-auth``,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+  ``--tls-crypt`` or ``--tls-crypt-v2``=2E Probing is skipped when a remot=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  binds a local ad=
dress (``--local``, ``--lport``, ``--bind``, or by</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+  default without ``--client``, ``--pull`` o=
r ``--nobind``)=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+  At most 32 address=
es are probed; further remotes are not=2E The probes go</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  out 5 ms apart and replies are collec=
ted until 50 ms after whichever came</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+  last, the final probe sent or the first reply received, =
so probing</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  usually=
 delays the first connection attempt by the time needed to</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+  resolve each remote plus a few ten=
s of milliseconds; the probing itself</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+  never takes more than one second=2E Probing runs only b=
efore the first</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  co=
nnection of the process: reconnects and SIGUSR1 restarts keep the</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+  probed order, and a SIGHUP =
restores the configured order=2E Ordering by</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+  probe replaces any order that ``--remote-random`=
` produced=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span> --static-challenge args</span><br><span>   Enable static challe=
nge/response protocol</span><br><span> </span><br><span>diff --git a/src/op=
envpn/Makefile=2Eam b/src/openvpn/Makefile=2Eam</span><br><span>index 4c8ed=
ea=2E=2E1477e11 100644</span><br><span>--- a/src/openvpn/Makefile=2Eam</spa=
n><br><span>+++ b/src/openvpn/Makefile=2Eam</span><br><span>@@ -122,6 +122,=
7 @@</span><br><span> 	plugin=2Ec plugin=2Eh \</span><br><span> 	pool=2Ec p=
ool=2Eh \</span><br><span> 	probe=2Ec probe=2Eh \</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+	probe_client=2Ec probe_client=2Eh \</span><b=
r><span> 	proto=2Ec proto=2Eh \</span><br><span> 	proxy=2Ec proxy=2Eh \</sp=
an><br><span> 	ps=2Ec ps=2Eh \</span><br><span>diff --git a/src/openvpn/fdm=
isc=2Eh b/src/openvpn/fdmisc=2Eh</span><br><span>index 732427b=2E=2Eb5079bc=
 100644</span><br><span>--- a/src/openvpn/fdmisc=2Eh</span><br><span>+++ b/=
src/openvpn/fdmisc=2Eh</span><br><span>@@ -48,6 +48,18 @@</span><br><span> =
    FD_SET(fd, setp);</span><br><span> #endif</span><br><span> }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/* FD_ISSET() for an fd that was added with openv=
pn_fd_set() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stati=
c inline bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+openvp=
n_fd_isset(socket_descriptor_t fd, const fd_set *setp)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#ifndef _WIN32</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    return FD_ISSET((unsigned int)fd, setp); /* see openvpn_fd_=
set() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    return FD_ISSET(fd, s=
etp);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span> #undef FD_SET /* prevent di=
rect use of FD_SET() */</span><br><span> </span><br><span> #endif        /*=
 FD_MISC_H */</span><br><span>diff --git a/src/openvpn/init=2Ec b/src/openv=
pn/init=2Ec</span><br><span>index 49fcaf6=2E=2E18ca9a4 100644</span><br><sp=
an>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec</s=
pan><br><span>@@ -47,6 +47,7 @@</span><br><span> #include &quot;ssl_ncp=2Eh=
&quot;</span><br><span> #include &quot;tls_crypt=2Eh&quot;</span><br><span>=
 #include &quot;forward=2Eh&quot;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+#include &quot;probe_client=2Eh&quot;</span><br><span> #inclu=
de &quot;auth_token=2Eh&quot;</span><br><span> #include &quot;mss=2Eh&quot;=
</span><br><span> #include &quot;mudp=2Eh&quot;</span><br><span>@@ -4392,6 =
+4393,14 @@</span><br><span>         }</span><br><span>     }</span><br><sp=
an> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Probe co=
nfigured remotes and reorder them best-first (--server-probe);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+     * no-op otherwise=2E Must r=
un before next_connection_entry() picks a remote=2E */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    client_probe_and_order_remotes(c);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (IS_SIG(c))</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        goto sig;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span>     /* Resets all values to the in=
itial values from the config where needed */</span><br><span>     pre_conne=
ct_restore(&amp;c-&gt;options, &amp;c-&gt;c2=2Egc);</span><br><span> </span=
><br><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</=
span><br><span>index 48e8333=2E=2Ee10d36b 100644</span><br><span>--- a/src/=
openvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br=
><span>@@ -159,6 +159,8 @@</span><br><span>     &quot;                     =
 udp6, tcp6-server, tcp6-client\n&quot;</span><br><span>     &quot;--proto-=
force p : only consider protocol p in list of connection profiles=2E\n&quot=
;</span><br><span>     &quot;                  p =3D udp or tcp\n&quot;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;--server-prob=
e  : For client, probe the UDP remotes before connecting and\n&quot;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;                =
  try them best-first=2E\n&quot;</span><br><span>     &quot;--connect-retry=
 n [m] : For client, number of seconds to wait between\n&quot;</span><br><s=
pan>     &quot;                  connection retries (default=3D%d)=2E On re=
peated retries\n&quot;</span><br><span>     &quot;                  the wai=
t time is exponentially increased to a maximum of m\n&quot;</span><br><span=
>@@ -4936,6 +4938,11 @@</span><br><span>         VERIFY_PERMISSION(OPT_P_GE=
NERAL);</span><br><span>         options-&gt;mtu_test =3D true;</span><br><=
span>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else=
 if (streq(p[0], &quot;server-probe&quot;) &amp;&amp; !p[1])</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        VERIFY_PERMISSION(OPT_P_GENERAL);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        options-&gt;server=
_probe =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span>     else if (streq(p[0], &quot;nice&quot;) &amp;&amp; p=
[1] &amp;&amp; !p[2])</span><br><span>     {</span><br><span>         VERIF=
Y_PERMISSION(OPT_P_NICE);</span><br><span>diff --git a/src/openvpn/options=
=2Eh b/src/openvpn/options=2Eh</span><br><span>index 0112c5f=2E=2E0306a6c 1=
00644</span><br><span>--- a/src/openvpn/options=2Eh</span><br><span>+++ b/s=
rc/openvpn/options=2Eh</span><br><span>@@ -341,6 +341,8 @@</span><br><span>=
 </span><br><span>     bool mtu_test;</span><br><span> </span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    bool server_probe; /* client: probe=
 remotes (--server-probe) and connect best-first */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     bool mlock;</span><=
br><span> </span><br><span>     int keepalive_ping; /* a proxy for ping/pin=
g-restart */</span><br><span>diff --git a/src/openvpn/probe=2Ec b/src/openv=
pn/probe=2Ec</span><br><span>index 138853d=2E=2E71eeadb 100644</span><br><s=
pan>--- a/src/openvpn/probe=2Ec</span><br><span>+++ b/src/openvpn/probe=2Ec=
</span><br><span>@@ -29,6 +29,8 @@</span><br><span> #include &quot;probe=2E=
h&quot;</span><br><span> #include &quot;control_msg=2Eh&quot;</span><br><sp=
an> #include &quot;integer=2Eh&quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#include &quot;ssl_pkt=2Eh&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#include &quot;session_id=2Eh&quot;</span><br=
><span> </span><br><span> bool</span><br><span> probe_request_write(struct =
buffer *buf, const struct probe_request *r)</span><br><span>@@ -155,23 +157=
,31 @@</span><br><span> }</span><br><span> </span><br><span> bool</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-probe_timestamp_in_window(uint6=
4_t probe_ts, uint64_t now, uint64_t window_secs)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+probe_reply_from_packet(struct buffer *packet=
, struct probe_reply *reply)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* [o=
pcode | key_id] [server session id] [TLVs] */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    return BLEN(packet) &gt;=3D 1 + (int)SID_SIZE=
 &amp;&amp; (*BPTR(packet) &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+           &amp;&amp; b=
uf_advance(packet, 1 + SID_SIZE) &amp;&amp; probe_reply_find(packet, reply)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+bool</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+probe_timestamp_in_window(uint64_t probe_ts, uint64_t now_secs, uint64=
_t window_secs)</span><br><span> {</span><br><span>     /* both clocks are =
unsigned and either may be ahead, so subtract the</span><br><span>      * s=
maller from the larger rather than letting the difference wrap */</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    uint64_t diff =3D (now &gt;=
 probe_ts) ? (now - probe_ts) : (probe_ts - now);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    uint64_t diff =3D (now_secs &gt; probe_ts=
) ? (now_secs - probe_ts) : (probe_ts - now_secs);</span><br><span>     ret=
urn diff &lt;=3D window_secs;</span><br><span> }</span><br><span> </span><b=
r><span> enum probe_verdict</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-probe_request_check(struct buffer *payload, uint64_t now, uint64_t wi=
ndow_secs,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_req=
uest_check(struct buffer *payload, uint64_t now_secs, uint64_t window_secs,=
</span><br><span>                     struct probe_request *req)</span><br>=
<span> {</span><br><span>     if (!probe_request_find(payload, req))</span>=
<br><span>     {</span><br><span>         return PROBE_INVALID;</span><br><=
span>     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return=
 probe_timestamp_in_window(req-&gt;timestamp, now, window_secs) ? PROBE_OK =
: PROBE_STALE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r=
eturn probe_timestamp_in_window(req-&gt;timestamp, now_secs, window_secs) ?=
 PROBE_OK : PROBE_STALE;</span><br><span> }</span><br><span> </span><br><sp=
an> /* Base ordering: responders before non-responders, then by priority (l=
ower</span><br><span>diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=
=2Eh</span><br><span>index aa3f434=2E=2Ecce6964 100644</span><br><span>--- =
a/src/openvpn/probe=2Eh</span><br><span>+++ b/src/openvpn/probe=2Eh</span><=
br><span>@@ -167,6 +167,17 @@</span><br><span> bool probe_reply_find(struct=
 buffer *payload, struct probe_reply *reply);</span><br><span> </span><br><=
span> /**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Read th=
e probe reply from a received datagram: a P_CONTROL_V2 packet holding</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * one=2E Which probe it =
answers, by request_id and source address, is for the</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * caller to check=2E</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * @param packet   the datagram; consumed as it is read<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param reply    f=
illed with the probe reply on success</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * @return true if the datagram is a well-formed probe re=
ply</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+bool probe_reply_from_packet(str=
uct buffer *packet, struct probe_reply *reply);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+/**</span><br><span>  * Is the timestamp of a probe request close =
enough to our own clock?</span><br><span>  *</span><br><span>  * This is ho=
w a server bounds the age of the requests it answers, and with it</span><br=
><span>@@ -175,11 +186,11 @@</span><br><span>  * proper clock synchronisati=
on, so it cannot be tight=2E</span><br><span>  *</span><br><span>  * @param=
 probe_ts     the timestamp from the probe request, UNIX seconds</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">- * @param now          the curre=
nt time, UNIX seconds</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * @param now_secs     the current time, UNIX seconds</span><br><span>  *=
 @param window_secs  the largest difference allowed, in either direction</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">- * @return true if probe=
_ts and now are no more than window_secs apart</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * @return true if probe_ts and now_secs are no =
more than window_secs apart</span><br><span>  */</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-bool probe_timestamp_in_window(uint64_t probe_ts=
, uint64_t now, uint64_t window_secs);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+bool probe_timestamp_in_window(uint64_t probe_ts, uint64=
_t now_secs, uint64_t window_secs);</span><br><span> </span><br><span> /* H=
ow far a probe request&#39;s timestamp may be from ours for the request to<=
/span><br><span>  * count as current=2E The protocol leaves this to the ser=
ver and gives 10</span><br><span>@@ -207,13 +218,13 @@</span><br><span>  * =
do instead is left to the caller, which also builds the reply=2E</span><br>=
<span>  *</span><br><span>  * @param payload      the message payload, cons=
umed as it is read</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * =
@param now          the current time, UNIX seconds</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * @param now_secs     the current time, UNI=
X seconds</span><br><span>  * @param window_secs  the largest difference al=
lowed, in either direction</span><br><span>  * @param req          filled w=
ith the probe request unless the verdict is</span><br><span>  *            =
         PROBE_INVALID, so that a reply can echo its request_id</span><br><=
span>  * @return what the payload turned out to be</span><br><span>  */</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-enum probe_verdict probe_=
request_check(struct buffer *payload, uint64_t now, uint64_t window_secs,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+enum probe_verdict pr=
obe_request_check(struct buffer *payload, uint64_t now_secs, uint64_t windo=
w_secs,</span><br><span>                                        struct prob=
e_request *req);</span><br><span> </span><br><span> /**</span><br><span>dif=
f --git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec</span=
><br><span>new file mode 100644</span><br><span>index 0000000=2E=2Edce04b6<=
/span><br><span>--- /dev/null</span><br><span>+++ b/src/openvpn/probe_clien=
t=2Ec</span><br><span>@@ -0,0 +1,566 @@</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *  OpenVPN -- An application to securely tunnel IP networks</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *             over a single TC=
P/UDP port, with support for SSL/TLS-based</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *             session authentication and key exchan=
ge,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *             p=
acket encryption, packet authentication, and</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ *             packet compression=2E</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ *  Copyright (C) 2002-2026 OpenVPN Inc &lt;sales@=
openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This program is=
 free software; you can redistribute it and/or modify</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *  it under the terms of the GNU General=
 Public License version 2</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *  as published by the Free Software Foundation=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *  This program is distributed in the hope that it wi=
ll be useful,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  bu=
t WITHOUT ANY WARRANTY; without even the implied warranty of</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR=
 A PARTICULAR PURPOSE=2E  See the</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ *  GNU General Public License for more details=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *  You should have received a copy of the GNU =
General Public License along</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *  with this program; if not, see &lt;https://www=2Egnu=2Eorg/lic=
enses/&gt;=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#include &quot;config=2Eh&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#include &quot;syshead=2Eh&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#ifdef _WIN32</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#include &lt;mmsystem=2Eh&gt; /* timeBeginPeriod() */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#include &quot;probe_client=2Eh&quot;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#include &quot;openvpn=2Eh&quot;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe=2Eh&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;ssl_pkt=2Eh&q=
uot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;=
session_id=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#include &quot;socket=2Eh&quot;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#include &quot;socket_util=2Eh&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#include &quot;resolve=2Eh&quot;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#include &quot;otime=2Eh&quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;fdmisc=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;crypto=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#include &quot;error=2Eh&quot;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#incl=
ude &quot;memdbg=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Ceiling o=
n the whole probe phase, however the cut-off below falls=2E */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_WINDOW_MS 1000</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Gap between two consecutive probe tran=
smissions=2E Probes go out spread rather</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * than back to back, so a long remote list does not a=
rrive at the first hop as</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * one burst=2E The gap is not idle: replies are collected during it=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE=
_SPACING_MS 5</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+/* How long we keep liste=
ning after whichever came last, the final probe sent or</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * the first reply received=2E The firs=
t reply tells us that servers are</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * answering, so the rest get that long to be comparable; wit=
h none we stop soon</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * after the last send instead of waiting out the window=2E */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_CUTOFF_MS 50</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+/* Most probes sent in one wave=2E Remotes b=
eyond it are not probed and keep</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * their configured order behind the ones that answered=2E */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_WAVE_M=
AX 32</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+/* One probe socket per address f=
amily in use=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
define PROBE_AF_V4    0</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#define PROBE_AF_V6    1</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#define PROBE_AF_COUNT 2</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* [o=
pcode | key_id] [client session id] [probe request TLV] */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_PACKET_LEN (1 + SID_SI=
ZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+/* Where the client probes one connection entry=2E */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+struct probe_target</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    struct openvpn_sockaddr dest;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    socklen_t destlen;   /* 0: not=
 resolved, not probed */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    bool sent;           /* probed, by its own probe or one to the sam=
e address */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uin=
t64_t request_id; /* of that probe; random, so a reply cannot be forged</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                       =
   * without having seen the probe */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct probe_run</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    socket_descriptor_t sd[PROBE_AF_COU=
NT]; /* SOCKET_UNDEFINED if that AF is unavailable */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct session_id client_sid;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_request re=
q;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint8_t packe=
t[PROBE_PACKET_LEN];</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    struct timeval last_send;          /* when the most recent probe went =
out */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ti=
meval first_reply;        /* arrival of the first reply */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    bool got_reply;                 =
   /* first_reply is set */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct timeval window_end;         /* ceiling for the whole run=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_AN=
DROID</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool fd_pr=
otected[PROBE_AF_COUNT]; /* VPNService protect(), once per socket */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
/* Windows waits in ~15=2E6 ms ticks by default, coarser than the 5 ms spac=
ing</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * and the 50 ms=
 cut-off, so ask for 1 ms during the run=2E Returns whether it</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * was raised, for probe_timer_r=
esolution_end()=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+static bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_=
timer_resolution_begin(void)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef _W=
IN32</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return time=
BeginPeriod(1) =3D=3D TIMERR_NOERROR;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+probe_timer_resolution_end(bool raised)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#ifdef _WIN32</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if (raised)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     timeEndPeriod(1);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    (void)raised;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*=
 dest =3D base + ms */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe=
_tv_add_ms(struct timeval *dest, const struct timeval *base, long ms)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    dest-&gt;tv_sec =3D base-&gt;tv_sec +=
 ms / 1000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    dest=
-&gt;tv_usec =3D base-&gt;tv_usec + (ms % 1000) * 1000;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    if (dest-&gt;tv_usec &gt;=3D 100000=
0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        dest-&gt;tv_sec +=3D 1;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        dest-&gt;tv=
_usec -=3D 1000000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+/* Is a strictly before b? */</span><br><span style=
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
>+/* Send t its probe, under a fresh random request_id=2E The packet is the=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * plaintext</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *   [opcode | key_id=3D0]=
 [client session id] [probe request TLV]</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * that tls_wrap_control_v2_standalone() builds on the=
 server, minus the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* control-channel wrapping, which is a follow-up=2E */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+probe_send(struct probe_run *run, struct probe_t=
arget *t)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    const int af =3D probe_a=
f_index(t-&gt;dest=2Eaddr=2Esa=2Esa_family);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    const socket_descriptor_t sd =3D run-&gt;sd[af=
];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (sd =3D=3D=
 SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return =
false; /* family not probed, see probe_sockets_open() */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#ifdef TARGET_ANDROID</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    /* Keep the probe out of an active tunnel, as =
the connection socket is=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+     * protect_fd_nonlocal() declines a local peer, so only a non-l=
ocal one</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * actu=
ally protects the socket and may latch the flag=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (!run-&gt;fd_protected[af] &amp;&a=
mp; !addr_local(&amp;t-&gt;dest=2Eaddr=2Esa))</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        protect_fd_nonlocal(sd, &amp;t-&gt;dest=2Eaddr=2Esa);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        run-&gt;fd_pr=
otected[af] =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    struct buffer probe;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    buf_set_write(&amp;probe, run-&gt;p=
acket, sizeof(run-&gt;packet));</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (!rand_bytes((uint8_t *)&amp;t-&gt;request_id, sizeof(t-=
&gt;request_id)))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LO=
W, &quot;server-probe: no randomness available for a probe&quot;);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        return false;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    run-&gt;req=2Erequest_id =3D t-&gt;r=
equest_id;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* th=
e packet is fixed-size, so its length is the constant PROBE_PACKET_LEN */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!buf_write_u8=
(&amp;probe, (uint8_t)(P_CONTROL_V2 &lt;&lt; P_OPCODE_SHIFT))</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        || !session_id_write(&amp=
;run-&gt;client_sid, &amp;probe) || !probe_request_write(&amp;probe, &amp;r=
un-&gt;req)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
|| BLEN(&amp;probe) !=3D (int)PROBE_PACKET_LEN</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        || sendto(sd, (const char *)BPTR(&amp;pr=
obe), PROBE_PACKET_LEN, 0,</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                  (const struct sockaddr *)&amp;t-&gt;dest, t-&gt;de=
stlen)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
  &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot=
;server-probe: probe send failed&quot;);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        return false;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    openvpn_gettimeofday(&amp;run-&gt;last_send, NULL);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    return true;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/* Open a probe socket for each address family in use, with the socket=
 options</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * of the c=
onnection socket=2E Returns the number of sockets opened=2E */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_sockets_open(struct probe_run *run,=
 const bool need[PROBE_AF_COUNT], const struct options *o)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    static const int families[PROBE_AF_COUNT] =3D { AF=
_INET, AF_INET6 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   const struct socket_buffer_size sbs =3D { =2Ercvbuf =3D o-&gt;rcvbuf, =
=2Esndbuf =3D o-&gt;sndbuf };</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    int opened =3D 0;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for=
 (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if (!need[i])</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 run-&gt;sd[i] =3D create_socket_udp_configured((sa_family_t)families[i], o=
-&gt;sockflags, &amp;sbs,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                                                  o-&gt;mark, o-&gt;b=
ind_dev, NULL, false, true);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: no=
 usable %s socket, not probing %s remotes&quot;,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                addr_family_name(families[i]),=
 addr_family_name(families[i]));</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            continue;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        opened++;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return =
opened;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+probe_sockets_close(struct probe_run *run)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        if (run-&gt;sd[i] !=3D SOCKE=
T_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            openv=
pn_close_socket(run-&gt;sd[i]);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            run-&gt;sd[i] =3D SOCKET_UNDEFINED;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Record a received =
datagram if it answers one of our probes from the address</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * that probe went to=2E Several entr=
ies can resolve to that address; each takes</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * the reply=2E Returns how many entries it answere=
d=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_handle_reply(st=
ruct probe_run *run, const uint8_t *data, int len,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                   const struct openvpn_sock=
addr *from, const struct probe_target *targets,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                   struct probe_result *results=
, int n)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    buf_set_read(&amp;buf,=
 data, (size_t)len);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    struct probe_reply reply;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    if (!probe_reply_from_packet(&amp;buf, &amp;reply))</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    /* Entries sharing a probe carry its request_id, so they all match=2E =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int answered =
=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int =
j =3D 0; j &lt; n; j++)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if=
 (targets[j]=2Esent &amp;&amp; !results[j]=2Eresponded &amp;&amp; targets[j=
]=2Erequest_id =3D=3D reply=2Erequest_id</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            &amp;&amp; addr_port_match(from, &amp;targ=
ets[j]=2Edest))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            re=
sults[j]=2Eresponded =3D true;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            results[j]=2Ereply =3D reply;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            answered++;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    if (answered &amp;&amp; !run-&gt;got_reply)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        openvpn_gettimeofday(&amp;run-&gt;first=
_reply, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   run-&gt;got_reply =3D true;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 return answered;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/* Receive replies until deadline, coun=
ting down *pending, the entries still</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * waiting for an answer=2E With stop_when_done, also ret=
urn once it reaches 0=2E */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
probe_receive_until(struct probe_run *run, const struct timeval *deadline,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    =
const struct probe_target *targets, struct probe_result *results, int n,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                    in=
t *pending, bool stop_when_done)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    w=
hile (!stop_when_done || *pending &gt; 0)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        struct timeval tnow, timeout;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        openvpn_gettimeofday(&amp;tnow, NULL);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!probe_tv_=
before(&amp;tnow, deadline))</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        tv_=
delta(&amp;timeout, &amp;tnow, deadline);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        fd_set readfds;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        FD_ZERO(&amp;readfds);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        socket_descriptor_t maxsd =3D 0;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; PRO=
BE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                openvpn_fd_set(run-&gt;sd[i], &amp;readfds);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                if =
(run-&gt;sd[i] &gt; maxsd)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                    maxsd =3D run-&gt;sd[i];</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        if (openvpn_select(maxsd + 1, &amp;readfds, NULL, NULL,=
 &amp;timeout) &lt;=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        return; /* deadline reached, or error */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            if (run-&gt;sd[i] =3D=3D SOCKET_UNDEFIN=
ED || !openvpn_fd_isset(run-&gt;sd[i], &amp;readfds))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                continue;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            /* A reply may carry TLVs we do not=
 know yet and must skip, so take</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+             * up to a control channel packet=2E One byte more=
 tells a longer,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
          * truncated datagram apart, which we cannot read and drop=2E */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            uint8_t d=
ata[TLS_CHANNEL_BUF_SIZE + 1];</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            struct openvpn_sockaddr from;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            socklen_t fromlen =3D sizeof(=
from);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            i=
nt len =3D (int)recvfrom(run-&gt;sd[i], (char *)data, (int)sizeof(data), 0,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
                 (struct sockaddr *)&amp;from, &amp;fromlen);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            if (len &gt; 0 &amp;&=
amp; len &lt;=3D TLS_CHANNEL_BUF_SIZE)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                *pending -=3D probe_handle_reply(run, data, le=
n, &amp;from, targets, results, n);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+/* Send one wave of probes PROBE_SPACING_MS apart, =
collecting replies in the</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * gaps, then listen until PROBE_CUTOFF_MS after whichever came last,=
 the final</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * probe =
sent or the first reply received, never past the window=2E */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_wave(struct probe_run *run, struct =
probe_target *targets, struct probe_result *results, int n,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+           const struct signal_info=
 *sig)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    int probes =3D 0;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    int pending =3D 0;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &l=
t; n &amp;&amp; !sig-&gt;signal_received; i++)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        if (targets[i]=2Edestlen =3D=3D 0)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            continue;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        /* An address several entries resolve to is probe=
d once; the others</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
        * share its probe and its reply, which may already be in=2E */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        int owner =3D -1=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        for (int j=
 =3D 0; j &lt; i &amp;&amp; owner &lt; 0; j++)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            owner =3D (targets[j]=2Esent &amp;&amp; addr_p=
ort_match(&amp;targets[j]=2Edest, &amp;targets[i]=2Edest)) ? j : -1;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        if (owner &gt;=3D 0)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            targets[i]=2Esent =3D tru=
e;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            targe=
ts[i]=2Erequest_id =3D targets[owner]=2Erequest_id;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            results[i]=2Eresponded =3D re=
sults[owner]=2Eresponded;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            results[i]=2Ereply =3D results[owner]=2Ereply;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            pending +=3D resul=
ts[i]=2Eresponded ? 0 : 1;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            continue;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       if (probes =3D=3D PROBE_WAVE_MAX || !probe_send(run, &amp;targets[i]=
))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            continue;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        probes++;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        targets[i]=2Esent =3D true;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        pending++;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        struct timeval gap_end;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        probe_tv_add_ms(&amp;=
gap_end, &amp;run-&gt;last_send, PROBE_SPACING_MS);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (probe_tv_before(&amp;run-&gt;=
window_end, &amp;gap_end))</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         gap_end =3D run-&gt;window_end;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        probe_receive_until(run, &amp;gap_end, targets, results,=
 n, &amp;pending, false);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    /* The first reply move=
s the cut-off out, so listen again only if it</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+     * arrived meanwhile=2E */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    while (pending &gt; 0 &amp;&amp; !=
sig-&gt;signal_received)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        c=
onst struct timeval *anchor =3D &amp;run-&gt;last_send;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        if (run-&gt;got_reply &amp;&amp=
; probe_tv_before(anchor, &amp;run-&gt;first_reply))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            anchor =3D &amp;run-&gt;first_reply;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        struct timeval deadline,=
 tnow;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        probe=
_tv_add_ms(&amp;deadline, anchor, PROBE_CUTOFF_MS);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (probe_tv_before(&amp;run-&gt;=
window_end, &amp;deadline))</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          deadline =3D run-&gt;window_end;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        openvpn_gettimeofday(&amp;tnow, NULL);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        if (!probe_tv_before(&amp;t=
now, &amp;deadline))</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const bool h=
ad_reply =3D run-&gt;got_reply;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        probe_receive_until(run, &amp;deadline, targets, result=
s, n, &amp;pending, true);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (run-&gt;got_reply =3D=3D had_reply)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            break;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/* Permute the connection list so ent=
ries appear in ranked order=2E */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+probe_apply_order(struct connection_list *l, const struct probe_resul=
t *ranked,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
         struct gc_arena *gc)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct connection_entry **reordered =3D gc_malloc(sizeof(*reordered) * (size_t)=
l-&gt;len, false, gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        reordered[i] =3D l-&gt;array[ranked[i]=2Eindex];</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    memcpy(l-&gt;array, reordered, siz=
eof(*l-&gt;array) * (size_t)l-&gt;len);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+client_probe_and_order_remotes(s=
truct context *c)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Probe only on=
ce, before the first connection attempt=2E */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    if (!c-&gt;options=2Eserver_probe || !c-&gt;f=
irst_time)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        return;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct connection_list *l =3D c-&gt;options=2Econnection=
_list;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!l ||=
 l-&gt;len &lt;=3D 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        retu=
rn; /* nothing to choose between */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* The probe =
sockets are not bound to a local address yet, so a remote whose</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+     * connection socket is wou=
ld be probed from a different source=2E */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        const struct connection_entry *ce=
 =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (probe_eligible(ce) &amp;&amp; ce-&gt;bind_local)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            msg(M_INFO, &quot;server-prob=
e: %s:%s binds a local address (--local, --lport, --bind,&quot;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                        &quot; =
or no --client/--pull/--nobind); not probing, using configured order&quot;,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                ce-=
&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            return;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_=
new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct pr=
obe_run run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_target *=
targets =3D gc_malloc(sizeof(*targets) * (size_t)l-&gt;len, true, &amp;gc);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_re=
sult *results =3D gc_malloc(sizeof(*results) * (size_t)l-&gt;len, true, &am=
p;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    /* Resolve every remote firs=
t, so only the address families in use get a</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+     * probe socket=2E ce-&gt;af honours a udp4/ud=
p6 remote, as the connection does=2E */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    bool need_af[PROBE_AF_COUNT] =3D { false, false };<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0=
; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        r=
esults[i]=2Eindex =3D i;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const =
struct connection_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        if (!probe_eligible(ce) || c-&gt;sig-&g=
t;signal_received)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct addr=
info *ai =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       int status =3D openvpn_getaddrinfo(GETADDR_RESOLVE | GETADDR_TRY_ONC=
E | GETADDR_DATAGRAM,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                                         ce-&gt;remote, ce-&gt;remote_por=
t, 0, c-&gt;sig, ce-&gt;af, &amp;ai);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        if (status !=3D 0 || !ai)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:%s: c=
ould not resolve&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        /* the first address, as getaddri=
nfo() ordered them */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        memcpy(&amp;targets[i]=2Edest, ai-&gt;ai_addr, ai-&gt;ai_addrlen)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        targets[i]=
=2Edestlen =3D (socklen_t)ai-&gt;ai_addrlen;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        need_af[probe_af_index(ai-&gt;ai_family)] =
=3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        fr=
eeaddrinfo(ai);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    /* All probes carry the same sess=
ion id and timestamp, taken after</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+     * resolution so a slow resolver cannot make it stale; on=
ly the request_id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
   * differs=2E We never continue a handshake from a reply, so ask for a pr=
obe</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * only: the=
 server then answers connect_lifetime 0, and it does not mean</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+     * the connection is refused=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    update_ti=
me();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    session_id=
_random(&amp;run=2Eclient_sid);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    run=2Ereq =3D (struct probe_request){ =2Etimestamp =3D (uin=
t64_t)now,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
                             =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY };<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    if (c-&gt;sig-&gt;signal_received |=
| probe_sockets_open(&amp;run, need_af, &amp;c-&gt;options) =3D=3D 0)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: =
nothing to probe; using configured order&quot;);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        gc_free(&amp;gc);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct timeval start;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    openvpn_gettimeofday(&amp;start, NULL);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    probe_tv_add_ms(&amp;run=2Ewindow_end, &amp=
;start, PROBE_WINDOW_MS);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const boo=
l timer_raised =3D probe_timer_resolution_begin();</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    probe_wave(&amp;run, targets, results, l=
-&gt;len, c-&gt;sig);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    probe_timer_resolution_end(timer_raised);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    probe_sockets_close(&amp;run);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    if (c-&gt;sig-&gt;signal_rec=
eived)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp;gc);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    /* Log each remote&#39;s outcome while results[i] stil=
l maps to array[i]=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    int probed =3D 0, responded =3D 0, unprobed =3D 0;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;=
len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        const struct con=
nection_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        if (results[i]=2Eresponded)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            responded++;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:=
%s answered (priority %d, weight %d)&quot;, ce-&gt;remote,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;remote_port, =
results[i]=2Ereply=2Epriority, results[i]=2Ereply=2Eweight);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        else if (targets[i]=2Esent)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-pr=
obe: %s:%s did not answer&quot;, ce-&gt;remote, ce-&gt;remote_port);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        probed +=3D targets[i]=2Esen=
t ? 1 : 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        u=
nprobed +=3D (targets[i]=2Edestlen &amp;&amp; !targets[i]=2Esent) ? 1 : 0;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (unprobed)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: %d remote(s=
) not probed (no usable socket, or beyond %d probes)&quot;,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            unprobed, PROBE_WAVE_MA=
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
span><br><span>new file mode 100644</span><br><span>index 0000000=2E=2Ead3a=
658</span><br><span>--- /dev/null</span><br><span>+++ b/src/openvpn/probe_c=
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
red remotes with a P_CONTROL_V2 probe request and order them</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * best-first, so the connection l=
oop tries the most suitable server first=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef PRO=
BE_CLIENT_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define =
PROBE_CLIENT_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+struct context;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * Probe the configured UDP remotes and reorder the connection =
list best-first=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Does nothing un=
less --server-probe is enabled=2E On any failure (or if no</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * server answers), the configured r=
emote order is left unchanged and the</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * normal connection sequence proceeds=2E</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+void client_probe_and_order_remotes(struct context =
*c);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#endif /* PROBE_CLIENT_H */</span>=
<br><span>diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</spa=
n><br><span>index 27b4236=2E=2Ee9f129f 100644</span><br><span>--- a/src/ope=
nvpn/socket=2Ec</span><br><span>+++ b/src/openvpn/socket=2Ec</span><br><spa=
n>@@ -374,7 +374,7 @@</span><br><span> }</span><br><span> </span><br><span>=
 #ifdef TARGET_ANDROID</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</s=
pan><br><span> protect_fd_nonlocal(int fd, const struct sockaddr *addr)</sp=
an><br><span> {</span><br><span>     if (!management)</span><br><span>diff =
--git a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh</span><br><span>ind=
ex cc9519b=2E=2E75f8191 100644</span><br><span>--- a/src/openvpn/socket=2Eh=
</span><br><span>+++ b/src/openvpn/socket=2Eh</span><br><span>@@ -373,6 +37=
3,12 @@</span><br><span> void sd_close(socket_descriptor_t *sd);</span><br>=
<span> #endif</span><br><span> </span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#ifdef TARGET_ANDROID</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+/* Hand fd to the VPNService API to keep it out of the tunnel=
; a no-op for a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * l=
ocal addr=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void=
 protect_fd_nonlocal(int fd, const struct sockaddr *addr);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span> void bad_address_length(int act=
ual, int expected);</span><br><span> </span><br><span> /* IPV4_INVALID_ADDR=
: returned by link_socket_current_remote()</span><br><span>diff --git a/tes=
ts/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec<=
/span><br><span>index 2d95065=2E=2E8b5bc22 100644</span><br><span>--- a/tes=
ts/unit_tests/openvpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit_tests/o=
penvpn/test_pkt=2Ec</span><br><span>@@ -987,6 +987,8 @@</span><br><span>   =
      cmocka_unit_test(test_probe_reply_find_rejects_unknown_mandatory),</s=
pan><br><span>         cmocka_unit_test(test_probe_reply_find_missing),</sp=
an><br><span>         cmocka_unit_test(test_probe_reply_find_request_tlv),<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_=
test(test_probe_reply_from_packet),</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        cmocka_unit_test(test_probe_reply_from_packet_rejec=
ts),</span><br><span>         cmocka_unit_test(test_rank_responder_before_n=
onresponder),</span><br><span>         cmocka_unit_test(test_rank_by_priori=
ty),</span><br><span>         cmocka_unit_test(test_rank_candidate_band),</=
span><br><span>diff --git a/tests/unit_tests/openvpn/test_probe=2Ec b/tests=
/unit_tests/openvpn/test_probe=2Ec</span><br><span>index 594132a=2E=2E000b7=
3f 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_probe=2Ec</sp=
an><br><span>+++ b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>=
@@ -33,6 +33,8 @@</span><br><span> </span><br><span> #include &quot;control=
_msg=2Eh&quot;</span><br><span> #include &quot;probe=2Eh&quot;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#include &quot;ssl_pkt=2Eh&quot;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;sess=
ion_id=2Eh&quot;</span><br><span> #include &quot;test_common=2Eh&quot;</spa=
n><br><span> #include &quot;test_probe=2Eh&quot;</span><br><span> </span><b=
r><span>@@ -505,19 +507,19 @@</span><br><span> void</span><br><span> test_p=
robe_timestamp_in_window(void **state)</span><br><span> {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    const uint64_t now =3D 1000000;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    const uint64_t now_=
secs =3D 1000000;</span><br><span>     const uint64_t window =3D 30;</span>=
<br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert=
_true(probe_timestamp_in_window(now, now, window));</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    assert_true(probe_timestamp_in_window(n=
ow - window, now, window));</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    assert_true(probe_timestamp_in_window(now + window, now, window))=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_false(pro=
be_timestamp_in_window(now - window - 1, now, window));</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    assert_false(probe_timestamp_in_windo=
w(now + window + 1, now, window));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_true(probe_timestamp_in_window(now_secs, now_secs=
, window));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_true(probe_timestamp_in_window(now_secs - window, now_secs, window));</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_=
timestamp_in_window(now_secs + window, now_secs, window));</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_timestamp_in_=
window(now_secs - window - 1, now_secs, window));</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_false(probe_timestamp_in_window(no=
w_secs + window + 1, now_secs, window));</span><br><span> </span><br><span>=
     /* a timestamp of 0, and one near the end of the range, must not wrap =
into</span><br><span>      * the window */</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    assert_false(probe_timestamp_in_window(0, now, win=
dow));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_fals=
e(probe_timestamp_in_window(UINT64_MAX, now, window));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_timestamp_in_wind=
ow(0, now_secs, window));</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_false(probe_timestamp_in_window(UINT64_MAX, now_secs, wind=
ow));</span><br><span> }</span><br><span> </span><br><span> /* A well-forme=
d request with a timestamp inside the window=2E */</span><br><span>@@ -527,=
12 +529,12 @@</span><br><span>     struct gc_arena gc =3D gc_new();</span><=
br><span>     struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><=
span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const uint6=
4_t now =3D 1000000;</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   const struct probe_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =
=3D now };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const=
 uint64_t now_secs =3D 1000000;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    const struct probe_request in =3D { =2Erequest_id =3D 1, =
=2Etimestamp =3D now_secs };</span><br><span>     assert_true(probe_request=
_write(&amp;buf, &amp;in));</span><br><span> </span><br><span>     struct p=
robe_request req =3D { 0 };</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    assert_int_equal(probe_request_check(&amp;buf, now, 30, &amp;req)=
, PROBE_OK);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ass=
ert_int_equal(probe_request_check(&amp;buf, now_secs, 30, &amp;req), PROBE_=
OK);</span><br><span>     assert_true(req=2Erequest_id =3D=3D 1);</span><br=
><span> </span><br><span>     gc_free(&amp;gc);</span><br><span>@@ -546,12 =
+548,12 @@</span><br><span>     struct gc_arena gc =3D gc_new();</span><br>=
<span>     struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const uint64_t=
 now =3D 1000000;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
const struct probe_request in =3D { =2Erequest_id =3D 7, =2Etimestamp =3D n=
ow - 1000 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    con=
st uint64_t now_secs =3D 1000000;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    const struct probe_request in =3D { =2Erequest_id =3D 7, =
=2Etimestamp =3D now_secs - 1000 };</span><br><span>     assert_true(probe_=
request_write(&amp;buf, &amp;in));</span><br><span> </span><br><span>     s=
truct probe_request req =3D { 0 };</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    assert_int_equal(probe_request_check(&amp;buf, now, 30, &a=
mp;req), PROBE_STALE);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_int_equal(probe_request_check(&amp;buf, now_secs, 30, &amp;re=
q), PROBE_STALE);</span><br><span>     assert_true(req=2Erequest_id =3D=3D =
7);</span><br><span> </span><br><span>     gc_free(&amp;gc);</span><br><spa=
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
t: 39 </div>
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
--uGRWOceX3jg=--


--===============4399954899395407911==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4399954899395407911==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4399954899395407911==--

