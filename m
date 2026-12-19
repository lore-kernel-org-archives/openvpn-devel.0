Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B61C606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 14:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PJQvKuPY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Y5rpIuj3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HdNl87hv;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g36C7idn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:To:Message-ID:Date:
	From:References:In-Reply-To:MIME-Version:Sender:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+wMorFjrmp0dicwk6z7n0sjIoJHFe+loxrn/oxUjKzo=; b=PJQvKuPY4CzQrYzckAT4XSrCN5
	MaGh/dOZvHS/6shWeia/hO4zGLdHcpBOFUj7dQal1U0iPe/0/7yFiucw7sJxAxvdb5x4PucN5rOnd
	1IyeB2BChg9ihsDveiFDrbJvuVPk4jrYd/CCWAZikGmP0xprmhTCuO5KXG4W3z7UM9f4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xevcI-000000006y2-3U5R;
	Sat, 19 Dec 2026 14:40:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chenwei791129@gmail.com>) id 1xevcG-000000006xv-3aSY
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 14:40:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:Subject:Message-ID:Date:From:
 References:In-Reply-To:MIME-Version:Sender:Reply-To:Cc:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=fanWQxlei4lLfBa7tjdO1cwhrW0vLFvaaxMiNja2HAo=; b=Y
 5rpIuj31tIsEOrG1mPQT4njKjsFVuF0IvWhy7f5wQWgiUE4ApaTv5WXnv03xaOX3b8mPgwU8iqm6g
 Lutlbhm0oCo9lfURivNLWEugKjnfUK08gERm+6/tY1VNZuPDTkkEw4Fd0l03uQjoNJcHFZ2/obNMY
 2GfAsipu4kXoUFwE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:Subject:Message-ID:Date:From:References:In-Reply-To:
 MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fanWQxlei4lLfBa7tjdO1cwhrW0vLFvaaxMiNja2HAo=; b=HdNl87hvw0gkAJF5up9Cu5z3WW
 QhHz05luyuBbgmpLhKU3E05eW6rCa+TRWEvGMMJqLhphdSjcmXzajRQ4KEMWXhjZSKV3Vnq++NFXo
 MDR/f/a6S82vLMFm6N9a4GtVufEsXnpfqja0Z17tZvmWTNHu/p04BzkidQqQ3yTy4Cbw=;
Received: from mail-qt1-f182.google.com ([209.85.160.182])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xevcG-000000007Yv-1lLT for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 14:40:56 +0000
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-56073bddeb9so861381cf.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 06:40:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797691250; cv=none;
 d=google.com; s=arc-20260327;
 b=Q34MOYYRSz0LSZ4RTinBaT0ciHJvnRYMnuGwh8SY2mzhpLe1Yv3DeBNrzWeRpS4ZL9
 3G8TdIs+PQxg/z3xJFASF2i2a4kKC9dLI0y1l5/eKxaNQWFwNbEOLhryoIp6tihF3owh
 3yv7R52DuFkpNyVYjeUdzN1GzBZIWwo4exktXtma9MOTGJBZ1hjqIiIIx5Tt4dk5/R4u
 JyB2CeapAWh/w4SsYzzHfl+EmuBrYcJguLAlOV6otw8MsUA7IOBIV5Nsc4jnZzy9j6LS
 AXX9WIphJcV3iH9fYxQiceDauAgQzLJs8RBLl52lqCLF7B1SBdiJlSB56U+6a0vqfg2Y
 feHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:references:in-reply-to:mime-version
 :dkim-signature;
 bh=fanWQxlei4lLfBa7tjdO1cwhrW0vLFvaaxMiNja2HAo=;
 fh=4NbAC/LsuMLI0S0hprUlLSLCiHwg6SCAifhH718Jh0Q=;
 b=nEGh9P9fzd7VtF3/Q+xJJBHoxxLonBuDS7zql067K+s5oE+A1rge6G+ieceJf1Rc9l
 DredDpqQuyNnv31kqkiMT68H8jyyAwrouNhBscC1ac5gptljTAwf9zg4TPOS1ywMZEIW
 4pFamxGQC+inrPqz41eBR/QQqg8r8dmViz1a7gK0yYtxxJEixheKmYTXLlz2aNCruGEd
 kzS4ZOZrg0ZVopciTeIAYOZ8WoWXVsWekUMu511CKpAso6Z+0msuS88iRcSqRryO8GnX
 tTqhBU3tLXQfCz0x5FnRmwvlzLoXHyt9zlHhSr9iCMpKzYn6prD8TDEexNIQUhfBpW7y
 Sc2Q==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797691250; x=1798296050; darn=lists.sourceforge.net;
 h=content-type:to:subject:message-id:date:from:references:in-reply-to
 :mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fanWQxlei4lLfBa7tjdO1cwhrW0vLFvaaxMiNja2HAo=;
 b=g36C7idnkxsy2SX9f0e1McDhwyFbxjVbSkRqMi8VOmW307ie1awYf5Rl6iX45QoNow
 UjYbg+8yoU8fqrCRBFiEUoMm86voyPx0mwsskDufNQD3cW8Ptoy1dphZiy4wR3SJaTTR
 Mc7OKbukWeHeGhiv9UU+A7gS4pzpG3eJOYAGCSZbll0DhZ+ybTQGiF8ZbK65Awfnpi1w
 /PElpFVcaDXm6ZQy2C7w300GVEc0EPMuFeagLcK3qqi80V4F9uBOUFRocZNhFnuwCQFB
 El2NfvDdnPY4XAyGdKCE0UT93/gCQ7savLnS+8Lz+JtWovirQc7TRJ4f4msiaz3xVt9b
 iYIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797691250; x=1798296050;
 h=content-type:to:subject:message-id:date:from:references:in-reply-to
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fanWQxlei4lLfBa7tjdO1cwhrW0vLFvaaxMiNja2HAo=;
 b=AQ3jx48XVl9isfWlqac59qfc5wGCj8Jx6nlEacsVL6KxlffZuFifxb8Wu7AmXGb/ei
 Gt/DbWqUk55TZXKmFVTWnMuisMiwKeikrjjP8xbtDBkVnO4KyEv7i9z3NlWJIhoac1Zn
 2gUZzTmFZI9f1A95/woQ5KdnkfNSnihFH+5srFaAu+oXKX0yc5dG52zVlizaKwOtnos2
 QZ+0UkV6Ov46+wHHOGt3qoIDL9tpPJKov2xbgrasPqdP9XfsEwn6u/oHDPqyJngvDRUe
 n+wKS2sVoEDl4xdaTq6j5o0xYDhfxZ5VxreL93HAOd5z3sYvG+EF6Mjdq+aqGIBzk5x6
 ObZQ==
X-Gm-Message-State: AB4q+uEhETSjxsX/59NsEirZmSZBcFn3KNmQhWiOn6JKRQKrFBWvxhTs
 +Kv0kEOv1sC3FCMqxiKqxgInzIukkwMc/NjEBsGQe2sNQ9ZAqY5S2WQPwRQOTxF7EH1hlJtYAF/
 hM5DNfLlr1uV5vWC9GMEDDcrHAMAaWhxGZQ==
X-Gm-Gg: AZFdTZdfWnRxGzUy6C6l5LFVIEyPn1dOd6mXVt0nrTNYc+Ok1iKH/Nj+CMbxILtLZcs
 utj2cRMsDFp96eBRGTBZdAuduk2oLWavtX1MB0jQ6qkjF5qBddbySQu1LGlrjOWtY8rf8aWpl6d
 4N87D2ZB6YP3shSDIlPORrHRM85RfJt9r8dreUBCwVKrmJt9CRCUgEH5k3jYPvMj/cxL1Qv6gqc
 gC3wmrCu+uacdZ9OxDMkjBq+tXvm5Q09OALsC5HVjnNyZ+RnJTRXX9zMlfPa8IbeKKNKiYm3UAQ
 ooUVHMCoTW1fCL6dcwLacVPeYeWsZ0LldU+Jpjo0+5eMcDj08xMPkw/eo4EW0JsQEqYF/75LMJ3
 I4kyz5Mv1zLH9FDFjAUI/jDUVgUyUpCHEOLGOG+f29JRly8/dp1qmdSse2wjY/6ivBuhApoRU4B
 vQ
X-Received: by 2002:a05:622a:1b8c:b0:55f:cf8d:7d42 with SMTP id
 d75a77b69052e-560669da79cmr54450261cf.32.1797691250458; Sat, 19 Dec 2026
 06:40:50 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 06:40:49 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAHjAkRREBB=3p4zJW90LBTkfhmQQdwu0bPbSGGPrxHyz5+ayAA@mail.gmail.com>
References: <CAHjAkRREBB=3p4zJW90LBTkfhmQQdwu0bPbSGGPrxHyz5+ayAA@mail.gmail.com>
From: =?UTF-8?B?5a2r6L6w5aiB?= <chenwei791129@gmail.com>
Date: Sat, 19 Dec 2026 06:40:49 -0800
X-Gm-Features: Aa3M54opxPfiiZDuupSvkTDRvsHuwti55W7VkK5G4CKlMOfXdagAmnAQniCGr0U
Message-ID: <CAHjAkRQJu=C88jiyZwtzmN8udhOsTq=jTL-o67o9DcUFy6U0nQ@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xevcG-000000007Yv-1lLT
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
Content-Type: multipart/mixed; boundary="===============8728019381906628702=="
X-Spam-Status: No, score=1.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8728019381906628702==
Content-Type: multipart/alternative; boundary="0000000000006644590662fd9cbc"

--0000000000006644590662fd9cbc
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry for the duplicate =E2=80=94 I resent this because I could not see my =
first
copy in the archive I was checking. Both copies are identical; please reply
to the original thread so the discussion stays in one place.

Thanks,
Chen-Wei

--0000000000006644590662fd9cbc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Sorry for the duplicate =E2=80=94 I resent this because I=
 could not see my first copy in the archive I was checking. Both copies are=
 identical; please reply to the original thread so the discussion stays in =
one place.<br>
<br>
Thanks,<br>
Chen-Wei</div>

--0000000000006644590662fd9cbc--


--===============8728019381906628702==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8728019381906628702==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8728019381906628702==--

