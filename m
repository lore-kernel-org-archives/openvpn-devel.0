Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09082606A33F
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EHA6s4jd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Qn3PLQLH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WL6lB8pI;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bNl/7J2p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cZwu0cTdzqflIWVe/C0okEXsel701/NtAssVR0gsrT0=; b=EHA6s4jd/7m0mckqSRp+MEr9j6
	CFksHh2BEkVoh0DW52xvLnNoys9gjAwC4/FcPeVGRuRyFKwJkfzTsK+g7tpKDajCCCT+2UQemM3D5
	kyVGBGL0uSMt9m/WZyzK83MhtGth/EtI1grz33gV6OhD1WRmSehJK2UHVZH1jpH8CtvY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbvyk-000000004xl-3krG;
	Fri, 11 Dec 2026 08:27:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbvyk-000000004xc-1ifZ
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 08:27:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V9yK701aD1eTgiRQAHUZ9ZjMCKz0pLgt/2q2a6eQS3I=; b=Qn3PLQLH8DypNyaiTudsvnqPfr
 j3CacOaFQfrypH1wpJ/mUfuRYek6EhJvLR3raUcyR2oON/cDXxEaq3pQComRuSxdAPTIDGCc3uXSG
 3K4Z5EjAoDYf/9LJaxf9MgdF6OovVlirXJAR9ebD30hiNjkTK7z0D/dooMnyvUi0SgPw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V9yK701aD1eTgiRQAHUZ9ZjMCKz0pLgt/2q2a6eQS3I=; b=WL6lB8pImhK1Lt5s69EehWSu4Z
 SjN9T45B0bKIsEPqviPRDHAyd4Z11G0Q3u4e9ln1XIcUsHeJ0LQVg0ro9aZvjrzpT3OxeeF3JF/NM
 kON7bO6HhucfYkD8Q6LaGBDsYy4c0JVshFsigu4H8dlCqWsdoXgSfVAX5EoFzs+1DdGE=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbvyi-000000007f9-26Hw for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 08:27:46 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so5370435e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 00:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796977658; x=1797582458; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=V9yK701aD1eTgiRQAHUZ9ZjMCKz0pLgt/2q2a6eQS3I=;
 b=bNl/7J2pKjm2l2NhwsG/p5qzcoTfMVxlf0PO5lQ2csn4LXxArTl2N6Gis3YoTxCVHh
 rA6tInp5AW/y7yFAXVsVeWKVKYV3gHBCMDCJaIK8uBUdkr1e023nC++hnv5JctO27+Nj
 WcrVCfp24F1GKKznrwCUcndpBm3sic7oMn2oFGs7P7vJULMaqedSwmbrunZm0gQ5FvFH
 zdMSngeIeYPJPwq6hQZMdw13lmZJDM4i5IIOxl1PikaKGI62szBuxHi1t2nxy81h1Gqa
 BSQEsy8fdoKnPqkZ2PoLxCnEM0BqAhRcvrBxim8qlBAVd+/jltGMt8MBv/CWLdUlu1Hu
 8xyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796977658; x=1797582458;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=V9yK701aD1eTgiRQAHUZ9ZjMCKz0pLgt/2q2a6eQS3I=;
 b=z8IDZrQIG+9Nn8hQjQH7+zKal4fSuutDtZRUnK3hC/Idb0SWP9ZV49fARDKn3WXFpC
 h//OaaRQwPJ1VQ5W4d/MrTWH/QCUgoWBDa1BPxDKvZ44yqSWDqJ0Jjf/oVHK6U0qbw99
 fDpLBhHBSqE0GYHRUtdcboW5YeUaDsbJDu2i0fRVsmFLm2KGL9O1HhtMC5AvpzAqC5Wb
 0+lDDLtQ5S6PJ5G3bHo+021+RQ7i+E99AHJZiUsEPDU0Eubi6vvKN3Jl13X9SXmiNqrd
 +N9IiTPIiXrSx73Zis+wDDxcL8DoGhjOd5LETaCBgENwyU1o7sV7IYClLHnZV8Ws9UUG
 Vs5g==
X-Forwarded-Encrypted: i=1;
 AL+hErEhtXjCx46lCWWK5KVw0mvhy22SpFxm4qzXZCiMPPO62CJt5td1Q0AeMxt4wCKy++aKsv5dHFRaBVdSdp6/@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/3fh4B7GdrQIFqGsBV6gzIyTIf+unkmFG3E5EID31dp1n1CCPj
 JCUNatyaWjcKrHcu/reKfei46PukA+fY0QB82sazpsAoqV9JuZ1PpLPmI+6CJdurwboBt2lHqxI
 ocO+YahzRZqViR1SR+UW2F3dTfzHYlUukioADOWCMQnuNLHaMDNutAs0pXfGUlKs7F6X26nf7f9
 9PzTetpQ==
X-Gm-Gg: AZFdTZeaUGQv6mC4hWEKjKxJX8Rmx1i8eD70t7JCRyyyGv63bt7Sg1nX6uaOAGl++zW
 BnoLvn+7uhylYEaYt+ESuy4+LC/3QkaHYkrdgyk07QkUcTEF1dEiPHvnnOV1OWedds7oI+LlGG/
 AiMNARdbgaQm0jgAO9JIE0fMGYcabRrWmUiWqpYF6Wr7awN0KAf/DkBocc/rtrynbSeJ+AG+KU+
 vPT6SPV+UKJCIRCxlzLYdmSm4cxmkD69DwQXxlg2Ar90Q8TaFyQeJSH208d5NHJ9Y/18exrTaPc
 6pM2fUtwwnBgZLlIsJU2fn6yJRoMGUUuWf9Ooogemiv6K1XH6/2tiptGkAkL6YAxpdkLYrjSD8O
 6mTufsLuMJgJUxOFu2FU3tflkqIdLm4lVSRxqtoql949GEd76jR1zjkrqmTXnxrfLtqbTzLHCmr
 4zYD3FQQljbIK1SxgXF0tuip+2SpLnZtBY0WrbBK2oIslTv0hIBdKjuSpeLqyIqQROx0H7Bfu8q
 uosKh7Ezml9DAS7VhFp3B9JloUG3+07fjTh2ExeKNyt0CmTOl2KfBwtxuG03q1Mq7dFmwxQOFDz
 1tEF4n4frsC/xhnmqM5Y/qfKutNmwx2OuWEG9cSjcjkGnngG2X7wfiQYHjd+DgH3luAGR5oKitV
 aNeE0AtHq/fd1p5Kf3T16UpXmd9ofGVTCbXk1cQeTqV2b6kIlgXoWrqQVsKVc4LEWR7mHzNew89
 EBku01Xqca28Xr07ns1hkQ3Zow0dFLa1S5BUFb
X-Received: by 2002:a05:600c:34c8:b0:4bc:31e:98ef with SMTP id
 5b1f17b1804b1-4bc27a0d9cbmr34114345e9.9.1796977657812; 
 Fri, 11 Dec 2026 00:27:37 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a79d559sm28176955e9.9.2026.12.11.00.27.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 00:27:37 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 08:27:35 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2
X-Gerrit-Change-Number: 2418
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2418?usp=email>
X-Gerrit-Commit: 1f1533561c24b0e02771c32e63def88548284697
X-Gerrit-Comment-Date: Fri, 11 Dec 2026 08:27:35 +0000
In-Reply-To: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
References: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkkwMjdhNGEzNTRiMzU1ZjU2Mjg0OWIyMGE4OTNmMzEyMTk0NmI5YWQyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <69f9ba890404d671c3eff280d27538659dad722b-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbvyi-000000007f9-26Hw
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: mtu: Make BUF_SIZE
 a size_t to avoid conversion warnings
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
Content-Type: multipart/mixed; boundary="===============0698719327120397100=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0698719327120397100==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="sIx4SlRu7AU="; charset=UTF-8

--sIx4SlRu7AU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail )

Change=
 subject: mtu: Make BUF_SIZE a size_t to avoid conversion warnings
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-=
Review-1

(1 comment)

File src/openvpn/mtu=2Eh:

https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2418/comment/1b0e3092_807bb826?usp=3Demail :
PS1, Line 1=
88: #define BUF_SIZE(f) (size_t)((f)->buf=2Eheadroom + (f)->buf=2Epayload_s=
ize + (f)->buf=2Etailroom)
Nit: wrap the whole expansion so the macro stays=
 a single primary expression:

```
#define BUF_SIZE(f) ((size_t)((f)->buf=
=2Eheadroom + (f)->buf=2Epayload_size + (f)->buf=2Etailroom))
```



-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project:=
 openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I027a4a354b355f562849b20a8=
93f3121946b9ad2
Gerrit-Change-Number: 2418
Gerrit-PatchSet: 1
Gerrit-Owner:=
 Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc=
@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date:=
 Fri, 11 Dec 2026 08:27:35 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels:=
 Yes

--sIx4SlRu7AU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail=
">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/mtu=2Eh:</p=
><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddin=
g: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2418/comment/1b0e3092_807bb826?usp=3Demail">Pa=
tch Set #1, Line 188:</a> <code style=3D"font-family:monospace,monospace">#=
define BUF_SIZE(f) (size_t)((f)-&gt;buf=2Eheadroom + (f)-&gt;buf=2Epayload_=
size + (f)-&gt;buf=2Etailroom)</code></p><p class=3D"blocks" style=3D"white=
-space: pre-wrap; word-wrap: break-word;">Nit: wrap the whole expansion so =
the macro stays a single primary expression:</p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">```<br>#define BUF_SIZE(=
f) ((size_t)((f)-&gt;buf=2Eheadroom + (f)-&gt;buf=2Epayload_size + (f)-&gt;=
buf=2Etailroom))<br>```</p></li></ul></li></ul><p>To view, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail">change 2418</=
a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div =
itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope item=
prop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=
=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demai=
l"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div sty=
le=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I027=
a4a354b355f562849b20a893f3121946b9ad2 </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2418 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &=
lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;f=
rank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comme=
nt-Date: Fri, 11 Dec 2026 08:27:35 +0000 </div>
<div style=3D"display:none"=
> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-La=
bels: Yes </div>

</body></html>
--sIx4SlRu7AU=--


--===============0698719327120397100==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0698719327120397100==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0698719327120397100==--

