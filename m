Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE35C606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Mq3h8r+U;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XkiSQxVF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YV5uwfQE;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EREWAVfD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=08Dr9whx4DU1LXmgOj5gfrkjcdfKy+1OqQQ+/2G/Cuo=; b=Mq3h8r+UWw+WkvQehfiCNl9oC3
	jiUgNHecP/H/3xKsI7U817rtNZmYKngqpU0oyD6ViCLpuyh7ADPOhSDJLSo+6N7PFLTcKQQxxF7IK
	VzkHe9Obin2mSt9MFYYfm/z0MmFD+23j43SsVU4wGJRD2tCevxMJmLNiZez1eYi0zPuI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg3KI-000000006HJ-3R9b;
	Tue, 22 Dec 2026 17:07:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg3KH-000000006Gz-04th
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:07:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RtECbX6EW7bbOnVp5b60hWpDMIjiy2VRLUfGufi4qz8=; b=XkiSQxVFMUqpxU17mN9gv7OxJw
 Y8iCeIson+tl15LoD2NLqxMNullxb3z5v3xkvQTeJ6nyX/j1N8ZycI2a4dhgBueEJpmE9RwP7DYYO
 POZ6x/QPAJyb3KNDwnhXwVfpoV/T6xO3AMO5KBwmC1sIxDqQoP0XDlX8WFXIKXBM9G80=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RtECbX6EW7bbOnVp5b60hWpDMIjiy2VRLUfGufi4qz8=; b=YV5uwfQEbxgMrp/4MzSlvV7+hL
 XTEi+EEPHoTBkvjLvKMgpeC6Dn7nWuxaAuuPjlrKuRNjpyQXYSEQ+oQbmVxHzd6JTpV4AqLAnQWVN
 zYBuLl///tFNe+kn5FarR/DkdpmdkEZyWAwhpHiakaHYQdj3hXQ8pKnY2UBMSWuV2hMI=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg3KF-000000007Fi-1B4r for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:07:00 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4ec69f21c42so727461f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 09:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797959213; x=1798564013; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RtECbX6EW7bbOnVp5b60hWpDMIjiy2VRLUfGufi4qz8=;
 b=EREWAVfDPegQxLCm0gNMBtsxh0P0m1Nl1fj4zrHyp+HJLBAy9eDrS7kaEM6TN07pcd
 s4AdYkfFIDzNTdok2PECOz3By5yOyqnrdrLpXnsQ7to2vtW1UvX0eb3MYuzNLd4fQnuz
 1c/yPQecvnbYBPcPfrfgXBVejkO8D4x4Ep7YlfN0ll6wS+Qrilky9JYpFAfaCWqKQI9P
 DTCX7IqHW+hsr29yr1gThJ1IsBA2ktWzz9P7v49l6t/GX7zzI+n671ngIvM3xDiomZtW
 VFC+9ZRWRb4Udun9G5zvdehgLmjTCGZ6H4dPSQ52rZSP4cmUOOcy2dKlutYIornnpwVT
 BPpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797959213; x=1798564013;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=RtECbX6EW7bbOnVp5b60hWpDMIjiy2VRLUfGufi4qz8=;
 b=yTHP6wXnM7SNIYwifDTQC4tPBOM5cgpfE0aLkxJ71GZEXx03Mr3mEy07Juk1e0hZOh
 Gm//IgS79NgH7iAov7eVJgsJd8+6LFi8e05WSirtvk/1FvXtRNus1BFMT260Q9kQtSWg
 DP4pfdkbLjqi3XZPPwNafAqjI+AJ3RnRuONQv8FVl6QVh2GF5s75WnjE2jRjKuLIIyUh
 tYTmsP1h5roKznHTJHdUzjiC2vr8P7VLWpqIDKeUeYCIcU9m/CohQa/CMk2N61Id4hqI
 jFBiKxgSiGb4u+/ezEw+I19cedfRpb6NlWuJCHDGIhsFakfXelHBKxooOla7SWlmnHFP
 VrcA==
X-Gm-Message-State: AB4q+uHOnAVc5nsbMBPjip8KwZlJ5C4viYYZlIdK/+pcuxEgvttUMsAR
 HQw2OucCjCflkSuOPtaJR/hYuxBKArpA7nknsTvt8IpIYglgzdLc+YtwvS3mR3plCPBZ2ttzSWI
 dRJfNjSHCM+IqUlzFHG9RXrmJEslvfKv2dzs3cLFQVqgbibcZLQgo68GVCbVRTfHn3e/1
X-Gm-Gg: AZFdTZcfsA7bXycRFBchtaxvDU1O4w/kLhsQtynvEBO/UySp/PamqkNsRSLWVtmkroK
 GwH9O1fwPArVa6X0TLEq+thaX1s7Xfh6cke93PpFu+cJMA6KWqwCiZE2IicRKfKJQqiijsVCI9z
 YGhBVIPpjR+6UvKXztwi8cuUrDTu6l1YEEmjvz4ZaCLiMjFwf+hSzkdQWHVrXnNWCXP57RUufDo
 YBTEeKwEJu0FGE6WYN34Y0ro0M/HhI7wC6rC98mL9y3KIqJrBZQamkTIuKn0HGm//+n0LVZmXKF
 2NDG5plQSV+QSAo6nwkgpc3NplO1DGXAsWyIjsfKZNgrE79C2ytNMqyp/gP9YT0honrSsFlsjdq
 Lt2a2dZWar6yHliVh1pOcQ2PpkVUtO3VeL/ye1pNCgyF56DrAldWiTNXSiuzIaIxEizLybiFClv
 1kKA/efL1A7wwNwXQZvhh99QbCJBhWN+SqnpBmt425GLy6xnameDUwDDEBfqxs3tTCndZQNyGQS
 9Uuyzd2p9noVwR0So+0aarWauX6N/wg+XIlZi5eoPhNQjct3aDM6KPGDzGsHk20PfjGQHpedTHL
 QQ0H8HKjGbStqBrvx9DCkybcT177NX8frGZcFCLor1K6P9Y4vZ2vhMHRnr5VdfMeuDxGtNn2/H5
 z+Ea9HuwuaYCKQgW9l/Qnteg29kjBIn2VKXaEEIx/CRYD9ejd/EPrnpGTBkzjzS+wG9i0/G9kB+
 VAqs4IZJ5VaDuu2LelWOF6aNgz3emKtXUohGsP1w==
X-Received: by 2002:a05:6000:41de:b0:4ef:fb02:7133 with SMTP id
 ffacd0b85a97d-4effb7a2434mr5873725f8f.1.1797959212253; 
 Tue, 22 Dec 2026 09:06:52 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef133a58cesm25343939f8f.17.2026.12.22.09.06.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:06:51 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 17:06:45 +0000
To: Ralf Lici <ralf@mandelbit.com>,
	Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 34
X-Gerrit-Change-Id: Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8
X-Gerrit-Change-Number: 1752
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1752?usp=email>
X-Gerrit-Commit: f0483dac3b0afa17994495dc500b631659c5dd4f
In-Reply-To: <gerrit.1782719911000.Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8@gerrit.openvpn.net>
References: <gerrit.1782719911000.Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklkNzRjZmFlN2U5ZDY5MDI5ZDJkZGJmNjM1ZWU4NWEyYTZjZWRjM2Q4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4e952e23aed0af1036683b8a9ddbfe3988e59104-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg3KF-000000007Fi-1B4r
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
Content-Type: multipart/mixed; boundary="===============8701510742973020430=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8701510742973020430==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="kdbDTSxzq0U="; charset=UTF-8

--kdbDTSxzq0U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici=2E

Hello Arn=
e Schwabe, Ralf Lici, 

I'd like you to reexamine a change=2E Please visit
=

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752?usp=3Demail

to look a=
t the new patch set (#34)=2E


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
h://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/52/1752/34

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
index 0a9b563=2E=2Ea26ce92 100644
--- a/src/openvpn/options=2Ec
=
+++ b/src/openvpn/options=2Ec
@@ -504,6 +504,8 @@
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
@@ -837,6 +839,9 @@
     o->route_delay_window =3D 30;
     o->resolv=
e_retry_seconds =3D RESOLV_RETRY_INFINITE;
     o->server_probe_latency_mar=
gin =3D -1;
+    o->server_probe_reply_max_latency_diff =3D 10;
+    o->ser=
ver_probe_reply_weight =3D 50;
+    o->server_probe_reply_priority =3D 100;=

     o->resolve_in_advance =3D false;
     o->proto_force =3D -1;
     o->=
occ =3D true;
@@ -1957,6 +1962,9 @@
         MUST_BE_UNDEF(duplicate_cn, "d=
uplicate-cn");
         MUST_BE_UNDEF(cf_max, "connect-freq");
         MUS=
T_BE_UNDEF(cf_per, "connect-freq");
+        MUST_BE_UNDEF(server_probe_rep=
ly_max_latency_diff, "server-probe-reply");
+        MUST_BE_UNDEF(server_p=
robe_reply_weight, "server-probe-reply");
+        MUST_BE_UNDEF(server_pro=
be_reply_priority, "server-probe-reply");
         MUST_BE_FALSE(options->s=
sl_flags
                           & (SSLF_CLIENT_CERT_NOT_REQUIRED | SSLF=
_CLIENT_CERT_OPTIONAL),
                       "verify-client-cert");
@@ -4=
967,6 +4975,27 @@
         }
         options->server_probe =3D true;
     =
}
+    else if (streq(p[0], "server-probe-reply") && p[1] && !p[4])
+    {
=
+        VERIFY_PERMISSION(OPT_P_GENERAL);
+        int diff;
+        int =
weight =3D options->server_probe_reply_weight;
+        int priority =3D op=
tions->server_probe_reply_priority;
+        if (!atoi_constrained(p[1], &d=
iff, "server-probe-reply max-latency-diff", 0, UINT16_MAX,
+               =
               msglevel)
+            || (p[2]
+                && !atoi_co=
nstrained(p[2], &weight, "server-probe-reply weight", 0, UINT16_MAX,
+     =
                                msglevel))
+            || (p[3]
+         =
       && !atoi_constrained(p[3], &priority, "server-probe-reply priority",=
 0, UINT16_MAX,
+                                     msglevel)))
+        =
{
+            goto err;
+        }
+        options->server_probe_reply_ma=
x_latency_diff =3D (uint16_t)diff;
+        options->server_probe_reply_wei=
ght =3D (uint16_t)weight;
+        options->server_probe_reply_priority =3D=
 (uint16_t)priority;
+    }
     else if (streq(p[0], "nice") && p[1] && !p=
[2])
     {
         VERIFY_PERMISSION(OPT_P_NICE);
diff --git a/src/openvp=
n/options=2Eh b/src/openvpn/options=2Eh
index 3612ab8=2E=2E2daf29c 100644
-=
-- a/src/openvpn/options=2Eh
+++ b/src/openvpn/options=2Eh
@@ -345,6 +345,1=
1 @@
     bool server_probe;               /* client: probe remotes (--serv=
er-probe) and connect best-first */
     int server_probe_latency_margin; /=
* --server-probe max-latency-diff in ms, or -1 */
 
+    /* server: what we=
 advertise in probe replies (--server-probe-reply) */
+    uint16_t server_=
probe_reply_max_latency_diff;
+    uint16_t server_probe_reply_weight;
+   =
 uint16_t server_probe_reply_priority;
+
     bool mlock;
 
     int keepal=
ive_ping; /* a proxy for ping/ping-restart */
diff --git a/src/openvpn/opti=
ons_show=2Ec b/src/openvpn/options_show=2Ec
index 0296fc7=2E=2E4bd7a34 1006=
44
--- a/src/openvpn/options_show=2Ec
+++ b/src/openvpn/options_show=2Ec
@@=
 -195,6 +195,9 @@
     SHOW_INT(cf_per);
     SHOW_INT(cf_initial_max);
   =
  SHOW_INT(cf_initial_per);
+    SHOW_INT(server_probe_reply_max_latency_di=
ff);
+    SHOW_INT(server_probe_reply_weight);
+    SHOW_INT(server_probe_r=
eply_priority);
     SHOW_UINT(max_clients);
     SHOW_INT(max_routes_per_c=
lient);
     SHOW_STR(auth_user_pass_verify_script);
diff --git a/src/openv=
pn/probe=2Ec b/src/openvpn/probe=2Ec
index d4b3002=2E=2E2460b6b 100644
--- =
a/src/openvpn/probe=2Ec
+++ b/src/openvpn/probe=2Ec
@@ -164,6 +164,16 @@
  =
   return diff <=3D window_secs;
 }
 
+uint16_t
+probe_connect_lifetime(con=
st struct probe_request *req, int handwindow)
+{
+    if (req->flags & PROB=
E_REQUEST_FLAG_PROBE_ONLY)
+    {
+        return 0;
+    }
+    return (ui=
nt16_t)min_int(handwindow, UINT16_MAX);
+}
+
 bool
 probe_reply_answers(con=
st struct probe_reply *reply, const struct openvpn_sockaddr *from,
        =
             uint64_t request_id, const struct openvpn_sockaddr *dest)
diff=
 --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
index 8c065f19=2E=2E=
bbde142 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@@ -=
188,6 +188,17 @@
  * budget the server keeps for stale requests=2E */
 #def=
ine PROBE_TIMESTAMP_WINDOW 60
 
+/**
+ * The connect_lifetime to answer a p=
robe request with: how long the session id
+ * of the reply is good for as =
the cookie of the three-way handshake, which is
+ * at least the --hand-win=
dow (see check_session_hmac_and_pkt_id())=2E
+ *
+ * @param req         the=
 probe request
+ * @param handwindow  our --hand-window, in seconds
+ * @re=
turn the lifetime in seconds, 0 if the client only probes
+ */
+uint16_t pr=
obe_connect_lifetime(const struct probe_request *req, int handwindow);
+
 s=
truct openvpn_sockaddr;
 
 /**
diff --git a/tests/unit_tests/openvpn/test_p=
kt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec
index fd9a791=2E=2Eebfb4f99 =
100644
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/o=
penvpn/test_pkt=2Ec
@@ -1263,6 +1263,7 @@
         cmocka_unit_test(test_pr=
obe_request_find_missing),
         cmocka_unit_test(test_probe_request_fin=
d_reply_tlv),
         cmocka_unit_test(test_probe_timestamp_in_window),
+ =
       cmocka_unit_test(test_probe_connect_lifetime),
         cmocka_unit_=
test(test_probe_request_check_valid),
         cmocka_unit_test(test_probe_=
request_check_stale),
         cmocka_unit_test(test_probe_request_check_no=
_request),
diff --git a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/uni=
t_tests/openvpn/test_probe=2Ec
index adc4cb5=2E=2E5eac37b 100644
--- a/test=
s/unit_tests/openvpn/test_probe=2Ec
+++ b/tests/unit_tests/openvpn/test_pro=
be=2Ec
@@ -521,6 +521,19 @@
     assert_false(probe_timestamp_in_window(UIN=
T64_MAX, now_secs, window));
 }
 
+/* The reply is good for the --hand-wind=
ow, as far as the field goes, but a
+ * client that only probes gets 0=2E *=
/
+void
+test_probe_connect_lifetime(void **state)
+{
+    struct probe_req=
uest req =3D { 0 };
+    assert_int_equal(probe_connect_lifetime(&req, 60),=
 60);
+    assert_int_equal(probe_connect_lifetime(&req, 100000), UINT16_MA=
X);
+
+    req=2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY;
+    assert_int_e=
qual(probe_connect_lifetime(&req, 60), 0);
+}
+
 /* A well-formed request w=
ith a timestamp inside the window=2E */
 void
 test_probe_request_check_val=
id(void **state)
diff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/tes=
ts/unit_tests/openvpn/test_probe=2Eh
index 8558dc6=2E=2Ecadb5e2 100644
--- =
a/tests/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit_tests/openvpn/te=
st_probe=2Eh
@@ -61,6 +61,7 @@
 void test_probe_request_find_reply_tlv(void=
 **state);
 
 void test_probe_timestamp_in_window(void **state);
+void test=
_probe_connect_lifetime(void **state);
 
 void test_probe_request_check_val=
id(void **state);
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/1752?usp=3Demail
To unsubscribe, or for help writing mail filters, =
visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTy=
pe: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change=
-Id: Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8
Gerrit-Change-Number: 1752
G=
errit-PatchSet: 34
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerri=
t-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf=
 Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Ge=
rrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--kdbDTSxzq0U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici=2E </p>
<p>Lev Stipakov <stro=
ng>uploaded patch set #34</strong> to this change=2E</p><p><a href=3D"https=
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
nvpn refs/changes/52/1752/34</pre><pre style=3D"font-family: monospace,mono=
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
pan>index 0a9b563=2E=2Ea26ce92 100644</span><br><span>--- a/src/openvpn/opt=
ions=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -=
504,6 +504,8 @@</span><br><span>     &quot;--learn-address cmd : Run comman=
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
ast activity timestamp\n&quot;</span><br><span>@@ -837,6 +839,9 @@</span><b=
r><span>     o-&gt;route_delay_window =3D 30;</span><br><span>     o-&gt;re=
solve_retry_seconds =3D RESOLV_RETRY_INFINITE;</span><br><span>     o-&gt;s=
erver_probe_latency_margin =3D -1;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    o-&gt;server_probe_reply_max_latency_diff =3D 10;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    o-&gt;server_probe_rep=
ly_weight =3D 50;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  o-&gt;server_probe_reply_priority =3D 100;</span><br><span>     o-&gt;res=
olve_in_advance =3D false;</span><br><span>     o-&gt;proto_force =3D -1;</=
span><br><span>     o-&gt;occ =3D true;</span><br><span>@@ -1957,6 +1962,9 =
@@</span><br><span>         MUST_BE_UNDEF(duplicate_cn, &quot;duplicate-cn&=
quot;);</span><br><span>         MUST_BE_UNDEF(cf_max, &quot;connect-freq&q=
uot;);</span><br><span>         MUST_BE_UNDEF(cf_per, &quot;connect-freq&qu=
ot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        MUST_B=
E_UNDEF(server_probe_reply_max_latency_diff, &quot;server-probe-reply&quot;=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        MUST_BE_U=
NDEF(server_probe_reply_weight, &quot;server-probe-reply&quot;);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        MUST_BE_UNDEF(server_p=
robe_reply_priority, &quot;server-probe-reply&quot;);</span><br><span>     =
    MUST_BE_FALSE(options-&gt;ssl_flags</span><br><span>                   =
        &amp; (SSLF_CLIENT_CERT_NOT_REQUIRED | SSLF_CLIENT_CERT_OPTIONAL),<=
/span><br><span>                       &quot;verify-client-cert&quot;);</sp=
an><br><span>@@ -4967,6 +4975,27 @@</span><br><span>         }</span><br><s=
pan>         options-&gt;server_probe =3D true;</span><br><span>     }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if (streq(p[0],=
 &quot;server-probe-reply&quot;) &amp;&amp; p[1] &amp;&amp; !p[4])</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        VERIFY_PERMISSION(OPT_P_GENERAL);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        int diff;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        int weight =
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
options=2Eh</span><br><span>index 3612ab8=2E=2E2daf29c 100644</span><br><sp=
an>--- a/src/openvpn/options=2Eh</span><br><span>+++ b/src/openvpn/options=
=2Eh</span><br><span>@@ -345,6 +345,11 @@</span><br><span>     bool server_=
probe;               /* client: probe remotes (--server-probe) and connect =
best-first */</span><br><span>     int server_probe_latency_margin; /* --se=
rver-probe max-latency-diff in ms, or -1 */</span><br><span> </span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    /* server: what we advertise =
in probe replies (--server-probe-reply) */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    uint16_t server_probe_reply_max_latency_diff;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint16_t server_pr=
obe_reply_weight;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  uint16_t server_probe_reply_priority;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span>     bool mlock;</span><br><span> </sp=
an><br><span>     int keepalive_ping; /* a proxy for ping/ping-restart */</=
span><br><span>diff --git a/src/openvpn/options_show=2Ec b/src/openvpn/opti=
ons_show=2Ec</span><br><span>index 0296fc7=2E=2E4bd7a34 100644</span><br><s=
pan>--- a/src/openvpn/options_show=2Ec</span><br><span>+++ b/src/openvpn/op=
tions_show=2Ec</span><br><span>@@ -195,6 +195,9 @@</span><br><span>     SHO=
W_INT(cf_per);</span><br><span>     SHOW_INT(cf_initial_max);</span><br><sp=
an>     SHOW_INT(cf_initial_per);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    SHOW_INT(server_probe_reply_max_latency_diff);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    SHOW_INT(server_probe_repl=
y_weight);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    SHOW_=
INT(server_probe_reply_priority);</span><br><span>     SHOW_UINT(max_client=
s);</span><br><span>     SHOW_INT(max_routes_per_client);</span><br><span> =
    SHOW_STR(auth_user_pass_verify_script);</span><br><span>diff --git a/sr=
c/openvpn/probe=2Ec b/src/openvpn/probe=2Ec</span><br><span>index d4b3002=
=2E=2E2460b6b 100644</span><br><span>--- a/src/openvpn/probe=2Ec</span><br>=
<span>+++ b/src/openvpn/probe=2Ec</span><br><span>@@ -164,6 +164,16 @@</spa=
n><br><span>     return diff &lt;=3D window_secs;</span><br><span> }</span>=
<br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+uint16_t=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_connect_lifet=
ime(const struct probe_request *req, int handwindow)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    if (req-&gt;flags &amp; PROBE_REQUEST_FLAG_PROBE_ONLY)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        return 0;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    return (uint16_t)min_int(handwindow, UINT16_MA=
X);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> bool</span><br><=
span> probe_reply_answers(const struct probe_reply *reply, const struct ope=
nvpn_sockaddr *from,</span><br><span>                     uint64_t request_=
id, const struct openvpn_sockaddr *dest)</span><br><span>diff --git a/src/o=
penvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>index 8c065f19=2E=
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
div style=3D"display:none"> Gerrit-PatchSet: 34 </div>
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
--kdbDTSxzq0U=--


--===============8701510742973020430==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8701510742973020430==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8701510742973020430==--

