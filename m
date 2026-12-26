Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E17A606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 00:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CNEvBr0f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Eoj6Q0tP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DcyOIMa5;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=eRbd4ZFJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wESkS+099sev8gPjp3ml/7YB9Fo+nzTjK06gmhHTD4E=; b=CNEvBr0fDrpCFlBgFLmj0qZV13
	337PKu8M4Fs1d02Vuyachd9Bx0pIPEaVobNynWNlQoS0JUXagPhfLLpxKSB7PI5VhAap5ofe546/a
	A/bhpg7O650vFOQ/7v8+WVznt7NY7FoY7rR/yCGzoi0RkwY4nvc6e3C4wb20R2jVbFQs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhFPP-0000000080m-21qB;
	Sat, 26 Dec 2026 00:13:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhFPF-0000000080a-31XY
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 00:13:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=q72ww6ZU06kaAc5svE7njqj6eKfe1TNYM4fYBMnIzdY=; b=Eoj6Q0tPL8N/aMRz9MbNTRzdiU
 pifRWnYMfTIV8CDk15oVcgA+VXSFekEHYV+I4Izz1Sb9SnQ061G6oHIFDALzXfPbga25TBNa0MCjr
 VIlPGyhzXXGMv2YBs3TO4MCTPTEXonhu7kt/d3uxHsuZQHPZAZ5A5JLA1F4gjUdtRmQY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=q72ww6ZU06kaAc5svE7njqj6eKfe1TNYM4fYBMnIzdY=; b=DcyOIMa5WAqkBS0hnGKAK7Uzj/
 tLOODDizshabeWufGC1063gQai+baRV3oTDwnyiEIREahfO29TNIO0P59tZ7Y7FuadFepVGluO9pr
 zA4F+ML5uhoaY80IYqvM/gwcFUhcGgU3Mk7AVbiT+LZpGvD5NdbuLAP5e6xyPDIu9s4U=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhFPE-000000002UT-3Syk for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 00:13:05 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso2188231f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 16:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798243977; x=1798848777; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=q72ww6ZU06kaAc5svE7njqj6eKfe1TNYM4fYBMnIzdY=;
 b=eRbd4ZFJ+jC/bgbujr2xhmF5nOTFfWUtg7Jh47bg+m94svBQeb2nnFFIFPaCrDo7HU
 fordb8gjxO3vZNfkvm2EIc80pK5j0RJO6/K4rck/9YimyqOBhh3bYh1cUPwGB5lIMdR8
 OrhsQ1IRf1uIJxg0fibxbaLmm6lfq+DLpgRmMLVCc+yN9Xc/KSrMSR0vxFBjtCsMX85E
 209I8l4YHz3eSlxIOHiRMGRvpEWTIFdAg93S5Fl8BDyVAhBZDtiFXK62vnHFWP36utkZ
 7ZXjboddsHZj42whiFMANehxJ13dKBB1pj7Yk9bIIJUEo7XSQmUSdhSaj1pdVL0whaaj
 /PVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798243977; x=1798848777;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=q72ww6ZU06kaAc5svE7njqj6eKfe1TNYM4fYBMnIzdY=;
 b=cvCoH5xn0Zo8V270A7obo86vhcalhMWpVxIGqEHCBHJisB/tLbdngCsPTBmeDjfuBR
 Si9LC3jCXf6Yi6waXQrJp5dBh2d0PUzHACANdgVQkOQb66Xbgaf7l9EL3G5uvK7qKNiF
 awpyOlGX4QPnA3A6oJu+WqUrkzS3/coNDcCNUn6Y1cHL0jb5WJ7dr470VewYyBmRpETk
 2qhrzobi8q5kvTTL3h69JdOUOtQgL9nPYifJqUNHBOXf71qIFRQSmML7bG890k8Wfu9/
 Ev6YadPp4j919YO/5/UGyX3LGwYsodOX7IALgjpH6ejWX60vhgy7vuL9U4O/+ylSnDGc
 kgzQ==
X-Gm-Message-State: AB4q+uHS9QgVnDIplTLs4hQHBULlt2ho+LnRDuWu2QlJZtYOn3T4ha4i
 RXQSRxLy45uTiMiO+dYccKAArr9D0ndgpM06TLhmGgz+o93t5MOrnWn2zR9N52GrBSJwYP7fHyQ
 Jupm+FvDyc7QLoPIwAUHcaeDORV40b1uNfyZH961BaNFkPecEHdu/gZRyId7te7xYzgCeHM+XTx
 BS0UYMSw==
X-Gm-Gg: AZFdTZfl5DJiyanYNZLscN2LNon8f1j0feRUKqDmrA7CXJX5fNVqAkRGxKH/qE659jb
 RfdA9ZwsAmt9SD9RhD1vh5yA0bdDmuZikjkq8S4zszegNR5soFuoybsajwBtOqzXlB/lcwiYki1
 +fZQF7AzJajP3bnsvNjN5kwLPS7PzCPrWMUVgP76nHbZ86ujzrO3t70TRnelYER5jXlG5e4J+Ja
 76C9y6FThGOQTfo2/OkMDnFVKuH2meKOZgJENIx0ordIPzgGsbplavStWFDcD2xLB1W0a+Q+tVE
 e0WR+UW8NQBTJwEqr39Mui2hj2TcMSAYsmyxw62xiSH760Gu4Z24UC+DuMIPlv1/vX+XGFsxnz8
 I/9iSJCryRZOuFXBQkLFXDC/Mfpdlg8CBRnQqu1pX4fANRWd3BjgysJuFpqauUWjmKjyRFG2ASW
 CYpqg48z+oSLXsP3bOMe/j7LQ5XhwXK8/DHY95nFUU8/+Sp3OqaDhX2UcxAEZiPlzRzpXEfpcwZ
 FKkAIWeDCZ9kv7D4vNt4P5JRWZOrDNsEkHTS307hVBbE50n5XlRPZu7w3QD7tYGvs6/Ce4XuXvA
 qt+2X+8r71gqxvHYZ7y8FP2Kv1O79x+BQt/0lalLYZv9BCjqzq+JQNqQVmWFxzWjkRxp+g94hwK
 zngXyOVsI01lrZ5iwm/N8sE/NEvJG1KGgnRCISEWj3mTwNE284qruQgfGIgT0Jk6j+0dsDMKovx
 IPVmQ4nDNwNiDZ0EUjPIJXIAmSZN9AYAEeTEZhGQ==
X-Received: by 2002:a05:6000:178a:b0:4f1:3630:f725 with SMTP id
 ffacd0b85a97d-4f13630f810mr22079585f8f.47.1798243977009; 
 Fri, 25 Dec 2026 16:12:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa439c8b8sm43453159f8f.19.2026.12.25.16.12.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 16:12:56 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 00:12:55 +0000
To: Nexory <NexoryOSS@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d0f15a55bb8e8467b75a5cea7e5787e528df131
X-Gerrit-Change-Number: 2483
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2483?usp=email>
X-Gerrit-Commit: 8c108a1bde98da8e07e6aa5b610dda6e99ec20c7
X-Gerrit-Comment-Date: Sat, 26 Dec 2026 00:12:55 +0000
In-Reply-To: <gerrit.1798239500000.I3d0f15a55bb8e8467b75a5cea7e5787e528df131@gerrit.openvpn.net>
References: <gerrit.1798239500000.I3d0f15a55bb8e8467b75a5cea7e5787e528df131@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjM5NTAwMDAwLkkzZDBmMTVhNTViYjhlODQ2N2I3NWE1Y2VhN2U1Nzg3ZTUyOGRmMTMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <472c2254e4f67d03e7085137753b47af726c69f0-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhFPE-000000002UT-3Syk
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl_openssl: don't
 use a partially loaded CRL file
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 NexoryOSS@gmail.com
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0381799760043775015=="
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0381799760043775015==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="5541x5MSvck="; charset=UTF-8

--5541x5MSvck=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Nexory=2E

Arne Schwabe has posted co=
mments on this change by Nexory=2E ( https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2483?usp=3Demail )

Change subject: ssl_openssl: don't use a partially=
 loaded CRL file
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 1:

(3 comments)

Patchset:

PS1: 
I am not sure about this=
 approach=2E It seems to catch some error conditions or half-present CRLs w=
hile still ignoring other error conditions when the file is missing a compl=
ete CRL=2E


File README=2Ewolfssl:

https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2483/comment/da3ec6a4_6aec1d48?usp=3Demail :
PS1, Line 33:  * Rejectin=
g all certificates if the --crl-verify file is damaged, the CRLs
corrupted/=
invalid is a more common term than damaged=2E

Better 

If the crl-verify f=
ile is invalid/damage, OpenVPN with wolfSSL will continue to use the previo=
us CRL file instead of rejecting all clients=2E


File src/openvpn/ssl_open=
ssl=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483/comment/813de9b4_=
2b573a61?usp=3Demail :
PS1, Line 1418: #endif
If I read this code snippet c=
orrectly this will now reject any CRL file that has any data after the end=
=2E

Simply bundling crl and ca like cat ca=2Ecrl ca=2Epem > ca



-- 
To v=
iew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483?usp=3Demail
To u=
nsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: o=
penvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3d0f15a55bb8e8467b75a5cea7e=
5787e528df131
Gerrit-Change-Number: 2483
Gerrit-PatchSet: 1
Gerrit-Owner: N=
exory <NexoryOSS@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Comment-Dat=
e: Sat, 26 Dec 2026 00:12:55 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Label=
s: No

--5541x5MSvck=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Nexory=2E </p>
<p>Arne Schwabe has posted comments on=
 this change by Nexory=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2483?usp=3Demail">View Change</a></p><p>3 comments:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>=
Patchset:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margi=
n: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483?tab=3Dcomments&amp;usp=3Demail=
">Patch Set #1:</a> </p><p class=3D"blocks" style=3D"white-space: pre-wrap;=
 word-wrap: break-word;">I am not sure about this approach=2E It seems to c=
atch some error conditions or half-present CRLs while still ignoring other =
error conditions when the file is missing a complete CRL=2E</p></li></ul></=
li><li style=3D"margin: 0; padding: 0;"><p>File README=2Ewolfssl:</p><ul st=
yle=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 =
0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2483/comment/da3ec6a4_6aec1d48?usp=3Demail">Patch Set =
#1, Line 33:</a> <code style=3D"font-family:monospace,monospace"> * Rejecti=
ng all certificates if the --crl-verify file is damaged, the CRLs</code></p=
><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;=
">corrupted/invalid is a more common term than damaged=2E</p><p class=3D"bl=
ocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Better </p><p=
 class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">I=
f the crl-verify file is invalid/damage, OpenVPN with wolfSSL will continue=
 to use the previous CRL file instead of rejecting all clients=2E</p></li><=
/ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/ssl_opens=
sl=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin:=
 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483/comment/813de9b4_2b573a61?usp=3D=
email">Patch Set #1, Line 1418:</a> <code style=3D"font-family:monospace,mo=
nospace">#endif</code></p><p class=3D"blocks" style=3D"white-space: pre-wra=
p; word-wrap: break-word;">If I read this code snippet correctly this will =
now reject any CRL file that has any data after the end=2E</p><p class=3D"b=
locks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Simply bundl=
ing crl and ca like cat ca=2Ecrl ca=2Epem &gt; ca</p></li></ul></li></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483?=
usp=3Demail">change 2483</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2483?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I3d0f15a55bb8e8467b75a5cea7e5787e528df131 </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2483 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-O=
wner: Nexory &lt;NexoryOSS@gmail=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@li=
sts=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Nexory &lt;NexoryOSS@gmail=2Ecom&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Comment-Date: Sat, 26 Dec 2026 00:12:55 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: No </div>

</body></html>
--5541x5MSvck=--


--===============0381799760043775015==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0381799760043775015==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0381799760043775015==--

