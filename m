Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBF0606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CwiPusdi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h+h3gZN9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NO5MEozW;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCznYw48
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Content-Type:To:Message-ID:Date
	:MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HFF+vC1njxNLjE96CItA1iFqvyQ6+OBjOAAF967JFZg=; b=CwiPusdivCaRRgAS1QuhgpZGC9
	hrE0OkxI9Ts2mIo3vKBwcMSJx+BhvvJS8mP3ijLWSoVtx7cv7Fi1JBHKVf7+GsK1Xxzsn0adAcjw9
	CDbvhk3i+wS3p16NLOgxjTnbsch+ofR1p0hwLOGZzE8yWHlFsVx/4O4fkr3vGCysJS8w=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfQS8-000000008KQ-3jUw;
	Sun, 20 Dec 2026 23:36:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <robsonapwork@gmail.com>) id 1xfQS8-000000008KI-1NrD
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 23:36:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:
 MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=vkI1BxtihbGwFUcGIMnpFJansIboycKLDIO8Xt0fjUs=; b=h
 +h3gZN9QgyMwFWQ+zL47voFHRhl3pmByXJbiR3oFr2DM2LN42FuVXdWEDEzcpW8P4pV+74dcyxRHa
 UuXkG7UoaZe+t4ITFNywTykm2etWJt7X5BJzhbrIQSl5OBul3MikznmEC5LnLQbUa0TCzBL0t13lV
 Y2VxhR5z1lShySB0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:MIME-Version:References:
 In-Reply-To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vkI1BxtihbGwFUcGIMnpFJansIboycKLDIO8Xt0fjUs=; b=NO5MEozWvSiaxzrZBJdJPcwZh1
 Qy8KTArIdNb9wMOeQJInxQba59o2BoUJbLvuPUs78rNlw6t/lmBmkoaoZNm6B74l/yRosqkLXxh8j
 7JkJxQRqXScsaQY6TsVGmonCvQ4HYsi+eIVhWOmpptXJpjDJHCj/0qXz5JUosQfNLo1c=;
Received: from mail-ej1-f52.google.com ([209.85.218.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfQS7-000000005zf-1VIz for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 23:36:32 +0000
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c5990c7b0cdso239349566b.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 15:36:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797809785; cv=none;
 d=google.com; s=arc-20260327;
 b=YSUyOP5v7Rp0zC8VhQuCwNBOy8PP+utcm03t6Bh0Z+kGvOzNoR7S0lQtBLLSd2luB5
 GfM1oxDzKPZqQEyBhkrFFeiK/hRxBRXoMaP/wFHTjECx8vGpSK4vPcBGcsyKRKSVZDtI
 ZgPAP31Om+scXmfOReUevB9tedlQ/rIS1jvEpjtYVvmrfwzq6N3re+7GG1rwxSXssWhV
 t715WUjGYH6KlCv8w/pHOkYkDbgB25RkUMRiT0WvPSC8SUD43pGgewV7QcA/KU4B3Zco
 6uO6aATamjhEi4auwR3/tqjAZl9Y2TlDEdxspT4VUyrjGfYTercDBxsfJ+vrZQwdzgBL
 Ak3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=vkI1BxtihbGwFUcGIMnpFJansIboycKLDIO8Xt0fjUs=;
 fh=1ucAv1FVOOnkQqPMqG8oHRO1uIEvy+Lkq+B/W4TlpZ8=;
 b=g5UxiqNIcYpDRWtYBEvioWTr3AmnFY1veGMW3l/jlglnNIoAy80QHWKQwrycq1G0ml
 yFayPGo6F4BLRwdJ0E0Rdr50eBkUxiH+r90WDZNZhFoASg4iEQ7L+XdqRSo2XdfL8sbj
 t71DPWlfK2B6FJNy2+cfIojriLGWdbhb4iuA0FuE3X6fOaoQN8lOribozk2o52BlJmyF
 rLwCbEPpMAFfrC9AiB9/LUfANUE3K4PEz4TZkWJY9SBMkwhHzHEYFLvygb75c7yvEb/s
 YS4X4u3OJkkdvCTShogA08yO2iZDRJ4cuAVmTJ2QsWA1RWF8hY6nVl6i9aj3EY5IfQO8
 9VdA==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797809785; x=1798414585; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vkI1BxtihbGwFUcGIMnpFJansIboycKLDIO8Xt0fjUs=;
 b=vCznYw48FbvpHXLSBSuH6EuUzdCmSzsbiIaw64x2RetX2Mhz/zicZu0U1vDK+IKzMF
 uVA+s2RaymcMgXZifiyt2yIj9DIDrWlpoq28bAA8EK+AWObwLMPN6BAQk0o/96NnjTkD
 FdKmHtYuqenYkjDLN2bWHfk3INnQ+acGzU5MEqu23JLsI3d4zW8PAfrECcf+aR4khq2Z
 np1DwyTXJ1ajC+8oUAYHiFgRtgFqEKviJlcrj8qKpljGd9uSKl9keDchOORUsTg6fBZ5
 fB8SyjgqCyNgiD7b9DbQYI3grT0mEb2GRVlFuAxA7cHs7PFi/pucRryF/fjMNplc3Awq
 PKIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797809785; x=1798414585;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vkI1BxtihbGwFUcGIMnpFJansIboycKLDIO8Xt0fjUs=;
 b=V7Kmg5WKYTfvYYb6dh5rNTSWWXuiBsQMMyjfI/yemn/jqwsT83ybZ9btOzelVugvIW
 RpOKIXGpHtaCRptq9bKJrE26cIR56tPmOH7O90xULNMfxduJ70MYPBfsT58rmYicWyD8
 0ypETDA8XpAU6zYO+UJey1sm28JK6JuC/16grLAh8gC6x97pkwC3WYRJnvlrBG6Kwc9d
 gq+Rma7RBYazWRag5gI6UyTxjuFUJ19cejUhykAiddc2j6tVDoBqeY0O8hCgVNZOe7qf
 mY4zOy/HejGtBefPDzv3FWeOfTBkypechlFAGQEblrdQ6w9zsGmWClAqyIjo09Fc5iK+
 RlnA==
X-Forwarded-Encrypted: i=1;
 AL+hErEZ/NU+ujwiUnb5hOid6Mfd9E3T8mxf6L+6+JaTxjMam84XYgRxjjjweIow0pDEcEtTOvUTgBFp4sCi5VUI@lists.sourceforge.net
X-Gm-Message-State: AB4q+uH/Gv3JcFNg7k+Ai3BMQswt1HMMh6R23532N/87p9CHXCMQGOOt
 03yuHipwc4Zh7lCixY5LkBzU9WaywA1Tm0SP70S4Wvh+oHYacyOKGDblzfU+oLVmdeI9vT1ckMx
 Pra6TkjFdiYzaQDcSH80fqS/pIzipyR8=
X-Gm-Gg: AZFdTZdN5165I9T9tnXgFcSIZAPvp1gSdbULTZUrAp7+at35O3Zaqb6qOfreOzzSZCX
 3xODFfl0C8xbFjGSbiKWR4epxxYZqOJEDdYBQ+DgoIzO1fYCMn1OcVTSV2JxhcvHUzFVOb2qq6i
 0Mc+c9zCtVEP0xPFKCaK5uXmjy1g6n8O+ori/EktN715KHzfEGb6qSpKyx3eIqvz0JMZy98U1wZ
 09IBSQyFeFD6F2s/1dFMc4rqHT4nVVGbxRW5uVrUXkBLNjFjHKUJ6MOgOktejX+YUW3hWgXa/vF
 7z3z+cHuMWj9N8SZLsdy1hEYqvkCgpYzyx+1JgkgLXVFIUOEW0i707H+Di+1m/HuBvSh/FVid1f
 rytAN7k3UwgyA1qd7AwizeRE3/020+JzkTOEOhiG/YE4LU/aqzN1EZNMxFAE=
X-Received: by 2002:a17:907:3c92:b0:c55:e789:18b5 with SMTP id
 a640c23a62f3a-c599c6e3a0bmr292808866b.29.1797809784452; Sun, 20 Dec 2026
 15:36:24 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 23:36:23 +0000
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 15:34:44 -0800
From: Robson Pereira <robsonapwork@gmail.com>
In-Reply-To: <CAE=dQ1OHVD2e=GmuXu74dSKKp9+ACDXafpL56-2KExZJqMw4tA@mail.gmail.com>
References: <CAE=dQ1OHVD2e=GmuXu74dSKKp9+ACDXafpL56-2KExZJqMw4tA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 23:36:22 +0000
X-Gm-Features: Aa3M54px5Y1yMRgdQ7IyF3KWr8LBzUb6wpwmnpTCMjLZXOJiXo19-3JFVZcK3YY
Message-ID: <CAKcchat6HZ+bhXM_moyBHPPO-xDYe2T46tx0v_BPZrOmJE8W3w@mail.gmail.com>
To: gofursp@gmail.com
Content-Type: multipart/mixed; boundary="00000000000093b3fa06631935c4"
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfQS7-000000005zf-1VIz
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

--00000000000093b3fa06631935c4
Content-Type: multipart/alternative; boundary="00000000000093b3f606631935c2"

--00000000000093b3f606631935c2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi gofur,

Thanks for the review and the sign-off.

You're right that our new lines don't mention --disable-dco; I
worded that loosely. The hint comes from the caller in
do_deferred_options(), which prints it right after any
dco_check_pull_options() failure, the same way as for a missing
peer-id. In the test, a pushed block-ipv6 gives:

OPTIONS IMPORT: Server pushed --block-ipv6, which is not supported with
data channel offload
OPTIONS ERROR: pushed options are incompatible with data channel offload.
Use --disable-dco to connect to this server

So I left it out on purpose to avoid saying it twice. Happy to
change that if you or Gert prefer.

Attached is v2 with your Signed-off-by added, and the commit message
fixed to say the same thing. The code is unchanged from v1 and still
applies to current master.

Robson

On Sun, Dec 20, 2026 06:31 PM, gofursp@gmail.com wrote:

> Hi Robson, hi Gert,
>
> Thanks, this looks good to me. The config checks follow the --fragment
> pattern, and the pull checks cover both pushed options, which is the part=
 I
> was missing for --block-ipv6. I reviewed the patch against master and the
> Co-authored-by credit is fine.
>
> One small note: the refusal messages do not mention --disable-dco, while
> your email said they point to it. Worth adding, or is that deliberate?
>
> Signed-off-by: gofur triad <gofursp@gmail.com>
>
> gofur
>
> On Sun, 20 Dec 2026 11:09:44 -0800, Robson Pereira <robsonapwork@gmail.co=
m>
> wrote:
>>
>> Hi Gert, hi gofur,
>>
>> Thanks, both. gofur, I took your second option and folded the pull
>> checks into my patch, so here is the joint one: both options are
>> checked in dco_check_option() when they come from the config, and in
>> dco_check_pull_options() when the server pushes them. It is on
>> current master (81900f5c) and credits you with Co-authored-by. If
>> you're happy with it, could you review/test it and add your
>> Signed-off-by?
>>
>> I re-ran the test on that base with the ovpn module (Linux 7.0,
>> server and client in two network namespaces). With either option in
>> the config, that side falls back to tun, prints the note, and the
>> option works. With either option pushed, the client refuses the push
>> and points to --disable-dco. Without them both sides stay on DCO.
>> make check passes, t_net.sh included.
>>
>> This replaces both of my earlier patches.
>>
>> Robson
>>
>> On Sun, Dec 20, 2026 01:06 PM, gofursp@gmail.com wrote:
>>
>>> Hi Gert, hi Robson,
>>>
>>> Thanks for the suggestion =E2=80=94 I am happy to join forces. My PR #1=
202
>>> covered
>>> the pushed --client-nat check in dco_check_pull_options(); Robson's pat=
ch
>>> covers both options on the config path. Combining them, and extending t=
he
>>> pushed check to --block-ipv6 as well (it is pushable with OPT_P_ROUTE,
>>> same
>>> as --client-nat), gives both options on both paths in one small change =
to
>>> dco.c.
>>>
>>> Robson, how would you like to split it? I can send a v2 of your patch
>>> with
>>> the pull-options checks added and both of us credited, or you can fold
>>> the
>>> pull checks into your patch and I will review/test. Either way works fo=
r
>>> me.
>>>
>>> This work was prepared with AI assistance; I have reviewed the change
>>> myself and can explain each part.
>>>
>>> gofur
>>>
>>> On Sun, 20 Dec 2026 18:39:43 +0100, Gert Doering <gert@greenie.muc.de>
>>> wrote:
>>>>
>>>>
>>>> Hi,
>>>>
>>>> On Sat, Dec 19, 2026 at 12:12:55PM -0800, Robson Pereira wrote:
>>>>>
>>>>>
>>>>> One thing I left alone: a server can also push both options, and a
>>>>> DCO client still ignores them then. Rejecting them in
>>>>> dco_check_pull_options() would stop clients that connect fine today,
>>>>> so that seemed like your call. I can add it if you want.
>>>>
>>>>
>>>>
>>>> Patch looks good so far.  Parallel work was done by "gofur triad" in
>>>> https://github.com/OpenVPN/openvpn/pull/1202 - only covering
>>>> client_nat,
>>>> but also covering pushed clinat, as you proposed.
>>>>
>>>> I think we should do both, because I can easily imagine someone using
>>>> this in a managed scenario (=3D pushing all) and getting caught by
>>>> surprise.
>>>>
>>>> Can you join forces and do a joint patch that does both for both
>>>> options?
>>>> ;-)
>>>>
>>>> gert
>>>>
>>>>
>>>> --
>>>> "If was one thing all people took for granted, was conviction that if
>>>> you
>>>>  feed honest figures into a computer, honest figures come out. Never
>>>> doubted
>>>>  it myself till I met a computer with a sense of humor."
>>>>                              Robert A. Heinlein, The Moon is a Harsh
>>>> Mistress
>>>>
>>>> Gert Doering - Munich, Germany                             ge
>>>> rt@greenie.muc.de
>>>
>>>
>>>

--00000000000093b3f606631935c2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi gofur,<br><br>Thanks for the review and th=
e sign-off.<br><br>You&#39;re right that our new lines don&#39;t mention --=
disable-dco; I<br>worded that loosely. The hint comes from the caller in<br=
>do_deferred_options(), which prints it right after any<br>dco_check_pull_o=
ptions() failure, the same way as for a missing<br>peer-id. In the test, a =
pushed block-ipv6 gives:<br><br>  OPTIONS IMPORT: Server pushed --block-ipv=
6, which is not supported with data channel offload<br>  OPTIONS ERROR: pus=
hed options are incompatible with data channel offload. Use --disable-dco t=
o connect to this server<br><br>So I left it out on purpose to avoid saying=
 it twice. Happy to<br>change that if you or Gert prefer.<br><br>Attached i=
s v2 with your Signed-off-by added, and the commit message<br>fixed to say =
the same thing. The code is unchanged from v1 and still<br>applies to curre=
nt master.<br><br>Robson<br></div></body></html><br><div class=3D"gmail_ext=
ra"><div>On Sun, Dec 20, 2026 06:31 PM, <a href=3D"mailto:gofursp@gmail.com=
">gofursp@gmail.com</a> wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=
=3D"auto">Hi Robson, hi Gert,<br>
<br>
Thanks, this looks good to me. The config checks follow the --fragment patt=
ern, and the pull checks cover both pushed options, which is the part I was=
 missing for --block-ipv6. I reviewed the patch against master and the Co-a=
uthored-by credit is fine.<br>
<br>
One small note: the refusal messages do not mention --disable-dco, while yo=
ur email said they point to it. Worth adding, or is that deliberate?<br>
<br>
Signed-off-by: gofur triad &lt;<a href=3D"mailto:gofursp@gmail.com" target=
=3D"_blank">gofursp@gmail.com</a>&gt;<br>
<br>
gofur<br>
<br>
On Sun, 20 Dec 2026 11:09:44 -0800, Robson Pereira &lt;<a href=3D"mailto:ro=
bsonapwork@gmail.com" target=3D"_blank">robsonapwork@gmail.com</a>&gt; wrot=
e:<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 0.8ex;border-left=
:1px solid rgb(204,204,204);padding-left:1ex">Hi Gert, hi gofur,<br>
<br>
Thanks, both. gofur, I took your second option and folded the pull<br>
checks into my patch, so here is the joint one: both options are<br>
checked in dco_check_option() when they come from the config, and in<br>
dco_check_pull_options() when the server pushes them. It is on<br>
current master (81900f5c) and credits you with Co-authored-by. If<br>
you&#39;re happy with it, could you review/test it and add your<br>
Signed-off-by?<br>
<br>
I re-ran the test on that base with the ovpn module (Linux 7.0,<br>
server and client in two network namespaces). With either option in<br>
the config, that side falls back to tun, prints the note, and the<br>
option works. With either option pushed, the client refuses the push<br>
and points to --disable-dco. Without them both sides stay on DCO.<br>
make check passes, t_net.sh included.<br>
<br>
This replaces both of my earlier patches.<br>
<br>
Robson<br>
<br>
On Sun, Dec 20, 2026 01:06 PM, <a href=3D"mailto:gofursp@gmail.com" target=
=3D"_blank">gofursp@gmail.com</a> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 0.8ex;border-left:1=
px solid rgb(204,204,204);padding-left:1ex">Hi Gert, hi Robson,<br>
<br>
Thanks for the suggestion =E2=80=94 I am happy to join forces. My PR #1202 =
covered<br>
the pushed --client-nat check in dco_check_pull_options(); Robson&#39;s pat=
ch<br>
covers both options on the config path. Combining them, and extending the<b=
r>
pushed check to --block-ipv6 as well (it is pushable with OPT_P_ROUTE, same=
<br>
as --client-nat), gives both options on both paths in one small change to<b=
r>
dco.c.<br>
<br>
Robson, how would you like to split it? I can send a v2 of your patch with<=
br>
the pull-options checks added and both of us credited, or you can fold the<=
br>
pull checks into your patch and I will review/test. Either way works for me=
.<br>
<br>
This work was prepared with AI assistance; I have reviewed the change<br>
myself and can explain each part.<br>
<br>
gofur<br>
<br>
On Sun, 20 Dec 2026 18:39:43 +0100, Gert Doering &lt;<a href=3D"mailto:gert=
@greenie.muc.de" target=3D"_blank">gert@greenie.muc.de</a>&gt;<br>
wrote:<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex"><br>
Hi,<br>
<br>
On Sat, Dec 19, 2026 at 12:12:55PM -0800, Robson Pereira wrote:<blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 0.8ex;border-left:1px solid rgb=
(204,204,204);padding-left:1ex"><br>
One thing I left alone: a server can also push both options, and a<br>
DCO client still ignores them then. Rejecting them in<br>
dco_check_pull_options() would stop clients that connect fine today,<br>
so that seemed like your call. I can add it if you want.</blockquote><br>
<br>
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
Can you join forces and do a joint patch that does both for both options?<b=
r>
;-)<br>
<br>
gert<br>
<br>
<br>
--<br>
&quot;If was one thing all people took for granted, was conviction that if =
you<br>
=C2=A0feed honest figures into a computer, honest figures come out. Never<b=
r>
doubted<br>
=C2=A0it myself till I met a computer with a sense of humor.&quot;<br>
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0<wbr>Robert A. Heinlein, The Moon is a Harsh<br>
Mistress<br>
<br>
Gert Doering - Munich, Germany =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0ge<br>
<a href=3D"mailto:rt@greenie.muc.de" target=3D"_blank">rt@greenie.muc.de</a=
></blockquote><br>
</blockquote></blockquote></div>
</blockquote></div></div>

--00000000000093b3f606631935c2--
--00000000000093b3fa06631935c4
Content-Type: text/x-patch; charset="UTF-8"; 
	name="v2-0001-dco-refuse-client-nat-and-block-ipv6-configured-or-p.patch"
Content-Disposition: attachment; 
	filename="v2-0001-dco-refuse-client-nat-and-block-ipv6-configured-or-p.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f0b940e61e32070d_0.1

RnJvbSBjMjg1MmViZDU5M2MwNjU0NTUzYjNjOTA2NTlkMTRkODExM2E0ZTI3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2Jzb24gUGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWlsLmNv
bT4KRGF0ZTogU3VuLCAyMCBEZWMgMjAyNiAxOTowMDozMyArMDAwMApTdWJqZWN0OiBbUEFUQ0gg
djJdIGRjbzogcmVmdXNlIC0tY2xpZW50LW5hdCBhbmQgLS1ibG9jay1pcHY2LCBjb25maWd1cmVk
IG9yCiBwdXNoZWQKCkJvdGggb3B0aW9ucyB3b3JrIG9uIHRoZSBkYXRhIHBhY2tldHMgaW4gdXNl
cnNwYWNlOiAtLWNsaWVudC1uYXQKcmV3cml0ZXMgYWRkcmVzc2VzIGluIHByb2Nlc3NfaXBfaGVh
ZGVyKCksIGFuZCAtLWJsb2NrLWlwdjYgYW5zd2VycwpJUHY2IHBhY2tldHMgd2l0aCBhbiBJQ01Q
djYgZXJyb3IgdGhlcmUuIFdpdGggb3Zwbi1kY28gdGhlIGRhdGEKcGFja2V0cyBuZXZlciByZWFj
aCB1c2Vyc3BhY2UsIHNvIGJvdGggb3B0aW9ucyBhcmUgc2lsZW50bHkgaWdub3JlZC4KRm9yIC0t
YmxvY2staXB2NiB0aGF0IG1lYW5zIElQdjYgZ29lcyBpbnRvIHRoZSB0dW5uZWwgZXZlbiB0aG91
Z2ggdGhlCmNvbmZpZyBhc2tzIGZvciBpdCB0byBiZSBibG9ja2VkLgoKV2hlbiBlaXRoZXIgb3B0
aW9uIGlzIGluIHRoZSBsb2NhbCBjb25maWcsIGFkZCBpdCB0bwpkY29fY2hlY2tfb3B0aW9uKCks
IGxpa2UgLS1mcmFnbWVudCBhbmQgY29tcHJlc3Npb24sIHNvIE9wZW5WUE4gZmFsbHMKYmFjayB0
byB0aGUgdXNlcnNwYWNlIGRhdGEgcGF0aCBhbmQgc2F5cyB3aHkuIFdoZW4gYSBzZXJ2ZXIgcHVz
aGVzCml0LCB0aGUgY29ubmVjdGlvbiBpcyBhbHJlYWR5IHNldCB1cCBmb3Igb2ZmbG9hZCwgc28g
cmVmdXNlIGl0IGluCmRjb19jaGVja19wdWxsX29wdGlvbnMoKSwgbGlrZSBhIG1pc3NpbmcgcGVl
ci1pZDsgdGhlIGV4aXN0aW5nIGVycm9yCnRoYXQgZm9sbG93cyBwb2ludHMgdG8gLS1kaXNhYmxl
LWRjby4gTWFuYWdlZCBzZXR1cHMgdGhhdCBwdXNoCmV2ZXJ5dGhpbmcgd291bGQgb3RoZXJ3aXNl
IGJlIGNhdWdodCBieSBzdXJwcmlzZS4KClRlc3RlZCB3aXRoIHRoZSBvdnBuIG1vZHVsZSBvbiBM
aW51eCA3LjAsIHNlcnZlciBhbmQgY2xpZW50IGluIHR3bwpuZXR3b3JrIG5hbWVzcGFjZXMuIEJl
Zm9yZTogYm90aCBzaWRlcyB1c2VkIERDTyBhbmQgaWdub3JlZCB0aGUKb3B0aW9ucyAobm8gcmVw
bHkgdG8gYSAtLWNsaWVudC1uYXQgYWRkcmVzcywgSVB2NiBwYXNzZWQgd2l0aAotLWJsb2NrLWlw
djYgb24gZWl0aGVyIHNpZGUsIGFuZCBwdXNoZWQgb3B0aW9ucyB3ZXJlIGlnbm9yZWQgdGhlIHNh
bWUKd2F5KS4gQWZ0ZXI6IHRoZSBzaWRlIHdpdGggdGhlIG9wdGlvbiB1c2VzIHR1biwgcHJpbnRz
IHRoZSBub3RlIGFuZAp0aGUgb3B0aW9uIHdvcmtzOyBhIHB1c2hlZCBvcHRpb24gbWFrZXMgdGhl
IGNsaWVudCByZWZ1c2UgdGhlIHB1c2guCldpdGhvdXQgdGhlIG9wdGlvbnMgRENPIHN0YXlzIG9u
LgoKVGhpcyBtZXJnZXMgcGFyYWxsZWwgd29yayBmcm9tIEdpdEh1YiBQUiAjMTIwMiwgd2hpY2gg
Y292ZXJlZAotLWNsaWVudC1uYXQgaW4gYm90aCBwbGFjZXMuCgpHaXRIdWI6IGNsb3NlcyBPcGVu
VlBOL29wZW52cG4jMTE2NQpDby1hdXRob3JlZC1ieTogZ29mdXIgdHJpYWQgPGdvZnVyc3BAZ21h
aWwuY29tPgpBc3Npc3RlZC1ieTogQ2xhdWRlIENvZGU6Y2xhdWRlLW9wdXMtNS01ClNpZ25lZC1v
ZmYtYnk6IGdvZnVyIHRyaWFkIDxnb2Z1cnNwQGdtYWlsLmNvbT4KU2lnbmVkLW9mZi1ieTogUm9i
c29uIFBlcmVpcmEgPHJvYnNvbmFwd29ya0BnbWFpbC5jb20+Ci0tLQogc3JjL29wZW52cG4vZGNv
LmMgfCAzMSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwg
MzEgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL3NyYy9vcGVudnBuL2Rjby5jIGIvc3JjL29w
ZW52cG4vZGNvLmMKaW5kZXggM2M4NWMxMWQuLmU3OWRjOGJmIDEwMDY0NAotLS0gYS9zcmMvb3Bl
bnZwbi9kY28uYworKysgYi9zcmMvb3BlbnZwbi9kY28uYwpAQCAtNDgyLDYgKzQ4MiwyMCBAQCBk
Y29fY2hlY2tfb3B0aW9uKG1zZ2x2bF90IG1zZ2xldmVsLCBjb25zdCBzdHJ1Y3Qgb3B0aW9ucyAq
bykKICAgICB9CiAjZW5kaWYKIAorICAgIC8qIHRoZXNlIHJld3JpdGUgb3IgYW5zd2VyIHBhY2tl
dHMgaW4gdXNlcnNwYWNlLCB3aGljaCBuZXZlciBzZWVzIHRoZQorICAgICAqIGRhdGEgcGFja2V0
cyB3aGVuIG92cG4tZGNvIGlzIGluIHVzZSAqLworICAgIGlmIChvLT5jbGllbnRfbmF0KQorICAg
IHsKKyAgICAgICAgbXNnKG1zZ2xldmVsLCAiTm90ZTogLS1jbGllbnQtbmF0IGRpc2FibGVzIGRh
dGEgY2hhbm5lbCBvZmZsb2FkLiIpOworICAgICAgICByZXR1cm4gZmFsc2U7CisgICAgfQorCisg
ICAgaWYgKG8tPmJsb2NrX2lwdjYpCisgICAgeworICAgICAgICBtc2cobXNnbGV2ZWwsICJOb3Rl
OiAtLWJsb2NrLWlwdjYgZGlzYWJsZXMgZGF0YSBjaGFubmVsIG9mZmxvYWQuIik7CisgICAgICAg
IHJldHVybiBmYWxzZTsKKyAgICB9CisKICAgICBzdHJ1Y3QgZ2NfYXJlbmEgZ2MgPSBnY19uZXco
KTsKICAgICBjaGFyICp0bXBfY2lwaGVycyA9IHN0cmluZ19hbGxvYyhvLT5uY3BfY2lwaGVycywg
JmdjKTsKICAgICBjb25zdCBjaGFyICp0b2tlbjsKQEAgLTUyMyw2ICs1MzcsMjMgQEAgZGNvX2No
ZWNrX3B1bGxfb3B0aW9ucyhtc2dsdmxfdCBtc2dsZXZlbCwgY29uc3Qgc3RydWN0IG9wdGlvbnMg
Km8pCiAgICAgICAgICAgICAgICAgICAgICAgImZvcm1hdCByZXF1aXJlZCBmb3IgZGF0YSBjaGFu
bmVsIG9mZmxvYWQiKTsKICAgICAgICAgcmV0dXJuIGZhbHNlOwogICAgIH0KKworICAgIC8qIHNl
ZSBkY29fY2hlY2tfb3B0aW9uKCk6IHdoZW4gdGhlc2UgYXJlIHB1c2hlZCwgdGhlIGNvbm5lY3Rp
b24gaXMKKyAgICAgKiBhbHJlYWR5IHNldCB1cCBmb3Igb2ZmbG9hZCwgc28gd2UgY2FuIG9ubHkg
cmVmdXNlIHRoZW0gKi8KKyAgICBpZiAoby0+Y2xpZW50X25hdCkKKyAgICB7CisgICAgICAgIG1z
Zyhtc2dsZXZlbCwgIk9QVElPTlMgSU1QT1JUOiBTZXJ2ZXIgcHVzaGVkIC0tY2xpZW50LW5hdCwg
d2hpY2ggaXMgbm90ICIKKyAgICAgICAgICAgICAgICAgICAgICAic3VwcG9ydGVkIHdpdGggZGF0
YSBjaGFubmVsIG9mZmxvYWQiKTsKKyAgICAgICAgcmV0dXJuIGZhbHNlOworICAgIH0KKworICAg
IGlmIChvLT5ibG9ja19pcHY2KQorICAgIHsKKyAgICAgICAgbXNnKG1zZ2xldmVsLCAiT1BUSU9O
UyBJTVBPUlQ6IFNlcnZlciBwdXNoZWQgLS1ibG9jay1pcHY2LCB3aGljaCBpcyBub3QgIgorICAg
ICAgICAgICAgICAgICAgICAgICJzdXBwb3J0ZWQgd2l0aCBkYXRhIGNoYW5uZWwgb2ZmbG9hZCIp
OworICAgICAgICByZXR1cm4gZmFsc2U7CisgICAgfQorCiAgICAgcmV0dXJuIHRydWU7CiB9CiAK
LS0gCjIuNDMuMAoK
--00000000000093b3fa06631935c4
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--00000000000093b3fa06631935c4
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--00000000000093b3fa06631935c4--

