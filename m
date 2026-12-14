Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA41606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LSqBXUo/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HsJJHi1/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FGP8Emny;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NPTD548/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ykjalgjEkFl6806xGrAi0EcVmLj5aUuA1d/nUaygAVw=; b=LSqBXUo/mVWShPKOG8ZwEEf09j
	gNHI7nSOjTtzCY2ecg0kfn/Z3mjuV3YuOhVS2ysQHMSThX7jpEisAv3PiMJ6nCTcijB8z157zmzxj
	uylJUjREeoPYbbOFliJXhUZN4UgTWuuDZfgCheowWxFX0xA19xsRws6hVLjmzOgFu0SA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd2zp-000000002Zk-1xzd;
	Mon, 14 Dec 2026 10:09:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd2zo-000000002ZY-012f
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:09:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GkrS0OnzS+SA7q6v2iFhxZs5T7JM+3TmAV6Bnv4QTzc=; b=HsJJHi1/kCUdJeJMnH+TN1JriZ
 e8aTJfl/EKHDKl5MV40YvGKbFDoV4Rj+rvRS0Bobb/kUDGQrsliagAtoMNCGTI5mGU5AqPNFYwzmI
 lsHLQh3asYzEqMJWDhH0vDWaGOYoy63937xHtB9lcfIi8xfDT0iVL6h9cV6iQAtznuPU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GkrS0OnzS+SA7q6v2iFhxZs5T7JM+3TmAV6Bnv4QTzc=; b=FGP8EmnyEFdTB6y8xjmrvpKZ2K
 QTPLfzZmXm1dkMY3bRuZ9D5TNRPyiuQX/lW2vk+y9sD6BBCndx1yfDpWFfJESzK/d2UPgnMZ0Oore
 ljO22rI6PEwSDj56RPPcy0XmjvW3KgSUJbxRX0vYBcWXVCKgEGuZmSbu5QQrx/GeF2JI=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd2zm-000000007Ym-2Bsc for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:09:27 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo2153818f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 02:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797242960; x=1797847760; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GkrS0OnzS+SA7q6v2iFhxZs5T7JM+3TmAV6Bnv4QTzc=;
 b=NPTD548/S1Fqgd9kx9cB+ae9n7OzSRvX0MaTJMMmN4ZInLVslGaGgJ4tIrQ1EZzVmU
 QOtPp9va/kJBnPRhrithxxNETfVtT79zjO4OKo5DXi4B0XEVEIh9e+VyvFcNqAkuB4iU
 ZD00NMmk8VUQRCANqGYQQSZB3mVSeHXw+FbStYqSJMOrJ8b6kBdT2RArcY5+RKznQdYm
 14YEwtkw25/qN/WvnLMzD2a1GtUSgoDPkm4r2VXrouc3GXP0MDDJNF7H6A/NlJ2UNCne
 EQTv2dylP88ns2mFC+z5HoC9ElPsU0sJWcDzl26DqUu0q3oaK52OH90XCBFM3P40OA2Y
 Za7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797242960; x=1797847760;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=GkrS0OnzS+SA7q6v2iFhxZs5T7JM+3TmAV6Bnv4QTzc=;
 b=sKV6CjCwRa5AoJ2H8xc7x3qIsPrBWs04VzjwWG9dgGlb0lZYvADUlnQjowNf/0vXgo
 6pSHAx+NGbBZj75f3VN40HMpO8yjVQrorP6zaM3dROHTg2LTlFWKVsWYTN6I7gFBZmsf
 CVQq8uk6Y2bM6T+juXpqS65XuJ6Ult7PydJGlSlBrJQXvauqPyAX5IGxJKgFP+MioOY5
 ONts+R7+8i2xo24iivXKPNFnQoQuxxSxxJyrZISZrib4KJFgUZ0WWqY5vVPuSWvVvGHI
 tUFOi8RIvIug/ZT2Zz0zR83RzUK5uxKe1GjWw3c7A2NaaqhXgQIZ0PWCdebQw1n8Q/GQ
 +7Nw==
X-Forwarded-Encrypted: i=1;
 AL+hErG6OdFb36BvKFx58f42D82UPQ1hwAyuLHI3hOOaHAIWRtjY/NPRf5/augkocPoVVLw9Y35a9U2FA/BZh0/S@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEoAKSmW/21BTwRiM2yOzXFtgIZba+Dne6jBO9+yXul+CTP1Szu
 H4JiIHJc/KZ9y488r5WfOcUsPGYRrZY8pFZWzHYTrhTGZfTfbL+lnh+o8MhDKfdN/vo88HhFzx1
 WTfR0Yo+JyMtKN2MnsVtwE/8WnhxhSEX0sAhK81YkkGUwrnucA9ZX6fuhVGHMAUNQChZO
X-Gm-Gg: AZFdTZdwKdZtU7wEkNIOmR2+rwH89yvGkHb+/Yr8wSmp3xkHwu/HEbfAi6vM/LsRfkR
 6mRnkEIqWTwteR+Yzx+1nTgCUnQAG3+d4fTT3ZVsjW6jReYeQXXeG7dALK892iHwNskd5gq6ALY
 H9X+Cn0D1MhKb6NtbE/kwcRxdjeoo3B7rsfZ3H11vBTKmcU+r9rL4n6RNwiygh4VNTT3Ta8ANl5
 1XR4ztRhjA4XP2ZhbyOfgp5TfWBw2GTBbs4IbgCGcsOyBRmYCX4tTCIFNVFP2vrd4p7IBXJGBOy
 EjxLQVosXqCef6XlPRWuYbh9AihpoqIGP895FRyqEAN4D3ese6ojs6Mh42VNa3wSTRnx7EiA+14
 KJQPEelyHe9j08kIM+QAKHLq9/DuRUiasTffig4zccugWCwDQUVtLr+sFQ3u7R4pBZP1SjGTXa8
 pvl1huLQFhiZMLoWOVBiufgBsKjamNAX/joGywN2lc65NxdCeCHcp07EMB8K/kGqHmBR55wUJ/p
 PPZ7Ggr3VnQlg+8BoVk52Zf39KuazSyloMbcKL+AZG9lKXx6Em6dynu266WzryPqj7KBYVSBkmh
 P5offZSXNmbefnmfPfSH6Kz7TxqAWcKwCl8vQdraN82vmEuerexTbMwwcaLm0r7iqhpoAojctXQ
 vdF3B5kcSvB806dJTVgsg4eObHjqGp5rapWc6yVzJ362Il3BZRDkmsxmuDvv/QawZ/cAB6BiAyf
 FU+ZG9BXvwlSy+luRTgeallMmxbERo7sTTCRXWFw==
X-Received: by 2002:a5d:5d04:0:b0:499:527f:ce55 with SMTP id
 ffacd0b85a97d-4e4b7a99d6emr12376854f8f.27.1797242959718; 
 Mon, 14 Dec 2026 02:09:19 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d989esm10212920f8f.32.2026.12.14.02.09.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:09:19 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 10:09:18 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
X-Gerrit-Change-Number: 2426
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2426?usp=email>
X-Gerrit-Commit: 4533437a440ec80b04bc6c695ffa9fdc282e23c8
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 10:09:18 +0000
In-Reply-To: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
References: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQyOTMzMDAwLkliZDczNDdmYmZmMWM0OTFhNzhhNGM3Yzc4YjU3YjQ3MDk1ZTQ4NGYzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <867e3ee41fa07d4f55073fe28779231ed2364b0f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xd2zm-000000007Ym-2Bsc
Subject: [Openvpn-devel] [M] Change in openvpn[master]: CMake: add compiler
 and linker hardening flags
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 gert@greenie.muc.de
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5207120473133640925=="
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5207120473133640925==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="P6HuR14HoHU="; charset=UTF-8

--P6HuR14HoHU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

A=
ravind O R has posted comments on this change by Aravind O R=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail )

Change subject: CMake=
: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

This is the CMake version of th=
e configure hardening flags (fe4f98d8
and 5e09c18a), as discussed on 2410=
=2E

On 2410 I said that for MinGW I would add what links cleanly=2E I left=

MinGW out completely in the end, after checking each flag with gcc 13
and =
mingw-w64 11 (Ubuntu 24=2E04):

- -fstack-protector-strong links, but the e=
xecutables then import
  libssp-0=2Edll, which would have to be shipped=2E
=
- -Wl,-z,relro, -z,now and -z,noexecstack are rejected by the PE
  linker=
=2E
- -fstack-clash-protection gives identical objects: GCC already probes
=
  frames larger than 4 KiB with ___chkstk_ms on Windows=2E
- -fcf-protectio=
n=3Dfull only adds ENDBR64 instructions; GNU ld has no
  option to set the =
CET compatibility flag that /CETCOMPAT sets for
  MSVC=2E

That leaves _FOR=
TIFY_SOURCE, which links without a new DLL with that
toolchain=2E If you wa=
nt it for MinGW I can do that in a separate change,
so this one does not to=
uch the Windows builds at all=2E

As in configure, the checks run on every =
configure, because the result
depends on the flags; that adds about half a =
second to a reconfigure
here=2E

Things I noticed on master while testing, =
not related to this change
(no -Werror problem is added by it):
- the gcc 1=
6 ASAN build fails with USE_WERROR: -Wsign-conversion in
  proto=2Ec and ss=
l_verify_openssl=2Ec
- on Alpine 3=2E22 master does not build with USE_WERR=
OR: gcc 14 warns
  with -Wsign-conversion in fdmisc=2Eh, clang 20 with -Wsi=
gn-compare in
  mtu=2Ec
- the unit tests need cmake 3=2E20 for cmake_path()=
, while
  cmake_minimum_required() says 3=2E14


-- 
To view, visit https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail
To unsubscribe, or for=
 help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Bran=
ch: master
Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
Gerr=
it-Change-Number: 2426
Gerrit-PatchSet: 1
Gerrit-Owner: Aravind O R <aravin=
dor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: Ge=
rt Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-deve=
l@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>=

Gerrit-Comment-Date: Mon, 14 Dec 2026 10:09:18 +0000
Gerrit-HasComments: N=
o
Gerrit-Has-Labels: No

--P6HuR14HoHU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Aravind O =
R has posted comments on this change by Aravind O R=2E</p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">This is the CMak=
e version of the configure hardening flags (fe4f98d8<br>and 5e09c18a), as d=
iscussed on 2410=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; =
word-wrap: break-word;">On 2410 I said that for MinGW I would add what link=
s cleanly=2E I left<br>MinGW out completely in the end, after checking each=
 flag with gcc 13<br>and mingw-w64 11 (Ubuntu 24=2E04):</p><pre class=3D"bl=
ocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">- =
-fstack-protector-strong links, but the executables then import<br>  libssp=
-0=2Edll, which would have to be shipped=2E<br>- -Wl,-z,relro, -z,now and -=
z,noexecstack are rejected by the PE<br>  linker=2E<br>- -fstack-clash-prot=
ection gives identical objects: GCC already probes<br>  frames larger than =
4 KiB with ___chkstk_ms on Windows=2E<br>- -fcf-protection=3Dfull only adds=
 ENDBR64 instructions; GNU ld has no<br>  option to set the CET compatibili=
ty flag that /CETCOMPAT sets for<br>  MSVC=2E</pre><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">That leaves _FORTIFY_SO=
URCE, which links without a new DLL with that<br>toolchain=2E If you want i=
t for MinGW I can do that in a separate change,<br>so this one does not tou=
ch the Windows builds at all=2E</p><p class=3D"blocks" style=3D"white-space=
: pre-wrap; word-wrap: break-word;">As in configure, the checks run on ever=
y configure, because the result<br>depends on the flags; that adds about ha=
lf a second to a reconfigure<br>here=2E</p><pre class=3D"blocks" style=3D"f=
ont-family: monospace,monospace; white-space: pre-wrap;">Things I noticed o=
n master while testing, not related to this change<br>(no -Werror problem i=
s added by it):<br>- the gcc 16 ASAN build fails with USE_WERROR: -Wsign-co=
nversion in<br>  proto=2Ec and ssl_verify_openssl=2Ec<br>- on Alpine 3=2E22=
 master does not build with USE_WERROR: gcc 14 warns<br>  with -Wsign-conve=
rsion in fdmisc=2Eh, clang 20 with -Wsign-compare in<br>  mtu=2Ec<br>- the =
unit tests need cmake 3=2E20 for cmake_path(), while<br>  cmake_minimum_req=
uired() says 3=2E14</pre><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2426?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; =
padding: 0;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2426?usp=3Demail">change 2426</a>=2E To unsubscribe, or for =
help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://=
schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"h=
ttp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail"/><meta itemprop=3D"name" co=
ntent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Me=
ssageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: open=
vpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b4709=
5e484f3 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2426 </di=
v>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn=
@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Fra=
nk Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div=
 style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 14 Dec =
2026 10:09:18 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments:=
 No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</bod=
y></html>
--P6HuR14HoHU=--


--===============5207120473133640925==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5207120473133640925==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5207120473133640925==--

