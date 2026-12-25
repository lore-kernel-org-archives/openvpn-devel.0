Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B2C606A326
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 02:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UJEGLUJf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XOw/QdiA;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GkCxWzFo;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LGrHh0WN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:To:Message-ID:Date:
	MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5dr9A6lRnPsY4gyhUQL6EBEpREuSxCjIEFV20m/akpQ=; b=UJEGLUJfkaqXQuy5LapuVs8CHa
	8tkNl7vd9xMJ3koWiWWyVILWcY2/e01400RWVXaIWWS0A336pQ/j/8Ztr5HHJFamGse8QZGuFTzVc
	i3q5YDzj5NwK85SB/KAQlJXNSPrYpmjp3zfB7vY6+yI71Hk219XgX2SP6PcX2ZO0cY4Y=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xguyf-000000005fT-1j1Y;
	Fri, 25 Dec 2026 02:24:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <robsonapwork@gmail.com>) id 1xguye-000000005fN-0QXc
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 02:24:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:
 MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=1Iwfg4/ORfVbpt1HwOhedH0ExaYyQtPt+kZKuAJ5HZ4=; b=X
 Ow/QdiAsf5SPhlyyP2yuKLLO+6jzWYUtCDhZOJzRgFXKhiWVyDUf2vMs/i2llq/y7cQIj3KQTcmwr
 H+oY5f6uFNjtln39/k13KH3+b0d7hm46JpxIbGQQIWQJqK4O1mmmfDO0YFENPvVjphkkTSWx9XG09
 4K2gdDIJ6rmiI9Ng=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:MIME-Version:References:
 In-Reply-To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1Iwfg4/ORfVbpt1HwOhedH0ExaYyQtPt+kZKuAJ5HZ4=; b=GkCxWzFouZFdskkPw45Ja73fus
 end77B4F7QVXlKh2k9Dy/a6dJirnA5r4oDyeAHrPw+MScoxEemFREt9V+mNYXx6z61/r5O1MsVWX/
 gDFTieJkBeLS9bZAL3AKrqzkwKcIW0zTv80OorHWe/EQkPXE5a3xMK7SZbIS5LE+fF88=;
Received: from mail-ed1-f45.google.com ([209.85.208.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xguyc-000000005TA-2QHj for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 02:24:15 +0000
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6ceed510723so3552335a12.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 18:24:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798165448; cv=none;
 d=google.com; s=arc-20260327;
 b=UCDUIfbw4Mk5BupgY5uVAppaYU+hQmoB7uSDBy9Cm4RPRb+MbENFNtwEvFvp3m4jDk
 QJNZnrNYxcOndOL6lW83jY8NjsgkzAOA+wQN7H3ytVnB6MJp0yvQ4KFNj504Qiyzj6vY
 gjXNitHyhDyh8FFasnOuI+3MxZoZ3AEbz9A+untnbeqXJG68BJZYn6DNWsFtH08e6775
 c3aeD4IzVEIsBmCTfIWRos4pkV0s+CXrVy7dM/7WNqBSu2emcphaPBwal3QsVpa9hZrk
 wo1/vVSGBoNa8fYBPCnw/LkIOyzMHoB2ozRAPrR/uKRBs2ekWy4OTnjFi77LEJ0JcRl1
 KpCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=1Iwfg4/ORfVbpt1HwOhedH0ExaYyQtPt+kZKuAJ5HZ4=;
 fh=X4gWKCsZdZ4xExncWJB0odHHvfrv+kiTda4Nl9MpRZk=;
 b=QleyrnzC4dLmLDEs1AvP2vhwRh/rrK8yKbvfPC1ie3ZdsFIympNV9YtLEBp3rPolVn
 93wqjhMhAm7OYw3Khh2XjlfKzkL1GI//mgOFdAbodAf07Q6RmelzADAjGepFI/F+5ezk
 ViiiQboBVLg9HDKjx0zX/LBDX+uH1VvqYYUw02iHGmjLFuR1ljdroRzRGhYy4NlHF8o9
 4UUfrRsqgAG2PrSIOa4Ft26GQlLHa9Bh86GEyaKrdapqPC+9kpm64NPn+IALTEtXqb5d
 /l3F1Bk/CYyrJJN1sCiEdryLCxzQpHm1P9TYPEqXy7NuPYbmsq4ria//UsKTU+PyaRDv
 /kgQ==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798165448; x=1798770248; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1Iwfg4/ORfVbpt1HwOhedH0ExaYyQtPt+kZKuAJ5HZ4=;
 b=LGrHh0WNptPQh9X3KmhGWibKl9GuJLBE+bGHabHmHzu6EGwYhOdqPr5VrH0gmYvLEP
 qXO9GR3+oKNMM+OL9FwqXKIujtPBjHt37WYRXggalrb/bfMQnyrihhUbRizibQrwRydJ
 cfZpdOPqHpMUU0J73YFdaMtMf9yh3uM8y1tDLG8XH8Ohzd2VE/DDKATKtOxxbVdPB45a
 fRb7bx0+3gEd5fl76d5pRFx5ouJ26GYd1ERq4Z/AczsFRJBxRRrmkOXrA88ezxFVMKNV
 l8DXRVpi3U3fgcHGP9cMIZnXdvPsbknKXZDh4UObhIllQ+xSiuRIq/pEYTOBxoI05wjc
 d1NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798165448; x=1798770248;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1Iwfg4/ORfVbpt1HwOhedH0ExaYyQtPt+kZKuAJ5HZ4=;
 b=UAFfEDwv9qte202JaJHt0CHJOf/hAWuibQWTDGjMWYJQtWsjaOv6rUbd5DukJGaq4F
 v7LBLyAB2xALpUZip3D0rotE2yI3Iw5Bsk8giAtaicFhtDpaedRxSznUMEYSNByJTJim
 aGvdu8w+x0fdDGAC41i+s3W0NEOF7Kxhk6B+t+TNtLq2O50ipu7WC3CtArrNiZqP2Jkh
 5kIlCzG1rtGOW7A7rXDiD0YnuiWaMG5X+y7aYdDuBxcLDy9ASnKe+KhxPQomYp3euLzn
 DAmcKpDojloKxZu8PY+p26kkspUBbFiGzS+kvsUSnhQPy3OMcKPgTNQ1+jRqBc8s7WW6
 XrvQ==
X-Gm-Message-State: AB4q+uEEZS0j7yF1H6bcHgIVqBXbYMLwDPs1JGBdaLDulTdrnFA58kPy
 4jwCLvLldefunyVjPyKiOOrPQBh05DMc0KLVK7+Qag42YkdMSqBzg7Oq5M1Z+ARO4rZU4XLXuTV
 4vinbvToL1aZh1auNqPliLIK8kcnXmzfQZQ==
X-Gm-Gg: AZFdTZe6yRCsLpCZXdeRyBjHbula60LSKmGFQtO0F7QxitqWOAZLA6KTlsAoYm94Tla
 vYi8sbzYSKWWOVGNWencUlBQGd3bMFqBcBjn8Pp6wdolE/OrbMcrzK6HwhE0zXYcXNeWO1RmQRH
 btqzxRye82ydJDFrbrm1mRc1jwGP1/6w3cX+brASf51eufW9tPe5TUdfx5z+INK5IgUeqsByXlU
 zDFkEFPvRB9ImCit9deWQ1sbDR7lUe3yPXsrlfg8E7GSiub1nmXQZWB/YDUp9o4RGGWlxdbcBII
 QFkFGGLzyukTI+anvad6Rpdm6AqwynWAXwOlqg+4ZyHxz620W5ZjWYW5aHQM2dSZaQycnzg3J6P
 Jq3/F8zt5H5j+lMgE5lEiJ8SHOSJb7pwbR/zQrZWSuVpRkJl0tQvUCuxko3jQLmo60r9kLYkKTN
 8HStVo
X-Received: by 2002:a05:6402:510e:b0:6c3:ad9d:f3d1 with SMTP id
 4fb4d7f45d1cf-6d2fef25f75mr5899691a12.15.1798165447770; Thu, 24 Dec 2026
 18:24:07 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 18:24:07 -0800
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 02:24:06 +0000
From: Robson Pereira <robsonapwork@gmail.com>
In-Reply-To: <CAKcchat-GOCROKFHMiqYd=MKJDxpkaMR13H4wpkb7yLP=cfy0Q@mail.gmail.com>
References: <CAKcchat-GOCROKFHMiqYd=MKJDxpkaMR13H4wpkb7yLP=cfy0Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 18:24:07 -0800
X-Gm-Features: Aa3M54oy9QZ_0P1mBKOfUMX9ssgNfqKA_WZreeadZ68cc9nKudKweeXdx56Ka7I
Message-ID: <CAKcchavO-+cMn4XbDys-gSF-8TNo-r6f8hrN1wCKmirvZYmC5g@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xguyc-000000005TA-2QHj
Subject: Re: [Openvpn-devel] [PATCH] Add optional Landlock filesystem
 sandbox (--sandbox landlock)
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: gert@greenie.muc.de
Content-Type: multipart/mixed; boundary="===============1650879543332766359=="
X-Spam-Status: No, score=1.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1650879543332766359==
Content-Type: multipart/alternative; boundary="000000000000c306e006636c0424"

--000000000000c306e006636c0424
Content-Type: text/plain; charset="UTF-8"

Hi Gert, hi Frank,

A correction to my mail of Dec 2 with the first version of this patch. I
wrote that I had reviewed every line and was responsible for it. That
isn't right. Claude, an AI assistant, wrote the code and ran the tests.
I approved sending it, but I'm not a C developer and I haven't reviewed
the code myself. The same goes for my other patches on this list.

If that changes whether you want them, tell me and I'll withdraw them.

Robson

On Wed, Dec 02, 2026 02:16 PM, Robson Pereira <robsonapwork@gmail.com>
wrote:

> Hi Gert, hi all,
>
> This follows up on the "[RFC] Optional Landlock filesystem sandbox after
> privilege drop (Linux)" thread. Following Gert's feedback, the option is
> named "--sandbox landlock" rather than --landlock, the change is a single
> patch, the man page and Changes.md are updated, and the structure follows
> OpenSSH (one sandbox interface with per-platform backends, privileged work
> kept outside the sandbox, and a hard failure if the sandbox can't be
> applied).
>
> The patch is attached as git format-patch output (applies with git am on
> current master), so that the mail client can't mangle whitespace. I'm
> happy to resend it with git send-email or push it to Gerrit if you
> prefer.
>
> For the three open questions in the RFC:
> 1. Scripts and plugins: refused for now, with a clear error.
> 2. Kernels without Landlock: fatal error.
> 3. SIGHUP: supported. The config file stays readable, and edits saved
> by rename (editors, sed -i) are handled.
>
> Two things came up during testing that changed the design compared to
> the RFC:
> - In 2.7+ the default dns-updown command is executed directly when
> running as root. Inside the sandbox it could not run, so DNS settings
> would not be reverted on disconnect. With --sandbox, the existing
> privileged dns-updown runner is now always used, and it is forked
> before privileges are dropped.
> - Landlock rules are bound to inodes. A renewed CRL installed via
> mv makes OpenVPN see the change, fail to reopen the file and then
> reject every client. Read access is therefore granted to the directory
> that holds each file (never / or /etc itself). The man page explains
> this and recommends a dedicated directory.
>
> Testing (Linux 6.18, Landlock ABI 7):
> - "make check" passes, including the new test_sandbox. CMake builds
> pass with and without <linux/landlock.h>, and a build without it
> rejects the option.
> - The Landlock part of test_sandbox fails as expected when
> landlock_restrict_self() is stubbed out.
> - End-to-end test with a server, and a client in a separate network
> namespace, both run with --sandbox landlock, the client with --user
> nobody: tunnel traffic, status and ifconfig-pool-persist updates,
> a revoked client rejected via the CRL, client SIGUSR1, the CRL
> replaced via mv while valid clients keep connecting, a config edited
> with sed -i followed by SIGHUP, dns-updown up and down through the
> runner (exit status 0), and a SIGHUP that points --ca at a file
> outside the allowed paths, which fails with "Permission denied" from
> the kernel. All 25 checks pass; I can send the script if useful.
>
> Possible follow-ups, if this one is accepted: Landlock network rules
> (ABI 4) to limit TCP bind/connect, Landlock scoping (ABI 6), and
> script support.
>
> Disclosure, as in the RFC: this was written with substantial help from
> an AI coding assistant (Claude). I have reviewed every line and am
> responsible for it, and I'm happy to answer questions on any part.
>
> Thanks,
> Robson
>
> 15 files changed, 1356 insertions(+)
>
> On Wed, Dec 02, 2026 02:11 AM, Gert Doering <gert@greenie.muc.de> wrote:
>
>> Hi,
>>
>> On Tue, Dec 01, 2026 at 07:40:20PM -0500, Robson Pereira wrote:
>> > Before writing any code I'd like to ask whether an optional, Linux-only
>> > sandbox based on Landlock would be welcome, and if so, how you'd want it
>> > scoped.
>>
>> I think the suggested approach is reasonable, and would like to see
>> it happen.  I'd go along with most of your suggestions for the first
>> round :-)
>>
>> A few notes
>>
>>  - have a look at OpenSSH, how they do their sandboxing across various
>>    OSes, and if we can learn about it
>>
>>  - please do not make the option "--landlock", but more something
>>    extensible for when we add, say, macOS sandboxing - so maybe
>>    "--sandbox landlock"?  Not sure this is the best way, but creating
>>    very platform specific options is generally making later extensibility
>>    more painful.
>>
>>  - use of AI is fine, but you(!) own the code, and take responsibility,
>>    so please be sure you fully understand what you submit.
>>
>>  - patch granularity - please don't go for a many-patches set, because
>>    "more patches = more work for me".  I think this can be done with just
>>    one larger patch - you need configure & unit test to test the actual
>>    code, so the only thing that could be reasonably split off is
>>    "options.c for the generic parts", and those are just a few lines
>>    which doesn't make much sense.
>>
>>  - documentation, of course ;-)
>>
>> gert
>>
>> --
>> "If was one thing all people took for granted, was conviction that if you
>>  feed honest figures into a computer, honest figures come out. Never
>> doubted
>>  it myself till I met a computer with a sense of humor."
>>                              Robert A. Heinlein, The Moon is a Harsh
>> Mistress
>>
>> Gert Doering - Munich, Germany
>> gert@greenie.muc.de
>>
>

--000000000000c306e006636c0424
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Gert, hi Frank,<br><br>A correction to my =
mail of Dec 2 with the first version of this patch. I<br>wrote that I had r=
eviewed every line and was responsible for it. That<br>isn&#39;t right. Cla=
ude, an AI assistant, wrote the code and ran the tests.<br>I approved sendi=
ng it, but I&#39;m not a C developer and I haven&#39;t reviewed<br>the code=
 myself. The same goes for my other patches on this list.<br><br>If that ch=
anges whether you want them, tell me and I&#39;ll withdraw them.<br><br>Rob=
son</div></body></html><br><div class=3D"gmail_extra"><div>On Wed, Dec 02, =
2026 02:16 PM, Robson Pereira &lt;<a href=3D"mailto:robsonapwork@gmail.com"=
>robsonapwork@gmail.com</a>&gt; wrote:<br><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><d=
iv><div dir=3D"auto">Hi Gert, hi all,<br><br>This follows up on the &quot;[=
RFC] Optional Landlock filesystem sandbox after<br>privilege drop (Linux)&q=
uot; thread. Following Gert&#39;s feedback, the option is<br>named &quot;--=
sandbox landlock&quot; rather than --landlock, the change is a single<br>pa=
tch, the man page and Changes.md are updated, and the structure follows<br>=
OpenSSH (one sandbox interface with per-platform backends, privileged work<=
br>kept outside the sandbox, and a hard failure if the sandbox can&#39;t be=
<br>applied).<br><br>The patch is attached as git format-patch output (appl=
ies with git am on<br>current master), so that the mail client can&#39;t ma=
ngle whitespace. I&#39;m<br>happy to resend it with git send-email or push =
it to Gerrit if you<br>prefer.<br><br>For the three open questions in the R=
FC:<br> 1. Scripts and plugins: refused for now, with a clear error.<br> 2.=
 Kernels without Landlock: fatal error.<br> 3. SIGHUP: supported. The confi=
g file stays readable, and edits saved<br>    by rename (editors, sed -i) a=
re handled.<br><br>Two things came up during testing that changed the desig=
n compared to<br>the RFC:<br> - In 2.7+ the default dns-updown command is e=
xecuted directly when<br>   running as root. Inside the sandbox it could no=
t run, so DNS settings<br>   would not be reverted on disconnect. With --sa=
ndbox, the existing<br>   privileged dns-updown runner is now always used, =
and it is forked<br>   before privileges are dropped.<br> - Landlock rules =
are bound to inodes. A renewed CRL installed via<br>   mv makes OpenVPN see=
 the change, fail to reopen the file and then<br>   reject every client. Re=
ad access is therefore granted to the directory<br>   that holds each file =
(never / or /etc itself). The man page explains<br>   this and recommends a=
 dedicated directory.<br><br>Testing (Linux 6.18, Landlock ABI 7):<br> - &q=
uot;make check&quot; passes, including the new test_sandbox. CMake builds<b=
r>   pass with and without &lt;linux/landlock.h&gt;, and a build without it=
<br>   rejects the option.<br> - The Landlock part of test_sandbox fails as=
 expected when<br>   landlock_restrict_self() is stubbed out.<br> - End-to-=
end test with a server, and a client in a separate network<br>   namespace,=
 both run with --sandbox landlock, the client with --user<br>   nobody: tun=
nel traffic, status and ifconfig-pool-persist updates,<br>   a revoked clie=
nt rejected via the CRL, client SIGUSR1, the CRL<br>   replaced via mv whil=
e valid clients keep connecting, a config edited<br>   with sed -i followed=
 by SIGHUP, dns-updown up and down through the<br>   runner (exit status 0)=
, and a SIGHUP that points --ca at a file<br>   outside the allowed paths, =
which fails with &quot;Permission denied&quot; from<br>   the kernel. All 2=
5 checks pass; I can send the script if useful.<br><br>Possible follow-ups,=
 if this one is accepted: Landlock network rules<br>(ABI 4) to limit TCP bi=
nd/connect, Landlock scoping (ABI 6), and<br>script support.<br><br>Disclos=
ure, as in the RFC: this was written with substantial help from<br>an AI co=
ding assistant (Claude). I have reviewed every line and am<br>responsible f=
or it, and I&#39;m happy to answer questions on any part.<br><br>Thanks,<br=
>Robson<br><br> 15 files changed, 1356 insertions(+)<br></div></div><br><di=
v class=3D"gmail_extra"><div>On Wed, Dec 02, 2026 02:11 AM, Gert Doering &l=
t;<a href=3D"mailto:gert@greenie.muc.de" target=3D"_blank">gert@greenie.muc=
.de</a>&gt; wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<br>
On Tue, Dec 01, 2026 at 07:40:20PM -0500, Robson Pereira wrote:<br>
&gt; Before writing any code I&#39;d like to ask whether an optional, Linux=
-only<br>
&gt; sandbox based on Landlock would be welcome, and if so, how you&#39;d w=
ant it<br>
&gt; scoped.<br>
<br>
I think the suggested approach is reasonable, and would like to see<br>
it happen.=C2=A0 I&#39;d go along with most of your suggestions for the fir=
st<br>
round :-)<br>
<br>
A few notes<br>
<br>
=C2=A0- have a look at OpenSSH, how they do their sandboxing across various=
<br>
=C2=A0 =C2=A0OSes, and if we can learn about it<br>
<br>
=C2=A0- please do not make the option &quot;--landlock&quot;, but more some=
thing <br>
=C2=A0 =C2=A0extensible for when we add, say, macOS sandboxing - so maybe <=
br>
=C2=A0 =C2=A0&quot;--sandbox landlock&quot;?=C2=A0 Not sure this is the bes=
t way, but creating<br>
=C2=A0 =C2=A0very platform specific options is generally making later exten=
sibility<br>
=C2=A0 =C2=A0more painful.<br>
<br>
=C2=A0- use of AI is fine, but you(!) own the code, and take responsibility=
,<br>
=C2=A0 =C2=A0so please be sure you fully understand what you submit.<br>
<br>
=C2=A0- patch granularity - please don&#39;t go for a many-patches set, bec=
ause<br>
=C2=A0 =C2=A0&quot;more patches =3D more work for me&quot;.=C2=A0 I think t=
his can be done with just<br>
=C2=A0 =C2=A0one larger patch - you need configure &amp; unit test to test =
the actual<br>
=C2=A0 =C2=A0code, so the only thing that could be reasonably split off is<=
br>
=C2=A0 =C2=A0&quot;options.c for the generic parts&quot;, and those are jus=
t a few lines<br>
=C2=A0 =C2=A0which doesn&#39;t make much sense.<br>
<br>
=C2=A0- documentation, of course ;-)<br>
<br>
gert<br>
<br>
-- <br>
&quot;If was one thing all people took for granted, was conviction that if =
you <br>
=C2=A0feed honest figures into a computer, honest figures come out. Never d=
oubted <br>
=C2=A0it myself till I met a computer with a sense of humor.&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Robert A. Heinlein, The Moon is a Harsh Mist=
ress<br>
<br>
Gert Doering - Munich, Germany=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0<a href=3D"mailt=
o:gert@greenie.muc.de" target=3D"_blank">gert@greenie.muc.de</a><br>
</blockquote></div></div></blockquote></div></div>

--000000000000c306e006636c0424--


--===============1650879543332766359==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1650879543332766359==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1650879543332766359==--

