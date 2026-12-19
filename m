Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F70606A686
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 16:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=E3cBPNQE;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RSnS19p9;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BNwf05tN;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgEnyyvJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:To:Message-ID:Date:
	MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A3+9NU52c9nM3ERcUsr/oU4UBwm+q66WsUQUX4zJqzc=; b=E3cBPNQEDXt810knPe1XThBZF0
	wUEKEgwsYTQch9+3DjiROQZVgxBavUYQrd5x3doGyvizB2ZWhvJQirzXbmk4XDkndnvABX2B1bECg
	7t0aS61pymW1Yfr39CwqEvtHy8NIa0XlBKpe/iYkzOcjhzTcEALtsJAtDdeCtA7E4H5E=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xex2z-0000000057L-3hiK;
	Sat, 19 Dec 2026 16:12:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <robsonapwork@gmail.com>) id 1xex2y-0000000057D-0oyX
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 16:12:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:
 MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=VA6M4kS9Yor01S0lDuEUpn03rri7u8/DGRuJeT3lI78=; b=R
 SnS19p9Lj78Sjs12L3xD0wGnr9cKR0ZwAhwBGDrdEp+/aDFtZnv4Tiq2A5b6KQhp+33iWp+KtNXOP
 GAq8i4AYevdeLv/3213xTLewgrxdI4d4tHU+BbX6RcxT3kdrjc4K4TAn/eWDU3ZeDvFYYBmj+BT+d
 3EhN5qWXgqMTB5cY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:MIME-Version:References:
 In-Reply-To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VA6M4kS9Yor01S0lDuEUpn03rri7u8/DGRuJeT3lI78=; b=BNwf05tNP2DbKNykGk3xXxaHti
 76g/+AgJTfbLgO+34OLfvHStUsnp8c35bzaev42qQfMqlz+atoKn6gD7yB/AwXT6xlGln6Eeeyypu
 pkicZJMPQaqTm93ienJI9Kp+TZdXOxOpSMZBvSP0sXNfd9ctsst+++nvPogklf2zohUs=;
Received: from mail-ej1-f41.google.com ([209.85.218.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xex2x-000000001Bp-0Nmu for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 16:12:36 +0000
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c566cf8359cso452919166b.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 08:12:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797696748; cv=none;
 d=google.com; s=arc-20260327;
 b=dJH+27AFupn//m993qAV52qrU+RIqWoSou01wRDUDqi5o3htj+F9IkOb1YSf8ws+hB
 MCm1SBgEusFdZb8HZEiMUgzI3BqeSI1++5UcRVJChtfrmgxnlGit/9NEriUXIi35G1bN
 0IHsKynP4AgKj0mF9BdXI2q+8s2kzzmqcCivS2jp7C25t4R6kgbkgVCJie+UENdndxTV
 WPa71x7nvQbq43ztPGbU2oLME49cd430f9KmQ2QXhzlHENmhghZeNui6+1y7YNKCepdQ
 CDXBJ/a9Fq4JuAuidTCSffKjL58sGSq2ePGcz5Z7QpNvZBgFeo1tYV76s9MGzv+qwTwB
 yosQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=VA6M4kS9Yor01S0lDuEUpn03rri7u8/DGRuJeT3lI78=;
 fh=X4gWKCsZdZ4xExncWJB0odHHvfrv+kiTda4Nl9MpRZk=;
 b=hdvPtagxO1CrTLxLbTB7UfheyqWRTGlPRaN+O6oImLUeRiAz9AQfIGfmXuXB3bBVsQ
 6hF6/mnInGWMA5PCM7jAjScMPz40ADTJqaoIsKZnDgsZA4I7EnU3OctX7ZRFcgTCdvM2
 6VS53StVuyXYdfZscMdsluxa9CPZbem1MWU3Br/XVJ/mmCvYa9H3wms4zkDDmQGDNX3K
 y5wxNf8XeVLjBpefR4ycYuzsR9iTufS4OySNxLfH1rZPlIjsbkloI74zPJmChSQRRDYq
 6rKgwcknkFzH7vVVa9OtFYq5Hxl+LGfvjTISlfZIJc4OGgZgD6GsO+zQBexzSyCEx08Q
 r7rg==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797696748; x=1798301548; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=VA6M4kS9Yor01S0lDuEUpn03rri7u8/DGRuJeT3lI78=;
 b=fgEnyyvJdrgE4bMvRWl0cxdXbwq5uYw4SkHh5zhJJ9BgLh4C8SATyJJFNuWu4P6tXu
 zq/Zj9eytp1ntXJFsVOuIsk3lePcQCjMKOGSGdmauFIMJNoa24q0h8el3wH6isY5wa2B
 ox7j3dEfYYw8k6ZHTuJw2coTCTlxWwjkkEYNIVRlOljNrUnPdNmynWj/dM0oJHOxEgMf
 HfSywa4Vd1+K6LeguR2zQuqj0JSgZRZhNNiFv2PT4eTj5/WGM0FXCdq/DX/ywhnsLQpW
 VZzDVfv1DffTHba3LnT2FiNWq/t24Fc6OBuI2aFHyuvrgLT0lfNc1YlRS0ztZhoFt+6S
 RshA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797696748; x=1798301548;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VA6M4kS9Yor01S0lDuEUpn03rri7u8/DGRuJeT3lI78=;
 b=2pZE0thAOMWnYH0y/EBTLsa2W+jHSGEhgEOBw7hVxCl/8RU27A1auEHeFU4F4uGf0Q
 9H9kl/uZb3f4fydzfRdQxe17I4ekMgQaASN+ehgCLyP/w0cKcca1axHkogrxE6h47NVW
 woqQN7LWxM6QXiWZ2r3hKY7bDiYOgRZ8kzXBu8XPDDfDkt11YauPLpDtPxxnR1jO10wI
 8jtIp6Yjm1Gckey2hJtETCi14YSNgfMs6PAsF3+/DzGxDe9z6BkaiYcHxSnqlpH+owqB
 dwVHnGK9nd7709uZcrTbi1I5FNvfxlArgzOHR0wolErVWphiHNGYJglc7TK9VsxN03VK
 PUqQ==
X-Gm-Message-State: AB4q+uEp32hYv5bKqJJdka7IUTXp0GPt62uS0w3hofS7wRkqZ0Qy1Awh
 tcROFxdJ3WmRk4qHHhOF4eo1CK63jKpYfHCnYIWB4eeQIyN1zkJ4JoftS0uhjq/JzQr0rqziePD
 6nYuSqp7gsGwrdZJZ4EFy6GoZ9Zw1etvhCg==
X-Gm-Gg: AZFdTZfRSzWCa5kQzOPQ2whL+SjgPR7EmfKJKos4RMtmrRYFiL3cvCzbDTqW2eZIkS+
 P3EbUu0+6NNI0a9OgOGnl81r6Z/6AyPkudQQb/2fT+tE2vNX1Ch1kV15p9V6FHUMCJt3NutVn1+
 vVw3jPGH3/GxDyPDlcDBV4pMxLax8VFxVvEZtojTj8HwLu89r6M7FQ2KH9cQff8XMBz0G8gi+23
 tB7mxTiHd5N/F5Hn4l3Jdrmg0a9earSp7/9EQDbOIPN7PFdbo9SYpCxXY5oWOtiWxd/gcNuXk2f
 0jBDetqc7/zQV5RP1bO+HlbLM4PQbxtsYL8DONGh1jdlJLBPayX6Q2h/5iucnutk96G1RMAr/Fo
 7Ol+jGUJOwsb6h8Tf1sgEctJuIvDMt2CMEj6PPBnWgTVbE3n41tKXcjfCqg80IBVWmzlQkSz90r
 JeXnNmCFI9Xg==
X-Received: by 2002:a17:906:c112:b0:c51:24ea:2bd with SMTP id
 a640c23a62f3a-c599c7695afmr101540566b.39.1797696748029; Sat, 19 Dec 2026
 08:12:28 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 08:12:27 -0800
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 10:12:27 -0600
From: Robson Pereira <robsonapwork@gmail.com>
In-Reply-To: <CAKcchat-GOCROKFHMiqYd=MKJDxpkaMR13H4wpkb7yLP=cfy0Q@mail.gmail.com>
References: <CAKcchat-GOCROKFHMiqYd=MKJDxpkaMR13H4wpkb7yLP=cfy0Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 08:12:27 -0800
X-Gm-Features: Aa3M54rZQlPzyS_4XHVG0lWTnNT8SiXnUyBV9CfKqQpLM2hf0G__lt8F3Sbjg30
Message-ID: <CAKcchauiHTgyWDSLZvr=aaFE4k3eENEXeSE1+EnUdNxGqOoSTQ@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xex2x-000000001Bp-0Nmu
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
Content-Type: multipart/mixed; boundary="===============7613685030340057238=="
X-Spam-Status: No, score=1.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7613685030340057238==
Content-Type: multipart/alternative; boundary="000000000000148c3f0662fee461"

--000000000000148c3f0662fee461
Content-Type: text/plain; charset="UTF-8"

Hi Gert, Frank,

A gentle ping on this one. It still applies cleanly to current master
(1564f92). Frank, if it helps, could you put it into Gerrit like the
crl-verify and dhcp-option patches, so it gets the CI builds? I'll
follow the review there.

I know it's a much bigger patch than those two, so no rush. If you'd
rather I split it differently or send a rebased v2, just say.

Thanks,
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

--000000000000148c3f0662fee461
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Gert, Frank,<br><br>A gentle ping on this =
one. It still applies cleanly to current master<br>(1564f92). Frank, if it =
helps, could you put it into Gerrit like the<br>crl-verify and dhcp-option =
patches, so it gets the CI builds? I&#39;ll<br>follow the review there.<br>=
<br>I know it&#39;s a much bigger patch than those two, so no rush. If you&=
#39;d<br>rather I split it differently or send a rebased v2, just say.<br><=
br>Thanks,<br>Robson</div></body></html><br><div class=3D"gmail_extra"><div=
>On Wed, Dec 02, 2026 02:16 PM, Robson Pereira &lt;<a href=3D"mailto:robson=
apwork@gmail.com">robsonapwork@gmail.com</a>&gt; wrote:<br><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex"><div><div dir=3D"auto">Hi Gert, hi all,<br><br>This follows =
up on the &quot;[RFC] Optional Landlock filesystem sandbox after<br>privile=
ge drop (Linux)&quot; thread. Following Gert&#39;s feedback, the option is<=
br>named &quot;--sandbox landlock&quot; rather than --landlock, the change =
is a single<br>patch, the man page and Changes.md are updated, and the stru=
cture follows<br>OpenSSH (one sandbox interface with per-platform backends,=
 privileged work<br>kept outside the sandbox, and a hard failure if the san=
dbox can&#39;t be<br>applied).<br><br>The patch is attached as git format-p=
atch output (applies with git am on<br>current master), so that the mail cl=
ient can&#39;t mangle whitespace. I&#39;m<br>happy to resend it with git se=
nd-email or push it to Gerrit if you<br>prefer.<br><br>For the three open q=
uestions in the RFC:<br> 1. Scripts and plugins: refused for now, with a cl=
ear error.<br> 2. Kernels without Landlock: fatal error.<br> 3. SIGHUP: sup=
ported. The config file stays readable, and edits saved<br>    by rename (e=
ditors, sed -i) are handled.<br><br>Two things came up during testing that =
changed the design compared to<br>the RFC:<br> - In 2.7+ the default dns-up=
down command is executed directly when<br>   running as root. Inside the sa=
ndbox it could not run, so DNS settings<br>   would not be reverted on disc=
onnect. With --sandbox, the existing<br>   privileged dns-updown runner is =
now always used, and it is forked<br>   before privileges are dropped.<br> =
- Landlock rules are bound to inodes. A renewed CRL installed via<br>   mv =
makes OpenVPN see the change, fail to reopen the file and then<br>   reject=
 every client. Read access is therefore granted to the directory<br>   that=
 holds each file (never / or /etc itself). The man page explains<br>   this=
 and recommends a dedicated directory.<br><br>Testing (Linux 6.18, Landlock=
 ABI 7):<br> - &quot;make check&quot; passes, including the new test_sandbo=
x. CMake builds<br>   pass with and without &lt;linux/landlock.h&gt;, and a=
 build without it<br>   rejects the option.<br> - The Landlock part of test=
_sandbox fails as expected when<br>   landlock_restrict_self() is stubbed o=
ut.<br> - End-to-end test with a server, and a client in a separate network=
<br>   namespace, both run with --sandbox landlock, the client with --user<=
br>   nobody: tunnel traffic, status and ifconfig-pool-persist updates,<br>=
   a revoked client rejected via the CRL, client SIGUSR1, the CRL<br>   rep=
laced via mv while valid clients keep connecting, a config edited<br>   wit=
h sed -i followed by SIGHUP, dns-updown up and down through the<br>   runne=
r (exit status 0), and a SIGHUP that points --ca at a file<br>   outside th=
e allowed paths, which fails with &quot;Permission denied&quot; from<br>   =
the kernel. All 25 checks pass; I can send the script if useful.<br><br>Pos=
sible follow-ups, if this one is accepted: Landlock network rules<br>(ABI 4=
) to limit TCP bind/connect, Landlock scoping (ABI 6), and<br>script suppor=
t.<br><br>Disclosure, as in the RFC: this was written with substantial help=
 from<br>an AI coding assistant (Claude). I have reviewed every line and am=
<br>responsible for it, and I&#39;m happy to answer questions on any part.<=
br><br>Thanks,<br>Robson<br><br> 15 files changed, 1356 insertions(+)<br></=
div></div><br><div class=3D"gmail_extra"><div>On Wed, Dec 02, 2026 02:11 AM=
, Gert Doering &lt;<a href=3D"mailto:gert@greenie.muc.de" target=3D"_blank"=
>gert@greenie.muc.de</a>&gt; wrote:<br><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<b=
r>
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

--000000000000148c3f0662fee461--


--===============7613685030340057238==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7613685030340057238==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7613685030340057238==--

