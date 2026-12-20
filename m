Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079C6606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 19:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Zg9xVq24;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=U60pB6X7;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JPXit1Vs;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPGA5IvW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Content-Type:To:Message-ID:Date
	:MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SdcKxa09TnCaODBV0FvmOreuwn8UdYDbpZPxf8VL3IE=; b=Zg9xVq244d57d1ePP1KOwnvNCf
	BBF+TC9p+QNDl5sZAow7tBTMEZMjT4QJ7OSNne9j8RMpNE45vIMWhGg/+K9NIGaw62IOr5qa2KFxw
	P8ByfI+pqTlU0c9hScOZ58EOZe3B76JbjemgNmTlZ3zx4jwYH1hpp0wxPOAnr4nSADQM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfMIK-0000000016n-2Evb;
	Sun, 20 Dec 2026 19:10:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <robsonapwork@gmail.com>) id 1xfMI5-0000000015E-2vUj
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 19:09:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:
 MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=7lNTZUzNjnWsiETK5TOtSxhwWOtd3RTl2QgZT+nxBHU=; b=U
 60pB6X73yyku90aSoFToRlDm7MuIBKC8hBr8jlozksrS1NMa/C8EjQJbZbx3mF3b6aLQhL/sBdnJg
 OdeCcYAYfGV0ToaKDvRba5CKlZ9AHNcmfhOk2D/pnQEanWgkQMBEcCQeuvrBBbxpyf0nC9BGN7pIL
 oGEC72CBiVzyXiNw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:MIME-Version:References:
 In-Reply-To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7lNTZUzNjnWsiETK5TOtSxhwWOtd3RTl2QgZT+nxBHU=; b=JPXit1Vs7HO5P0WbUj+xs3uJN0
 tZBDUfrs6jDb4T+uOTan0mMDQUcPwY2SBPb0kwAFPo5rLd7j3MP/acUw5sOOskyUkrmGbTuAilfV7
 xN7NjDxiEkelhB0ZcJHVwtIad6mLAA3qa2Hrd1MJLWZY3kzZcdFMFESWrvRvJcfwB/RY=;
Received: from mail-ed1-f47.google.com ([209.85.208.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfMI4-000000000xj-2t2o for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 19:09:53 +0000
Received: by mail-ed1-f47.google.com with SMTP id
 4fb4d7f45d1cf-6c9883dbd62so5103333a12.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 11:09:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797793786; cv=none;
 d=google.com; s=arc-20260327;
 b=pNhztaakF0278tjwrqqlTxjaLQepDic1KoqgMwXI/woy2yx3bS4O83dKoGXA+jxZAC
 F9q3tSppoqJj/C8Sl6N7CLS+fQvl/X7xP4ellJzorqFy3fZaXOSs+PIC7A/FnA5F7vZj
 yHdfEJf6Pxn68GWSOfVI5v0SWXfr3u6jQQATZJ2Vof9I5n47G5ke5wOC7cvznwKvD5Rm
 26C9XjZoR1g2FOaXdeoO60nPae8HfRZTlgoKa4N+BSBNpA9tA6E1tCCy5jm1qz81De9q
 vkNTVpOBufqU6jw0L5qGyY0Wb4CYomqo//n5ffId5z9Dxwv6YeY5Wi8DNeNztuuydmh5
 9AYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=7lNTZUzNjnWsiETK5TOtSxhwWOtd3RTl2QgZT+nxBHU=;
 fh=Px2eHAvkOdeGEdLWWJueKpEM+yFFlDXtR8kZeOKbp1A=;
 b=jPXsSOOpMALr5gpf6Wnbw+XbT+3jT1X+JXJr/knurWOCjBB8kKCrTK1frRWim7hWM5
 NFM9dPz3SiDc8bD3FGLiIxel2rUzzMAFYqw2cijTE/zdSsaSl7Ajfved/uCMZVqtxqyO
 djYmyEHII4zwNkgYZYSFnES/p8vc1gl6xk3UX2OMzYL+MBG5i/Bb5mIJ1YL0idihiqS8
 hEK7MOGzaZQG0V6Dl0ytyvy+JGpFHz76jHtCrmMTjDL8D25k852g9sjJ3TjBFjF8YIQ7
 G2XjMX9+MPNptw9mA66cSrjx4DkqYcmAfAjG+OYT2hYr/GGmb+gW96LM+am2spMs0Dj+
 5edA==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797793786; x=1798398586; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7lNTZUzNjnWsiETK5TOtSxhwWOtd3RTl2QgZT+nxBHU=;
 b=mPGA5IvW+Qb+Q9J5AvYgfvFL07b3ivvyaNH6zsNVDa7ssIHS7veRW+5ISm1Eew1mga
 Pb5RkG7mPwnMgFPwF0UPZp/HgP/WldlRMW6nbxERG2h3OvOQfWAA5/nyIBo5gDzl0c4D
 Y03kn+x6Ld4rSePkq29SWlxAuv6OUVUeLNq6Xp9Ds7gj0+KiitpydRmw0wjeil9slzFF
 uAYcjqCRRoQuc0VlA7Xge6Tvr+W68cfkEMNteYoZAUAFZ9VKLmUB0U/l3hD4tT0Guq8k
 qIule83wTf/k03EyXO/knKaLPyvDXcB0PB2cH4WyH7lghxWjQMDJXG88ABH9q01+nkoz
 lahA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797793786; x=1798398586;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7lNTZUzNjnWsiETK5TOtSxhwWOtd3RTl2QgZT+nxBHU=;
 b=HUa51UbT7/VNUptESARg9EZKrKTGXRp0T7rB1UFIAa7Akg7vNMFtqQqYpEEJbgCsDN
 lYDu8yUT4paVTDw2toBuTTtexkj7sxgsmHxWJ+ZMxK/30iAev/akzYpvadgnDPu9qR6D
 pLLpN5+E0oCEfm33Tpme8KeoGwZCt9G62GlbIn70Kx8zf4RS3yTMwzO12Bsc32y43Zy4
 j4qi59Ses6XVTztfFr8iJP0eVAwKpwjvcMM1bvrMccD2aKTjGZuhcsEki5gm3sLRKj4P
 vARJWQ5FuwGLKIWYyrKqjJLw92WRQUH7Gply2Q752S8qxhXWAaqrokFyJw7f6DWemsYu
 k19Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGhdNxeUvTnGH1glRs8bfDBsAdd2ja2LvrqlXtz/MS3x+9nV/4ecfTnLUU+dDJURY2zR75Eo3QO+m047ecr@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEwICvR4yQei295fDNnHEi7zU/PcoqwAY1e57L/lMnrjuwnduEd
 bB7qmqp+kaLzCZ5OQfsrN6w/he5IoHyY+eyLlIf0LzfWbb5sGyrYYuvXDl5KvkMSHL7Z53wOhyf
 0qhb4n9WJLnzr3Bwyv70L1mZIEugaII8=
X-Gm-Gg: AZFdTZdZruqJRPnPdRgYLTLwSc4X3/t0AFEevBuuv7WbHmkw3mkqX4UYun4T0lc0X+S
 K6tcfl3vj3QGz9REoDuoZGg7R4VP/+n3xTUSAaGj1wrXNwrqCqIZ2b/gWcYGlckLMSUD360t4t+
 7aZC2Xe1ohGktYBIRHw0E34TAOxLd4IPwoPFcHFnbJ4VEGHdFBx/50M0/CPUmfwKGeQ00eL4BEa
 AyQC1F4sepG0yDtrB5F31yQjnm3MO+JD8Oyy2HgrO9n5VlETf8HNPfcMTGHh4/7PLG9oEFoyqhW
 r2Ppne+FHTpVVbXWHf6sgREojRXnXLyRII7OkLsaiZg/w9EidGowa7ra+KA5scE3dXryWWXyCv/
 aolVvdJiGJdxKKSy1aknrABEaYszvezAbK8Wqsny3rJogmCyz48zPwGlspQ==
X-Received: by 2002:a05:6402:c43:b0:6cf:237:3a4b with SMTP id
 4fb4d7f45d1cf-6cf02373e20mr1799329a12.22.1797793785728; Sun, 20 Dec 2026
 11:09:45 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 11:09:44 -0800
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 13:09:44 -0600
From: Robson Pereira <robsonapwork@gmail.com>
In-Reply-To: <CAE=dQ1Pj+=rfQMYS9Mzf_=tGWU89mJ+yX4kv16un-2edssKeJA@mail.gmail.com>
References: <CAE=dQ1Pj+=rfQMYS9Mzf_=tGWU89mJ+yX4kv16un-2edssKeJA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 11:09:44 -0800
X-Gm-Features: Aa3M54rvyHT8i71nsfnTcj7gAh9X2DuzLyx0i1TzBpqU5pJMRzPc6Xa36CPEBuc
Message-ID: <CAKcchavF-M-gfTRPox0CFv51it8tLm_LimPwNkquPoMWSiry6w@mail.gmail.com>
To: gofursp@gmail.com
Content-Type: multipart/mixed; boundary="000000000000fa8d7e0663157b02"
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfMI4-000000000xj-2t2o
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
Cc: gert@greenie.muc.de, openvpn-devel@lists.sourceforge.net
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000fa8d7e0663157b02
Content-Type: multipart/alternative; boundary="000000000000fa8d7a0663157b00"

--000000000000fa8d7a0663157b00
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Gert, hi gofur,

Thanks, both. gofur, I took your second option and folded the pull
checks into my patch, so here is the joint one: both options are
checked in dco_check_option() when they come from the config, and in
dco_check_pull_options() when the server pushes them. It is on
current master (81900f5c) and credits you with Co-authored-by. If
you're happy with it, could you review/test it and add your
Signed-off-by?

I re-ran the test on that base with the ovpn module (Linux 7.0,
server and client in two network namespaces). With either option in
the config, that side falls back to tun, prints the note, and the
option works. With either option pushed, the client refuses the push
and points to --disable-dco. Without them both sides stay on DCO.
make check passes, t_net.sh included.

This replaces both of my earlier patches.

Robson

On Sun, Dec 20, 2026 01:06 PM, gofursp@gmail.com wrote:

> Hi Gert, hi Robson,
>
> Thanks for the suggestion =E2=80=94 I am happy to join forces. My PR #120=
2 covered
> the pushed --client-nat check in dco_check_pull_options(); Robson's patch
> covers both options on the config path. Combining them, and extending the
> pushed check to --block-ipv6 as well (it is pushable with OPT_P_ROUTE, sa=
me
> as --client-nat), gives both options on both paths in one small change to
> dco.c.
>
> Robson, how would you like to split it? I can send a v2 of your patch wit=
h
> the pull-options checks added and both of us credited, or you can fold th=
e
> pull checks into your patch and I will review/test. Either way works for =
me.
>
> This work was prepared with AI assistance; I have reviewed the change
> myself and can explain each part.
>
> gofur
>
> On Sun, 20 Dec 2026 18:39:43 +0100, Gert Doering <gert@greenie.muc.de>
> wrote:
>>
>> Hi,
>>
>> On Sat, Dec 19, 2026 at 12:12:55PM -0800, Robson Pereira wrote:
>>>
>>> One thing I left alone: a server can also push both options, and a
>>> DCO client still ignores them then. Rejecting them in
>>> dco_check_pull_options() would stop clients that connect fine today,
>>> so that seemed like your call. I can add it if you want.
>>
>>
>> Patch looks good so far.  Parallel work was done by "gofur triad" in
>> https://github.com/OpenVPN/openvpn/pull/1202 - only covering client_nat,
>> but also covering pushed clinat, as you proposed.
>>
>> I think we should do both, because I can easily imagine someone using
>> this in a managed scenario (=3D pushing all) and getting caught by surpr=
ise.
>>
>> Can you join forces and do a joint patch that does both for both options=
?
>> ;-)
>>
>> gert
>>
>>
>> --
>> "If was one thing all people took for granted, was conviction that if yo=
u
>>  feed honest figures into a computer, honest figures come out. Never
>> doubted
>>  it myself till I met a computer with a sense of humor."
>>                              Robert A. Heinlein, The Moon is a Harsh
>> Mistress
>>
>> Gert Doering - Munich, Germany                             ge
>> rt@greenie.muc.de
>
>

--000000000000fa8d7a0663157b00
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Gert, hi gofur,<br><br>Thanks, both. gofur=
, I took your second option and folded the pull<br>checks into my patch, so=
 here is the joint one: both options are<br>checked in dco_check_option() w=
hen they come from the config, and in<br>dco_check_pull_options() when the =
server pushes them. It is on<br>current master (81900f5c) and credits you w=
ith Co-authored-by. If<br>you&#39;re happy with it, could you review/test i=
t and add your<br>Signed-off-by?<br><br>I re-ran the test on that base with=
 the ovpn module (Linux 7.0,<br>server and client in two network namespaces=
). With either option in<br>the config, that side falls back to tun, prints=
 the note, and the<br>option works. With either option pushed, the client r=
efuses the push<br>and points to --disable-dco. Without them both sides sta=
y on DCO.<br>make check passes, t_net.sh included.<br><br>This replaces bot=
h of my earlier patches.<br><br>Robson<br></div></body></html><br><div clas=
s=3D"gmail_extra"><div>On Sun, Dec 20, 2026 01:06 PM, <a href=3D"mailto:gof=
ursp@gmail.com">gofursp@gmail.com</a> wrote:<br><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex"><div dir=3D"auto">Hi Gert, hi Robson,<br>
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
@greenie.muc.de" target=3D"_blank">gert@greenie.muc.de</a>&gt; wrote:<block=
quote class=3D"gmail_quote" style=3D"margin:0 0 0 0.8ex;border-left:1px sol=
id rgb(204,204,204);padding-left:1ex">Hi,<br>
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
<a href=3D"https://github.com/OpenVPN/openvpn/pull/1202" target=3D"_blank">=
https://github.com/OpenVPN/<wbr>openvpn/pull/1202</a> - only covering clien=
t_nat,<br>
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
=C2=A0=C2=A0=C2=A0=C2=A0<wbr>Robert A. Heinlein, The Moon is a Harsh Mistre=
ss<br>
<br>
Gert Doering - Munich, Germany =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0<a href=3D"mailto:gert@g=
reenie.muc.de" target=3D"_blank">ge<wbr>rt@greenie.muc.de</a></blockquote><=
/div>
</blockquote></div></div>

--000000000000fa8d7a0663157b00--
--000000000000fa8d7e0663157b02
Content-Type: text/x-patch; charset="UTF-8"; 
	name="0001-dco-refuse-client-nat-and-block-ipv6-configured-or-p.patch"
Content-Disposition: attachment; 
	filename="0001-dco-refuse-client-nat-and-block-ipv6-configured-or-p.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: 5295bfe796240ee7_0.1

RnJvbSBjMjg1MmViZDU5M2MwNjU0NTUzYjNjOTA2NTlkMTRkODExM2E0ZTI3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2Jzb24gUGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWlsLmNv
bT4KRGF0ZTogU3VuLCAyMCBEZWMgMjAyNiAxOTowMDozMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hd
IGRjbzogcmVmdXNlIC0tY2xpZW50LW5hdCBhbmQgLS1ibG9jay1pcHY2LCBjb25maWd1cmVkIG9y
CiBwdXNoZWQKCkJvdGggb3B0aW9ucyB3b3JrIG9uIHRoZSBkYXRhIHBhY2tldHMgaW4gdXNlcnNw
YWNlOiAtLWNsaWVudC1uYXQKcmV3cml0ZXMgYWRkcmVzc2VzIGluIHByb2Nlc3NfaXBfaGVhZGVy
KCksIGFuZCAtLWJsb2NrLWlwdjYgYW5zd2VycwpJUHY2IHBhY2tldHMgd2l0aCBhbiBJQ01QdjYg
ZXJyb3IgdGhlcmUuIFdpdGggb3Zwbi1kY28gdGhlIGRhdGEKcGFja2V0cyBuZXZlciByZWFjaCB1
c2Vyc3BhY2UsIHNvIGJvdGggb3B0aW9ucyBhcmUgc2lsZW50bHkgaWdub3JlZC4KRm9yIC0tYmxv
Y2staXB2NiB0aGF0IG1lYW5zIElQdjYgZ29lcyBpbnRvIHRoZSB0dW5uZWwgZXZlbiB0aG91Z2gg
dGhlCmNvbmZpZyBhc2tzIGZvciBpdCB0byBiZSBibG9ja2VkLgoKV2hlbiBlaXRoZXIgb3B0aW9u
IGlzIGluIHRoZSBsb2NhbCBjb25maWcsIGFkZCBpdCB0bwpkY29fY2hlY2tfb3B0aW9uKCksIGxp
a2UgLS1mcmFnbWVudCBhbmQgY29tcHJlc3Npb24sIHNvIE9wZW5WUE4gZmFsbHMKYmFjayB0byB0
aGUgdXNlcnNwYWNlIGRhdGEgcGF0aCBhbmQgc2F5cyB3aHkuIFdoZW4gYSBzZXJ2ZXIgcHVzaGVz
Cml0LCB0aGUgY29ubmVjdGlvbiBpcyBhbHJlYWR5IHNldCB1cCBmb3Igb2ZmbG9hZCwgc28gcmVm
dXNlIGl0IGluCmRjb19jaGVja19wdWxsX29wdGlvbnMoKSwgbGlrZSBhIG1pc3NpbmcgcGVlci1p
ZDsgdGhlIG1lc3NhZ2UgcG9pbnRzCnRvIC0tZGlzYWJsZS1kY28uIE1hbmFnZWQgc2V0dXBzIHRo
YXQgcHVzaCBldmVyeXRoaW5nIHdvdWxkIG90aGVyd2lzZQpiZSBjYXVnaHQgYnkgc3VycHJpc2Uu
CgpUZXN0ZWQgd2l0aCB0aGUgb3ZwbiBtb2R1bGUgb24gTGludXggNy4wLCBzZXJ2ZXIgYW5kIGNs
aWVudCBpbiB0d28KbmV0d29yayBuYW1lc3BhY2VzLiBCZWZvcmU6IGJvdGggc2lkZXMgdXNlZCBE
Q08gYW5kIGlnbm9yZWQgdGhlCm9wdGlvbnMgKG5vIHJlcGx5IHRvIGEgLS1jbGllbnQtbmF0IGFk
ZHJlc3MsIElQdjYgcGFzc2VkIHdpdGgKLS1ibG9jay1pcHY2IG9uIGVpdGhlciBzaWRlLCBhbmQg
cHVzaGVkIG9wdGlvbnMgd2VyZSBpZ25vcmVkIHRoZSBzYW1lCndheSkuIEFmdGVyOiB0aGUgc2lk
ZSB3aXRoIHRoZSBvcHRpb24gdXNlcyB0dW4sIHByaW50cyB0aGUgbm90ZSBhbmQKdGhlIG9wdGlv
biB3b3JrczsgYSBwdXNoZWQgb3B0aW9uIG1ha2VzIHRoZSBjbGllbnQgcmVmdXNlIHRoZSBwdXNo
LgpXaXRob3V0IHRoZSBvcHRpb25zIERDTyBzdGF5cyBvbi4KClRoaXMgbWVyZ2VzIHBhcmFsbGVs
IHdvcmsgZnJvbSBHaXRIdWIgUFIgIzEyMDIsIHdoaWNoIGNvdmVyZWQKLS1jbGllbnQtbmF0IGlu
IGJvdGggcGxhY2VzLgoKR2l0SHViOiBjbG9zZXMgT3BlblZQTi9vcGVudnBuIzExNjUKQ28tYXV0
aG9yZWQtYnk6IGdvZnVyIHRyaWFkIDxnb2Z1cnNwQGdtYWlsLmNvbT4KQXNzaXN0ZWQtYnk6IENs
YXVkZSBDb2RlOmNsYXVkZS1vcHVzLTUtNQpTaWduZWQtb2ZmLWJ5OiBSb2Jzb24gUGVyZWlyYSA8
cm9ic29uYXB3b3JrQGdtYWlsLmNvbT4KLS0tCiBzcmMvb3BlbnZwbi9kY28uYyB8IDMxICsrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAzMSBpbnNlcnRpb25z
KCspCgpkaWZmIC0tZ2l0IGEvc3JjL29wZW52cG4vZGNvLmMgYi9zcmMvb3BlbnZwbi9kY28uYwpp
bmRleCAzYzg1YzExZC4uZTc5ZGM4YmYgMTAwNjQ0Ci0tLSBhL3NyYy9vcGVudnBuL2Rjby5jCisr
KyBiL3NyYy9vcGVudnBuL2Rjby5jCkBAIC00ODIsNiArNDgyLDIwIEBAIGRjb19jaGVja19vcHRp
b24obXNnbHZsX3QgbXNnbGV2ZWwsIGNvbnN0IHN0cnVjdCBvcHRpb25zICpvKQogICAgIH0KICNl
bmRpZgogCisgICAgLyogdGhlc2UgcmV3cml0ZSBvciBhbnN3ZXIgcGFja2V0cyBpbiB1c2Vyc3Bh
Y2UsIHdoaWNoIG5ldmVyIHNlZXMgdGhlCisgICAgICogZGF0YSBwYWNrZXRzIHdoZW4gb3Zwbi1k
Y28gaXMgaW4gdXNlICovCisgICAgaWYgKG8tPmNsaWVudF9uYXQpCisgICAgeworICAgICAgICBt
c2cobXNnbGV2ZWwsICJOb3RlOiAtLWNsaWVudC1uYXQgZGlzYWJsZXMgZGF0YSBjaGFubmVsIG9m
ZmxvYWQuIik7CisgICAgICAgIHJldHVybiBmYWxzZTsKKyAgICB9CisKKyAgICBpZiAoby0+Ymxv
Y2tfaXB2NikKKyAgICB7CisgICAgICAgIG1zZyhtc2dsZXZlbCwgIk5vdGU6IC0tYmxvY2staXB2
NiBkaXNhYmxlcyBkYXRhIGNoYW5uZWwgb2ZmbG9hZC4iKTsKKyAgICAgICAgcmV0dXJuIGZhbHNl
OworICAgIH0KKwogICAgIHN0cnVjdCBnY19hcmVuYSBnYyA9IGdjX25ldygpOwogICAgIGNoYXIg
KnRtcF9jaXBoZXJzID0gc3RyaW5nX2FsbG9jKG8tPm5jcF9jaXBoZXJzLCAmZ2MpOwogICAgIGNv
bnN0IGNoYXIgKnRva2VuOwpAQCAtNTIzLDYgKzUzNywyMyBAQCBkY29fY2hlY2tfcHVsbF9vcHRp
b25zKG1zZ2x2bF90IG1zZ2xldmVsLCBjb25zdCBzdHJ1Y3Qgb3B0aW9ucyAqbykKICAgICAgICAg
ICAgICAgICAgICAgICAiZm9ybWF0IHJlcXVpcmVkIGZvciBkYXRhIGNoYW5uZWwgb2ZmbG9hZCIp
OwogICAgICAgICByZXR1cm4gZmFsc2U7CiAgICAgfQorCisgICAgLyogc2VlIGRjb19jaGVja19v
cHRpb24oKTogd2hlbiB0aGVzZSBhcmUgcHVzaGVkLCB0aGUgY29ubmVjdGlvbiBpcworICAgICAq
IGFscmVhZHkgc2V0IHVwIGZvciBvZmZsb2FkLCBzbyB3ZSBjYW4gb25seSByZWZ1c2UgdGhlbSAq
LworICAgIGlmIChvLT5jbGllbnRfbmF0KQorICAgIHsKKyAgICAgICAgbXNnKG1zZ2xldmVsLCAi
T1BUSU9OUyBJTVBPUlQ6IFNlcnZlciBwdXNoZWQgLS1jbGllbnQtbmF0LCB3aGljaCBpcyBub3Qg
IgorICAgICAgICAgICAgICAgICAgICAgICJzdXBwb3J0ZWQgd2l0aCBkYXRhIGNoYW5uZWwgb2Zm
bG9hZCIpOworICAgICAgICByZXR1cm4gZmFsc2U7CisgICAgfQorCisgICAgaWYgKG8tPmJsb2Nr
X2lwdjYpCisgICAgeworICAgICAgICBtc2cobXNnbGV2ZWwsICJPUFRJT05TIElNUE9SVDogU2Vy
dmVyIHB1c2hlZCAtLWJsb2NrLWlwdjYsIHdoaWNoIGlzIG5vdCAiCisgICAgICAgICAgICAgICAg
ICAgICAgInN1cHBvcnRlZCB3aXRoIGRhdGEgY2hhbm5lbCBvZmZsb2FkIik7CisgICAgICAgIHJl
dHVybiBmYWxzZTsKKyAgICB9CisKICAgICByZXR1cm4gdHJ1ZTsKIH0KIAotLSAKMi40My4wCgo=
--000000000000fa8d7e0663157b02
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--000000000000fa8d7e0663157b02
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--000000000000fa8d7e0663157b02--

