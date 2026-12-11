Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30A0606A31D
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZLX61tt6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Sg1KTjr4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jWdwNbLx;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HhyBcnjR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nwvKzt5E+FQuAW9NfjKW3mJGwlnkfXU6iSUy8zCQXt8=; b=ZLX61tt6P7PkKV52wLRZNeBANw
	RlyB11z/PtN8X4tsuQGcXo+Ln9xxKX8w64VyIikn+GJA4XaTr+33MQOM6HA9xL/RISLQ4qpYXzBDd
	3VB5gZZBnBMJyX6LgfVBG86t/E6Kz8Y0sUSb25TCwcJ0nDMD5yk0RyQVCrCTzRGvOnLc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbvYZ-000000003xg-3gSv;
	Fri, 11 Dec 2026 08:00:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbvYY-000000003xa-2YWL
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 08:00:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EqvrXZ9lIdauZLxQ04hesH1q5XwjL3MwMlxz+YbcGms=; b=Sg1KTjr4DBkifsJduEE7hwHov5
 OVTLieYqaOAmBpnDv4+us/tksNFV7LAD8YItKy4pFAcExVQG5e8mZIZxhF9TbQQKTQO+bN5Arym7a
 1nvAu06SMRWAvMY4QXFpvtF3918+kMpf9MKSJjwmLfiUFMwNdfGnu+sqFRtxNCz8ofb0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EqvrXZ9lIdauZLxQ04hesH1q5XwjL3MwMlxz+YbcGms=; b=jWdwNbLxmIwnO6B0fmWfXPSJvc
 6JVTQa+whXT+gm7mqPrkiKpjSejMWH/akLicS40yOwOlu8oQABtCD4gj9Ul2GWrGZySnkBhA6/282
 bEtli9VrROzi6Fj906bd3R+Fptpj6Tx1r5xHhEHQ7aOyokYQtKR6WZEqTIwf3TKGV2D0=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbvYU-000000004Xq-0G6C for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 08:00:42 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so369172f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 00:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796976031; x=1797580831; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=EqvrXZ9lIdauZLxQ04hesH1q5XwjL3MwMlxz+YbcGms=;
 b=HhyBcnjRpMhupQ3bfUYVvcb4cbfiuVkhGTBsMEAu4u9UTdq7ktG+/3+Hj6s/D8sMHM
 LZtfgZZTXME1BDvk4it0fA+CAxLWJbrsEHPxgVg2Gw0SxLR4dwnNOJAXnHFJZFYogcYx
 6NiGmnnxzPGZGiDzxS3Q0maTwO9rwZ8Icu8Y6J1VmCVPIIoAXNGCC1fKPTy7cCjzUrno
 tRgTXU24+JxnNLAyamQlBKnHJBVlN2vb9BeesbFMlyFbKogSlV99bZsm/CFZW/VTQZoA
 Sbe9sKULUhkubIfCndzCTrIt2/2PxD0QMzGBK1yC1rS9oPJ5QQZu+yHCiyP6qaOgFfD5
 Z+iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796976031; x=1797580831;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=EqvrXZ9lIdauZLxQ04hesH1q5XwjL3MwMlxz+YbcGms=;
 b=cdjFO1aH9kO8QirxL9ktkHhrthIQG2+t6vQuxsA+zeZGJVolAImF2x4QRTXyd1sAdp
 qq9XuZZ+VdcIjpxASKUgpfneph1EX5FKWUGnxz+njCAWHLcWyxJ7c308lIiLK63i/lyd
 NuK1TTqJopa+XRBkDbGiomxAZWCod4IH3YDEnC1rjIQFcBBKCjvogevGccCf1+kt3Ra+
 pdxK7/OWZv51pRzu1WS+H1qCqw3F+6AId2QOjEFDnUETJxlC5Vi4mXqGoS5TFlQuqyYn
 iNmhhN6Ludhz6kE15XLJOJaID1T2U1L6utUAohvcL8uoi7zmXughcdgJFOzPTYXBYTdd
 F5qQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHZnVzMI9gWEPYPVZCVow85zv595n0lG4qtK3+ef9oQbp4zQ6OfB+DdjeK0qkjWcRpwLixgTf9c3YY1j89V@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEh6Ts3j8SLROnXO13xzQKRcXvNIPqUg+QsTjQgwh/xDhYUGHTs
 g/FedWPPncRasCYJ37m/Qlqe8o0gV62T9yfuw0B9UNwcrAo6vocGvfHe/fkL7KXyd2wNqWBVnZ9
 elnG7323fLfkFzC7E2BEsBdsKOfh0Cvw/1ccecpvIyTIHl5uVhYj3Cq+Xe35+D1EMd5Grr5nFty
 yzKGWG+Q==
X-Gm-Gg: AZFdTZeDhuhIomF3r/ov7riig89fLcTlQBVZjhDEg194e7eSzFvTxEiuhvFoDU2hyXA
 D4+leBIh2Uicqdp9EFjYyiUcoQ5IwhPUwulvEWhrGunPS+UejaORUlTm4GdStMcviOmqNZ1hDiH
 45uhZ2CT48Ofm7pQ5I35pns+XXHc21fCfud3De8KNeE+TK3YDRJr7EOMaFc4o1/Ytan/i5E4mfV
 eSAjVQ4cEa+0fVTv/FEzUJpDla+zDRJbFNekdz2640LUopm4g3CIHuhyjyYefDA6Bd/BC5wdpMh
 YYbhAL1IjbhLAY/kTVafmzHuQyAiBQ7zvCuEVm+Gtb4OifzBh8P/Vh4JRl/SZx2GvDivzZW1Ygk
 d8ezVoICIo8/qfeGmLE48mvnL3EX+zu+iKGSDeRdY63rdOeIXsXMHx/ISjfxKJI1G0fWfu/aaiZ
 luUY8VaSBzMCHvYyZbdkp9AMwAvim+DmhyeHsi/vccfocRczCgAqEJ6oEyqvl0rQNt5NU9uI3Cg
 YjT0rDq8+jkJEf2aWFmwMzGwHKBr19Y5xVk7NENpqXazsh8W6SZCgj8t8Z0CeFxH/gnpLTDdvU8
 urpG+sS4umwh2IJ9nx+ZKX/bboWaZW8lc1h6zcKdlbdGx5y295gB6AzXA4pRCKdtoy3MgWYok0I
 teyTT4Xac0cGSAdiIG+YK28SmSNEdv/GuyV58ztSdWdS2Yv3z9/oA2+d8QzZTWS3ferFwuOHO2J
 k673rXaB6xiKPvRLquoELRF0OC4Oh05xmOXj7e
X-Received: by 2002:a05:6000:18a9:b0:48b:118e:7454 with SMTP id
 ffacd0b85a97d-4e33ed51a51mr2996744f8f.31.1796976025793; 
 Fri, 11 Dec 2026 00:00:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f6ee118sm3217369f8f.8.2026.12.11.00.00.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 00:00:25 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 08:00:22 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af
X-Gerrit-Change-Number: 2419
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2419?usp=email>
X-Gerrit-Commit: 22c6ce88738f057c04176eadb8117eee0c03f876
X-Gerrit-Comment-Date: Fri, 11 Dec 2026 08:00:22 +0000
In-Reply-To: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
References: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkkwYjZiNTExNjk1ZmZlNTA2NGY5N2JiNzM2ZWQ5OThlMmQyZTM0MmFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <68715b15d73fb6db5c909cf8fbcf2abd2e99be06-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbvYU-000000004Xq-0G6C
Subject: [Openvpn-devel] [S] Change in openvpn[master]: platform: Fix flags
 type in platform_gen_path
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8732101584678917253=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8732101584678917253==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ixDbNCMrvHU="; charset=UTF-8

--ixDbNCMrvHU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=3Demail )

Change=
 subject: platform: Fix flags type in platform_gen_path
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review-1

(1=
 comment)

Patchset:

PS1: 
Building with `-m32` does this:

```
platform=
=2Ec: In function 'platform_sleep_milliseconds':
platform=2Ec:479:17: warni=
ng: conversion to '__time_t' {aka 'long int'} from 'unsigned int' may chang=
e the sign of the result [-Wsign-conversion]
  479 |     tv=2Etv_sec =3D n =
/ 1000;
      |                 ^
platform=2Ec:480:18: warning: conversion =
to '__suseconds_t' {aka 'long int'} from 'unsigned int' may change the sign=
 of the result [-Wsign-conversion]
  480 |     tv=2Etv_usec =3D (n % 1000) =
* 1000;
      |                  ^
```



-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af
Gerrit-Chan=
ge-Number: 2419
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@l=
ichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: =
openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenhel=
d <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Fri, 11 Dec 2026 08:00:22 =
+0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--ixDbNCMrvHU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=3Demail=
">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"li=
st-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;">=
<p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2419?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> </p><p c=
lass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Bui=
lding with `-m32` does this:</p><pre class=3D"blocks" style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;">```<br>platform=2Ec: In funct=
ion &#39;platform_sleep_milliseconds&#39;:<br>platform=2Ec:479:17: warning:=
 conversion to &#39;__time_t&#39; {aka &#39;long int&#39;} from &#39;unsign=
ed int&#39; may change the sign of the result [-Wsign-conversion]<br>  479 =
|     tv=2Etv_sec =3D n / 1000;<br>      |                 ^<br>platform=2E=
c:480:18: warning: conversion to &#39;__suseconds_t&#39; {aka &#39;long int=
&#39;} from &#39;unsigned int&#39; may change the sign of the result [-Wsig=
n-conversion]<br>  480 |     tv=2Etv_usec =3D (n % 1000) * 1000;<br>      |=
                  ^<br>```</pre></li></ul></li></ul><p>To view, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=3Demail">change 2=
419</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2419 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenhe=
ld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Comment-Date: Fri, 11 Dec 2026 08:00:22 +0000 </div>
<div style=3D"displ=
ay:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerri=
t-Has-Labels: Yes </div>

</body></html>
--ixDbNCMrvHU=--


--===============8732101584678917253==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8732101584678917253==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8732101584678917253==--

