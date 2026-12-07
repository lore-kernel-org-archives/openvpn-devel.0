Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B0F606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GczvKi8c;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dbOfdQtV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dzUBvuOQ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FavL6IEt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HW6F9xGaIuM1fbBxpai8MtXMSdwJ5kOQThvGfDWMSh0=; b=GczvKi8c0Og9LxQBoYIVeoirlA
	trczEV43FGX/ByPULRRNkb38oWkELEiF41uUTDDq4uQjHqekAtTTkNvzm3Wp3+b8LfwPHZ5tQ7Q3i
	Pk2xcdcb8iDCL0/xO8FmVZ5Ul84Oy0kuYlXwx4JN5V0qm1S0uGPyQG0586Yq+58vthxw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xabcC-000000006WT-04E2;
	Mon, 07 Dec 2026 16:31:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xabcA-000000006WN-2xHA
 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:30:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8DNJtW9ee3eV7bFT1IRuCXUKHampxiFHDxkfmrZe6Wc=; b=dbOfdQtVXv6JPC712wsQrcRCNE
 o8XMkteUoCC4nQYucbY2Du8HKROT79A36SopIJhf3J+GSkYeWlFcZhQOAdpVmXwSGbL/h84GnXCpy
 WwN+ydQuCVrm5+KX3mCVbLuPHqp/tV+NpuETHkh+0pn3WLC3xmioyb+6ixvc60UW3P2I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8DNJtW9ee3eV7bFT1IRuCXUKHampxiFHDxkfmrZe6Wc=; b=dzUBvuOQkmtHeEnrHj32va701t
 BI3ANj00R9/ufIQXiS20CI88REJifpvdsKh29qBft0ilpRowp9zk6BxECT9XxKKw6t60KKMYMHn/B
 VXA42UWoHXw0qMB/wU3UciWhwt1GhTzooVggmT5vxGFbYfgT9l/ib4hNW+AkVJ7Nh7Yg=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xabc7-000000005g1-3ml0 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:30:58 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso3663806f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 08:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796661049; x=1797265849; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8DNJtW9ee3eV7bFT1IRuCXUKHampxiFHDxkfmrZe6Wc=;
 b=FavL6IEto/PuUFAezpPV3q6L18h0LXqf742YGwl5HTCsmrPR97lYW0G8DHoeI5QHjL
 aFCeLgzzDs+JexUqz6VCx9lZWxbSwfUeGkSLTiYVza3DIpZt0a+UDffjB4JjGhrN+Mjf
 gMMhQjGovtl9bLp/75k7bMRvKqf7tKWiKHcv853O11A9BufqIs+RRf94bY+udFG0zk/b
 +dQUlIvfzu6iC0eGUll9gBR9E7SkpLPq+Bl/XwMlk022e2ZiQ7MvrDPqoSCYjPhSyxyi
 CTsooau6mV6wRKqjgux5718JPh0Fir4AaAbEIxjAHTdhGo29fACLBNm9XAzqsfNyvTu9
 /wEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796661049; x=1797265849;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=8DNJtW9ee3eV7bFT1IRuCXUKHampxiFHDxkfmrZe6Wc=;
 b=1VnOAVaXYoYnL/vKe5Z34Hny9FQHbBGYVIrzsJDrof8ZE8oIi5FIMyaXqw149Olely
 V0YIBzgt9j1PYRaU4wmdm69Dk6LxyjqzkBxp5IWDEbpqfnZTSGeeW29iKYV3+98gH3nS
 1cgihYHY6bpkJBUahkQKicBBGYN6QZshXWQqNnne1ye7C6mc+wWhs6F/rBUl2uLpgQTa
 TH2CfzU3xaoKWChkiPm9sKOWvdgrrQomP/dakeTgWFU1k5ajWShA5vJlnMCQCKP/aVvz
 BDSI1ds71RD20jx6vU2cSkJvb+6mxa8qaHkfgAyiTWlwYjeGENS9OCjqMS2R5Kw2UTIX
 v/Vg==
X-Forwarded-Encrypted: i=1;
 AL+hErGoU48EA9LBe8MrZkucA2UT31YYSBKT8gORAWIInx/JjZccbYCWHniY0EzEZ3sseAU9gI8pgpHD6qa+5vsv@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHEEMJJ6IVN4J9YIuBPof851+BNXU4re5ccvISd54XYLvoeR+C1
 JMEI48Wc9+mkBXhJLSLHqo7iSkZQ1XPGWYojDjr2sQWpvbx0JR88YoHnAm7Y17p9yO6+R03S2CK
 bGDIZys3yfBWwlVcq04PaSuJOdpoWVoq2A6qWHwSAISGO2z4PLse44BcHDOYeomN0lY4j
X-Gm-Gg: AZFdTZfEJbKyXrhzpThm09Q2XNZqLo7noXt9I8D8+CMaTcWxlcFKOomFUD/9jnv22WI
 Ko680eFwur0L6bHzTanMv3X48kYl6ECmZCzeLznz4JtpXLVsowLBqD2PTKZU2WKbW9079ho3+j8
 h34VV88wElmc/MR91rnevfUbJovynwBjomCrmL/B5WcnZlFNyJGwjqfBnDoW2CSx5VBMWVO1bdY
 Ju7lgNoruSvLui5mbPtNKnUFqPs7Uud9xOYds1A7Nd7UN7/MplTWbOJpB83j59QtNZNfWW0PLxT
 b4JHLVDd/7XoGPio7gYgpuWEI8zwWhgf4ifGd7ghWMMadEPzA0gnurfi5yTU+OV1IzyYVbydJYY
 heFkruOrBhnzm1k+fssmdJQ+Qa4M47L683IO3PVtgTE9/WFJ7m0DEci6jbZhgVLeV8DuqHZ7Pgq
 sDSKOAwRmXyQrqdg89lgK92ygwCstXt6o76nnjOvn8g5g66S2fPVjDmIfkrxz5nop2b9GswDMVv
 WERIw776zkwArQ3uiYMVTHfwqYQRBNbkI+bGzBnXVE0+u1jrZsziGkH2FU3/w/2CBchci5pd9bT
 yUbCyFRx9VSe/5BP6PjoiCV29KGpiBZA5X5X4XHZhgvNEvGThk4TdOr3RyfTvqD6ET7zU0aj1WG
 UkTBD99l/kYLkYwqJ29vJhf3+enAwrcnOTLy3Y6vs+8Ut5hhSODBIu/7wgkrO4dK70QU/nDNJoS
 OcfKkAzpt2UAg8Mg==
X-Received: by 2002:adf:e008:0:20b0:48d:ee35:b3fe with SMTP id
 ffacd0b85a97d-4d1e291e0e9mr16145852f8f.8.1796661048848; 
 Mon, 07 Dec 2026 08:30:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737dac8esm25201898f8f.33.2026.12.07.08.30.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:30:48 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 7 Dec 2026 16:30:46 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6e977773e
X-Gerrit-Change-Number: 2393
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2393?usp=email>
X-Gerrit-Commit: 81f5e4630f4d17a3e2ea7d05cf1cb71f7fbca3de
X-Gerrit-Comment-Date: Mon, 7 Dec 2026 16:30:46 +0000
In-Reply-To: <gerrit.1796223614000.Ic852ce88ca2a25c00c317ee89cae38a6e977773e@gerrit.openvpn.net>
References: <gerrit.1796223614000.Ic852ce88ca2a25c00c317ee89cae38a6e977773e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkljODUyY2U4OGNhMmEyNWMwMGMzMTdlZTg5Y2FlMzhhNmU5Nzc3NzNlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <83699a1788fa8a35ac5ff8e997134d8bf42b1807-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xabc7-000000005g1-3ml0
Subject: [Openvpn-devel] [S] Change in openvpn[master]: event: Avoid sign
 conversion warnings related to ALLOC_ARRAY_CLEAR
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
Content-Type: multipart/mixed; boundary="===============8102188021046045444=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8102188021046045444==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="NtdE+h7uXo8="; charset=UTF-8

--NtdE+h7uXo8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=3Demail )

Change=
 subject: event: Avoid sign conversion warnings related to ALLOC_ARRAY_CLEA=
R
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set=
 1: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2393?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: =
Ic852ce88ca2a25c00c317ee89cae38a6e977773e
Gerrit-Change-Number: 2393
Gerrit=
-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openv=
pn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-Comment-Date: Mon, 07 Dec 2026 16:30:46 +0000
Gerrit-HasComm=
ents: No
Gerrit-Has-Labels: Yes

--NtdE+h7uXo8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2393?usp=
=3Demail">change 2393</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2393?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6e977773e </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2393 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Mon, 07 Dec 2026 16:30:46 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--NtdE+h7uXo8=--


--===============8102188021046045444==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8102188021046045444==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8102188021046045444==--

