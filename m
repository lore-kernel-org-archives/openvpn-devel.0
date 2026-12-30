Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B43606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jMPvtgPo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aPfb0Ysr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lOCN/hf5;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QD2OxHsA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ownkwAcRJeLX7vVe87tQl/iSea6vA+qnyeVTS9KI3lg=; b=jMPvtgPoqF/c5DFeDACy29Z4gO
	EwQF/dz59cwJLKn86nPIwtAqDtzvv77xZ93lJLZdsS4CnBlxH1fK/hJ4vwgxmZ9Rxu4rKr+v9EcU1
	TFdzcrRKOMJdGanDkDPVdukxvor8u6PkgMzp+AwICVjwgEjAfHiocsgCWQ1U+p/Bj4Bc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiw5U-0000000058b-3frl;
	Wed, 30 Dec 2026 15:59:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiw5S-0000000058U-2AG8
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 15:59:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fHncJkfglFP/o9vvEKxIwULh60Wn0S29diChX74lk2I=; b=aPfb0YsrgqncSu7ccgBW9H2CSV
 qESH/rhL+O4T4KdCfCPfOYFvgiMAnP7H6AOmrzr9svBXZs7ZEd66xquES/q0TEfa0FKFzx7DiF3p5
 C2YF4LOLU2k5jDv4oos2XMI4X9VAPNdF2NfIQbgeCa6hfgvXZhA9wa/n4nfJUfy5j12s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fHncJkfglFP/o9vvEKxIwULh60Wn0S29diChX74lk2I=; b=lOCN/hf58F9LcNhqQ2y8nN1F96
 I1v0n+DxnZsISaU2bh3fMnmDqxYD/UFIMyXVHmbch/6qa+i7HD2pByt6ZPET+1e3Z1wFuBS3ujQnT
 YtdoLFO6xLga3a3K6YGt10j/ddHs7dD8kKMqlIEIgRg3JMHs0HcT/zjs0dxpOYkUiCJ4=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiw5P-000000006JI-1Il1 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 15:59:38 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4efee1d20d1so3535981f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 07:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798646369; x=1799251169; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fHncJkfglFP/o9vvEKxIwULh60Wn0S29diChX74lk2I=;
 b=QD2OxHsA6GTgktOFDt6d27E7DYci2zC5Ptq87+HzTycQpZyy2uv4qNNBiRU/paLcc9
 8mlbC0UpVkP0heD7hdUGUovdD8zpxr+sEgqfFeaFmvq+/BY+OfeYPiIOHXb0ec+FdXrI
 i900oawfXf1gZfsknjP7UkyJfUwP2mJJTeaCbz+h2gWfZlKC7FsgCbtKPnjcE82k9mOS
 Da4yGrZPw1evGOdugyktmCE+UrTbWEGiD+PsO2E7JVds4G9ebLleQh/5TwllCZDNFho0
 /4VCcKZoex4B2a5LvzeF4ZLe/bg/945NivwseqxIMNaU+yOOjdAiqfprMyZ2nExSDl/l
 Njww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798646369; x=1799251169;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=fHncJkfglFP/o9vvEKxIwULh60Wn0S29diChX74lk2I=;
 b=zurfJWN7JhVUkB1XiygMqLaZ4WSMxFOQIGg1gFuOMCpGN62UJ2b+3HiEgtQ/nxbtTM
 Ni+MEeLC6sDwu380YTJFMF1JMnHETSivlDruJWsknB4DCM92I8+8xyPvzcOna9eZTsCI
 loCy0gI8K95hPIWxOk2EhqbhZ3tnBxOx/L/xlmyttYHldy7hvEmHMqmWERfQdVyw6kMk
 Ox1IIYjlaq6e9beKeD14TLsVOFMV6gHshlh1Ve/nufeZX0RU835tCK5alpImFuno5CK0
 j3laRA9m+3umXxDT4UcKSTzk82uY+frcw/bcU1JbnODVptH8TGT3tFzI1x7DR+mfgRsd
 SY/Q==
X-Gm-Message-State: AB4q+uGCeEVlpypgV2OKfgel21vcbh9pRJcpT/2za/TLeyNoNcXj4caA
 MfkyhUqlwJdB7dxYufOLCcMQso15N14Szsmm9wrZz/+AGDbT9835AMBXbXPKWYjz1jRc/Q/VwdA
 iD/p0ZCtsJmw8wcy6iV3tmoae+I9pc5VXX5FjEB36KMrD38AI9cMkMOZ0lx/1CVfLB8ex
X-Gm-Gg: AZFdTZecoVGDDYmSSY4eUvkXVvvzscRUOHJfjtCoKJqSZU7fqe9plVErjbtDL3yM/KM
 bOVCvUHqzlzA0VuZVBQYnTaMBmJd0zsd8Rdn7hnxoLQ2R/DaZrsZBap7DnEpSgnuxKWOC4CwzaT
 fkA1zlbY+erbDSGR1wOR17074gQ4YY8Xxz9s5oV80m48Gthh/EsKz61LUW1cYGFjVot//QhDoRX
 mqBS6R24x5aKv1EZ2q+Z60+cIdPlKFKhYtxenrNW9cFGTgTJtf6gPViEQe1SRQliNciR5LKn9iA
 36NwZCL3Vw2svob0Aeo2U3NLEh8mAT4fkqobhhKvuju4/LlOZx1WsM+TQ00Ociu6JrnrR7EUJqN
 aWH/HSd/aKLVAvTCQrFwUoDpVdwbY/swhtUl6Ap2L5drEfzbt6AFLKL2YFoOznCrMMcOn34vQnH
 qWOHtJIzjKlOBQyP6drBa/9VnBg2V2lSp594U+hEdqV6vJE/1pS0by4sQD1cDvi7jk3kyE8yU6B
 L9jPrP3y/ykSWTajVns3Ku4ZvGUl91qqcnlKw6Y0f21wjQqdMYlWrfGLPc+OaLdnUhe3iK7TIL8
 xUQ+6uPALcStdzh0N99T3W6MEe1Ds8YZ/XmKiqlHIaUpQPtylW6qI+nw3Xq9v/i1QfADbw+ddU5
 DlT0Bm1dWA65RFE1p96/9QHZJobIPjHJakPb4a/uSXI8ranVNGrEFbnGRFIf1H5zScX+CkojfbS
 hFKemDUAfwYW35lQuidLJ9bjAUcVsFKBk3L3j6nyajqYaa58NlCL7YHoXao2M=
X-Received: by 2002:a05:6000:2486:b0:4ef:e4fd:acf0 with SMTP id
 ffacd0b85a97d-4f00dc08533mr35860592f8f.57.1798646368469; 
 Wed, 30 Dec 2026 07:59:28 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a372csm49667706f8f.16.2026.12.30.07.59.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 07:59:28 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 15:59:27 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb
X-Gerrit-Change-Number: 2513
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2513?usp=email>
X-Gerrit-Commit: f209e2283a171a7c7c2bbb475cc8d76a1cedc4d6
In-Reply-To: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
References: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjM5NjA1MDAwLkljYTdiZjZiMDYxNDVhMmZiOTQ0YWU2ZWI0MDc0MTYxMWQ2MGUyZmZiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <71c79ae2acdaf0ffde1a33f8396c8aa30b81bc8c-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiw5P-000000006JI-1Il1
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
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4272455375297112057=="
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,MIME_HTML_MOSTLY,SPF_HELO_PASS,SPF_PASS,
	T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4272455375297112057==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="5SS2/asBGKE="; charset=UTF-8

--5SS2/asBGKE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, R=C4=83zv=
an Cojocaru, Steffan Karger=2E

Hello Arne Schwabe, Gert Doering, R=C4=83zv=
an Cojocaru, 

I'd like you to reexamine a change=2E Please visit

    http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Demail

to look at the new=
 patch set (#2)=2E

The following approvals got outdated and were removed:
=
Code-Review+1 by Gert Doering, Code-Review+1 by R=C4=83zvan Cojocaru


Chan=
ge subject: Add a security policy and threat model
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Add a security policy and threat mode=
l

We receive many bug reports at security@openvpn=2Enet, often found using=
 AI
tools=2E Most are corner cases that do not need a responsible disclosur=
e
process, and many are duplicates, because reporters cannot see what other=
s
already reported in private=2E

Document what we consider to be a vulnera=
bility, and ask reporters to file
all other bugs as public issues=2E The ba=
sic rule is that a vulnerability
lets someone cross a privilege boundary=2E=


Coding agents look for instructions in AGENTS=2Emd, so add one that point=
s
them to these documents=2E

Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d=
60e2ffb
Signed-off-by: Steffan Karger <steffan@karger=2Eme>
---
A AGENTS=2E=
md
M Makefile=2Eam
A SECURITY=2Emd
A THREAT_MODEL=2Emd
4 files changed, 185=
 insertions(+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn refs/changes/13/2513/2

diff --git a/AGENTS=2Emd b/AGENTS=2Emd
=
new file mode 100644
index 0000000=2E=2Ef10eabc
--- /dev/null
+++ b/AGENTS=
=2Emd
@@ -0,0 +1,23 @@
+# Notes for coding agents
+
+## Finding and reporti=
ng bugs
+
+* Read [SECURITY=2Emd](SECURITY=2Emd) and [THREAT_MODEL=2Emd](TH=
REAT_MODEL=2Emd) before
+  you decide whether a bug is a vulnerability=2E
+=
* For a vulnerability, name the role of the attacker and the privilege boun=
dary
+  that they cross=2E If you cannot, it is a regular bug=2E
+* Do not =
drop a bug because it is not a vulnerability=2E Report it as a regular
+  b=
ug=2E
+* If you are not sure, explain to the user what the doubt is about, =
and let them
+  decide=2E Do not call a bug a vulnerability just to be safe=
=2E
+* Follow the steps in SECURITY=2Emd to check and reproduce the bug=2E =
Clearly state
+  what you did not verify=2E
+* Write one short report that =
starts with the summary described in SECURITY=2Emd=2E
+  Do not add extra d=
ocuments, or several programs that show the same bug=2E
+* Do not submit re=
ports yourself=2E Ask the user to verify the finding, and to
+  submit the =
report=2E
+
+## Changing code
+
+Follow [CONTRIBUTING=2Erst](CONTRIBUTING=
=2Erst) and
+[CODE_CHECKLIST=2Emd](CODE_CHECKLIST=2Emd)=2E
diff --git a/Mak=
efile=2Eam b/Makefile=2Eam
index a8afa8e=2E=2Edf253c3 100644
--- a/Makefile=
=2Eam
+++ b/Makefile=2Eam
@@ -68,8 +68,11 @@
 dist_noinst_DATA =3D \
 	=2Eg=
itignore \
 	=2Egitattributes \
+	AGENTS=2Emd \
 	CONTRIBUTING=2Erst \
 	CO=
DE_CHECKLIST=2Emd \
+	SECURITY=2Emd \
+	THREAT_MODEL=2Emd \
 	PORTS \
 	REA=
DME=2Ecmake=2Emd \
 	README=2Edco=2Emd \
diff --git a/SECURITY=2Emd b/SECUR=
ITY=2Emd
new file mode 100644
index 0000000=2E=2E266f75d
--- /dev/null
+++ =
b/SECURITY=2Emd
@@ -0,0 +1,51 @@
+# Security Policy
+
+This policy covers O=
penVPN 2, the software in this repository=2E For OpenVPN
+Access Server, Op=
enVPN Connect and other products of OpenVPN Inc=2E, see the
+[vulnerability=
 disclosure policy][policy]=2E
+
+## Where to report
+
+Read the [threat mo=
del](THREAT_MODEL=2Emd) to decide whether the bug you found is
+a vulnerabi=
lity=2E
+
+* **Vulnerabilities**: send an email to security@openvpn=2Enet=
=2E Please do not
+  open a public issue=2E See the [vulnerability disclosu=
re policy][policy] for how
+  we handle reports, and for our GPG key=2E Onl=
y encrypt reports of high-impact
+  vulnerabilities=2E
+* **All other bugs*=
*: open a
+  [public issue](https://github=2Ecom/OpenVPN/openvpn/issues)=2E=
 This includes
+  bugs that look security related, but are not a vulnerabil=
ity according to
+  the threat model=2E
+
+If you are still in doubt after =
reading the threat model, send an email=2E
+
+## Before you report
+
+* Che=
ck that the bug exists in the latest release of a
+  [supported version](ht=
tps://community=2Eopenvpn=2Enet/Pages/Supported%20versions),
+  and is not =
yet fixed in the git repository=2E
+* Search the existing issues, to avoid =
duplicate reports=2E
+* Try to reproduce the bug=2E
+
+## What to include
+=

+Start with a short summary, as plain text at the top of the email or issu=
e=2E We
+must be able to triage the report by reading only this summary=2E =
Describe:
+
+* What the bug is, and what its impact is=2E For a vulnerabili=
ty: who the attacker
+  is, and what they gain=2E Use the roles from the th=
reat model=2E
+* Which OpenVPN version, operating system, TLS library and o=
ptions are needed to
+  trigger the bug=2E
+* Whether you reproduced the bu=
g, and how=2E
+
+Please do not include a CVSS score=2E We determine the sev=
erity ourselves=2E
+
+Additional material, such as configuration files, log=
s, test programs or
+patches, is welcome below the summary or as attachment=
s=2E Please do not send the
+report itself as an archive, separate document=
 or video=2E
+
+You may use AI tools, but you must verify their findings yo=
urself before you
+send a report=2E
+
+[policy]: https://openvpn=2Enet/vuln=
erability-disclosure-policy/
diff --git a/THREAT_MODEL=2Emd b/THREAT_MODEL=
=2Emd
new file mode 100644
index 0000000=2E=2E0cf7545
--- /dev/null
+++ b/T=
HREAT_MODEL=2Emd
@@ -0,0 +1,108 @@
+# OpenVPN Threat Model
+
+This document=
 helps you to decide whether a bug in OpenVPN is a vulnerability=2E
+See th=
e [security policy](SECURITY=2Emd) for how to report bugs=2E
+
+## What is =
a vulnerability?
+
+A bug is a vulnerability if it lets someone cross a pri=
vilege boundary=2E That
+is: if they can do something that their role, as d=
escribed below, does not
+already allow=2E
+
+All other bugs are regular bu=
gs=2E We still want to know about those, but they
+can be reported and fixe=
d in public=2E
+
+## Roles
+
+### Outsider
+
+Anyone who cannot authenticat=
e to the VPN=2E This includes attackers who control
+the network, and HTTP =
or SOCKS proxies=2E Someone who only has the shared
+`--tls-auth` or `--tls=
-crypt` key is still an outsider=2E
+
+Outsiders are not trusted=2E They mu=
st not be able to:
+
+* read, modify or inject VPN traffic
+* authenticate,=
 or impersonate a client or server
+* crash or hang a client or server, or =
exhaust its resources with little traffic
+* read memory from, or run code =
on, a client or server
+
+An outsider who controls the network can always b=
lock traffic=2E That is not a
+vulnerability=2E
+
+### Client
+
+A client t=
hat has authenticated to a server=2E Clients are trusted to send
+traffic i=
nto the VPN=2E They must not be able to:
+
+* crash or hang the server, or =
disrupt the connections of other clients
+* impersonate other clients
+* re=
ad memory from, or run code on, the server
+
+### Server
+
+A server that t=
he client has authenticated=2E Servers are trusted to provide a
+working co=
nnection, and to configure the network of the client by pushing
+options, s=
uch as routes and DNS settings=2E They can see all traffic that the
+client=
 sends through the VPN=2E
+
+A server that crashes its clients is therefore=
 not a vulnerability=2E But servers
+must not be able to read memory from, =
or run code on, a client=2E
+
+In a p2p setup, each peer is trusted to prov=
ide a working connection, but not
+to read memory from, or run code on, the=
 other peer=2E
+
+### Certificate authority
+
+The configured CAs, includin=
g their intermediates, are trusted to decide who
+can authenticate, and as =
whom=2E They are also trusted to issue certificates that
+result in a worki=
ng connection=2E
+
+It is therefore not a vulnerability if a CA can issue a=
 malformed certificate
+that is accepted when it should be rejected, result=
s in the wrong identity, or
+crashes a client or server=2E Malformed means =
that the problem is caused by
+contents that a CA should not issue=2E For e=
xample, because they violate RFC 5280,
+or because a name contains a NUL ch=
aracter=2E
+
+But CAs must not be able to read memory from, or run code on,=
 a client or
+server=2E And these are still vulnerabilities:
+
+* accepting=
 a certificate that was not issued by a configured CA, or does not
+  match=
 a configured fingerprint
+* accepting a certificate that must be rejected =
according to the configuration,
+  for example because it is revoked or has=
 the wrong name, unless this is caused
+  by a malformed certificate
+
+###=
 Administrator
+
+Anyone who controls the configuration, scripts, plugins o=
r management interface
+of OpenVPN=2E Administrators are fully trusted=2E
+=

+### Local user
+
+A user without administrator rights on a system that ru=
ns OpenVPN=2E Local users
+must not be able to use OpenVPN to gain more pri=
vileges, or to disrupt the
+connections of other users=2E For example, by a=
busing or crashing the interactive
+service on Windows=2E
+
+## Common repo=
rts that are not vulnerabilities
+
+These are regular bugs, or not bugs at =
all, unless they also let someone cross a
+privilege boundary in another wa=
y:
+
+* Small memory leaks, or other slow resource usage, caused by an auth=
enticated
+  client=2E
+* Overloading a server by sending it a lot of traff=
ic=2E
+* Recognizing OpenVPN traffic, or learning something from the size a=
nd timing
+  of packets=2E
+* Bypassing `--pull-filter`=2E The manual expla=
ins that this option is not a
+  security measure=2E
+* The documented cons=
equences of less secure options, such as `--compress` or
+  `--verify-clien=
t-cert none`=2E
+* Missing checks, if there is no way for an attacker to ab=
use that=2E
+* Bugs in test code, in debug-only code, or in code that was n=
ever part of a
+  release=2E
+* Bugs that only affect unsupported versions=
=2E
+
+Bugs in the TLS library or operating system should be reported to th=
eir
+developers=2E

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2513?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-=
Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb
Gerrit-Change-Number: 2513
Ge=
rrit-PatchSet: 2
Gerrit-Owner: Steffan Karger <steffan@karger=2Eme>
Gerrit-=
Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert D=
oering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <raz=
vanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-Attention: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <ger=
t@greenie=2Emuc=2Ede>

--5SS2/asBGKE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru, Ste=
ffan Karger=2E </p>
<p>Steffan Karger <strong>uploaded patch set #2</strong=
> to this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2513?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+1 by Gert Doering, Code-Review+1 by R=
=C4=83zvan Cojocaru</p><pre class=3D"blocks" style=3D"font-family: monospac=
e,monospace; white-space: pre-wrap;">Add a security policy and threat model=
<br><br>We receive many bug reports at security@openvpn=2Enet, often found =
using AI<br>tools=2E Most are corner cases that do not need a responsible d=
isclosure<br>process, and many are duplicates, because reporters cannot see=
 what others<br>already reported in private=2E<br><br>Document what we cons=
ider to be a vulnerability, and ask reporters to file<br>all other bugs as =
public issues=2E The basic rule is that a vulnerability<br>lets someone cro=
ss a privilege boundary=2E<br><br>Coding agents look for instructions in AG=
ENTS=2Emd, so add one that points<br>them to these documents=2E<br><br>Chan=
ge-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb<br>Signed-off-by: Steffan =
Karger &lt;steffan@karger=2Eme&gt;<br>---<br>A AGENTS=2Emd<br>M Makefile=2E=
am<br>A SECURITY=2Emd<br>A THREAT_MODEL=2Emd<br>4 files changed, 185 insert=
ions(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2E=
openvpn=2Enet:29418/openvpn refs/changes/13/2513/2</pre><pre style=3D"font-=
family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/AGE=
NTS=2Emd b/AGENTS=2Emd</span><br><span>new file mode 100644</span><br><span=
>index 0000000=2E=2Ef10eabc</span><br><span>--- /dev/null</span><br><span>+=
++ b/AGENTS=2Emd</span><br><span>@@ -0,0 +1,23 @@</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+# Notes for coding agents</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+## Finding and reporting bugs</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+* Read [SECURITY=2Emd](SECURITY=2Emd) and [THREAT_MODEL=2Emd](THREA=
T_MODEL=2Emd) before</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+  you decide whether a bug is a vulnerability=2E</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+* For a vulnerability, name the role of the a=
ttacker and the privilege boundary</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+  that they cross=2E If you cannot, it is a regular bug=2E</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+* Do not drop a bug b=
ecause it is not a vulnerability=2E Report it as a regular</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+  bug=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+* If you are not sure, explain to the user what=
 the doubt is about, and let them</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+  decide=2E Do not call a bug a vulnerability just to be safe=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+* Follow the ste=
ps in SECURITY=2Emd to check and reproduce the bug=2E Clearly state</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  what you did not verify=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+* Write one shor=
t report that starts with the summary described in SECURITY=2Emd=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  Do not add extra document=
s, or several programs that show the same bug=2E</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+* Do not submit reports yourself=2E Ask the us=
er to verify the finding, and to</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+  submit the report=2E</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+## =
Changing code</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+Follow [CONTRIBUTING=2Ers=
t](CONTRIBUTING=2Erst) and</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+[CODE_CHECKLIST=2Emd](CODE_CHECKLIST=2Emd)=2E</span><br><span>diff -=
-git a/Makefile=2Eam b/Makefile=2Eam</span><br><span>index a8afa8e=2E=2Edf2=
53c3 100644</span><br><span>--- a/Makefile=2Eam</span><br><span>+++ b/Makef=
ile=2Eam</span><br><span>@@ -68,8 +68,11 @@</span><br><span> dist_noinst_DA=
TA =3D \</span><br><span> 	=2Egitignore \</span><br><span> 	=2Egitattribute=
s \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	AGENTS=2Emd \</=
span><br><span> 	CONTRIBUTING=2Erst \</span><br><span> 	CODE_CHECKLIST=2Emd=
 \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	SECURITY=2Emd \<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+	THREAT_MODEL=2Emd \=
</span><br><span> 	PORTS \</span><br><span> 	README=2Ecmake=2Emd \</span><b=
r><span> 	README=2Edco=2Emd \</span><br><span>diff --git a/SECURITY=2Emd b/=
SECURITY=2Emd</span><br><span>new file mode 100644</span><br><span>index 00=
00000=2E=2E266f75d</span><br><span>--- /dev/null</span><br><span>+++ b/SECU=
RITY=2Emd</span><br><span>@@ -0,0 +1,51 @@</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+# Security Policy</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+This policy covers OpenVPN 2, the software in this repository=2E For Open=
VPN</span><br><span style=3D"color: hsl(120, 100%, 40%);">+Access Server, O=
penVPN Connect and other products of OpenVPN Inc=2E, see the</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+[vulnerability disclosure policy][=
policy]=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+## Where to report</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+Read the [threat model](THREAT_MODEL=2Emd) to de=
cide whether the bug you found is</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+a vulnerability=2E</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+* **Vu=
lnerabilities**: send an email to security@openvpn=2Enet=2E Please do not</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+  open a public issue=
=2E See the [vulnerability disclosure policy][policy] for how</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+  we handle reports, and for our =
GPG key=2E Only encrypt reports of high-impact</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+  vulnerabilities=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+* **All other bugs**: open a</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  [public issue](https://github=2Ecom/=
OpenVPN/openvpn/issues)=2E This includes</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+  bugs that look security related, but are not a vulne=
rability according to</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  the threat model=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+If you are stil=
l in doubt after reading the threat model, send an email=2E</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+## Before you report</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+* Check that the bug exists in the latest release of a</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+  [supported version](https://communi=
ty=2Eopenvpn=2Enet/Pages/Supported%20versions),</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+  and is not yet fixed in the git repository=2E=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+* Search the existi=
ng issues, to avoid duplicate reports=2E</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+* Try to reproduce the bug=2E</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+## What to include</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+Start wi=
th a short summary, as plain text at the top of the email or issue=2E We</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+must be able to triage=
 the report by reading only this summary=2E Describe:</span><br><span style=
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
=2E=2E0cf7545</span><br><span>--- /dev/null</span><br><span>+++ b/THREAT_MO=
DEL=2Emd</span><br><span>@@ -0,0 +1,108 @@</span><br><span style=3D"color: =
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
">+* crash or hang a client or server, or exhaust its resources with little=
 traffic</span><br><span style=3D"color: hsl(120, 100%, 40%);">+* read memo=
ry from, or run code on, a client or server</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+An outsider who controls the network can always block traffic=2E That =
is not a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+vulnerabili=
ty=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+### Client</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+A client that has authenticated to a server=2E Clients are t=
rusted to send</span><br><span style=3D"color: hsl(120, 100%, 40%);">+traff=
ic into the VPN=2E They must not be able to:</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+* crash or hang the server, or disrupt the connections of other clien=
ts</span><br><span style=3D"color: hsl(120, 100%, 40%);">+* impersonate oth=
er clients</span><br><span style=3D"color: hsl(120, 100%, 40%);">+* read me=
mory from, or run code on, the server</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
## Server</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+A server that the client has =
authenticated=2E Servers are trusted to provide a</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+working connection, and to configure the netw=
ork of the client by pushing</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+options, such as routes and DNS settings=2E They can see all traff=
ic that the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+client s=
ends through the VPN=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+A server that c=
rashes its clients is therefore not a vulnerability=2E But servers</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+must not be able to read mem=
ory from, or run code on, a client=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+I=
n a p2p setup, each peer is trusted to provide a working connection, but no=
t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+to read memory fro=
m, or run code on, the other peer=2E</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+##=
# Certificate authority</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+The configured =
CAs, including their intermediates, are trusted to decide who</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+can authenticate, and as whom=2E =
They are also trusted to issue certificates that</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+result in a working connection=2E</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+It is therefore not a vulnerability if a CA can iss=
ue a malformed certificate</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+that is accepted when it should be rejected, results in the wrong id=
entity, or</span><br><span style=3D"color: hsl(120, 100%, 40%);">+crashes a=
 client or server=2E Malformed means that the problem is caused by</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+contents that a CA should no=
t issue=2E For example, because they violate RFC 5280,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+or because a name contains a NUL charact=
er=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+But CAs must not be able to read =
memory from, or run code on, a client or</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+server=2E And these are still vulnerabilities:</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+* accepting a certificate that was not issued =
by a configured CA, or does not</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+  match a configured fingerprint</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+* accepting a certificate that must be rejected ac=
cording to the configuration,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+  for example because it is revoked or has the wrong name, unless=
 this is caused</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  by=
 a malformed certificate</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+### Administra=
tor</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+Anyone who controls the configurati=
on, scripts, plugins or management interface</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+of OpenVPN=2E Administrators are fully trusted=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+### Local user</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+A user without administrator rights on a system that runs OpenV=
PN=2E Local users</span><br><span style=3D"color: hsl(120, 100%, 40%);">+mu=
st not be able to use OpenVPN to gain more privileges, or to disrupt the</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+connections of other u=
sers=2E For example, by abusing or crashing the interactive</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+service on Windows=2E</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+## Common reports that are not vulnerabilities</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+These are regular bugs, or not bugs at all, =
unless they also let someone cross a</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+privilege boundary in another way:</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+* Small memory leaks, or other slow resource usage, caused b=
y an authenticated</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
 client=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+* Overloa=
ding a server by sending it a lot of traffic=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+* Recognizing OpenVPN traffic, or learning some=
thing from the size and timing</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+  of packets=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+* Bypassing `--pull-filter`=2E The manual explains that this option =
is not a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  security =
measure=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+* The doc=
umented consequences of less secure options, such as `--compress` or</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+  `--verify-client-cert no=
ne`=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+* Missing che=
cks, if there is no way for an attacker to abuse that=2E</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+* Bugs in test code, in debug-only cod=
e, or in code that was never part of a</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+  release=2E</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+* Bugs that only affect unsupported versions=2E</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+Bugs in the TLS library or operating system should be =
reported to their</span><br><span style=3D"color: hsl(120, 100%, 40%);">+de=
velopers=2E</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2513?usp=3Demail">change 2513</a>=2E To unsubscrib=
e, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ica7bf6b06145a2fb9=
44ae6eb40741611d60e2ffb </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2513 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<=
div style=3D"display:none"> Gerrit-Owner: Steffan Karger &lt;steffan@karger=
=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe=
 &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailb=
ox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;=
steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Attentio=
n: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; =
</div>

</body></html>
--5SS2/asBGKE=--


--===============4272455375297112057==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4272455375297112057==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4272455375297112057==--

