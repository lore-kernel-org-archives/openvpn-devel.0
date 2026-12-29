Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E63606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lJcWy2v1;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XxqtZWS7;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EWNmY+bh;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fSrfgX2W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=atYH8Mf2ms5IaNfjXFnq5uA71pO/FonLyGUPP2vBnr0=; b=lJcWy2v1G/piMlb9RM/FlRG3JM
	NiNnx+LFZCyxsaAcaoucBVLIKqfUNzFQNncqiZqCumRUYqfRLf89+CnxFheaWl2XmoLFGvV7STlU9
	skLnteOGI3agCbmbnUWPTX3SMXmIwLKbsIOs9sbh2L5CDmIGFdua7V3ytOVlzgOLBdhM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiUpa-000000007vz-4BUV;
	Tue, 29 Dec 2026 10:53:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiUpP-000000007vl-0xAm
 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 10:53:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LKWLBlMN4lcy02FUilY2iEwUxcr0m0PDqWQiLJaozJs=; b=XxqtZWS7lTdLvLqmDSpjjkHarb
 6xvBcNLmp1vqsrZAi0bovr02HnkPePUk7BxOVxXQXVML9mMfxdBNk58N4ld68uNv0jsZDSEWB4Ybp
 VLViJyLObbH3V3V08X2CdtPXS3lhUfWwvWf+U99+5aJ3ZmIX3l0cwYhGDvPRK5fmYGiA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LKWLBlMN4lcy02FUilY2iEwUxcr0m0PDqWQiLJaozJs=; b=EWNmY+bhvERaR/rgMUTJwNNxF/
 RlUOF8ZNzxI3GDEd35oEOSVT7DybepIAuq2rKgj8OBCACahDdMThA9xKetccce3+LlBD3VqfODrbJ
 fiSJtgLGmT9mOoXFdFz3P3dpSYyO+HvqAwJVkokzEqWM2ZYbRex8Q9MgHEI7p3XVm9c8=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiUpM-000000007kN-20Yv for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 10:53:13 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so36220175e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 02:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798541586; x=1799146386; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LKWLBlMN4lcy02FUilY2iEwUxcr0m0PDqWQiLJaozJs=;
 b=fSrfgX2Wn+A/7t3ouxcpT36CieNPOCq8J9OT1zDaayrpGd7S3j4gs6Zq70JzoSEtX/
 kdDL/z9+GDD6ii9Hck0NzjOWeZMOW7h68K/P4QeEpxuqZYeqvIgO90UpWAmvfuZFlrmd
 53JYj9pHBt98fCYyumOhMp49wpm616m68UFcBrMJ29FKuDnR7RI0VZ0Fx3/JeAYrZ8xd
 ip2H6pLUDXlaV7R8xonNS0jw18yYl9R+3XYRdpCYNugVgR+xG6uAclAMxrzm+pqPuRsq
 F0eWj3D+X3NbtFIS6zFIuZqtESnz4Usucn+aySJRVHrEhh14rr1axBKIQFy5qDrqPq6V
 5pGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798541586; x=1799146386;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=LKWLBlMN4lcy02FUilY2iEwUxcr0m0PDqWQiLJaozJs=;
 b=yTIgXVAfZvR7yhZ5DM8wBmq98W7JwagmY/ZSWzOUwaXvs9evN58Xhb8rguQ6lB4Ho4
 XqxkqivX0Rbu9NR8p0x9EQa+XX8q0Glli+ON2CNisJWSmVghiXxFQi7xauLrfXXReyBG
 FX5tmvx9i9g/1EY9XbV6CpIVnfxLJRJz00dAawmYHgYUIxoE259lkMxXRRP9/pL8ZT4a
 uhroGmYfh00RoHDOCldNz8WVo26TatVNGREzTMXg6OaK8wRP3KSPNZhb0Cmom1okRdTP
 qnP74Po10ZQIMuiyP6i8FKeRGNmk0DlUqEcV+Y4jcfBhWiqBtqifDBeWluFamID6Xx/h
 G+7g==
X-Gm-Message-State: AB4q+uFb7hzX6qNo5b3zpzZXmIwJ93vzCsPNIf2EYgMwPscd6oc4156R
 e1tZIegNr1KdViacbCil8yzVoTATFiWuM+YW0NrtNGhocMovjnmvv3jcaevciqJbtItRUtVklLU
 ASt5We5BG2T2tsAybrLVJR4due3IYNXxDyZmXY67dHCRhTaGbufojciUdW1ZxMY0fuCUzKuxKWQ
 G9NRXqlw==
X-Gm-Gg: AZFdTZe7ka7TNkPNq4xOLCPr34wYxAlT/cRz0G/ql93KFJW9ADtuX4d+Arz80gZY0sl
 58J+yWeGuD9HxDx4GAaJw13QwR8LF8vDasmx/nHBr9FjYrcRCnJdGLMFHobp9uzm13MeaycRzC5
 z+kvDOmwVimkLo90QbRjqcZvls/t2nAkrbEwHd0euHcOkcBTKZjqJHMq6dvEp57w3a0yXfk7VsY
 AzQt9XvfRTnVPEeYwnXw4of2HhKWzBQiQi1QyZ3qg3lowmKz6AyS7RS8aGPbjMw0EdBpSydDii1
 NQaGRa3for+sjADQHTIMQxYHUfaChylSWulk7An99EFFoR2O3mAlapzJUhc5Num41n09CUNgwZR
 u6C2qE980ZHMrft0/SMPJarRHDSwtGwm8Q0qOXzVQgWlu717Af+eMTbN2uO8IH+1xJlH9dDJ+pB
 ZowYuQPgzHq9HBspglgshuB5JPQGlV2IIp52Xf5OuCplzZs9cSppYYIx/vHM32jBBL0NZ+baZv2
 u74l2TnkkyWMJXi6rOHBC+v8r2A3ZhuDDx7Snqvio38KwjwxzD1KdF8mCAj97GRuQR0FUkfsptv
 Mf3HBhB06YLm7+MWPxXnhlvpiURV3i42c90KvoSDaOmCU6yHXKaEf+mzgMimmhMadUEgcAunlZe
 rCUT5N/2Li+MHaklZ9yeNy9sHhb0zn/enI5Yi3fAQwe+qJ+2Jw/5JwxAgVq1JoV2vUPnGT6KqRM
 sQHO568FbiuVk1yzKRp1QjgfqOYD6/qCF4nd4KwA==
X-Received: by 2002:a05:600c:c4a7:b0:4bd:b54d:318e with SMTP id
 5b1f17b1804b1-4bdcf8d71c0mr352795745e9.21.1798541585655; 
 Tue, 29 Dec 2026 02:53:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef405b942dsm69593608f8f.20.2026.12.29.02.53.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 02:53:05 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 29 Dec 2026 10:53:03 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04
X-Gerrit-Change-Number: 2501
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2501?usp=email>
X-Gerrit-Commit: ecf6d4b739bca907e9d7d5eeda292eea35308b6c
X-Gerrit-Comment-Date: Tue, 29 Dec 2026 10:53:03 +0000
In-Reply-To: <gerrit.1798501616000.Ica34d9d921360af8ea7c20c299d68aab455e0d04@gerrit.openvpn.net>
References: <gerrit.1798501616000.Ica34d9d921360af8ea7c20c299d68aab455e0d04@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTAxNjE2MDAwLkljYTM0ZDlkOTIxMzYwYWY4ZWE3YzIwYzI5OWQ2OGFhYjQ1NWUwZDA0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2e392d471185a23b39edc1478467bc4cf44b26a3-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiUpM-000000007kN-20Yv
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Align --tls-groups
 behaviour of other TLS backends with OpenSSL 3.5.0
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7982216656055308600=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7982216656055308600==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="CCPMhMqf+aY="; charset=UTF-8

--CCPMhMqf+aY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Gert Doering has pos=
ted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2501?usp=3Demail )

Change subject: Align --tls-groups b=
ehaviour of other TLS backends with OpenSSL 3=2E5=2E0
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review-1

(1 co=
mment)

Patchset:

PS1: 
The FreeBSD test fails with a crash

```
o[ RUN   =
   ] test_set_tls_groups
oOpenSSL: error:04000067:object identifier routine=
s::unknown object name:
oWarning: TLS context initialisation has warnings=
=2E
oFATAL ERROR:Failed to set allowed TLS group list: secp384r1:nonvalid
o=
Expected assertion FATAL ERROR occurred
o[  ERROR   ] --- Test failed with =
exception: Segmentation fault(11)
```

this is with OpenSSL 3=2E5=2E9



--=
 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demai=
l
To unsubscribe, or for help writing mail filters, visit https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Proj=
ect: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ica34d9d921360af8ea7c2=
0c299d68aab455e0d04
Gerrit-Change-Number: 2501
Gerrit-PatchSet: 1
Gerrit-Ow=
ner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doerin=
g <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Comment-Date: Tue, 29 Dec 2026 10:53:03 +0000
Gerrit-HasComm=
ents: Yes
Gerrit-Has-Labels: Yes

--CCPMhMqf+aY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Gert Doering has posted comme=
nts on this change by Arne Schwabe=2E</p><p>Patch set 1:<span style=3D"bord=
er-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;backgrou=
nd-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail">View Change</a></p><p>1 comm=
ent:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0;=
 padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px=
;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?tab=3Dcomment=
s&amp;usp=3Demail">Patch Set #1:</a> </p><p class=3D"blocks" style=3D"white=
-space: pre-wrap; word-wrap: break-word;">The FreeBSD test fails with a cra=
sh</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-=
word;">```<br>o[ RUN      ] test_set_tls_groups<br>oOpenSSL: error:04000067=
:object identifier routines::unknown object name:<br>oWarning: TLS context =
initialisation has warnings=2E<br>oFATAL ERROR:Failed to set allowed TLS gr=
oup list: secp384r1:nonvalid<br>oExpected assertion FATAL ERROR occurred<br=
>o[  ERROR   ] --- Test failed with exception: Segmentation fault(11)<br>``=
`</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-w=
ord;">this is with OpenSSL 3=2E5=2E9</p></li></ul></li></ul><p>To view, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail">=
change 2501</a>=2E To unsubscribe, or for help writing mail filters, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a=
>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div i=
temscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><l=
ink itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/250=
1?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></di=
v>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div st=
yle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:=
none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04 </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Number: 2501 </div>
<div style=3D"display:none"> G=
errit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Sc=
hwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div=
 style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Comment-Date: Tue, 29 Dec 2026 10:53:03 +0000 </div>
<d=
iv style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"dis=
play:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--CCPMhMqf+aY=--


--===============7982216656055308600==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7982216656055308600==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7982216656055308600==--

