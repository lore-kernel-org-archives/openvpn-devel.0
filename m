Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F150606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=agW4rU4n;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mfaY5Roe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=C45RRhep;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Q/QbUG5v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=gWP26O9FLH8ALUjcKfCuGufVXAzdc72YM7jBT2HLd1Y=; b=agW4rU4naNdeO6JIQOUJlPp5x0
	4DZ3cyqWzpEoZUtpfseJ7Zw81Tk/h1DNhaxrevFp7W7N36O3ZP9fs7L46ukc8NgN45IGVdMUAw+Xu
	6q9IkVPcVYR6NruCtT0xpps+JHYIDc/heWVaA+HgRMDGrqVzxfr8OWumOgcHzE5E6OBo=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiuKO-0000000089t-44cG;
	Wed, 30 Dec 2026 14:06:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiuKO-0000000089n-1nk7
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 14:06:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gJAeBhkoKxJOT2uauOrTfCETF3uHNaJqqoWxglxVMz4=; b=mfaY5RoeXLCefSgUS96JT4OHAN
 wKmR0b9pVz8bOSXLQae6pOEwHW8M4nRYg0gQspO0qAZkA2jjMVncN6dyHftJcQMmiARgIxeFk/Y2q
 HX95H5GAg1z9urWTcckAXqlB++Dqk2k0+HV3kVDhWDKpbpMnzMep4pq6jz6gTkTbJeoM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gJAeBhkoKxJOT2uauOrTfCETF3uHNaJqqoWxglxVMz4=; b=C45RRhepEoIF2KnWMB0hzbnB2j
 ltiM6438vowfMef16gVgcjIiTcaM7O/kDaeQwCWlQ1t39n6qxwfwlmNnjMKLt7U8/tuRB9TqoHh3M
 ZC/4XUzIx7ksBvK1q0e5MhLGU/cG2Dsax/imRSYObkjHNXOy0g+rwOHgzhHf+7E1f1cs=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiuKL-000000003iB-3Aw7 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 14:06:56 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so61962305e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 06:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798639607; x=1799244407; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gJAeBhkoKxJOT2uauOrTfCETF3uHNaJqqoWxglxVMz4=;
 b=Q/QbUG5vVdxfVnULq6GrB3BWp2xl5GkPtHrL2Usiea6TBW3KcRUOdpPImSYK1GCUFZ
 8F5PFAMYpS6JSG7PzDsET3+N+g0TWWS185BP6DsESMR7Tk9NuIWtC7q7jE3uBUG1TMWA
 n3gkGAL0TbuYCJCTtvyfXKQ32UbaudlIdwvgWswcpLxwaET1GP7AhuSTBI+rA3ph/r5u
 1ZH8j8uG0aoaes26e+LImbrKaHJIWdp+IVQBu4KxRHVrApjWD7PcCd4DQBFQC+s9RAzc
 IVzTN2/YAulMdBJoMC1hUA2+d/kSOTDFQ/9v454BNFOKvE3xw33IPlOncQV44Q7tLaHb
 zjiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798639607; x=1799244407;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gJAeBhkoKxJOT2uauOrTfCETF3uHNaJqqoWxglxVMz4=;
 b=vVkqNF+A6Lr4wvfvYqbmGmluWjfGQEvS//KIbDEZwKRhP8j7b3dBV8+kcwRw3xDYZy
 hu8Dseu7kAzrHmoa1ykdx0JcuX0B0+TDBGVwApi4WZcEF9P4+I26Uxc75insYtXWfNAW
 LlDYpWJMG5TXNls5YsrxiCvOv0E3LTcTfS5ncQqf6CMfWaGZA4Ubd0lWSR7hioctTg15
 inXfbGxQL4nvIkAmb14hUxUJD23CDbj7NjfanSoneLXpMdzRC1lMBhZbVe9wZc2IaLIi
 5DUwdMspNsJUHrhMEnxAc60SXofyGEMewSYWlRowyUAaY/QI5we4utIHB4qMPD1MZ3U+
 VMsg==
X-Gm-Message-State: AB4q+uEzDyxNjlu5+JD6hGFB1yxtdQBh7mknbUTKcgM1jTIIZPM1eihM
 1p1PC8K9S99hf8/qJpgdnRND6QFaJ3x/quJSnrdRGh00X07vy6fUFmB3W0vtISaR2DwQRHlLHbi
 ONZ9g65uxZbabFJtmayhOGGDXFbfJG4iakAvjMNunKd6bFa4d95t5WLlrpVEszaINtgAydVDwzo
 rWrwvA+Q==
X-Gm-Gg: AZFdTZelpMVShAtvoL9m7c8eEOMuzt8x2HvvAOSD5955gd3JKbjavbd+M46TuuJbc5K
 0TE2PxgB3rDeQnoYem8Y5L2vwEenDP6fbd0AOaIVOhkdV5KENjWHvS1VlT8FowYbq8oX2qz4nTP
 PjZS7E500s/bOM2CLT/OWfKO7aet0UMBAk3OXkAsTr321IV7VYIHNIGxiZBu9UUI/ijvP7mIG/W
 bHkep4gyDNbdgpchG0OOwuNt8yrqEjuAKY41jDEL74P+26oQBqDShwDrcU9KQgxOBUSHpu2+6NF
 +qGM/MHe/NSl1DSORQi9aCUKEzZ7zPHv4Ow6ocHMcRUcyX1H8r+d40UlhOAbv9FBy4pQ0tp9jJp
 rer9Y6WNoXeCQ2Ym8eHgnMtJt+wQANLtuscKcW0hdNhRzKP+NQrUL9CvCTO6aS9x0pWqT/w70uP
 mM6X10q4dFuUezgHjXGO6JlppP6YUb/8HW8xhE8D16GXQvMK+mrGKG10F006GFFQH00HAPh4+kg
 ssXkFNfJ3u9qjOMO7sUTzS50+tk0EFSyvBKcKK2+rkGgs2kisFed1G0pP5+H9PesKcK6yyb1iBi
 Y39xzdElp4/8kFLIVUSzm4OXj+S0qJ4x4XMWCN0HncJVtKfDnEDKTrzeKdVp+Jx1FGgAycEFaIL
 HfeEjRPatd1HJkpdcEKphc31PaJ5bDZ9nv7CchayWZYNcVWNacEGGOj7/VkhghcAcogcfz9gwx1
 PmOa2GS+xZs7nLXUvJoSyjIyjsjdxL+upyhkC1jQ==
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id
 5b1f17b1804b1-4bdcf8914demr392058235e9.11.1798639606932; 
 Wed, 30 Dec 2026 06:06:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d788e9sm631790245e9.5.2026.12.30.06.06.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 06:06:46 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 14:06:46 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb
X-Gerrit-Change-Number: 2513
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2513?usp=email>
X-Gerrit-Commit: ae607426be58f59edcceced01f8c9950a1e66d28
References: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjM5NjA1MDAwLkljYTdiZjZiMDYxNDVhMmZiOTQ0YWU2ZWI0MDc0MTYxMWQ2MGUyZmZiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f1be3fda75bcf5496ac591d05e6dc344343242e5-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiuKL-000000003iB-3Aw7
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Add a security
 policy and threat model
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0701878870601618594=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	MIME_HTML_MOSTLY,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0701878870601618594==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ZHo82Cx6XiY="; charset=UTF-8

--ZHo82Cx6XiY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2513?usp=3Demail

to review the following change=2E
=


Change subject: Add a security policy and threat model
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Add a security policy and threa=
t model

We receive many bug reports at security@openvpn=2Enet, often found=
 using AI
tools=2E Most are corner cases that do not need a responsible dis=
closure
process, and many are duplicates, because reporters cannot see what=
 others
already reported in private=2E

Document what we consider to be a v=
ulnerability, and ask reporters to file
all other bugs as public issues=2E =
The basic rule is that a vulnerability
lets someone cross a privilege bound=
ary=2E

Coding agents look for instructions in AGENTS=2Emd, so add one that=
 points
them to these documents=2E

Change-Id: Ica7bf6b06145a2fb944ae6eb407=
41611d60e2ffb
---
A AGENTS=2Emd
M Makefile=2Eam
A SECURITY=2Emd
A THREAT_MO=
DEL=2Emd
4 files changed, 184 insertions(+), 0 deletions(-)



  git pull s=
sh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/13/2513/1

diff --gi=
t a/AGENTS=2Emd b/AGENTS=2Emd
new file mode 100644
index 0000000=2E=2Ef10ea=
bc
--- /dev/null
+++ b/AGENTS=2Emd
@@ -0,0 +1,23 @@
+# Notes for coding age=
nts
+
+## Finding and reporting bugs
+
+* Read [SECURITY=2Emd](SECURITY=2Em=
d) and [THREAT_MODEL=2Emd](THREAT_MODEL=2Emd) before
+  you decide whether =
a bug is a vulnerability=2E
+* For a vulnerability, name the role of the at=
tacker and the privilege boundary
+  that they cross=2E If you cannot, it i=
s a regular bug=2E
+* Do not drop a bug because it is not a vulnerability=
=2E Report it as a regular
+  bug=2E
+* If you are not sure, explain to the=
 user what the doubt is about, and let them
+  decide=2E Do not call a bug =
a vulnerability just to be safe=2E
+* Follow the steps in SECURITY=2Emd to =
check and reproduce the bug=2E Clearly state
+  what you did not verify=2E
=
+* Write one short report that starts with the summary described in SECURIT=
Y=2Emd=2E
+  Do not add extra documents, or several programs that show the =
same bug=2E
+* Do not submit reports yourself=2E Ask the user to verify the=
 finding, and to
+  submit the report=2E
+
+## Changing code
+
+Follow [CON=
TRIBUTING=2Erst](CONTRIBUTING=2Erst) and
+[CODE_CHECKLIST=2Emd](CODE_CHECKL=
IST=2Emd)=2E
diff --git a/Makefile=2Eam b/Makefile=2Eam
index a8afa8e=2E=2E=
df253c3 100644
--- a/Makefile=2Eam
+++ b/Makefile=2Eam
@@ -68,8 +68,11 @@
 =
dist_noinst_DATA =3D \
 	=2Egitignore \
 	=2Egitattributes \
+	AGENTS=2Emd =
\
 	CONTRIBUTING=2Erst \
 	CODE_CHECKLIST=2Emd \
+	SECURITY=2Emd \
+	THREAT=
_MODEL=2Emd \
 	PORTS \
 	README=2Ecmake=2Emd \
 	README=2Edco=2Emd \
diff =
--git a/SECURITY=2Emd b/SECURITY=2Emd
new file mode 100644
index 0000000=2E=
=2E266f75d
--- /dev/null
+++ b/SECURITY=2Emd
@@ -0,0 +1,51 @@
+# Security P=
olicy
+
+This policy covers OpenVPN 2, the software in this repository=2E F=
or OpenVPN
+Access Server, OpenVPN Connect and other products of OpenVPN In=
c=2E, see the
+[vulnerability disclosure policy][policy]=2E
+
+## Where to =
report
+
+Read the [threat model](THREAT_MODEL=2Emd) to decide whether the =
bug you found is
+a vulnerability=2E
+
+* **Vulnerabilities**: send an emai=
l to security@openvpn=2Enet=2E Please do not
+  open a public issue=2E See =
the [vulnerability disclosure policy][policy] for how
+  we handle reports,=
 and for our GPG key=2E Only encrypt reports of high-impact
+  vulnerabilit=
ies=2E
+* **All other bugs**: open a
+  [public issue](https://github=2Ecom=
/OpenVPN/openvpn/issues)=2E This includes
+  bugs that look security relate=
d, but are not a vulnerability according to
+  the threat model=2E
+
+If yo=
u are still in doubt after reading the threat model, send an email=2E
+
+##=
 Before you report
+
+* Check that the bug exists in the latest release of =
a
+  [supported version](https://community=2Eopenvpn=2Enet/Pages/Supported%=
20versions),
+  and is not yet fixed in the git repository=2E
+* Search the=
 existing issues, to avoid duplicate reports=2E
+* Try to reproduce the bug=
=2E
+
+## What to include
+
+Start with a short summary, as plain text at t=
he top of the email or issue=2E We
+must be able to triage the report by re=
ading only this summary=2E Describe:
+
+* What the bug is, and what its imp=
act is=2E For a vulnerability: who the attacker
+  is, and what they gain=
=2E Use the roles from the threat model=2E
+* Which OpenVPN version, operat=
ing system, TLS library and options are needed to
+  trigger the bug=2E
+* =
Whether you reproduced the bug, and how=2E
+
+Please do not include a CVSS =
score=2E We determine the severity ourselves=2E
+
+Additional material, suc=
h as configuration files, logs, test programs or
+patches, is welcome below=
 the summary or as attachments=2E Please do not send the
+report itself as =
an archive, separate document or video=2E
+
+You may use AI tools, but you =
must verify their findings yourself before you
+send a report=2E
+
+[policy=
]: https://openvpn=2Enet/vulnerability-disclosure-policy/
diff --git a/THRE=
AT_MODEL=2Emd b/THREAT_MODEL=2Emd
new file mode 100644
index 0000000=2E=2E4=
5a4956
--- /dev/null
+++ b/THREAT_MODEL=2Emd
@@ -0,0 +1,107 @@
+# OpenVPN T=
hreat Model
+
+This document helps you to decide whether a bug in OpenVPN i=
s a vulnerability=2E
+See the [security policy](SECURITY=2Emd) for how to r=
eport bugs=2E
+
+## What is a vulnerability?
+
+A bug is a vulnerability if=
 it lets someone cross a privilege boundary=2E That
+is: if they can do som=
ething that their role, as described below, does not
+already allow=2E
+
+A=
ll other bugs are regular bugs=2E We still want to know about those, but th=
ey
+can be reported and fixed in public=2E
+
+## Roles
+
+### Outsider
+
+A=
nyone who cannot authenticate to the VPN=2E This includes attackers who con=
trol
+the network, and HTTP or SOCKS proxies=2E Someone who only has the sh=
ared
+`--tls-auth` or `--tls-crypt` key is still an outsider=2E
+
+Outsider=
s are not trusted=2E They must not be able to:
+
+* read, modify or inject =
VPN traffic
+* authenticate, or impersonate a client or server
+* crash a c=
lient or server
+* read memory from, or run code on, a client or server
+
+=
An outsider who controls the network can always block traffic=2E That is no=
t a
+vulnerability=2E
+
+### Client
+
+A client that has authenticated to a=
 server=2E Clients are trusted to send
+traffic into the VPN=2E They must n=
ot be able to:
+
+* crash the server, or disrupt the connections of other c=
lients
+* impersonate other clients
+* read memory from, or run code on, th=
e server
+
+### Server
+
+A server that the client has authenticated=2E Ser=
vers are trusted to provide a
+working connection, and to configure the net=
work of the client by pushing
+options, such as routes and DNS settings=2E =
They can see all traffic that the
+client sends through the VPN=2E
+
+A ser=
ver that crashes its clients is therefore not a vulnerability=2E But server=
s
+must not be able to read memory from, or run code on, a client=2E
+
+In =
a p2p setup, each peer is trusted to provide a working connection, but not
=
+to read memory from, or run code on, the other peer=2E
+
+### Certificate =
authority
+
+The configured CAs, including their intermediates, are trusted=
 to decide who
+can authenticate, and as whom=2E They are also trusted to i=
ssue certificates that
+result in a working connection=2E
+
+It is therefor=
e not a vulnerability if a CA can issue a malformed certificate
+that is ac=
cepted when it should be rejected, results in the wrong identity, or
+crash=
es a client or server=2E Malformed means that the problem is caused by
+con=
tents that a CA should not issue=2E For example, because they violate RFC 5=
280,
+or because a name contains a NUL character=2E
+
+But CAs must not be =
able to read memory from, or run code on, a client or
+server=2E And these =
are still vulnerabilities:
+
+* accepting a certificate that was not issued=
 by a configured CA, or does not
+  match a configured fingerprint
+* accep=
ting a certificate that must be rejected according to the configuration,
+ =
 for example because it is revoked or has the wrong name, unless this is ca=
used
+  by a malformed certificate
+
+### Administrator
+
+Anyone who contr=
ols the configuration, scripts, plugins or management interface
+of OpenVPN=
=2E Administrators are fully trusted=2E
+
+### Local user
+
+A user without=
 administrator rights on a system that runs OpenVPN=2E Local users
+must no=
t be able to use OpenVPN to gain more privileges=2E For example, by abusing=

+the interactive service on Windows=2E
+
+## Common reports that are not v=
ulnerabilities
+
+These are regular bugs, or not bugs at all, unless they a=
lso let someone cross a
+privilege boundary in another way:
+
+* Small memo=
ry leaks, or other slow resource usage, caused by an authenticated
+  clien=
t=2E
+* Overloading a server by sending it a lot of traffic=2E
+* Recognizi=
ng OpenVPN traffic, or learning something from the size and timing
+  of pa=
ckets=2E
+* Bypassing `--pull-filter`=2E The manual explains that this opti=
on is not a
+  security measure=2E
+* The documented consequences of less s=
ecure options, such as `--compress` or
+  `--verify-client-cert none`=2E
+*=
 Missing checks, if there is no way for an attacker to abuse that=2E
+* Bug=
s in test code, in debug-only code, or in code that was never part of a
+  =
release=2E
+* Bugs that only affect unsupported versions=2E
+
+Bugs in the =
TLS library or operating system should be reported to their
+developers=2E
=

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3De=
mail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit=
-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ica7bf6b06145a2fb=
944ae6eb40741611d60e2ffb
Gerrit-Change-Number: 2513
Gerrit-PatchSet: 1
Gerr=
it-Owner: Steffan Karger <steffan@karger=2Eme>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--ZHo82Cx6XiY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Steffan Karger would like Arn=
e Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Demail">View Change</a></p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">Add a security policy and threat model<br><br>We receive many=
 bug reports at security@openvpn=2Enet, often found using AI<br>tools=2E Mo=
st are corner cases that do not need a responsible disclosure<br>process, a=
nd many are duplicates, because reporters cannot see what others<br>already=
 reported in private=2E<br><br>Document what we consider to be a vulnerabil=
ity, and ask reporters to file<br>all other bugs as public issues=2E The ba=
sic rule is that a vulnerability<br>lets someone cross a privilege boundary=
=2E<br><br>Coding agents look for instructions in AGENTS=2Emd, so add one t=
hat points<br>them to these documents=2E<br><br>Change-Id: Ica7bf6b06145a2f=
b944ae6eb40741611d60e2ffb<br>---<br>A AGENTS=2Emd<br>M Makefile=2Eam<br>A S=
ECURITY=2Emd<br>A THREAT_MODEL=2Emd<br>4 files changed, 184 insertions(+), =
0 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mon=
ospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/13/2513/1</pre><pre style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;"><span>diff --git a/AGENTS=2Em=
d b/AGENTS=2Emd</span><br><span>new file mode 100644</span><br><span>index =
0000000=2E=2Ef10eabc</span><br><span>--- /dev/null</span><br><span>+++ b/AG=
ENTS=2Emd</span><br><span>@@ -0,0 +1,23 @@</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+# Notes for coding agents</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+## Finding and reporting bugs</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+* Read [SECURITY=2Emd](SECURITY=2Emd) and [THREAT_MODEL=2Emd](THREAT_MODEL=
=2Emd) before</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  you =
decide whether a bug is a vulnerability=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+* For a vulnerability, name the role of the attacker=
 and the privilege boundary</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+  that they cross=2E If you cannot, it is a regular bug=2E</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+* Do not drop a bug because =
it is not a vulnerability=2E Report it as a regular</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  bug=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+* If you are not sure, explain to the user what the =
doubt is about, and let them</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+  decide=2E Do not call a bug a vulnerability just to be safe=2E</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+* Follow the steps in=
 SECURITY=2Emd to check and reproduce the bug=2E Clearly state</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+  what you did not verify=2E</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+* Write one short repor=
t that starts with the summary described in SECURITY=2Emd=2E</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+  Do not add extra documents, or s=
everal programs that show the same bug=2E</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+* Do not submit reports yourself=2E Ask the user to v=
erify the finding, and to</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+  submit the report=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+## Changin=
g code</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+Follow [CONTRIBUTING=2Erst](CONT=
RIBUTING=2Erst) and</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
[CODE_CHECKLIST=2Emd](CODE_CHECKLIST=2Emd)=2E</span><br><span>diff --git a/=
Makefile=2Eam b/Makefile=2Eam</span><br><span>index a8afa8e=2E=2Edf253c3 10=
0644</span><br><span>--- a/Makefile=2Eam</span><br><span>+++ b/Makefile=2Ea=
m</span><br><span>@@ -68,8 +68,11 @@</span><br><span> dist_noinst_DATA =3D =
\</span><br><span> 	=2Egitignore \</span><br><span> 	=2Egitattributes \</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+	AGENTS=2Emd \</span><b=
r><span> 	CONTRIBUTING=2Erst \</span><br><span> 	CODE_CHECKLIST=2Emd \</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+	SECURITY=2Emd \</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+	THREAT_MODEL=2Emd \</span>=
<br><span> 	PORTS \</span><br><span> 	README=2Ecmake=2Emd \</span><br><span=
> 	README=2Edco=2Emd \</span><br><span>diff --git a/SECURITY=2Emd b/SECURIT=
Y=2Emd</span><br><span>new file mode 100644</span><br><span>index 0000000=
=2E=2E266f75d</span><br><span>--- /dev/null</span><br><span>+++ b/SECURITY=
=2Emd</span><br><span>@@ -0,0 +1,51 @@</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+# Security Policy</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+Th=
is policy covers OpenVPN 2, the software in this repository=2E For OpenVPN<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+Access Server, OpenV=
PN Connect and other products of OpenVPN Inc=2E, see the</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+[vulnerability disclosure policy][poli=
cy]=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+## Where to report</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+Read the [threat model](THREAT_MODEL=2Emd) to decide=
 whether the bug you found is</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+a vulnerability=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+* **Vulner=
abilities**: send an email to security@openvpn=2Enet=2E Please do not</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+  open a public issue=2E =
See the [vulnerability disclosure policy][policy] for how</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+  we handle reports, and for our GPG =
key=2E Only encrypt reports of high-impact</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+  vulnerabilities=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+* **All other bugs**: open a</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  [public issue](https://github=2Ecom/Ope=
nVPN/openvpn/issues)=2E This includes</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+  bugs that look security related, but are not a vulnerab=
ility according to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
 the threat model=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+If you are still i=
n doubt after reading the threat model, send an email=2E</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+## Before you report</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
* Check that the bug exists in the latest release of a</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+  [supported version](https://community=
=2Eopenvpn=2Enet/Pages/Supported%20versions),</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+  and is not yet fixed in the git repository=2E</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+* Search the existing=
 issues, to avoid duplicate reports=2E</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+* Try to reproduce the bug=2E</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+## What to include</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+Start with=
 a short summary, as plain text at the top of the email or issue=2E We</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+must be able to triage t=
he report by reading only this summary=2E Describe:</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+* What the bug is, and what its impact is=2E For a vulnerabi=
lity: who the attacker</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+  is, and what they gain=2E Use the roles from the threat model=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+* Which OpenVPN version, =
operating system, TLS library and options are needed to</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  trigger the bug=2E</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+* Whether you reproduced the bug, and =
how=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+Please do not include a CVSS sco=
re=2E We determine the severity ourselves=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+Additional material, such as configuration files, logs, test programs=
 or</span><br><span style=3D"color: hsl(120, 100%, 40%);">+patches, is welc=
ome below the summary or as attachments=2E Please do not send the</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+report itself as an archive, =
separate document or video=2E</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+You may u=
se AI tools, but you must verify their findings yourself before you</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+send a report=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+[policy]: https://openvpn=2Enet/vulnerability-dis=
closure-policy/</span><br><span>diff --git a/THREAT_MODEL=2Emd b/THREAT_MOD=
EL=2Emd</span><br><span>new file mode 100644</span><br><span>index 0000000=
=2E=2E45a4956</span><br><span>--- /dev/null</span><br><span>+++ b/THREAT_MO=
DEL=2Emd</span><br><span>@@ -0,0 +1,107 @@</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+# OpenVPN Threat Model</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+This document helps you to decide whether a bug in OpenVPN is a vuln=
erability=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+See the=
 [security policy](SECURITY=2Emd) for how to report bugs=2E</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+## What is a vulnerability?</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+A bug is a vulnerability if it lets someone cross a privilege bou=
ndary=2E That</span><br><span style=3D"color: hsl(120, 100%, 40%);">+is: if=
 they can do something that their role, as described below, does not</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+already allow=2E</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+All other bugs are regular bugs=2E We still want=
 to know about those, but they</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+can be reported and fixed in public=2E</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+## Roles</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+### Outsider</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+Anyone who cannot authenticate to the VPN=2E =
This includes attackers who control</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+the network, and HTTP or SOCKS proxies=2E Someone who only =
has the shared</span><br><span style=3D"color: hsl(120, 100%, 40%);">+`--tl=
s-auth` or `--tls-crypt` key is still an outsider=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+Outsiders are not trusted=2E They must not be able to:</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+* read, modify or inject VPN traffic</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+* authenticate, or imperson=
ate a client or server</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+* crash a client or server</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+* read memory from, or run code on, a client or server</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+An outsider who controls the network can always b=
lock traffic=2E That is not a</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+vulnerability=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+### Client</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+A client that has authenticated to a ser=
ver=2E Clients are trusted to send</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+traffic into the VPN=2E They must not be able to:</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+* crash the server, or disrupt the connections of=
 other clients</span><br><span style=3D"color: hsl(120, 100%, 40%);">+* imp=
ersonate other clients</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+* read memory from, or run code on, the server</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+### Server</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+A server that the=
 client has authenticated=2E Servers are trusted to provide a</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+working connection, and to config=
ure the network of the client by pushing</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+options, such as routes and DNS settings=2E They can s=
ee all traffic that the</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+client sends through the VPN=2E</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+A s=
erver that crashes its clients is therefore not a vulnerability=2E But serv=
ers</span><br><span style=3D"color: hsl(120, 100%, 40%);">+must not be able=
 to read memory from, or run code on, a client=2E</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+In a p2p setup, each peer is trusted to provide a working connec=
tion, but not</span><br><span style=3D"color: hsl(120, 100%, 40%);">+to rea=
d memory from, or run code on, the other peer=2E</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+### Certificate authority</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+The=
 configured CAs, including their intermediates, are trusted to decide who</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+can authenticate, and=
 as whom=2E They are also trusted to issue certificates that</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+result in a working connection=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+It is therefore not a vulnerability if =
a CA can issue a malformed certificate</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+that is accepted when it should be rejected, results in =
the wrong identity, or</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+crashes a client or server=2E Malformed means that the problem is caused=
 by</span><br><span style=3D"color: hsl(120, 100%, 40%);">+contents that a =
CA should not issue=2E For example, because they violate RFC 5280,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+or because a name contains a=
 NUL character=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+But CAs must not be a=
ble to read memory from, or run code on, a client or</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+server=2E And these are still vulnerabili=
ties:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+* accepting a certificate that wa=
s not issued by a configured CA, or does not</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+  match a configured fingerprint</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+* accepting a certificate that must b=
e rejected according to the configuration,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+  for example because it is revoked or has the wrong=
 name, unless this is caused</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+  by a malformed certificate</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
## Administrator</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+Anyone who controls th=
e configuration, scripts, plugins or management interface</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+of OpenVPN=2E Administrators are full=
y trusted=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+### Local user</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+A user without administrator rights on a system th=
at runs OpenVPN=2E Local users</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+must not be able to use OpenVPN to gain more privileges=2E For e=
xample, by abusing</span><br><span style=3D"color: hsl(120, 100%, 40%);">+t=
he interactive service on Windows=2E</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+##=
 Common reports that are not vulnerabilities</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+These are regular bugs, or not bugs at all, unless they also let some=
one cross a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+privileg=
e boundary in another way:</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+* Small memo=
ry leaks, or other slow resource usage, caused by an authenticated</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+  client=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+* Overloading a server by sending it=
 a lot of traffic=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+* Recognizing OpenVPN traffic, or learning something from the size and tim=
ing</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  of packets=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+* Bypassing `--pull-=
filter`=2E The manual explains that this option is not a</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  security measure=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+* The documented consequences of les=
s secure options, such as `--compress` or</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+  `--verify-client-cert none`=2E</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+* Missing checks, if there is no way for=
 an attacker to abuse that=2E</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+* Bugs in test code, in debug-only code, or in code that was neve=
r part of a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  releas=
e=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+* Bugs that onl=
y affect unsupported versions=2E</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+Bugs i=
n the TLS library or operating system should be reported to their</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+developers=2E</span><br></pre=
><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/25=
13?usp=3Demail">change 2513</a>=2E To unsubscribe, or for help writing mail=
 filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Emai=
lMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eor=
g/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2513?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Cha=
nge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newcha=
nge </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div=
 style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display=
:none"> Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb </div>
=
<div style=3D"display:none"> Gerrit-Change-Number: 2513 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> G=
errit-Owner: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--ZHo82Cx6XiY=--


--===============0701878870601618594==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0701878870601618594==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0701878870601618594==--

