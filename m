Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D186606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RR0JiIv0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PPqdlhVg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aDDHKHjt;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fUysuaqm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YhcE26C5jE7jTy9KZiQUARYFxjszcez5kKMLfEjBVnU=; b=RR0JiIv0lhkaGWXwQWoGzNJ8Qy
	cH3CXSakck7QZwiFqacoKGiIZcHsxBpq14nRjVJTb05EVAn0/cYkb7mk82NQ5X9LGafTkrMsF0Vjb
	gaVWdUfEdPPG480bgtSTO8bBFi6zgJMewS68DyLLMFxDPIjXtM3txQax2L7rfQ7I63Ds=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY8it-0000000087a-1NCG;
	Mon, 30 Nov 2026 21:15:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY8is-0000000087S-0eNT
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 21:15:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mAyajhG5980eq6zaRmenYEdAbkqNSW7LcdvcR+R17Rs=; b=PPqdlhVgufmCHeAAqmNVa6U+1m
 m9Uw+LTBd8BGp+LfujrmhIDW42VodhLDk9MeFHZaluIeeLQPWLjCh8Uoq7FWoWEf9vni9LCOyFT6O
 3wE7ed3qLaEEtEJRXZJZWINLYpdoTPBkbpMOWhhKcU6BPDSZwYc6SlXKi0lvEEU7eYig=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mAyajhG5980eq6zaRmenYEdAbkqNSW7LcdvcR+R17Rs=; b=aDDHKHjtqqO/PKQbAYIWFNexBf
 W7VjDLkX1Oh14LfYmzxw82mkUbwY5x+yfg0MsyVxA69oVZHKm+oeMWWh7qNF6XxTa6Ukq4IwmqbIK
 SZ2sQ0xPsoB0kd8vqgPbNJUwrs+Vq+YpJCfJE7dv9mZaMJjQgzxaRjffVuUkIljFwl/A=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY8ir-000000002yS-28Fk for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 21:15:42 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-48e47347279so6730330f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 13:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796073335; x=1796678135; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mAyajhG5980eq6zaRmenYEdAbkqNSW7LcdvcR+R17Rs=;
 b=fUysuaqmGMm1VfyrfiNpHBYQH2Jj5wGmpJrGbIuECbd6U8sBGwuJMyKAQu/K13+wvz
 2DziOlsnehuQYb6/qwaizOwdhEyEvdDGwH3PsfAVKX8EDfe3xO/mDr91Nx2OB6i1sSON
 U898gpr8lUZBudqDDWrAmN15oSQKiGCKrUEzuGtZwrlNN/S7J+F4/RcODWZVgd9Ia8Dz
 rjHuCq61XG4NnA9LEQl2nfz3oUEHvl2+foljcVdddwUteN2zzKHZ2jr6xKej3LDa6gAx
 ZPwDH5MzmLOJhbHRxF1wlCzkkrDBIHDyir/Eq+yzwAi1KwmLcf8kNVHvCOF2iT9T+Wbc
 5AqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796073335; x=1796678135;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mAyajhG5980eq6zaRmenYEdAbkqNSW7LcdvcR+R17Rs=;
 b=f86a8jpOxJexwxke4U2V0RejK5JLACBIJ8m1u0fUxP2G8ynuz/kQOpuVjN5NpfXqTF
 NOZUbO+eSmoIBaGt3ZdlrTAbnOQLHoFKg4Fnp0nsqSp3tkYf4+TsYeO8k5oHRkaB/8gp
 /1HmWTLkpFSj/zKiKcyv40HMXlGxHGGMwXFVOZ6qLUk4zq5Ad9Jj4/gv5EN/xyGZ1PM5
 4DcB9QCT+ABv8FLFg/FoyMcAGmbp672s3UKulRJ/GO0aRmSGVza51/bkCM0pWXdhM9CM
 M8LV4waJ6DcDY9YHngiAva8b0YEBhilcn4RYsGNwPFsZsHaAiDMFMLB3SyE2pdb3w6oA
 P0UQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEs0PCXMB+LUQr0Wqo/Pr7c9t/j4b6O30fji5IfLeHYAO5OCisPVEslUeF307FiHdt2Rbjhjvu2/9floFJ/@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8JgUFgQZQJWoieXtu/YP3hoZDM35a/lVuacQ1hn/jFUtnkpysz
 0nH4nTwiVlhjJPRV4Mi+8si54ekBUT6IpEFn1xKCM63inhXRXnTeEGNetqqsytIx5jeWAeX081k
 FPX6umFRd8XXGpjn1RSrnma0f/Xfkj72XNCuTbBwnsrn729bd7t311ns3KCh+IJg8zTLiKTk5E6
 T8tg22Kg==
X-Gm-Gg: AZFdTZdmjwbf/0k3yt26RKOJtqNqWyvC2zD+7bQtBA6YkekGas+hcxHUr7dNDRAWibO
 wogbcGxk2+vP9quccznaDZszpuAHDOUpIGQkitWbdqntDOjwZeYD9T7dmoUn6eUfnwL9hs6hpM+
 Yg8FhJcHRnd6uy8JMdI3FuXHtd70VrzAPYWebXjnfLDQ54SkshNqOyFaaELzB1EBKLXzeF+2d3Y
 bsVsBTTk2sxIM/p7HEhTW6hYrDpvXGVx3SDQQfc8Lq1GZQjgDuRze2nkLyu8k4iJn0/gZCztU+0
 FojA00faNb9g7HLlBadEybSf7SIKpYxAjX+1uap1F6lkR/bRtSv8M7kLUmOTPdSIo9krM3gldd/
 WAiR+ExDzIpYkfr6ZOiMMLy+eTWL2ZbA7OAU1LFD+BiZTs4nmNc0CBJ68AGb3IuPPAmfqbFJ/G1
 b5ZQLkQO967TsT3VfC9XFSOYnME/+b11R+3asfSIWq1bYrECqXN2p5niM8P7ig5oDaFogdl0MIa
 0+tyVDoMyST73iUyQthoahXPD55MGH3XO6LhpziiS83C8WaHMAmYMFxXomuSVNLRtyT4MN+ifO0
 JmPY+p0F17SOgQ8txkTg+oUNMyV4TMYFObq1c4QZkNHgHi13bIp7VlOEjvy9FpLYNzYQ1hLLYhv
 QJfREnKjZRwL7VrwYKy9WzyHQH/031OKoVdHrL+dNjuoBJPi3ZrVGNNTgM5/v8a0Qov4QDRnKWa
 mCId5uclQ5rZYsQYvlCEU9xBF0h+vjPRSg8eyOkA==
X-Received: by 2002:a05:6000:4310:b0:4a7:b365:19df with SMTP id
 ffacd0b85a97d-4abb5eabd28mr67342950f8f.35.1796073334762; 
 Mon, 30 Nov 2026 13:15:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bb989b3sm66912108f8f.51.2026.11.30.13.15.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:15:34 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 21:15:32 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e
X-Gerrit-Change-Number: 2382
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2382?usp=email>
X-Gerrit-Commit: e530205086e4926692463998f9cc2bdfc475048c
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 21:15:32 +0000
In-Reply-To: <gerrit.1796071877000.Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e@gerrit.openvpn.net>
References: <gerrit.1796071877000.Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDcxODc3MDAwLklkNDRhYzU4ODFmNTcwODhhZTc1YWE0MGRjZmM3MmFiYTBkYzk0ZjRlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4e0f5ef5e3087352f18bf66907847f43e4e8a072-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xY8ir-000000002yS-28Fk
Subject: [Openvpn-devel] [S] Change in openvpn[master]: domain_helper: split
 out the letter and digit check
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
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3418165282708115535=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3418165282708115535==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="hzSk2tld7O8="; charset=UTF-8

--hzSk2tld7O8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Heiko Hund=2E

R=C4=83z=
van Cojocaru has posted comments on this change by Heiko Hund=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2382?usp=3Demail )

Change subject: doma=
in_helper: split out the letter and digit check
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2382?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: Id44ac5881f57088ae75aa40dcfc7=
2aba0dc94f4e
Gerrit-Change-Number: 2382
Gerrit-PatchSet: 1
Gerrit-Owner: He=
iko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mail=
box=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>
Gerrit-Attention: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Atten=
tion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 3=
0 Nov 2026 21:15:32 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--hzSk2tld7O8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Heiko Hund=2E </p>
<p>R=C4=83zvan Cojoc=
aru has posted comments on this change by Heiko Hund=2E</p><p>Patch set 1:<=
span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pad=
ding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2382?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2382?usp=3Demail">ch=
ange 2382</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2382=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2382 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Heiko Hu=
nd &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Comment-Date: Mon, 30 Nov 2026 21:15:32 +0000 </div>
<div style=3D"display=
:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-H=
as-Labels: Yes </div>

</body></html>
--hzSk2tld7O8=--


--===============3418165282708115535==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3418165282708115535==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3418165282708115535==--

