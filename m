Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B05606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 05:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=er5HZ+3G;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CRnavy8u;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NJa42b5p;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j638OJat
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=eVHUkteElW2yzhXxjrZjRlc8iZv5WmWOty07ByAJiYo=; b=er5HZ+3Gy6Kv/mEh7ZsqcwKyQY
	tT2fy8ANDEjRHQfa+AkFPR0UYESpi3lXiCQvLfeEvN94439bdEZPlG6MieCjfSbWG+20a5S/Bgikw
	CBMt3I1EQeDhStF8WDNC1Gs2SmINbmQWd2yRwXYFvS15E6ZXwlbhxZVozIAwRgX21+iU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfssF-000000007rP-31ZK;
	Tue, 22 Dec 2026 05:57:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jkbullard@gmail.com>) id 1xfssE-000000007rE-3w6B
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 05:57:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Gh+bD2p74GQpcadC4Jm6JrAib0//uBsDCEQOqpL+jMo=; b=CRnavy8ugbKfTxdvledC3zCrnp
 q/BzSu6e07NhMk53Hoc9nN4LXWOLjLwftLcFPyK4arAsMmvURm5dlUzyByTmmefVFexcgms5MSJBq
 wK8qwGnJGnTlzm+TCzbDH/ck/4Y9viTY8fo3NRHx+HGhZkr2FRr85H88lfbZttEJdkW8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Gh+bD2p74GQpcadC4Jm6JrAib0//uBsDCEQOqpL+jMo=; b=NJa42b5p8qL/piWd4rvLxvo1WG
 Ohv8WuUFm0SBPXxAG+bTZZT7F5hKsJ/aKL5+ubjPov2pspYrHO6NmA1kuqmLibdN8zPGLzh0ABTv/
 hJCX2F1ioF4dsXbXqSx5rA2d7hl87O7ORHS+3Jl5MtOmZun6pGCQwjQAf01Z/HFTBwaU=;
Received: from mail-lf1-f52.google.com ([209.85.167.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfssD-000000006FM-2U5P for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 05:57:22 +0000
Received: by mail-lf1-f52.google.com with SMTP id
 2adb3069b0e04-5c3a5476ed9so268007e87.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 21:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797919035; cv=none;
 d=google.com; s=arc-20260327;
 b=n+5EEdIHhh61d0+UuaxINTi8fUr+i5ymfM/+kXVvMrMpp0ksNm3Uy0Tl6J3ubSyI4U
 jXvVHn7R8PhPgXU2BwtlYvPeWLQlbUU+So32lA2zsxLk0zB4NQ20o8/t3Inc3aghYj9L
 GMautOFb+XQRFEvIuqvPOK5THZ6ansjsgQAzKHXUOJ5LD9Nl6NreBxzPu/1C1SjdzRVM
 6HXi2xCy7Ls9vVhrZdpl5+3Y7r4cyUQAcW9kChXHxTGoxTvfMfFVY2Pquf0XR6Tb6OYn
 aVuDJbDZw736sMkmgb08bvInbRmRTnWgCiLHPj/cKWlLkXinz5EtC2F/QdGDzJh1/Qrp
 vsLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Gh+bD2p74GQpcadC4Jm6JrAib0//uBsDCEQOqpL+jMo=;
 fh=TwgTCBi18siZ0HdHBIxEILgTz33xj/K3hahh+CWgv0k=;
 b=frSjGlR7R0+nFXH7K/Xyz884ClvI6bIjx8g8g3zYJJ5tAFzQbWrCk/XTxNxyRjbJmX
 ED4mF7P9ndqIov2LIAmnUfLPAtH6OZeS1loK5so3AfQpGmL5bE+m54g5ZHtJzY7TvAA5
 /0zNTPLNL3TICGxQ2UwTuvPqqH9O4wH7xrEBbImMmBjHMORIevscL7/HVPDe7SBh5RA/
 iqB4WGbvcnrIC+Bbx6VlRZa/svwZGJcp6nC+YdLYolw0VAyssC0FPsT/fjxsAKN2mDxm
 ckkeSJQsrDG50Q7uGldysQheyXpNisHjtFoQRaxSTwmw6NL30apjc2q/XlsvszzaTbKu
 kpgQ==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797919035; x=1798523835; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Gh+bD2p74GQpcadC4Jm6JrAib0//uBsDCEQOqpL+jMo=;
 b=j638OJatJLhcSa+p6hnr6cdejiUZAyEdtOYJifU8lr+m8g1hyTyG/2eLcOPpA+1YaT
 R8ZES9aE6SL3CSls7DMQT64uX+0Hn4RVnrrM+4+98hWdmYV2cCyZfCAZFlOFXwOc4R50
 I2auGWrSKa4543fJeCwEwlBa8YUmOMEKNK2UPoukg6PJ1kkpvm654sov5H0hU1mE2Gfo
 dbF4xjHAmpU7DG5qhvcpSXIn8CwVW452fVi41s/ygVoDxO0a32YWMGiJvuovxqh/BuAH
 XQVS/dbCQFtwBh4sM7EHUYh6Mw+1zqEA6HLf2fVfem8IQjWQX+3R/33+2MTF1+68O344
 YvRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797919035; x=1798523835;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Gh+bD2p74GQpcadC4Jm6JrAib0//uBsDCEQOqpL+jMo=;
 b=aFqfn0ihwsZFDfGHK23EsO1UnIu6idWBZ3AZe2aDlTMvFTBtGVXCV5Z/gmYrbnqvpT
 xTl32ckA60xL6PBFcPjhuqiByqosYEY3h1I4xbRsTiMR+ZTirdAiVazCd2Lr+89bkGJd
 2xJsSmuTOhL4ziD6PmgcHenmtilEP5blLHL95ESkSV4WIyuhQDltxRhXUbd3YT8h1Uvt
 D6ZUTPxTlG0Z8Y6dQZZI1ZoVyEPcBCVY+sT8FTbRd9OzxOAsJkGWzVZYZI7Xo01HYrej
 JCSGl6EwMqHZ+rnfVjo3X6wraRsoSrQuXElIy6PVKOHXg4FE5XnWPuEntbys2NDSunaB
 Y42A==
X-Gm-Message-State: AB4q+uER4CUUcTeP0giOrlfRu+Ixy2BzJOr2OW0QIAJMrP+jcbYUV4AP
 PVJNDAbjcifMXl5bLr6amJw581lP6+kkCDRmtvQL8qHOPLeztq4XrbsTmuznqEXA0tXQV9qA4ZW
 CrIgBKPMLS/aMoimcq0QcTEuAm9mlcoV4JA==
X-Gm-Gg: AZFdTZcWQ4c57yZZtReS8SYCLbe8TQj8pr4Wk7R7Z5PFkMC37WSBRTv8kvvxAsZN3WH
 8nc8M7rJrNRzsdSY27IuZ28A/ZqMfyzlSw8plc2pmDw9ritGMTNe1yH7djXQ97b8uEppbtj9Bim
 bfAmuqaJvUOhKN3zxmuEqVr8rhVmPDgz7LVPF/u9DffYxYm0sSlbiEFHiTe3AwEUh3yheC9dzVr
 ZMWZ1qPK54MR+5yo7eJaKvwG7P05t9FGxZClmUML5/Ux078Wa1PAaNezcKSohR3gw75NgkYx6uY
 mF5hBmI7AddKud9GPZyoYsevVahqzc59nMuPwnLO3LGPmhMnsp1C0Z4daaaO6tdNJjRU0H0CDPj
 VrT5JZs+kS74TlvVPpCEDxN6mwZEVw1aqBp3WNku3tcV4P56i2Cz3dAUXCJ2XUkkzBHAOatqbWe
 EpcF5rhT32Kef4KrPo4NxCGjcqsy2kAZhNeKtIT0Zrd58NRYyJuFngEDN9rh3LtxNRBtKIGo6pH
 7rWrvueEv4llrcTDsdZMox4Qg==
X-Received: by 2002:a05:6512:3d22:b0:5c3:a010:b471 with SMTP id
 2adb3069b0e04-5c5a3d00bf8mr226315e87.22.1797919034422; Mon, 21 Dec 2026
 21:57:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAHjAkRQ-fgj0nTzK+87thM_copPFzSqyun6PdTpjvf3SqfV8ZA@mail.gmail.com>
In-Reply-To: <CAHjAkRQ-fgj0nTzK+87thM_copPFzSqyun6PdTpjvf3SqfV8ZA@mail.gmail.com>
From: "Jonathan K. Bullard" <jkbullard@gmail.com>
Date: Tue, 22 Dec 2026 00:56:37 -0500
X-Gm-Features: Aa3M54pLbQfCW0EdLbqlye05UW9uanaHDajAPzwOROiLbXDCbyYR4g8SLLecwt0
Message-ID: <CAEsd45T0b8RQqhQxReqesHne8bp_LA2==B7-WTtcnfAX72BX=Q@mail.gmail.com>
To: =?UTF-8?B?5a2r6L6w5aiB?= <chenwei791129@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfssD-000000006FM-2U5P
Subject: Re: [Openvpn-devel] [RFC] Support reporting the hardware MAC
 address in IV_HWADDR on macOS with Private Wi-Fi Address enabled
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: openvpn-devel@lists.sourceforge.net
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksIGV2ZXJ5b25lLCBhbmQgaGFwcHkgaG9saWRheXMhCgpPbiBGcmksIERlYyAxOCwgMjAyNiBh
dCAxMDo0NuKAr1BNIOWtq+i+sOWogSA8Y2hlbndlaTc5MTEyOUBnbWFpbC5jb20+IHdyb3RlOgoK
PHNuaXA+Cgo+IEknZCBsaWtlIHRvIHByb3Bvc2UgYSBuZXcsIG9wdGlvbmFsIGNsaWVudC1zaWRl
IG9wdGlvbiwgdGVudGF0aXZlbHkKPiBuYW1lZDoKPgo+ICAgICAtLXVzZS1yZWFsLW1hYy1hZGRy
ZXNzLWFzLWl2LWh3YWRkcgo+Cj4gV2hlbiBlbmFibGVkLCBPcGVuVlBOIHdvdWxkIHVzZSB0aGUg
aGFyZHdhcmUgTUFDIGFkZHJlc3Mgb2YgdGhlCj4gbmV0d29yayBpbnRlcmZhY2UgYXNzb2NpYXRl
ZCB3aXRoIHRoZSBkZWZhdWx0IHJvdXRlIHdoZW4gcG9wdWxhdGluZwo+IElWX0hXQUREUi4KPgo+
IFRoZSBwcm9wb3NlZCBiZWhhdmlvciB3b3VsZCBiZToKPgo+IC0gRGlzYWJsZWQgYnkgZGVmYXVs
dCwgcHJlc2VydmluZyBleGlzdGluZyBiZWhhdmlvci4KPiAtIE9ubHkgZWZmZWN0aXZlIHdoZW4g
cHVzaC1wZWVyLWluZm8gaXMgZW5hYmxlZC4KPiAtIERvZXMgbm90IGltcGxpY2l0bHkgZW5hYmxl
IHB1c2gtcGVlci1pbmZvLgo+IC0gRG9lcyBub3QgbW9kaWZ5IHRoZSBNQUMgYWRkcmVzcyB1c2Vk
IGJ5IHRoZSBuZXR3b3JrIGludGVyZmFjZS4KPiAtIERvZXMgbm90IGNoYW5nZSB0aGUgbWFjT1Mg
UHJpdmF0ZSBXaS1GaSBBZGRyZXNzIHNldHRpbmcuCj4gLSBEb2VzIG5vdCBhZmZlY3Qgb3RoZXIg
cGVlciBpbmZvcm1hdGlvbiBmaWVsZHMuCj4gLSBJbml0aWFsbHkgaW1wbGVtZW50ZWQgZm9yIG1h
Y09TIG9ubHkuCgpJIHRoaW5rIHRoaXMgd291bGQgYmUgYSBiZW5lZml0IGZvciBzb21lIG1hY09T
IHVzZXJzIGFuZCBWUE4gc2V0dXBzLgoKPHNuaXA+Cgo+IEknZCBhbHNvIGxpa2UgdG8gZGlzY3Vz
cyB3aGV0aGVyIHRoaXMgb3B0aW9uIHNob3VsZCBiZSByZXN0cmljdGVkCj4gdG8gdGhlIGNvbW1h
bmQgbGluZSB0byBwcmV2ZW50IHRoaXJkLXBhcnR5IGNvbmZpZ3VyYXRpb24gZmlsZXMgZnJvbQo+
IGVuYWJsaW5nIGl0IHdpdGhvdXQgdGhlIHVzZXIncyBleHBsaWNpdCBrbm93bGVkZ2Ugb3IgY29u
c2VudC4KCkl0IHNob3VsZCBub3QgYmUgcmVzdHJpY3RlZC4gSSBleHBlY3QgdGhhdCBUdW5uZWxi
bGljayB3b3VsZCByZXF1aXJlCml0IHRvIGJlIGluIHRoZSBjb25maWd1cmF0aW9uIGZpbGUsIGJ1
dCB3YXJuIHRoZSB1c2VyIGFuZCBnZXQgdGhlCnVzZXIncyBwZXJtaXNzaW9uIGJlZm9yZSBpbnN0
YWxsaW5nIGEgY29uZmlndXJhdGlvbiBmaWxlIGNvbnRhaW5pbmcKaXQuIFR1bm5lbGJsaWNrIHdv
dWxkIG5vdCBpbmNsdWRlIGl0IGluIHRoZSBjb21tYW5kIGxpbmUgdXNlZCB0byBzdGFydApPcGVu
VlBOLgoKLS11c2UtcmVhbC1tYWMtYWRkcmVzcy1hcy1pdi1od2FkZHIgaXMgc29tZXRoaW5nIHRo
YXQgdGhlIHNlcnZlcidzCiJhZG1pbmlzdHJhdG9ycyIgc2hvdWxkIHRlbGwgdGhlIGNsaWVudCwg
bGlrZSB0aGUgc2VydmVy4oCZcyBhZGRyZXNzKGVzKQpvciBzcGVjaWZpYyBlbmNyeXB0aW9uIG1l
dGhvZHMgdG8gdXNlLiBJdCBpc27igJl0IHNvbWV0aGluZyB0aGF0IGEKbm9uLWFkbWluIHVzZXIg
c2hvdWxkIGJlIGFibGUgdG8gZW5hYmxlIG9yIGRpc2FibGUuIElmIGEgc2VydmVyIG5lZWRzCml0
LCB0aGUgdXNlciBzaG91bGRu4oCZdCBiZSBhYmxlIHRvIGRpc2FibGUgaXQsIGFuZCBpZiB0aGUg
c2VydmVyCmRvZXNu4oCZdCBuZWVkIGl0LCB0aGUgdXNlciBzaG91bGRu4oCZdCBiZSBhYmxlIHRv
IGVuYWJsZSBpdC4KCldlIGFscmVhZHkgaGF2ZSBzb21ldGhpbmcgdGhhdCBpcyBkZXNpZ25lZCB0
byBjb250YWluIGluZm9ybWF0aW9uIGxpa2UKdGhhdDogdGhlIE9wZW5WUE4gY29uZmlndXJhdGlv
biBmaWxlLgoKSWYgd2UgbWFrZS0tdXNlLXJlYWwtbWFjLWFkZHJlc3MtYXMtaXYtaHdhZGRyIGEK
Y29uZmlndXJhdGlvbi1maWxlLW9ubHkgb3B0aW9uIChpLmUuLCBUdW5uZWxibGljayBuZXZlciBz
ZXRzIGl0IGluIHRoZQpPcGVuVlBOIGNvbW1hbmQgbGluZSBhbmQgdGhlIE9wZW5WUE4gc2VydmVy
IG5ldmVyIHB1c2hlcyBpdCk6CgpUdW5uZWxibGljayBjb3VsZCBwb3AgdXAgYSB3YXJuaW5nIGFu
ZCBnZXQgYW4gYWRtaW4gdXNlcidzIHBlcm1pc3Npb24Kd2hlbiBhIHVzZXIgdHJpZXMgdG8gaW5z
dGFsbCBhIGNvbmZpZ3VyYXRpb24gY29udGFpbmluZyB0aGUgb3B0aW9uLApzaW1pbGFyIHRvIHRo
ZSB3YXkgVHVubmVsYmxpY2sgd2FybnMgYW5kIGdldHMgYW4gYWRtaW4gdXNlcuKAmXMKcGVybWlz
c2lvbiBiZWZvcmUgaW5zdGFsbGluZyBhIGNvbmZpZ3VyYXRpb24gdGhhdCBjb250YWlucyBhIHJv
b3QKc2NyaXB0LgoqLS11c2UtcmVhbC1tYWMtYWRkcmVzcy1hcy1pdi1od2FkZHIgd291bGQgYmUg
YW4gb3B0aW9uIHRoYXQgY2FuIGJlCmluY2x1ZGVkIGluIGEgInNhZmUiIGNvbmZpZ3VyYXRpb24s
IHNvIGlmIGFuIGFkbWluIGhhcyBhbGxvd2VkICJzYWZlIgpjb25maWd1cmF0aW9ucyB0byBiZSBp
bnN0YWxsZWQgYnkgYSBub24tYWRtaW4gdXNlciwgYSBub24tYWRtaW4gdXNlcgpjb3VsZCBpbnN0
YWxsIGEgY29uZmlndXJhdGlvbiB0aGF0IGluY2x1ZGVzIGl0LgoKT25jZSB0aGUgY29uZmlndXJh
dGlvbiBpcyBpbnN0YWxsZWQsIHRoZSBvcHRpb24gaXMgcHJvdGVjdGVkOiBpdCBjYW4Kb25seSBi
ZSBjaGFuZ2VkIGJ5IGEgY29tcHV0ZXIgYWRtaW4uIGFuZCBpdCBpcyBub3QgYWZmZWN0ZWQgYnkK
Y29uZmlndXJhdGlvbiBjb3BpZXMgb3IgcmVuYW1lczsgaXQgZm9sbG93cyB0aGUgY29uZmlndXJh
dGlvbiBmaWxlCmJlY2F1c2UgaXQgaXMgY29udGFpbmVkIGluIHRoZSBjb25maWd1cmF0aW9uIGZp
bGUuCgpUaGUgY29uZmlndXJhdGlvbiBmaWxlIHNob3VsZCBhbHNvIGNvbnRhaW46CgogICAgICBw
dWxsLWZpbHRlciBpZ25vcmUgInVzZS1yZWFsLW1hYy1hZGRyZXNzLWFzLWl2LWh3YWRkciIKClRo
ZW4gdGhlIE9wZW5WUE4gc2VydmVyIGNhbm5vdCDigJxwdXNo4oCdIHRoZSBzZXR0aW5nIHRvIHRo
ZSBjbGllbnQuIElmIGl0CmlzIG5vdCBwcmVzZW50IGluIHRoZSBjb25maWd1cmF0aW9uIGZpbGUs
IFR1bm5lbGJsaWNrIGNvdWxkIGFkZCBpdCBhcwphIGNvbW1hbmQgbGluZSBvcHRpb24gd2hlbmV2
ZXIgaXQgc3RhcnRzIGEgdmVyc2lvbiBvZiBPcGVuVlBOIHRoYXQKaW5jbHVkZXMgLS11c2UtcmVh
bC1tYWMtYWRkcmVzcy1hcy1pdi1od2FkZHIuIElmIHRoZSBPcGVuVlBOIGNsaWVudAppdHNlbGYg
bmV2ZXIgYWNjZXB0cyB0aGUgb3B0aW9uIGFzIGEgInB1bGwiIHJlcXVlc3QsIHdoaWNoIEkgd291
bGQKcmVjb21tZW5kLCB0aGF0IHdvbid0IGJlIG5lY2Vzc2FyeS4KCjxzbmlwPgoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCk9wZW52cG4tZGV2ZWwgbWFp
bGluZyBsaXN0Ck9wZW52cG4tZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0Cmh0dHBzOi8vbGlz
dHMuc291cmNlZm9yZ2UubmV0L2xpc3RzL2xpc3RpbmZvL29wZW52cG4tZGV2ZWwK
