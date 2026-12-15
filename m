Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E25606A321
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=K9D5aLR1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Uj0UGLa9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hvTi9d29;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SmlVmGGg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=91WNF+gjHfOHtedUi5UfAGo2E0dMQqRXN3v5EkVOIys=; b=K9D5aLR1CpcMbxqNttyUE3N3bZ
	/u8OesZbroVItH5ggitfCIEFYdeKLYAQMiJDnbdfjq2psdOqfERFF70Pa6cbLxTugqPh4ec/O9BUY
	Fzr/N9vRwrwPYkbMz1kk9sqw7Ccs7FbzQjmwuN8sjWL8eY1MbcKWMqctOltu3XMpPWos=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdSvW-000000003T9-1lSK;
	Tue, 15 Dec 2026 13:50:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdSvV-000000003T3-12Kb
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 13:50:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L7QmK4K+X2qFlOj2Yfd6QbvL562zx44VWp7QFzIIWOg=; b=Uj0UGLa98cQxF6EWWIihj/lzb5
 3wNrV04as1ew34zeMGDmwaUflw/JWAbVh2lWU8dQZioZFEuqQYSpmBbrpfA9VP9kRMiC9472To6XH
 p9LI3d6ulXpLtTJriM2pGFfUBgycPcyJw1woAeA/OtJOkL+KCaub+P3SvYulZk9boJAg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L7QmK4K+X2qFlOj2Yfd6QbvL562zx44VWp7QFzIIWOg=; b=hvTi9d29OjcJKoagcL6X30Cya4
 1r7RFCp70A7Z3Zm5ke/YlCRn4EGFC3nzYpLG654HXbZC27yICtxIRdx3IUyqD59DjavzMRFgnGtnf
 ngI0C16isK7DMYT7YwYD4DuQOoR6VtceJKhyI6kCW8QFOkOpFabpWh9QoCN0oSQlMnrc=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdSvS-000000007nb-0i3u for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 13:50:45 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso421081f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 05:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797342635; x=1797947435; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=L7QmK4K+X2qFlOj2Yfd6QbvL562zx44VWp7QFzIIWOg=;
 b=SmlVmGGgCJ1xxuAtD/nn8gPKjI9DDOpsMTVFZaWdyYk2yOig7Ish3fnr/G3n2SZoGq
 sjD6Ddbuk/QiLciskzrn8Js1DuYTDOVK99vEOQi1AceQKukhDXDLLPrdzLWbvnXWGX2N
 X1rp5wMrIeA3QR9WU8klsNdBVmEVFHhynj4uBCyrd7faskLNc87lBKNXYDJ2tWyFSb7J
 DdQKtsAoke+sqPgL+NKNvghHGsojE4RCYaO1ua8AG4loFZmOjUn+t+zz/axMf5eLVW07
 1RMv1c+INpkRsXnf5Hl0go42svzM+azb+3dePnR9XJf4j9YDGNE9DaDdWM0hYFWbpuIk
 Mu4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797342635; x=1797947435;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=L7QmK4K+X2qFlOj2Yfd6QbvL562zx44VWp7QFzIIWOg=;
 b=S6vmd0bsDHJmJCiE1zi1s4mEJ5QD+9Qpt5hWPif+3cBNPxDBqMbZ9DY/vDr0N9mx8b
 QQQgnKR4SaHr7d94sXM2WUxLZL5d1qR3T2it+9ix5JicwYLlxCt154dTjtIdkZGqmhw6
 vjW3b8EiZqlHEtlcAVPr4u6eAYbEdQGTo4dH/XsH0NgbbXXwfIdCJhut+LPagdr1KOyz
 vuzUTPaL+KDfmYbp+C85lXX6tSkd5nNcSvTqgumxAVZ/cmlWqgxb2J7kXYQ7s4FiLR2g
 AAxYIroR6ZLZ8qEJyeug8ZwEBIyR5LBchsjs3gvonE/J0/SWNKZko3V/6klpWXprcWBx
 V+Xg==
X-Gm-Message-State: AB4q+uEZiNT6iboLfTN3ax3A7l5Z25ycs/rR9hGwx65JShzvwSg9+0Yg
 +tar6SXYxt0HXYUIO9Dv3ydhzxFUVqZxbry27UA3nhFjkm6n3wVhbbai5jY0P1GAjXuWxtd28lK
 0lu2yoclVTL4nefGgDsbs6hlDTu5Q5NjqtNmHsJeGwbgOVuC/R8GCs9GAa0ijjJtcjDv419IMw3
 z+e+yiiA==
X-Gm-Gg: AZFdTZf+dNyRED3eNqWNRE3fuDCkEOhhcULc1bakDlNULLIsmPDAWrgocw2yeVzn8Sh
 48Lq8vFyGmAtiMgXE4qhpMwqSsrweGx/W/JeIQxFTmc4PIHSMfvwFsFT1nBgFxlNWlMmgaj/df2
 aYzAJ26G3IkY0hKfTTs1p9h22yGULqTgKxLEu6tfOHNso3t0xMyRgU2ox0QPCTsrAhEk00zO14h
 X+E8OQzgBiUsfgyVynrgU53TG9Gzf6mTshLzBdE/NNGHGtczk2nyop2FhcL23j2FyExhX/995Ig
 8mbhLZUb8ztC+tEU4WJYVMfozDMeNkz+w9jhZhyi3huUJ/qNVex0seF1X9BwSsfM+nTaIPvqZUE
 ueJ1oFbfiy9NoxzZ10MG/65/Z9yeRxHWtizAWn8F47qdQIxIRj3Au7tE0Vtk1h6SvRAROGTonQn
 cAvfbXpngsMk8KhkZnS2PxQ5HaUeIvQbkdjRSjUIMZ1xaYSNRM4tUl86vDazIsY4R/OaE6nbyK8
 9zrDZzFIuoHFzBAZuooGhin5IWw4TrFMUbmJyPp6tPMGJnG7MNxZj8oNtya7B1T9czuAZRklHdz
 zpHZjEeW4UelCNGa4K7APTPVD5ogZHoj8zPPQmUkYcBspvZepnPOxTe0tfvB11FVc1K6qZVKNlD
 HM/daOWt3h/FnUAWwGMVLw9ovxiQRE+4w3uZDgIZFxeCA13WBd0xmKtdwzeLxIzNrW0AqAckiPo
 9AEUIKQjJi6knfmjYwDreqPv6mQh8+d5PkZSTuhw==
X-Received: by 2002:a05:6000:288b:b0:4e0:79db:232d with SMTP id
 ffacd0b85a97d-4e9257de2afmr3494626f8f.37.1797342633979; 
 Tue, 15 Dec 2026 05:50:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e8f59f5sm3666733f8f.29.2026.12.15.05.50.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:50:33 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 13:50:27 +0000
To: Ralf Lici <ralf@mandelbit.com>,
	Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 33
X-Gerrit-Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb
X-Gerrit-Change-Number: 1748
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1748?usp=email>
X-Gerrit-Commit: 8315c07d07eae9ca676f83a0ccdffea1f7100ee7
In-Reply-To: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
References: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkkzNzVhNDE3NDkwNjBiN2QwMDY2NDdiYzI3MDAyYzU1NDM2YzhhOGJiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1abd392f02af3fb2d235ff1460643f93644fcfa3-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdSvS-000000007nb-0i3u
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Measure probe
 RTT and add max-latency-diff to --server-probe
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
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8601068888566583138=="
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8601068888566583138==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1OlGupIotVU="; charset=UTF-8

--1OlGupIotVU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Hello Arne Schwabe, Ralf Lici, 

I'd like you to reexamine a change=2E=
 Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Dem=
ail

to look at the new patch set (#33)=2E


Change subject: probe: Measure=
 probe RTT and add max-latency-diff to --server-probe
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Measure probe RTT and add m=
ax-latency-diff to --server-probe

Measure each reply's round-trip time fro=
m its probe's send and pass it
to the ranking: within a priority group, ser=
vers within the latency
margin of the fastest compete on weight, slower one=
s follow by RTT=2E

The margin is the new optional --server-probe argument =
(0 to 65535 ms),
else the one advertised by the fastest server of the group=
=2E RTT and the
advertised margin are logged at verb 4=2E

Change-Id: I375a=
41749060b7d006647bc27002c55436c8a8bb
Signed-off-by: Lev Stipakov <lev@openv=
pn=2Enet>
---
M doc/man-sections/client-options=2Erst
M src/openvpn/options=
=2Ec
M src/openvpn/options=2Eh
M src/openvpn/probe_client=2Ec
4 files chang=
ed, 49 insertions(+), 22 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/48/1748/33

diff --git a/doc/man-sections=
/client-options=2Erst b/doc/man-sections/client-options=2Erst
index fc4ec55=
=2E=2E0a3fc4c 100644
--- a/doc/man-sections/client-options=2Erst
+++ b/doc/=
man-sections/client-options=2Erst
@@ -601,15 +601,19 @@
   seconds for a re=
sponse before trying the next server=2E The default value
   is :code:`120`=
=2E This timeout includes proxy and TCP connect timeouts=2E
 
---server-pro=
be
+--server-probe [max-latency-diff]
   Before the first connection attemp=
t, probe the configured UDP remotes
   out-of-band and reorder the connecti=
on list based on the replies=2E
 
   A small probe message is sent to the f=
irst resolved address of each UDP
-  remote, and each answering server repl=
ies with its advertised priority
-  and weight=2E Servers that answered are=
 tried before those that did not,
-  grouped by priority (lowest first); wi=
thin a priority group, servers are
-  picked by weighted-random selection, =
as in DNS SRV records=2E All other
+  remote, and each answering server rep=
lies with its advertised priority,
+  weight and latency margin=2E Servers =
that answered are tried before those
+  that did not, grouped by priority (=
lowest first)=2E Within a priority
+  group, the servers whose round-trip t=
ime is within ``max-latency-diff``
+  milliseconds of the fastest one are p=
icked by weighted-random selection,
+  as in DNS SRV records, and the slowe=
r ones follow in round-trip-time
+  order=2E Without ``max-latency-diff`` (=
0 to 65535), the margin advertised
+  by the fastest server of a group appl=
ies to that group=2E All other
   remotes, including TCP ones and those beh=
ind a SOCKS proxy, follow in
   their configured order=2E
 
diff --git a/sr=
c/openvpn/options=2Ec b/src/openvpn/options=2Ec
index e10d36b=2E=2Ef140f02 =
100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -159,=
8 +159,8 @@
     "                      udp6, tcp6-server, tcp6-client\n"
 =
    "--proto-force p : only consider protocol p in list of connection profi=
les=2E\n"
     "                  p =3D udp or tcp\n"
-    "--server-probe =
 : For client, probe the UDP remotes before connecting and\n"
-    "       =
           try them best-first=2E\n"
+    "--server-probe [max-latency-diff=
] : For client, probe the UDP remotes before\n"
+    "                  con=
necting and try them best-first=2E\n"
     "--connect-retry n [m] : For cli=
ent, number of seconds to wait between\n"
     "                  connectio=
n retries (default=3D%d)=2E On repeated retries\n"
     "                  =
the wait time is exponentially increased to a maximum of m\n"
@@ -836,6 +83=
6,7 @@
     o->route_default_table_id =3D NET_ROUTE_TABLE_DEFAULT;
     o->=
route_delay_window =3D 30;
     o->resolve_retry_seconds =3D RESOLV_RETRY_I=
NFINITE;
+    o->server_probe_latency_margin =3D -1;
     o->resolve_in_adv=
ance =3D false;
     o->proto_force =3D -1;
     o->occ =3D true;
@@ -4938,=
9 +4939,19 @@
         VERIFY_PERMISSION(OPT_P_GENERAL);
         options->=
mtu_test =3D true;
     }
-    else if (streq(p[0], "server-probe") && !p[1=
])
+    else if (streq(p[0], "server-probe") && !p[2])
     {
         VERI=
FY_PERMISSION(OPT_P_GENERAL);
+        if (p[1])
+        {
+            in=
t margin;
+            if (!atoi_constrained(p[1], &margin, "server-probe m=
ax-latency-diff", 0, UINT16_MAX,
+                                  msgleve=
l))
+            {
+                goto err;
+            }
+            o=
ptions->server_probe_latency_margin =3D margin;
+        }
         options=
->server_probe =3D true;
     }
     else if (streq(p[0], "nice") && p[1] &=
& !p[2])
diff --git a/src/openvpn/options=2Eh b/src/openvpn/options=2Eh
ind=
ex 0306a6c=2E=2Ec8a32e8 100644
--- a/src/openvpn/options=2Eh
+++ b/src/open=
vpn/options=2Eh
@@ -341,7 +341,8 @@
 
     bool mtu_test;
 
-    bool serve=
r_probe; /* client: probe remotes (--server-probe) and connect best-first *=
/
+    bool server_probe;               /* client: probe remotes (--server-=
probe) and connect best-first */
+    int server_probe_latency_margin; /* -=
-server-probe max-latency-diff in ms, or -1 */
 
     bool mlock;
 
diff --=
git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec
index 058=
654c=2E=2Ee3102dc 100644
--- a/src/openvpn/probe_client=2Ec
+++ b/src/openv=
pn/probe_client=2Ec
@@ -70,11 +70,12 @@
 struct probe_target
 {
     struct=
 openvpn_sockaddr dest;
-    socklen_t destlen;   /* 0: not resolved, not p=
robed */
-    int sock;            /* index into probe_run::socks */
-    b=
ool sent;           /* probed, by its own probe or one to the same address =
*/
-    uint64_t request_id; /* of that probe; random, so a reply cannot be=
 forged
-                          * without having seen the probe */
+    =
socklen_t destlen;      /* 0: not resolved, not probed */
+    int sock;   =
            /* index into probe_run::socks */
+    struct timeval sent_at; =
/* when its probe went out */
+    bool sent;              /* probed, by it=
s own probe or one to the same address */
+    uint64_t request_id;    /* o=
f that probe; random, so a reply cannot be forged
+                        =
     * without having seen the probe */
 };
 
 /* A probe socket, bound lik=
e the connection socket of its remotes=2E One per
@@ -191,6 +192,7 @@
     =
    return false;
     }
     openvpn_gettimeofday(&run->last_send, NULL);
=
+    t->sent_at =3D run->last_send;
     return true;
 }
 
@@ -288,8 +290,8=
 @@
 }
 
 /* Record a received datagram if it answers one of our probes fro=
m the address
- * that probe went to=2E Several entries can resolve to that=
 address; each takes
- * the reply=2E Returns how many entries it answered=
=2E */
+ * that probe went to, with the probe's RTT=2E Several entries can =
resolve to that
+ * address; each takes the reply=2E Returns how many entri=
es it answered=2E */
 static int
 probe_handle_reply(struct probe_run *run,=
 const uint8_t *data, int len,
                    const struct openvpn_soc=
kaddr *from, const struct probe_target *targets,
@@ -303,6 +305,9 @@
      =
   return 0;
     }
 
+    struct timeval arrival;
+    openvpn_gettimeofda=
y(&arrival, NULL);
+
     /* Entries sharing a probe carry its request_id, =
so they all match=2E */
     int answered =3D 0;
     for (int j =3D 0; j <=
 n; j++)
@@ -310,14 +315,16 @@
         if (targets[j]=2Esent && !results[j=
]=2Eresponded && targets[j]=2Erequest_id =3D=3D reply=2Erequest_id
        =
     && addr_port_match(from, &targets[j]=2Edest))
         {
+            =
const int rtt_us =3D tv_subtract(&arrival, &targets[j]=2Esent_at, PROBE_WIN=
DOW_MS / 1000 + 1);
             results[j]=2Eresponded =3D true;
+        =
    results[j]=2Ertt_ms =3D (unsigned int)max_int(rtt_us, 0) / 1000;
      =
       results[j]=2Ereply =3D reply;
             answered++;
         }
  =
   }
     if (answered && !run->got_reply)
     {
-        openvpn_gettimeo=
fday(&run->first_reply, NULL);
+        run->first_reply =3D arrival;
     =
    run->got_reply =3D true;
     }
     return answered;
@@ -413,7 +420,9 =
@@
         {
             targets[i]=2Esent =3D true;
             targets=
[i]=2Erequest_id =3D targets[owner]=2Erequest_id;
+            targets[i]=
=2Esent_at =3D targets[owner]=2Esent_at;
             results[i]=2Eresponde=
d =3D results[owner]=2Eresponded;
+            results[i]=2Ertt_ms =3D resu=
lts[owner]=2Ertt_ms;
             results[i]=2Ereply =3D results[owner]=2Er=
eply;
             pending +=3D results[i]=2Eresponded ? 0 : 1;
           =
  continue;
@@ -593,8 +602,11 @@
         if (results[i]=2Eresponded)
     =
    {
             responded++;
-            msg(D_LOW, "server-probe: %s:%=
s answered (priority %d, weight %d)", ce->remote,
-                ce->remo=
te_port, results[i]=2Ereply=2Epriority, results[i]=2Ereply=2Eweight);
+    =
        msg(D_LOW,
+                "server-probe: %s:%s answered (priority=
 %d, weight %d, max-latency-diff %d ms,"
+                " rtt %u ms)",
+ =
               ce->remote, ce->remote_port, results[i]=2Ereply=2Epriority, =
results[i]=2Ereply=2Eweight,
+                results[i]=2Ereply=2Emax_late=
ncy_diff, results[i]=2Ertt_ms);
         }
         else if (targets[i]=2Es=
ent)
         {
@@ -609,9 +621,8 @@
             unprobed, PROBE_WAVE_MAX);=

     }
 
-    /* Rank best-first and reorder the connection list according=
ly=2E Without a
-     * round-trip time every responder is a candidate, so =
the margin is moot=2E */
-    probe_rank_results(results, l->len, -1, get_r=
andom);
+    /* Rank best-first and reorder the connection list accordingly=
=2E */
+    probe_rank_results(results, l->len, c->options=2Eserver_probe_l=
atency_margin, get_random);
     probe_apply_order(l, results, &gc);
 
    =
 msg(M_INFO, "server-probe: %d of %d probed remote(s) answered; %s", respon=
ded, probed,

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/1748?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: new=
patchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3=
75a41749060b7d006647bc27002c55436c8a8bb
Gerrit-Change-Number: 1748
Gerrit-P=
atchSet: 33
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Revie=
wer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <=
ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Att=
ention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>

--1OlGupIotVU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Lev =
Stipakov <strong>uploaded patch set #33</strong> to this change=2E</p><p><a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail">View =
Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">probe: Measure probe RTT and add max-latency-di=
ff to --server-probe<br><br>Measure each reply&#39;s round-trip time from i=
ts probe&#39;s send and pass it<br>to the ranking: within a priority group,=
 servers within the latency<br>margin of the fastest compete on weight, slo=
wer ones follow by RTT=2E<br><br>The margin is the new optional --server-pr=
obe argument (0 to 65535 ms),<br>else the one advertised by the fastest ser=
ver of the group=2E RTT and the<br>advertised margin are logged at verb 4=
=2E<br><br>Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb<br>Signed-o=
ff-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M doc/man-sections/=
client-options=2Erst<br>M src/openvpn/options=2Ec<br>M src/openvpn/options=
=2Eh<br>M src/openvpn/probe_client=2Ec<br>4 files changed, 49 insertions(+)=
, 22 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: =
monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvp=
n=2Enet:29418/openvpn refs/changes/48/1748/33</pre><pre style=3D"font-famil=
y: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/doc/man-=
sections/client-options=2Erst b/doc/man-sections/client-options=2Erst</span=
><br><span>index fc4ec55=2E=2E0a3fc4c 100644</span><br><span>--- a/doc/man-=
sections/client-options=2Erst</span><br><span>+++ b/doc/man-sections/client=
-options=2Erst</span><br><span>@@ -601,15 +601,19 @@</span><br><span>   sec=
onds for a response before trying the next server=2E The default value</spa=
n><br><span>   is :code:`120`=2E This timeout includes proxy and TCP connec=
t timeouts=2E</span><br><span> </span><br><span>---server-probe</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+--server-probe [max-latency-dif=
f]</span><br><span>   Before the first connection attempt, probe the config=
ured UDP remotes</span><br><span>   out-of-band and reorder the connection =
list based on the replies=2E</span><br><span> </span><br><span>   A small p=
robe message is sent to the first resolved address of each UDP</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-  remote, and each answering serve=
r replies with its advertised priority</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-  and weight=2E Servers that answered are tried before tho=
se that did not,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  gro=
uped by priority (lowest first); within a priority group, servers are</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-  picked by weighted-random=
 selection, as in DNS SRV records=2E All other</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+  remote, and each answering server replies with=
 its advertised priority,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+  weight and latency margin=2E Servers that answered are tried before=
 those</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  that did no=
t, grouped by priority (lowest first)=2E Within a priority</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+  group, the servers whose round-tri=
p time is within ``max-latency-diff``</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+  milliseconds of the fastest one are picked by weighted-=
random selection,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
as in DNS SRV records, and the slower ones follow in round-trip-time</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+  order=2E Without ``max-l=
atency-diff`` (0 to 65535), the margin advertised</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+  by the fastest server of a group applies to=
 that group=2E All other</span><br><span>   remotes, including TCP ones and=
 those behind a SOCKS proxy, follow in</span><br><span>   their configured =
order=2E</span><br><span> </span><br><span>diff --git a/src/openvpn/options=
=2Ec b/src/openvpn/options=2Ec</span><br><span>index e10d36b=2E=2Ef140f02 1=
00644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/s=
rc/openvpn/options=2Ec</span><br><span>@@ -159,8 +159,8 @@</span><br><span>=
     &quot;                      udp6, tcp6-server, tcp6-client\n&quot;</sp=
an><br><span>     &quot;--proto-force p : only consider protocol p in list =
of connection profiles=2E\n&quot;</span><br><span>     &quot;              =
    p =3D udp or tcp\n&quot;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    &quot;--server-probe  : For client, probe the UDP remotes before=
 connecting and\n&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    &quot;                  try them best-first=2E\n&quot;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    &quot;--server-probe [max-late=
ncy-diff] : For client, probe the UDP remotes before\n&quot;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    &quot;                  connec=
ting and try them best-first=2E\n&quot;</span><br><span>     &quot;--connec=
t-retry n [m] : For client, number of seconds to wait between\n&quot;</span=
><br><span>     &quot;                  connection retries (default=3D%d)=
=2E On repeated retries\n&quot;</span><br><span>     &quot;                =
  the wait time is exponentially increased to a maximum of m\n&quot;</span>=
<br><span>@@ -836,6 +836,7 @@</span><br><span>     o-&gt;route_default_tabl=
e_id =3D NET_ROUTE_TABLE_DEFAULT;</span><br><span>     o-&gt;route_delay_wi=
ndow =3D 30;</span><br><span>     o-&gt;resolve_retry_seconds =3D RESOLV_RE=
TRY_INFINITE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    o-=
&gt;server_probe_latency_margin =3D -1;</span><br><span>     o-&gt;resolve_=
in_advance =3D false;</span><br><span>     o-&gt;proto_force =3D -1;</span>=
<br><span>     o-&gt;occ =3D true;</span><br><span>@@ -4938,9 +4939,19 @@</=
span><br><span>         VERIFY_PERMISSION(OPT_P_GENERAL);</span><br><span> =
        options-&gt;mtu_test =3D true;</span><br><span>     }</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    else if (streq(p[0], &quot;serv=
er-probe&quot;) &amp;&amp; !p[1])</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    else if (streq(p[0], &quot;server-probe&quot;) &amp;&amp;=
 !p[2])</span><br><span>     {</span><br><span>         VERIFY_PERMISSION(O=
PT_P_GENERAL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   if (p[1])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            int m=
argin;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            i=
f (!atoi_constrained(p[1], &amp;margin, &quot;server-probe max-latency-diff=
&quot;, 0, UINT16_MAX,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                                  msglevel))</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                goto err;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            options-&gt;server_probe_latency_margin =
=3D margin;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
}</span><br><span>         options-&gt;server_probe =3D true;</span><br><sp=
an>     }</span><br><span>     else if (streq(p[0], &quot;nice&quot;) &amp;=
&amp; p[1] &amp;&amp; !p[2])</span><br><span>diff --git a/src/openvpn/optio=
ns=2Eh b/src/openvpn/options=2Eh</span><br><span>index 0306a6c=2E=2Ec8a32e8=
 100644</span><br><span>--- a/src/openvpn/options=2Eh</span><br><span>+++ b=
/src/openvpn/options=2Eh</span><br><span>@@ -341,7 +341,8 @@</span><br><spa=
n> </span><br><span>     bool mtu_test;</span><br><span> </span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    bool server_probe; /* client: probe=
 remotes (--server-probe) and connect best-first */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    bool server_probe;               /* c=
lient: probe remotes (--server-probe) and connect best-first */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    int server_probe_latency_ma=
rgin; /* --server-probe max-latency-diff in ms, or -1 */</span><br><span> <=
/span><br><span>     bool mlock;</span><br><span> </span><br><span>diff --g=
it a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec</span><br>=
<span>index 058654c=2E=2Ee3102dc 100644</span><br><span>--- a/src/openvpn/p=
robe_client=2Ec</span><br><span>+++ b/src/openvpn/probe_client=2Ec</span><b=
r><span>@@ -70,11 +70,12 @@</span><br><span> struct probe_target</span><br>=
<span> {</span><br><span>     struct openvpn_sockaddr dest;</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    socklen_t destlen;   /* 0: not re=
solved, not probed */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    int sock;            /* index into probe_run::socks */</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    bool sent;           /* probed, by=
 its own probe or one to the same address */</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    uint64_t request_id; /* of that probe; random, s=
o a reply cannot be forged</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                          * without having seen the probe */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    socklen_t destlen;      /=
* 0: not resolved, not probed */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    int sock;               /* index into probe_run::socks */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct timeval s=
ent_at; /* when its probe went out */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    bool sent;              /* probed, by its own probe o=
r one to the same address */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    uint64_t request_id;    /* of that probe; random, so a reply c=
annot be forged</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
                         * without having seen the probe */</span><br><span=
> };</span><br><span> </span><br><span> /* A probe socket, bound like the c=
onnection socket of its remotes=2E One per</span><br><span>@@ -191,6 +192,7=
 @@</span><br><span>         return false;</span><br><span>     }</span><br=
><span>     openvpn_gettimeofday(&amp;run-&gt;last_send, NULL);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    t-&gt;sent_at =3D run-&gt;l=
ast_send;</span><br><span>     return true;</span><br><span> }</span><br><s=
pan> </span><br><span>@@ -288,8 +290,8 @@</span><br><span> }</span><br><spa=
n> </span><br><span> /* Record a received datagram if it answers one of our=
 probes from the address</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">- * that probe went to=2E Several entries can resolve to that address; ea=
ch takes</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * the reply=
=2E Returns how many entries it answered=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * that probe went to, with the probe&#39;s RTT=
=2E Several entries can resolve to that</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * address; each takes the reply=2E Returns how many en=
tries it answered=2E */</span><br><span> static int</span><br><span> probe_=
handle_reply(struct probe_run *run, const uint8_t *data, int len,</span><br=
><span>                    const struct openvpn_sockaddr *from, const struc=
t probe_target *targets,</span><br><span>@@ -303,6 +305,9 @@</span><br><spa=
n>         return 0;</span><br><span>     }</span><br><span> </span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    struct timeval arrival;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    openvpn_gettimeofday(=
&amp;arrival, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span>     /* Entries sharing a probe carry its request_id, so =
they all match=2E */</span><br><span>     int answered =3D 0;</span><br><sp=
an>     for (int j =3D 0; j &lt; n; j++)</span><br><span>@@ -310,14 +315,16=
 @@</span><br><span>         if (targets[j]=2Esent &amp;&amp; !results[j]=
=2Eresponded &amp;&amp; targets[j]=2Erequest_id =3D=3D reply=2Erequest_id</=
span><br><span>             &amp;&amp; addr_port_match(from, &amp;targets[j=
]=2Edest))</span><br><span>         {</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            const int rtt_us =3D tv_subtract(&amp;arrival=
, &amp;targets[j]=2Esent_at, PROBE_WINDOW_MS / 1000 + 1);</span><br><span> =
            results[j]=2Eresponded =3D true;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            results[j]=2Ertt_ms =3D (unsigned int)=
max_int(rtt_us, 0) / 1000;</span><br><span>             results[j]=2Ereply =
=3D reply;</span><br><span>             answered++;</span><br><span>       =
  }</span><br><span>     }</span><br><span>     if (answered &amp;&amp; !ru=
n-&gt;got_reply)</span><br><span>     {</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        openvpn_gettimeofday(&amp;run-&gt;first_reply, NU=
LL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        run-&gt=
;first_reply =3D arrival;</span><br><span>         run-&gt;got_reply =3D tr=
ue;</span><br><span>     }</span><br><span>     return answered;</span><br>=
<span>@@ -413,7 +420,9 @@</span><br><span>         {</span><br><span>      =
       targets[i]=2Esent =3D true;</span><br><span>             targets[i]=
=2Erequest_id =3D targets[owner]=2Erequest_id;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            targets[i]=2Esent_at =3D targets[own=
er]=2Esent_at;</span><br><span>             results[i]=2Eresponded =3D resu=
lts[owner]=2Eresponded;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            results[i]=2Ertt_ms =3D results[owner]=2Ertt_ms;</span><br>=
<span>             results[i]=2Ereply =3D results[owner]=2Ereply;</span><br=
><span>             pending +=3D results[i]=2Eresponded ? 0 : 1;</span><br>=
<span>             continue;</span><br><span>@@ -593,8 +602,11 @@</span><br=
><span>         if (results[i]=2Eresponded)</span><br><span>         {</spa=
n><br><span>             responded++;</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-            msg(D_LOW, &quot;server-probe: %s:%s answered (=
priority %d, weight %d)&quot;, ce-&gt;remote,</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-                ce-&gt;remote_port, results[i]=2Ere=
ply=2Epriority, results[i]=2Ereply=2Eweight);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            msg(D_LOW,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                &quot;server-probe: %s:%s answ=
ered (priority %d, weight %d, max-latency-diff %d ms,&quot;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                &quot; rtt %u ms)&q=
uot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
  ce-&gt;remote, ce-&gt;remote_port, results[i]=2Ereply=2Epriority, results=
[i]=2Ereply=2Eweight,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                results[i]=2Ereply=2Emax_latency_diff, results[i]=2Ertt_m=
s);</span><br><span>         }</span><br><span>         else if (targets[i]=
=2Esent)</span><br><span>         {</span><br><span>@@ -609,9 +621,8 @@</sp=
an><br><span>             unprobed, PROBE_WAVE_MAX);</span><br><span>     }=
</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 /* Rank best-first and reorder the connection list accordingly=2E Without =
a</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * round-trip ti=
me every responder is a candidate, so the margin is moot=2E */</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    probe_rank_results(results, l-=
&gt;len, -1, get_random);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    /* Rank best-first and reorder the connection list accordingly=2E=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_r=
esults(results, l-&gt;len, c-&gt;options=2Eserver_probe_latency_margin, get=
_random);</span><br><span>     probe_apply_order(l, results, &amp;gc);</spa=
n><br><span> </span><br><span>     msg(M_INFO, &quot;server-probe: %d of %d=
 probed remote(s) answered; %s&quot;, responded, probed,</span><br></pre><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?=
usp=3Demail">change 1748</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1748?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchs=
et </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div =
style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:=
none"> Gerrit-Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb </div>
<=
div style=3D"display:none"> Gerrit-Change-Number: 1748 </div>
<div style=3D=
"display:none"> Gerrit-PatchSet: 33 </div>
<div style=3D"display:none"> Ger=
rit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ral=
f@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvp=
n-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lst=
ipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--1OlGupIotVU=--


--===============8601068888566583138==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8601068888566583138==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8601068888566583138==--

