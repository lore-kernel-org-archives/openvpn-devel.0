Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ADE606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RocS9+8+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=j4BtzxCY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mpOwgoCO;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=g2dvMQ/P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zHL1axSqihytFO97y/y7J8kx3hirRgPjBVj7upVd7fM=; b=RocS9+8+2QlJQlMekaXjvYKJrq
	cSBLOgyi6p86zqBWtOj/KmiuETNT9451EmHdEETBtv92o2mrHlxyltWw9juQXfAl8N5YT6p+mYXG4
	IQcAlwF6TUVYfU9CiUNe62PsUDlD8EIcqKSqEk6nMn5IwpP6LLSi5+VgGWl7fdZKNdiE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ5GK-000000000jp-2smb;
	Thu, 03 Dec 2026 11:46:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ5GJ-000000000jj-1P01
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 11:46:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AoNF9hFkaqWyLwLek4Efru1VGwyhSHW06D+4ttUnOyU=; b=j4BtzxCYFAp2kAvvuKOp+sB9nW
 ekzbXwreYgLB0LPqRk2Eh+xT7BvoF+26r2D0MQkf96qZWtZGpVfxPvD9vI1qfNUADXFy51ty069YJ
 PhcevkwWZqqXQ88/pOALmbe6UlNfZRjLuZA3Dw/b08fng8YgTBojhbLGsXmSchg3l09o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AoNF9hFkaqWyLwLek4Efru1VGwyhSHW06D+4ttUnOyU=; b=mpOwgoCOQNp6j9Tt0vBqxmK4tW
 OwZAMV46nPkKyjNo5VzgAoWR0QdwY96ISab9MXxVJO9swFhqyKDIH5bApG8N9vTBHjvXlbFiFByb0
 j4trGKoviYBdS0X2PCN9WLgAkWtAXlzVGbX5uPs6YZvdSnM68qi0PCXztEertcAdvYss=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ5GH-000000005U8-3qv5 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 11:46:07 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso2302041f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 03:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796298359; x=1796903159; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AoNF9hFkaqWyLwLek4Efru1VGwyhSHW06D+4ttUnOyU=;
 b=g2dvMQ/P9556ujvofGYtFmQshuCqGaYIaJ9AcjRI4vBvnK3R9Dga0ctNvzFB+9V+BU
 in+6XvVI+mFjRNge5Jo+MgoU0eBmy0vPEXcemXrvef0Ec0dGAmHhfNZVMjm62grkP1sR
 vi3aNiMo6xqiwSPDOv8DMO541PCEJumhIWm1MxNXufuh4nvkstIW7mNJR1RkalAuMfUI
 ODIiWzUULRs3YxSjqDOsxgSY4OXyEUPEyebwvKU4SmksayLyOCYoXZt8mMHcZMw39YPh
 5zbGiqLLFGFdy34So1qSC7LsfoJ821QHjM3uiZK/Z4InfWoxzerIPbsXt5+ae7mlHt1L
 0RlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796298359; x=1796903159;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=AoNF9hFkaqWyLwLek4Efru1VGwyhSHW06D+4ttUnOyU=;
 b=o83CJMJk05ep38ot2m/TOH9oprYBZr6G9zl16VAeScarFogHXZV38utJuDoZEaDcAS
 t9NzCz9WN5LGNzQD3IY6QlwUDiHe7CTiLyyuf+c1nRnz4xbMH/u5lgjU6VqgaVKtwiLH
 q+sajDKr5vY50nL4mPY0UmVm3Q2t9HZFVcvS7dnI+2lHY2JN4l21S3jaD+wLHOx2mWTI
 9E8bgwmSfjG2OdG5OfJt5nbeZZ5Cjg1MhrHmxZ/Df8Gz9u9bT0gvUK2L3DR6onhuz/z9
 OSBafelqtLBmgrB9tvqqAjoFB0onR3b4hE2lDoxSsewLBtT/NdI67L71L1cC61di5oOO
 xf7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHRrZ156C52yZUml67s7p65HtF5YfMZbR054Ht+N0Q8aK6ieVZbGd0fP90Lpwu15SCW3sgFmtZjrjj8cg2M@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9lPLccIFXzd7jw3j+WMKaeuB2v0eeNgOB4CO0Duh+5Up9D9C8E
 ZD1KKoN0/h4kqOV1b6wPknXos5iE+pio4fgkPOSlEME4jE2MgGT3Ku4g/IlPE/o3r2+y9nEFvlc
 7TKwejOtjpNBsiLfPyAT/NqngW4gIGoeBIhCBaVTaZSuZRP9BipTHUqIqDKLsQRMrwmUpo5ZXlu
 8tKrkr0g==
X-Gm-Gg: AZFdTZdEMGoPBR5xzTYbeRpbpQ46nCBDjw9RKeBDcUXk4+QTmSlrMVbOK45nTKJZWhj
 SJKJe4xJPIA3iG7TjmO2hG9wEc1Yi/GONJ4l1hlgTDuNVNj/0PGBAeO2Ks7J02Fdc2zV4vPeood
 8wbRpInIycBPnXH8KlwE3ZhQlbNNO3f/Wj3wuwa2Kk9cWD9imTIncyiVM3Su7Iw43LgBI3Kiehs
 khlQPHvM70hgP9PtV3vlHy5z4DqGIOTRW8Qo3yXAE1tn3xQRSkCFbxuJcvTDO8QpwbAg+IXcGVj
 4iwc7r42za9gv3fxvRO5NjibWtpOTC5ftfrlDbIddXySbyX6ZFltYtRtCkAwP54MGdn5B5XI4ob
 cAi1kPdzm6KHsgD5pdua4ySB1Y2wLgLk3tJAu3ZChRccR81CRY40OheUF2zPi03+PW+X5COq8R6
 kaZP3zgXUBO0PIFn7WYvYb7Eks21FhQxen9+gCywgC9jYYGqvOZsSansbetbsok3a0d1WvT2RVT
 b9bGmj4ne2kfyVaGVvIErRqjcAksSO7NStihkU/RiLz/mjLlZTkhVsgpNpLRNUejI+gMk95qNEy
 3sJwUqAZw58QDUITtj2Rhd9aL1HeEaNLwNqcXFSPic2xR6hCQUZJVnaU59Y5bu8Fjw/t64XkYbY
 6neG9bjTpGYlVvJlPAuPnPOuHqAm27F2IcSzD8azi7YLb4iaGEU0dpjdl5nRV3OTDGFAZkV9BIO
 tY30jyTipsRNQSHA==
X-Received: by 2002:a05:6000:4b1e:b0:498:bc2a:8f31 with SMTP id
 ffacd0b85a97d-4abb0f3c1f7mr79987170f8f.19.1796298359110; 
 Thu, 03 Dec 2026 03:45:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d55sm82936505f8f.5.2026.12.03.03.45.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:45:58 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 11:45:56 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 5b126b617b64c26855991197fb702340b2794c72
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 11:45:56 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a84695778b5839ece622407dfa9c67b2574a2417-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZ5GH-000000005U8-3qv5
Subject: [Openvpn-devel] [M] Change in openvpn[master]: configure: add
 compiler and linker hardening flags
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Aravind O R \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6331981578572237224=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6331981578572237224==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4EwiburCSxQ="; charset=UTF-8

--4EwiburCSxQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Aravind O R has post=
ed comments on this change by Aravind O R=2E ( https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2213?usp=3Demail )

Change subject: configure: add compiler =
and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E


Patch Set 4:

Patch set 4 is rebased on master for the mbedt=
ls4 build failures, and the hardening checks now add -Werror, the same way =
ACL_CHECK_ADD_COMPILE_FLAGS does, on top of failing on any output on stderr=
=2E The configure results of my 19 test cases are unchanged, and make check=
 passes with gcc, clang and clang with ASan/UBSan=2E


-- 
To view, visit h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail
To unsubscribe, =
or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerri=
t-Branch: master
Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e=
2
Gerrit-Change-Number: 2213
Gerrit-PatchSet: 4
Gerrit-Owner: Aravind O R <=
aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Thu, 03 =
Dec 2026 11:45:56 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: No

--4EwiburCSxQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Aravind O R has posted commen=
ts on this change by Aravind O R=2E</p><p class=3D"blocks" style=3D"white-s=
pace: pre-wrap; word-wrap: break-word;">Patch set 4 is rebased on master fo=
r the mbedtls4 build failures, and the hardening checks now add -Werror, th=
e same way ACL_CHECK_ADD_COMPILE_FLAGS does, on top of failing on any outpu=
t on stderr=2E The configure results of my 19 test cases are unchanged, and=
 make check passes with gcc, clang and clang with ASan/UBSan=2E</p><p><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">View Cha=
nge</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">=
change 2213</a>=2E To unsubscribe, or for help writing mail filters, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a=
>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div i=
temscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><l=
ink itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/221=
3?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></di=
v>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div st=
yle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:=
none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2 </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Number: 2213 </div>
<div style=3D"display:none"> G=
errit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Aravind=
 O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenh=
eld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel =
&lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-Comment-Date: Thu, 03 Dec 2026 1=
1:45:56 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No </=
div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></ht=
ml>
--4EwiburCSxQ=--


--===============6331981578572237224==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6331981578572237224==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6331981578572237224==--

