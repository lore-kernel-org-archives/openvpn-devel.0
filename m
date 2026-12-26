Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5948606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KsHo+mpX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=M2DvE7hJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=heGBZ23m;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=N2etXqV8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=SZVxVGuXHsZ16ghEzqrWQ4PfFRdXvD2B7Ts19XhP0RY=; b=KsHo+mpXl/boHJ2DEep38myrS3
	Gp0b1FiDmSJrijNNSllfLWRH6Xrl6HSRQLxtp2uUKewrYdDRWFKfOE7giFaJMpIV5RbHkCofIFxSQ
	rS3fWIXzxLSkyFqSAtr3Q3pCgLjxEd1YY/tWvnweAVhYcx9uCzmXRpKg/IrUq3o6Difg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhQtU-000000006kV-1kJA;
	Sat, 26 Dec 2026 12:29:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhQtT-000000006kF-1VY5
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:29:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KALh7PGcQuPYamzZnMyCXAhr87//QB9y+oJBWvRmalk=; b=M2DvE7hJ9pumh5ToCo1PEK3dx9
 oYcfVFFmJe6XgLm2k5hTVMEk4yWtDc6ItC8nwD5YEDNT6rlAB2yv9yI7eVds58VvGnU/UWY/JvwuK
 XSENcuGF4ZinY+aqSKmtsdQYtLu4yk9q9IyswG8MfURlkbi++Ueu6d/+6nBThaZ81vXQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KALh7PGcQuPYamzZnMyCXAhr87//QB9y+oJBWvRmalk=; b=heGBZ23mpzk5FjLc5rbKCTSL4r
 AlmUS1OtJ2xfj4plJ3r0UgV+tXFFoZ9IxFMDVh4ejw+2wytOqXti4AMzUGJTtaLifGmINZzliMW1J
 HiH6cgFy98siMgjmazaq7ZhnXRnQBc0qnRDbu/wB9oc8tUvvf4YJQkGhY38c2J2y8CvM=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhQtS-000000006cf-0NfI for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:29:03 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so29104595e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 04:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798288135; x=1798892935; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KALh7PGcQuPYamzZnMyCXAhr87//QB9y+oJBWvRmalk=;
 b=N2etXqV83MKz3sOoxQ/HmY1YNDYq25Wf9GeDwVBShs2ZckyOcB5V14/PFDDkUA9dbT
 UmJrc4b/HFY91HcUnU2uxSnj3RFHEqXSrijy5mZMhc0Nb0bv0csl5PN2hfQYUUFJK7nu
 PlUBacjbZA6RCLIQKQTqAScikeQb/doqc3mxsBEVw+OLJBjGzXGFnqbXIqDSsdWpUSUN
 eIiVoe/rCED8BULnmgmaDKf3CfS9k5EeZ1MsHSf2TIRnk7jEmiD0YVW5Lyw/ZC4dOwmm
 mbFOHmxUIx42w+o8sxf91fafta4sQNyJsJOuxN5E0DsIVeVTOMoMQ21P2E8UlapZyKmd
 n5tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798288135; x=1798892935;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KALh7PGcQuPYamzZnMyCXAhr87//QB9y+oJBWvRmalk=;
 b=pVKzOtkVcUGOi8Bin56+qyHVaC3MZAhCr0FPGHDSiy5ceRN0P97A7KWpFLZaad1xVx
 cwtDiAquVgedx+DPKAp6AtW9tEy4JcicF3w4AUSX3PT2nMzB9z8ZoX8PD5XDZLPjaJ2w
 pO/SdlYLoYfl75+sb0Pt6NqnQYyKo377WwNmqXnUhssUlk/vuFmLTbRCmgyq/JwGA1d5
 r6OqfPA3HsfI0tso+9C7T4sXdc3tBlm/ickvlel6FWALXRymlh71XGjAMRy8O9BHFwMb
 zDJqvEdV9wMNzaCGl+f5LvgqDkbbBwbM2yNEU7AHu8+o5HH2BkOD9HWLpwbnR57eIO+S
 JeeQ==
X-Gm-Message-State: AB4q+uG1geQHmkMbnMsPMTrZoPbQMdykgNKcPj932sARYBMwjQ0yWdTe
 4dZV9FcKOwkQSChamGvChK2Hos/CAXOKB7PzZv5+GLKdGcs31UxgCSWLli1P9VZMZ3CKdIg9yjp
 dGTKvuUmhwC2JVnnN7eayaN49hB56Ic4XEVsd4fmdkJwhuJZEV/SAF6dWxHPHLOxXtNTyMWqK2M
 Xs3nIxSQ==
X-Gm-Gg: AZFdTZf+PUSCkV8sU1/PQC25oYVkYUBBs5rBLQFJrVhPPN3XtksfuIHVAPX+pKFN00S
 CVCKAiSohaj0sbx3hUCXoBDXOT4ktyCqtz3DfhJ5REzT55svQnfoQqgn3Lt4/aREaX4HlOZqm1v
 BfsYCY9+dIOh7I9PYijjOAGgfVuDk1rZSDMu5TT04iekMaqG1hfgSP0yUUhfynuKdu7/UMBjfpy
 pXO+6ycDe2W+PA3TwX49ipBHWjTVco+vv1wXx7i9fG82hr0OE+QSPLP5TIpZDPds6P9hc+SkkLR
 163Te+ereD4nu1/Mrqwa7nIdLv9HmcxaSrgeM0Ezgq0JsTKbAEnq8YDEm8MMrLn3N1nGGQ4SEMX
 NXIR6m5p9O0IJvjEvYkbuUaAHxqRFmCi3wQi5g5OhGUsAgE+CtEn7OhDBc+NU0+9IZ5Ka/hic0q
 ppIDviz8qpPFag7NQA02udtXs8OKxeQEiPzvFKokIy99JGqRpp0IhzQrRDi4Wl2lSgKzbik2xPQ
 N53KY9/p+twCjvTyRBwjumZG5NMLlr7699rNn5rnUMK0n85duLt1YPSfs9ekfIXnXHZKxYzBxAv
 7JW/sployCyX0AEdoH1y0FcwIv9OP/s0rXt1qWiZNAWUUQnYBN0tlHNnmbFSYDKzQ3FIa1MbbLe
 TSSKllF6Yj5oJUKW1FqVpDLCYHimVmQosQTrlr3ktPCTZ1xQGKUJiwVCKXO67drqQ5kcG26F8q5
 gkKFanmeMgVbJ7F06QF646GWIL3qikAIt9ZYQ44uw=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:b730:83b7 with SMTP id
 5b1f17b1804b1-4bdcf891a75mr241909205e9.5.1798288135367; 
 Sat, 26 Dec 2026 04:28:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f95dcsm574080935e9.7.2026.12.26.04.28.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:28:55 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 12:28:54 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I188e249878c723991c84832073c6bb25d1d0d08e
X-Gerrit-Change-Number: 2491
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2491?usp=email>
X-Gerrit-Commit: 720fd3fac5e461ce663ec5dbb476ceefb856c172
References: <gerrit.1798288133000.I188e249878c723991c84832073c6bb25d1d0d08e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTMzMDAwLkkxODhlMjQ5ODc4YzcyMzk5MWM4NDgzMjA3M2M2YmIyNWQxZDBkMDhlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <95f82f4e1aa5b43b163b64add4edbac84720d379-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhQtS-000000006cf-0NfI
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: socks: do not use
 the leading digits of a service name as port
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?= via
 Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: camilomendoza.dev@outlook.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6018166705557408617=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6018166705557408617==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="XctssazkPhI="; charset=UTF-8

--XctssazkPhI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2491?usp=3Demail

to review the following change=2E
=


Change subject: socks: do not use the leading digits of a service name as=
 port
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

socks: =
do not use the leading digits of a service name as port

port_from_servname=
() used atoi() and only looked up the name of the
service if the result was=
 not a valid port=2E atoi() stops at the first
character that is not a digi=
t, so "--remote host 1194abc tcp" with a
SOCKS proxy connected to port 1194=
, and a service name that starts
with a digit was never looked up: "9pfs" b=
ecame port 9, although it is
port 564 in the services database=2E Without a=
 proxy getaddrinfo()
refuses the first one and looks up the second one=2E

=
Use the number only if the whole string is a number, and look up the
name o=
therwise=2E A port with trailing whitespace in quotes ("1194 ") is
not acce=
pted any more, which is also what getaddrinfo() does=2E

Tested with a smal=
l SOCKS proxy that logs the port: 2 of 8 checks failed
before, none with th=
e change=2E

Assisted-by: Claude Code:claude-opus-5-6
Change-Id: I188e24987=
8c723991c84832073c6bb25d1d0d08e
Signed-off-by: Camilo Andr=C3=A9s Mendoza P=
ava <camilomendoza=2Edev@outlook=2Ecom>
Co-Authored-By: Claude Opus 5=2E6 <=
noreply@anthropic=2Ecom>
Claude-Session: https://claude=2Eai/code/session_0=
194Lx4Qj2w4EgeFxwakRVsr
---
M src/openvpn/socks=2Ec
1 file changed, 4 inser=
tions(+), 4 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/o=
penvpn refs/changes/91/2491/1

diff --git a/src/openvpn/socks=2Ec b/src/ope=
nvpn/socks=2Ec
index ad79add=2E=2E35f91b1 100644
--- a/src/openvpn/socks=2E=
c
+++ b/src/openvpn/socks=2Ec
@@ -43,6 +43,7 @@
 #include "misc=2Eh"
 #incl=
ude "proxy=2Eh"
 #include "forward=2Eh"
+#include "options_util=2Eh"
 
 #in=
clude "memdbg=2Eh"
 
@@ -313,11 +314,10 @@
 static int
 port_from_servname(=
const char *servname)
 {
-    int port =3D 0;
-    port =3D atoi(servname);=

-    if (port > 0 && port < 65536)
+    if (valid_integer(servname, true))=

     {
-        return port;
+        int port =3D positive_atoi(servname,=
 D_LINK_ERRORS);
+        return (port < 65536) ? port : 0;
     }
 
     c=
onst struct servent *service =3D getservbyname(servname, NULL);

-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2491?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I188e249878c723991c84832073=
c6bb25d1d0d08e
Gerrit-Change-Number: 2491
Gerrit-PatchSet: 1
Gerrit-Owner: =
Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-=
Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-deve=
l <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>

--XctssazkPhI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Camilo Andr=C3=A9s Mendoza Pa=
va would like Arne Schwabe to <strong>review</strong> this change=2E
</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2491?usp=3Demail">Vi=
ew Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">socks: do not use the leading digits of a se=
rvice name as port<br><br>port_from_servname() used atoi() and only looked =
up the name of the<br>service if the result was not a valid port=2E atoi() =
stops at the first<br>character that is not a digit, so &quot;--remote host=
 1194abc tcp&quot; with a<br>SOCKS proxy connected to port 1194, and a serv=
ice name that starts<br>with a digit was never looked up: &quot;9pfs&quot; =
became port 9, although it is<br>port 564 in the services database=2E Witho=
ut a proxy getaddrinfo()<br>refuses the first one and looks up the second o=
ne=2E<br><br>Use the number only if the whole string is a number, and look =
up the<br>name otherwise=2E A port with trailing whitespace in quotes (&quo=
t;1194 &quot;) is<br>not accepted any more, which is also what getaddrinfo(=
) does=2E<br><br>Tested with a small SOCKS proxy that logs the port: 2 of 8=
 checks failed<br>before, none with the change=2E<br><br>Assisted-by: Claud=
e Code:claude-opus-5-6<br>Change-Id: I188e249878c723991c84832073c6bb25d1d0d=
08e<br>Signed-off-by: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Ed=
ev@outlook=2Ecom&gt;<br>Co-Authored-By: Claude Opus 5=2E6 &lt;noreply@anthr=
opic=2Ecom&gt;<br>Claude-Session: https://claude=2Eai/code/session_0194Lx4Q=
j2w4EgeFxwakRVsr<br>---<br>M src/openvpn/socks=2Ec<br>1 file changed, 4 ins=
ertions(+), 4 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font=
-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/91/2491/1</pre><pre style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/=
src/openvpn/socks=2Ec b/src/openvpn/socks=2Ec</span><br><span>index ad79add=
=2E=2E35f91b1 100644</span><br><span>--- a/src/openvpn/socks=2Ec</span><br>=
<span>+++ b/src/openvpn/socks=2Ec</span><br><span>@@ -43,6 +43,7 @@</span><=
br><span> #include &quot;misc=2Eh&quot;</span><br><span> #include &quot;pro=
xy=2Eh&quot;</span><br><span> #include &quot;forward=2Eh&quot;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#include &quot;options_util=2Eh&=
quot;</span><br><span> </span><br><span> #include &quot;memdbg=2Eh&quot;</s=
pan><br><span> </span><br><span>@@ -313,11 +314,10 @@</span><br><span> stat=
ic int</span><br><span> port_from_servname(const char *servname)</span><br>=
<span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int port =
=3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    port =3D at=
oi(servname);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (=
port &gt; 0 &amp;&amp; port &lt; 65536)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (valid_integer(servname, true))</span><br><span>=
     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        return =
port;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        int po=
rt =3D positive_atoi(servname, D_LINK_ERRORS);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        return (port &lt; 65536) ? port : 0;</sp=
an><br><span>     }</span><br><span> </span><br><span>     const struct ser=
vent *service =3D getservbyname(servname, NULL);</span><br></pre><p>To view=
, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2491?usp=3Dem=
ail">change 2491</a>=2E To unsubscribe, or for help writing mail filters, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settin=
gs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><=
div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActio=
n"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2491?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div=
></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </div>
=
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"d=
isplay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ger=
rit-Change-Id: I188e249878c723991c84832073c6bb25d1d0d08e </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2491 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc254=
9=2Eorg&gt; </div>

</body></html>
--XctssazkPhI=--


--===============6018166705557408617==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6018166705557408617==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6018166705557408617==--

