Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADEA606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SmzTGJwJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QfTGse9j;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Nak44aN7;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=d6jxQOyi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b/klXdYWEtFFeSm8BzOA5MRxGXZyUmDwQToA2hnlrGQ=; b=SmzTGJwJXyRvEtjSWIIU6s2RtW
	hzfQb5VztoBmIYuIomhVlm6d7nDaJl3HsaPLT3jBQKHDlE+UM81XX8roZvolitxChXBQtvG1azQ6v
	lxa79Fxep/D+jXkusvKbHCk25PldHLLc/G5VJFybL0zvU4c17QSBopYR+sWlXzI02h7E=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZTUI-0000000047o-28SC;
	Fri, 04 Dec 2026 13:38:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZTUH-0000000047i-3ZwP
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 13:38:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hPZQP0BoJetHiC3wrAWSgzUOYpPKXxQt50eT0IbpjHI=; b=QfTGse9jQsAt0+8EnqcRoAjlvk
 sDd4w8dBiu6+Xgm9K2kvEP17qwiE+Z094EtZ3gzrd4OM5k0hz13Y4EsJn1ZCqX6lFjUJ0RAgBPv+P
 QAzAoP8D7Rp8gj228nvaVEdOMfl+Bkmm65bHWP1g3UsjTHw+boHZaxHIgaRsOfVcZ2DI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hPZQP0BoJetHiC3wrAWSgzUOYpPKXxQt50eT0IbpjHI=; b=Nak44aN7ECyvuxpgfoUMLaPVwd
 ter4iwJb8OtPGu6FcCa4rOq1dKYjCSFLPqXu/EOuQ/Pfq+4Qr+l1L0hB2tar1RmZzhDQdFqC1la3B
 FwugSptlUkqDgeB4NU/7AZmdEDdL5zLhkIXZY9PhcY58qjVXy1/9vuuTiSu0n24ynKi8=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZTUE-000000002WM-3yT1 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 13:38:09 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so6613295e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 05:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796391480; x=1796996280; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=hPZQP0BoJetHiC3wrAWSgzUOYpPKXxQt50eT0IbpjHI=;
 b=d6jxQOyidX88JrN/PqZcv7pObDbH6/74YLLCjskiTMtHXLRkHDfPzQryVrZkD3Tpq/
 sAd3980onEPNutqELR6ECXamcT8qBXktnk278yysF6wGVRg7q6ZLl5aoLoYF26xx2N0v
 yhiDCrgB5AyUa8/hvrL6gXn+AQKdqo/Ntg/I4nM/vbcTqnCBYHZ1ISOBlwgy9DK/bKC4
 A9Fz0o0IFNMsYYf6p84MIWklF7s/St0s7+dzz+Z3B3FsHlNyxO29SMM7zeA9rHjSJBiC
 6o9FC3ombpuDTvQ28xRNm0vDNGBcXjj+02/cRDvLEiSLO+dW/2LP2qHHUNTs1rQs+I4p
 3tSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796391480; x=1796996280;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=hPZQP0BoJetHiC3wrAWSgzUOYpPKXxQt50eT0IbpjHI=;
 b=XflAWD6CvJgSCFeGqASJkrSHsGLyDbQZh9KwttPBTBXt4LpCV5y1gD0Ej0grJatYbw
 abPeUp5CHXdUPF1+6Y9Q4K+jtfvJRHWH7KtpxarQxBuBVzsdSTBVxkq0ape7huUBZSZh
 QF9SiDer6aTUvNchKIVlXvKbFRk3Gq99HR3v+8d+7oZxxYlAX2ccTkU/TkPvckrlpC7O
 DNGW/zmPInka2xe6fbk8SPgD+RK2jFQk6oWY85+t+DaM692/EM9t7PnaaZ/z39KQ0oIy
 Yo6tAiapVFDreXP9wB/cBzAKrsStfm+rCT1j3h/ZJ66rabOjFmVHe+88yU8J8GCFY9U0
 l7JA==
X-Forwarded-Encrypted: i=1;
 AL+hErFRKVViygDq3okEFUy40wyF3ylL62mc8YPWiNhsprU2k3/MN23Nqia3JfzYI4aVyilyBrujCWuMnq8LxGIH@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/UQfNlulgs20kgcYtlgxFLTiGNNkGkI4Eq2KBjM9EfZH5M/+4A
 2Dr3BDZiKpTZW2PXdXQDBOnkiMp+gbnbxuWnhfloqZMhbcRYI+YILoOovU6h+ihBGwQNtZ/85GN
 Fwz2CIAL5uGsciY1nlTo5PGjBangD0CIIOiV4MSJwkzBplYMWjK6UQ85idFo58WrQqUI1oiYmiG
 UuvDDuGQ==
X-Gm-Gg: AZFdTZcIlvDSZeIsv3JfzgK2eBasLUNZ6OhGTdzTbKDkfYG1bWGlfpf6MK6K50HU9Sf
 RisiRk/DeHHvQU4u8MEiu7xZdZnoRHcOAyei7yFMw7fFffKGhU/p5nfRAPQfkxZFr6cNOLFDsjV
 aNrcsymrscLHQ4A1hU+StoXeZ1aACWFicl5K9v/yO6NxvjNFbEVimqZbBkXhNbfFhSdNbBpvQXz
 0zRi6dO3ZBEWFz+phBCRJbRbWpNHTWLTwMJfzvys6M+QdV9N0CMVTjoca1p/X9pXxyCvsvtFUir
 wTyWtMxuA2q5bUhVM8bctyb8EXvf87y9Eowisf1HrOhUbHqkSwm9tTev876/guDjHb5HLJNl6Ql
 ZE+Ka/1rYUB27MGjTN0YWPRns44Y/Fyno+m+NpAr2FJNMgZDapvDwjlRil0Etuh7OfUiBozbBNj
 UFZWvk5CEhgl/2TcA7qVTfLLoIGPj8sgfMauUQuEXU0y+oGdSFW7aYvtmH87fHwS6VSCJMzqQ1N
 p1FQN72xfhOIADcVqXr4JQ7CEWfa5+iPbk+sx5RIfDtd44S5yha/bxMKlCAo6AL8fpx0zQTZ0W7
 wQJi6U2w2Ye6ZdQCzwdhuNT/baIzRWywWYv7QEyPpTZMKZch96b5zrCQmkQj+qsiluSLthfGROO
 l/ftqbFfrPHcCEps62XOX24R7z8RuJrQ36omzjyxII2TLS8G5j872FI4t+OMMq0cOu6K9nyVRqb
 pN5Mz0OYDYGddz0Q==
X-Received: by 2002:a05:600c:1f8c:b0:4bb:8503:69f4 with SMTP id
 5b1f17b1804b1-4bbeb8bd0a6mr44108065e9.5.1796391480240; 
 Fri, 04 Dec 2026 05:38:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d2f5494205sm1725418f8f.6.2026.12.04.05.37.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:37:59 -0800 (PST)
X-Google-Original-From: "Mateusz Mazurek (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 13:37:58 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 9
X-Gerrit-Change-Id: I695967524bb9e83887b8c07d0d09baff6e41acf4
X-Gerrit-Change-Number: 2037
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2037?usp=email>
X-Gerrit-Commit: 39fedf5f15fbcf1163ee77f64262f8e1068a93e9
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 13:37:58 +0000
In-Reply-To: <gerrit.1793043747000.I695967524bb9e83887b8c07d0d09baff6e41acf4@gerrit.openvpn.net>
References: <gerrit.1793043747000.I695967524bb9e83887b8c07d0d09baff6e41acf4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzMDQzNzQ3MDAwLkk2OTU5Njc1MjRiYjllODM4ODdiOGMwN2QwZDA5YmFmZjZlNDFhY2Y0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <757aa8167273d683364d41e22e575f96c50052a2-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZTUE-000000002WM-3yT1
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Add python scripts
 that demonstrate the ACC protocol
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Mateusz Mazurek \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 ralf@mandelbit.com
Cc: "Mateusz Mazurek \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2313104729371117083=="
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2313104729371117083==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="yXpp+7ohe9Q="; charset=UTF-8

--yXpp+7ohe9Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici=2E

Mateusz M=
azurek has posted comments on this change by Arne Schwabe=2E ( https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2037?usp=3Demail )

Change subject: Add pyth=
on scripts that demonstrate the ACC protocol
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 9: Code-Review+2


-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2037?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: I695967524bb9e83887b8c07d0d09baff=
6e41acf4
Gerrit-Change-Number: 2037
Gerrit-PatchSet: 9
Gerrit-Owner: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Mateusz Mazurek
Gerrit=
-CC: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-dev=
el@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=
=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Comment-Date: Fri, 04 Dec 2026 13:37:58 +0000
Gerrit-HasComments: No
Gerrit=
-Has-Labels: Yes

--yXpp+7ohe9Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici=2E </p>
<p>Mateusz Mazurek ha=
s posted comments on this change by Arne Schwabe=2E</p><p>Patch set 9:<span=
 style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding=
: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2037?usp=3Demail">View Change</a><=
/p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2037?usp=3Demail">change 2=
037</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2037?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I695967524bb9e83887b8c07d0d09baff6e41acf4 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2037 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 9 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Mateusz Mazurek </div>
<div style=3D"display:none"> Gerrit-=
CC: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@=
mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Comment-Date: Fri, 04 Dec 2026 13:37:58 +0000 </div>
<div st=
yle=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:n=
one"> Gerrit-Has-Labels: Yes </div>

</body></html>
--yXpp+7ohe9Q=--


--===============2313104729371117083==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2313104729371117083==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2313104729371117083==--

