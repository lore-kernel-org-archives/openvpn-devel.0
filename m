Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F553606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fc9ebmaP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XxZqzsXj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BPmT3yco;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AVuASnxV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Qs2sVMz39cHkTJpcZL1j2LKprL/nfF/8kz75aJg0Yl4=; b=fc9ebmaPCRttwBfemolquF8g6T
	SS0KpM63MsUCVAFsWEGXJKi8J1nhkcHxDoqsUki6cF3iGxYcH4JedMxEqQRlNbeBq/rGl0RhTDwyy
	KEyF0XqprKTxMffzhYzogRhnapbVX8srPg5VJCbCCOeAcHlKOw+hkPUBlZT2a9F4LKmM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgIaE-000000004E0-3kcb;
	Wed, 23 Dec 2026 09:24:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgIaE-000000004D5-056m
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 09:24:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=e2W5EcrVaE4wgi0lzcwyApxfbhuYmyy2s2JEeagGHYg=; b=XxZqzsXjo2yyES8/6NfPxD37W+
 +rfqlgy/b9Svi0uaDjq9RMSKEC1FKCH0bF2nqj8G8jEc8lQTYM7kIh/y9I0hc5tU+SBVUKwRm4OmK
 or1OqreqiGSDe5v7VMyxaSkt/vnaJKTztRDSLEaYjCsOXotv5LDe4nzDfJArnVqzCqsA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=e2W5EcrVaE4wgi0lzcwyApxfbhuYmyy2s2JEeagGHYg=; b=BPmT3ycoPdD3DDWEImnyfUKckH
 KEXf+Zkwz76AU94SlGAYn1N0UDoCy0caPwYxQfzIWW73VLKrIWbP795UO7Eob/F/AuIlnEk3QNRWF
 supPAKX62/1DVUOD4bHDzL8ior3TMlBlTu7f1+nlwLpfUf93jMt6qtVeraqX5FJJLfLg=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgIaC-000000005e2-2y4i for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 09:24:29 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca7c7so9922025e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 01:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798017862; x=1798622662; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=e2W5EcrVaE4wgi0lzcwyApxfbhuYmyy2s2JEeagGHYg=;
 b=AVuASnxVpYSoNqt4UZllhIbsS4YLc5ji+ifKZpBm20V4REkVJ+LoquROwdKSMZcGco
 LcHF1CZxyfKlv3ghEe7BRdtrtIoN+PB27cFcPswtZlBIiBq2Khvn5W92rm1V5gdTYPyR
 ksjF2XymYerse3CdkFwL/HmZJxH98iMWo3K8rxD50y0600ukWonDYqLLAbQms/rksBRT
 cvlf6YjPhebjXxeXk/d4vpy2HRjoErU1wxMPGHfqhMLluDmfazvFCGA/H7B/5iGspVGS
 eorSYUcamuaOxQKxiiIYwUJAZ/YtVkEKrGooYFg/WRHJ/Uspq5qTJs4zuzR4VnDZoyth
 Iy2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798017862; x=1798622662;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=e2W5EcrVaE4wgi0lzcwyApxfbhuYmyy2s2JEeagGHYg=;
 b=PSfASeT9kfJb2yGvJWwXw/rCzR0PUu2pvxOlmeWHt/OkNoXVrX9lu4QF8WJIlACS8V
 HTHJteYJA37oUdSnWrLGCnd5giuU2n/HeTiWUFnsCjIzKidIB0RAxzl34uJECCK5xlli
 +xmE1Y9nNGUpcIcEfn+d9BDtJLRYKqqqhLO3vDMxtnyFh9J8E/btZE/nm4HuVkaYnOXf
 m7A1mzjRRZ26pybFL5BNTK9tKWvRoutVuYdhPC1H3Y/tgAoxSKgx47R6GfAQuZMVnT+2
 z4iFXZD5kmx87Ja9Pzs4LHBqS5to5Jq+HBtIGy/B/MwNU4LdIop7nv9y89d+LZt9TGXQ
 0IOw==
X-Forwarded-Encrypted: i=1;
 AL+hErENUO1SSfYPciwxO4BgkkCVsyP5VjrMwC6eeyvQ8d/PbCcUTc0gHTh09hpgVEhNqiGn826XXESHmZiOH09h@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEtGkMTqGPOaXKbZEdM3uncmyGwuGBwCLpVYaMaagh9OF2ZweIk
 hZPtMv2G8QNCiOxVEojyvXUgBk9CJuNT0jSw6TzMVOYNG2WQHx8JKhx0B8ZQfpcDjPlhWL5ell3
 zlCJFb+bsMvZl+mka6DlQ4DdiSG0VOOfjZGq1AR0UGmHUqsKCB+kDNahQCgoKNLA7sazkVVEvau
 ZAcFnaag==
X-Gm-Gg: AZFdTZc2w4I0p4KUtat0pOs1pBqZE7pXd9whN5rkqg2+Q5NOgd+LVBPKtALx3ScYE7V
 KGnPpJ8jfe/KnYMsEHAOizyaHnArykjOrkEw0qg6dw7OV1vPZE7ecmsbDQ7hL16MTKqQcp0WQfu
 vbHlkpA2VYbxUM9pT31r2x/DQdEFPyIlvoHLYPRGwZKx5QEdbMe4p2qGKO/lrIcrABAwszChZzQ
 CRZr/qUZSkOiHPvDmeEkvzHIHg/KQOVV5evlq4U0ESIwxV+yXQ8kAVlLWHkI6m0U4hOud2s/5Jx
 LNvYasADLaJRc8WXEGOrBzhtjeoS8WXRmOgCw4YL0iCAk6SvQLPenqi88lMeqfbojTXVZ+yjZ62
 pHpkjwBgLCQ4k7sJyMrCw055OWeNrCj3fOm6mZa6f/oDSvqRzPODHhXsxKhrK5ASU+6QcrM4/x1
 QA3C4aN+kJGF6v4jgKS6ORSE8epEowinMCwVaEzHeYnwuWpd277TLSrsuB+/n2I27GTB4FXVxy6
 MHYTXXS8eGfTSg78DJWXeqFRQR4LDgkAy0D7dPj3TbJFRhNqrEhqRNpNSbATjtS5s81oJKa/yPM
 ZX0DRsBckRK4v2tr7AJ16bcoHTIZFrarc22bPpQFBAmM3FYCLhjZBvO3cMjehiRUk+OMA3hPSvV
 gjOpgCfF35OBDnpqCkqyXbO3WbXOudbe1+R+CZsWW6eNBhVonFTKdJCDtNVBkuGNorYRzqdKfen
 nRSQMNs3bWwRcsK0cJON/ztRORQYw8AqAskvV/XQ==
X-Received: by 2002:a05:600c:198b:b0:4bd:d50f:5342 with SMTP id
 5b1f17b1804b1-4bdd50f5b43mr76225865e9.15.1798017861899; 
 Wed, 23 Dec 2026 01:24:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdd83888d2sm39801485e9.4.2026.12.23.01.24.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:24:21 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 09:24:19 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 37
X-Gerrit-Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb
X-Gerrit-Change-Number: 1748
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1748?usp=email>
X-Gerrit-Commit: 8e3ec8529de897c34e53cbda81b40242c47cf8ec
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 09:24:19 +0000
In-Reply-To: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
References: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkkzNzVhNDE3NDkwNjBiN2QwMDY2NDdiYzI3MDAyYzU1NDM2YzhhOGJiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9b163f6a9a8f200235739d18a0538935810c9abd-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xgIaC-000000005e2-2y4i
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
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0755830847320200049=="
X-Spam-Status: No, score=-3.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0755830847320200049==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="dCmpkjmkpv8="; charset=UTF-8

--dCmpkjmkpv8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici, Steffan Karg=
er=2E

Lev Stipakov has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail )

Change subj=
ect: probe: Measure probe RTT and add max-latency-diff to --server-probe
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 37=
:

(4 comments)

File src/openvpn/options=2Eh:

https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/1748/comment/5f18d3c7_c0d89599?usp=3Demail :
PS36, Line 346=
:     int server_probe_latency_margin; /* --server-probe max-latency-diff i=
n ms, or -1 */
> Why latency_margin instead of max_latency_diff? (Or the ot=
her way around, either, way, using one nam [=E2=80=A6]
Done, it's max_laten=
cy_diff now


File src/openvpn/options=2Ec:

https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1748/comment/74b7167d_d9e0d6a7?usp=3Demail :
PS36, Line 163:  =
   "                  connecting and try them best-first=2E\n"
> Can we hav=
e the max-latency-diff unit (ms) in here? Most other options also say e=2Eg=
=2E "n seconds"=2E
Done


File src/openvpn/probe_client=2Ec:

https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1748/comment/2c3a7dd8_45cca714?usp=3Demail :
=
PS36, Line 211:     p->sent_at =3D run->last_send;
> We'll be using this to=
 measure ms differences, but a wall clock might jump and it looks like the =
com [=E2=80=A6]
Good catch, on MSVC that made the RTT useless=2E All probe =
timing now uses QueryPerformanceCounter / CLOCK_MONOTONIC=2E


https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/1748/comment/d29951e7_6c67cfc0?usp=3Demail :=

PS36, Line 369:             openvpn_gettimeofday(&arrival, NULL);
> Same a=
s above: high-resolution monotonic clock?
Done



-- 
To view, visit https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail
To unsubscribe, or fo=
r help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Bra=
nch: master
Gerrit-Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb
Ger=
rit-Change-Number: 1748
Gerrit-PatchSet: 37
Gerrit-Owner: Lev Stipakov <lst=
ipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Stef=
fan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@li=
sts=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>=

Gerrit-Attention: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 23 Dec 2=
026 09:24:19 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In=
-Reply-To: Steffan Karger <steffan@karger=2Eme>

--dCmpkjmkpv8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici, Steffan Karger=2E </p>
<p>Le=
v Stipakov has posted comments on this change by Lev Stipakov=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail">View Ch=
ange</a></p><p>4 comments:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/options=2Eh:</p><ul=
 style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0=
 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/1748/comment/5f18d3c7_c0d89599?usp=3Demail">Patch S=
et #36, Line 346:</a> <code style=3D"font-family:monospace,monospace">    i=
nt server_probe_latency_margin; /* --server-probe max-latency-diff in ms, o=
r -1 */</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; marg=
in: 10px 0; padding: 0 10px;">Why latency_margin instead of max_latency_dif=
f? (Or the other way around, either, way, using one nam [=E2=80=A6]</blockq=
uote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: bre=
ak-word;">Done, it&#39;s max_latency_diff now</p></li></ul></li><li style=
=3D"margin: 0; padding: 0;"><p>File src/openvpn/options=2Ec:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1748/comment/74b7167d_d9e0d6a7?usp=3Demail">Patch Set #3=
6, Line 163:</a> <code style=3D"font-family:monospace,monospace">    &quot;=
                  connecting and try them best-first=2E\n&quot;</code></p><=
p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding=
: 0 10px;">Can we have the max-latency-diff unit (ms) in here? Most other o=
ptions also say e=2Eg=2E &quot;n seconds&quot;=2E</blockquote></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p=
></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/pr=
obe_client=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748/comment/2c3a7dd8_45cca7=
14?usp=3Demail">Patch Set #36, Line 211:</a> <code style=3D"font-family:mon=
ospace,monospace">    p-&gt;sent_at =3D run-&gt;last_send;</code></p><p><bl=
ockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 1=
0px;">We&#39;ll be using this to measure ms differences, but a wall clock m=
ight jump and it looks like the com [=E2=80=A6]</blockquote></p><p class=3D=
"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Good catch=
, on MSVC that made the RTT useless=2E All probe timing now uses QueryPerfo=
rmanceCounter / CLOCK_MONOTONIC=2E</p></li><li style=3D"margin: 0; padding:=
 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/1748/comment/d29951e7_6c67cfc0?usp=3Demail">Patch=
 Set #36, Line 369:</a> <code style=3D"font-family:monospace,monospace">   =
         openvpn_gettimeofday(&amp;arrival, NULL);</code></p><p><blockquote=
 style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Sa=
me as above: high-resolution monotonic clock?</blockquote></p><p class=3D"b=
locks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li=
></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1748?usp=3Demail">change 1748</a>=2E To unsubscribe, or for he=
lp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sc=
hema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"htt=
p://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I375a41749060b7d006647bc27002c55436=
c8a8bb </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1748 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 37 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ra=
lf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf=
 Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Wed, 23=
 Dec 2026 09:24:19 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComm=
ents: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
=
<div style=3D"display:none"> Comment-In-Reply-To: Steffan Karger &lt;steffa=
n@karger=2Eme&gt; </div>

</body></html>
--dCmpkjmkpv8=--


--===============0755830847320200049==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0755830847320200049==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0755830847320200049==--

