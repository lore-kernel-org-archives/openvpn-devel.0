Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630F4606A333
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jc6Ue/dj;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gYIaGf1N;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PJoNAt5Q;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AHh83T8U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=reu1h0uKjN4Tf7V5Ibkc/8GyFwULBrloCrYJtObDetE=; b=jc6Ue/djuT/xiXbjFumLtIaa0z
	M39wZYbC1MCyLwA92Y6Hv9uMBL2qzgHqBQkmWAg1HzeJg8IU7bF+5xgNkwHygCuL8D2nQSuEUML/1
	nm/4VTumYTeNDjChT8xi+DM5M+QUMBbiTW6DXe+7ywKeOF5bqzaN98H4A6t/HR/t42yM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgIYY-000000004NT-2DuZ;
	Wed, 23 Dec 2026 09:22:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgIYU-000000004NK-0sJP
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 09:22:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8PB1v7dlZjNor/LrlCjk/RGynBQRfyAmmvQLQs3AkxA=; b=gYIaGf1Nn5JdJ89sPWDi5l8+H3
 VtpqdwPz2z8wFN5hCXCz+ytvfoEzEhvv+FN9Jq4yadovGnjE+qGA3Y0s2oFElqBtavPYRBMq/nq2u
 hmPVFBEqqNaCDhlkTHR4KFtEzkcOm1oHasVIYrKK3klZeYCbDuG4jyOp4I3TvmKLJ4oU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8PB1v7dlZjNor/LrlCjk/RGynBQRfyAmmvQLQs3AkxA=; b=PJoNAt5Q5NhKzBGz/VVKQDZ9sI
 NN9vbiZNYv5Wqu5r1S8rdjZOlV0swY5bsbw3N2xHlLdcprceLZwg9XD3RnhTEF9IX8U/xLV+a8+km
 FCYwmwi4lEvK3qmtcQDvqbpjanslBNZ1KweI5xdc68gF9uMqTsqOVMhgio34vq2hXmLA=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgIYQ-000000007rS-2pdl for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 09:22:42 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bdb10988eeso13497805e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 01:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798017752; x=1798622552; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8PB1v7dlZjNor/LrlCjk/RGynBQRfyAmmvQLQs3AkxA=;
 b=AHh83T8UkmhDkKiwdoDhYJsW8WV2eZTY1mP3WYWX65NUydVAXHDfKAqygyVgOuKNEU
 CSY/oqq0CkKKL8mPSQYMkfbKQ/J6T4FBNgmH2R4S2djES92/vBsROieHjyJM9zdaYSAI
 Ryr3To7r+ftr8xLBAsUkzAyyZLiPuAYLIhlux6QXbBZuMQyo2UREjM2bsvrtgNHnyZ2k
 Jwo/L/g0jLOa0mQa1vceplpS9TfPEuz5Qrg0kxxHZkUN2nbHEESY/0GriYugYBvnjvkK
 Wh9a4mi9k+HrBe+dq41tXSvpTa8qLlI0Z8xKt2WYir0NifJiUbA9Zpk9TYr1qPbQiXIJ
 UgrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798017752; x=1798622552;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=8PB1v7dlZjNor/LrlCjk/RGynBQRfyAmmvQLQs3AkxA=;
 b=iCT8tOUkEx9gY/RaEViOAJ5q1w6bPRYib9YSsW7IUVpvwropBsay5zBPYJRTRX1EV6
 vnXlGjyB9j/CCacbg0mNdcpyL+ZVYUmwFyAiNToH2/ovex/IvMX8p1r97p/vCKso9yWU
 QaiJKfLsAplFG1r0e2jrQ+PcQEaagACQ4/++9+G+ahej4BrbRqATKjq6LJo99qoixPhd
 H5XFbhxh0/AGMQdiSxmAidbcETo7btI8rvXigg/AuHutxM2pei0lJVhc3tGBneo4uBK7
 8dPs3IOSKKW8f/lMpdhww8tnUbpAsHUe1KGxZtdatALtOU/EsTTaOXSQR/dn+ks3Nebw
 cP+A==
X-Gm-Message-State: AB4q+uGVly57sQW6owzc+kPpw4IJx3B//JwyXIqLtTZxyfQTVTrd6F74
 /jDV3yhu2G/jEZ1sow+/uLlcuvGeX4R/uVEzuKLEGL9ufHcFzLZHojTXfO8VzgOgnN2rijy1ozc
 FXdm4LDUcrqG5RQYht5B4XXl+wQQTnsBcO4TNoHLakWB129hQch6A1Or2OQYJGRLZo2rWQ2SMLw
 Gff/f7vQ==
X-Gm-Gg: AZFdTZdMgcurWle53deg8y5UwpFfpYpbbJSvI2nv8eGFJoRqkJrP2jUBeUh0+sn2MaV
 74lD0QL9x2cyT4e6zBXLA+DkFOBu+WnEz8v0PiYp/JXTIErspO09ehRZTa0pPub07IpVstVzT9t
 Fae6lzxwXEOJ2S+5OdPYlrbj26rx2GZLw2CyGI+Iebuxc7g4RrH1O6Bi6yoqeS9co79tNsKBGG/
 Am+SbH6J0j2LKRXYT0cPuKOwfM09JvE6BGGV8ajuwDcxapUG3JJscoUyTLLP3wkDkl1dVdxqYTt
 yx4RO7f8qHBdUIv052SrBCwoy9JdsvrsVePEeduGR7qCnZjRbsiyRYq0MMY42MdP1wW+ngtmLzi
 92066UWSqVgaVsT1Ech2uk+0Kaj8FN4nWpJNNQj2UoBTSvYwDfRuh8kaW84iathmT68Gs6tlCvd
 fPT0uV+DIbZYR5q15Z8nyCXm3YdHgKw/2bVmGOPtP63Qh4qheH8JQryWMfYZU7OW0xby1hIueTA
 gilF8cIQnyNmbFEzN3g7DD1o9tqvPceMqSSTdzlDW77qnfwVwWgZO5vFOzGDRm+10g0wKRRys/f
 8rqJrk3KK0TsADVWdjUseBdh67tUiLTqu/M9yZo6aOuQpI9K4+ASt9zlOz2MN2XFSPh7MTlEPZN
 az3ZnMZVH2JFp13Md4THW5cPD5tcKsQDNa1lU3IPKX4y80GgQu1zQL2j0K0sIobS5Upk3P9iyfU
 SsqucBFt6SgGVHad4gA9iwzKxLeVqMjX+IH6vPyZY=
X-Received: by 2002:a05:600c:3150:b0:4bd:93dc:56cd with SMTP id
 5b1f17b1804b1-4bdcf8cb7demr93778005e9.13.1798017751836; 
 Wed, 23 Dec 2026 01:22:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm364832535e9.3.2026.12.23.01.22.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:22:31 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 09:22:26 +0000
To: Ralf Lici <ralf@mandelbit.com>,
	Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 35
X-Gerrit-Change-Id: Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8
X-Gerrit-Change-Number: 1752
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1752?usp=email>
X-Gerrit-Commit: 7e8f0d75963e5a5c24cea7de070834d97094da16
In-Reply-To: <gerrit.1782719911000.Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8@gerrit.openvpn.net>
References: <gerrit.1782719911000.Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklkNzRjZmFlN2U5ZDY5MDI5ZDJkZGJmNjM1ZWU4NWEyYTZjZWRjM2Q4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4b65b0b109c9244b8f28fb378256b1ca4934780c-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgIYQ-000000007rS-2pdl
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Add
 --server-probe-reply and advertise a connect_lifetime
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
Content-Type: multipart/mixed; boundary="===============5689223001406764390=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5689223001406764390==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="eDyUlM4+uuY="; charset=UTF-8

--eDyUlM4+uuY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici=2E

Hello Arn=
e Schwabe, Ralf Lici, 

I'd like you to reexamine a change=2E Please visit
=

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752?usp=3Demail

to look a=
t the new patch set (#35)=2E


Change subject: probe: Add --server-probe-re=
ply and advertise a connect_lifetime
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

probe: Add --server-probe-reply and advertise a c=
onnect_lifetime

A server answered every probe with zeroes, so clients coul=
d only tell
servers apart by round-trip time=2E

--server-probe-reply max-l=
atency-diff [weight] [priority] sets what the
server advertises=2E The defa=
ults are 10 ms, weight 50 and priority 100=2E A
UDP server answers probes w=
ith or without the option=2E

The reply now also carries a connect_lifetime=
: for how many seconds the
client may continue the handshake from it=2E It =
is not configurable but
follows from --hand-window, which is how long the s=
ession id of the reply
is good for as the handshake cookie=2E A client that=
 only probes gets 0, as
the protocol requires=2E The reply to a P_CONTROL_W=
KC_V2 probe also asks
for the WKc to be sent again, since the server does n=
ot keep it=2E

Our client only probes so far, so it does not use the connec=
t_lifetime
yet=2E

Change-Id: Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8
Sig=
ned-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M Changes=2Emd
M doc/man-s=
ections/server-options=2Erst
M src/openvpn/mudp=2Ec
M src/openvpn/options=
=2Ec
M src/openvpn/options=2Eh
M src/openvpn/options_show=2Ec
M src/openvpn=
/probe=2Ec
M src/openvpn/probe=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
=
M tests/unit_tests/openvpn/test_probe=2Ec
M tests/unit_tests/openvpn/test_p=
robe=2Eh
11 files changed, 116 insertions(+), 1 deletion(-)


  git pull ss=
h://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/52/1752/35

diff --gi=
t a/Changes=2Emd b/Changes=2Emd
index a2f2a69=2E=2E24fa38a 100644
--- a/Cha=
nges=2Emd
+++ b/Changes=2Emd
@@ -1,5 +1,14 @@
 # Overview of changes in 2=
=2E8
 
+## New features
+
+* **Server probing**
+
+  With `--server-probe`,=
 a client probes all its UDP remotes before connecting
+  and tries them be=
st-first, by the priority and weight the servers advertise
+  and by round-=
trip time=2E A server sets what it advertises with
+  `--server-probe-reply=
`=2E
+
 ## User-visible Changes
 
 * **Parsing Distinguished Names in certi=
ficates**
diff --git a/doc/man-sections/server-options=2Erst b/doc/man-sect=
ions/server-options=2Erst
index 5c1b129=2E=2E9f11787f 100644
--- a/doc/man-=
sections/server-options=2Erst
+++ b/doc/man-sections/server-options=2Erst
@=
@ -669,6 +669,27 @@
   Pushing of the ``--tun-ipv6`` directive is done for =
older clients which
   require an explicit ``--tun-ipv6`` in their configur=
ation=2E
 
+--server-probe-reply args
+  Set what this server advertises to=
 clients that probe it with
+  ``--server-probe``=2E
+
+  Valid syntax:
+  =
::
+
+     server-probe-reply max-latency-diff [weight] [priority]
+
+  All=
 values are in the range 0 to 65535=2E
+
+  Clients try servers with a lowe=
r ``priority`` (default :code:`100`) first=2E
+  Among servers of the same =
priority, those whose round-trip time is within
+  ``max-latency-diff`` mil=
liseconds (default :code:`10`) of the fastest one
+  count as equally good,=
 and clients spread over them in proportion to their
+  ``weight`` (default=
 :code:`50`)=2E The ``max-latency-diff`` of the fastest
+  server applies, =
unless the client sets its own with ``--server-probe``=2E
+
+  A UDP server=
 always answers probes, also without this option=2E The replies
+  count to=
wards ``--connect-freq-initial``=2E
+
 --stale-routes-check args
   Remove =
routes which haven't had activity for ``n`` seconds (i=2Ee=2E the ageing
  =
 time)=2E  This check is run every ``t`` seconds (i=2Ee=2E check interval)=
=2E
diff --git a/src/openvpn/mudp=2Ec b/src/openvpn/mudp=2Ec
index 3f268ab=
=2E=2Eaea84d2 100644
--- a/src/openvpn/mudp=2Ec
+++ b/src/openvpn/mudp=2Ec
=
@@ -284,7 +284,19 @@
             return PRE_DECRYPT_NO_ACTION;
         }
=
 
-        struct probe_reply reply =3D { =2Erequest_id =3D req=2Erequest_i=
d };
+        const struct options *o =3D &m->top=2Eoptions;
+        struc=
t probe_reply reply =3D {
+            =2Erequest_id =3D req=2Erequest_id,
=
+            =2Epriority =3D o->server_probe_reply_priority,
+            =
=2Eweight =3D o->server_probe_reply_weight,
+            =2Emax_latency_dif=
f =3D o->server_probe_reply_max_latency_diff,
+            =2Econnect_lifet=
ime =3D probe_connect_lifetime(&req, handwindow),
+        };
+        if (=
(*BPTR(&m->top=2Ec2=2Ebuf) >> P_OPCODE_SHIFT) =3D=3D P_CONTROL_WKC_V2)
+   =
     {
+            /* we do not keep the client key, so the handshake has =
to bring it */
+            reply=2Eflags |=3D PROBE_REPLY_FLAG_RESEND_WKC;=

+        }
 
         /* We answer with the handshake's own stateless cook=
ie, so we keep
          * nothing per probe and the reply can later stand =
in for our reset=2E */
diff --git a/src/openvpn/options=2Ec b/src/openvpn/o=
ptions=2Ec
index 1615595=2E=2E2fa2328 100644
--- a/src/openvpn/options=2Ec
=
+++ b/src/openvpn/options=2Ec
@@ -505,6 +505,8 @@
     "--learn-address cmd=
 : Run command cmd to validate client virtual addresses=2E\n"
     "--conne=
ct-freq n s : Allow a maximum of n new connections per s seconds=2E\n"
    =
 "--connect-freq-initial n s : Allow a maximum of n replies for initial con=
nections attempts per s seconds=2E\n"
+    "--server-probe-reply d [w] [p] =
: Advertise max-latency-diff d (ms), weight w and\n"
+    "                =
  priority p to clients using --server-probe=2E\n"
     "--max-clients n : =
Allow a maximum of n simultaneously connected clients=2E\n"
     "--max-rou=
tes-per-client n : Allow a maximum of n internal routes per client=2E\n"
  =
   "--stale-routes-check n [t] : Remove routes with a last activity timesta=
mp\n"
@@ -838,6 +840,9 @@
     o->route_delay_window =3D 30;
     o->resolv=
e_retry_seconds =3D RESOLV_RETRY_INFINITE;
     o->server_probe_max_latency=
_diff =3D -1;
+    o->server_probe_reply_max_latency_diff =3D 10;
+    o->s=
erver_probe_reply_weight =3D 50;
+    o->server_probe_reply_priority =3D 10=
0;
     o->resolve_in_advance =3D false;
     o->proto_force =3D -1;
     o=
->occ =3D true;
@@ -1958,6 +1963,9 @@
         MUST_BE_UNDEF(duplicate_cn, =
"duplicate-cn");
         MUST_BE_UNDEF(cf_max, "connect-freq");
         M=
UST_BE_UNDEF(cf_per, "connect-freq");
+        MUST_BE_UNDEF(server_probe_r=
eply_max_latency_diff, "server-probe-reply");
+        MUST_BE_UNDEF(server=
_probe_reply_weight, "server-probe-reply");
+        MUST_BE_UNDEF(server_p=
robe_reply_priority, "server-probe-reply");
         MUST_BE_FALSE(options-=
>ssl_flags
                           & (SSLF_CLIENT_CERT_NOT_REQUIRED | SS=
LF_CLIENT_CERT_OPTIONAL),
                       "verify-client-cert");
@@ =
-4968,6 +4976,27 @@
         }
         options->server_probe =3D true;
   =
  }
+    else if (streq(p[0], "server-probe-reply") && p[1] && !p[4])
+    =
{
+        VERIFY_PERMISSION(OPT_P_GENERAL);
+        int diff;
+        in=
t weight =3D options->server_probe_reply_weight;
+        int priority =3D =
options->server_probe_reply_priority;
+        if (!atoi_constrained(p[1], =
&diff, "server-probe-reply max-latency-diff", 0, UINT16_MAX,
+             =
                 msglevel)
+            || (p[2]
+                && !atoi_=
constrained(p[2], &weight, "server-probe-reply weight", 0, UINT16_MAX,
+   =
                                  msglevel))
+            || (p[3]
+       =
         && !atoi_constrained(p[3], &priority, "server-probe-reply priority=
", 0, UINT16_MAX,
+                                     msglevel)))
+      =
  {
+            goto err;
+        }
+        options->server_probe_reply_=
max_latency_diff =3D (uint16_t)diff;
+        options->server_probe_reply_w=
eight =3D (uint16_t)weight;
+        options->server_probe_reply_priority =
=3D (uint16_t)priority;
+    }
     else if (streq(p[0], "nice") && p[1] &&=
 !p[2])
     {
         VERIFY_PERMISSION(OPT_P_NICE);
diff --git a/src/ope=
nvpn/options=2Eh b/src/openvpn/options=2Eh
index 65a02ff=2E=2E08b5b10 10064=
4
--- a/src/openvpn/options=2Eh
+++ b/src/openvpn/options=2Eh
@@ -345,6 +34=
5,11 @@
     bool server_probe;                 /* client: probe remotes (-=
-server-probe) and connect best-first */
     int server_probe_max_latency_=
diff; /* --server-probe max-latency-diff in ms, or -1 */
 
+    /* server: =
what we advertise in probe replies (--server-probe-reply) */
+    uint16_t =
server_probe_reply_max_latency_diff;
+    uint16_t server_probe_reply_weigh=
t;
+    uint16_t server_probe_reply_priority;
+
     bool mlock;
 
     int=
 keepalive_ping; /* a proxy for ping/ping-restart */
diff --git a/src/openv=
pn/options_show=2Ec b/src/openvpn/options_show=2Ec
index 0296fc7=2E=2E4bd7a=
34 100644
--- a/src/openvpn/options_show=2Ec
+++ b/src/openvpn/options_show=
=2Ec
@@ -195,6 +195,9 @@
     SHOW_INT(cf_per);
     SHOW_INT(cf_initial_ma=
x);
     SHOW_INT(cf_initial_per);
+    SHOW_INT(server_probe_reply_max_lat=
ency_diff);
+    SHOW_INT(server_probe_reply_weight);
+    SHOW_INT(server_=
probe_reply_priority);
     SHOW_UINT(max_clients);
     SHOW_INT(max_route=
s_per_client);
     SHOW_STR(auth_user_pass_verify_script);
diff --git a/sr=
c/openvpn/probe=2Ec b/src/openvpn/probe=2Ec
index d4b3002=2E=2E2460b6b 1006=
44
--- a/src/openvpn/probe=2Ec
+++ b/src/openvpn/probe=2Ec
@@ -164,6 +164,1=
6 @@
     return diff <=3D window_secs;
 }
 
+uint16_t
+probe_connect_lifet=
ime(const struct probe_request *req, int handwindow)
+{
+    if (req->flags=
 & PROBE_REQUEST_FLAG_PROBE_ONLY)
+    {
+        return 0;
+    }
+    ret=
urn (uint16_t)min_int(handwindow, UINT16_MAX);
+}
+
 bool
 probe_reply_answ=
ers(const struct probe_reply *reply, const struct openvpn_sockaddr *from,
 =
                    uint64_t request_id, const struct openvpn_sockaddr *des=
t)
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
index 8c065f1=
9=2E=2Ebbde142 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=
=2Eh
@@ -188,6 +188,17 @@
  * budget the server keeps for stale requests=2E=
 */
 #define PROBE_TIMESTAMP_WINDOW 60
 
+/**
+ * The connect_lifetime to a=
nswer a probe request with: how long the session id
+ * of the reply is goo=
d for as the cookie of the three-way handshake, which is
+ * at least the -=
-hand-window (see check_session_hmac_and_pkt_id())=2E
+ *
+ * @param req   =
      the probe request
+ * @param handwindow  our --hand-window, in second=
s
+ * @return the lifetime in seconds, 0 if the client only probes
+ */
+ui=
nt16_t probe_connect_lifetime(const struct probe_request *req, int handwind=
ow);
+
 struct openvpn_sockaddr;
 
 /**
diff --git a/tests/unit_tests/openv=
pn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec
index fd9a791=2E=2E=
ebfb4f99 100644
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/uni=
t_tests/openvpn/test_pkt=2Ec
@@ -1263,6 +1263,7 @@
         cmocka_unit_tes=
t(test_probe_request_find_missing),
         cmocka_unit_test(test_probe_re=
quest_find_reply_tlv),
         cmocka_unit_test(test_probe_timestamp_in_wi=
ndow),
+        cmocka_unit_test(test_probe_connect_lifetime),
         cmo=
cka_unit_test(test_probe_request_check_valid),
         cmocka_unit_test(te=
st_probe_request_check_stale),
         cmocka_unit_test(test_probe_request=
_check_no_request),
diff --git a/tests/unit_tests/openvpn/test_probe=2Ec b/=
tests/unit_tests/openvpn/test_probe=2Ec
index adc4cb5=2E=2E5eac37b 100644
-=
-- a/tests/unit_tests/openvpn/test_probe=2Ec
+++ b/tests/unit_tests/openvpn=
/test_probe=2Ec
@@ -521,6 +521,19 @@
     assert_false(probe_timestamp_in_w=
indow(UINT64_MAX, now_secs, window));
 }
 
+/* The reply is good for the --=
hand-window, as far as the field goes, but a
+ * client that only probes ge=
ts 0=2E */
+void
+test_probe_connect_lifetime(void **state)
+{
+    struct =
probe_request req =3D { 0 };
+    assert_int_equal(probe_connect_lifetime(&=
req, 60), 60);
+    assert_int_equal(probe_connect_lifetime(&req, 100000), =
UINT16_MAX);
+
+    req=2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY;
+    ass=
ert_int_equal(probe_connect_lifetime(&req, 60), 0);
+}
+
 /* A well-formed =
request with a timestamp inside the window=2E */
 void
 test_probe_request_=
check_valid(void **state)
diff --git a/tests/unit_tests/openvpn/test_probe=
=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh
index 8558dc6=2E=2Ecadb5e2 1=
00644
--- a/tests/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit_tests/=
openvpn/test_probe=2Eh
@@ -61,6 +61,7 @@
 void test_probe_request_find_repl=
y_tlv(void **state);
 
 void test_probe_timestamp_in_window(void **state);
=
+void test_probe_connect_lifetime(void **state);
 
 void test_probe_request=
_check_valid(void **state);
 

-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1752?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Ge=
rrit-Change-Id: Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8
Gerrit-Change-Num=
ber: 1752
Gerrit-PatchSet: 35
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn=
-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelb=
it=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--eDyUlM4+uuY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici=2E </p>
<p>Lev Stipakov <stro=
ng>uploaded patch set #35</strong> to this change=2E</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752?usp=3Demail">View Change</a></p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">probe: Add --server-probe-reply and advertise a connect_lifet=
ime<br><br>A server answered every probe with zeroes, so clients could only=
 tell<br>servers apart by round-trip time=2E<br><br>--server-probe-reply ma=
x-latency-diff [weight] [priority] sets what the<br>server advertises=2E Th=
e defaults are 10 ms, weight 50 and priority 100=2E A<br>UDP server answers=
 probes with or without the option=2E<br><br>The reply now also carries a c=
onnect_lifetime: for how many seconds the<br>client may continue the handsh=
ake from it=2E It is not configurable but<br>follows from --hand-window, wh=
ich is how long the session id of the reply<br>is good for as the handshake=
 cookie=2E A client that only probes gets 0, as<br>the protocol requires=2E=
 The reply to a P_CONTROL_WKC_V2 probe also asks<br>for the WKc to be sent =
again, since the server does not keep it=2E<br><br>Our client only probes s=
o far, so it does not use the connect_lifetime<br>yet=2E<br><br>Change-Id: =
Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8<br>Signed-off-by: Lev Stipakov &l=
t;lev@openvpn=2Enet&gt;<br>---<br>M Changes=2Emd<br>M doc/man-sections/serv=
er-options=2Erst<br>M src/openvpn/mudp=2Ec<br>M src/openvpn/options=2Ec<br>=
M src/openvpn/options=2Eh<br>M src/openvpn/options_show=2Ec<br>M src/openvp=
n/probe=2Ec<br>M src/openvpn/probe=2Eh<br>M tests/unit_tests/openvpn/test_p=
kt=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Ec<br>M tests/unit_tests/o=
penvpn/test_probe=2Eh<br>11 files changed, 116 insertions(+), 1 deletion(-)=
<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/ope=
nvpn refs/changes/52/1752/35</pre><pre style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;"><span>diff --git a/Changes=2Emd b/Changes=2E=
md</span><br><span>index a2f2a69=2E=2E24fa38a 100644</span><br><span>--- a/=
Changes=2Emd</span><br><span>+++ b/Changes=2Emd</span><br><span>@@ -1,5 +1,=
14 @@</span><br><span> # Overview of changes in 2=2E8</span><br><span> </sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+## New features</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+* **Server probing**</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+  With `--server-probe`, a client probes all its UDP remotes bef=
ore connecting</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  and=
 tries them best-first, by the priority and weight the servers advertise</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+  and by round-trip ti=
me=2E A server sets what it advertises with</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+  `--server-probe-reply`=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> ## User-visible Changes=
</span><br><span> </span><br><span> * **Parsing Distinguished Names in cert=
ificates**</span><br><span>diff --git a/doc/man-sections/server-options=2Er=
st b/doc/man-sections/server-options=2Erst</span><br><span>index 5c1b129=2E=
=2E9f11787f 100644</span><br><span>--- a/doc/man-sections/server-options=2E=
rst</span><br><span>+++ b/doc/man-sections/server-options=2Erst</span><br><=
span>@@ -669,6 +669,27 @@</span><br><span>   Pushing of the ``--tun-ipv6`` =
directive is done for older clients which</span><br><span>   require an exp=
licit ``--tun-ipv6`` in their configuration=2E</span><br><span> </span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+--server-probe-reply args</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+  Set what this server a=
dvertises to clients that probe it with</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+  ``--server-probe``=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+  Valid syntax:</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+  ::</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+     server-probe-reply max-laten=
cy-diff [weight] [priority]</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  All value=
s are in the range 0 to 65535=2E</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Clie=
nts try servers with a lower ``priority`` (default :code:`100`) first=2E</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+  Among servers of the=
 same priority, those whose round-trip time is within</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  ``max-latency-diff`` milliseconds (defa=
ult :code:`10`) of the fastest one</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+  count as equally good, and clients spread over them in pro=
portion to their</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  `=
`weight`` (default :code:`50`)=2E The ``max-latency-diff`` of the fastest</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+  server applies, unl=
ess the client sets its own with ``--server-probe``=2E</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+  A UDP server always answers probes, also without this opt=
ion=2E The replies</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
 count towards ``--connect-freq-initial``=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span> --stale-routes-check args</span>=
<br><span>   Remove routes which haven&#39;t had activity for ``n`` seconds=
 (i=2Ee=2E the ageing</span><br><span>   time)=2E  This check is run every =
``t`` seconds (i=2Ee=2E check interval)=2E</span><br><span>diff --git a/src=
/openvpn/mudp=2Ec b/src/openvpn/mudp=2Ec</span><br><span>index 3f268ab=2E=
=2Eaea84d2 100644</span><br><span>--- a/src/openvpn/mudp=2Ec</span><br><spa=
n>+++ b/src/openvpn/mudp=2Ec</span><br><span>@@ -284,7 +284,19 @@</span><br=
><span>             return PRE_DECRYPT_NO_ACTION;</span><br><span>         =
}</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      struct probe_reply reply =3D { =2Erequest_id =3D req=2Erequest_id };<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const struct=
 options *o =3D &amp;m-&gt;top=2Eoptions;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        struct probe_reply reply =3D {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            =2Erequest_id =3D req=
=2Erequest_id,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       =2Epriority =3D o-&gt;server_probe_reply_priority,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            =2Eweight =3D o-&gt;serve=
r_probe_reply_weight,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            =2Emax_latency_diff =3D o-&gt;server_probe_reply_max_latency_=
diff,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
=2Econnect_lifetime =3D probe_connect_lifetime(&amp;req, handwindow),</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        };</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        if ((*BPTR(&amp;m-&gt;top=
=2Ec2=2Ebuf) &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CONTROL_WKC_V2)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            /* we do not keep the client =
key, so the handshake has to bring it */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            reply=2Eflags |=3D PROBE_REPLY_FLAG_RESEND=
_WKC;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</spa=
n><br><span> </span><br><span>         /* We answer with the handshake&#39;=
s own stateless cookie, so we keep</span><br><span>          * nothing per =
probe and the reply can later stand in for our reset=2E */</span><br><span>=
diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><s=
pan>index 1615595=2E=2E2fa2328 100644</span><br><span>--- a/src/openvpn/opt=
ions=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -=
505,6 +505,8 @@</span><br><span>     &quot;--learn-address cmd : Run comman=
d cmd to validate client virtual addresses=2E\n&quot;</span><br><span>     =
&quot;--connect-freq n s : Allow a maximum of n new connections per s secon=
ds=2E\n&quot;</span><br><span>     &quot;--connect-freq-initial n s : Allow=
 a maximum of n replies for initial connections attempts per s seconds=2E\n=
&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;--s=
erver-probe-reply d [w] [p] : Advertise max-latency-diff d (ms), weight w a=
nd\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot=
;                  priority p to clients using --server-probe=2E\n&quot;</s=
pan><br><span>     &quot;--max-clients n : Allow a maximum of n simultaneou=
sly connected clients=2E\n&quot;</span><br><span>     &quot;--max-routes-pe=
r-client n : Allow a maximum of n internal routes per client=2E\n&quot;</sp=
an><br><span>     &quot;--stale-routes-check n [t] : Remove routes with a l=
ast activity timestamp\n&quot;</span><br><span>@@ -838,6 +840,9 @@</span><b=
r><span>     o-&gt;route_delay_window =3D 30;</span><br><span>     o-&gt;re=
solve_retry_seconds =3D RESOLV_RETRY_INFINITE;</span><br><span>     o-&gt;s=
erver_probe_max_latency_diff =3D -1;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    o-&gt;server_probe_reply_max_latency_diff =3D 10;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    o-&gt;server_probe_r=
eply_weight =3D 50;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    o-&gt;server_probe_reply_priority =3D 100;</span><br><span>     o-&gt;r=
esolve_in_advance =3D false;</span><br><span>     o-&gt;proto_force =3D -1;=
</span><br><span>     o-&gt;occ =3D true;</span><br><span>@@ -1958,6 +1963,=
9 @@</span><br><span>         MUST_BE_UNDEF(duplicate_cn, &quot;duplicate-c=
n&quot;);</span><br><span>         MUST_BE_UNDEF(cf_max, &quot;connect-freq=
&quot;);</span><br><span>         MUST_BE_UNDEF(cf_per, &quot;connect-freq&=
quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        MUST=
_BE_UNDEF(server_probe_reply_max_latency_diff, &quot;server-probe-reply&quo=
t;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        MUST_BE=
_UNDEF(server_probe_reply_weight, &quot;server-probe-reply&quot;);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        MUST_BE_UNDEF(server=
_probe_reply_priority, &quot;server-probe-reply&quot;);</span><br><span>   =
      MUST_BE_FALSE(options-&gt;ssl_flags</span><br><span>                 =
          &amp; (SSLF_CLIENT_CERT_NOT_REQUIRED | SSLF_CLIENT_CERT_OPTIONAL)=
,</span><br><span>                       &quot;verify-client-cert&quot;);</=
span><br><span>@@ -4968,6 +4976,27 @@</span><br><span>         }</span><br>=
<span>         options-&gt;server_probe =3D true;</span><br><span>     }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if (streq(p[0=
], &quot;server-probe-reply&quot;) &amp;&amp; p[1] &amp;&amp; !p[4])</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        VERIFY_PERMISSION(OPT_P_GENERAL)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        int diff;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        int weight =
=3D options-&gt;server_probe_reply_weight;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        int priority =3D options-&gt;server_probe_re=
ply_priority;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  if (!atoi_constrained(p[1], &amp;diff, &quot;server-probe-reply max-laten=
cy-diff&quot;, 0, UINT16_MAX,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                              msglevel)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            || (p[2]</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                &amp;&amp; !atoi_constrained=
(p[2], &amp;weight, &quot;server-probe-reply weight&quot;, 0, UINT16_MAX,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                     =
                msglevel))</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            || (p[3]</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                &amp;&amp; !atoi_constrained(p[3], &amp;priority, &=
quot;server-probe-reply priority&quot;, 0, UINT16_MAX,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                                     msg=
level)))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            goto err;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        options-&gt;server_pr=
obe_reply_max_latency_diff =3D (uint16_t)diff;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        options-&gt;server_probe_reply_weight =
=3D (uint16_t)weight;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        options-&gt;server_probe_reply_priority =3D (uint16_t)priority;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span=
>     else if (streq(p[0], &quot;nice&quot;) &amp;&amp; p[1] &amp;&amp; !p[=
2])</span><br><span>     {</span><br><span>         VERIFY_PERMISSION(OPT_P=
_NICE);</span><br><span>diff --git a/src/openvpn/options=2Eh b/src/openvpn/=
options=2Eh</span><br><span>index 65a02ff=2E=2E08b5b10 100644</span><br><sp=
an>--- a/src/openvpn/options=2Eh</span><br><span>+++ b/src/openvpn/options=
=2Eh</span><br><span>@@ -345,6 +345,11 @@</span><br><span>     bool server_=
probe;                 /* client: probe remotes (--server-probe) and connec=
t best-first */</span><br><span>     int server_probe_max_latency_diff; /* =
--server-probe max-latency-diff in ms, or -1 */</span><br><span> </span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    /* server: what we advert=
ise in probe replies (--server-probe-reply) */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    uint16_t server_probe_reply_max_latency_diff=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint16_t serve=
r_probe_reply_weight;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    uint16_t server_probe_reply_priority;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span>     bool mlock;</span><br><span> =
</span><br><span>     int keepalive_ping; /* a proxy for ping/ping-restart =
*/</span><br><span>diff --git a/src/openvpn/options_show=2Ec b/src/openvpn/=
options_show=2Ec</span><br><span>index 0296fc7=2E=2E4bd7a34 100644</span><b=
r><span>--- a/src/openvpn/options_show=2Ec</span><br><span>+++ b/src/openvp=
n/options_show=2Ec</span><br><span>@@ -195,6 +195,9 @@</span><br><span>    =
 SHOW_INT(cf_per);</span><br><span>     SHOW_INT(cf_initial_max);</span><br=
><span>     SHOW_INT(cf_initial_per);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    SHOW_INT(server_probe_reply_max_latency_diff);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    SHOW_INT(server_probe_=
reply_weight);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    S=
HOW_INT(server_probe_reply_priority);</span><br><span>     SHOW_UINT(max_cl=
ients);</span><br><span>     SHOW_INT(max_routes_per_client);</span><br><sp=
an>     SHOW_STR(auth_user_pass_verify_script);</span><br><span>diff --git =
a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec</span><br><span>index d4b30=
02=2E=2E2460b6b 100644</span><br><span>--- a/src/openvpn/probe=2Ec</span><b=
r><span>+++ b/src/openvpn/probe=2Ec</span><br><span>@@ -164,6 +164,16 @@</s=
pan><br><span>     return diff &lt;=3D window_secs;</span><br><span> }</spa=
n><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+uint16=
_t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_connect_lif=
etime(const struct probe_request *req, int handwindow)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (req-&gt;flags &amp; PROBE_REQUEST_FLAG_PROBE_ONLY)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        return 0;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    return (uint16_t)min_int(handwindow, UINT16_M=
AX);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> bool</span><br>=
<span> probe_reply_answers(const struct probe_reply *reply, const struct op=
envpn_sockaddr *from,</span><br><span>                     uint64_t request=
_id, const struct openvpn_sockaddr *dest)</span><br><span>diff --git a/src/=
openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>index 8c065f19=2E=
=2Ebbde142 100644</span><br><span>--- a/src/openvpn/probe=2Eh</span><br><sp=
an>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -188,6 +188,17 @@</span><=
br><span>  * budget the server keeps for stale requests=2E */</span><br><sp=
an> #define PROBE_TIMESTAMP_WINDOW 60</span><br><span> </span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * The connect_lifetime to answer a probe request with:=
 how long the session id</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * of the reply is good for as the cookie of the three-way handshake, =
which is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * at least=
 the --hand-window (see check_session_hmac_and_pkt_id())=2E</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * @param req         the probe request</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * @param handwindow  our --hand=
-window, in seconds</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * @return the lifetime in seconds, 0 if the client only probes</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+uint16_t probe_connect_lifetime(const struct pr=
obe_request *req, int handwindow);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span> struct openvpn_sockaddr;</span><br><span> =
</span><br><span> /**</span><br><span>diff --git a/tests/unit_tests/openvpn=
/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>index=
 fd9a791=2E=2Eebfb4f99 100644</span><br><span>--- a/tests/unit_tests/openvp=
n/test_pkt=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec<=
/span><br><span>@@ -1263,6 +1263,7 @@</span><br><span>         cmocka_unit_=
test(test_probe_request_find_missing),</span><br><span>         cmocka_unit=
_test(test_probe_request_find_reply_tlv),</span><br><span>         cmocka_u=
nit_test(test_probe_timestamp_in_window),</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_connect_lifetime)=
,</span><br><span>         cmocka_unit_test(test_probe_request_check_valid)=
,</span><br><span>         cmocka_unit_test(test_probe_request_check_stale)=
,</span><br><span>         cmocka_unit_test(test_probe_request_check_no_req=
uest),</span><br><span>diff --git a/tests/unit_tests/openvpn/test_probe=2Ec=
 b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>index adc4cb5=2E=
=2E5eac37b 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_probe=
=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_probe=2Ec</span><b=
r><span>@@ -521,6 +521,19 @@</span><br><span>     assert_false(probe_timest=
amp_in_window(UINT64_MAX, now_secs, window));</span><br><span> }</span><br>=
<span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* The reply=
 is good for the --hand-window, as far as the field goes, but a</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * client that only probes gets=
 0=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_connect_lifetim=
e(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_reque=
st req =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_int_equal(probe_connect_lifetime(&amp;req, 60), 60);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(probe_connec=
t_lifetime(&amp;req, 100000), UINT16_MAX);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    req=2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(probe_connect_lifet=
ime(&amp;req, 60), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n> /* A well-formed request with a timestamp inside the window=2E */</span>=
<br><span> void</span><br><span> test_probe_request_check_valid(void **stat=
e)</span><br><span>diff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/t=
ests/unit_tests/openvpn/test_probe=2Eh</span><br><span>index 8558dc6=2E=2Ec=
adb5e2 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_probe=2Eh=
</span><br><span>+++ b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><s=
pan>@@ -61,6 +61,7 @@</span><br><span> void test_probe_request_find_reply_t=
lv(void **state);</span><br><span> </span><br><span> void test_probe_timest=
amp_in_window(void **state);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+void test_probe_connect_lifetime(void **state);</span><br><span> <=
/span><br><span> void test_probe_request_check_valid(void **state);</span><=
br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/1752?usp=3Demail">change 1752</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/1752?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Id74cfae7e9d69029d2ddbf635ee85a2a6cedc=
3d8 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1752 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 35 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf =
Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--eDyUlM4+uuY=--


--===============5689223001406764390==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5689223001406764390==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5689223001406764390==--

