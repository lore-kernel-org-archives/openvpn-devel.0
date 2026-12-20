Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E75606A32F
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 18:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=igeFgulr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DYnz43pQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MMQNDD3T;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmY5xdP+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:To:Message-ID:Date:
	MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bMkLX0JnPP8IWdMbCf75Qc8p3SokcfvyHNE6lUMNLcw=; b=igeFgulrJK96Ji72g8I5JlNYWc
	yKxG3UBcy6p7Poj405cwY+RLdTdZ4UNBri/qLF+XF4QhIec/JNha/tEAOiBKFY/rv+ta1EJJ4CKEr
	Xi/+E/KktG9GFkZtPwKfXs0naevb5fy6/WYijYLihpnrF5RG1cKw9tyGd0CUgkm9eDRg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfLJE-000000005ju-3xdf;
	Sun, 20 Dec 2026 18:07:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gofursp@gmail.com>) id 1xfLJE-000000005jo-1XE1
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 18:07:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:
 MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=Qwc/rapxQvEnqXXK4EoFbyw0C8olnI46FFoEnJPVxro=; b=D
 Ynz43pQGtAupfAZuLeTn52kuuaxy5Fd2Ii79QhwLv3P1aSbCBWdnmlltMGufTi/mMEtCYFADJkeyZ
 rTPHy5RFprhc+yBmwBY3y9qSZhvBuYpy5s6/+QIsRCErQCEJTpU/c8YSi3TLNsOaqyQWty+/rZ3g0
 aHSBL1hqOlRsuYmQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:MIME-Version:References:
 In-Reply-To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Qwc/rapxQvEnqXXK4EoFbyw0C8olnI46FFoEnJPVxro=; b=MMQNDD3TaZZ0tCSKl7EUMmw6Zn
 orjROo3fgt5mt4Lh5evqbinLYbF36UqtQPnMmaIxFLo+J65Gs+v4V701/bSTEV9E1waGUP091WF9L
 yWZliPw7rJ1DF6YDzLxmaBmigwX9Hb59SEha8Hka2oz7UAGyPjBvqHp+F1DUy5Iy2AP4=;
Received: from mail-ot1-f48.google.com ([209.85.210.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfLJD-00000000854-3UBE for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 18:07:00 +0000
Received: by mail-ot1-f48.google.com with SMTP id
 46e09a7af769-8663b9e669fso1713989a34.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 10:06:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797790014; cv=none;
 d=google.com; s=arc-20260327;
 b=m7dpwZcgn4Kg6UmOgrjymE3rFySRWx5/SKUyui5u27bjZUJpVVtw/UrVL23H8F/uW3
 nntdHntWJAfk+UCTpqKlHwW8d4qGIZlgrdTrjzxO0qxBTtfVjj7rzj13jQePNNxz9KKT
 JdElB1J+SHkH65bBSHi+mNcfzASlHZAgWtLYePJyKx1z6VemxaxwVMSS58jZjQ2xW/KR
 Ktv/PpxIG3EVNUq9gAovcEiX+1WzeseYTS2swRDEs+VB/vwC1e71mz99wuF6/qWQjjoY
 oafuDBS02BP7cCfuxyDKfJNm2sULtsmUzbSwkWPO838FVigay9L4olnkabmEoZkkAwYl
 g5rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=Qwc/rapxQvEnqXXK4EoFbyw0C8olnI46FFoEnJPVxro=;
 fh=YzhbbRARaCN1fUoJujQCmhNPRqiRwyZpLydT+t+iwEk=;
 b=ILhs7hkNFczP+TRb0kk0cwKWKQ77EFbbGxMGUDvome2aZ73xdN96Uvk8u5KnugNKSV
 xHbte2d83af3mqjzfonv2DT95RURDjlGzaL365KMABzZ/gxh2Tagbe+zSS2GZUu8B+2m
 B/brs9muN2alzJb5bYR9Pg31eQcDJ+xDvDH6JeJvV6+0sUWOS/5oY46r3pJIolOFJwgW
 /0W+ZrzLMKkREUEOfqzE6xX3R2ojGNVV2ixO7KEyYazRV8URFvVLtkiufB7qcSPAnYqM
 nzftQg7XrQfCX9/o4E00QEL59zl6IWdUOvO/Sni4LjCKVzt5NCW0ey2Q9BtGQq0NDagK
 88TQ==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797790014; x=1798394814; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Qwc/rapxQvEnqXXK4EoFbyw0C8olnI46FFoEnJPVxro=;
 b=gmY5xdP+P8E3333Y2qZaRAhWTSHNfQnuGiBjk5c+wW+ua2hbkwj+cEcgc2N5rcEonj
 17FDATkXyvcGyibQvQsUuTArNRIuaQpe02KkcWXutf1DBvVjid/T0UdRh8Ja5J3eGaUT
 1RZ1aW0Z8RsrRC4mYjmbSTpMUMmToUlZC/BQmU819/51ozLP7RT7ePeS5TEqXWsfBUkh
 Mr++tDmL5UdF+/7Yu/gXi6qr8cqnEmOjGrMrxWHoyeKlCnr5EVnzsp6grmeO0j6xw1IK
 Cw0M89MGXGb8UwXhz8kkeT+hTLctGGiuHZwuEZtyvmmsPLTulsmUkESNvUgfHlm5GUos
 zJ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797790014; x=1798394814;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qwc/rapxQvEnqXXK4EoFbyw0C8olnI46FFoEnJPVxro=;
 b=GGflWnj5bBzWKWxJywAXoD5kmonO2Bvf1J5JV6CdPMNiMX22ooK+eBmA34tOFdnzmW
 wZg6OiKvNL8YxSJ88DtbfUJRhcbWs6OJ/J8M8+n3i190x34IXd4tGbKwIYrtRx/K4jnw
 LHeG8S9pa0tl48LsEdnk4mfye+2jFvbYQ/spnU9LnRI/InqwV0Sn4o33256v6iI9eLpd
 ++LFOVW4j+7RE9JV/UqMDzVLEnQtPxq9Vkll38a2L0e0vypSfmj2Pb72kBjtSuzgeDKE
 H39u4hSEDZmd9LixF0mgVpkBD0ojeIZ5FGepZpXVIa0OP/rCI6ORnoGFUB3C2NryHCwZ
 wBvw==
X-Forwarded-Encrypted: i=1;
 AL+hErFH1lDkD3eVISPrQnbRUb6wLB0ZSZi/Q3JFTksqelowF9zS/VepLSRS9kIekpvEXaS9adepU6PBesQEF/7r@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE9PCeEVr0yU8NqfUuwRUHz0Ywanud77vxluroT12aHoW7bDdAt
 FEEqHg12GIOxXFhqeJiaZ+tAdpKyzHEN8Gr12iOqQcUqgYRivieKVqE0Gq1hYbmd8cZhxSX48N1
 yXlolBPTFHpVIbonu+TTJr0vDIHEtBXidiA==
X-Gm-Gg: AZFdTZfxVKglkCyYsu0YJQxrHqSGvwFC7dGX72YyfTImvqgU8IhHbqmUHLqL8BHDSMc
 THlOysls+YPDgueHD/3ubdOpHossyqvqNEhet3kCc1uuncPbhYKaT+RzCFom8P3v9m7cnzsiWKJ
 UQcA8zBxYG8XbDJZyDKkity3cuSgbAs6lNkkEeDo7zP7oxtlYJQQP5lDwubd3CWdaWouSny0Muo
 FFrhQMnOpOmcW7GsTsbKteDeQM4xRgzrjBKRemAPuZdloK7CJ1xkFpC4SWGOXy96uVewbG6snTU
 eFMEgCqo7WTzYpYGmFFVIxrKO9dLH82ZctawyP7YOyKUHIBj2otYyD6QKmAG0Zzi5XcU5XnEIak
 DdZMZiWzf9fKYQyuvgBsnRV7Cu1D4kLct1X0mTuThprZe937F0yUuKI8tFRlKrXa/iVIbW98h
X-Received: by 2002:a9d:65c8:0:b0:866:61fa:ec0a with SMTP id
 46e09a7af769-86661faee91mr1354649a34.12.1797790014105; Sun, 20 Dec 2026
 10:06:54 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 10:06:53 -0800
From: gofursp@gmail.com
In-Reply-To: <aygS2_szpj9-Jg7g@greenie.muc.de>
References: <CAKcchas-5iULqOVx0OUBSnBuU65G_vFV_oj7_DUC+4G15b_hhw@mail.gmail.com>
 <aygS2_szpj9-Jg7g@greenie.muc.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 10:06:53 -0800
X-Gm-Features: Aa3M54rHUJylQ-CUx6KT7BTXycvMKGlQcSOn6VDrDAUsudGgbRfkWPEv_RljfdM
Message-ID: <CAE=dQ1Pj+=rfQMYS9Mzf_=tGWU89mJ+yX4kv16un-2edssKeJA@mail.gmail.com>
To: Gert Doering <gert@greenie.muc.de>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xfLJD-00000000854-3UBE
Subject: Re: [Openvpn-devel] [PATCH] dco: let --client-nat and --block-ipv6
 disable data channel offload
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
Content-Type: multipart/mixed; boundary="===============4554841060584523707=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4554841060584523707==
Content-Type: multipart/alternative; boundary="0000000000002bef930663149b83"

--0000000000002bef930663149b83
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Gert, hi Robson,

Thanks for the suggestion =E2=80=94 I am happy to join forces. My PR #1202 =
covered
the pushed --client-nat check in dco_check_pull_options(); Robson's patch
covers both options on the config path. Combining them, and extending the
pushed check to --block-ipv6 as well (it is pushable with OPT_P_ROUTE, same
as --client-nat), gives both options on both paths in one small change to
dco.c.

Robson, how would you like to split it? I can send a v2 of your patch with
the pull-options checks added and both of us credited, or you can fold the
pull checks into your patch and I will review/test. Either way works for me=
.

This work was prepared with AI assistance; I have reviewed the change
myself and can explain each part.

gofur

On Sun, 20 Dec 2026 18:39:43 +0100, Gert Doering <gert@greenie.muc.de>
wrote:
>
> Hi,
>
> On Sat, Dec 19, 2026 at 12:12:55PM -0800, Robson Pereira wrote:
>>
>> One thing I left alone: a server can also push both options, and a
>> DCO client still ignores them then. Rejecting them in
>> dco_check_pull_options() would stop clients that connect fine today,
>> so that seemed like your call. I can add it if you want.
>
>
> Patch looks good so far.  Parallel work was done by "gofur triad" in
> https://github.com/OpenVPN/openvpn/pull/1202 - only covering client_nat,
> but also covering pushed clinat, as you proposed.
>
> I think we should do both, because I can easily imagine someone using
> this in a managed scenario (=3D pushing all) and getting caught by surpri=
se.
>
> Can you join forces and do a joint patch that does both for both options?
> ;-)
>
> gert
>
>
> --
> "If was one thing all people took for granted, was conviction that if you
>  feed honest figures into a computer, honest figures come out. Never
> doubted
>  it myself till I met a computer with a sense of humor."
>                              Robert A. Heinlein, The Moon is a Harsh
> Mistress
>
> Gert Doering - Munich, Germany
> gert@greenie.muc.de

--0000000000002bef930663149b83
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hi Gert, hi Robson,<br>
<br>
Thanks for the suggestion =E2=80=94 I am happy to join forces. My PR #1202 =
covered the pushed --client-nat check in dco_check_pull_options(); Robson&#=
39;s patch covers both options on the config path. Combining them, and exte=
nding the pushed check to --block-ipv6 as well (it is pushable with OPT_P_R=
OUTE, same as --client-nat), gives both options on both paths in one small =
change to dco.c.<br>
<br>
Robson, how would you like to split it? I can send a v2 of your patch with =
the pull-options checks added and both of us credited, or you can fold the =
pull checks into your patch and I will review/test. Either way works for me=
.<br>
<br>
This work was prepared with AI assistance; I have reviewed the change mysel=
f and can explain each part.<br>
<br>
gofur<br>
<br>
On Sun, 20 Dec 2026 18:39:43 +0100, Gert Doering &lt;<a href=3D"mailto:gert=
@greenie.muc.de">gert@greenie.muc.de</a>&gt; wrote:<blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 0.8ex;border-left:1px solid rgb(204,204,204=
);padding-left:1ex">Hi,<br>
<br>
On Sat, Dec 19, 2026 at 12:12:55PM -0800, Robson Pereira wrote:<blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 0.8ex;border-left:1px solid rgb=
(204,204,204);padding-left:1ex">One thing I left alone: a server can also p=
ush both options, and a<br>
DCO client still ignores them then. Rejecting them in<br>
dco_check_pull_options() would stop clients that connect fine today,<br>
so that seemed like your call. I can add it if you want.</blockquote><br>
Patch looks good so far.=C2=A0 Parallel work was done by &quot;gofur triad&=
quot; in<br>
<a href=3D"https://github.com/OpenVPN/openvpn/pull/1202">https://github.com=
/OpenVPN/openvpn/pull/1202</a> - only covering client_nat,<br>
but also covering pushed clinat, as you proposed.<br>
<br>
I think we should do both, because I can easily imagine someone using<br>
this in a managed scenario (=3D pushing all) and getting caught by surprise=
.<br>
<br>
Can you join forces and do a joint patch that does both for both options? ;=
-)<br>
<br>
gert<br>
<br>
<br>
-- <br>
&quot;If was one thing all people took for granted, was conviction that if =
you <br>
=C2=A0feed honest figures into a computer, honest figures come out. Never d=
oubted <br>
=C2=A0it myself till I met a computer with a sense of humor.&quot;<br>
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0Robert A. Heinlein, The Moon is a Harsh Mistress<br=
>
<br>
Gert Doering - Munich, Germany =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0<a href=3D"mailto:gert@g=
reenie.muc.de">gert@greenie.muc.de</a></blockquote></div>

--0000000000002bef930663149b83--


--===============4554841060584523707==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4554841060584523707==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4554841060584523707==--

