Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89927606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YzSuREut;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=R+18+Zo/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=juHBhAsk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gsF5AeY+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=JbRU+3UEIki99TAbBU48YB7GyotvxG7sE5klNKVnUMQ=; b=YzSuREutrsZ5302xu3Kh5Or1zG
	ZwHca6GNMxAxHL2DwQwABgcyWzt3Kono57+AxS9r3xyld0x7j7n3p09RUEkw66C1bT5mi5FO/Aw/E
	FTKg2/4E0UBOCxI0qjlj1aPb2RiVJcUZoBjdiGUOTQfhniDOLVmbObhvKaSXq6PBx62c=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY4uF-000000002gR-3HfY;
	Mon, 30 Nov 2026 17:11:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY4uE-000000002gH-3acz
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:11:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ufBhbhko0gVAWikQIGGUXzqIpoB/GL2R8w9ROvAxL+w=; b=R+18+Zo/jTP0+Q0VAYswpz92Ae
 VLN4ZUp51VNDijfIyYfWHwAwVTeGQFbf2JLCj6NNY6cy0K8xtLbuIZqBIh/OLetkIssacxH2ZYv4N
 57DmISE9v9c4r8fY1gU+C2Oi9HSLgN5Hpw7XlKJ+X4vL43GLpiz2Abs4UvuwsFpSHmBY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ufBhbhko0gVAWikQIGGUXzqIpoB/GL2R8w9ROvAxL+w=; b=juHBhAskQF/XhptfD6Nh/2ZQ+Y
 PQog0I9UOOjRrB26SyjiHaTsSMjjU5qAwX/vlI6tiCDAPBpXsXsOMLmh4Sx4kaffTHPFG5RCcfbD1
 RJokkkXY7d/PlN1r1j6CKCgZEdYP9c7IHnGMDTIpYvD34YQXqTL+TrGvtImTLUALlKAs=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY4u8-0000000057M-0qU1 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:11:08 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso9603619f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 09:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796058657; x=1796663457; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ufBhbhko0gVAWikQIGGUXzqIpoB/GL2R8w9ROvAxL+w=;
 b=gsF5AeY+3LgbASZGi7H9f11qvhyvQlHwrviWVKbmGI0bRJ8KB7QdCPhdeFthEHSJhC
 fAYKx7KfWj7oOH3AnWj/SrWiPya07Zd0HttUJEIogdeWZNvTFWrPvI50QovNSRQ5LkyI
 qv3fJVxodnoVK76AwffIhXV8msedrVZYMre77DjRpzypPsf5z6DHPop0iG9z8qhDgZKg
 RtZbG9LaH5c1t7D5SoPQRZ9emrJ7F7nLl3Ext7pG9dMeetkLjrHtbqQ+YbYG9FkyLHUY
 VCZ9sFo858cJqIKqQq7zBJQPGxLzJKOiGnpvIs9QUt8fzXW2MB4wajLWmTGtA9sgPJx6
 BHyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058657; x=1796663457;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ufBhbhko0gVAWikQIGGUXzqIpoB/GL2R8w9ROvAxL+w=;
 b=ql7p225hi9VTenhSt2WWtCni9hnL00NLGEnJprQjAKdVEaQ2M2PZsQVJxN/VNgHE04
 3ll8ZQwJUvHjULCvUGJTsaYPcR3xGjTDrB6doBH8CbT2msk3o5cMiRQvPunUc8/Ny3pk
 QCo8zTRpPzDay0zVdZSxkoGxDiOLj4iYuDURudoSkoxO9QN5fIDcaCfsrigFB8PQ0m6W
 so6oMS6g42E1K4WXdNsY5LrliKCJRHfgRtQtc1STAAWiOzErBn/P4c4yuHSubJOJKws0
 ElOjYl/VnJ020vDo7XJ2pAoym5efYY0p/jb4HGX1CWXOldJNfu2EULkbDw1xfg8jUShG
 YJzg==
X-Gm-Message-State: APuU4Z/qgNs3nwLccfRk7cKCcm9Z8oM/fwlrOdtg7WX3DGTlMKUX3CWx
 uDhqpkUuPnZFXkxwMrXyaowNDcZaSh02BlWQgneWIKh9HnYuJs0BxMFpTCaC0bMKLQgDoQAP/ci
 NI6TpySnSIe+nzgbbtI8YvwX7xYIms6gWeVj4y0ft1Q7FSfrTX1zHHI3EvN/fJ8R6eMk/ns3hjz
 YSJD7C6w==
X-Gm-Gg: AZFdTZer3xRkFeW/QwknElkJHf0TGPJjuljb54vXS5103AAhYWNSCa3CbAkkt1sutcC
 KqsPoOOMfy1/m+BdFOIq8u6gwvOpINQISxslOcFTySonMRaCOTTr7fklqH4J0q2p2iG9KIt57EI
 lxSdhmrAY6Dn9HmtuJk9jdgqQyfPn+yNPhaNdj/H5lIPmlN4E2OTR1Gx2+DrkyKwCmTydlBeYLU
 Zlqhi5af0D1qFZ1L+ZXUCXTzI6zB9WBFcTKBcQmOqSmWMhKXoOswtEveP2QTNQh1LnNNJRT2rj5
 bTFmSDvuG2xXOVn8VcQc9uyoGlGwzdCG80+mxkeVs6MlddM5JRZPv3WDOVCMS71H8iCulsN1hVK
 ONgW81RBDXU5/ihqo/mdVMjnMNjm7HIOfCknjWiHY2ww2UxPVDKLbEqHetkx14tFCqzB1hlrnZi
 8jwvSGcTKNZH4/qErpuoPDLOLmtSRSSIByzy7LtA0ufo03l3bi21WQFDfmPjDfO7PcRNHR7iIxH
 TyNwB75MehEGxE/TWC8hv7mIMZIrRFMAmywt52+z5SDOAVJ98wBR+vELwpGJ/XNueeZ78PMnSxX
 WmccQfy9GczoY9446l7iWjydNLgUWC5LieDlVsBf9Lj1fRcgYgzzcOgs2wizuVtG5VnqnYLrDt8
 5+O3utRlAUgH/ePTMOLgF8kmBamI6f53q+wW7VgePKmfA1kKyDuuJtEiayxZG1uj3ehGCrW4j/m
 gqwt9IS2fC/Zrp5yQ=
X-Received: by 2002:a5d:5c05:0:b0:4b7:6ea2:472d with SMTP id
 ffacd0b85a97d-4b76ea247b3mr45773711f8f.7.1796058657314; 
 Mon, 30 Nov 2026 09:10:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b5f6sm61702936f8f.34.2026.11.30.09.10.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:10:56 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 17:10:56 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6
X-Gerrit-Change-Number: 2379
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2379?usp=email>
X-Gerrit-Commit: c8b1b2c23642c812a43a592d620d08c24d7897fc
References: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkllNWQyMDllMDViNjg4MmVmNjc5ZTVjNWQ5NTcxMWM4ZjQxNjUxNWQ2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <90539829f8742c0be42af2189fd93793d5490eca-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY4u8-0000000057M-0qU1
Subject: [Openvpn-devel] [S] Change in openvpn[master]: fdmisc: Avoid sign
 conversion warnings
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4565408255517354597=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4565408255517354597==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="vZn4jQi3WuI="; charset=UTF-8

--vZn4jQi3WuI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2379?usp=3Demail

to review the following change=2E
=


Change subject: fdmisc: Avoid sign conversion warnings
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

fdmisc: Avoid sign conversion w=
arnings

- ioctlsocket takes a long but at least MinGW
  defines the ioctl =
numbers as unsigned long,
  so a cast is required=2E
- it is unclear on whi=
ch system fdmisc=2Eh failed,
  so removing the pragma

Change-Id: Ie5d209e0=
5b6882ef679e5c5d95711c8f416515d6
Signed-off-by: Frank Lichtenheld <frank@li=
chtenheld=2Ecom>
---
M src/openvpn/fdmisc=2Ec
M src/openvpn/fdmisc=2Eh
2 fi=
les changed, 2 insertions(+), 20 deletions(-)



  git pull ssh://gerrit=2E=
openvpn=2Enet:29418/openvpn refs/changes/79/2379/1

diff --git a/src/openvp=
n/fdmisc=2Ec b/src/openvpn/fdmisc=2Ec
index e715964=2E=2Ee9d310f 100644
---=
 a/src/openvpn/fdmisc=2Ec
+++ b/src/openvpn/fdmisc=2Ec
@@ -31,18 +31,13 @@
=
 
 #include "memdbg=2Eh"
 
-#if defined(_WIN32) && (defined(__GNUC__) || de=
fined(__clang__))
-#pragma GCC diagnostic push
-#pragma GCC diagnostic igno=
red "-Wsign-conversion"
-#endif
-
 /* Set a file descriptor to non-blocking=
 */
 bool
 set_nonblock_action(socket_descriptor_t fd)
 {
 #ifdef _WIN32
  =
   u_long arg =3D 1;
-    if (ioctlsocket(fd, FIONBIO, &arg))
+    if (ioct=
lsocket(fd, (long)FIONBIO, &arg))
     {
         return false;
     }
@@ -=
55,10 +50,6 @@
     return true;
 }
 
-#if defined(_WIN32) && (defined(__GN=
UC__) || defined(__clang__))
-#pragma GCC diagnostic pop
-#endif
-
 /* Set =
a file descriptor to not be passed across execs */
 bool
 set_cloexec_actio=
n(socket_descriptor_t fd)
diff --git a/src/openvpn/fdmisc=2Eh b/src/openvpn=
/fdmisc=2Eh
index 15ee3cd=2E=2Eeac8075 100644
--- a/src/openvpn/fdmisc=2Eh
=
+++ b/src/openvpn/fdmisc=2Eh
@@ -35,11 +35,6 @@
 
 void set_cloexec(socket_=
descriptor_t fd);
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma G=
CC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#en=
dif
-
 static inline void
 openvpn_fd_set(socket_descriptor_t fd, fd_set *s=
etp)
 {
@@ -50,8 +45,4 @@
 }
 #undef FD_SET /* prevent direct use of FD_SET=
() */
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnosti=
c pop
-#endif
-
-#endif /* FD_MISC_H */
+#endif        /* FD_MISC_H */

-- =

To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail=

To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eo=
penvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Pro=
ject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie5d209e05b6882ef679e=
5c5d95711c8f416515d6
Gerrit-Change-Number: 2379
Gerrit-PatchSet: 1
Gerrit-O=
wner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@l=
ists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>

--vZn4jQi3WuI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">fdmisc: Avoid sign conversion warnings<br><br>- ioctlsocke=
t takes a long but at least MinGW<br>  defines the ioctl numbers as unsigne=
d long,<br>  so a cast is required=2E<br>- it is unclear on which system fd=
misc=2Eh failed,<br>  so removing the pragma<br><br>Change-Id: Ie5d209e05b6=
882ef679e5c5d95711c8f416515d6<br>Signed-off-by: Frank Lichtenheld &lt;frank=
@lichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/fdmisc=2Ec<br>M src/openvpn/=
fdmisc=2Eh<br>2 files changed, 2 insertions(+), 20 deletions(-)<br><br></pr=
e><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/ch=
anges/79/2379/1</pre><pre style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;"><span>diff --git a/src/openvpn/fdmisc=2Ec b/src/openvpn/f=
dmisc=2Ec</span><br><span>index e715964=2E=2Ee9d310f 100644</span><br><span=
>--- a/src/openvpn/fdmisc=2Ec</span><br><span>+++ b/src/openvpn/fdmisc=2Ec<=
/span><br><span>@@ -31,18 +31,13 @@</span><br><span> </span><br><span> #inc=
lude &quot;memdbg=2Eh&quot;</span><br><span> </span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-#if defined(_WIN32) &amp;&amp; (defined(__GNUC__) |=
| defined(__clang__))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
#pragma GCC diagnostic push</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /* Set a file descriptor =
to non-blocking */</span><br><span> bool</span><br><span> set_nonblock_acti=
on(socket_descriptor_t fd)</span><br><span> {</span><br><span> #ifdef _WIN3=
2</span><br><span>     u_long arg =3D 1;</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    if (ioctlsocket(fd, FIONBIO, &amp;arg))</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    if (ioctlsocket(fd, (long)FI=
ONBIO, &amp;arg))</span><br><span>     {</span><br><span>         return fa=
lse;</span><br><span>     }</span><br><span>@@ -55,10 +50,6 @@</span><br><s=
pan>     return true;</span><br><span> }</span><br><span> </span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-#if defined(_WIN32) &amp;&amp; (define=
d(__GNUC__) || defined(__clang__))</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-</span><br><span> /* Set a file descriptor to not be passed across execs=
 */</span><br><span> bool</span><br><span> set_cloexec_action(socket_descri=
ptor_t fd)</span><br><span>diff --git a/src/openvpn/fdmisc=2Eh b/src/openvp=
n/fdmisc=2Eh</span><br><span>index 15ee3cd=2E=2Eeac8075 100644</span><br><s=
pan>--- a/src/openvpn/fdmisc=2Eh</span><br><span>+++ b/src/openvpn/fdmisc=
=2Eh</span><br><span>@@ -35,11 +35,6 @@</span><br><span> </span><br><span> =
void set_cloexec(socket_descriptor_t fd);</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__cl=
ang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC dia=
gnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma G=
CC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span> static inline void</span><br><span> open=
vpn_fd_set(socket_descriptor_t fd, fd_set *setp)</span><br><span> {</span><=
br><span>@@ -50,8 +45,4 @@</span><br><span> }</span><br><span> #undef FD_SE=
T /* prevent direct use of FD_SET() */</span><br><span> </span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang=
__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagno=
stic pop</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-#endif /* FD_MISC_H */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#endif        /* FD_MISC_H */</span><br></pre>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/237=
9?usp=3Demail">change 2379</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2379?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchan=
ge </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div =
style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:=
none"> Gerrit-Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6 </div>
<=
div style=3D"display:none"> Gerrit-Change-Number: 2379 </div>
<div style=3D=
"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerr=
it-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--vZn4jQi3WuI=--


--===============4565408255517354597==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4565408255517354597==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4565408255517354597==--

