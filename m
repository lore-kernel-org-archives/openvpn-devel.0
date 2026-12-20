Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CEB606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=B2fsTDAN;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EJcmcvzr;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JR6JdtMk;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4S+Auxu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:To:Message-ID:Date:
	MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MZ+n5J0FDn4dokZE88rIZf43+eUX3zgatXifsRsYHjM=; b=B2fsTDANEG5lEO/XZpJIiSA6BN
	DeIpiDAhrFBk/T2vjvOvTkv7W6hQu4NBSOkAsaCiVrF45Al08zPzlXrlHWqf/5YY5AXiSuX3bQ5vo
	cImPfiXZsBEbCiQ6deZoVAVZTOFDDiFFT3ZmCpO4g75tZm6SCNC1S/PwH+F/kuWIxowI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfQNv-000000004DT-09NV;
	Sun, 20 Dec 2026 23:32:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gofursp@gmail.com>) id 1xfQNo-000000004DF-0qVh
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 23:32:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:
 MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=xNsgNXqBkzdIIyDCMsuBZzYwcEzc+7EdsHmlKj7eX6A=; b=E
 JcmcvzrevgKwKv5Lq3nXDjUk5TOcpyohg8viMPGlC+kVuVRceMIKWhAXQedlNGSnFlkcnFU1JxOTq
 uNXkI9Rv2t6cJL/TfEA0MF371B40jCDJGBLCsKk4FQEk/0ud6Hr+pQDtMy5ZUF4RS1jOil3QI+QUC
 o4cVlQNHqvDeMUpU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:MIME-Version:References:
 In-Reply-To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xNsgNXqBkzdIIyDCMsuBZzYwcEzc+7EdsHmlKj7eX6A=; b=JR6JdtMkztD9suzSjAq2FtXAiO
 DxpL2xDrcB3Rvbo8luyTaQ/EfxAHL6By2YhG51H+JCj0W5hWbDagvSXuIUWoUKHPkw0OFFElf3jYB
 foI8Kcegl8SqzdE8Vo+JXbokcIHJIYyQTYWfl/dXtt8yt85C7GCm6lDf6+TMalBsgkZw=;
Received: from mail-ot1-f54.google.com ([209.85.210.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfQNn-000000007lP-18rO for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 23:32:04 +0000
Received: by mail-ot1-f54.google.com with SMTP id
 46e09a7af769-847ac7ccd85so3326767a34.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 15:32:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797809517; cv=none;
 d=google.com; s=arc-20260327;
 b=UU+QbjT70t4XxTXOxhXE1uJ/nRaR7S7RdVKE0At+wrdX6NHKpW6u3ADlBWjG64WS7Q
 plp7Gb7dsvAF6h9ZnWDvvoNlZ6Bo4+Ss+A4h4s1Cse/jDHEmt7BxKLJ4R42gajwoNdbJ
 9ZtIlFYWHn3A5Y+M/AWwI/4zFd8oR5kkujRsgcknlKZOW4Va3qAmrW5bz7w8zbMwSNvx
 vLVn78TjQbCArtODubL6qZo3xos7I9tfuDr324ozQOM26WiHEcMkE3WUpW8K67Pfeoui
 BviCAkBMZsk+sBv1tr08GvGCAzOzke0HCX93YEM6dAB1FNoPXq9V1w21J7gTSoyfY/On
 Zg6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=xNsgNXqBkzdIIyDCMsuBZzYwcEzc+7EdsHmlKj7eX6A=;
 fh=EiFQmP4FQFRvNDBSInoCvl5bt83FkLTlLofJjn7nwMw=;
 b=F+e6mxIyTqTL7yaVrESC+6oTd9Skkbp1ih31Gq32gxLLaDwHQpMYB1dRtf5eF+fkl/
 C2rQwFEzyBT4QaI4h2zbTdnpqgzr++8q9KpQ2a5pg0LcCCrB3n6iMLrH+fIpTulqhpLi
 iM5CumM/GzNU2oMqR+YEcxJjXGaZY65BttDABwT5T4VgeWlyIabv/nkxaMGqrtJScVoY
 xJADPXaYhRdVyyU2q0zPSXM1RTyM4orlT37atf2wWozyHGkuNheKZo3Y8tgaeynMRhxN
 t9cI/FIww7mSideKdgHgPUhFcZSK2+6Z+O7YmOw46rR5q/R6Pba5GVB5ehmFF5diMMRS
 NTPw==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797809517; x=1798414317; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xNsgNXqBkzdIIyDCMsuBZzYwcEzc+7EdsHmlKj7eX6A=;
 b=j4S+AuxuwrgpC59FrQRh+Zz9H5vt6DW3xVTTvcxY5g5eAqW1BB7pY5roenJmgrG2KY
 RHuWW3z4vOZrYv7mVerA27t/hXdYnUpaOB35Al4i1rhN+xN516JCDk1T35az+85RAQ8V
 aQgy82+z07Ls+AK+9etjOaplfKx76m7E58WKBboOAjj4gkUmTZ7jNBF+ZOfydka97CpV
 5P4tTSFaDCYj3EoUW1S+BHpRJ3WB1FWDvqSoINVKTy5hWc8zaOeTxYCaXQqCwdH8SEjB
 h5geDx4KgDqj6CVEfh4oOgIrxftTOcBFTsobjz5/NlUb68k8hTPv1F6CmQ0p3TRlYxCI
 jBEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797809517; x=1798414317;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xNsgNXqBkzdIIyDCMsuBZzYwcEzc+7EdsHmlKj7eX6A=;
 b=N5Ss4gbyaZG8bik4WuJGPzRp5BL33CRrz+Wn0b5kGFeAxjJ7BVSIM01kcqwG2UUT8p
 v4TQQR5WdSvcXh/4cGUUN6sG6kpl/co1HGBSOoeoq7bkwrp7FPHQCu9Sakrg6LGli2WV
 SRkjVgDvewv60kNNVaVGvPZjT3+WVwYEGcbc9inilEHvufCtS8sopF5C8SsG31iV0Jut
 9RlO6bCJhar9r2ip9RCo8sAsPmXinuR4Q3bJFij3oPA+6shM1iOA84qGgim1ezCAzrOw
 +K1o0iydks3mXnoZEEo5MeizlNSA/NmyVY/7OFycKRNjcyj8wNlwWrGXtcV27M62qGOs
 xxAg==
X-Forwarded-Encrypted: i=1;
 AL+hErFzPeq1mv0DgTgV/B37DCy6jtfME/WEsg441oD6kzLcJxLbRDP2LTuWjo322dpafCTtIz6vWfXHGa2BV7OS@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGkD+3qjctE/qO5wNdk/SC50QKscrlcUorFKbRvUECfVMh0icu7
 xlCrH/B2Qhe52q7S25EoD2egaOEcXUdS16E63ORVB2smYMHrjKEZ3tnCdCKB8wxeQge8dLO+ItA
 jcm9D69tWc2S6k4KYguj5MOk/MocyVGGsEA==
X-Gm-Gg: AZFdTZdFWUFNhCVFgogX4AfzQf9C3PGvDGsb+174lOtv6FkdI9rXUpV+2HRoTOh7/GI
 TR/p+e6qY4X4jOVFiGoQLQ88yOxlwiHkkGFz845/Xj7sRkby3gJ+WxYHJUMXCJ8x6364cmWCaFr
 EV/k0Kjg4H/tdp6dHPoYB22FnSvQI31BmYSUw71dYakn9iKWMvMYyKoqhzB2dtTdgHL1c028mf3
 kOop8qvi6ODz5sq3KhRIHhC8Z6/k2jDHD6kVhNjEKh1P8v6EHXN/8I8ttXbYOtR6dCE0K91K1/4
 7G+0LF2DA+vxPKizHPcbL8I0cAatVg7rq3o7F21FMduhUsqdRqP8B3X1uFbM2Xg0NXsOir0nLe/
 28/LqCbVnCIfR7FQhbrqPVjY9kC1wZ+RwOAatBWDZ/RHreCpx0snQsUWHHP0waiRHUWtTZvYUg9
 bI
X-Received: by 2002:a05:6830:4121:b0:864:9bdc:263 with SMTP id
 46e09a7af769-8664ba7c97bmr4759369a34.22.1797809517479; Sun, 20 Dec 2026
 15:31:57 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 15:31:56 -0800
From: gofursp@gmail.com
In-Reply-To: <CAKcchavF-M-gfTRPox0CFv51it8tLm_LimPwNkquPoMWSiry6w@mail.gmail.com>
References: <CAE=dQ1Pj+=rfQMYS9Mzf_=tGWU89mJ+yX4kv16un-2edssKeJA@mail.gmail.com>
 <CAKcchavF-M-gfTRPox0CFv51it8tLm_LimPwNkquPoMWSiry6w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 15:31:56 -0800
X-Gm-Features: Aa3M54pkEDIWMuYoCx_TO76lMKLZ0181FMMt4YFjLCe85ZeIY9xRmuPjwFoNoCc
Message-ID: <CAE=dQ1OHVD2e=GmuXu74dSKKp9+ACDXafpL56-2KExZJqMw4tA@mail.gmail.com>
To: Robson Pereira <robsonapwork@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfQNn-000000007lP-18rO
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
Content-Type: multipart/mixed; boundary="===============8676033621084142048=="
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8676033621084142048==
Content-Type: multipart/alternative; boundary="000000000000a9ccbc0663192536"

--000000000000a9ccbc0663192536
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Robson, hi Gert,

Thanks, this looks good to me. The config checks follow the --fragment
pattern, and the pull checks cover both pushed options, which is the part I
was missing for --block-ipv6. I reviewed the patch against master and the
Co-authored-by credit is fine.

One small note: the refusal messages do not mention --disable-dco, while
your email said they point to it. Worth adding, or is that deliberate?

Signed-off-by: gofur triad <gofursp@gmail.com>

gofur

On Sun, 20 Dec 2026 11:09:44 -0800, Robson Pereira <robsonapwork@gmail.com>
wrote:
>
> Hi Gert, hi gofur,
>
> Thanks, both. gofur, I took your second option and folded the pull
> checks into my patch, so here is the joint one: both options are
> checked in dco_check_option() when they come from the config, and in
> dco_check_pull_options() when the server pushes them. It is on
> current master (81900f5c) and credits you with Co-authored-by. If
> you're happy with it, could you review/test it and add your
> Signed-off-by?
>
> I re-ran the test on that base with the ovpn module (Linux 7.0,
> server and client in two network namespaces). With either option in
> the config, that side falls back to tun, prints the note, and the
> option works. With either option pushed, the client refuses the push
> and points to --disable-dco. Without them both sides stay on DCO.
> make check passes, t_net.sh included.
>
> This replaces both of my earlier patches.
>
> Robson
>
> On Sun, Dec 20, 2026 01:06 PM, gofursp@gmail.com wrote:
>
>> Hi Gert, hi Robson,
>>
>> Thanks for the suggestion =E2=80=94 I am happy to join forces. My PR #12=
02 covered
>> the pushed --client-nat check in dco_check_pull_options(); Robson's patc=
h
>> covers both options on the config path. Combining them, and extending th=
e
>> pushed check to --block-ipv6 as well (it is pushable with OPT_P_ROUTE,
>> same
>> as --client-nat), gives both options on both paths in one small change t=
o
>> dco.c.
>>
>> Robson, how would you like to split it? I can send a v2 of your patch wi=
th
>> the pull-options checks added and both of us credited, or you can fold t=
he
>> pull checks into your patch and I will review/test. Either way works for
>> me.
>>
>> This work was prepared with AI assistance; I have reviewed the change
>> myself and can explain each part.
>>
>> gofur
>>
>> On Sun, 20 Dec 2026 18:39:43 +0100, Gert Doering <gert@greenie.muc.de>
>> wrote:
>>>
>>>
>>> Hi,
>>>
>>> On Sat, Dec 19, 2026 at 12:12:55PM -0800, Robson Pereira wrote:
>>>>
>>>>
>>>> One thing I left alone: a server can also push both options, and a
>>>> DCO client still ignores them then. Rejecting them in
>>>> dco_check_pull_options() would stop clients that connect fine today,
>>>> so that seemed like your call. I can add it if you want.
>>>
>>>
>>>
>>> Patch looks good so far.  Parallel work was done by "gofur triad" in
>>> https://github.com/OpenVPN/openvpn/pull/1202 - only covering client_nat=
,
>>> but also covering pushed clinat, as you proposed.
>>>
>>> I think we should do both, because I can easily imagine someone using
>>> this in a managed scenario (=3D pushing all) and getting caught by
>>> surprise.
>>>
>>> Can you join forces and do a joint patch that does both for both option=
s?
>>> ;-)
>>>
>>> gert
>>>
>>>
>>> --
>>> "If was one thing all people took for granted, was conviction that if y=
ou
>>>  feed honest figures into a computer, honest figures come out. Never
>>> doubted
>>>  it myself till I met a computer with a sense of humor."
>>>                              Robert A. Heinlein, The Moon is a Harsh
>>> Mistress
>>>
>>> Gert Doering - Munich, Germany                             ge
>>> rt@greenie.muc.de
>>
>>
>>

--000000000000a9ccbc0663192536
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hi Robson, hi Gert,<br>
<br>
Thanks, this looks good to me. The config checks follow the --fragment patt=
ern, and the pull checks cover both pushed options, which is the part I was=
 missing for --block-ipv6. I reviewed the patch against master and the Co-a=
uthored-by credit is fine.<br>
<br>
One small note: the refusal messages do not mention --disable-dco, while yo=
ur email said they point to it. Worth adding, or is that deliberate?<br>
<br>
Signed-off-by: gofur triad &lt;<a href=3D"mailto:gofursp@gmail.com">gofursp=
@gmail.com</a>&gt;<br>
<br>
gofur<br>
<br>
On Sun, 20 Dec 2026 11:09:44 -0800, Robson Pereira &lt;<a href=3D"mailto:ro=
bsonapwork@gmail.com">robsonapwork@gmail.com</a>&gt; wrote:<blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex">Hi Gert, hi gofur,<br>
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
On Sun, Dec 20, 2026 01:06 PM, <a href=3D"mailto:gofursp@gmail.com">gofursp=
@gmail.com</a> wrote:<br>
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
@greenie.muc.de">gert@greenie.muc.de</a>&gt;<br>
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
<a href=3D"https://github.com/OpenVPN/openvpn/pull/1202">https://github.com=
/OpenVPN/openvpn/pull/1202</a> - only covering client_nat,<br>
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
=C2=A0=C2=A0=C2=A0=C2=A0Robert A. Heinlein, The Moon is a Harsh<br>
Mistress<br>
<br>
Gert Doering - Munich, Germany =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0ge<br>
<a href=3D"mailto:rt@greenie.muc.de">rt@greenie.muc.de</a></blockquote><br>
</blockquote></blockquote></div>

--000000000000a9ccbc0663192536--


--===============8676033621084142048==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8676033621084142048==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8676033621084142048==--

