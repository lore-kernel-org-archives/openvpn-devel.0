Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B53606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aCk0mp+q;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PD9+FntC;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OMcKwE61;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VZFfjqCJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gOFuwuzAK9N6YI6htLbcLOX0jvdnveot3HCbDm6gFII=; b=aCk0mp+q3Bhl9B7NRMEc6grBaK
	e7gBxZnBsApdLpwY97uf6c92PsqJGPznkNBS9w+90jeyUK/u1BYXzsZurJ8UCY7jQ7pHLfHBZ2iar
	jN+18xTK+Ui3o3+ezWlMSZDtWNr4k/V2bgYHBfB9nHXSBOUX9cezLM2BVTmryNpj3j2M=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbxWe-000000003OT-2yHw;
	Fri, 11 Dec 2026 10:06:52 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbxWc-000000003OL-4BpE
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 10:06:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uwOxUNhvss8jPTsghVpJxvnWxc8DhQ04LIR2UVaCYWg=; b=PD9+FntCnkqGvx7jb1ix1F+sPV
 rU5gRQZeJNCietmNrxgo6qDv6f0g7C0gAsX+BYD0RypJs9kNgSWUwwQ1Vz9IVr4TyjPp0O6oSsAsr
 4Z/29O7a5qyhwKux2isdEi5j05CKoDsu4JhtycqnCEo3MCDNfKwmw0SkklpoMI3YCFPM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uwOxUNhvss8jPTsghVpJxvnWxc8DhQ04LIR2UVaCYWg=; b=OMcKwE615KJhSwwstWYXcBoxsI
 /ceGXdpHAV/e12IXfCevgJTyijoDSmnOzPxxKthidVMqMTkIaGm0FvpXrmDf3gvzPDoDKUsvrIYKp
 g/AfQgTVYcTAP5o6aHHRdr2/SjvBjS9Wxk4CsLCpfKCD4KBJTwxxB15fzUEhzfZG3PEs=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbxWX-000000003uX-472B for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 10:06:50 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so8699725e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 02:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796983599; x=1797588399; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uwOxUNhvss8jPTsghVpJxvnWxc8DhQ04LIR2UVaCYWg=;
 b=VZFfjqCJk+UYzSPnqiT5YaaX1/Z3v/zcqI/r5lxYugPNlMbbjPxMhpPIqiiKDexm/6
 ZadWVkNmUgkBEm9oQkOcEGM+NCTa65v7yXnT1+7ihqMkcmAuysvM1JP2hIV68gmPJMr5
 VDQFxMDKiuGS0YeVji2dF6VNSla26Zme4tJDgDi205xDHIBQmzE9xvi11KKAnFeK6bPI
 qtDN8yr8EvZtF1Q+neJdX1DQfzG1lmUigDJx+Z7oT2tOKM9MPdzJSoAI00dGkESHI0BK
 XJcgK+cJn9bNFnHem9TVwOi23InCp/OGuOCggKD9LVkGQT6HZMmdthOTQu1VKR5CUz12
 WYdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796983599; x=1797588399;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=uwOxUNhvss8jPTsghVpJxvnWxc8DhQ04LIR2UVaCYWg=;
 b=ASguXmUb9NbK73BdYA13jIUc8ktvOdX7WLraXoAnzx7fCRfigJ/gZU/7OFJ0XHBJh4
 wFpgpLZu9TYeO69OVFn4+2XDTrFu4PLf6wqbfLMy2JNsYPehovu1im5sR6McOGwjK4dS
 Vo9cUcB/UeXu8f2ZzW544ZbvSBF/TL7WN1nqjDgva5wfXMnFBgeuQT6IZpc7uEbYBtTm
 VxlxSMuADN0Ri38IC1ibD8BnHMvaggxkwYa7qSBjRHb1ScvIlOCMS9D1sYJ7lDkf/j3E
 ELzvfENCbzPwiCUQ8tX1CvAIS3we8AJt5FIyDhZobTgKpRUyl7cc/wWPjJ1pZgeJC/+I
 CcXg==
X-Gm-Message-State: APuU4Z/fxl9WqHG4sG51plm8Rt6HdOccHQ+wsAd5sPWgYi4TF0HRTO97
 0M6MGSTLh7l3b6ELkWi4/g9IRZkt/u8NJ6C5W7Wk80wA0RuOo3CIKAzCgfOlUHq00xwKeUxDhdi
 qIaFODnZDkFU8nLi1UlwCt3GbVvmkJQeKzRk2eszBI0ZuxCuF24GgzICuLFtBz4fEw5GL
X-Gm-Gg: AZFdTZcBo1+I1A+UxEoG2vCWQyId2gmFgzceC/TsmonmZzxWlo9NRvsk/gd0h5qM3Yi
 NSAGwaAbBnGGCToTBWXsHq9s9+JCy2HEE7bw5Or4v07IIBdG5Tr/wVK5QBSnJwyEbTbXC4xXxCb
 cMwchHQUHPxXzJLzF3mUdcqv9+0dgdIC+2w25xD+AuU6cTlD0LE1xhSE7uqB9NeDqr5KKhiRGCu
 ecNEdPiLT90mqvOprjQ0w24zCh+rRNUdKcJZU47nqLCgUyhxOFiqNQKy6sHyGbK4Dq472WMKqd3
 hGIlkzlc+Eno3F7hJWIXDoA7fngG8Uknmq9VVzkpbkpSD5AUSY9BBFUIUmYmx7xubWFVyW87cG3
 KQAVR18r5aufXNSkONA74Qt/9wlpgIEuxlYQVTV6WITNbHyQa5rDIFKs7zVFL5E/E/y40ch2JEF
 kHFuRX22kGnJndwS6Y0cVXzgQsw7sAdnr05uuPuc7OExTcunNIzR9THoDREzqDtW0GzLnix+15k
 WgbCNleyukNAcBImkGSfUsaGtMSiQWeywDv6+mIU+sQH5fWyMoUb9vTBPoFrUUEqFoN4td2oID2
 aW/asQ8x//uao+3DwDCwW0l5l+sjLj4ePbQkyFo2cPO0lY/l3t4XEu5B4CucH5Z/axPAAftcoz4
 FIEpPN4hWSZpBFYJx/HTmqWMaEenGrb+SRxzhzMr0zLO2M7++yILuQGSCHhImY1Yf+iXyLrBK2j
 g67pvnIYUM89wsw6b7aJ0Rq12/NoIazcViLMTEH5by6HDF5MYpvkeiZKxOig==
X-Received: by 2002:a05:600c:3ba9:b0:4bc:2b82:cf2c with SMTP id
 5b1f17b1804b1-4bc2b9212f1mr24177885e9.28.1796983598761; 
 Fri, 11 Dec 2026 02:06:38 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ad69fesm28605465e9.2.2026.12.11.02.06.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:06:38 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 10:06:35 +0000
To: Ralf Lici <ralf@mandelbit.com>, Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 36
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: a145e143e70e1b15a7113c83f3cfd5d3ef8870cc
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1497e6a0fd92548b40146c06111e89e72706c090-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbxWX-000000003uX-472B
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
Content-Type: multipart/mixed; boundary="===============7292013226032076058=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7292013226032076058==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="FDnJDCtl9vg="; charset=UTF-8

--FDnJDCtl9vg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
, Steffan Karger=2E

Hello Arne Schwabe, Ralf Lici, Steffan Karger, 

I'd l=
ike you to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1747?usp=3Demail

to look at the new patch set (#36)=2E
=


Change subject: probe: Add --server-probe to order client remotes by prob=
e
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Add=
 --server-probe to order client remotes by probe

With --server-probe, befo=
re connecting a client sends a probe request to
its UDP remotes, collects t=
he probe replies, and reorders the connection
list so the best-responding s=
erver is tried first=2E The option is off by
default=2E

The probe phase is=
 self-contained in probe_client=2Ec behind a single call
from init=2Ec (bef=
ore next_connection_entry())=2E Each remote is probed at
its first resolved=
 address, from one UDP socket per address family in
use with the socket opt=
ions of the connection socket (--bind-dev,
--mark, buffer sizes)=2E An addr=
ess several entries resolve to is probed
once and its reply credited to eac=
h of them=2E

A reply is accepted only from the address its probe went to, =
and only
if it echoes that probe's request_id=2E Each probe gets a fresh ra=
ndom
request_id, so a spoofed reply cannot guess one, not even after seeing=

another probe=2E probe_reply_from_packet() reads the reply in probe=2Ec,
w=
here it is unit tested; replies may be up to a control channel packet
long,=
 so that TLVs added later can be skipped=2E

The client never continues a h=
andshake from a reply, so the probes set
probe_only and the server answers =
connect_lifetime 0=2E

One wave carries at most 32 probes, 5 ms apart, and =
replies are
collected in the gaps=2E We stop listening 50 ms after whicheve=
r came
last, the final probe sent or the first reply received: a first repl=
y
says the servers are answering, so the rest get that long to be
comparabl=
e, while with no reply at all we give up soon after the last
send=2E One se=
cond caps the probing; resolving the remotes before it is
not counted=2E

B=
oth intervals are shorter than the ~15=2E6 ms tick Windows schedules on
by =
default, which would round every wait up to that tick: measured over
ten re=
motes, the phase took 406-454 ms instead of the 219 ms the
intervals descri=
be=2E So the run asks for a 1 ms timer resolution and
gives it back when it=
 is done=2E

Left for follow-ups: binding the probe sockets like a connecti=
on socket
that binds locally (until then probing is skipped if any remote d=
oes),
round-trip time and the latency margin, control-channel wrapping (the=

probe only works against a server without tls-auth/tls-crypt for now),
and=
 the second wave and family retry for remotes beyond the first wave=2E

Cha=
nge-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
Signed-off-by: Lev Stipak=
ov <lev@openvpn=2Enet>
---
M CMakeLists=2Etxt
M doc/man-sections/client-opt=
ions=2Erst
M src/openvpn/Makefile=2Eam
M src/openvpn/init=2Ec
M src/openvpn=
/options=2Ec
M src/openvpn/options=2Eh
M src/openvpn/probe=2Ec
M src/openvp=
n/probe=2Eh
A src/openvpn/probe_client=2Ec
A src/openvpn/probe_client=2Eh
M=
 src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
M tests/unit_tests/openvpn=
/test_pkt=2Ec
M tests/unit_tests/openvpn/test_probe=2Ec
M tests/unit_tests/=
openvpn/test_probe=2Eh
15 files changed, 737 insertions(+), 2 deletions(-)
=


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/47/174=
7/36

diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index d9a0369=2E=2Ec=
72ac6c 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -350,7 +350,=
8 @@
         if (WIN32)
             target_link_libraries(${target} PUBLI=
C
                 ws2_32=2Elib crypt32=2Elib fwpuclnt=2Elib iphlpapi=2Elib=

-                wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib =
ncrypt=2Elib bcrypt=2Elib)
+                wininet=2Elib setupapi=2Elib rp=
crt4=2Elib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib
+                winmm=
=2Elib)
         endif ()
 
     endif ()
@@ -573,6 +574,8 @@
     src/open=
vpn/pool=2Eh
     src/openvpn/probe=2Ec
     src/openvpn/probe=2Eh
+    src=
/openvpn/probe_client=2Ec
+    src/openvpn/probe_client=2Eh
     src/openvp=
n/proto=2Ec
     src/openvpn/proto=2Eh
     src/openvpn/proxy=2Ec
diff --gi=
t a/doc/man-sections/client-options=2Erst b/doc/man-sections/client-options=
=2Erst
index 16309f9=2E=2Ecd14e81 100644
--- a/doc/man-sections/client-opti=
ons=2Erst
+++ b/doc/man-sections/client-options=2Erst
@@ -601,6 +601,33 @@
=
   seconds for a response before trying the next server=2E The default valu=
e
   is :code:`120`=2E This timeout includes proxy and TCP connect timeouts=
=2E
 
+--server-probe
+  Before the first connection attempt, probe the con=
figured UDP remotes
+  out-of-band and reorder the connection list based on=
 the replies=2E
+
+  A small probe message is sent to the first resolved ad=
dress of each UDP
+  remote, and each answering server replies with its adv=
ertised priority
+  and weight=2E Servers that answered are tried before th=
ose that did not,
+  grouped by priority (lowest first); within a priority =
group, servers are
+  picked by weighted-random selection, as in DNS SRV re=
cords=2E All other
+  remotes, including TCP ones and those behind a SOCKS =
proxy, follow in
+  their configured order=2E
+
+  The probe is currently s=
ent without control-channel wrapping, so it only
+  works against a server =
configured without ``--tls-auth``,
+  ``--tls-crypt`` or ``--tls-crypt-v2``=
=2E Probing is skipped when a remote
+  binds a local address (``--local``,=
 ``--lport``, ``--bind``, or by
+  default without ``--client``, ``--pull``=
 or ``--nobind``)=2E
+
+  At most 32 addresses are probed; further remotes =
are not=2E The probes go
+  out 5 ms apart and replies are collected until =
50 ms after whichever came
+  last, the final probe sent or the first reply=
 received, so probing
+  usually delays the first connection attempt by the=
 time needed to
+  resolve each remote plus a few tens of milliseconds; the=
 probing itself
+  never takes more than one second=2E Probing runs once pe=
r process; a reconnect or a SIGUSR1
+  restart does not probe again=2E Orde=
ring by probe replaces any order that
+  ``--remote-random`` produced=2E
+
=
 --static-challenge args
   Enable static challenge/response protocol
 
dif=
f --git a/src/openvpn/Makefile=2Eam b/src/openvpn/Makefile=2Eam
index 4c8ed=
ea=2E=2E1477e11 100644
--- a/src/openvpn/Makefile=2Eam
+++ b/src/openvpn/Ma=
kefile=2Eam
@@ -122,6 +122,7 @@
 	plugin=2Ec plugin=2Eh \
 	pool=2Ec pool=
=2Eh \
 	probe=2Ec probe=2Eh \
+	probe_client=2Ec probe_client=2Eh \
 	prot=
o=2Ec proto=2Eh \
 	proxy=2Ec proxy=2Eh \
 	ps=2Ec ps=2Eh \
diff --git a/sr=
c/openvpn/init=2Ec b/src/openvpn/init=2Ec
index 49fcaf6=2E=2E18ca9a4 100644=

--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -47,6 +47,7 @@
 #=
include "ssl_ncp=2Eh"
 #include "tls_crypt=2Eh"
 #include "forward=2Eh"
+#i=
nclude "probe_client=2Eh"
 #include "auth_token=2Eh"
 #include "mss=2Eh"
 #=
include "mudp=2Eh"
@@ -4392,6 +4393,14 @@
         }
     }
 
+    /* Probe=
 configured remotes and reorder them best-first (--server-probe);
+     * n=
o-op otherwise=2E Must run before next_connection_entry() picks a remote=2E=
 */
+    client_probe_and_order_remotes(c);
+    if (IS_SIG(c))
+    {
+   =
     goto sig;
+    }
+
     /* Resets all values to the initial values fro=
m the config where needed */
     pre_connect_restore(&c->options, &c->c2=
=2Egc);
 
diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
in=
dex f3abd59=2E=2Efd5a76f 100644
--- a/src/openvpn/options=2Ec
+++ b/src/ope=
nvpn/options=2Ec
@@ -159,6 +159,8 @@
     "                      udp6, tcp6=
-server, tcp6-client\n"
     "--proto-force p : only consider protocol p in=
 list of connection profiles=2E\n"
     "                  p =3D udp or tcp=
\n"
+    "--server-probe  : For client, probe the UDP remotes before connec=
ting and\n"
+    "                  try them best-first=2E\n"
     "--conne=
ct-retry n [m] : For client, number of seconds to wait between\n"
     "   =
               connection retries (default=3D%d)=2E On repeated retries\n"
=
     "                  the wait time is exponentially increased to a maxim=
um of m\n"
@@ -4935,6 +4937,11 @@
         VERIFY_PERMISSION(OPT_P_GENERAL)=
;
         options->mtu_test =3D true;
     }
+    else if (streq(p[0], "se=
rver-probe") && !p[1])
+    {
+        VERIFY_PERMISSION(OPT_P_GENERAL);
+ =
       options->server_probe =3D true;
+    }
     else if (streq(p[0], "ni=
ce") && p[1] && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_NICE);
diff =
--git a/src/openvpn/options=2Eh b/src/openvpn/options=2Eh
index 0112c5f=2E=
=2E0306a6c 100644
--- a/src/openvpn/options=2Eh
+++ b/src/openvpn/options=
=2Eh
@@ -341,6 +341,8 @@
 
     bool mtu_test;
 
+    bool server_probe; /*=
 client: probe remotes (--server-probe) and connect best-first */
+
     bo=
ol mlock;
 
     int keepalive_ping; /* a proxy for ping/ping-restart */
di=
ff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec
index f7d8f12=2E=
=2Ef17e26c 100644
--- a/src/openvpn/probe=2Ec
+++ b/src/openvpn/probe=2Ec
@=
@ -29,6 +29,8 @@
 #include "probe=2Eh"
 #include "control_msg=2Eh"
 #includ=
e "integer=2Eh"
+#include "ssl_pkt=2Eh"
+#include "session_id=2Eh"
 
 bool
=
 probe_request_write(struct buffer *buf, const struct probe_request *r)
@@ =
-155,6 +157,14 @@
 }
 
 bool
+probe_reply_from_packet(struct buffer *packet=
, struct probe_reply *reply)
+{
+    /* [opcode | key_id] [server session i=
d] [TLVs] */
+    return BLEN(packet) >=3D 1 + (int)SID_SIZE && (*BPTR(pack=
et) >> P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2
+           && buf_advance(packe=
t, 1 + SID_SIZE) && probe_reply_find(packet, reply);
+}
+
+bool
 probe_time=
stamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t window_secs)
 {
 =
    /* both clocks are unsigned and either may be ahead, so subtract the
di=
ff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
index aa3f434=2E=
=2E2806762 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@=
@ -167,6 +167,17 @@
 bool probe_reply_find(struct buffer *payload, struct p=
robe_reply *reply);
 
 /**
+ * Read the probe reply from a received datagra=
m: a P_CONTROL_V2 packet holding
+ * one=2E Which probe it answers, by requ=
est_id and source address, is for the
+ * caller to check=2E
+ *
+ * @param=
 packet   the datagram; consumed as it is read
+ * @param reply    filled w=
ith the probe reply on success
+ * @return true if the datagram is a well-f=
ormed probe reply
+ */
+bool probe_reply_from_packet(struct buffer *packet,=
 struct probe_reply *reply);
+
+/**
  * Is the timestamp of a probe request=
 close enough to our own clock?
  *
  * This is how a server bounds the age=
 of the requests it answers, and with it
diff --git a/src/openvpn/probe_cli=
ent=2Ec b/src/openvpn/probe_client=2Ec
new file mode 100644
index 0000000=
=2E=2E39f8b81
--- /dev/null
+++ b/src/openvpn/probe_client=2Ec
@@ -0,0 +1,5=
64 @@
+/*
+ *  OpenVPN -- An application to securely tunnel IP networks
+ *=
             over a single TCP/UDP port, with support for SSL/TLS-based
+ *=
             session authentication and key exchange,
+ *             packe=
t encryption, packet authentication, and
+ *             packet compression=
=2E
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sales@openvpn=2Enet>
+ *
=
+ *  This program is free software; you can redistribute it and/or modify
+=
 *  it under the terms of the GNU General Public License version 2
+ *  as =
published by the Free Software Foundation=2E
+ *
+ *  This program is distr=
ibuted in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; w=
ithout even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A P=
ARTICULAR PURPOSE=2E  See the
+ *  GNU General Public License for more deta=
ils=2E
+ *
+ *  You should have received a copy of the GNU General Public L=
icense along
+ *  with this program; if not, see <https://www=2Egnu=2Eorg/l=
icenses/>=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#include "config=2Eh"
+#endif
+
=
+#include "syshead=2Eh"
+
+#ifdef _WIN32
+#include <mmsystem=2Eh> /* timeBe=
ginPeriod() */
+#endif
+
+#include "probe_client=2Eh"
+#include "openvpn=2E=
h"
+#include "probe=2Eh"
+#include "ssl_pkt=2Eh"
+#include "session_id=2Eh"=

+#include "socket=2Eh"
+#include "socket_util=2Eh"
+#include "resolve=2Eh"=

+#include "otime=2Eh"
+#include "fdmisc=2Eh"
+#include "crypto=2Eh"
+#incl=
ude "error=2Eh"
+
+#include "memdbg=2Eh"
+
+/* Ceiling on the whole probe p=
hase, however the cut-off below falls=2E */
+#define PROBE_WINDOW_MS 1000
+=

+/* Gap between two consecutive probe transmissions=2E Probes go out sprea=
d rather
+ * than back to back, so a long remote list does not arrive at th=
e first hop as
+ * one burst=2E The gap is not idle: replies are collected =
during it=2E */
+#define PROBE_SPACING_MS 5
+
+/* How long we keep listenin=
g after whichever came last, the final probe sent or
+ * the first reply re=
ceived=2E The first reply tells us that servers are
+ * answering, so the r=
est get that long to be comparable; with none we stop soon
+ * after the la=
st send instead of waiting out the window=2E */
+#define PROBE_CUTOFF_MS 50=

+
+/* Most probes sent in one wave=2E Remotes beyond it are not probed and=
 keep
+ * their configured order behind the ones that answered=2E */
+#defi=
ne PROBE_WAVE_MAX 32
+
+/* One probe socket per address family in use=2E */=

+#define PROBE_AF_V4    0
+#define PROBE_AF_V6    1
+#define PROBE_AF_COUN=
T 2
+
+/* [opcode | key_id] [client session id] [probe request TLV] */
+#de=
fine PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUE=
ST_LEN)
+
+/* Where the client probes one connection entry=2E */
+struct pr=
obe_target
+{
+    struct openvpn_sockaddr dest;
+    socklen_t destlen;   =
/* 0: not resolved, not probed */
+    bool sent;           /* probed, by i=
ts own probe or one to the same address */
+    uint64_t request_id; /* of =
that probe; random, so a reply cannot be forged
+                          =
* without having seen the probe */
+};
+
+struct probe_run
+{
+    socket_d=
escriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailab=
le */
+    struct session_id client_sid;
+    struct probe_request req;
+  =
  uint8_t packet[PROBE_PACKET_LEN];
+    struct timeval last_send;         =
 /* when the most recent probe went out */
+    struct timeval first_reply;=
        /* arrival of the first reply */
+    bool got_reply;              =
      /* first_reply is set */
+    struct timeval window_end;         /* c=
eiling for the whole run */
+#ifdef TARGET_ANDROID
+    bool fd_protected[P=
ROBE_AF_COUNT]; /* VPNService protect(), once per socket */
+#endif
+};
+
+=
/* Windows schedules on a ~15=2E6 ms tick by default, so a wait of 5 or 50 =
ms
+ * returns after ~15=2E6 ms and both the spacing and the cut-off would =
be fiction=2E
+ * Ask for 1 ms for the probe run and give it back afterward=
s: the resolution
+ * costs power while it is raised, and a run is over in =
well under a second=2E
+ * Elsewhere select() already waits in microseconds=
=2E Returns whether the
+ * resolution was raised, for probe_timer_resoluti=
on_end()=2E */
+static bool
+probe_timer_resolution_begin(void)
+{
+#ifdef =
_WIN32
+    return timeBeginPeriod(1) =3D=3D TIMERR_NOERROR;
+#else
+    re=
turn false;
+#endif
+}
+
+static void
+probe_timer_resolution_end(bool rais=
ed)
+{
+#ifdef _WIN32
+    if (raised)
+    {
+        timeEndPeriod(1);
+ =
   }
+#else
+    (void)raised;
+#endif
+}
+
+/* dest =3D base + ms */
+stat=
ic void
+probe_tv_add_ms(struct timeval *dest, const struct timeval *base, =
long ms)
+{
+    dest->tv_sec =3D base->tv_sec + ms / 1000;
+    dest->tv_u=
sec =3D base->tv_usec + (ms % 1000) * 1000;
+    if (dest->tv_usec >=3D 100=
0000)
+    {
+        dest->tv_sec +=3D 1;
+        dest->tv_usec -=3D 1000=
000;
+    }
+}
+
+/* Is a strictly before b? */
+static bool
+probe_tv_befo=
re(const struct timeval *a, const struct timeval *b)
+{
+    return (a->tv_=
sec !=3D b->tv_sec) ? (a->tv_sec < b->tv_sec) : (a->tv_usec < b->tv_usec);
=
+}
+
+/* af is an int so callers can pass addrinfo::ai_family without a nar=
rowing
+ * conversion=2E */
+static int
+probe_af_index(int af)
+{
+    ret=
urn (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;
+}
+
+/* Can this ent=
ry be probed? Only a direct UDP remote can answer=2E CE_DISABLED
+ * entrie=
s are skipped by next_connection_entry(), so probing them would rank a
+ * =
remote we are never going to use=2E */
+static bool
+probe_eligible(const s=
truct connection_entry *ce)
+{
+    return ce->remote && proto_is_udp(ce->p=
roto) && !ce->socks_proxy_server
+           && !(ce->flags & CE_DISABLED);=

+}
+
+/* Send t its probe, under a fresh random request_id=2E The packet i=
s the
+ * plaintext
+ *   [opcode | key_id=3D0] [client session id] [probe =
request TLV]
+ * that tls_wrap_control_v2_standalone() builds on the server=
, minus the
+ * control-channel wrapping, which is a follow-up=2E */
+stati=
c bool
+probe_send(struct probe_run *run, struct probe_target *t)
+{
+    c=
onst int af =3D probe_af_index(t->dest=2Eaddr=2Esa=2Esa_family);
+    const=
 socket_descriptor_t sd =3D run->sd[af];
+    if (sd =3D=3D SOCKET_UNDEFINE=
D)
+    {
+        return false; /* family not probed, see probe_sockets_op=
en() */
+    }
+#ifdef TARGET_ANDROID
+    /* Keep the probe out of an acti=
ve tunnel, as the connection socket is=2E
+     * protect_fd_nonlocal() dec=
lines a local peer, so only a non-local one
+     * actually protects the s=
ocket and may latch the flag=2E */
+    if (!run->fd_protected[af] && !addr=
_local(&t->dest=2Eaddr=2Esa))
+    {
+        protect_fd_nonlocal(sd, &t->d=
est=2Eaddr=2Esa);
+        run->fd_protected[af] =3D true;
+    }
+#endif
+=

+    struct buffer probe;
+    buf_set_write(&probe, run->packet, sizeof(r=
un->packet));
+    if (!rand_bytes((uint8_t *)&t->request_id, sizeof(t->req=
uest_id)))
+    {
+        msg(D_LOW, "server-probe: no randomness availabl=
e for a probe");
+        return false;
+    }
+    run->req=2Erequest_id =
=3D t->request_id;
+    /* the packet is fixed-size, so its length is the c=
onstant PROBE_PACKET_LEN */
+    if (!buf_write_u8(&probe, (uint8_t)(P_CONT=
ROL_V2 << P_OPCODE_SHIFT))
+        || !session_id_write(&run->client_sid, =
&probe) || !probe_request_write(&probe, &run->req)
+        || BLEN(&probe)=
 !=3D (int)PROBE_PACKET_LEN
+        || sendto(sd, (const char *)BPTR(&prob=
e), PROBE_PACKET_LEN, 0,
+                  (const struct sockaddr *)&t->de=
st, t->destlen)
+               < 0)
+    {
+        msg(D_LOW, "server-pro=
be: probe send failed");
+        return false;
+    }
+    openvpn_gettime=
ofday(&run->last_send, NULL);
+    return true;
+}
+
+/* Open a probe socke=
t for each address family in use, with the socket options
+ * of the connec=
tion socket=2E Returns the number of sockets opened=2E */
+static int
+prob=
e_sockets_open(struct probe_run *run, const bool need[PROBE_AF_COUNT], cons=
t struct options *o)
+{
+    static const int families[PROBE_AF_COUNT] =3D =
{ AF_INET, AF_INET6 };
+    const struct socket_buffer_size sbs =3D { =2Erc=
vbuf =3D o->rcvbuf, =2Esndbuf =3D o->sndbuf };
+    int opened =3D 0;
+
+  =
  for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    {
+        if (!need[i])
=
+        {
+            continue;
+        }
+        run->sd[i] =3D create=
_socket_udp_configured((sa_family_t)families[i], o->sockflags, &sbs,
+     =
                                             o->mark, o->bind_dev, NULL, fa=
lse, true);
+        if (run->sd[i] =3D=3D SOCKET_UNDEFINED)
+        {
+  =
          msg(D_LOW, "server-probe: no usable %s socket, not probing %s rem=
otes",
+                addr_family_name(families[i]), addr_family_name(fam=
ilies[i]));
+            continue;
+        }
+        opened++;
+    }
+  =
  return opened;
+}
+
+static void
+probe_sockets_close(struct probe_run *r=
un)
+{
+    for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    {
+        if (=
run->sd[i] !=3D SOCKET_UNDEFINED)
+        {
+            openvpn_close_soc=
ket(run->sd[i]);
+            run->sd[i] =3D SOCKET_UNDEFINED;
+        }
+=
    }
+}
+
+/* Record a received datagram if it answers one of our probes f=
rom the address
+ * that probe went to=2E Several entries can resolve to th=
at address; each takes
+ * the reply=2E Returns how many entries it answere=
d=2E */
+static int
+probe_handle_reply(struct probe_run *run, const uint8_=
t *data, int len,
+                   const struct openvpn_sockaddr *from, =
const struct probe_target *targets,
+                   struct probe_result=
 *results, int n)
+{
+    struct buffer buf;
+    buf_set_read(&buf, data, =
(size_t)len);
+    struct probe_reply reply;
+    if (!probe_reply_from_pac=
ket(&buf, &reply))
+    {
+        return 0;
+    }
+
+    /* Entries shari=
ng a probe carry its request_id, so they all match=2E */
+    int answered =
=3D 0;
+    for (int j =3D 0; j < n; j++)
+    {
+        if (targets[j]=2E=
sent && !results[j]=2Eresponded && targets[j]=2Erequest_id =3D=3D reply=2Er=
equest_id
+            && addr_port_match(from, &targets[j]=2Edest))
+     =
   {
+            results[j]=2Eresponded =3D true;
+            results[j]=
=2Ereply =3D reply;
+            answered++;
+        }
+    }
+    if (ans=
wered && !run->got_reply)
+    {
+        openvpn_gettimeofday(&run->first_=
reply, NULL);
+        run->got_reply =3D true;
+    }
+    return answered=
;
+}
+
+/* Receive replies until deadline, counting down *pending, the entr=
ies still
+ * waiting for an answer=2E With stop_when_done, also return onc=
e it reaches 0=2E */
+static void
+probe_receive_until(struct probe_run *ru=
n, const struct timeval *deadline,
+                    const struct probe_=
target *targets, struct probe_result *results, int n,
+                    =
int *pending, bool stop_when_done)
+{
+    while (!stop_when_done || *pendi=
ng > 0)
+    {
+        struct timeval tnow, timeout;
+        openvpn_gett=
imeofday(&tnow, NULL);
+        if (!probe_tv_before(&tnow, deadline))
+   =
     {
+            return;
+        }
+        tv_delta(&timeout, &tnow, d=
eadline);
+
+        fd_set readfds;
+        FD_ZERO(&readfds);
+        s=
ocket_descriptor_t maxsd =3D 0;
+        for (int i =3D 0; i < PROBE_AF_COU=
NT; i++)
+        {
+            if (run->sd[i] !=3D SOCKET_UNDEFINED)
+   =
         {
+                openvpn_fd_set(run->sd[i], &readfds);
+        =
        if (run->sd[i] > maxsd)
+                {
+                    max=
sd =3D run->sd[i];
+                }
+            }
+        }
+        if=
 (openvpn_select(maxsd + 1, &readfds, NULL, NULL, &timeout) <=3D 0)
+      =
  {
+            return; /* deadline reached, or error */
+        }
+
+   =
     for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+        {
+            if =
(run->sd[i] =3D=3D SOCKET_UNDEFINED || !FD_ISSET(run->sd[i], &readfds))
+  =
          {
+                continue;
+            }
+            /* A rep=
ly may carry TLVs we do not know yet and must skip, so take
+             *=
 up to a control channel packet=2E One byte more tells a longer,
+         =
    * truncated datagram apart, which we cannot read and drop=2E */
+      =
      uint8_t data[TLS_CHANNEL_BUF_SIZE + 1];
+            struct openvpn_s=
ockaddr from;
+            socklen_t fromlen =3D sizeof(from);
+           =
 int len =3D (int)recvfrom(run->sd[i], (char *)data, (int)sizeof(data), 0,
=
+                                    (struct sockaddr *)&from, &fromlen);
+=
            if (len > 0 && len <=3D TLS_CHANNEL_BUF_SIZE)
+            {
+ =
               *pending -=3D probe_handle_reply(run, data, len, &from, targ=
ets, results, n);
+            }
+        }
+    }
+}
+
+/* Send one wave o=
f probes PROBE_SPACING_MS apart, collecting replies in the
+ * gaps, then l=
isten until PROBE_CUTOFF_MS after whichever came last, the final
+ * probe =
sent or the first reply received, never past the window=2E */
+static void
=
+probe_wave(struct probe_run *run, struct probe_target *targets, struct pro=
be_result *results, int n,
+           const struct signal_info *sig)
+{
+ =
   int probes =3D 0;
+    int pending =3D 0;
+    for (int i =3D 0; i < n &=
& !sig->signal_received; i++)
+    {
+        if (targets[i]=2Edestlen =3D=
=3D 0)
+        {
+            continue;
+        }
+        /* An address =
several entries resolve to is probed once; the others
+         * share its=
 probe and its reply, which may already be in=2E */
+        int owner =3D =
-1;
+        for (int j =3D 0; j < i && owner < 0; j++)
+        {
+       =
     owner =3D (targets[j]=2Esent && addr_port_match(&targets[j]=2Edest, &t=
argets[i]=2Edest)) ? j : -1;
+        }
+        if (owner >=3D 0)
+       =
 {
+            targets[i]=2Esent =3D true;
+            targets[i]=2Ereque=
st_id =3D targets[owner]=2Erequest_id;
+            results[i]=2Eresponded =
=3D results[owner]=2Eresponded;
+            results[i]=2Ereply =3D results=
[owner]=2Ereply;
+            pending +=3D results[i]=2Eresponded ? 0 : 1;
=
+            continue;
+        }
+        if (probes =3D=3D PROBE_WAVE_MAX=
 || !probe_send(run, &targets[i]))
+        {
+            continue;
+     =
   }
+        probes++;
+        targets[i]=2Esent =3D true;
+        pendi=
ng++;
+
+        struct timeval gap_end;
+        probe_tv_add_ms(&gap_end,=
 &run->last_send, PROBE_SPACING_MS);
+        if (probe_tv_before(&run->win=
dow_end, &gap_end))
+        {
+            gap_end =3D run->window_end;
+ =
       }
+        probe_receive_until(run, &gap_end, targets, results, n, &=
pending, false);
+    }
+
+    /* The first reply moves the cut-off out whi=
le we are listening, so it is
+     * recomputed after every return=2E */
+=
    while (pending > 0 && !sig->signal_received)
+    {
+        const stru=
ct timeval *anchor =3D &run->last_send;
+        if (run->got_reply && prob=
e_tv_before(anchor, &run->first_reply))
+        {
+            anchor =3D =
&run->first_reply;
+        }
+        struct timeval deadline, tnow;
+    =
    probe_tv_add_ms(&deadline, anchor, PROBE_CUTOFF_MS);
+        if (probe=
_tv_before(&run->window_end, &deadline))
+        {
+            deadline =
=3D run->window_end;
+        }
+        openvpn_gettimeofday(&tnow, NULL);=

+        if (!probe_tv_before(&tnow, &deadline))
+        {
+            b=
reak;
+        }
+        probe_receive_until(run, &deadline, targets, resu=
lts, n, &pending, true);
+    }
+}
+
+/* Permute the connection list so ent=
ries appear in ranked order=2E */
+static void
+probe_apply_order(struct co=
nnection_list *l, const struct probe_result *ranked,
+                  str=
uct gc_arena *gc)
+{
+    struct connection_entry **reordered =3D gc_malloc=
(sizeof(*reordered) * (size_t)l->len, false, gc);
+    for (int i =3D 0; i =
< l->len; i++)
+    {
+        reordered[i] =3D l->array[ranked[i]=2Eindex]=
;
+    }
+    memcpy(l->array, reordered, sizeof(*l->array) * (size_t)l->le=
n);
+}
+
+void
+client_probe_and_order_remotes(struct context *c)
+{
+    /=
* Probe only once, before the first connection attempt=2E */
+    if (!c->o=
ptions=2Eserver_probe || !c->first_time)
+    {
+        return;
+    }
+
+=
    struct connection_list *l =3D c->options=2Econnection_list;
+    if (!l=
 || l->len <=3D 1)
+    {
+        return; /* nothing to choose between */
=
+    }
+
+    /* The probe sockets are not bound to a local address yet, so=
 a remote whose
+     * connection socket is would be probed from a differe=
nt source=2E */
+    for (int i =3D 0; i < l->len; i++)
+    {
+        con=
st struct connection_entry *ce =3D l->array[i];
+        if (probe_eligible=
(ce) && ce->bind_local)
+        {
+            msg(M_INFO, "server-probe: =
%s:%s binds a local address (--local, --lport, --bind,"
+                  =
      " or no --client/--nobind); not probing, using configured order",
+  =
              ce->remote, ce->remote_port);
+            return;
+        }=

+    }
+
+    struct gc_arena gc =3D gc_new();
+    struct probe_run run =
=3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };
+    struct probe=
_target *targets =3D gc_malloc(sizeof(*targets) * (size_t)l->len, true, &gc=
);
+    struct probe_result *results =3D gc_malloc(sizeof(*results) * (size=
_t)l->len, true, &gc);
+
+    /* Resolve every remote first, so only the ad=
dress families in use get a
+     * probe socket=2E ce->af honours a udp4/u=
dp6 remote, as the connection does=2E */
+    bool need_af[PROBE_AF_COUNT] =
=3D { false, false };
+    for (int i =3D 0; i < l->len; i++)
+    {
+     =
   results[i]=2Eindex =3D i;
+
+        const struct connection_entry *ce =
=3D l->array[i];
+        if (!probe_eligible(ce) || c->sig->signal_receive=
d)
+        {
+            continue;
+        }
+        struct addrinfo *a=
i =3D NULL;
+        int status =3D openvpn_getaddrinfo(GETADDR_RESOLVE | G=
ETADDR_TRY_ONCE | GETADDR_DATAGRAM,
+                                      =
   ce->remote, ce->remote_port, 0, c->sig, ce->af, &ai);
+        if (statu=
s !=3D 0 || !ai)
+        {
+            msg(D_LOW, "server-probe: %s:%s: c=
ould not resolve", ce->remote, ce->remote_port);
+            continue;
+  =
      }
+        /* the first address, as getaddrinfo() ordered them */
+  =
      memcpy(&targets[i]=2Edest, ai->ai_addr, ai->ai_addrlen);
+        tar=
gets[i]=2Edestlen =3D (socklen_t)ai->ai_addrlen;
+        need_af[probe_af_=
index(ai->ai_family)] =3D true;
+        freeaddrinfo(ai);
+    }
+
+    /*=
 All probes carry the same session id and timestamp, taken after
+     * re=
solution so a slow resolver cannot make it stale; only the request_id
+    =
 * differs=2E We never continue a handshake from a reply, so ask for a prob=
e
+     * only: the server then answers connect_lifetime 0, and it does not=
 mean
+     * the connection is refused=2E */
+    update_time();
+    sess=
ion_id_random(&run=2Eclient_sid);
+    run=2Ereq =3D (struct probe_request)=
{ =2Etimestamp =3D (uint64_t)now,
+                                      =
=2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY };
+
+    if (c->sig->signal_rec=
eived || probe_sockets_open(&run, need_af, &c->options) =3D=3D 0)
+    {
+ =
       msg(D_LOW, "server-probe: nothing to probe; using configured order")=
;
+        gc_free(&gc);
+        return;
+    }
+
+    struct timeval star=
t;
+    openvpn_gettimeofday(&start, NULL);
+    probe_tv_add_ms(&run=2Ewin=
dow_end, &start, PROBE_WINDOW_MS);
+
+    const bool timer_raised =3D probe=
_timer_resolution_begin();
+    probe_wave(&run, targets, results, l->len, =
c->sig);
+    probe_timer_resolution_end(timer_raised);
+    probe_sockets_=
close(&run);
+    if (c->sig->signal_received)
+    {
+        gc_free(&gc)=
;
+        return;
+    }
+
+    /* Log each remote's outcome while results=
[i] still maps to array[i]=2E */
+    int probed =3D 0, responded =3D 0, un=
probed =3D 0;
+    for (int i =3D 0; i < l->len; i++)
+    {
+        const=
 struct connection_entry *ce =3D l->array[i];
+        if (results[i]=2Eres=
ponded)
+        {
+            responded++;
+            msg(D_LOW, "serve=
r-probe: %s:%s answered (priority %d, weight %d)", ce->remote,
+           =
     ce->remote_port, results[i]=2Ereply=2Epriority, results[i]=2Ereply=2Ew=
eight);
+        }
+        else if (targets[i]=2Esent)
+        {
+       =
     msg(D_LOW, "server-probe: %s:%s did not answer", ce->remote, ce->remot=
e_port);
+        }
+        probed +=3D targets[i]=2Esent ? 1 : 0;
+      =
  unprobed +=3D (targets[i]=2Edestlen && !targets[i]=2Esent) ? 1 : 0;
+    =
}
+    if (unprobed)
+    {
+        msg(D_LOW, "server-probe: %d remote(s)=
 not probed (at most %d probes)", unprobed,
+            PROBE_WAVE_MAX);
+=
    }
+
+    /* Rank best-first and reorder the connection list accordingly=
=2E Without a
+     * round-trip time every responder is a candidate, so th=
e margin is moot=2E */
+    probe_rank_results(results, l->len, -1, get_ran=
dom);
+    probe_apply_order(l, results, &gc);
+
+    msg(M_INFO, "server-p=
robe: %d of %d probed remote(s) answered; connecting best-first",
+        =
responded, probed);
+    for (int i =3D 0; i < l->len; i++)
+    {
+       =
 msg(D_LOW, "server-probe:   %d=2E %s:%s", i + 1, l->array[i]->remote,
+   =
         l->array[i]->remote_port);
+    }
+
+    gc_free(&gc);
+}
diff --g=
it a/src/openvpn/probe_client=2Eh b/src/openvpn/probe_client=2Eh
new file m=
ode 100644
index 0000000=2E=2E293dae1
--- /dev/null
+++ b/src/openvpn/probe=
_client=2Eh
@@ -0,0 +1,44 @@
+/*
+ *  OpenVPN -- An application to securely=
 tunnel IP networks
+ *             over a single TCP/UDP port, with suppor=
t for SSL/TLS-based
+ *             session authentication and key exchange=
,
+ *             packet encryption, packet authentication, and
+ *        =
     packet compression=2E
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sa=
les@openvpn=2Enet>
+ *
+ *  This program is free software; you can redistri=
bute it and/or modify
+ *  it under the terms of the GNU General Public Lic=
ense version 2
+ *  as published by the Free Software Foundation=2E
+ *
+ *=
  This program is distributed in the hope that it will be useful,
+ *  but =
WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABI=
LITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Publi=
c License for more details=2E
+ *
+ *  You should have received a copy of t=
he GNU General Public License along
+ *  with this program; if not, see <ht=
tps://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+/**
+ * @file
+ * Client-side s=
erver-probe phase: before connecting, optionally probe the
+ * configured r=
emotes with a P_CONTROL_V2 probe request and order them
+ * best-first, so =
the connection loop tries the most suitable server first=2E
+ */
+
+#ifndef=
 PROBE_CLIENT_H
+#define PROBE_CLIENT_H
+
+struct context;
+
+/**
+ * Probe=
 all configured remotes and reorder the connection list best-first=2E
+ *
+=
 * Does nothing unless --server-probe is enabled=2E On any failure (or if n=
o
+ * server answers), the configured remote order is left unchanged and th=
e
+ * normal connection sequence proceeds=2E
+ */
+void client_probe_and_or=
der_remotes(struct context *c);
+
+#endif /* PROBE_CLIENT_H */
diff --git a=
/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index 27b4236=2E=2Ee9f129f=
 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -374,7=
 +374,7 @@
 }
 
 #ifdef TARGET_ANDROID
-static void
+void
 protect_fd_nonlo=
cal(int fd, const struct sockaddr *addr)
 {
     if (!management)
diff --gi=
t a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh
index cc9519b=2E=2E75f8=
191 100644
--- a/src/openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -37=
3,6 +373,12 @@
 void sd_close(socket_descriptor_t *sd);
 #endif
 
+#ifdef T=
ARGET_ANDROID
+/* Hand fd to the VPNService API to keep it out of the tunne=
l; a no-op for a
+ * local addr=2E */
+void protect_fd_nonlocal(int fd, con=
st struct sockaddr *addr);
+#endif
+
 void bad_address_length(int actual, i=
nt expected);
 
 /* IPV4_INVALID_ADDR: returned by link_socket_current_remo=
te()
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/=
openvpn/test_pkt=2Ec
index 2d95065=2E=2E8b5bc22 100644
--- a/tests/unit_tes=
ts/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=2Ec
@@ -987=
,6 +987,8 @@
         cmocka_unit_test(test_probe_reply_find_rejects_unknow=
n_mandatory),
         cmocka_unit_test(test_probe_reply_find_missing),
   =
      cmocka_unit_test(test_probe_reply_find_request_tlv),
+        cmocka_=
unit_test(test_probe_reply_from_packet),
+        cmocka_unit_test(test_pro=
be_reply_from_packet_rejects),
         cmocka_unit_test(test_rank_responde=
r_before_nonresponder),
         cmocka_unit_test(test_rank_by_priority),
 =
        cmocka_unit_test(test_rank_candidate_band),
diff --git a/tests/unit=
_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec
ind=
ex 594132a=2E=2E104f72f7 100644
--- a/tests/unit_tests/openvpn/test_probe=
=2Ec
+++ b/tests/unit_tests/openvpn/test_probe=2Ec
@@ -33,6 +33,8 @@
 
 #in=
clude "control_msg=2Eh"
 #include "probe=2Eh"
+#include "ssl_pkt=2Eh"
+#inc=
lude "session_id=2Eh"
 #include "test_common=2Eh"
 #include "test_probe=2Eh=
"
 
@@ -682,6 +684,51 @@
     gc_free(&gc);
 }
 
+/* A reply packet as a se=
rver sends it: [opcode | key_id] [session id] [reply TLV]=2E */
+static str=
uct buffer
+reply_packet(uint8_t opcode, uint64_t request_id, struct gc_are=
na *gc)
+{
+    struct buffer buf =3D alloc_buf_gc(128, gc);
+    const str=
uct session_id sid =3D { { 1, 2, 3, 4, 5, 6, 7, 8 } };
+    const struct pr=
obe_reply reply =3D { =2Erequest_id =3D request_id, =2Epriority =3D 3 };
+ =
   assert_true(buf_write_u8(&buf, (uint8_t)(opcode << P_OPCODE_SHIFT)));
+ =
   assert_true(session_id_write(&sid, &buf));
+    assert_true(probe_reply_=
write(&buf, &reply));
+    return buf;
+}
+
+/* A reply packet is read with=
 its request_id and values=2E */
+void
+test_probe_reply_from_packet(void *=
*state)
+{
+    struct gc_arena gc =3D gc_new();
+    struct probe_reply ou=
t =3D { 0 };
+
+    struct buffer buf =3D reply_packet(P_CONTROL_V2, 1003, =
&gc);
+    assert_true(probe_reply_from_packet(&buf, &out));
+    assert_tr=
ue(out=2Erequest_id =3D=3D 1003);
+    assert_int_equal(out=2Epriority, 3);=

+
+    gc_free(&gc);
+}
+
+/* Another opcode, or a packet too short for a =
session id, is no probe reply=2E */
+void
+test_probe_reply_from_packet_rej=
ects(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+    struct pro=
be_reply out =3D { 0 };
+
+    struct buffer buf =3D reply_packet(P_CONTROL=
_V1, 1000, &gc);
+    assert_false(probe_reply_from_packet(&buf, &out));
+
=
+    buf =3D reply_packet(P_CONTROL_V2, 1000, &gc);
+    buf=2Elen =3D (int=
)SID_SIZE; /* opcode and all but one session id byte */
+    assert_false(p=
robe_reply_from_packet(&buf, &out));
+
+    gc_free(&gc);
+}
+
 /* Determin=
istic RNG stubs for the weighted-selection ordering=2E rank_rng_zero
  * ma=
kes the weighted draw always pick the first remaining candidate, preserving=

  * order; rank_rng_fixed returns a value we set to land in a chosen weigh=
t slice=2E */
diff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/tests/=
unit_tests/openvpn/test_probe=2Eh
index 8859ede=2E=2E730b7b9 100644
--- a/t=
ests/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit_tests/openvpn/test_=
probe=2Eh
@@ -77,6 +77,8 @@
 void test_probe_reply_find_missing(void **stat=
e);
 
 void test_probe_reply_find_request_tlv(void **state);
+void test_pro=
be_reply_from_packet(void **state);
+void test_probe_reply_from_packet_reje=
cts(void **state);
 
 void test_rank_responder_before_nonresponder(void **s=
tate);
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/174=
7?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatc=
hset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5a7e9=
e13b9f9548b7ff717daae2b4a9cde3c06f2
Gerrit-Change-Number: 1747
Gerrit-Patch=
Set: 36
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf=
@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Ger=
rit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atte=
ntion: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lst=
ipakov@gmail=2Ecom>
Gerrit-Attention: Steffan Karger <steffan@karger=2Eme>
=
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--FDnJDCtl9vg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici, Steffan Karger=
=2E </p>
<p>Lev Stipakov <strong>uploaded patch set #36</strong> to this ch=
ange=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?us=
p=3Demail">View Change</a></p><pre class=3D"blocks" style=3D"font-family: m=
onospace,monospace; white-space: pre-wrap;">probe: Add --server-probe to or=
der client remotes by probe<br><br>With --server-probe, before connecting a=
 client sends a probe request to<br>its UDP remotes, collects the probe rep=
lies, and reorders the connection<br>list so the best-responding server is =
tried first=2E The option is off by<br>default=2E<br><br>The probe phase is=
 self-contained in probe_client=2Ec behind a single call<br>from init=2Ec (=
before next_connection_entry())=2E Each remote is probed at<br>its first re=
solved address, from one UDP socket per address family in<br>use with the s=
ocket options of the connection socket (--bind-dev,<br>--mark, buffer sizes=
)=2E An address several entries resolve to is probed<br>once and its reply =
credited to each of them=2E<br><br>A reply is accepted only from the addres=
s its probe went to, and only<br>if it echoes that probe&#39;s request_id=
=2E Each probe gets a fresh random<br>request_id, so a spoofed reply cannot=
 guess one, not even after seeing<br>another probe=2E probe_reply_from_pack=
et() reads the reply in probe=2Ec,<br>where it is unit tested; replies may =
be up to a control channel packet<br>long, so that TLVs added later can be =
skipped=2E<br><br>The client never continues a handshake from a reply, so t=
he probes set<br>probe_only and the server answers connect_lifetime 0=2E<br=
><br>One wave carries at most 32 probes, 5 ms apart, and replies are<br>col=
lected in the gaps=2E We stop listening 50 ms after whichever came<br>last,=
 the final probe sent or the first reply received: a first reply<br>says th=
e servers are answering, so the rest get that long to be<br>comparable, whi=
le with no reply at all we give up soon after the last<br>send=2E One secon=
d caps the probing; resolving the remotes before it is<br>not counted=2E<br=
><br>Both intervals are shorter than the ~15=2E6 ms tick Windows schedules =
on<br>by default, which would round every wait up to that tick: measured ov=
er<br>ten remotes, the phase took 406-454 ms instead of the 219 ms the<br>i=
ntervals describe=2E So the run asks for a 1 ms timer resolution and<br>giv=
es it back when it is done=2E<br><br>Left for follow-ups: binding the probe=
 sockets like a connection socket<br>that binds locally (until then probing=
 is skipped if any remote does),<br>round-trip time and the latency margin,=
 control-channel wrapping (the<br>probe only works against a server without=
 tls-auth/tls-crypt for now),<br>and the second wave and family retry for r=
emotes beyond the first wave=2E<br><br>Change-Id: I5a7e9e13b9f9548b7ff717da=
ae2b4a9cde3c06f2<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<b=
r>---<br>M CMakeLists=2Etxt<br>M doc/man-sections/client-options=2Erst<br>M=
 src/openvpn/Makefile=2Eam<br>M src/openvpn/init=2Ec<br>M src/openvpn/optio=
ns=2Ec<br>M src/openvpn/options=2Eh<br>M src/openvpn/probe=2Ec<br>M src/ope=
nvpn/probe=2Eh<br>A src/openvpn/probe_client=2Ec<br>A src/openvpn/probe_cli=
ent=2Eh<br>M src/openvpn/socket=2Ec<br>M src/openvpn/socket=2Eh<br>M tests/=
unit_tests/openvpn/test_pkt=2Ec<br>M tests/unit_tests/openvpn/test_probe=2E=
c<br>M tests/unit_tests/openvpn/test_probe=2Eh<br>15 files changed, 737 ins=
ertions(+), 2 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font=
-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/47/1747/36</pre><pre style=3D"f=
ont-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a=
/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><br><span>index d9a0369=2E=2Ec72=
ac6c 100644</span><br><span>--- a/CMakeLists=2Etxt</span><br><span>+++ b/CM=
akeLists=2Etxt</span><br><span>@@ -350,7 +350,8 @@</span><br><span>        =
 if (WIN32)</span><br><span>             target_link_libraries(${target} PU=
BLIC</span><br><span>                 ws2_32=2Elib crypt32=2Elib fwpuclnt=
=2Elib iphlpapi=2Elib</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib nc=
rypt=2Elib bcrypt=2Elib)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2El=
ib ncrypt=2Elib bcrypt=2Elib</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                winmm=2Elib)</span><br><span>         endif ()</sp=
an><br><span> </span><br><span>     endif ()</span><br><span>@@ -573,6 +574=
,8 @@</span><br><span>     src/openvpn/pool=2Eh</span><br><span>     src/op=
envpn/probe=2Ec</span><br><span>     src/openvpn/probe=2Eh</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    src/openvpn/probe_client=2Ec</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    src/openvpn/probe_c=
lient=2Eh</span><br><span>     src/openvpn/proto=2Ec</span><br><span>     s=
rc/openvpn/proto=2Eh</span><br><span>     src/openvpn/proxy=2Ec</span><br><=
span>diff --git a/doc/man-sections/client-options=2Erst b/doc/man-sections/=
client-options=2Erst</span><br><span>index 16309f9=2E=2Ecd14e81 100644</spa=
n><br><span>--- a/doc/man-sections/client-options=2Erst</span><br><span>+++=
 b/doc/man-sections/client-options=2Erst</span><br><span>@@ -601,6 +601,33 =
@@</span><br><span>   seconds for a response before trying the next server=
=2E The default value</span><br><span>   is :code:`120`=2E This timeout inc=
ludes proxy and TCP connect timeouts=2E</span><br><span> </span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+--server-probe</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  Before the first connection attempt, pr=
obe the configured UDP remotes</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+  out-of-band and reorder the connection list based on the repli=
es=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+  A small probe message is sent t=
o the first resolved address of each UDP</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+  remote, and each answering server replies with its a=
dvertised priority</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
 and weight=2E Servers that answered are tried before those that did not,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+  grouped by priority=
 (lowest first); within a priority group, servers are</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  picked by weighted-random selection, as=
 in DNS SRV records=2E All other</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+  remotes, including TCP ones and those behind a SOCKS proxy, =
follow in</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  their co=
nfigured order=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+  The probe is curren=
tly sent without control-channel wrapping, so it only</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  works against a server configured witho=
ut ``--tls-auth``,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
 ``--tls-crypt`` or ``--tls-crypt-v2``=2E Probing is skipped when a remote<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+  binds a local addr=
ess (``--local``, ``--lport``, ``--bind``, or by</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+  default without ``--client``, ``--pull`` or =
``--nobind``)=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+  At most 32 addresses=
 are probed; further remotes are not=2E The probes go</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  out 5 ms apart and replies are collecte=
d until 50 ms after whichever came</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+  last, the final probe sent or the first reply received, so=
 probing</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  usually d=
elays the first connection attempt by the time needed to</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  resolve each remote plus a few tens =
of milliseconds; the probing itself</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+  never takes more than one second=2E Probing runs once per=
 process; a reconnect or a SIGUSR1</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+  restart does not probe again=2E Ordering by probe replaces=
 any order that</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  ``=
--remote-random`` produced=2E</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span> --static-challenge args</span><br><span>   Enab=
le static challenge/response protocol</span><br><span> </span><br><span>dif=
f --git a/src/openvpn/Makefile=2Eam b/src/openvpn/Makefile=2Eam</span><br><=
span>index 4c8edea=2E=2E1477e11 100644</span><br><span>--- a/src/openvpn/Ma=
kefile=2Eam</span><br><span>+++ b/src/openvpn/Makefile=2Eam</span><br><span=
>@@ -122,6 +122,7 @@</span><br><span> 	plugin=2Ec plugin=2Eh \</span><br><s=
pan> 	pool=2Ec pool=2Eh \</span><br><span> 	probe=2Ec probe=2Eh \</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+	probe_client=2Ec probe_clien=
t=2Eh \</span><br><span> 	proto=2Ec proto=2Eh \</span><br><span> 	proxy=2Ec=
 proxy=2Eh \</span><br><span> 	ps=2Ec ps=2Eh \</span><br><span>diff --git a=
/src/openvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><span>index 49fcaf6=
=2E=2E18ca9a4 100644</span><br><span>--- a/src/openvpn/init=2Ec</span><br><=
span>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -47,6 +47,7 @@</span><br=
><span> #include &quot;ssl_ncp=2Eh&quot;</span><br><span> #include &quot;tl=
s_crypt=2Eh&quot;</span><br><span> #include &quot;forward=2Eh&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe_client=
=2Eh&quot;</span><br><span> #include &quot;auth_token=2Eh&quot;</span><br><=
span> #include &quot;mss=2Eh&quot;</span><br><span> #include &quot;mudp=2Eh=
&quot;</span><br><span>@@ -4392,6 +4393,14 @@</span><br><span>         }</s=
pan><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    /* Probe configured remotes and reorder them best-fi=
rst (--server-probe);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+     * no-op otherwise=2E Must run before next_connection_entry() picks a=
 remote=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cl=
ient_probe_and_order_remotes(c);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (IS_SIG(c))</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      goto sig;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> =
    /* Resets all values to the initial values from the config where needed=
 */</span><br><span>     pre_connect_restore(&amp;c-&gt;options, &amp;c-&gt=
;c2=2Egc);</span><br><span> </span><br><span>diff --git a/src/openvpn/optio=
ns=2Ec b/src/openvpn/options=2Ec</span><br><span>index f3abd59=2E=2Efd5a76f=
 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b=
/src/openvpn/options=2Ec</span><br><span>@@ -159,6 +159,8 @@</span><br><spa=
n>     &quot;                      udp6, tcp6-server, tcp6-client\n&quot;</=
span><br><span>     &quot;--proto-force p : only consider protocol p in lis=
t of connection profiles=2E\n&quot;</span><br><span>     &quot;            =
      p =3D udp or tcp\n&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    &quot;--server-probe  : For client, probe the UDP remotes be=
fore connecting and\n&quot;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    &quot;                  try them best-first=2E\n&quot;</span><b=
r><span>     &quot;--connect-retry n [m] : For client, number of seconds to=
 wait between\n&quot;</span><br><span>     &quot;                  connecti=
on retries (default=3D%d)=2E On repeated retries\n&quot;</span><br><span>  =
   &quot;                  the wait time is exponentially increased to a ma=
ximum of m\n&quot;</span><br><span>@@ -4935,6 +4937,11 @@</span><br><span> =
        VERIFY_PERMISSION(OPT_P_GENERAL);</span><br><span>         options-=
&gt;mtu_test =3D true;</span><br><span>     }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    else if (streq(p[0], &quot;server-probe&quot;=
) &amp;&amp; !p[1])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        VERIFY=
_PERMISSION(OPT_P_GENERAL);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        options-&gt;server_probe =3D true;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span>     else if (streq(p[=
0], &quot;nice&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span>   =
  {</span><br><span>         VERIFY_PERMISSION(OPT_P_NICE);</span><br><span=
>diff --git a/src/openvpn/options=2Eh b/src/openvpn/options=2Eh</span><br><=
span>index 0112c5f=2E=2E0306a6c 100644</span><br><span>--- a/src/openvpn/op=
tions=2Eh</span><br><span>+++ b/src/openvpn/options=2Eh</span><br><span>@@ =
-341,6 +341,8 @@</span><br><span> </span><br><span>     bool mtu_test;</spa=
n><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bo=
ol server_probe; /* client: probe remotes (--server-probe) and connect best=
-first */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span>     bool mlock;</span><br><span> </span><br><span>     int keepaliv=
e_ping; /* a proxy for ping/ping-restart */</span><br><span>diff --git a/sr=
c/openvpn/probe=2Ec b/src/openvpn/probe=2Ec</span><br><span>index f7d8f12=
=2E=2Ef17e26c 100644</span><br><span>--- a/src/openvpn/probe=2Ec</span><br>=
<span>+++ b/src/openvpn/probe=2Ec</span><br><span>@@ -29,6 +29,8 @@</span><=
br><span> #include &quot;probe=2Eh&quot;</span><br><span> #include &quot;co=
ntrol_msg=2Eh&quot;</span><br><span> #include &quot;integer=2Eh&quot;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;ssl_pkt=2E=
h&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &qu=
ot;session_id=2Eh&quot;</span><br><span> </span><br><span> bool</span><br><=
span> probe_request_write(struct buffer *buf, const struct probe_request *r=
)</span><br><span>@@ -155,6 +157,14 @@</span><br><span> }</span><br><span> =
</span><br><span> bool</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+probe_reply_from_packet(struct buffer *packet, struct probe_reply *reply=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    /* [opcode | key_id] [server ses=
sion id] [TLVs] */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   return BLEN(packet) &gt;=3D 1 + (int)SID_SIZE &amp;&amp; (*BPTR(packet) =
&gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+           &amp;&amp; buf_advance(packet, 1 + SID_=
SIZE) &amp;&amp; probe_reply_find(packet, reply);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</s=
pan><br><span> probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, u=
int64_t window_secs)</span><br><span> {</span><br><span>     /* both clocks=
 are unsigned and either may be ahead, so subtract the</span><br><span>diff=
 --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>inde=
x aa3f434=2E=2E2806762 100644</span><br><span>--- a/src/openvpn/probe=2Eh</=
span><br><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -167,6 +167,1=
7 @@</span><br><span> bool probe_reply_find(struct buffer *payload, struct =
probe_reply *reply);</span><br><span> </span><br><span> /**</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * Read the probe reply from a rece=
ived datagram: a P_CONTROL_V2 packet holding</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * one=2E Which probe it answers, by request_id an=
d source address, is for the</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * caller to check=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @pa=
ram packet   the datagram; consumed as it is read</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * @param reply    filled with the probe repl=
y on success</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @ret=
urn true if the datagram is a well-formed probe reply</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+bool probe_reply_from_packet(struct buffer *packet, struc=
t probe_reply *reply);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><s=
pan>  * Is the timestamp of a probe request close enough to our own clock?<=
/span><br><span>  *</span><br><span>  * This is how a server bounds the age=
 of the requests it answers, and with it</span><br><span>diff --git a/src/o=
penvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec</span><br><span>new =
file mode 100644</span><br><span>index 0000000=2E=2E39f8b81</span><br><span=
>--- /dev/null</span><br><span>+++ b/src/openvpn/probe_client=2Ec</span><br=
><span>@@ -0,0 +1,564 @@</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN =
-- An application to securely tunnel IP networks</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ *             over a single TCP/UDP port, wit=
h support for SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *             session authentication and key exchange,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *             packet encryptio=
n, packet authentication, and</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *             packet compression=2E</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *  Copyright (C) 2002-2026 OpenVPN Inc &lt;sales@openvpn=2Enet&g=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *  This program is free software;=
 you can redistribute it and/or modify</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ *  it under the terms of the GNU General Public License=
 version 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as pu=
blished by the Free Software Foundation=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *  This program is distributed in the hope that it will be useful,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY W=
ARRANTY; without even the implied warranty of</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR P=
URPOSE=2E  See the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*  GNU General Public License for more details=2E</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *  You should have received a copy of the GNU General Public =
License along</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  wi=
th this program; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#include &quot;config=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#include &quot;syshead=2Eh&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifd=
ef _WIN32</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &=
lt;mmsystem=2Eh&gt; /* timeBeginPeriod() */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include=
 &quot;probe_client=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#include &quot;openvpn=2Eh&quot;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#include &quot;probe=2Eh&quot;</span><br><span style=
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
probe phase, however the cut-off below falls=2E */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#define PROBE_WINDOW_MS 1000</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+/* Gap between two consecutive probe transmissions=2E =
Probes go out spread rather</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * than back to back, so a long remote list does not arrive at the =
first hop as</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * one =
burst=2E The gap is not idle: replies are collected during it=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_SPACING_MS 5<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/* How long we keep listening after whi=
chever came last, the final probe sent or</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * the first reply received=2E The first reply tells =
us that servers are</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * answering, so the rest get that long to be comparable; with none we stop=
 soon</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * after the l=
ast send instead of waiting out the window=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#define PROBE_CUTOFF_MS 50</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* Most probes sent in one wave=2E Remotes beyond it are n=
ot probed and keep</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* their configured order behind the ones that answered=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_WAVE_MAX 32</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+/* One probe socket per address family in use=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE=
_AF_V4    0</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define =
PROBE_AF_V6    1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#de=
fine PROBE_AF_COUNT 2</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* [opcode | key_=
id] [client session id] [probe request TLV] */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MS=
G_TLV_HEADER_LEN + PROBE_REQUEST_LEN)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/=
* Where the client probes one connection entry=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+struct probe_target</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct openvpn_sockaddr dest;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    socklen_t destlen;   /* 0: not resolved, =
not probed */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bo=
ol sent;           /* probed, by its own probe or one to the same address *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint64_t reque=
st_id; /* of that probe; random, so a reply cannot be forged</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                          * withou=
t having seen the probe */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+struct probe_run</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOC=
KET_UNDEFINED if that AF is unavailable */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    struct session_id client_sid;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    struct probe_request req;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    uint8_t packet[PROBE_PAC=
KET_LEN];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 timeval last_send;          /* when the most recent probe went out */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct timeval first=
_reply;        /* arrival of the first reply */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    bool got_reply;                    /* first=
_reply is set */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct timeval window_end;         /* ceiling for the whole run */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_ANDROID</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool fd_protected[PRO=
BE_AF_COUNT]; /* VPNService protect(), once per socket */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Windows =
schedules on a ~15=2E6 ms tick by default, so a wait of 5 or 50 ms</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * returns after ~15=2E6 ms =
and both the spacing and the cut-off would be fiction=2E</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * Ask for 1 ms for the probe run and =
give it back afterwards: the resolution</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * costs power while it is raised, and a run is over in=
 well under a second=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * Elsewhere select() already waits in microseconds=2E Returns whether =
the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * resolution wa=
s raised, for probe_timer_resolution_end()=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+probe_timer_resolution_begin(void)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#ifdef _WIN32</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    return timeBeginPeriod(1) =3D=3D TIMERR_NOERROR;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    return false;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+probe_timer_resolution_end(bo=
ol raised)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    if (raised)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        timeEndPeriod(1);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    (void)raised;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+/* dest =3D base + ms */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+probe_tv_add_ms(struct timeval *dest, const struct ti=
meval *base, long ms)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    dest-&gt;tv_=
sec =3D base-&gt;tv_sec + ms / 1000;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    dest-&gt;tv_usec =3D base-&gt;tv_usec + (ms % 1000) * =
1000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (dest-&=
gt;tv_usec &gt;=3D 1000000)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  dest-&gt;tv_sec +=3D 1;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        dest-&gt;tv_usec -=3D 1000000;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+/* Is a strictly before b?=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_tv_before(const st=
ruct timeval *a, const struct timeval *b)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    return (a-&gt;tv_sec !=3D b-&gt;tv_sec) ? (a-&gt;tv_sec &lt; b-&gt;=
tv_sec) : (a-&gt;tv_usec &lt; b-&gt;tv_usec);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* af is an=
 int so callers can pass addrinfo::ai_family without a narrowing</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * conversion=2E */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+probe_af_index(int af)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_=
AF_V4;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+/* Can this entry be probed? Only a direct UDP rem=
ote can answer=2E CE_DISABLED</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * entries are skipped by next_connection_entry(), so probing the=
m would rank a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * re=
mote we are never going to use=2E */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+probe_eligible(const struct connection_entry *ce)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    return ce-&gt;remote &amp;&amp; proto_is_udp(ce-&g=
t;proto) &amp;&amp; !ce-&gt;socks_proxy_server</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+           &amp;&amp; !(ce-&gt;flags &amp; CE_DI=
SABLED);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/* Send t its probe, under a fresh random reques=
t_id=2E The packet is the</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * plaintext</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*   [opcode | key_id=3D0] [client session id] [probe request TLV]</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * that tls_wrap_control_v2_s=
tandalone() builds on the server, minus the</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * control-channel wrapping, which is a follow-up=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_send(struct pro=
be_run *run, struct probe_target *t)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   const int af =3D probe_af_index(t-&gt;dest=2Eaddr=2Esa=2Esa_family);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    const socket_descri=
ptor_t sd =3D run-&gt;sd[af];</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    if (sd =3D=3D SOCKET_UNDEFINED)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        return false; /* family not probed, see probe_sockets_o=
pen() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_ANDROID</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Keep the probe o=
ut of an active tunnel, as the connection socket is=2E</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     * protect_fd_nonlocal() declines a =
local peer, so only a non-local one</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+     * actually protects the socket and may latch the flag=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!run-=
&gt;fd_protected[af] &amp;&amp; !addr_local(&amp;t-&gt;dest=2Eaddr=2Esa))</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        protect_fd_nonlocal(sd, &am=
p;t-&gt;dest=2Eaddr=2Esa);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        run-&gt;fd_protected[af] =3D true;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffe=
r probe;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf_set=
_write(&amp;probe, run-&gt;packet, sizeof(run-&gt;packet));</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    if (!rand_bytes((uint8_t *)&amp=
;t-&gt;request_id, sizeof(t-&gt;request_id)))</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        msg(D_LOW, &quot;server-probe: no randomness available =
for a probe&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    run-&gt;=
req=2Erequest_id =3D t-&gt;request_id;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    /* the packet is fixed-size, so its length is the co=
nstant PROBE_PACKET_LEN */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    if (!buf_write_u8(&amp;probe, (uint8_t)(P_CONTROL_V2 &lt;&lt; P_=
OPCODE_SHIFT))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   || !session_id_write(&amp;run-&gt;client_sid, &amp;probe) || !probe_requ=
est_write(&amp;probe, &amp;run-&gt;req)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        || BLEN(&amp;probe) !=3D (int)PROBE_PACKET_LEN<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        || sendto(sd=
, (const char *)BPTR(&amp;probe), PROBE_PACKET_LEN, 0,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                  (const struct sockaddr=
 *)&amp;t-&gt;dest, t-&gt;destlen)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+               &lt; 0)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        msg(D_LOW, &quot;server-probe: probe send failed&quot;);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        return false;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    openvpn_gettimeofday(&amp;run-&gt;=
last_send, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  return true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Open a probe socket for each address f=
amily in use, with the socket options</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * of the connection socket=2E Returns the number of sock=
ets opened=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sta=
tic int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_socket=
s_open(struct probe_run *run, const bool need[PROBE_AF_COUNT], const struct=
 options *o)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    static const int fami=
lies[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6 };</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    const struct socket_buffer_size sbs =3D { =
=2Ercvbuf =3D o-&gt;rcvbuf, =2Esndbuf =3D o-&gt;sndbuf };</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    int opened =3D 0;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (!need[i])</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            continue;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        run-&gt;sd[i] =3D create_socket_udp_configured=
((sa_family_t)families[i], o-&gt;sockflags, &amp;sbs,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                         =
         o-&gt;mark, o-&gt;bind_dev, NULL, false, true);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (run-&gt;sd[i] =3D=3D SOCKE=
T_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(D=
_LOW, &quot;server-probe: no usable %s socket, not probing %s remotes&quot;=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                ad=
dr_family_name(families[i]), addr_family_name(families[i]));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        opened++;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return opened;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+probe_sockets_close(struct=
 probe_run *run)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0;=
 i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            openvpn_close_socket(run-&gt;sd[i]);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            run-&gt;sd[i] =3D SO=
CKET_UNDEFINED;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/* Record a received datagram if it answers one of our probes fro=
m the address</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * tha=
t probe went to=2E Several entries can resolve to that address; each takes<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * the reply=2E Retu=
rns how many entries it answered=2E */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+static int</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+probe_handle_reply(struct probe_run *run, const uint8_t *data, in=
t len,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
      const struct openvpn_sockaddr *from, const struct probe_target *targe=
ts,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
   struct probe_result *results, int n)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct buffer buf;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    buf_set_read(&amp;buf, data, (size_t)len);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe_reply reply;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (!probe_reply_from_packe=
t(&amp;buf, &amp;reply))</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        r=
eturn 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    /* Entries sharing a probe carry its req=
uest_id, so they all match=2E */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    int answered =3D 0;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    for (int j =3D 0; j &lt; n; j++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        if (targets[j]=2Esent &amp;&amp; !results[j]=2E=
responded &amp;&amp; targets[j]=2Erequest_id =3D=3D reply=2Erequest_id</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            &amp;&amp; a=
ddr_port_match(from, &amp;targets[j]=2Edest))</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            results[j]=2Eresponded =3D true;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            results[j]=2Ereply =3D=
 reply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
answered++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    if (answered &amp;&amp; !run=
-&gt;got_reply)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        openvpn_ge=
ttimeofday(&amp;run-&gt;first_reply, NULL);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        run-&gt;got_reply =3D true;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    return answered;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Receive=
 replies until deadline, counting down *pending, the entries still</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * waiting for an answer=2E =
With stop_when_done, also return once it reaches 0=2E */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+probe_receive_until(struct probe_run *run, con=
st struct timeval *deadline,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                    const struct probe_target *targets, struct pro=
be_result *results, int n,</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                    int *pending, bool stop_when_done)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    while (!stop_when_done || *pending &gt; 0)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        struct timeval tnow, timeout;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        openvpn_gett=
imeofday(&amp;tnow, NULL);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (!probe_tv_before(&amp;tnow, deadline))</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            return;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        tv_delta(&amp;timeout, &amp;tnow, deadline);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        fd_set readfds;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        FD_ZERO(&amp;readfds);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        socket_descriptor_=
t maxsd =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                openvpn_fd_se=
t(run-&gt;sd[i], &amp;readfds);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                if (run-&gt;sd[i] &gt; maxsd)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                    maxsd =3D run-&gt;s=
d[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        if (openvpn_select(maxsd=
 + 1, &amp;readfds, NULL, NULL, &amp;timeout) &lt;=3D 0)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            return; /* deadline reached, or erro=
r */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; PROBE_AF_CO=
UNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (run-=
&gt;sd[i] =3D=3D SOCKET_UNDEFINED || !FD_ISSET(run-&gt;sd[i], &amp;readfds)=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                continue=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            /* A reply m=
ay carry TLVs we do not know yet and must skip, so take</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+             * up to a control channel =
packet=2E One byte more tells a longer,</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+             * truncated datagram apart, which we canno=
t read and drop=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            uint8_t data[TLS_CHANNEL_BUF_SIZE + 1];</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            struct openvpn_sockaddr from;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            socklen=
_t fromlen =3D sizeof(from);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            int len =3D (int)recvfrom(run-&gt;sd[i], (char *)data,=
 (int)sizeof(data), 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                                    (struct sockaddr *)&amp;from, &amp;f=
romlen);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 if (len &gt; 0 &amp;&amp; len &lt;=3D TLS_CHANNEL_BUF_SIZE)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                *pending -=3D probe_hand=
le_reply(run, data, len, &amp;from, targets, results, n);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+/* Send one wave of probes =
PROBE_SPACING_MS apart, collecting replies in the</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * gaps, then listen until PROBE_CUTOFF_MS af=
ter whichever came last, the final</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * probe sent or the first reply received, never past the wi=
ndow=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static vo=
id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_wave(struct=
 probe_run *run, struct probe_target *targets, struct probe_result *results=
, int n,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
const struct signal_info *sig)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int=
 probes =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
nt pending =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  for (int i =3D 0; i &lt; n &amp;&amp; !sig-&gt;signal_received; i++)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (targets[i]=2Edestlen =3D=
=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            continue;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        /* An address several e=
ntries resolve to is probed once; the others</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+         * share its probe and its reply, which ma=
y already be in=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        int owner =3D -1;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        for (int j =3D 0; j &lt; i &amp;&amp; owner &lt; 0; j++)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            owner =3D (targets[j=
]=2Esent &amp;&amp; addr_port_match(&amp;targets[j]=2Edest, &amp;targets[i]=
=2Edest)) ? j : -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if=
 (owner &gt;=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 targets[i]=2Esent =3D true;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            targets[i]=2Erequest_id =3D targets[owner]=2Erequest_i=
d;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            resul=
ts[i]=2Eresponded =3D results[owner]=2Eresponded;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            results[i]=2Ereply =3D results[ow=
ner]=2Ereply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      pending +=3D results[i]=2Eresponded ? 0 : 1;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            continue;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        if (probes =3D=3D PROBE_WAVE_MAX || !probe_=
send(run, &amp;targets[i]))</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        pr=
obes++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        targ=
ets[i]=2Esent =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        pending++;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct t=
imeval gap_end;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    probe_tv_add_ms(&amp;gap_end, &amp;run-&gt;last_send, PROBE_SPACING_MS)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (probe_=
tv_before(&amp;run-&gt;window_end, &amp;gap_end))</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            gap_end =3D run-&gt;window_end;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        probe_receive_until(run, &amp;gap=
_end, targets, results, n, &amp;pending, false);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
/* The first reply moves the cut-off out while we are listening, so it is</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * recomputed aft=
er every return=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    while (pending &gt; 0 &amp;&amp; !sig-&gt;signal_received)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        const struct timeval *anchor =3D &am=
p;run-&gt;last_send;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (run-&gt;got_reply &amp;&amp; probe_tv_before(anchor, &amp;run-=
&gt;first_reply))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
anchor =3D &amp;run-&gt;first_reply;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        struct timeval deadline, tnow;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        probe_tv_add_ms(&amp;deadline, anchor, PR=
OBE_CUTOFF_MS);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    if (probe_tv_before(&amp;run-&gt;window_end, &amp;deadline))</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            deadline =3D run-&gt;window_=
end;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        openvpn_gettimeof=
day(&amp;tnow, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        if (!probe_tv_before(&amp;tnow, &amp;deadline))</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            break;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        probe_receive_until(run, &amp;deadline, targets, r=
esults, n, &amp;pending, true);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/* Permute the connection list so entri=
es appear in ranked order=2E */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+probe_apply_order(struct connection_list *l, const struct probe_result =
*ranked,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
       struct gc_arena *gc)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 connection_entry **reordered =3D gc_malloc(sizeof(*reordered) * (size_t)l-=
&gt;len, false, gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        reordered[i] =3D l-&gt;array[ranked[i]=2Eindex];</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    memcpy(l-&gt;array, reordered, sizeo=
f(*l-&gt;array) * (size_t)l-&gt;len);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+client_probe_and_order_remotes(str=
uct context *c)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Probe only once=
, before the first connection attempt=2E */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (!c-&gt;options=2Eserver_probe || !c-&gt;fir=
st_time)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        return;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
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
or no --client/--nobind); not probing, using configured order&quot;,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;rem=
ote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            return;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_run=
 run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    struct probe_target *targets=
 =3D gc_malloc(sizeof(*targets) * (size_t)l-&gt;len, true, &amp;gc);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_result *r=
esults =3D gc_malloc(sizeof(*results) * (size_t)l-&gt;len, true, &amp;gc);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    /* Resolve every remote first, so o=
nly the address families in use get a</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+     * probe socket=2E ce-&gt;af honours a udp4/udp6 remo=
te, as the connection does=2E */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    bool need_af[PROBE_AF_COUNT] =3D { false, false };</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt=
; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        results[=
i]=2Eindex =3D i;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const struct =
connection_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        if (!probe_eligible(ce) || c-&gt;sig-&gt;signa=
l_received)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            contin=
ue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        struct addrinfo *a=
i =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
int status =3D openvpn_getaddrinfo(GETADDR_RESOLVE | GETADDR_TRY_ONCE | GET=
ADDR_DATAGRAM,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
                                    ce-&gt;remote, ce-&gt;remote_port, 0, c=
-&gt;sig, ce-&gt;af, &amp;ai);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        if (status !=3D 0 || !ai)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:%s: could not =
resolve&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            continue;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        /* the first address, as getaddrinfo() orde=
red them */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
memcpy(&amp;targets[i]=2Edest, ai-&gt;ai_addr, ai-&gt;ai_addrlen);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        targets[i]=2Edestlen=
 =3D (socklen_t)ai-&gt;ai_addrlen;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        need_af[probe_af_index(ai-&gt;ai_family)] =3D true;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        freeaddrinfo=
(ai);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    /* All probes carry the same session id and=
 timestamp, taken after</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+     * resolution so a slow resolver cannot make it stale; only the req=
uest_id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * diffe=
rs=2E We never continue a handshake from a reply, so ask for a probe</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+     * only: the server th=
en answers connect_lifetime 0, and it does not mean</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * the connection is refused=2E */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    update_time();</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    session_id_random(&=
amp;run=2Eclient_sid);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    run=2Ereq =3D (struct probe_request){ =2Etimestamp =3D (uint64_t)now=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                  =
                    =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY };</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    if (c-&gt;sig-&gt;signal_received || probe_s=
ockets_open(&amp;run, need_af, &amp;c-&gt;options) =3D=3D 0)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: nothing t=
o probe; using configured order&quot;);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        gc_free(&amp;gc);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        return;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
timeval start;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    o=
penvpn_gettimeofday(&amp;start, NULL);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    probe_tv_add_ms(&amp;run=2Ewindow_end, &amp;start, P=
ROBE_WINDOW_MS);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    const bool timer_r=
aised =3D probe_timer_resolution_begin();</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    probe_wave(&amp;run, targets, results, l-&gt;len,=
 c-&gt;sig);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pro=
be_timer_resolution_end(timer_raised);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    probe_sockets_close(&amp;run);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (c-&gt;sig-&gt;signal_received)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp;gc);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    /* Log each remote&#39;s outcome while results[i] still maps to=
 array[i]=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
int probed =3D 0, responded =3D 0, unprobed =3D 0;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        const struct connection_e=
ntry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if (results[i]=2Eresponded)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            responded++;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:%s answer=
ed (priority %d, weight %d)&quot;, ce-&gt;remote,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                ce-&gt;remote_port, results[i=
]=2Ereply=2Epriority, results[i]=2Ereply=2Eweight);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        else if (targets[i]=2Esent)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: %s=
:%s did not answer&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        probed +=3D targets[i]=2Esent ? 1=
 : 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        unprob=
ed +=3D (targets[i]=2Edestlen &amp;&amp; !targets[i]=2Esent) ? 1 : 0;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    if (unprobed)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: %d remote(s) not=
 probed (at most %d probes)&quot;, unprobed,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            PROBE_WAVE_MAX);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    /* Rank best-first and reorder the connection list accordingly=2E With=
out a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * round-t=
rip time every responder is a candidate, so the margin is moot=2E */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(res=
ults, l-&gt;len, -1, get_random);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    probe_apply_order(l, results, &amp;gc);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    msg(M_INFO, &quot;server-probe: %d of %d probed remo=
te(s) answered; connecting best-first&quot;,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        responded, probed);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i=
++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;serve=
r-probe:   %d=2E %s:%s&quot;, i + 1, l-&gt;array[i]-&gt;remote,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            l-&gt;array[i]-&gt;=
remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/src/op=
envpn/probe_client=2Eh b/src/openvpn/probe_client=2Eh</span><br><span>new f=
ile mode 100644</span><br><span>index 0000000=2E=2E293dae1</span><br><span>=
--- /dev/null</span><br><span>+++ b/src/openvpn/probe_client=2Eh</span><br>=
<span>@@ -0,0 +1,44 @@</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN --=
 An application to securely tunnel IP networks</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *             over a single TCP/UDP port, with =
support for SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *             session authentication and key exchange,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *             packet encryption,=
 packet authentication, and</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *             packet compression=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *  Copyright (C) 2002-2026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ *  This program is free software; y=
ou can redistribute it and/or modify</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *  it under the terms of the GNU General Public License v=
ersion 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as publ=
ished by the Free Software Foundation=2E</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ *  This program is distributed in the hope that it will be useful,</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WAR=
RANTY; without even the implied warranty of</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PUR=
POSE=2E  See the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
 GNU General Public License for more details=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *  You should have received a copy of the GNU General Public Li=
cense along</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with=
 this program; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * @file</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Client-=
side server-probe phase: before connecting, optionally probe the</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * configured remotes with a P=
_CONTROL_V2 probe request and order them</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * best-first, so the connection loop tries the most s=
uitable server first=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#ifndef PROBE_CLIENT_H</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_CLIENT_H</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+struct context;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Probe=
 all configured remotes and reorder the connection list best-first=2E</span=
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
et_current_remote()</span><br><span>diff --git a/tests/unit_tests/openvpn/t=
est_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>index 2=
d95065=2E=2E8b5bc22 100644</span><br><span>--- a/tests/unit_tests/openvpn/t=
est_pkt=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</sp=
an><br><span>@@ -987,6 +987,8 @@</span><br><span>         cmocka_unit_test(=
test_probe_reply_find_rejects_unknown_mandatory),</span><br><span>         =
cmocka_unit_test(test_probe_reply_find_missing),</span><br><span>         c=
mocka_unit_test(test_probe_reply_find_request_tlv),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_reply=
_from_packet),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   cmocka_unit_test(test_probe_reply_from_packet_rejects),</span><br><span>=
         cmocka_unit_test(test_rank_responder_before_nonresponder),</span><=
br><span>         cmocka_unit_test(test_rank_by_priority),</span><br><span>=
         cmocka_unit_test(test_rank_candidate_band),</span><br><span>diff -=
-git a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn/t=
est_probe=2Ec</span><br><span>index 594132a=2E=2E104f72f7 100644</span><br>=
<span>--- a/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>+++ b/t=
ests/unit_tests/openvpn/test_probe=2Ec</span><br><span>@@ -33,6 +33,8 @@</s=
pan><br><span> </span><br><span> #include &quot;control_msg=2Eh&quot;</span=
><br><span> #include &quot;probe=2Eh&quot;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#include &quot;ssl_pkt=2Eh&quot;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#include &quot;session_id=2Eh&quot;</sp=
an><br><span> #include &quot;test_common=2Eh&quot;</span><br><span> #includ=
e &quot;test_probe=2Eh&quot;</span><br><span> </span><br><span>@@ -682,6 +6=
84,51 @@</span><br><span>     gc_free(&amp;gc);</span><br><span> }</span><b=
r><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A reply=
 packet as a server sends it: [opcode | key_id] [session id] [reply TLV]=2E=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static struct bu=
ffer</span><br><span style=3D"color: hsl(120, 100%, 40%);">+reply_packet(ui=
nt8_t opcode, uint64_t request_id, struct gc_arena *gc)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    struct buffer buf =3D alloc_buf_gc(128, gc);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    const struct session_id =
sid =3D { { 1, 2, 3, 4, 5, 6, 7, 8 } };</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    const struct probe_reply reply =3D { =2Erequest_id =
=3D request_id, =2Epriority =3D 3 };</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_true(buf_write_u8(&amp;buf, (uint8_t)(opcode &l=
t;&lt; P_OPCODE_SHIFT)));</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_true(session_id_write(&amp;sid, &amp;buf));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_write(=
&amp;buf, &amp;reply));</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    return buf;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/* A reply packet is read with its re=
quest_id and values=2E */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_prob=
e_reply_from_packet(void **state)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    struct probe_reply out =3D { 0 };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    struct buffer buf =3D reply_packet(P_CONTROL_V2, 1003, &amp=
;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_tru=
e(probe_reply_from_packet(&amp;buf, &amp;out));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_true(out=2Erequest_id =3D=3D 1003);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal=
(out=2Epriority, 3);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;g=
c);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* Another opcode, or a packet too short for a sessio=
n id, is no probe reply=2E */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_=
probe_reply_from_packet_rejects(void **state)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct probe_reply out =3D { 0 };</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    struct buffer buf =3D reply_packet(P_CONTROL_V1=
, 1000, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_false(probe_reply_from_packet(&amp;buf, &amp;out));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    buf =3D reply_packet(P_CONTROL_V2, 1000, &amp;gc)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf=2Elen =3D =
(int)SID_SIZE; /* opcode and all but one session id byte */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_reply_from_p=
acket(&amp;buf, &amp;out));</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free=
(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /* Determ=
inistic RNG stubs for the weighted-selection ordering=2E rank_rng_zero</spa=
n><br><span>  * makes the weighted draw always pick the first remaining can=
didate, preserving</span><br><span>  * order; rank_rng_fixed returns a valu=
e we set to land in a chosen weight slice=2E */</span><br><span>diff --git =
a/tests/unit_tests/openvpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_p=
robe=2Eh</span><br><span>index 8859ede=2E=2E730b7b9 100644</span><br><span>=
--- a/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>+++ b/tests/u=
nit_tests/openvpn/test_probe=2Eh</span><br><span>@@ -77,6 +77,8 @@</span><b=
r><span> void test_probe_reply_find_missing(void **state);</span><br><span>=
 </span><br><span> void test_probe_reply_find_request_tlv(void **state);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_probe_reply_=
from_packet(void **state);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+void test_probe_reply_from_packet_rejects(void **state);</span><br><=
span> </span><br><span> void test_rank_responder_before_nonresponder(void *=
*state);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/1747?usp=3Demail">change 1747</a>=2E To unsubscribe, =
or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Pr=
oject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </=
div>
<div style=3D"display:none"> Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717=
daae2b4a9cde3c06f2 </div>
<div style=3D"display:none"> Gerrit-Change-Number=
: 1747 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 36 </div>
<div =
style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div=
>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@l=
ists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Att=
ention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;steffan@=
karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne =
Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--FDnJDCtl9vg=--


--===============7292013226032076058==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7292013226032076058==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7292013226032076058==--

