Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EA9606A69C
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iJGdMPlx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dpCLWVHx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lJ7Y4aSR;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XyadWX9s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jdEXASpy3JO24i2nGFdK2wrqSUNcwk84eCu143dpagc=; b=iJGdMPlxiLMjT6jrT6invKxOeL
	stLE1PexFIEcSHlQ/jen0umT7XuEr6GcAB694wxjWQuC4T7fffmS4wkMNWkqgSw9bCdIRxrlKpLRx
	Ne17Q6wUUwBOiO4FxPmI9x/CRswC4YtWyQ+rlWm46PzE9i3eD6U2zzCFZLFsfZQxcVRU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xasRY-0000000022W-3JzO;
	Tue, 08 Dec 2026 10:29:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xasRX-0000000022P-3iIQ
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:29:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l5MtHEqaluZ40BxC0JWpdf3/dbEXtk+KqRt89jBDNAk=; b=dpCLWVHxhU32R4FRK2DVuVSBxX
 IP+3sTBXMD1xscDn2jgPRxIIJv+iE4wk2rgF7b7HvBVhGwACtptoqcxPWUEfQXoIKG+Mce84HJsAM
 7zNZFC+/oe2OxnMk+kKktUqX88rwPlylUWDaN8LjcpQSs9S41xD/ioKoEu4KNnC62B8Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l5MtHEqaluZ40BxC0JWpdf3/dbEXtk+KqRt89jBDNAk=; b=lJ7Y4aSRYfy7c7HYmSS4eFVeGg
 NpQJploniaVRqRydo0XjOS1jcMJG27weLnrrFTHrOYwy7FUeRYsW4kx9Jb4RxLWVYBdN05/CsRsN5
 FOFsW3LperHzZegmIO9nZ+65OBtmQPijSQgBhtDApGqx0ZRUzIBDJ33qzNt3ko4rZQ1I=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xasRT-0000000083B-47fC for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:29:07 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so3607702f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 02:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796725737; x=1797330537; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=l5MtHEqaluZ40BxC0JWpdf3/dbEXtk+KqRt89jBDNAk=;
 b=XyadWX9shWWdlnSYi2qcu7YXfQdCUAp4dkevKFPXBPUgFADPJFS326eaJyjrEk+4U8
 CohH2xXemVp/maSGgCgQUzLlgNk+tjyDLnM1zcp+V+cl9OxAs/flIzZDYRFrM25qTqzX
 WIXXL73TxE+hN0K2cexYnv5nHnQ2VcPZvLiBONbvHDFFOYAaBGygZqlIn5+usA/b3qTc
 1Y07XdkO1AxlEor0tE2316uDWsQFFsW6cYRRqxafl21p6/stappuzdQZh7+T/meZXdsT
 j8ZcLY0Xs4uCBGnvrZx1itJ5xE2YjAcdB30eQtf7fU7WyhdZdxc7emNvBkks6yVkzAKH
 H94A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796725737; x=1797330537;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=l5MtHEqaluZ40BxC0JWpdf3/dbEXtk+KqRt89jBDNAk=;
 b=gnnAF3WULVoJTXtu2p1hQm/KkGLuDSA8HbqwyynC5qSLMdYyJNw+D+NmBgxcztob97
 TLJzz9YZ2HZo+pdOIbdSD9+Zb59mkwOBUMEZg0tbmurj5O3OudTJJZgGois+319un7nJ
 af2aCZtWUeUbt2441BfmwxjJt6G4M3dPEK3pJcR9GK2Us9pEhKQr9DZ0dQEjX2UBFZsx
 KFgkHb3x+joXc5w/zRbsiEjuF4M+NlSVEMXEtcDT2U8R4NxxlYnAw7MVGJcQIa7hfiGw
 DiWhPxvurgtGaQZ534v9J7uTV8MyYravZLRyU6c/UbbGr6etuwj2LFcLCkk2RTC6zctX
 6H4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEYpcTsmJaIalyox0ocI8g+Vz1/hojTACHiu42Jpns6EIe1o3ojcD/+z3ZYSM7ZmYwA2KbR4CMeck6nEpwh@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHyWdSaOr+8ft8fu1j/dpaN/RokyeLsrr3uv/xYXb48gWCGogvi
 TRgWY6DQUoGqGo1UXvAi7ITqUXlG45bi6lCNnNGBf3CC2a8XTgLumjCrf3JraJblIxBU5TRvh0O
 eW8pR2VYx5ssk8fn0vkAVE+X2xuXR0LsB5OaAPwsDykzHWYTgedctcSKIYaNVK2RxKSySEunM5M
 c4ii0qgg==
X-Gm-Gg: AZFdTZfa7ULdG0UX4ErxYxrzhrFIcsBiuAO3H1y7j5Wuu/U77/JdXKrEhpkyZL5IK+K
 KwjCN35CFNIVHzkg3QKtS02uG5xko4D2NkZhIsH9i2Tzp9o4vPg+9Y2aIfKVusnhNxrWQUWNTuF
 5UmmYrTCuQvhZZZRPbK2c44LN6TsqE+b3/GO4NVdSd7VC5QRpCRHxLqX4q6Z0+BqzFVUIWAWzcl
 Bm/sdgV92aFcilnBqxkrZb9jbcRIsoerAujH98QYlsdn0iMB8QdnHsYrIpyqEo+dDjVmxknJYlU
 VTVLBrLczAGedErM+1fLCdK1hum+HusyOECnAW51UomyjRgxRWNOrXDnSql89usj3ptorqOxpJQ
 os+9hiEo581yssz/4YiKUKkhbuy6sAcWds2qdxZZhLxC7+Od9GEquW2V78tSrAiPj3CmQcDstEb
 akQJmiWIhL0OiMFLn9MidHQKF5a4Xz4dqUfVZVl17Bq9EIf+JBfg+U22nCQ450hjichK8C7pBwb
 HSMnfACxbZk3/Gycw6E9nqAcvW5jbJkf5e/uHyrBYwEhYDl/SEBuSsCJ92yiaz3+pcAg7+sQGg4
 IhDbU2BF+CtKcTuYsis8ohLyeiRN4akZ2/foWwwElSSUABsRLPMMR++kRJ/5VxVK2woiu0B0nfv
 9BUOWEVWxQfCeTbwxOP/qKRqBhENnXCLjeBH0OIj2wo/yROzoT6So/kD20y7JkyCPowWuDBeuSK
 6A1jJuou/eskUwn5/z1+wvBd+za8M6L8a6AYc=
X-Received: by 2002:a05:6000:2403:b0:49f:800e:aefc with SMTP id
 ffacd0b85a97d-4d1e89e5975mr28672646f8f.14.1796725737200; 
 Tue, 08 Dec 2026 02:28:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dd8da3e9cfsm5325511f8f.32.2026.12.08.02.28.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:28:56 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 10:28:55 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907
X-Gerrit-Change-Number: 2395
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2395?usp=email>
X-Gerrit-Commit: b22a66dcd61ff251d14c13f1dd9e1b437e4e1ca8
X-Gerrit-Comment-Date: Tue, 8 Dec 2026 10:28:55 +0000
In-Reply-To: <gerrit.1796232760000.I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907@gerrit.openvpn.net>
References: <gerrit.1796232760000.I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMyNzYwMDAwLkkwMDAzMmJkMDZiMzJiYmMxOGJjZTA5MmUyZWJkMWVjMGM1YzdiOTA3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8182325226b188b10cf8672ade22dad8c8f57b61-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xasRT-0000000083B-47fC
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Move the
 probe TLV rules out of the generic TLV layer
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, lstipakov@gmail.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7279946624374548641=="
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7279946624374548641==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1LvPYEe5E74="; charset=UTF-8

--1LvPYEe5E74=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Lev Stipakov=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3Demail )

Change subject=
: probe: Move the probe TLV rules out of the generic TLV layer
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: Code-Review=
-1

(1 comment)

File tests/unit_tests/openvpn/test_probe=2Ec:

https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2395/comment/ada7752d_7dd34b6e?usp=3Demail =
:
PS3, Line 365: test_probe_find_rejects_unknown_mandatory(void **state)
Id=
entical to `test_probe_request_find_rejects_unknown_mandatory`=2E One of th=
em should be dropped=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2395?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907
Gerrit-Change-Number: 2395=

Gerrit-PatchSet: 3
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openv=
pn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Lev Stipakov <lstipak=
ov@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Comment-Date: Tue, 08 Dec 2026 10:28:55 +0000
Gerrit-HasComments: Y=
es
Gerrit-Has-Labels: Yes

--1LvPYEe5E74=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov=2E </p>
<p>R=C4=83zvan Coj=
ocaru has posted comments on this change by Lev Stipakov=2E</p><p>Patch set=
 3:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px;=
 padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3Demail">View Cha=
nge</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li=
 style=3D"margin: 0; padding: 0;"><p>File tests/unit_tests/openvpn/test_pro=
be=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin:=
 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395/comment/ada7752d_7dd34b6e?usp=3D=
email">Patch Set #3, Line 365:</a> <code style=3D"font-family:monospace,mon=
ospace">test_probe_find_rejects_unknown_mandatory(void **state)</code></p><=
p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">=
Identical to `test_probe_request_find_rejects_unknown_mandatory`=2E One of =
them should be dropped=2E</p></li></ul></li></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3Demail">change 239=
5</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I0=
0032bd06b32bbc18bce092e2ebd1ec0c5c7b907 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2395 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;=
lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;open=
vpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none">=
 Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2=
549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue,=
 08 Dec 2026 10:28:55 +0000 </div>
<div style=3D"display:none"> Gerrit-HasC=
omments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </d=
iv>

</body></html>
--1LvPYEe5E74=--


--===============7279946624374548641==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7279946624374548641==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7279946624374548641==--

