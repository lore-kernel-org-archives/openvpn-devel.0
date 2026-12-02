Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7C6606A322
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iWnzV5dj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TaT8dJb+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NtdR53S3;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOIvjk98
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Content-Type:To:Message-ID:Date
	:MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gk4t1OK5VI4AhkUX1ph9jxUq5yAiJbDueX5/RUj0Gx4=; b=iWnzV5djqNwcbenNSueJ+x3xKe
	LXZ3UnasN6Bwvuywm6MLpCdoQfukq+T966YIKex7eQ11KMrHMIx2Q/OgpjlJjFaceE+q0WQN2S1oA
	IcvaDs4tnEnT/Dad2YzamuuZQp+f/M19SF1Oq/S8bnwesnL5eRqgBkiKQcD0D9UwCRJY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYpp0-000000004Jw-1nqM;
	Wed, 02 Dec 2026 19:16:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <robsonapwork@gmail.com>) id 1xYpoy-000000004Ji-2S1H
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 19:16:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:
 MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=WQhdsKl/HNueh0RQX89AykzoVg4MIfG+wug4U6uSiUM=; b=T
 aT8dJb+OQZHS+0LYotveMLpnhdqrzm3s0d71XWJKHMVJDhUZuFM4gzWdSrOFnnl+yxthXGZ6ie/fG
 UuX0ToA52LpxTWv3r+OgN9+5+WhzxoORs+iLwIztnxC7fxEifHdntv8B/vQ73RJR6T7iPpK/5zUMP
 elJCZ50UuGI77U9U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:MIME-Version:References:
 In-Reply-To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WQhdsKl/HNueh0RQX89AykzoVg4MIfG+wug4U6uSiUM=; b=NtdR53S34X8828cXLQg/827+Re
 IqXhsqFyhs//OQzG18isdwjfxj5MpfJU5LWAx41ejY2ubwIV9MemO6CZyQUFzZMXisU2CnRSISMLG
 sOneYS+Sf21gVhmXKEV1xQs8aOv029mGU6NfpXi6rPc4PgVtqthFx72qSAqQogg01SXk=;
Received: from mail-ed1-f44.google.com ([209.85.208.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYpov-000000002wH-0Dvm for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 19:16:52 +0000
Received: by mail-ed1-f44.google.com with SMTP id
 4fb4d7f45d1cf-6b8c60e0d39so17020089a12.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 11:16:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796239002; cv=none;
 d=google.com; s=arc-20260327;
 b=P9quuEjW4/f9p6pIIABitI19XlhYwN9Ic2k93UGXrRYXODqyGZCQ1SSch5AHZvX/fc
 eIhBUnkFvMDv7+1y6rHxn91ObZHqX6288O1m8k1tHlPGxUm46E2IdcDT3m9QAB0Kdh/R
 b3zaGd9Oi6Vh0Msx9UGHgtNYh2vgRhtmk0OX9Ew/G5C1sRHSHXkTOJOpy4YXPUFd2LKS
 5sJVH7A4pGY+6TnSIfEdhdBL3KTXARymybw0Aq9ShpR1f/+4/YaJSpx/N9u7sE3Nqy23
 YEQSd7zyWc76t9Z6ChJAcUrvnZn5oN3S/YDsM/K/lGJvHSOVw7yCHBG5lSf757UIN9fo
 BiZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=WQhdsKl/HNueh0RQX89AykzoVg4MIfG+wug4U6uSiUM=;
 fh=5NSwYLugIWU7Quf+NaX0HMPP6o6DltpPSAjwKF2Gj74=;
 b=Z6cg1UutFheydCyQ9sEhUtXpjGLKa+wJPjPVSqyjFaAlaTpSu8zj3dWF5GYg9cICUC
 EYbjp1srN6kfv7PBpHVPDo5Dm9tKo0wndv8OMaai6HbbOQi8FZAoE4e2QjlRKhe/oVyk
 SsC0GHu30CLODP+o9ljhVDfR3NFyK24Cq49zxlRQTnxmhDMwADtgRui1rBDfXkIG7J5x
 03NAm0+h5j+SeS5Ztq1Cd2ieCXQN5TUmUcVHsXjuJSsbvbyiB/SZjKHFKoreO4J1ZjaH
 Hb0FS2SvnLKvsX5sdQgOwm8MdbY92Pzw/JmwVUXP4Fx2buGrGUazW4ILex1pg0+KmQL5
 fXqQ==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796239002; x=1796843802; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WQhdsKl/HNueh0RQX89AykzoVg4MIfG+wug4U6uSiUM=;
 b=uOIvjk98VSOBFWWeXBWehjWdcGSWCr97xSKoQeuWNaVLMFO5NNo7WrlBdnA9t71uPk
 Qlf+fZE/Eivj7uebAi+qL8c/BnG4zzD8nIzLDzGLYti56psc0p1S/o3ewsS42BWeXu7J
 9/uoL5fhE6IxKl7Eu7ERLOy6tt1jbfJGLnr8G5S47tJqGxbFrRX040e9pnJ2trvHNGWQ
 X3TyULXCSuRYy5ChBT/qakS4ftO/SrZQlgoNf7tC4cR9vz0TJMdBVL+CUBLUwpi9Sf+g
 apugrQdEYcBguuGNJ0eu+bw7DA2THnosbyNhQKd1dYplFHmQZADpAYbBZzFojGDYFDSj
 B1Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796239002; x=1796843802;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WQhdsKl/HNueh0RQX89AykzoVg4MIfG+wug4U6uSiUM=;
 b=M8uWIyBnx+f+w87REZYgSmjSt2Fftp06twwTeL0VhqJwvknHesj50DHO5LwHYAgBxz
 M/9Hi266HqEQA+BG6ak7quzceT2Z0lULInB/bjz3oT4FPpDZ+DoJN2QGoK/7iAwOR3Vg
 wNU5XFTuBt+wRNYxtLrWFOqIBq7Q4LCkPrGZpGeKvPQaZhbVmlcYPabcxopouuMy7gfr
 c5iC5lf5imZGtfsRSV82CEj5qqJN0KibCxJi94mEa7xU+L8tjx+reKRCAKMkdzPvnxt8
 m9+zscwLQmV0BV5MblDcILyUOqZ68nHDEOjF4I+kxC+Jfqby9Y1Ob40eRLNLXZbPxERo
 o2zA==
X-Gm-Message-State: APuU4Z8ZR3fL3x/jG5cW16ScS9aGhq+JY6t4CNfpbe03vWsP3R/mjY24
 n7H6nMphmY8OQoLdzXNlPvxWTHJfAZrMnTkyUuw430ZO05aAKGr/XwKDdS9Akgpb70eYPGXeQL7
 A9hay/9FtpnYM6B1sFDA3ux1oRvXBS0FP3Q==
X-Gm-Gg: AZFdTZcPnynIgh4+qk7l2nQ20RGUSgfHHgLxuKH10gueSKKZroBVu4ZXhaM0z7nNOzq
 TmSG81o7T5++Jg+fnaUigk9DfYlNOIDWgo/6BbIHQp+rksqZjAOrK5L7RTnq2JCCXLdJqdYBPqh
 yCZ3ehxvVI+DEiOBUw7v6oQTqkkIcdZodGZllFiMCZWvQAeJmmCtUuiaUINn4sL5HNql0rf6jZR
 LQA9Zv2rngS9UMTYmAXxYdt4OeN886J0pe7j0tGy7AMWfA5q+wEGFWm9iApfOlgaB++3N7hwoW7
 jPtijw/hiv4M/XMnwIKX1RFMbGe683zdN6W1uQbTlfjZ2tr1LSMvAmBIRV/gL7Ja3Atnw5DE5Iy
 Y6ES7VV/VdrfmY5V+c04KXhudyd1DCYisySOa91PaV+T+lZgRzqrmY7d/hGutcUXOXw==
X-Received: by 2002:a05:6402:2422:b0:6bc:6bba:1e5b with SMTP id
 4fb4d7f45d1cf-6bc6bba2344mr2096712a12.17.1796239002059; Wed, 02 Dec 2026
 11:16:42 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 11:16:40 -0800
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 11:16:39 -0800
From: Robson Pereira <robsonapwork@gmail.com>
In-Reply-To: <aw_EkQ7b4jwOfIaZ@greenie.muc.de>
References: <aw_EkQ7b4jwOfIaZ@greenie.muc.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 11:16:40 -0800
X-Gm-Features: Aa3M54q1mhBOuQEtPu4H3643Tmybw1Op49dSID2Jsi-d7FLatLHz3zH4CtThizc
Message-ID: <CAKcchat-GOCROKFHMiqYd=MKJDxpkaMR13H4wpkb7yLP=cfy0Q@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
Content-Type: multipart/mixed; boundary="000000000000a69e940661ab7b77"
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYpov-000000002wH-0Dvm
Subject: [Openvpn-devel] [PATCH] Add optional Landlock filesystem sandbox
 (--sandbox landlock)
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000a69e940661ab7b77
Content-Type: multipart/alternative; boundary="000000000000a69e920661ab7b75"

--000000000000a69e920661ab7b75
Content-Type: text/plain; charset="UTF-8"

Hi Gert, hi all,

This follows up on the "[RFC] Optional Landlock filesystem sandbox after
privilege drop (Linux)" thread. Following Gert's feedback, the option is
named "--sandbox landlock" rather than --landlock, the change is a single
patch, the man page and Changes.md are updated, and the structure follows
OpenSSH (one sandbox interface with per-platform backends, privileged work
kept outside the sandbox, and a hard failure if the sandbox can't be
applied).

The patch is attached as git format-patch output (applies with git am on
current master), so that the mail client can't mangle whitespace. I'm
happy to resend it with git send-email or push it to Gerrit if you
prefer.

For the three open questions in the RFC:
1. Scripts and plugins: refused for now, with a clear error.
2. Kernels without Landlock: fatal error.
3. SIGHUP: supported. The config file stays readable, and edits saved
by rename (editors, sed -i) are handled.

Two things came up during testing that changed the design compared to
the RFC:
- In 2.7+ the default dns-updown command is executed directly when
running as root. Inside the sandbox it could not run, so DNS settings
would not be reverted on disconnect. With --sandbox, the existing
privileged dns-updown runner is now always used, and it is forked
before privileges are dropped.
- Landlock rules are bound to inodes. A renewed CRL installed via
mv makes OpenVPN see the change, fail to reopen the file and then
reject every client. Read access is therefore granted to the directory
that holds each file (never / or /etc itself). The man page explains
this and recommends a dedicated directory.

Testing (Linux 6.18, Landlock ABI 7):
- "make check" passes, including the new test_sandbox. CMake builds
pass with and without <linux/landlock.h>, and a build without it
rejects the option.
- The Landlock part of test_sandbox fails as expected when
landlock_restrict_self() is stubbed out.
- End-to-end test with a server, and a client in a separate network
namespace, both run with --sandbox landlock, the client with --user
nobody: tunnel traffic, status and ifconfig-pool-persist updates,
a revoked client rejected via the CRL, client SIGUSR1, the CRL
replaced via mv while valid clients keep connecting, a config edited
with sed -i followed by SIGHUP, dns-updown up and down through the
runner (exit status 0), and a SIGHUP that points --ca at a file
outside the allowed paths, which fails with "Permission denied" from
the kernel. All 25 checks pass; I can send the script if useful.

Possible follow-ups, if this one is accepted: Landlock network rules
(ABI 4) to limit TCP bind/connect, Landlock scoping (ABI 6), and
script support.

Disclosure, as in the RFC: this was written with substantial help from
an AI coding assistant (Claude). I have reviewed every line and am
responsible for it, and I'm happy to answer questions on any part.

Thanks,
Robson

15 files changed, 1356 insertions(+)

On Wed, Dec 02, 2026 02:11 AM, Gert Doering <gert@greenie.muc.de> wrote:

> Hi,
>
> On Tue, Dec 01, 2026 at 07:40:20PM -0500, Robson Pereira wrote:
> > Before writing any code I'd like to ask whether an optional, Linux-only
> > sandbox based on Landlock would be welcome, and if so, how you'd want it
> > scoped.
>
> I think the suggested approach is reasonable, and would like to see
> it happen.  I'd go along with most of your suggestions for the first
> round :-)
>
> A few notes
>
>  - have a look at OpenSSH, how they do their sandboxing across various
>    OSes, and if we can learn about it
>
>  - please do not make the option "--landlock", but more something
>    extensible for when we add, say, macOS sandboxing - so maybe
>    "--sandbox landlock"?  Not sure this is the best way, but creating
>    very platform specific options is generally making later extensibility
>    more painful.
>
>  - use of AI is fine, but you(!) own the code, and take responsibility,
>    so please be sure you fully understand what you submit.
>
>  - patch granularity - please don't go for a many-patches set, because
>    "more patches = more work for me".  I think this can be done with just
>    one larger patch - you need configure & unit test to test the actual
>    code, so the only thing that could be reasonably split off is
>    "options.c for the generic parts", and those are just a few lines
>    which doesn't make much sense.
>
>  - documentation, of course ;-)
>
> gert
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
>

--000000000000a69e920661ab7b75
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Gert, hi all,<br><br>This follows up on th=
e &quot;[RFC] Optional Landlock filesystem sandbox after<br>privilege drop =
(Linux)&quot; thread. Following Gert&#39;s feedback, the option is<br>named=
 &quot;--sandbox landlock&quot; rather than --landlock, the change is a sin=
gle<br>patch, the man page and Changes.md are updated, and the structure fo=
llows<br>OpenSSH (one sandbox interface with per-platform backends, privile=
ged work<br>kept outside the sandbox, and a hard failure if the sandbox can=
&#39;t be<br>applied).<br><br>The patch is attached as git format-patch out=
put (applies with git am on<br>current master), so that the mail client can=
&#39;t mangle whitespace. I&#39;m<br>happy to resend it with git send-email=
 or push it to Gerrit if you<br>prefer.<br><br>For the three open questions=
 in the RFC:<br> 1. Scripts and plugins: refused for now, with a clear erro=
r.<br> 2. Kernels without Landlock: fatal error.<br> 3. SIGHUP: supported. =
The config file stays readable, and edits saved<br>    by rename (editors, =
sed -i) are handled.<br><br>Two things came up during testing that changed =
the design compared to<br>the RFC:<br> - In 2.7+ the default dns-updown com=
mand is executed directly when<br>   running as root. Inside the sandbox it=
 could not run, so DNS settings<br>   would not be reverted on disconnect. =
With --sandbox, the existing<br>   privileged dns-updown runner is now alwa=
ys used, and it is forked<br>   before privileges are dropped.<br> - Landlo=
ck rules are bound to inodes. A renewed CRL installed via<br>   mv makes Op=
enVPN see the change, fail to reopen the file and then<br>   reject every c=
lient. Read access is therefore granted to the directory<br>   that holds e=
ach file (never / or /etc itself). The man page explains<br>   this and rec=
ommends a dedicated directory.<br><br>Testing (Linux 6.18, Landlock ABI 7):=
<br> - &quot;make check&quot; passes, including the new test_sandbox. CMake=
 builds<br>   pass with and without &lt;linux/landlock.h&gt;, and a build w=
ithout it<br>   rejects the option.<br> - The Landlock part of test_sandbox=
 fails as expected when<br>   landlock_restrict_self() is stubbed out.<br> =
- End-to-end test with a server, and a client in a separate network<br>   n=
amespace, both run with --sandbox landlock, the client with --user<br>   no=
body: tunnel traffic, status and ifconfig-pool-persist updates,<br>   a rev=
oked client rejected via the CRL, client SIGUSR1, the CRL<br>   replaced vi=
a mv while valid clients keep connecting, a config edited<br>   with sed -i=
 followed by SIGHUP, dns-updown up and down through the<br>   runner (exit =
status 0), and a SIGHUP that points --ca at a file<br>   outside the allowe=
d paths, which fails with &quot;Permission denied&quot; from<br>   the kern=
el. All 25 checks pass; I can send the script if useful.<br><br>Possible fo=
llow-ups, if this one is accepted: Landlock network rules<br>(ABI 4) to lim=
it TCP bind/connect, Landlock scoping (ABI 6), and<br>script support.<br><b=
r>Disclosure, as in the RFC: this was written with substantial help from<br=
>an AI coding assistant (Claude). I have reviewed every line and am<br>resp=
onsible for it, and I&#39;m happy to answer questions on any part.<br><br>T=
hanks,<br>Robson<br><br> 15 files changed, 1356 insertions(+)<br></div></bo=
dy></html><br><div class=3D"gmail_extra"><div>On Wed, Dec 02, 2026 02:11 AM=
, Gert Doering &lt;<a href=3D"mailto:gert@greenie.muc.de">gert@greenie.muc.=
de</a>&gt; wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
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
</blockquote></div></div>

--000000000000a69e920661ab7b75--
--000000000000a69e940661ab7b77
Content-Type: text/x-patch; charset="UTF-8"; name="0001-sandbox-landlock.patch"
Content-Disposition: attachment; filename="0001-sandbox-landlock.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: fc6875e5cb9dba6c_0.1

RnJvbSA0ZTI2YTNmN2E4MDZjMTNlOGZmODUyZWEzMTE2OGRmYTFmYjZjMjMzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2Jzb24gUGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWlsLmNv
bT4KRGF0ZTogV2VkLCAyIERlYyAyMDI2IDEyOjQ3OjAxIC0wNTAwClN1YmplY3Q6IFtQQVRDSF0g
QWRkIG9wdGlvbmFsIExhbmRsb2NrIGZpbGVzeXN0ZW0gc2FuZGJveCAoLS1zYW5kYm94IGxhbmRs
b2NrKQoKQWRkIGEgbmV3IG9wdGlvbiwgLS1zYW5kYm94IGxhbmRsb2NrLCB0aGF0IHVzZXMgTGFu
ZGxvY2sgKExpbnV4IDUuMTMrKQp0byByZXN0cmljdCBmaWxlc3lzdGVtIGFjY2VzcyBhZnRlciBp
bml0aWFsaXphdGlvbiB0byB0aGUgZmlsZXMgT3BlblZQTgpzdGlsbCBuZWVkcy4gSXQgaXMgYXBw
bGllZCBvbmNlIGluIGRvX3VpZF9naWRfY2hyb290KCksIGFmdGVyIC0tdXNlciwKLS1ncm91cCwg
LS1jaHJvb3QgYW5kIC0tc2V0Y29uLCBzbyBpdCBjb3ZlcnMgdGhlIHNhbWUgd2luZG93IGFzIHRo
ZQpwcml2aWxlZ2UgZHJvcCBhbmQgc3RheXMgaW4gZWZmZWN0IGFjcm9zcyBTSUdVU1IxIGFuZCBT
SUdIVVAgcmVzdGFydHMuCgpUaGUgYWxsb3dsaXN0IGlzIGRlcml2ZWQgZnJvbSB0aGUgb3B0aW9u
cyBpbiB1c2U6IHRoZSBjb25maWcgZmlsZSwgVExTCmZpbGVzLCB0aGUgQ1JMLCBjcmVkZW50aWFs
IGZpbGVzLCAtLWNsaWVudC1jb25maWctZGlyLCB0aGUgLS1zdGF0dXMgYW5kCi0taWZjb25maWct
cG9vbC1wZXJzaXN0IGZpbGVzIGFuZCAtLXRtcC1kaXIsIHBsdXMgdGhlIHN5c3RlbSBmaWxlcwpu
ZWVkZWQgZm9yIG5hbWUgcmVzb2x1dGlvbiwgdGltZSB6b25lcywgbG9hZGluZyBzaGFyZWQgbGli
cmFyaWVzIGFuZApyZW9wZW5pbmcgdGhlIHR1biBkZXZpY2UuIEV2ZXJ5dGhpbmcgZWxzZSBiZWNv
bWVzIGluYWNjZXNzaWJsZSwKaW5jbHVkaW5nIGV4ZWN1dGluZyBhbnkgcHJvZ3JhbS4gSW5saW5l
IGZpbGVzIGFyZSBub3QgaW5jbHVkZWQuCgpGaWxlcyBuYW1lZCBieSBvcHRpb25zIGFyZSBjb21t
b25seSByZXBsYWNlZCBieSByZW5hbWUgKGEgcmVuZXdlZCBDUkwsCmEgY29uZmlnIGZpbGUgc2F2
ZWQgYnkgYW4gZWRpdG9yKSwgYW5kIExhbmRsb2NrIHJ1bGVzIGFyZSBib3VuZCB0bwppbm9kZXMu
IEEgcnVsZSBmb3IgdGhlIGZpbGUgYWxvbmUgd291bGQgYnJlYWsgQ1JMIHJlbG9hZHMgYWZ0ZXIg
ZXZlcnkKcmVuZXdhbCBhbmQgU0lHSFVQIGFmdGVyIGV2ZXJ5IGNvbmZpZyBlZGl0LCBzbyByZWFk
IGFjY2VzcyBpcyBncmFudGVkCnRvIHRoZSBkaXJlY3RvcnkgaG9sZGluZyBlYWNoIHN1Y2ggZmls
ZSBpbnN0ZWFkLCBleGNlcHQgZm9yIGZpbGVzIHRoYXQKbGl2ZSBkaXJlY3RseSBpbiAvIG9yIC9l
dGMuCgpGb2xsb3dpbmcgT3BlblNTSCwgdGhlIGNvZGUgaXMgc3BsaXQgaW50byBhIHBsYXRmb3Jt
IGluZGVwZW5kZW50IHJ1bGUKbGlzdCBhbmQgYSBiYWNrZW5kIHRoYXQgYXBwbGllcyBpdCwgYW5k
IHRoZSBvcHRpb24gdGFrZXMgdGhlIGJhY2tlbmQKbmFtZSwgc28gdGhhdCBvdGhlciBtZWNoYW5p
c21zIChlLmcuIG9uIG1hY09TKSBjYW4gYmUgYWRkZWQgbGF0ZXIKd2l0aG91dCBuZXcgb3B0aW9u
cy4gQWxzbyBsaWtlIE9wZW5TU0gncyBtb25pdG9yLCB3b3JrIHRoYXQgbmVlZHMKcHJpdmlsZWdl
cyBzdGF5cyBvdXRzaWRlIHRoZSBzYW5kYm94OiB3aXRoIC0tc2FuZGJveCB0aGUgZXhpc3RpbmcK
ZG5zLXVwZG93biBydW5uZXIgaXMgYWx3YXlzIHVzZWQsIGFuZCBpdCBpcyBzdGFydGVkIGJlZm9y
ZSBwcml2aWxlZ2VzCmFyZSBkcm9wcGVkLCBzbyBETlMgc2V0dGluZ3MgY2FuIHN0aWxsIGJlIGFw
cGxpZWQgYW5kIHJldmVydGVkLgoKUmVzdHJpY3Rpb25zIGluIHRoaXMgZmlyc3Qgc3RlcDoKCiAt
IC0tc2FuZGJveCBpcyByZWZ1c2VkIHRvZ2V0aGVyIHdpdGggLS1zY3JpcHQtc2VjdXJpdHkgMiBv
ciBoaWdoZXIgYW5kCiAgIHdpdGggLS1wbHVnaW4sIGFzIHRob3NlIHdvdWxkIHJ1biBpbnNpZGUg
dGhlIHNhbmRib3ggd2l0aAogICBub19uZXdfcHJpdnMgc2V0LCB3aGljaCBicmVha3Mgc2V0dWlk
IGhlbHBlcnMgc3VjaCBhcyBzdWRvCiAtIGl0IGlzIHJlZnVzZWQgaW4gLS1lbmFibGUtaXByb3V0
ZTIgYnVpbGRzLCB3aGljaCBleGVjdXRlIGlwKDgpCiAtIGEga2VybmVsIHdpdGhvdXQgTGFuZGxv
Y2sgc3VwcG9ydCBpcyBhIGZhdGFsIGVycm9yIHJhdGhlciB0aGFuIGEKICAgd2FybmluZywgc2lu
Y2UgdGhlIHVzZXIgZXhwbGljaXRseSBhc2tlZCBmb3IgdGhlIHNhbmRib3gKCkEgbmV3IHVuaXQg
dGVzdCAodGVzdF9zYW5kYm94KSBjb3ZlcnMgb3B0aW9uIHBhcnNpbmcsIGJ1aWxkaW5nIHRoZQpy
dWxlIGxpc3QgZnJvbSBvcHRpb25zLCBhbmQgYXBwbHlpbmcgYSByZWFsIExhbmRsb2NrIHJ1bGVz
ZXQgaW4gYQpmb3JrZWQgY2hpbGQsIGNoZWNraW5nIGFsbG93ZWQgYW5kIGRlbmllZCByZWFkcywg
d3JpdGVzLCBmaWxlIGNyZWF0aW9uLApleGVjdXRpb24sIGFuZCBmaWxlcyByZXBsYWNlZCBieSBy
ZW5hbWUuIFRoZSBMYW5kbG9jayBwYXJ0IGlzIHNraXBwZWQKb24ga2VybmVscyB3aXRob3V0IExh
bmRsb2NrIHN1cHBvcnQuCgpDby1BdXRob3JlZC1CeTogQ2xhdWRlIE9wdXMgNS41IDxub3JlcGx5
QGFudGhyb3BpYy5jb20+ClNpZ25lZC1vZmYtYnk6IFJvYnNvbiBQZXJlaXJhIDxyb2Jzb25hcHdv
cmtAZ21haWwuY29tPgotLS0KClRoaXMgZm9sbG93cyB1cCBvbiB0aGUgIltSRkNdIE9wdGlvbmFs
IExhbmRsb2NrIGZpbGVzeXN0ZW0gc2FuZGJveCBhZnRlcgpwcml2aWxlZ2UgZHJvcCAoTGludXgp
IiB0aHJlYWQuIEZvbGxvd2luZyBHZXJ0J3MgZmVlZGJhY2ssIHRoZSBvcHRpb24gaXMKbmFtZWQg
Ii0tc2FuZGJveCBsYW5kbG9jayIgcmF0aGVyIHRoYW4gLS1sYW5kbG9jaywgdGhlIGNoYW5nZSBp
cyBhIHNpbmdsZQpwYXRjaCwgdGhlIG1hbiBwYWdlIGFuZCBDaGFuZ2VzLm1kIGFyZSB1cGRhdGVk
LCBhbmQgdGhlIHN0cnVjdHVyZSBmb2xsb3dzCk9wZW5TU0ggKG9uZSBzYW5kYm94IGludGVyZmFj
ZSB3aXRoIHBlci1wbGF0Zm9ybSBiYWNrZW5kcywgcHJpdmlsZWdlZCB3b3JrCmtlcHQgb3V0c2lk
ZSB0aGUgc2FuZGJveCwgYW5kIGEgaGFyZCBmYWlsdXJlIGlmIHRoZSBzYW5kYm94IGNhbid0IGJl
CmFwcGxpZWQpLgoKRm9yIHRoZSB0aHJlZSBvcGVuIHF1ZXN0aW9ucyBpbiB0aGUgUkZDOgogMS4g
U2NyaXB0cyBhbmQgcGx1Z2luczogcmVmdXNlZCBmb3Igbm93LCB3aXRoIGEgY2xlYXIgZXJyb3Iu
CiAyLiBLZXJuZWxzIHdpdGhvdXQgTGFuZGxvY2s6IGZhdGFsIGVycm9yLgogMy4gU0lHSFVQOiBz
dXBwb3J0ZWQuIFRoZSBjb25maWcgZmlsZSBzdGF5cyByZWFkYWJsZSwgYW5kIGVkaXRzIHNhdmVk
CiAgICBieSByZW5hbWUgKGVkaXRvcnMsIHNlZCAtaSkgYXJlIGhhbmRsZWQuCgpUd28gdGhpbmdz
IGNhbWUgdXAgZHVyaW5nIHRlc3RpbmcgdGhhdCBjaGFuZ2VkIHRoZSBkZXNpZ24gY29tcGFyZWQg
dG8KdGhlIFJGQzoKIC0gSW4gMi43KyB0aGUgZGVmYXVsdCBkbnMtdXBkb3duIGNvbW1hbmQgaXMg
ZXhlY3V0ZWQgZGlyZWN0bHkgd2hlbgogICBydW5uaW5nIGFzIHJvb3QuIEluc2lkZSB0aGUgc2Fu
ZGJveCBpdCBjb3VsZCBub3QgcnVuLCBzbyBETlMgc2V0dGluZ3MKICAgd291bGQgbm90IGJlIHJl
dmVydGVkIG9uIGRpc2Nvbm5lY3QuIFdpdGggLS1zYW5kYm94LCB0aGUgZXhpc3RpbmcKICAgcHJp
dmlsZWdlZCBkbnMtdXBkb3duIHJ1bm5lciBpcyBub3cgYWx3YXlzIHVzZWQsIGFuZCBpdCBpcyBm
b3JrZWQKICAgYmVmb3JlIHByaXZpbGVnZXMgYXJlIGRyb3BwZWQuCiAtIExhbmRsb2NrIHJ1bGVz
IGFyZSBib3VuZCB0byBpbm9kZXMuIEEgcmVuZXdlZCBDUkwgaW5zdGFsbGVkIHZpYQogICBtdiBt
YWtlcyBPcGVuVlBOIHNlZSB0aGUgY2hhbmdlLCBmYWlsIHRvIHJlb3BlbiB0aGUgZmlsZSBhbmQg
dGhlbgogICByZWplY3QgZXZlcnkgY2xpZW50LiBSZWFkIGFjY2VzcyBpcyB0aGVyZWZvcmUgZ3Jh
bnRlZCB0byB0aGUgZGlyZWN0b3J5CiAgIHRoYXQgaG9sZHMgZWFjaCBmaWxlIChuZXZlciAvIG9y
IC9ldGMgaXRzZWxmKS4gVGhlIG1hbiBwYWdlIGV4cGxhaW5zCiAgIHRoaXMgYW5kIHJlY29tbWVu
ZHMgYSBkZWRpY2F0ZWQgZGlyZWN0b3J5LgoKVGVzdGluZyAoTGludXggNi4xOCwgTGFuZGxvY2sg
QUJJIDcpOgogLSAibWFrZSBjaGVjayIgcGFzc2VzLCBpbmNsdWRpbmcgdGhlIG5ldyB0ZXN0X3Nh
bmRib3guIENNYWtlIGJ1aWxkcwogICBwYXNzIHdpdGggYW5kIHdpdGhvdXQgPGxpbnV4L2xhbmRs
b2NrLmg+LCBhbmQgYSBidWlsZCB3aXRob3V0IGl0CiAgIHJlamVjdHMgdGhlIG9wdGlvbi4KIC0g
VGhlIExhbmRsb2NrIHBhcnQgb2YgdGVzdF9zYW5kYm94IGZhaWxzIGFzIGV4cGVjdGVkIHdoZW4K
ICAgbGFuZGxvY2tfcmVzdHJpY3Rfc2VsZigpIGlzIHN0dWJiZWQgb3V0LgogLSBFbmQtdG8tZW5k
IHRlc3Qgd2l0aCBhIHNlcnZlciwgYW5kIGEgY2xpZW50IGluIGEgc2VwYXJhdGUgbmV0d29yawog
ICBuYW1lc3BhY2UsIGJvdGggcnVuIHdpdGggLS1zYW5kYm94IGxhbmRsb2NrLCB0aGUgY2xpZW50
IHdpdGggLS11c2VyCiAgIG5vYm9keTogdHVubmVsIHRyYWZmaWMsIHN0YXR1cyBhbmQgaWZjb25m
aWctcG9vbC1wZXJzaXN0IHVwZGF0ZXMsCiAgIGEgcmV2b2tlZCBjbGllbnQgcmVqZWN0ZWQgdmlh
IHRoZSBDUkwsIGNsaWVudCBTSUdVU1IxLCB0aGUgQ1JMCiAgIHJlcGxhY2VkIHZpYSBtdiB3aGls
ZSB2YWxpZCBjbGllbnRzIGtlZXAgY29ubmVjdGluZywgYSBjb25maWcgZWRpdGVkCiAgIHdpdGgg
c2VkIC1pIGZvbGxvd2VkIGJ5IFNJR0hVUCwgZG5zLXVwZG93biB1cCBhbmQgZG93biB0aHJvdWdo
IHRoZQogICBydW5uZXIgKGV4aXQgc3RhdHVzIDApLCBhbmQgYSBTSUdIVVAgdGhhdCBwb2ludHMg
LS1jYSBhdCBhIGZpbGUKICAgb3V0c2lkZSB0aGUgYWxsb3dlZCBwYXRocywgd2hpY2ggZmFpbHMg
d2l0aCAiUGVybWlzc2lvbiBkZW5pZWQiIGZyb20KICAgdGhlIGtlcm5lbC4gQWxsIDI1IGNoZWNr
cyBwYXNzOyBJIGNhbiBzZW5kIHRoZSBzY3JpcHQgaWYgdXNlZnVsLgoKUG9zc2libGUgZm9sbG93
LXVwcywgaWYgdGhpcyBvbmUgaXMgYWNjZXB0ZWQ6IExhbmRsb2NrIG5ldHdvcmsgcnVsZXMKKEFC
SSA0KSB0byBsaW1pdCBUQ1AgYmluZC9jb25uZWN0LCBMYW5kbG9jayBzY29waW5nIChBQkkgNiks
IGFuZApzY3JpcHQgc3VwcG9ydC4KCkRpc2Nsb3N1cmUsIGFzIGluIHRoZSBSRkM6IHRoaXMgd2Fz
IHdyaXR0ZW4gd2l0aCBzdWJzdGFudGlhbCBoZWxwIGZyb20KYW4gQUkgY29kaW5nIGFzc2lzdGFu
dCAoQ2xhdWRlKS4gSSBoYXZlIHJldmlld2VkIGV2ZXJ5IGxpbmUgYW5kIGFtCnJlc3BvbnNpYmxl
IGZvciBpdCwgYW5kIEknbSBoYXBweSB0byBhbnN3ZXIgcXVlc3Rpb25zIG9uIGFueSBwYXJ0LgoK
IENNYWtlTGlzdHMudHh0ICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAxMCArCiBDaGFuZ2Vz
Lm1kICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgIDkgKwogY29uZmlnLmguY21ha2Uu
aW4gICAgICAgICAgICAgICAgICAgICAgIHwgICAzICsKIGNvbmZpZ3VyZS5hYyAgICAgICAgICAg
ICAgICAgICAgICAgICAgICB8ICAgMSArCiBkb2MvbWFuLXNlY3Rpb25zL2dlbmVyaWMtb3B0aW9u
cy5yc3QgICAgfCAgNjQgKysrCiBzcmMvb3BlbnZwbi9NYWtlZmlsZS5hbSAgICAgICAgICAgICAg
ICAgfCAgIDEgKwogc3JjL29wZW52cG4vZG5zLmMgICAgICAgICAgICAgICAgICAgICAgIHwgICA5
ICsKIHNyYy9vcGVudnBuL2Rucy5oICAgICAgICAgICAgICAgICAgICAgICB8ICAxMyArCiBzcmMv
b3BlbnZwbi9pbml0LmMgICAgICAgICAgICAgICAgICAgICAgfCAgMzAgKy0KIHNyYy9vcGVudnBu
L29wdGlvbnMuYyAgICAgICAgICAgICAgICAgICB8ICA0MiArKwogc3JjL29wZW52cG4vb3B0aW9u
cy5oICAgICAgICAgICAgICAgICAgIHwgICAyICsKIHNyYy9vcGVudnBuL3NhbmRib3guYyAgICAg
ICAgICAgICAgICAgICB8IDU3OSArKysrKysrKysrKysrKysrKysrKysrKysKIHNyYy9vcGVudnBu
L3NhbmRib3guaCAgICAgICAgICAgICAgICAgICB8IDE0OSArKysrKysKIHRlc3RzL3VuaXRfdGVz
dHMvb3BlbnZwbi9NYWtlZmlsZS5hbSAgICB8ICAxNCArCiB0ZXN0cy91bml0X3Rlc3RzL29wZW52
cG4vdGVzdF9zYW5kYm94LmMgfCA0MzIgKysrKysrKysrKysrKysrKysrCiAxNSBmaWxlcyBjaGFu
Z2VkLCAxMzU2IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2
NDQgc3JjL29wZW52cG4vc2FuZGJveC5jCiBjcmVhdGUgbW9kZSAxMDA2NDQgc3JjL29wZW52cG4v
c2FuZGJveC5oCiBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvdW5pdF90ZXN0cy9vcGVudnBuL3Rl
c3Rfc2FuZGJveC5jCgpkaWZmIC0tZ2l0IGEvQ01ha2VMaXN0cy50eHQgYi9DTWFrZUxpc3RzLnR4
dAppbmRleCBkOWEwMzY5Li4xOGM2YmMzIDEwMDY0NAotLS0gYS9DTWFrZUxpc3RzLnR4dAorKysg
Yi9DTWFrZUxpc3RzLnR4dApAQCAtMjg2LDYgKzI4Niw3IEBAIGNoZWNrX2luY2x1ZGVfZmlsZXMo
cG9sbC5oIEhBVkVfUE9MTF9IKQogY2hlY2tfaW5jbHVkZV9maWxlcygiJHtORVRFWFRSQX07cmVz
b2x2LmgiIEhBVkVfUkVTT0xWX0gpCiBjaGVja19pbmNsdWRlX2ZpbGVzKHN5cy9pb2N0bC5oIEhB
VkVfU1lTX0lPQ1RMX0gpCiBjaGVja19pbmNsdWRlX2ZpbGVzKHN5cy9pbm90aWZ5LmggSEFWRV9T
WVNfSU5PVElGWV9IKQorY2hlY2tfaW5jbHVkZV9maWxlcyhsaW51eC9sYW5kbG9jay5oIEhBVkVf
TElOVVhfTEFORExPQ0tfSCkKIGNoZWNrX2luY2x1ZGVfZmlsZXMoIiR7TkVURVhUUkF9O3N5cy91
aW8uaCIgSEFWRV9TWVNfVUlPX0gpCiBjaGVja19pbmNsdWRlX2ZpbGVzKHN5cy91bi5oIEhBVkVf
U1lTX1VOX0gpCiBjaGVja19pbmNsdWRlX2ZpbGVzKHN5cy93YWl0LmggSEFWRV9TWVNfV0FJVF9I
KQpAQCAtNTczLDYgKzU3NCw4IEBAIHNldChTT1VSQ0VfRklMRVMKICAgICBzcmMvb3BlbnZwbi9w
b29sLmgKICAgICBzcmMvb3BlbnZwbi9wcm9iZS5jCiAgICAgc3JjL29wZW52cG4vcHJvYmUuaAor
ICAgIHNyYy9vcGVudnBuL3NhbmRib3guYworICAgIHNyYy9vcGVudnBuL3NhbmRib3guaAogICAg
IHNyYy9vcGVudnBuL3Byb3RvLmMKICAgICBzcmMvb3BlbnZwbi9wcm90by5oCiAgICAgc3JjL29w
ZW52cG4vcHJveHkuYwpAQCAtNzAzLDYgKzcwNiw3IEBAIGlmIChCVUlMRF9URVNUSU5HKQogICAg
ICAgICAidGVzdF9wYWNrZXRfaWQiCiAgICAgICAgICJ0ZXN0X3BrdCIKICAgICAgICAgInRlc3Rf
cHJvdmlkZXIiCisgICAgICAgICJ0ZXN0X3NhbmRib3giCiAgICAgICAgICJ0ZXN0X3NvY2tldCIK
ICAgICAgICAgInRlc3Rfc3NsIgogICAgICAgICAidGVzdF91c2VyX3Bhc3MiCkBAIC05NDEsNiAr
OTQ1LDEyIEBAIGlmIChCVUlMRF9URVNUSU5HKQogICAgICAgICApCiAKICAgICB0YXJnZXRfbGlu
a19saWJyYXJpZXModGVzdF9zb2NrZXQgUFVCTElDICR7UkVTT0xWX0xJQlJBUklFU30pCisgICAg
dGFyZ2V0X3NvdXJjZXModGVzdF9zYW5kYm94IFBSSVZBVEUKKyAgICAgICAgdGVzdHMvdW5pdF90
ZXN0cy9vcGVudnBuL21vY2tfZ2V0X3JhbmRvbS5jCisgICAgICAgIHNyYy9vcGVudnBuL2J1ZmZl
ci5jCisgICAgICAgIHNyYy9vcGVudnBuL3NhbmRib3guYworICAgICAgICApCisKICAgICB0YXJn
ZXRfc291cmNlcyh0ZXN0X3NvY2tldCBQUklWQVRFCiAgICAgICAgIHRlc3RzL3VuaXRfdGVzdHMv
b3BlbnZwbi9tb2NrX2dldF9yYW5kb20uYwogICAgICAgICB0ZXN0cy91bml0X3Rlc3RzL29wZW52
cG4vbW9ja19tYW5hZ2VtZW50LmMKZGlmZiAtLWdpdCBhL0NoYW5nZXMubWQgYi9DaGFuZ2VzLm1k
CmluZGV4IDhkMTBkMWUuLjA1ZWI4NDcgMTAwNjQ0Ci0tLSBhL0NoYW5nZXMubWQKKysrIGIvQ2hh
bmdlcy5tZApAQCAtMSw1ICsxLDE0IEBACiAjIE92ZXJ2aWV3IG9mIGNoYW5nZXMgaW4gMi44CiAK
KyMjIE5ldyBmZWF0dXJlcworCisqICoqT3B0aW9uYWwgZmlsZXN5c3RlbSBzYW5kYm94IG9uIExp
bnV4IChgLS1zYW5kYm94IGxhbmRsb2NrYCkqKgorCisgIFRoZSBuZXcgYC0tc2FuZGJveCBsYW5k
bG9ja2Agb3B0aW9uIHVzZXMgTGFuZGxvY2sgdG8gcmVzdHJpY3QgT3BlblZQTiwKKyAgYWZ0ZXIg
aW5pdGlhbGl6YXRpb24sIHRvIHRoZSBmaWxlcyBpdCBzdGlsbCBuZWVkcy4gVGhlIGxpc3Qgb2Yg
ZmlsZXMgaXMKKyAgZGVyaXZlZCBmcm9tIHRoZSBvcHRpb25zIGluIHVzZS4gSXQgY2Fubm90IGJl
IGNvbWJpbmVkIHdpdGggdXNlci1kZWZpbmVkCisgIHNjcmlwdHMgb3IgcGx1Z2lucyB5ZXQuIFNl
ZSBgLS1zYW5kYm94YCBpbiB0aGUgbWFudWFsIGZvciBkZXRhaWxzLgorCiAjIyBVc2VyLXZpc2li
bGUgQ2hhbmdlcwogCiAqICoqUGFyc2luZyBEaXN0aW5ndWlzaGVkIE5hbWVzIGluIGNlcnRpZmlj
YXRlcyoqCmRpZmYgLS1naXQgYS9jb25maWcuaC5jbWFrZS5pbiBiL2NvbmZpZy5oLmNtYWtlLmlu
CmluZGV4IGFhMjE1MzIuLmExMDI4NTEgMTAwNjQ0Ci0tLSBhL2NvbmZpZy5oLmNtYWtlLmluCisr
KyBiL2NvbmZpZy5oLmNtYWtlLmluCkBAIC0yOTEsNiArMjkxLDkgQEAKIC8qIERlZmluZSB0byAx
IGlmIHlvdSBoYXZlIHRoZSA8c3lzL2lub3RpZnkuaD4gaGVhZGVyIGZpbGUuICovCiAjY21ha2Vk
ZWZpbmUgSEFWRV9TWVNfSU5PVElGWV9ICiAKKy8qIERlZmluZSB0byAxIGlmIHlvdSBoYXZlIHRo
ZSA8bGludXgvbGFuZGxvY2suaD4gaGVhZGVyIGZpbGUuICovCisjY21ha2VkZWZpbmUgSEFWRV9M
SU5VWF9MQU5ETE9DS19ICisKIC8qIERlZmluZSB0byAxIGlmIHlvdSBoYXZlIHRoZSA8c3lzL2lv
Y3RsLmg+IGhlYWRlciBmaWxlLiAqLwogI2NtYWtlZGVmaW5lIEhBVkVfU1lTX0lPQ1RMX0gKIApk
aWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmluZGV4IGVmMDUyNTMuLmU4
Mzc5YjggMTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5hYworKysgYi9jb25maWd1cmUuYWMKQEAgLTYx
Miw2ICs2MTIsNyBAQCBBQ19DSEVDS19IRUFERVJTKAogCV0sCiAJW2hhdmVfdGFwX2hlYWRlcj0i
eWVzIl0KICkKK0FDX0NIRUNLX0hFQURFUlMoW2xpbnV4L2xhbmRsb2NrLmhdKQogQ0ZMQUdTPSIk
e29sZF9DRkxBR1N9IgogdGVzdCAiJHtoYXZlX3RhcF9oZWFkZXJ9IiA9ICJ5ZXMiIHx8IEFDX01T
R19FUlJPUihbbm8gdGFwIGhlYWRlciBjb3VsZCBiZSBmb3VuZF0pCiAKZGlmZiAtLWdpdCBhL2Rv
Yy9tYW4tc2VjdGlvbnMvZ2VuZXJpYy1vcHRpb25zLnJzdCBiL2RvYy9tYW4tc2VjdGlvbnMvZ2Vu
ZXJpYy1vcHRpb25zLnJzdAppbmRleCAxN2U0MzcyLi4yYmFiYmY3IDEwMDY0NAotLS0gYS9kb2Mv
bWFuLXNlY3Rpb25zL2dlbmVyaWMtb3B0aW9ucy5yc3QKKysrIGIvZG9jL21hbi1zZWN0aW9ucy9n
ZW5lcmljLW9wdGlvbnMucnN0CkBAIC0zMzksNiArMzM5LDcwIEBAIHdoaWNoIG1vZGUgT3BlblZQ
TiBpcyBjb25maWd1cmVkIGFzLgogICBQbGVhc2Ugbm90ZSB0aGUgc2luZ2xlIHF1b3RlIG1hcmtz
IGFuZCB0aGUgZXNjYXBpbmcgb2YgdGhlIGJhY2tzbGFzaGVzCiAgIChgYFxcYGApIGFuZCB0aGUg
c3BhY2UgY2hhcmFjdGVyLgogCistLXNhbmRib3ggdHlwZQorICBSZXN0cmljdCBPcGVuVlBOIGFm
dGVyIGluaXRpYWxpemF0aW9uIHNvIHRoYXQgaXQgY2FuIG9ubHkgYWNjZXNzIHRoZQorICBmaWxl
cyBpdCBzdGlsbCBuZWVkcy4gYGB0eXBlYGAgc2VsZWN0cyB0aGUgbWVjaGFuaXNtLiBUaGUgb25s
eSB0eXBlCisgIHN1cHBvcnRlZCBzbyBmYXIgaXMgYGBsYW5kbG9ja2BgLCB3aGljaCBuZWVkcyBM
aW51eCA1LjEzIG9yIGxhdGVyIHdpdGgKKyAgTGFuZGxvY2sgZW5hYmxlZCAoc2VlIHRoZSBgYGxz
bT1gYCBrZXJuZWwgcGFyYW1ldGVyKS4KKworICBUaGUgc2FuZGJveCBpcyBhcHBsaWVkIG9uY2Us
IGF0IHRoZSBzYW1lIHBvaW50IGFzIGBgLS11c2VyYGAsCisgIGBgLS1ncm91cGBgLCBgYC0tY2hy
b290YGAgYW5kIGBgLS1zZXRjb25gYDogYWZ0ZXIgaW5pdGlhbGl6YXRpb24sIG9yCisgIGFmdGVy
IHRoZSBmaXJzdCBzdWNjZXNzZnVsIGNvbm5lY3Rpb24gd2l0aCBgYC0tY2xpZW50YGAsIGBgLS1w
dWxsYGAgb3IKKyAgYGAtLXVwLWRlbGF5YGAuIEl0IHN0YXlzIGluIGVmZmVjdCBmb3IgdGhlIGxp
ZmV0aW1lIG9mIHRoZSBwcm9jZXNzLAorICBpbmNsdWRpbmcgYGBTSUdVU1IxYGAgYW5kIGBgU0lH
SFVQYGAgcmVzdGFydHMsIGFuZCBpcyBpbmhlcml0ZWQgYnkgY2hpbGQKKyAgcHJvY2Vzc2VzLiBJ
ZiB0aGUgc2FuZGJveCBjYW5ub3QgYmUgYXBwbGllZCwgZm9yIGV4YW1wbGUgYmVjYXVzZSB0aGUK
KyAga2VybmVsIGxhY2tzIExhbmRsb2NrIHN1cHBvcnQsIE9wZW5WUE4gZXhpdHMgaW5zdGVhZCBv
ZiBjb250aW51aW5nCisgIHdpdGhvdXQgaXQuCisKKyAgVGhlIGZpbGVzIHRoYXQgcmVtYWluIGFj
Y2Vzc2libGUgYXJlIGRlcml2ZWQgZnJvbSB0aGUgb3B0aW9ucyBpbiB1c2U6CisKKyAgLSByZWFk
OiB0aGUgY29uZmlndXJhdGlvbiBmaWxlLCBgYC0tY2FgYCwgYGAtLWNhcGF0aGBgLCBgYC0tY2Vy
dGBgLAorICAgIGBgLS1leHRyYS1jZXJ0c2BgLCBgYC0ta2V5YGAsIGBgLS1wa2NzMTJgYCwgYGAt
LWRoYGAsIGBgLS1hc2twYXNzYGAsCisgICAgYGAtLXRscy1hdXRoYGAsIGBgLS10bHMtY3J5cHRg
YCwgYGAtLXRscy1jcnlwdC12MmBgLCBgYC0tY3JsLXZlcmlmeWBgLAorICAgIGBgLS1hdXRoLXVz
ZXItcGFzc2BgLCBgYC0tYXV0aC1nZW4tdG9rZW4tc2VjcmV0YGAsIHRoZSBgYC0tbWFuYWdlbWVu
dGBgCisgICAgcGFzc3dvcmQgZmlsZSwgcHJveHkgY3JlZGVudGlhbCBmaWxlcyBhbmQgYGAtLWNs
aWVudC1jb25maWctZGlyYGAuCisgICAgRmlsZXMgZ2l2ZW4gaW5saW5lIG9yIGFzIGBgc3RkaW5g
YCBhcmUgcmVhZCBvbmx5IG9uY2UgYW5kIGFyZSBub3QKKyAgICBpbmNsdWRlZC4KKworICAgIEJl
Y2F1c2Ugc3VjaCBmaWxlcyBhcmUgb2Z0ZW4gdXBkYXRlZCBieSByZXBsYWNpbmcgdGhlbSB3aXRo
IGEgbmV3CisgICAgZmlsZSAoYSByZW5ld2VkIENSTCwgYSBjZXJ0aWZpY2F0ZSByZW5ld2VkIGJl
Zm9yZSBgYFNJR0hVUGBgLCBvciBhCisgICAgY29uZmlndXJhdGlvbiBmaWxlIHNhdmVkIGJ5IGFu
IGVkaXRvciksIHJlYWQgYWNjZXNzIGlzIGdyYW50ZWQgdG8gdGhlCisgICAgZGlyZWN0b3J5IGNv
bnRhaW5pbmcgZWFjaCBmaWxlLCBpbmNsdWRpbmcgZXZlcnl0aGluZyBiZWxvdyBpdCwgcmF0aGVy
CisgICAgdGhhbiB0byB0aGUgZmlsZSBhbG9uZS4gRmlsZXMgbG9jYXRlZCBkaXJlY3RseSBpbiBg
YC9gYCBvciBgYC9ldGNgYAorICAgIGFyZSB0aGUgZXhjZXB0aW9uOiBvbmx5IHRoZSBmaWxlIGl0
c2VsZiBpcyBhY2Nlc3NpYmxlLiBLZWVwaW5nCisgICAgT3BlblZQTidzIGZpbGVzIGluIGEgZGly
ZWN0b3J5IG9mIHRoZWlyIG93biwgc3VjaCBhcworICAgIGBgL2V0Yy9vcGVudnBuL3NlcnZlcmBg
LCBrZWVwcyB0aGlzIGFjY2VzcyBuYXJyb3cuCisgIC0gcmVhZCBhbmQgd3JpdGU6IGBgLS1zdGF0
dXNgYCBhbmQgYGAtLWlmY29uZmlnLXBvb2wtcGVyc2lzdGBgLgorICAtIGNyZWF0ZSBhbmQgcmVt
b3ZlIGZpbGVzIGluOiBgYC0tdG1wLWRpcmBgLCBgYC0tdGxzLWV4cG9ydC1jZXJ0YGAgYW5kCisg
ICAgdGhlIGBgLS1wb3J0LXNoYXJlYGAgam91cm5hbCBkaXJlY3RvcnkuCisgIC0gc3lzdGVtIGZp
bGVzOiB0aG9zZSBuZWVkZWQgZm9yIG5hbWUgcmVzb2x1dGlvbiAoYGAvZXRjL3Jlc29sdi5jb25m
YGAsCisgICAgYGAvZXRjL2hvc3RzYGAsIGBgL2V0Yy9uc3N3aXRjaC5jb25mYGAsIGBgL2V0Yy9n
YWkuY29uZmBgLAorICAgIGBgL2V0Yy9ob3N0LmNvbmZgYCwgYGAvZXRjL3NlcnZpY2VzYGApLCB0
aW1lIHpvbmUgZGF0YSwgc2hhcmVkCisgICAgbGlicmFyaWVzLCBgYC9kZXYvbnVsbGBgLCBgYC9k
ZXYvcmFuZG9tYGAsIGBgL2Rldi91cmFuZG9tYGAgYW5kCisgICAgYGAvZGV2L25ldC90dW5gYC4K
KworICBOb3RoaW5nIGVsc2UgY2FuIGJlIHJlYWQsIHdyaXR0ZW4gb3IgZXhlY3V0ZWQuIEZpbGVz
IHRoYXQgd2VyZSBhbHJlYWR5CisgIG9wZW4gd2hlbiB0aGUgc2FuZGJveCB3YXMgYXBwbGllZCwg
c3VjaCBhcyB0aGUgYGAtLWxvZ2BgIGZpbGUsIHJlbWFpbgorICB1c2FibGUuIFdpdGggYGAtLWNo
cm9vdGBgLCBwYXRocyBhcmUgcmVzb2x2ZWQgaW5zaWRlIHRoZSBjaHJvb3QuCisKKyAgTGltaXRh
dGlvbnM6CisKKyAgLSBgYC0tc2FuZGJveGBgIGNhbm5vdCBiZSBjb21iaW5lZCB3aXRoIGBgLS1z
Y3JpcHQtc2VjdXJpdHkgMmBgIG9yCisgICAgaGlnaGVyLCBvciB3aXRoIGBgLS1wbHVnaW5gYC4g
VGhlIGRlZmF1bHQgYGAtLWRucy11cGRvd25gYCBjb21tYW5kCisgICAgc3RpbGwgd29ya3M6IGl0
IGlzIHJ1biBieSBhIGhlbHBlciBwcm9jZXNzIHRoYXQgaXMgc3RhcnRlZCBiZWZvcmUgdGhlCisg
ICAgc2FuZGJveCBpcyBhcHBsaWVkIGFuZCBrZWVwcyB0aGUgb3JpZ2luYWwgcHJpdmlsZWdlcy4K
KyAgLSBgYFNJR0hVUGBgIHJlLXJlYWRzIHRoZSBjb25maWd1cmF0aW9uIGZpbGUsIGJ1dCBvbmx5
IGZpbGVzIHRoYXQgd2VyZQorICAgIGFjY2Vzc2libGUgd2hlbiB0aGUgc2FuZGJveCB3YXMgYXBw
bGllZCBjYW4gYmUgb3BlbmVkLiBDb25maWd1cmF0aW9uCisgICAgY2hhbmdlcyB0aGF0IHJlZmVy
IHRvIGZpbGVzIGluIG90aGVyIGRpcmVjdG9yaWVzIG5lZWQgYSBmdWxsIHJlc3RhcnQuCisgIC0g
SWYgYGAvZXRjL3Jlc29sdi5jb25mYGAgb3IgYGAvZXRjL2hvc3RzYGAgaXMgcmVwbGFjZWQgYnkg
YSBuZXcgZmlsZQorICAgIHdoaWxlIE9wZW5WUE4gcnVucywgdGhlIG5ldyBmaWxlIGNhbm5vdCBi
ZSByZWFkLiBXaGVuIHRoZSBmaWxlIGlzIGEKKyAgICBzeW1ib2xpYyBsaW5rIHRvIGEgZmlsZSBv
dXRzaWRlIGBgL2V0Y2BgLCBhcyB3aXRoIHN5c3RlbWQtcmVzb2x2ZWQsCisgICAgdGhlIGRpcmVj
dG9yeSBob2xkaW5nIHRoYXQgZmlsZSBpcyBtYWRlIHJlYWRhYmxlIGluc3RlYWQsIHNvIHN1Y2gK
KyAgICB1cGRhdGVzIGFyZSBwaWNrZWQgdXAuCisgIC0gSW50ZXJhY3RpdmUgcHJvbXB0cyBhZnRl
ciBpbml0aWFsaXphdGlvbiAoZS5nLiBgYC0tYXV0aC1yZXRyeQorICAgIGludGVyYWN0YGApIGNh
biB1c2UgdGhlIHN0YW5kYXJkIGlucHV0IHRoYXQgaXMgYWxyZWFkeSBvcGVuLCBidXQKKyAgICBg
YC9kZXYvdHR5YGAgaXMgbm90IGFjY2Vzc2libGUuCisKIC0tc2V0Y29uIGNvbnRleHQKICAgQXBw
bHkgU0VMaW51eCBgYGNvbnRleHRgYCBhZnRlciBpbml0aWFsaXphdGlvbi4gVGhpcyBlc3NlbnRp
YWxseQogICBwcm92aWRlcyB0aGUgYWJpbGl0eSB0byByZXN0cmljdCBPcGVuVlBOJ3MgcmlnaHRz
IHRvIG9ubHkgbmV0d29yayBJL08KZGlmZiAtLWdpdCBhL3NyYy9vcGVudnBuL01ha2VmaWxlLmFt
IGIvc3JjL29wZW52cG4vTWFrZWZpbGUuYW0KaW5kZXggNGM4ZWRlYS4uYmI2OGFlNiAxMDA2NDQK
LS0tIGEvc3JjL29wZW52cG4vTWFrZWZpbGUuYW0KKysrIGIvc3JjL29wZW52cG4vTWFrZWZpbGUu
YW0KQEAgLTEyNyw2ICsxMjcsNyBAQCBvcGVudnBuX1NPVVJDRVMgPSBcCiAJcHMuYyBwcy5oIFwK
IAlwdXNoLmMgcHVzaC5oIFwKIAlwdXNoX3V0aWwuYyBcCisJc2FuZGJveC5jIHNhbmRib3guaCBc
CiAJcHVzaGxpc3QuaCBcCiAJcmVmbGVjdF9maWx0ZXIuYyByZWZsZWN0X2ZpbHRlci5oIFwKIAly
ZWxpYWJsZS5jIHJlbGlhYmxlLmggXApkaWZmIC0tZ2l0IGEvc3JjL29wZW52cG4vZG5zLmMgYi9z
cmMvb3BlbnZwbi9kbnMuYwppbmRleCA4YzZmZDk3Li43Y2JjYzlmIDEwMDY0NAotLS0gYS9zcmMv
b3BlbnZwbi9kbnMuYworKysgYi9zcmMvb3BlbnZwbi9kbnMuYwpAQCAtMTAyNSw2ICsxMDI1LDE1
IEBAIHJ1bl91cF9kb3duX2NvbW1hbmQoYm9vbCB1cCwgc3RydWN0IG9wdGlvbnMgKm8sIGNvbnN0
IHN0cnVjdCB0dW50YXAgKnR0LAogICAgIG1zZyhNX0lORk8sICJkbnMgJXMgY29tbWFuZCBleGl0
ZWQgd2l0aCBzdGF0dXMgJWQiLCB1cCA/ICJ1cCIgOiAiZG93biIsIHN0YXR1cyk7CiB9CiAKK3Zv
aWQKK2Ruc191cGRvd25fcnVubmVyX3N0YXJ0KHN0cnVjdCBvcHRpb25zICpvLCBzdHJ1Y3QgZG5z
X3VwZG93bl9ydW5uZXJfaW5mbyAqZHVyaSkKK3sKKyAgICBpZiAoby0+ZG5zX29wdGlvbnMudXBk
b3duICYmIGR1cmktPnJlcXVpcmVkICYmIGR1cmktPnBpZCA8IDEpCisgICAgeworICAgICAgICBy
dW5fdXBkb3duX3J1bm5lcihvLCBkdXJpKTsKKyAgICB9Cit9CisKICNlbmRpZiAvKiBfV0lOMzIg
Ki8KIAogdm9pZApkaWZmIC0tZ2l0IGEvc3JjL29wZW52cG4vZG5zLmggYi9zcmMvb3BlbnZwbi9k
bnMuaAppbmRleCAyYzIwYjBlLi5hZGQ4ZDQ2IDEwMDY0NAotLS0gYS9zcmMvb3BlbnZwbi9kbnMu
aAorKysgYi9zcmMvb3BlbnZwbi9kbnMuaApAQCAtMjAyLDYgKzIwMiwxOSBAQCB2b2lkIGRuc19v
cHRpb25zX3Bvc3Rwcm9jZXNzX3B1bGwoc3RydWN0IGRuc19vcHRpb25zICpvKTsKIHZvaWQgcnVu
X2Ruc191cF9kb3duKGJvb2wgdXAsIHN0cnVjdCBvcHRpb25zICpvLCBjb25zdCBzdHJ1Y3QgdHVu
dGFwICp0dCwKICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBkbnNfdXBkb3duX3J1bm5lcl9p
bmZvICpkdXJpKTsKIAorI2lmICFkZWZpbmVkKF9XSU4zMikKKy8qKgorICogU3RhcnQgdGhlIHBy
aXZpbGVnZWQgZG5zLXVwZG93biBydW5uZXIgcHJvY2VzcyBub3csIGlmIG9uZSBpcyByZXF1aXJl
ZAorICogYW5kIG5vdCBydW5uaW5nIHlldC4gIFVzZWQgYmVmb3JlIHRoZSBwcm9jZXNzIGRyb3Bz
IHByaXZpbGVnZXMgb3IgZW50ZXJzCisgKiBhIHNhbmRib3gsIHNvIHRoYXQgdGhlIHJ1bm5lciBr
ZWVwcyB0aGUgcmlnaHRzIGl0IG5lZWRzIHRvIGFwcGx5IGFuZAorICogcmV2ZXJ0IEROUyBzZXR0
aW5ncyBmb3IgdGhlIGxpZmV0aW1lIG9mIHRoZSBwcm9jZXNzLgorICoKKyAqIEBwYXJhbSAgIG8g
ICAgICAgICAgIFBvaW50ZXIgdG8gdGhlIHByb2dyYW0gb3B0aW9ucworICogQHBhcmFtICAgZHVy
aSAgICAgICAgUG9pbnRlciB0byB0aGUgdXBkb3duIHJ1bm5lciBpbmZvIHN0cnVjdAorICovCit2
b2lkIGRuc191cGRvd25fcnVubmVyX3N0YXJ0KHN0cnVjdCBvcHRpb25zICpvLCBzdHJ1Y3QgZG5z
X3VwZG93bl9ydW5uZXJfaW5mbyAqZHVyaSk7CisjZW5kaWYKKwogLyoqCiAgKiBQcmludHMgY29u
ZmlndXJlZCBETlMgb3B0aW9ucy4KICAqCmRpZmYgLS1naXQgYS9zcmMvb3BlbnZwbi9pbml0LmMg
Yi9zcmMvb3BlbnZwbi9pbml0LmMKaW5kZXggNDlmY2FmNi4uOGVkMDliMyAxMDA2NDQKLS0tIGEv
c3JjL29wZW52cG4vaW5pdC5jCisrKyBiL3NyYy9vcGVudnBuL2luaXQuYwpAQCAtMTE1NCw2ICsx
MTU0LDE2IEBAIGRvX3VpZF9naWRfY2hyb290KHN0cnVjdCBjb250ZXh0ICpjLCBib29sIG5vX2Rl
bGF5KQogCiAgICAgaWYgKGMwICYmICFjMC0+dWlkX2dpZF9jaHJvb3Rfc2V0KQogICAgIHsKKyNp
ZiAhZGVmaW5lZChfV0lOMzIpCisgICAgICAgIC8qIFN0YXJ0IHRoZSBwcml2aWxlZ2VkIGRucy11
cGRvd24gcnVubmVyIGJlZm9yZSBnaXZpbmcgdXAgYW55CisgICAgICAgICAqIHJpZ2h0cywgc28g
dGhhdCBETlMgc2V0dGluZ3MgY2FuIGJlIHJldmVydGVkIGxhdGVyIGV2ZW4gZnJvbQorICAgICAg
ICAgKiBpbnNpZGUgdGhlIHNhbmRib3guICovCisgICAgICAgIGlmIChub19kZWxheSAmJiBjLT5v
cHRpb25zLnNhbmRib3ggIT0gU0FOREJPWF9OT05FKQorICAgICAgICB7CisgICAgICAgICAgICBk
bnNfdXBkb3duX3J1bm5lcl9zdGFydCgmYy0+b3B0aW9ucywgJmMtPnBlcnNpc3QuZHVyaSk7Cisg
ICAgICAgIH0KKyNlbmRpZgorCiAgICAgICAgIC8qIGNocm9vdCBpZiByZXF1ZXN0ZWQgKi8KICAg
ICAgICAgaWYgKGMtPm9wdGlvbnMuY2hyb290X2RpcikKICAgICAgICAgewpAQCAtMTIwOCw2ICsx
MjE4LDIwIEBAIGRvX3VpZF9naWRfY2hyb290KHN0cnVjdCBjb250ZXh0ICpjLCBib29sIG5vX2Rl
bGF5KQogICAgICAgICB9CiAjZW5kaWYKIAorICAgICAgICAvKiBSZXN0cmljdCBmaWxlc3lzdGVt
IGFjY2VzcyBsYXN0LCBzbyB0aGF0IGl0IGNvdmVycyB0aGUgc2FtZQorICAgICAgICAgKiB3aW5k
b3cgYXMgdGhlIHByaXZpbGVnZSBkcm9wIGFuZCBwYXRocyByZXNvbHZlIGluc2lkZSBhIGNocm9v
dC4gKi8KKyAgICAgICAgaWYgKGMtPm9wdGlvbnMuc2FuZGJveCAhPSBTQU5EQk9YX05PTkUpCisg
ICAgICAgIHsKKyAgICAgICAgICAgIGlmIChub19kZWxheSkKKyAgICAgICAgICAgIHsKKyAgICAg
ICAgICAgICAgICBzYW5kYm94X2FwcGx5KCZjLT5vcHRpb25zKTsKKyAgICAgICAgICAgIH0KKyAg
ICAgICAgICAgIGVsc2UgaWYgKGMtPmZpcnN0X3RpbWUpCisgICAgICAgICAgICB7CisgICAgICAg
ICAgICAgICAgbXNnKE1fSU5GTywgIk5PVEU6IHNhbmRib3ggJXMiLCB3aHlfbm90KTsKKyAgICAg
ICAgICAgIH0KKyAgICAgICAgfQorCiAgICAgICAgIC8qIFByaXZpbGVnZXMgYXJlIGdvaW5nIHRv
IGJlIGRyb3BwZWQgYnkgbm93IChpZiByZXF1ZXN0ZWQpLCBiZSBzdXJlCiAgICAgICAgICAqIHRv
IHByZXZlbnQgYW55IGZ1dHVyZSBwcml2aWxlZ2UgZHJvcHBpbmcgYXR0ZW1wdHMgZnJvbSBub3cg
b24uCiAgICAgICAgICAqLwpAQCAtMzc5Miw4ICszODE2LDEwIEBAIGRvX2luaXRfZmlyc3RfdGlt
ZShzdHJ1Y3QgY29udGV4dCAqYykKIAogICAgICAgICBjMC0+dWlkX2dpZF9zcGVjaWZpZWQgPSB1
c2VyX2RlZmluZWQgfHwgZ3JvdXBfZGVmaW5lZDsKIAotICAgICAgICAvKiBmb3JrIHRoZSBkbnMg
c2NyaXB0IHJ1bm5lciB0byBwcmVzZXJ2ZSByb290PyAqLwotICAgICAgICBjLT5wZXJzaXN0LmR1
cmkucmVxdWlyZWQgPSB1c2VyX2RlZmluZWQ7CisgICAgICAgIC8qIGZvcmsgdGhlIGRucyBzY3Jp
cHQgcnVubmVyIHRvIHByZXNlcnZlIHJvb3Q/IFdpdGggLS1zYW5kYm94IGl0CisgICAgICAgICAq
IGlzIGFsd2F5cyBuZWVkZWQsIGFzIHRoZSBzYW5kYm94ZWQgcHJvY2VzcyBjYW5ub3QgcnVuIHRo
ZQorICAgICAgICAgKiBkbnMtdXBkb3duIGNvbW1hbmQgaXRzZWxmLiAqLworICAgICAgICBjLT5w
ZXJzaXN0LmR1cmkucmVxdWlyZWQgPSB1c2VyX2RlZmluZWQgfHwgYy0+b3B0aW9ucy5zYW5kYm94
ICE9IFNBTkRCT1hfTk9ORTsKIAogICAgICAgICAvKiBwZXJmb3JtIHBvc3Rwb25lZCBjaGRpciBp
ZiAtLWRhZW1vbiAqLwogICAgICAgICBpZiAoYy0+ZGlkX3dlX2RhZW1vbml6ZSAmJiBjLT5vcHRp
b25zLmNkX2RpciA9PSBOVUxMKQpkaWZmIC0tZ2l0IGEvc3JjL29wZW52cG4vb3B0aW9ucy5jIGIv
c3JjL29wZW52cG4vb3B0aW9ucy5jCmluZGV4IDFlMGI0ZDguLjZjOTFhZjcgMTAwNjQ0Ci0tLSBh
L3NyYy9vcGVudnBuL29wdGlvbnMuYworKysgYi9zcmMvb3BlbnZwbi9vcHRpb25zLmMKQEAgLTM1
NCw2ICszNTQsOCBAQCBzdGF0aWMgY29uc3QgY2hhciB1c2FnZV9tZXNzYWdlW10gPQogI2lmZGVm
IEVOQUJMRV9TRUxJTlVYCiAgICAgIi0tc2V0Y29uIGNvbnRleHQ6IEFwcGx5IHRoaXMgU0VMaW51
eCBjb250ZXh0IGFmdGVyIGluaXRpYWxpemF0aW9uLlxuIgogI2VuZGlmCisgICAgIi0tc2FuZGJv
eCB0eXBlICA6IFJlc3RyaWN0IGZpbGVzeXN0ZW0gYWNjZXNzIGFmdGVyIGluaXRpYWxpemF0aW9u
IHRvIHRoZVxuIgorICAgICIgICAgICAgICAgICAgICAgICBmaWxlcyBPcGVuVlBOIHN0aWxsIG5l
ZWRzLiB0eXBlOiBsYW5kbG9jayAoTGludXgpXG4iCiAgICAgIi0tY2QgZGlyICAgICAgICA6IENo
YW5nZSB0byB0aGlzIGRpcmVjdG9yeSBiZWZvcmUgaW5pdGlhbGl6YXRpb24uXG4iCiAgICAgIi0t
ZGFlbW9uIFtuYW1lXSA6IEJlY29tZSBhIGRhZW1vbiBhZnRlciBpbml0aWFsaXphdGlvbi5cbiIK
ICAgICAiICAgICAgICAgICAgICAgICAgVGhlIG9wdGlvbmFsICduYW1lJyBwYXJhbWV0ZXIgd2ls
bCBiZSBwYXNzZWRcbiIKQEAgLTI1NTEsNiArMjU1MywyNyBAQCBvcHRpb25zX3Bvc3Rwcm9jZXNz
X3ZlcmlmeShjb25zdCBzdHJ1Y3Qgb3B0aW9ucyAqbykKIAogICAgIGRuc19vcHRpb25zX3Zlcmlm
eShNX0ZBVEFMLCAmby0+ZG5zX29wdGlvbnMpOwogCisgICAgaWYgKG8tPnNhbmRib3ggIT0gU0FO
REJPWF9OT05FKQorICAgIHsKKyAgICAgICAgLyogVXNlciBzY3JpcHRzIGFuZCBwbHVnaW5zIHdv
dWxkIHJ1biBpbnNpZGUgdGhlIHNhbmRib3gsIGFuZCB3aXRoCisgICAgICAgICAqIG5vX25ld19w
cml2cyBzZXQgc2V0dWlkIGhlbHBlcnMgbGlrZSBzdWRvIHN0b3Agd29ya2luZy4gUmVmdXNlCisg
ICAgICAgICAqIHRoZSBjb21iaW5hdGlvbiBpbnN0ZWFkIG9mIGZhaWxpbmcgbGF0ZXIgYXQgcnVu
dGltZS4gKi8KKyAgICAgICAgaWYgKHNjcmlwdF9zZWN1cml0eSgpID49IFNTRUNfU0NSSVBUUykK
KyAgICAgICAgeworICAgICAgICAgICAgbXNnKE1fVVNBR0UsICItLXNhbmRib3ggY2Fubm90IGJl
IGNvbWJpbmVkIHdpdGggLS1zY3JpcHQtc2VjdXJpdHkgMiBvciBoaWdoZXI7ICIKKyAgICAgICAg
ICAgICAgICAgICAgICAgICAidXNlci1kZWZpbmVkIHNjcmlwdHMgYXJlIG5vdCBzdXBwb3J0ZWQg
aW4gdGhlIHNhbmRib3ggeWV0Iik7CisgICAgICAgIH0KKyAgICAgICAgaWYgKG8tPnBsdWdpbl9s
aXN0KQorICAgICAgICB7CisgICAgICAgICAgICBtc2coTV9VU0FHRSwgIi0tc2FuZGJveCBjYW5u
b3QgYmUgY29tYmluZWQgd2l0aCAtLXBsdWdpbiIpOworICAgICAgICB9CisjaWZkZWYgRU5BQkxF
X0lQUk9VVEUKKyAgICAgICAgbXNnKE1fVVNBR0UsICItLXNhbmRib3ggaXMgbm90IHN1cHBvcnRl
ZCBieSBidWlsZHMgdGhhdCB1c2UgdGhlIGlwcm91dGUyIGJpbmFyeSAiCisgICAgICAgICAgICAg
ICAgICAgICAiKC0tZW5hYmxlLWlwcm91dGUyKSwgYXMgcm91dGUgYW5kIGFkZHJlc3MgY2hhbmdl
cyBvbiByZXN0YXJ0ICIKKyAgICAgICAgICAgICAgICAgICAgICJuZWVkIHRvIGV4ZWN1dGUgaXQi
KTsKKyNlbmRpZgorICAgIH0KKwogICAgIGlmIChkY29fZW5hYmxlZChvKSkKICAgICB7CiAgICAg
ICAgIGlmIChvLT5lbmFibGVfYzJjKQpAQCAtNDY2NSw2ICs0Njg4LDI1IEBAIGFkZF9vcHRpb24o
c3RydWN0IG9wdGlvbnMgKm9wdGlvbnMsIGNoYXIgKnBbXSwgYm9vbCBpc19pbmxpbmUsIGNvbnN0
IGNoYXIgKmZpbGUsCiAgICAgICAgIFZFUklGWV9QRVJNSVNTSU9OKE9QVF9QX0dFTkVSQUwpOwog
ICAgICAgICBvcHRpb25zLT5jaHJvb3RfZGlyID0gcFsxXTsKICAgICB9CisgICAgZWxzZSBpZiAo
c3RyZXEocFswXSwgInNhbmRib3giKSAmJiBwWzFdICYmICFwWzJdKQorICAgIHsKKyAgICAgICAg
ZW51bSBzYW5kYm94X3R5cGUgdHlwZTsKKworICAgICAgICBWRVJJRllfUEVSTUlTU0lPTihPUFRf
UF9HRU5FUkFMKTsKKyAgICAgICAgaWYgKCFzYW5kYm94X3BhcnNlX3R5cGUocFsxXSwgJnR5cGUp
KQorICAgICAgICB7CisgICAgICAgICAgICBtc2cobXNnbGV2ZWwsICItLXNhbmRib3g6IHVua25v
d24gc2FuZGJveCB0eXBlICclcycsIHN1cHBvcnRlZCB0eXBlczogbGFuZGxvY2siLAorICAgICAg
ICAgICAgICAgIHBbMV0pOworICAgICAgICAgICAgZ290byBlcnI7CisgICAgICAgIH0KKyAgICAg
ICAgaWYgKCFzYW5kYm94X3R5cGVfc3VwcG9ydGVkKHR5cGUpKQorICAgICAgICB7CisgICAgICAg
ICAgICBtc2cobXNnbGV2ZWwsICItLXNhbmRib3ggJXMgaXMgbm90IHN1cHBvcnRlZCBvbiB0aGlz
IHBsYXRmb3JtIG9yIGJ5IHRoaXMgYnVpbGQiLAorICAgICAgICAgICAgICAgIHBbMV0pOworICAg
ICAgICAgICAgZ290byBlcnI7CisgICAgICAgIH0KKyAgICAgICAgb3B0aW9ucy0+c2FuZGJveCA9
IHR5cGU7CisgICAgfQogICAgIGVsc2UgaWYgKHN0cmVxKHBbMF0sICJjZCIpICYmIHBbMV0gJiYg
IXBbMl0pCiAgICAgewogICAgICAgICBWRVJJRllfUEVSTUlTU0lPTihPUFRfUF9HRU5FUkFMKTsK
ZGlmZiAtLWdpdCBhL3NyYy9vcGVudnBuL29wdGlvbnMuaCBiL3NyYy9vcGVudnBuL29wdGlvbnMu
aAppbmRleCAwMTEyYzVmLi43NzAxZWZhIDEwMDY0NAotLS0gYS9zcmMvb3BlbnZwbi9vcHRpb25z
LmgKKysrIGIvc3JjL29wZW52cG4vb3B0aW9ucy5oCkBAIC00Miw2ICs0Miw3IEBACiAjaW5jbHVk
ZSAiY2xpbmF0LmgiCiAjaW5jbHVkZSAiY3J5cHRvX2JhY2tlbmQuaCIKICNpbmNsdWRlICJkbnMu
aCIKKyNpbmNsdWRlICJzYW5kYm94LmgiCiAKIAogLyoKQEAgLTM4Miw2ICszODMsNyBAQCBzdHJ1
Y3Qgb3B0aW9ucwogICAgIGNvbnN0IGNoYXIgKmdyb3VwbmFtZTsKICAgICBjb25zdCBjaGFyICpj
aHJvb3RfZGlyOwogICAgIGNvbnN0IGNoYXIgKmNkX2RpcjsKKyAgICBlbnVtIHNhbmRib3hfdHlw
ZSBzYW5kYm94OwogI2lmZGVmIEVOQUJMRV9TRUxJTlVYCiAgICAgY2hhciAqc2VsaW51eF9jb250
ZXh0OwogI2VuZGlmCmRpZmYgLS1naXQgYS9zcmMvb3BlbnZwbi9zYW5kYm94LmMgYi9zcmMvb3Bl
bnZwbi9zYW5kYm94LmMKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMC4uOWVhZDgw
ZQotLS0gL2Rldi9udWxsCisrKyBiL3NyYy9vcGVudnBuL3NhbmRib3guYwpAQCAtMCwwICsxLDU3
OSBAQAorLyoKKyAqICBPcGVuVlBOIC0tIEFuIGFwcGxpY2F0aW9uIHRvIHNlY3VyZWx5IHR1bm5l
bCBJUCBuZXR3b3JrcworICogICAgICAgICAgICAgb3ZlciBhIHNpbmdsZSBUQ1AvVURQIHBvcnQs
IHdpdGggc3VwcG9ydCBmb3IgU1NML1RMUy1iYXNlZAorICogICAgICAgICAgICAgc2Vzc2lvbiBh
dXRoZW50aWNhdGlvbiBhbmQga2V5IGV4Y2hhbmdlLAorICogICAgICAgICAgICAgcGFja2V0IGVu
Y3J5cHRpb24sIHBhY2tldCBhdXRoZW50aWNhdGlvbiwgYW5kCisgKiAgICAgICAgICAgICBwYWNr
ZXQgY29tcHJlc3Npb24uCisgKgorICogIENvcHlyaWdodCAoQykgMjAyNiBSb2Jzb24gUGVyZWly
YSA8cm9ic29uYXB3b3JrQGdtYWlsLmNvbT4KKyAqCisgKiAgVGhpcyBwcm9ncmFtIGlzIGZyZWUg
c29mdHdhcmU7IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKKyAqICBpdCB1
bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIHZlcnNpb24g
MgorICogIGFzIHB1Ymxpc2hlZCBieSB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLgorICoK
KyAqICBUaGlzIHByb2dyYW0gaXMgZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxs
IGJlIHVzZWZ1bCwKKyAqICBidXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0
aGUgaW1wbGllZCB3YXJyYW50eSBvZgorICogIE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZP
UiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUKKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMg
TGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgorICoKKyAqICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2
ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhbG9uZworICogIHdp
dGggdGhpcyBwcm9ncmFtOyBpZiBub3QsIHNlZSA8aHR0cHM6Ly93d3cuZ251Lm9yZy9saWNlbnNl
cy8+LgorICovCisKKyNpZmRlZiBIQVZFX0NPTkZJR19ICisjaW5jbHVkZSAiY29uZmlnLmgiCisj
ZW5kaWYKKworI2luY2x1ZGUgInN5c2hlYWQuaCIKKworI2luY2x1ZGUgInNhbmRib3guaCIKKyNp
bmNsdWRlICJidWZmZXIuaCIKKyNpbmNsdWRlICJvcHRpb25zLmgiCisKKyNpbmNsdWRlICJtZW1k
YmcuaCIKKworI2lmIGRlZmluZWQoVEFSR0VUX0xJTlVYKSAmJiBkZWZpbmVkKEhBVkVfTElOVVhf
TEFORExPQ0tfSCkKKyNpbmNsdWRlIDxsaW51eC9sYW5kbG9jay5oPgorI2luY2x1ZGUgPHN5cy9w
cmN0bC5oPgorI2luY2x1ZGUgPHN5cy9zeXNjYWxsLmg+CisjaWYgZGVmaW5lZChfX05SX2xhbmRs
b2NrX2NyZWF0ZV9ydWxlc2V0KSAmJiBkZWZpbmVkKF9fTlJfbGFuZGxvY2tfYWRkX3J1bGUpIFwK
KyAgICAmJiBkZWZpbmVkKF9fTlJfbGFuZGxvY2tfcmVzdHJpY3Rfc2VsZikKKyNkZWZpbmUgSEFW
RV9MQU5ETE9DSyAxCisjZW5kaWYKKyNlbmRpZgorCitib29sCitzYW5kYm94X3BhcnNlX3R5cGUo
Y29uc3QgY2hhciAqbmFtZSwgZW51bSBzYW5kYm94X3R5cGUgKnR5cGUpCit7CisgICAgaWYgKHN0
cmVxKG5hbWUsICJsYW5kbG9jayIpKQorICAgIHsKKyAgICAgICAgKnR5cGUgPSBTQU5EQk9YX0xB
TkRMT0NLOworICAgICAgICByZXR1cm4gdHJ1ZTsKKyAgICB9CisgICAgcmV0dXJuIGZhbHNlOwor
fQorCitjb25zdCBjaGFyICoKK3NhbmRib3hfdHlwZV9uYW1lKGVudW0gc2FuZGJveF90eXBlIHR5
cGUpCit7CisgICAgc3dpdGNoICh0eXBlKQorICAgIHsKKyAgICAgICAgY2FzZSBTQU5EQk9YX0xB
TkRMT0NLOgorICAgICAgICAgICAgcmV0dXJuICJsYW5kbG9jayI7CisKKyAgICAgICAgY2FzZSBT
QU5EQk9YX05PTkU6CisgICAgICAgIGRlZmF1bHQ6CisgICAgICAgICAgICByZXR1cm4gIm5vbmUi
OworICAgIH0KK30KKworYm9vbAorc2FuZGJveF90eXBlX3N1cHBvcnRlZChlbnVtIHNhbmRib3hf
dHlwZSB0eXBlKQoreworICAgIHN3aXRjaCAodHlwZSkKKyAgICB7CisgICAgICAgIGNhc2UgU0FO
REJPWF9OT05FOgorICAgICAgICAgICAgcmV0dXJuIHRydWU7CisKKyAgICAgICAgY2FzZSBTQU5E
Qk9YX0xBTkRMT0NLOgorI2lmZGVmIEhBVkVfTEFORExPQ0sKKyAgICAgICAgICAgIHJldHVybiB0
cnVlOworI2Vsc2UKKyAgICAgICAgICAgIHJldHVybiBmYWxzZTsKKyNlbmRpZgorCisgICAgICAg
IGRlZmF1bHQ6CisgICAgICAgICAgICByZXR1cm4gZmFsc2U7CisgICAgfQorfQorCit2b2lkCitz
YW5kYm94X3J1bGVzX2FkZChzdHJ1Y3Qgc2FuZGJveF9ydWxlcyAqcnVsZXMsIGNvbnN0IGNoYXIg
KnBhdGgsIHVuc2lnbmVkIGludCBmbGFncywKKyAgICAgICAgICAgICAgICAgIHN0cnVjdCBnY19h
cmVuYSAqZ2MpCit7CisgICAgaWYgKCFwYXRoKQorICAgIHsKKyAgICAgICAgcmV0dXJuOworICAg
IH0KKworICAgIGlmIChydWxlcy0+bGVuID09IHJ1bGVzLT5jYXBhY2l0eSkKKyAgICB7CisgICAg
ICAgIHNpemVfdCBjYXBhY2l0eSA9IHJ1bGVzLT5jYXBhY2l0eSA/IHJ1bGVzLT5jYXBhY2l0eSAq
IDIgOiAzMjsKKyAgICAgICAgc3RydWN0IHNhbmRib3hfcnVsZSAqZ3Jvd24gPSBnY19tYWxsb2Mo
Y2FwYWNpdHkgKiBzaXplb2YoKmdyb3duKSwgdHJ1ZSwgZ2MpOworICAgICAgICBpZiAocnVsZXMt
PmxlbikKKyAgICAgICAgeworICAgICAgICAgICAgbWVtY3B5KGdyb3duLCBydWxlcy0+cnVsZXMs
IHJ1bGVzLT5sZW4gKiBzaXplb2YoKmdyb3duKSk7CisgICAgICAgIH0KKyAgICAgICAgcnVsZXMt
PnJ1bGVzID0gZ3Jvd247CisgICAgICAgIHJ1bGVzLT5jYXBhY2l0eSA9IGNhcGFjaXR5OworICAg
IH0KKworICAgIHJ1bGVzLT5ydWxlc1tydWxlcy0+bGVuXS5wYXRoID0gcGF0aDsKKyAgICBydWxl
cy0+cnVsZXNbcnVsZXMtPmxlbl0uZmxhZ3MgPSBmbGFnczsKKyAgICBydWxlcy0+bGVuKys7Cit9
CisKKy8qKgorICogUmVhZCBhY2Nlc3MgZm9yIGZpbGVzIG5hbWVkIGJ5IG9wdGlvbnMuICBUaGV5
IGFyZSBtYXJrZWQgcmVwbGFjZWFibGUsCisgKiBiZWNhdXNlIHRoZXkgYXJlIGNvbW1vbmx5IHVw
ZGF0ZWQgYnkgd3JpdGluZyBhIG5ldyBmaWxlIGFuZCByZW5hbWluZyBpdAorICogb3ZlciB0aGUg
b2xkIG9uZTogYSByZW5ld2VkIENSTCwgY2VydGlmaWNhdGVzIHJlbmV3ZWQgYmVmb3JlIGEgU0lH
SFVQLAorICogb3IgdGhlIGNvbmZpZ3VyYXRpb24gZmlsZSBzYXZlZCBieSBhbiBlZGl0b3IuCisg
Ki8KKyNkZWZpbmUgT1BUSU9OX1JFQUQgKFNBTkRCT1hfUkVBRCB8IFNBTkRCT1hfUkVQTEFDRUFC
TEUpCisKKy8qKgorICogQWRkIGEgZmlsZSBuYW1lZCBieSBhbiBvcHRpb24sIHVubGVzcyBpdCB3
YXMgZ2l2ZW4gaW5saW5lIG9yIGFzICJzdGRpbiIKKyAqIChib3RoIGFyZSByZWFkIG9uY2UgYXQg
c3RhcnR1cCBhbmQgbmV2ZXIgYWdhaW4pLgorICovCitzdGF0aWMgdm9pZAorYWRkX29wdGlvbl9m
aWxlKHN0cnVjdCBzYW5kYm94X3J1bGVzICpydWxlcywgY29uc3QgY2hhciAqZmlsZSwgYm9vbCBp
c19pbmxpbmUsCisgICAgICAgICAgICAgICAgdW5zaWduZWQgaW50IGZsYWdzLCBzdHJ1Y3QgZ2Nf
YXJlbmEgKmdjKQoreworICAgIGlmIChmaWxlICYmICFpc19pbmxpbmUgJiYgIXN0cmVxKGZpbGUs
ICJzdGRpbiIpKQorICAgIHsKKyAgICAgICAgc2FuZGJveF9ydWxlc19hZGQocnVsZXMsIGZpbGUs
IGZsYWdzLCBnYyk7CisgICAgfQorfQorCitzdGF0aWMgdm9pZAorYWRkX2Nvbm5lY3Rpb25fZW50
cnkoc3RydWN0IHNhbmRib3hfcnVsZXMgKnJ1bGVzLCBjb25zdCBzdHJ1Y3QgY29ubmVjdGlvbl9l
bnRyeSAqY2UsCisgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZ2NfYXJlbmEgKmdjKQorewor
ICAgIC8qIHRscy1hdXRoL3Rscy1jcnlwdCBrZXlzIGFyZSByZWFkIGFnYWluIG9uIFNJR0hVUCAq
LworICAgIGFkZF9vcHRpb25fZmlsZShydWxlcywgY2UtPnRsc19hdXRoX2ZpbGUsIGNlLT50bHNf
YXV0aF9maWxlX2lubGluZSwgT1BUSU9OX1JFQUQsIGdjKTsKKyAgICBhZGRfb3B0aW9uX2ZpbGUo
cnVsZXMsIGNlLT50bHNfY3J5cHRfZmlsZSwgY2UtPnRsc19jcnlwdF9maWxlX2lubGluZSwgT1BU
SU9OX1JFQUQsIGdjKTsKKyAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMsIGNlLT50bHNfY3J5cHRf
djJfZmlsZSwgY2UtPnRsc19jcnlwdF92Ml9maWxlX2lubGluZSwgT1BUSU9OX1JFQUQsCisgICAg
ICAgICAgICAgICAgICAgIGdjKTsKKworICAgIC8qIHByb3h5IGNyZWRlbnRpYWxzIGFyZSByZWFk
IG9uIGV2ZXJ5IChyZSljb25uZWN0ICovCisgICAgaWYgKGNlLT5odHRwX3Byb3h5X29wdGlvbnMp
CisgICAgeworICAgICAgICBjb25zdCBzdHJ1Y3QgaHR0cF9wcm94eV9vcHRpb25zICpocG8gPSBj
ZS0+aHR0cF9wcm94eV9vcHRpb25zOworICAgICAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMsIGhw
by0+YXV0aF9maWxlLCBmYWxzZSwgT1BUSU9OX1JFQUQsIGdjKTsKKyAgICAgICAgYWRkX29wdGlv
bl9maWxlKHJ1bGVzLCBocG8tPmF1dGhfZmlsZV91cCwgaHBvLT5pbmxpbmVfY3JlZHMsIE9QVElP
Tl9SRUFELCBnYyk7CisgICAgfQorICAgIGFkZF9vcHRpb25fZmlsZShydWxlcywgY2UtPnNvY2tz
X3Byb3h5X2F1dGhmaWxlLCBmYWxzZSwgT1BUSU9OX1JFQUQsIGdjKTsKK30KKworI2lmZGVmIFRB
UkdFVF9MSU5VWAorLyoqCisgKiBTeXN0ZW0gZmlsZXMgYW5kIGRldmljZSBub2RlcyBPcGVuVlBO
IG9yIHRoZSBDIGxpYnJhcnkgbWF5IG9wZW4gYWZ0ZXIKKyAqIGluaXRpYWxpemF0aW9uLiAgU2hh
cmVkIGxpYnJhcmllcyBhcmUgcmVhZGFibGUgc28gdGhhdCBOU1MgbW9kdWxlcyBhbmQKKyAqIE9w
ZW5TU0wgcHJvdmlkZXJzIGNhbiBzdGlsbCBiZSBsb2FkZWQgb24gZmlyc3QgdXNlLgorICovCitz
dGF0aWMgY29uc3Qgc3RydWN0IHNhbmRib3hfcnVsZSBsaW51eF9zeXN0ZW1fcnVsZXNbXSA9IHsK
KyAgICAvKiBuYW1lIHJlc29sdXRpb24sIG5lZWRlZCB0byByZS1yZXNvbHZlIC0tcmVtb3RlIG9u
IHJlY29ubmVjdCAqLworICAgIHsgIi9ldGMvcmVzb2x2LmNvbmYiLCBTQU5EQk9YX1JFQUQgfCBT
QU5EQk9YX1JFUExBQ0VBQkxFIH0sCisgICAgeyAiL2V0Yy9ob3N0cyIsIFNBTkRCT1hfUkVBRCB8
IFNBTkRCT1hfUkVQTEFDRUFCTEUgfSwKKyAgICB7ICIvZXRjL25zc3dpdGNoLmNvbmYiLCBTQU5E
Qk9YX1JFQUQgfSwKKyAgICB7ICIvZXRjL2hvc3QuY29uZiIsIFNBTkRCT1hfUkVBRCB9LAorICAg
IHsgIi9ldGMvZ2FpLmNvbmYiLCBTQU5EQk9YX1JFQUQgfSwKKyAgICB7ICIvZXRjL3NlcnZpY2Vz
IiwgU0FOREJPWF9SRUFEIH0sCisgICAgLyogdGltZSB6b25lLCBmb3IgbG9nIHRpbWVzdGFtcHMg
Ki8KKyAgICB7ICIvZXRjL2xvY2FsdGltZSIsIFNBTkRCT1hfUkVBRCB9LAorICAgIHsgIi91c3Iv
c2hhcmUvem9uZWluZm8iLCBTQU5EQk9YX1JFQUQgfSwKKyAgICAvKiBkeW5hbWljIGxvYWRlciBh
bmQgbGlicmFyaWVzICovCisgICAgeyAiL2V0Yy9sZC5zby5jYWNoZSIsIFNBTkRCT1hfUkVBRCB9
LAorICAgIHsgIi9saWIiLCBTQU5EQk9YX1JFQUQgfSwKKyAgICB7ICIvbGliNjQiLCBTQU5EQk9Y
X1JFQUQgfSwKKyAgICB7ICIvdXNyL2xpYiIsIFNBTkRCT1hfUkVBRCB9LAorICAgIHsgIi91c3Iv
bGliNjQiLCBTQU5EQk9YX1JFQUQgfSwKKyAgICAvKiBkZXZpY2Ugbm9kZXM7IHRoZSB0dW4gZGV2
aWNlIGlzIHJlb3BlbmVkIG9uIHJlc3RhcnRzIHdpdGhvdXQKKyAgICAgKiAtLXBlcnNpc3QtdHVu
IHdoZW4gcnVubmluZyBhcyByb290LiAgL2Rldi90dHkgaXMgZGVsaWJlcmF0ZWx5IG5vdAorICAg
ICAqIGluY2x1ZGVkLCBhcyB3cml0ZSBhbmQgaW9jdGwgYWNjZXNzIHRvIHRoZSBjb250cm9sbGlu
ZyB0ZXJtaW5hbAorICAgICAqIHdvdWxkIGFsbG93IGlucHV0IGluamVjdGlvbiAoVElPQ1NUSSkg
b3V0c2lkZSB0aGUgc2FuZGJveC4gKi8KKyAgICB7ICIvZGV2L251bGwiLCBTQU5EQk9YX0RFVklD
RSB9LAorICAgIHsgIi9kZXYvcmFuZG9tIiwgU0FOREJPWF9SRUFEIH0sCisgICAgeyAiL2Rldi91
cmFuZG9tIiwgU0FOREJPWF9SRUFEIH0sCisgICAgeyAiL2Rldi9uZXQvdHVuIiwgU0FOREJPWF9E
RVZJQ0UgfSwKKyAgICAvKiBjaGVja2VkIGJ5IERDTyB3aGVuIG9wdGlvbnMgYXJlIHJlLWV2YWx1
YXRlZCBvbiBTSUdIVVAgKi8KKyAgICB7ICIvc3lzL21vZHVsZS9vdnBuIiwgU0FOREJPWF9SRUFE
IH0sCit9OworI2VuZGlmCisKK3ZvaWQKK3NhbmRib3hfYnVpbGRfcnVsZXMoY29uc3Qgc3RydWN0
IG9wdGlvbnMgKm8sIHN0cnVjdCBzYW5kYm94X3J1bGVzICpydWxlcywgc3RydWN0IGdjX2FyZW5h
ICpnYykKK3sKKyAgICAvKiBTSUdIVVAgcmUtcmVhZHMgdGhlIGNvbmZpZ3VyYXRpb24gZmlsZSAq
LworICAgIGFkZF9vcHRpb25fZmlsZShydWxlcywgby0+Y29uZmlnLCBmYWxzZSwgT1BUSU9OX1JF
QUQsIGdjKTsKKworICAgIC8qIFRMUyBtYXRlcmlhbCwgcmVhZCBhZ2FpbiBvbiBTSUdIVVAgKi8K
KyAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMsIG8tPmNhX2ZpbGUsIG8tPmNhX2ZpbGVfaW5saW5l
LCBPUFRJT05fUkVBRCwgZ2MpOworICAgIGFkZF9vcHRpb25fZmlsZShydWxlcywgby0+Y2FfcGF0
aCwgZmFsc2UsIE9QVElPTl9SRUFELCBnYyk7CisgICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBv
LT5kaF9maWxlLCBvLT5kaF9maWxlX2lubGluZSwgT1BUSU9OX1JFQUQsIGdjKTsKKyAgICBhZGRf
b3B0aW9uX2ZpbGUocnVsZXMsIG8tPmNlcnRfZmlsZSwgby0+Y2VydF9maWxlX2lubGluZSwgT1BU
SU9OX1JFQUQsIGdjKTsKKyAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMsIG8tPmV4dHJhX2NlcnRz
X2ZpbGUsIG8tPmV4dHJhX2NlcnRzX2ZpbGVfaW5saW5lLCBPUFRJT05fUkVBRCwgZ2MpOworICAg
IGFkZF9vcHRpb25fZmlsZShydWxlcywgby0+cHJpdl9rZXlfZmlsZSwgby0+cHJpdl9rZXlfZmls
ZV9pbmxpbmUsIE9QVElPTl9SRUFELCBnYyk7CisgICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBv
LT5wa2NzMTJfZmlsZSwgby0+cGtjczEyX2ZpbGVfaW5saW5lLCBPUFRJT05fUkVBRCwgZ2MpOwor
ICAgIGFkZF9vcHRpb25fZmlsZShydWxlcywgby0+a2V5X3Bhc3NfZmlsZSwgZmFsc2UsIE9QVElP
Tl9SRUFELCBnYyk7CisgICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBvLT50bHNfYXV0aF9maWxl
LCBvLT50bHNfYXV0aF9maWxlX2lubGluZSwgT1BUSU9OX1JFQUQsIGdjKTsKKyAgICBhZGRfb3B0
aW9uX2ZpbGUocnVsZXMsIG8tPnRsc19jcnlwdF9maWxlLCBvLT50bHNfY3J5cHRfZmlsZV9pbmxp
bmUsIE9QVElPTl9SRUFELCBnYyk7CisgICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBvLT50bHNf
Y3J5cHRfdjJfZmlsZSwgby0+dGxzX2NyeXB0X3YyX2ZpbGVfaW5saW5lLCBPUFRJT05fUkVBRCwg
Z2MpOworCisgICAgLyogdGhlIENSTCBmaWxlIChvciBkaXJlY3Rvcnkgd2l0aCAtLWNybC12ZXJp
ZnkgZGlyKSBpcyBjaGVja2VkIGZvcgorICAgICAqIGNoYW5nZXMgYW5kIHJlbG9hZGVkIGR1cmlu
ZyBUTFMgaGFuZHNoYWtlcyAqLworICAgIGFkZF9vcHRpb25fZmlsZShydWxlcywgby0+Y3JsX2Zp
bGUsIG8tPmNybF9maWxlX2lubGluZSwgT1BUSU9OX1JFQUQsIGdjKTsKKworICAgIC8qIGNyZWRl
bnRpYWxzIHJlYWQgb24gZXZlcnkgKHJlKWNvbm5lY3Qgb3IgcmVzdGFydCAqLworICAgIGFkZF9v
cHRpb25fZmlsZShydWxlcywgby0+YXV0aF91c2VyX3Bhc3NfZmlsZSwgby0+YXV0aF91c2VyX3Bh
c3NfZmlsZV9pbmxpbmUsIE9QVElPTl9SRUFELAorICAgICAgICAgICAgICAgICAgICBnYyk7Cisg
ICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBvLT5hdXRoX3Rva2VuX3NlY3JldF9maWxlLCBvLT5h
dXRoX3Rva2VuX3NlY3JldF9maWxlX2lubGluZSwKKyAgICAgICAgICAgICAgICAgICAgT1BUSU9O
X1JFQUQsIGdjKTsKKyNpZmRlZiBFTkFCTEVfTUFOQUdFTUVOVAorICAgIGFkZF9vcHRpb25fZmls
ZShydWxlcywgby0+bWFuYWdlbWVudF91c2VyX3Bhc3MsIGZhbHNlLCBPUFRJT05fUkVBRCwgZ2Mp
OworI2VuZGlmCisKKyAgICBpZiAoby0+Y29ubmVjdGlvbl9saXN0KQorICAgIHsKKyAgICAgICAg
Zm9yIChpbnQgaSA9IDA7IGkgPCBvLT5jb25uZWN0aW9uX2xpc3QtPmxlbjsgKytpKQorICAgICAg
ICB7CisgICAgICAgICAgICBhZGRfY29ubmVjdGlvbl9lbnRyeShydWxlcywgby0+Y29ubmVjdGlv
bl9saXN0LT5hcnJheVtpXSwgZ2MpOworICAgICAgICB9CisgICAgfQorICAgIGVsc2UKKyAgICB7
CisgICAgICAgIGFkZF9jb25uZWN0aW9uX2VudHJ5KHJ1bGVzLCAmby0+Y2UsIGdjKTsKKyAgICB9
CisKKyAgICAvKiBzZXJ2ZXI6IHBlci1jbGllbnQgY29uZmlndXJhdGlvbiBmaWxlcyBhcmUgcmVh
ZCBvbiBlYWNoIGNvbm5lY3QgKi8KKyAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMsIG8tPmNsaWVu
dF9jb25maWdfZGlyLCBmYWxzZSwgT1BUSU9OX1JFQUQsIGdjKTsKKworICAgIC8qIGZpbGVzIHJl
d3JpdHRlbiBwZXJpb2RpY2FsbHksIGFuZCByZWNyZWF0ZWQgb24gU0lHSFVQICovCisgICAgYWRk
X29wdGlvbl9maWxlKHJ1bGVzLCBvLT5zdGF0dXNfZmlsZSwgZmFsc2UsIFNBTkRCT1hfUkVBRCB8
IFNBTkRCT1hfV1JJVEUsIGdjKTsKKyAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMsIG8tPmlmY29u
ZmlnX3Bvb2xfcGVyc2lzdF9maWxlbmFtZSwgZmFsc2UsCisgICAgICAgICAgICAgICAgICAgIFNB
TkRCT1hfUkVBRCB8IFNBTkRCT1hfV1JJVEUsIGdjKTsKKworICAgIC8qIGRpcmVjdG9yaWVzIGlu
IHdoaWNoIE9wZW5WUE4gY3JlYXRlcyBhbmQgcmVtb3ZlcyBmaWxlcyAqLworICAgIGFkZF9vcHRp
b25fZmlsZShydWxlcywgby0+dG1wX2RpciwgZmFsc2UsIFNBTkRCT1hfQ1JFQVRFLCBnYyk7Cisg
ICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBvLT50bHNfZXhwb3J0X3BlZXJfY2VydF9kaXIsIGZh
bHNlLCBTQU5EQk9YX0NSRUFURSwgZ2MpOworI2lmIFBPUlRfU0hBUkUKKyAgICBhZGRfb3B0aW9u
X2ZpbGUocnVsZXMsIG8tPnBvcnRfc2hhcmVfam91cm5hbF9kaXIsIGZhbHNlLCBTQU5EQk9YX0NS
RUFURSwgZ2MpOworI2VuZGlmCisKKyNpZmRlZiBUQVJHRVRfTElOVVgKKyAgICBmb3IgKHNpemVf
dCBpID0gMDsgaSA8IFNJWkUobGludXhfc3lzdGVtX3J1bGVzKTsgKytpKQorICAgIHsKKyAgICAg
ICAgc2FuZGJveF9ydWxlc19hZGQocnVsZXMsIGxpbnV4X3N5c3RlbV9ydWxlc1tpXS5wYXRoLCBs
aW51eF9zeXN0ZW1fcnVsZXNbaV0uZmxhZ3MsIGdjKTsKKyAgICB9CisjZW5kaWYKK30KKworI2lm
ZGVmIEhBVkVfTEFORExPQ0sKKworc3RhdGljIGlubGluZSBpbnQKK2xhbmRsb2NrX2NyZWF0ZV9y
dWxlc2V0KGNvbnN0IHN0cnVjdCBsYW5kbG9ja19ydWxlc2V0X2F0dHIgKmF0dHIsIHNpemVfdCBz
aXplLCB1aW50MzJfdCBmbGFncykKK3sKKyAgICByZXR1cm4gKGludClzeXNjYWxsKF9fTlJfbGFu
ZGxvY2tfY3JlYXRlX3J1bGVzZXQsIGF0dHIsIHNpemUsIGZsYWdzKTsKK30KKworc3RhdGljIGlu
bGluZSBpbnQKK2xhbmRsb2NrX2FkZF9ydWxlKGludCBydWxlc2V0X2ZkLCBlbnVtIGxhbmRsb2Nr
X3J1bGVfdHlwZSB0eXBlLCBjb25zdCB2b2lkICphdHRyLAorICAgICAgICAgICAgICAgICAgdWlu
dDMyX3QgZmxhZ3MpCit7CisgICAgcmV0dXJuIChpbnQpc3lzY2FsbChfX05SX2xhbmRsb2NrX2Fk
ZF9ydWxlLCBydWxlc2V0X2ZkLCB0eXBlLCBhdHRyLCBmbGFncyk7Cit9CisKK3N0YXRpYyBpbmxp
bmUgaW50CitsYW5kbG9ja19yZXN0cmljdF9zZWxmKGludCBydWxlc2V0X2ZkLCB1aW50MzJfdCBm
bGFncykKK3sKKyAgICByZXR1cm4gKGludClzeXNjYWxsKF9fTlJfbGFuZGxvY2tfcmVzdHJpY3Rf
c2VsZiwgcnVsZXNldF9mZCwgZmxhZ3MpOworfQorCisvKioKKyAqIEFsbCBmaWxlc3lzdGVtIHJp
Z2h0cyBrbm93biB0byB0aGUgZ2l2ZW4gTGFuZGxvY2sgQUJJIHZlcnNpb24uICBIYW5kbGluZwor
ICogZXZlcnkgcmlnaHQgd2Uga25vdyBvZiBtZWFucyBhbnl0aGluZyBub3QgZXhwbGljaXRseSBh
bGxvd2VkIGlzIGRlbmllZC4KKyAqLworc3RhdGljIHVpbnQ2NF90CitsYW5kbG9ja19oYW5kbGVk
X2ZzKGludCBhYmkpCit7CisgICAgdWludDY0X3QgYWNjZXNzID0gTEFORExPQ0tfQUNDRVNTX0ZT
X0VYRUNVVEUgfCBMQU5ETE9DS19BQ0NFU1NfRlNfV1JJVEVfRklMRQorICAgICAgICAgICAgICAg
ICAgICAgIHwgTEFORExPQ0tfQUNDRVNTX0ZTX1JFQURfRklMRSB8IExBTkRMT0NLX0FDQ0VTU19G
U19SRUFEX0RJUgorICAgICAgICAgICAgICAgICAgICAgIHwgTEFORExPQ0tfQUNDRVNTX0ZTX1JF
TU9WRV9ESVIgfCBMQU5ETE9DS19BQ0NFU1NfRlNfUkVNT1ZFX0ZJTEUKKyAgICAgICAgICAgICAg
ICAgICAgICB8IExBTkRMT0NLX0FDQ0VTU19GU19NQUtFX0NIQVIgfCBMQU5ETE9DS19BQ0NFU1Nf
RlNfTUFLRV9ESVIKKyAgICAgICAgICAgICAgICAgICAgICB8IExBTkRMT0NLX0FDQ0VTU19GU19N
QUtFX1JFRyB8IExBTkRMT0NLX0FDQ0VTU19GU19NQUtFX1NPQ0sKKyAgICAgICAgICAgICAgICAg
ICAgICB8IExBTkRMT0NLX0FDQ0VTU19GU19NQUtFX0ZJRk8gfCBMQU5ETE9DS19BQ0NFU1NfRlNf
TUFLRV9CTE9DSworICAgICAgICAgICAgICAgICAgICAgIHwgTEFORExPQ0tfQUNDRVNTX0ZTX01B
S0VfU1lNOworI2lmZGVmIExBTkRMT0NLX0FDQ0VTU19GU19SRUZFUgorICAgIGlmIChhYmkgPj0g
MikKKyAgICB7CisgICAgICAgIGFjY2VzcyB8PSBMQU5ETE9DS19BQ0NFU1NfRlNfUkVGRVI7Cisg
ICAgfQorI2VuZGlmCisjaWZkZWYgTEFORExPQ0tfQUNDRVNTX0ZTX1RSVU5DQVRFCisgICAgaWYg
KGFiaSA+PSAzKQorICAgIHsKKyAgICAgICAgYWNjZXNzIHw9IExBTkRMT0NLX0FDQ0VTU19GU19U
UlVOQ0FURTsKKyAgICB9CisjZW5kaWYKKyNpZmRlZiBMQU5ETE9DS19BQ0NFU1NfRlNfSU9DVExf
REVWCisgICAgaWYgKGFiaSA+PSA1KQorICAgIHsKKyAgICAgICAgYWNjZXNzIHw9IExBTkRMT0NL
X0FDQ0VTU19GU19JT0NUTF9ERVY7CisgICAgfQorI2VuZGlmCisgICAgcmV0dXJuIGFjY2VzczsK
K30KKworLyoqIFJpZ2h0cyB0aGF0IExhbmRsb2NrIGFjY2VwdHMgb24gYSBydWxlIGZvciBhIG5v
bi1kaXJlY3RvcnkgKi8KK3N0YXRpYyB1aW50NjRfdAorbGFuZGxvY2tfZmlsZV9yaWdodHModm9p
ZCkKK3sKKyAgICB1aW50NjRfdCBhY2Nlc3MgPSBMQU5ETE9DS19BQ0NFU1NfRlNfRVhFQ1VURSB8
IExBTkRMT0NLX0FDQ0VTU19GU19XUklURV9GSUxFCisgICAgICAgICAgICAgICAgICAgICAgfCBM
QU5ETE9DS19BQ0NFU1NfRlNfUkVBRF9GSUxFOworI2lmZGVmIExBTkRMT0NLX0FDQ0VTU19GU19U
UlVOQ0FURQorICAgIGFjY2VzcyB8PSBMQU5ETE9DS19BQ0NFU1NfRlNfVFJVTkNBVEU7CisjZW5k
aWYKKyNpZmRlZiBMQU5ETE9DS19BQ0NFU1NfRlNfSU9DVExfREVWCisgICAgYWNjZXNzIHw9IExB
TkRMT0NLX0FDQ0VTU19GU19JT0NUTF9ERVY7CisjZW5kaWYKKyAgICByZXR1cm4gYWNjZXNzOwor
fQorCitzdGF0aWMgdWludDY0X3QKK2xhbmRsb2NrX3RydW5jYXRlKHZvaWQpCit7CisjaWZkZWYg
TEFORExPQ0tfQUNDRVNTX0ZTX1RSVU5DQVRFCisgICAgcmV0dXJuIExBTkRMT0NLX0FDQ0VTU19G
U19UUlVOQ0FURTsKKyNlbHNlCisgICAgcmV0dXJuIDA7CisjZW5kaWYKK30KKworLyoqIE1hcCBh
YnN0cmFjdCBzYW5kYm94IGZsYWdzIHRvIExhbmRsb2NrIGZpbGVzeXN0ZW0gcmlnaHRzICovCitz
dGF0aWMgdWludDY0X3QKK2xhbmRsb2NrX3JpZ2h0cyh1bnNpZ25lZCBpbnQgZmxhZ3MpCit7Cisg
ICAgdWludDY0X3QgYWNjZXNzID0gMDsKKworICAgIGlmIChmbGFncyAmIFNBTkRCT1hfUkVBRCkK
KyAgICB7CisgICAgICAgIGFjY2VzcyB8PSBMQU5ETE9DS19BQ0NFU1NfRlNfUkVBRF9GSUxFIHwg
TEFORExPQ0tfQUNDRVNTX0ZTX1JFQURfRElSOworICAgIH0KKyAgICBpZiAoZmxhZ3MgJiBTQU5E
Qk9YX1dSSVRFKQorICAgIHsKKyAgICAgICAgYWNjZXNzIHw9IExBTkRMT0NLX0FDQ0VTU19GU19X
UklURV9GSUxFIHwgbGFuZGxvY2tfdHJ1bmNhdGUoKTsKKyAgICB9CisgICAgaWYgKGZsYWdzICYg
U0FOREJPWF9DUkVBVEUpCisgICAgeworICAgICAgICBhY2Nlc3MgfD0gTEFORExPQ0tfQUNDRVNT
X0ZTX1JFQURfRklMRSB8IExBTkRMT0NLX0FDQ0VTU19GU19SRUFEX0RJUgorICAgICAgICAgICAg
ICAgICAgfCBMQU5ETE9DS19BQ0NFU1NfRlNfV1JJVEVfRklMRSB8IGxhbmRsb2NrX3RydW5jYXRl
KCkKKyAgICAgICAgICAgICAgICAgIHwgTEFORExPQ0tfQUNDRVNTX0ZTX01BS0VfUkVHIHwgTEFO
RExPQ0tfQUNDRVNTX0ZTX1JFTU9WRV9GSUxFOworICAgIH0KKyAgICBpZiAoZmxhZ3MgJiBTQU5E
Qk9YX0RFVklDRSkKKyAgICB7CisgICAgICAgIGFjY2VzcyB8PSBMQU5ETE9DS19BQ0NFU1NfRlNf
UkVBRF9GSUxFIHwgTEFORExPQ0tfQUNDRVNTX0ZTX1dSSVRFX0ZJTEUKKyAgICAgICAgICAgICAg
ICAgIHwgbGFuZGxvY2tfdHJ1bmNhdGUoKTsKKyNpZmRlZiBMQU5ETE9DS19BQ0NFU1NfRlNfSU9D
VExfREVWCisgICAgICAgIGFjY2VzcyB8PSBMQU5ETE9DS19BQ0NFU1NfRlNfSU9DVExfREVWOwor
I2VuZGlmCisgICAgfQorICAgIHJldHVybiBhY2Nlc3M7Cit9CisKKy8qKgorICogRm9yIGEgZmls
ZSB0aGF0IG1heSBiZSByZXBsYWNlZCBieSByZW5hbWUsIHJldHVybiB0aGUgZGlyZWN0b3J5IHRo
YXQKKyAqIGhvbGRzIHRoZSByZWFsIGZpbGUgKGFmdGVyIHJlc29sdmluZyBzeW1ib2xpYyBsaW5r
cyksIHVubGVzcyB0aGF0IGlzCisgKiAvIG9yIC9ldGM7IG90aGVyd2lzZSByZXR1cm4gXGMgcGF0
aC4KKyAqLworc3RhdGljIGNvbnN0IGNoYXIgKgorcmVwbGFjZWFibGVfdGFyZ2V0KGNvbnN0IGNo
YXIgKnBhdGgsIGNoYXIgKmJ1Ziwgc2l6ZV90IHNpemUpCit7CisgICAgY2hhciByZWFsW1BBVEhf
TUFYXTsKKyAgICBpZiAoIXJlYWxwYXRoKHBhdGgsIHJlYWwpKQorICAgIHsKKyAgICAgICAgcmV0
dXJuIHBhdGg7CisgICAgfQorICAgIGNoYXIgKnNsYXNoID0gc3RycmNocihyZWFsLCAnLycpOwor
ICAgIGlmICghc2xhc2ggfHwgc2xhc2ggPT0gcmVhbCkKKyAgICB7CisgICAgICAgIHJldHVybiBw
YXRoOworICAgIH0KKyAgICAqc2xhc2ggPSAnXDAnOworICAgIHNpemVfdCBsZW4gPSBzdHJsZW4o
cmVhbCk7CisgICAgaWYgKHN0cmVxKHJlYWwsICIvZXRjIikgfHwgbGVuID49IHNpemUpCisgICAg
eworICAgICAgICByZXR1cm4gcGF0aDsKKyAgICB9CisgICAgbWVtY3B5KGJ1ZiwgcmVhbCwgbGVu
ICsgMSk7CisgICAgcmV0dXJuIGJ1ZjsKK30KKworLyoqCisgKiBPcGVuIFxjIHBhdGggd2l0aCBP
X1BBVEggYW5kIHN0YXQgaXQuICBSZXR1cm4gdGhlIGRlc2NyaXB0b3IsIG9yIC0xCisgKiBhZnRl
ciBsb2dnaW5nIHdoeSB0aGUgcGF0aCBpcyBza2lwcGVkLgorICovCitzdGF0aWMgaW50CitvcGVu
X3J1bGVfcGF0aChjb25zdCBjaGFyICpwYXRoLCBzdHJ1Y3Qgc3RhdCAqc3QpCit7CisgICAgaW50
IGZkID0gb3BlbihwYXRoLCBPX1BBVEggfCBPX0NMT0VYRUMpOworICAgIGlmIChmZCA8IDApCisg
ICAgeworICAgICAgICBtc2coRF9MT1csICJTYW5kYm94OiBza2lwcGluZyAnJXMnOiAlcyIsIHBh
dGgsIHN0cmVycm9yKGVycm5vKSk7CisgICAgICAgIHJldHVybiAtMTsKKyAgICB9CisgICAgaWYg
KGZzdGF0KGZkLCBzdCkgIT0gMCkKKyAgICB7CisgICAgICAgIG1zZyhEX0xPVywgIlNhbmRib3g6
IHNraXBwaW5nICclcyc6ICVzIiwgcGF0aCwgc3RyZXJyb3IoZXJybm8pKTsKKyAgICAgICAgY2xv
c2UoZmQpOworICAgICAgICByZXR1cm4gLTE7CisgICAgfQorICAgIHJldHVybiBmZDsKK30KKwor
LyoqIEFkZCBvbmUgcnVsZSB0byB0aGUgcnVsZXNldCwgcmV0dXJuIHRydWUgaWYgaXQgd2FzIGFk
ZGVkICovCitzdGF0aWMgYm9vbAorbGFuZGxvY2tfYWRkX3BhdGgoaW50IHJ1bGVzZXRfZmQsIGNv
bnN0IHN0cnVjdCBzYW5kYm94X3J1bGUgKnJ1bGUsIHVpbnQ2NF90IGhhbmRsZWQpCit7CisgICAg
Y2hhciBkaXJidWZbUEFUSF9NQVhdOworICAgIGNvbnN0IGNoYXIgKnBhdGggPSBydWxlLT5wYXRo
OworICAgIHN0cnVjdCBzdGF0IHN0OworCisgICAgaW50IGZkID0gb3Blbl9ydWxlX3BhdGgocGF0
aCwgJnN0KTsKKyAgICBpZiAoZmQgPCAwKQorICAgIHsKKyAgICAgICAgcmV0dXJuIGZhbHNlOwor
ICAgIH0KKworICAgIC8qIG9ubHkgZmlsZXMgY2FuIGJlIHJlcGxhY2VkOyBhIGRpcmVjdG9yeSBy
dWxlIGFscmVhZHkgY292ZXJzIG5ldyBmaWxlcyAqLworICAgIGlmICgocnVsZS0+ZmxhZ3MgJiBT
QU5EQk9YX1JFUExBQ0VBQkxFKSAmJiAhU19JU0RJUihzdC5zdF9tb2RlKSkKKyAgICB7CisgICAg
ICAgIGNvbnN0IGNoYXIgKmRpciA9IHJlcGxhY2VhYmxlX3RhcmdldChwYXRoLCBkaXJidWYsIHNp
emVvZihkaXJidWYpKTsKKyAgICAgICAgaWYgKGRpciAhPSBwYXRoKQorICAgICAgICB7CisgICAg
ICAgICAgICBjbG9zZShmZCk7CisgICAgICAgICAgICBwYXRoID0gZGlyOworICAgICAgICAgICAg
ZmQgPSBvcGVuX3J1bGVfcGF0aChwYXRoLCAmc3QpOworICAgICAgICAgICAgaWYgKGZkIDwgMCkK
KyAgICAgICAgICAgIHsKKyAgICAgICAgICAgICAgICByZXR1cm4gZmFsc2U7CisgICAgICAgICAg
ICB9CisgICAgICAgIH0KKyAgICB9CisKKyAgICBzdHJ1Y3QgbGFuZGxvY2tfcGF0aF9iZW5lYXRo
X2F0dHIgYXR0ciA9IHsKKyAgICAgICAgLmFsbG93ZWRfYWNjZXNzID0gbGFuZGxvY2tfcmlnaHRz
KHJ1bGUtPmZsYWdzKSAmIGhhbmRsZWQsCisgICAgICAgIC5wYXJlbnRfZmQgPSBmZCwKKyAgICB9
OworICAgIGlmICghU19JU0RJUihzdC5zdF9tb2RlKSkKKyAgICB7CisgICAgICAgIGF0dHIuYWxs
b3dlZF9hY2Nlc3MgJj0gbGFuZGxvY2tfZmlsZV9yaWdodHMoKTsKKyAgICB9CisKKyAgICBib29s
IGFkZGVkID0gZmFsc2U7CisgICAgaWYgKGF0dHIuYWxsb3dlZF9hY2Nlc3MgPT0gMCkKKyAgICB7
CisgICAgICAgIG1zZyhEX0xPVywgIlNhbmRib3g6IHNraXBwaW5nICclcyc6IG5vIGFwcGxpY2Fi
bGUgYWNjZXNzIHJpZ2h0cyIsIHBhdGgpOworICAgIH0KKyAgICBlbHNlIGlmIChsYW5kbG9ja19h
ZGRfcnVsZShydWxlc2V0X2ZkLCBMQU5ETE9DS19SVUxFX1BBVEhfQkVORUFUSCwgJmF0dHIsIDAp
ICE9IDApCisgICAgeworICAgICAgICBtc2coRF9MT1csICJTYW5kYm94OiBza2lwcGluZyAnJXMn
OiBhZGRpbmcgTGFuZGxvY2sgcnVsZSBmYWlsZWQ6ICVzIiwgcGF0aCwKKyAgICAgICAgICAgIHN0
cmVycm9yKGVycm5vKSk7CisgICAgfQorICAgIGVsc2UKKyAgICB7CisgICAgICAgIG1zZyhEX0xP
VywgIlNhbmRib3g6IGFsbG93aW5nICclcycgKGZsYWdzIDB4JXgpIiwgcGF0aCwgcnVsZS0+Zmxh
Z3MpOworICAgICAgICBhZGRlZCA9IHRydWU7CisgICAgfQorCisgICAgY2xvc2UoZmQpOworICAg
IHJldHVybiBhZGRlZDsKK30KKworaW50CitzYW5kYm94X2xhbmRsb2NrX3Jlc3RyaWN0KGNvbnN0
IHN0cnVjdCBzYW5kYm94X3J1bGVzICpydWxlcywgbXNnbHZsX3QgbXNnbGV2ZWwpCit7CisgICAg
aW50IGFiaSA9IGxhbmRsb2NrX2NyZWF0ZV9ydWxlc2V0KE5VTEwsIDAsIExBTkRMT0NLX0NSRUFU
RV9SVUxFU0VUX1ZFUlNJT04pOworICAgIGlmIChhYmkgPCAwKQorICAgIHsKKyAgICAgICAgbXNn
KG1zZ2xldmVsLCAiU2FuZGJveDogTGFuZGxvY2sgaXMgbm90IGF2YWlsYWJsZSBpbiB0aGUgcnVu
bmluZyBrZXJuZWwgKCVzKS4gIgorICAgICAgICAgICAgICAgICAgICAgICJJdCBuZWVkcyBMaW51
eCA1LjEzIG9yIGxhdGVyIHdpdGggTGFuZGxvY2sgZW5hYmxlZCwgIgorICAgICAgICAgICAgICAg
ICAgICAgICJzZWUgdGhlIGxzbT0ga2VybmVsIHBhcmFtZXRlci4iLAorICAgICAgICAgICAgc3Ry
ZXJyb3IoZXJybm8pKTsKKyAgICAgICAgcmV0dXJuIC0xOworICAgIH0KKworICAgIGNvbnN0IHVp
bnQ2NF90IGhhbmRsZWQgPSBsYW5kbG9ja19oYW5kbGVkX2ZzKGFiaSk7CisgICAgc3RydWN0IGxh
bmRsb2NrX3J1bGVzZXRfYXR0ciBydWxlc2V0X2F0dHIgPSB7CisgICAgICAgIC5oYW5kbGVkX2Fj
Y2Vzc19mcyA9IGhhbmRsZWQsCisgICAgfTsKKworICAgIGludCBydWxlc2V0X2ZkID0gbGFuZGxv
Y2tfY3JlYXRlX3J1bGVzZXQoJnJ1bGVzZXRfYXR0ciwgc2l6ZW9mKHJ1bGVzZXRfYXR0ciksIDAp
OworICAgIGlmIChydWxlc2V0X2ZkIDwgMCkKKyAgICB7CisgICAgICAgIG1zZyhtc2dsZXZlbCwg
IlNhbmRib3g6IGNyZWF0aW5nIExhbmRsb2NrIHJ1bGVzZXQgZmFpbGVkOiAlcyIsIHN0cmVycm9y
KGVycm5vKSk7CisgICAgICAgIHJldHVybiAtMTsKKyAgICB9CisKKyAgICBzaXplX3QgYWRkZWQg
PSAwOworICAgIGZvciAoc2l6ZV90IGkgPSAwOyBpIDwgcnVsZXMtPmxlbjsgKytpKQorICAgIHsK
KyAgICAgICAgaWYgKGxhbmRsb2NrX2FkZF9wYXRoKHJ1bGVzZXRfZmQsICZydWxlcy0+cnVsZXNb
aV0sIGhhbmRsZWQpKQorICAgICAgICB7CisgICAgICAgICAgICBhZGRlZCsrOworICAgICAgICB9
CisgICAgfQorCisgICAgLyogcmVxdWlyZWQgZm9yIGFuIHVucHJpdmlsZWdlZCBwcm9jZXNzOyBh
bHNvIHN0b3BzIGFueSBjaGlsZCBmcm9tCisgICAgICogcmVnYWluaW5nIHByaXZpbGVnZXMgdGhy
b3VnaCBzZXR1aWQgYmluYXJpZXMgKi8KKyAgICBpZiAocHJjdGwoUFJfU0VUX05PX05FV19QUklW
UywgMSwgMCwgMCwgMCkgIT0gMCkKKyAgICB7CisgICAgICAgIG1zZyhtc2dsZXZlbCwgIlNhbmRi
b3g6IHByY3RsKFBSX1NFVF9OT19ORVdfUFJJVlMpIGZhaWxlZDogJXMiLCBzdHJlcnJvcihlcnJu
bykpOworICAgICAgICBjbG9zZShydWxlc2V0X2ZkKTsKKyAgICAgICAgcmV0dXJuIC0xOworICAg
IH0KKworICAgIGlmIChsYW5kbG9ja19yZXN0cmljdF9zZWxmKHJ1bGVzZXRfZmQsIDApICE9IDAp
CisgICAgeworICAgICAgICBtc2cobXNnbGV2ZWwsICJTYW5kYm94OiBhcHBseWluZyBMYW5kbG9j
ayBydWxlc2V0IGZhaWxlZDogJXMiLCBzdHJlcnJvcihlcnJubykpOworICAgICAgICBjbG9zZShy
dWxlc2V0X2ZkKTsKKyAgICAgICAgcmV0dXJuIC0xOworICAgIH0KKworICAgIGNsb3NlKHJ1bGVz
ZXRfZmQpOworICAgIG1zZyhEX0xPVywgIlNhbmRib3g6ICV6dSBvZiAlenUgTGFuZGxvY2sgcnVs
ZXMgYWRkZWQiLCBhZGRlZCwgcnVsZXMtPmxlbik7CisgICAgcmV0dXJuIGFiaTsKK30KKworI2Vs
c2UgIC8qIGlmZGVmIEhBVkVfTEFORExPQ0sgKi8KKworaW50CitzYW5kYm94X2xhbmRsb2NrX3Jl
c3RyaWN0KGNvbnN0IHN0cnVjdCBzYW5kYm94X3J1bGVzICpydWxlcywgbXNnbHZsX3QgbXNnbGV2
ZWwpCit7CisgICAgKHZvaWQpcnVsZXM7CisgICAgbXNnKG1zZ2xldmVsLCAiU2FuZGJveDogTGFu
ZGxvY2sgaXMgbm90IHN1cHBvcnRlZCBieSB0aGlzIGJ1aWxkIG9mIE9wZW5WUE4iKTsKKyAgICBy
ZXR1cm4gLTE7Cit9CisKKyNlbmRpZiAvKiBpZmRlZiBIQVZFX0xBTkRMT0NLICovCisKK3ZvaWQK
K3NhbmRib3hfYXBwbHkoY29uc3Qgc3RydWN0IG9wdGlvbnMgKm8pCit7CisgICAgaWYgKG8tPnNh
bmRib3ggPT0gU0FOREJPWF9OT05FKQorICAgIHsKKyAgICAgICAgcmV0dXJuOworICAgIH0KKwor
ICAgIHN0cnVjdCBnY19hcmVuYSBnYyA9IGdjX25ldygpOworICAgIHN0cnVjdCBzYW5kYm94X3J1
bGVzIHJ1bGVzID0geyAwIH07CisgICAgc2FuZGJveF9idWlsZF9ydWxlcyhvLCAmcnVsZXMsICZn
Yyk7CisKKyAgICBzd2l0Y2ggKG8tPnNhbmRib3gpCisgICAgeworICAgICAgICBjYXNlIFNBTkRC
T1hfTEFORExPQ0s6CisgICAgICAgIHsKKyAgICAgICAgICAgIGludCBhYmkgPSBzYW5kYm94X2xh
bmRsb2NrX3Jlc3RyaWN0KCZydWxlcywgTV9GQVRBTCk7CisgICAgICAgICAgICBtc2coTV9JTkZP
LCAiU2FuZGJveDogTGFuZGxvY2sgKEFCSSB2JWQpIGFwcGxpZWQsIGZpbGVzeXN0ZW0gYWNjZXNz
IGlzICIKKyAgICAgICAgICAgICAgICAgICAgICAgICJub3cgbGltaXRlZCB0byB0aGUgZmlsZXMg
T3BlblZQTiBuZWVkcyIsCisgICAgICAgICAgICAgICAgYWJpKTsKKyAgICAgICAgICAgIGJyZWFr
OworICAgICAgICB9CisKKyAgICAgICAgZGVmYXVsdDoKKyAgICAgICAgICAgIG1zZyhNX0ZBVEFM
LCAiU2FuZGJveDogJyVzJyBpcyBub3Qgc3VwcG9ydGVkIGJ5IHRoaXMgYnVpbGQgb2YgT3BlblZQ
TiIsCisgICAgICAgICAgICAgICAgc2FuZGJveF90eXBlX25hbWUoby0+c2FuZGJveCkpOworICAg
ICAgICAgICAgYnJlYWs7CisgICAgfQorCisgICAgZ2NfZnJlZSgmZ2MpOworfQpkaWZmIC0tZ2l0
IGEvc3JjL29wZW52cG4vc2FuZGJveC5oIGIvc3JjL29wZW52cG4vc2FuZGJveC5oCm5ldyBmaWxl
IG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAuLjRiZTZkZTAKLS0tIC9kZXYvbnVsbAorKysgYi9z
cmMvb3BlbnZwbi9zYW5kYm94LmgKQEAgLTAsMCArMSwxNDkgQEAKKy8qCisgKiAgT3BlblZQTiAt
LSBBbiBhcHBsaWNhdGlvbiB0byBzZWN1cmVseSB0dW5uZWwgSVAgbmV0d29ya3MKKyAqICAgICAg
ICAgICAgIG92ZXIgYSBzaW5nbGUgVENQL1VEUCBwb3J0LCB3aXRoIHN1cHBvcnQgZm9yIFNTTC9U
TFMtYmFzZWQKKyAqICAgICAgICAgICAgIHNlc3Npb24gYXV0aGVudGljYXRpb24gYW5kIGtleSBl
eGNoYW5nZSwKKyAqICAgICAgICAgICAgIHBhY2tldCBlbmNyeXB0aW9uLCBwYWNrZXQgYXV0aGVu
dGljYXRpb24sIGFuZAorICogICAgICAgICAgICAgcGFja2V0IGNvbXByZXNzaW9uLgorICoKKyAq
ICBDb3B5cmlnaHQgKEMpIDIwMjYgUm9ic29uIFBlcmVpcmEgPHJvYnNvbmFwd29ya0BnbWFpbC5j
b20+CisgKgorICogIFRoaXMgcHJvZ3JhbSBpcyBmcmVlIHNvZnR3YXJlOyB5b3UgY2FuIHJlZGlz
dHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSB2ZXJzaW9uIDIKKyAqICBhcyBwdWJsaXNoZWQgYnkg
dGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbi4KKyAqCisgKiAgVGhpcyBwcm9ncmFtIGlzIGRp
c3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCisgKiAgYnV0IFdJ
VEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkgb2YK
KyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0Uu
ICBTZWUgdGhlCisgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWls
cy4KKyAqCisgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdl
bmVyYWwgUHVibGljIExpY2Vuc2UgYWxvbmcKKyAqICB3aXRoIHRoaXMgcHJvZ3JhbTsgaWYgbm90
LCBzZWUgPGh0dHBzOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisvKioKKyAqIEBm
aWxlCisgKiBPcHRpb25hbCBwcm9jZXNzIHNhbmRib3ggKFxjIC0tc2FuZGJveCksIGFwcGxpZWQg
b25jZSBhZnRlciBpbml0aWFsaXphdGlvbi4KKyAqCisgKiBUaGUgc2FuZGJveCBpcyBzcGxpdCBp
bnRvIHR3byBsYXllcnM6CisgKgorICogIC0gQSBwbGF0Zm9ybSBpbmRlcGVuZGVudCBsaXN0IG9m
IGZpbGVzeXN0ZW0gcnVsZXMgKHBhdGggKyBhYnN0cmFjdAorICogICAgYWNjZXNzIGZsYWdzKSB0
aGF0IGlzIGRlcml2ZWQgZnJvbSB0aGUgb3B0aW9ucyBpbiB1c2UuICBUaGlzIGlzIHdoYXQKKyAq
ICAgIE9wZW5WUE4gbWF5IHN0aWxsIG5lZWQgdG8gdG91Y2ggYWZ0ZXIgaW5pdGlhbGl6YXRpb24s
IGUuZy4gdG8gcmVsb2FkCisgKiAgICBhIENSTCwgcmUtcmVhZCBrZXlzIG9uIFNJR1VTUjEgb3Ig
cmV3cml0ZSB0aGUgc3RhdHVzIGZpbGUuCisgKgorICogIC0gQSBiYWNrZW5kIHRoYXQgdHVybnMg
dGhpcyBsaXN0IGludG8gYW4gT1Mgc3BlY2lmaWMgcmVzdHJpY3Rpb24uICBUaGUKKyAqICAgIG9u
bHkgYmFja2VuZCBzbyBmYXIgaXMgTGFuZGxvY2sgb24gTGludXg7IG90aGVycyAoZS5nLiBtYWNP
UykgY2FuIGJlCisgKiAgICBhZGRlZCBhcyBmdXJ0aGVyIHZhbHVlcyBvZiBlbnVtIHNhbmRib3hf
dHlwZSB3aXRob3V0IG5ldyBvcHRpb25zLgorICovCisKKyNpZm5kZWYgU0FOREJPWF9ICisjZGVm
aW5lIFNBTkRCT1hfSAorCisjaW5jbHVkZSA8c3RkYm9vbC5oPgorCisjaW5jbHVkZSAiZXJyb3Iu
aCIKKworc3RydWN0IG9wdGlvbnM7CitzdHJ1Y3QgZ2NfYXJlbmE7CisKKy8qKiBTYW5kYm94IGJh
Y2tlbmRzIHNlbGVjdGFibGUgd2l0aCAtLXNhbmRib3ggKi8KK2VudW0gc2FuZGJveF90eXBlCit7
CisgICAgU0FOREJPWF9OT05FID0gMCwKKyAgICBTQU5EQk9YX0xBTkRMT0NLLAorfTsKKworLyog
QWJzdHJhY3QgYWNjZXNzIGZsYWdzIG9mIGEgc2FuZGJveCBydWxlICovCisKKy8qKiBSZWFkIHRo
ZSBmaWxlLCBvciByZWFkIGFsbCBmaWxlcyBhbmQgbGlzdCBhbGwgZGlyZWN0b3JpZXMgYmVsb3cg
aXQgKi8KKyNkZWZpbmUgU0FOREJPWF9SRUFEICAgICAgICAoMXUgPDwgMCkKKy8qKiBXcml0ZSB0
byAoYW5kIHRydW5jYXRlKSB0aGUgZmlsZSwgb3IgYW55IGV4aXN0aW5nIGZpbGUgYmVsb3cgaXQg
Ki8KKyNkZWZpbmUgU0FOREJPWF9XUklURSAgICAgICAoMXUgPDwgMSkKKy8qKiBDcmVhdGUsIHdy
aXRlIGFuZCByZW1vdmUgcmVndWxhciBmaWxlcyBiZWxvdyB0aGlzIGRpcmVjdG9yeSAqLworI2Rl
ZmluZSBTQU5EQk9YX0NSRUFURSAgICAgICgxdSA8PCAyKQorLyoqIFJlYWQsIHdyaXRlIGFuZCBp
b2N0bCgpIG9uIHRoaXMgZGV2aWNlIG5vZGUgKi8KKyNkZWZpbmUgU0FOREJPWF9ERVZJQ0UgICAg
ICAoMXUgPDwgMykKKy8qKgorICogVGhlIGZpbGUgbWF5IGJlIHJlcGxhY2VkIGJ5IGEgbmV3IG9u
ZSAocmVuYW1lKSByYXRoZXIgdGhhbiByZXdyaXR0ZW4gaW4KKyAqIHBsYWNlLCBlLmcuIGEgcmVu
ZXdlZCBDUkwsIGEgY29uZmlndXJhdGlvbiBmaWxlIHNhdmVkIGJ5IGFuIGVkaXRvciwgb3IKKyAq
IC9ldGMvcmVzb2x2LmNvbmYgbWFuYWdlZCBieSBzeXN0ZW1kLXJlc29sdmVkLiAgTGFuZGxvY2sg
cnVsZXMgYXJlIGJvdW5kCisgKiB0byBpbm9kZXMsIHNvIGEgcnVsZSBmb3IgdGhlIGZpbGUgaXRz
ZWxmIHdvdWxkIG5vdCBjb3ZlciBpdHMgc3VjY2Vzc29yLgorICogR3JhbnQgdGhlIGFjY2VzcyB0
byB0aGUgZGlyZWN0b3J5IGhvbGRpbmcgdGhlIHJlYWwgZmlsZSBpbnN0ZWFkLCB1bmxlc3MKKyAq
IHRoYXQgZGlyZWN0b3J5IGlzIC8gb3IgL2V0Yy4gIEhhcyBubyBlZmZlY3Qgb24gZGlyZWN0b3Jp
ZXMuCisgKi8KKyNkZWZpbmUgU0FOREJPWF9SRVBMQUNFQUJMRSAoMXUgPDwgNCkKKworLyoqIE9u
ZSBwYXRoIHRoZSBzYW5kYm94ZWQgcHJvY2VzcyBtYXkgc3RpbGwgYWNjZXNzICovCitzdHJ1Y3Qg
c2FuZGJveF9ydWxlCit7CisgICAgY29uc3QgY2hhciAqcGF0aDsKKyAgICB1bnNpZ25lZCBpbnQg
ZmxhZ3M7Cit9OworCisvKiogQSBncm93YWJsZSBsaXN0IG9mIHNhbmRib3ggcnVsZXMsIGFsbG9j
YXRlZCBmcm9tIGEgZ2NfYXJlbmEgKi8KK3N0cnVjdCBzYW5kYm94X3J1bGVzCit7CisgICAgc3Ry
dWN0IHNhbmRib3hfcnVsZSAqcnVsZXM7CisgICAgc2l6ZV90IGxlbjsKKyAgICBzaXplX3QgY2Fw
YWNpdHk7Cit9OworCisvKioKKyAqIFBhcnNlIHRoZSBhcmd1bWVudCBvZiAtLXNhbmRib3guCisg
KgorICogQHBhcmFtIG5hbWUgIHRoZSBiYWNrZW5kIG5hbWUgZ2l2ZW4gYnkgdGhlIHVzZXIKKyAq
IEBwYXJhbSB0eXBlICBzZXQgdG8gdGhlIG1hdGNoaW5nIGJhY2tlbmQgb24gc3VjY2VzcworICog
QHJldHVybiAgICAgIHRydWUgaWYgXGMgbmFtZSBpcyBhIGJhY2tlbmQga25vd24gdG8gT3BlblZQ
TiwgZXZlbiBpZiBpdCBpcworICogICAgICAgICAgICAgIG5vdCBhdmFpbGFibGUgaW4gdGhpcyBi
dWlsZCAoc2VlIHNhbmRib3hfdHlwZV9zdXBwb3J0ZWQoKSkKKyAqLworYm9vbCBzYW5kYm94X3Bh
cnNlX3R5cGUoY29uc3QgY2hhciAqbmFtZSwgZW51bSBzYW5kYm94X3R5cGUgKnR5cGUpOworCisv
KiogUmV0dXJuIHRoZSAtLXNhbmRib3ggYXJndW1lbnQgZm9yIGEgYmFja2VuZCwgZm9yIGxvZ2dp
bmcgKi8KK2NvbnN0IGNoYXIgKnNhbmRib3hfdHlwZV9uYW1lKGVudW0gc2FuZGJveF90eXBlIHR5
cGUpOworCisvKiogUmV0dXJuIHdoZXRoZXIgdGhpcyBidWlsZCBjYW4gYXBwbHkgdGhlIGdpdmVu
IGJhY2tlbmQgKi8KK2Jvb2wgc2FuZGJveF90eXBlX3N1cHBvcnRlZChlbnVtIHNhbmRib3hfdHlw
ZSB0eXBlKTsKKworLyoqCisgKiBCdWlsZCB0aGUgbGlzdCBvZiBmaWxlc3lzdGVtIHJ1bGVzIG5l
ZWRlZCBhZnRlciBpbml0aWFsaXphdGlvbiBmb3IgdGhlCisgKiBnaXZlbiBvcHRpb25zOiBmaWxl
cyBPcGVuVlBOIHJlLXJlYWRzIG9yIHJld3JpdGVzLCBwbHVzIHRoZSBzeXN0ZW0gZmlsZXMKKyAq
IG5lZWRlZCBmb3IgbmFtZSByZXNvbHV0aW9uLCB0aW1lIHpvbmVzIGFuZCBkZXZpY2Ugbm9kZXMu
CisgKgorICogSW5saW5lIGZpbGVzIGFuZCB1bnNldCBvcHRpb25zIGFyZSBza2lwcGVkLiAgUGF0
aHMgYXJlIG5vdCBjaGVja2VkIGZvcgorICogZXhpc3RlbmNlIGhlcmU7IG1pc3NpbmcgcGF0aHMg
YXJlIHNraXBwZWQgd2hlbiB0aGUgc2FuZGJveCBpcyBhcHBsaWVkLgorICoKKyAqIEBwYXJhbSBv
ICAgICAgdGhlIG9wdGlvbnMgaW4gdXNlCisgKiBAcGFyYW0gcnVsZXMgIHRoZSBsaXN0IHRvIGFw
cGVuZCB0bworICogQHBhcmFtIGdjICAgICBhcmVuYSB1c2VkIGZvciB0aGUgbGlzdAorICovCit2
b2lkIHNhbmRib3hfYnVpbGRfcnVsZXMoY29uc3Qgc3RydWN0IG9wdGlvbnMgKm8sIHN0cnVjdCBz
YW5kYm94X3J1bGVzICpydWxlcywKKyAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZ2Nf
YXJlbmEgKmdjKTsKKworLyoqCisgKiBBcHBlbmQgYSBydWxlIHRvIGEgcnVsZSBsaXN0LiAgTlVM
TCBwYXRocyBhcmUgaWdub3JlZC4KKyAqLwordm9pZCBzYW5kYm94X3J1bGVzX2FkZChzdHJ1Y3Qg
c2FuZGJveF9ydWxlcyAqcnVsZXMsIGNvbnN0IGNoYXIgKnBhdGgsIHVuc2lnbmVkIGludCBmbGFn
cywKKyAgICAgICAgICAgICAgICAgICAgICAgc3RydWN0IGdjX2FyZW5hICpnYyk7CisKKy8qKgor
ICogUmVzdHJpY3QgdGhlIGNhbGxpbmcgcHJvY2VzcyB3aXRoIHRoZSBMYW5kbG9jayBiYWNrZW5k
IHNvIHRoYXQgb25seSB0aGUKKyAqIGdpdmVuIHJ1bGVzIGFwcGx5LiAgVGhpcyBpcyBpcnJldmVy
c2libGUgYW5kIGluaGVyaXRlZCBieSBjaGlsZCBwcm9jZXNzZXMuCisgKgorICogQHBhcmFtIHJ1
bGVzICAgICB0aGUgcnVsZXMgdG8gYWxsb3cKKyAqIEBwYXJhbSBtc2dsZXZlbCAgbWVzc2FnZSBs
ZXZlbCB1c2VkIGZvciBmYWlsdXJlcworICogQHJldHVybiAgICAgICAgICB0aGUgTGFuZGxvY2sg
QUJJIHZlcnNpb24gdXNlZCAoPj0gMSkgb24gc3VjY2Vzcywgb3IKKyAqICAgICAgICAgICAgICAg
ICAgLTEgb24gZmFpbHVyZSwgYWZ0ZXIgbG9nZ2luZyBhdCBcYyBtc2dsZXZlbAorICovCitpbnQg
c2FuZGJveF9sYW5kbG9ja19yZXN0cmljdChjb25zdCBzdHJ1Y3Qgc2FuZGJveF9ydWxlcyAqcnVs
ZXMsIG1zZ2x2bF90IG1zZ2xldmVsKTsKKworLyoqCisgKiBBcHBseSB0aGUgc2FuZGJveCBzZWxl
Y3RlZCB3aXRoIC0tc2FuZGJveCwgaWYgYW55LiAgQ2FsbGVkIG9uY2UsIGFmdGVyCisgKiB0aGUg
dXNlci9ncm91cCBkcm9wLCBjaHJvb3QgYW5kIFNFTGludXggY29udGV4dCBzd2l0Y2guICBBbnkg
ZmFpbHVyZSBpcworICogZmF0YWw6IHRoZSB1c2VyIGV4cGxpY2l0bHkgYXNrZWQgZm9yIHRoZSBz
YW5kYm94LCBzbyBPcGVuVlBOIG11c3Qgbm90CisgKiBjb250aW51ZSB3aXRob3V0IGl0LgorICoK
KyAqIEBwYXJhbSBvICB0aGUgb3B0aW9ucyBpbiB1c2UKKyAqLwordm9pZCBzYW5kYm94X2FwcGx5
KGNvbnN0IHN0cnVjdCBvcHRpb25zICpvKTsKKworI2VuZGlmIC8qIFNBTkRCT1hfSCAqLwpkaWZm
IC0tZ2l0IGEvdGVzdHMvdW5pdF90ZXN0cy9vcGVudnBuL01ha2VmaWxlLmFtIGIvdGVzdHMvdW5p
dF90ZXN0cy9vcGVudnBuL01ha2VmaWxlLmFtCmluZGV4IGRlNDk4ZDIuLmRiMTdmMjUgMTAwNjQ0
Ci0tLSBhL3Rlc3RzL3VuaXRfdGVzdHMvb3BlbnZwbi9NYWtlZmlsZS5hbQorKysgYi90ZXN0cy91
bml0X3Rlc3RzL29wZW52cG4vTWFrZWZpbGUuYW0KQEAgLTE5LDYgKzE5LDcgQEAgdGVzdF9iaW5h
cmllcyA9IGFyZ3ZfdGVzdGRyaXZlciBcCiAJcGt0X3Rlc3Rkcml2ZXIgXAogCXByb3ZpZGVyX3Rl
c3Rkcml2ZXIgXAogCXB1c2hfdXBkYXRlX21zZ190ZXN0ZHJpdmVyIFwKKwlzYW5kYm94X3Rlc3Rk
cml2ZXIgXAogCXNvY2tldF90ZXN0ZHJpdmVyIFwKIAlzc2xfdGVzdGRyaXZlciBcCiAJdXNlcl9w
YXNzX3Rlc3Rkcml2ZXIKQEAgLTM5OCw2ICszOTksMTkgQEAgbWJ1Zl90ZXN0ZHJpdmVyX1NPVVJD
RVMgPSB0ZXN0X21idWYuYyBcCiAJJCh0b3Bfc3JjZGlyKS9zcmMvb3BlbnZwbi9wbGF0Zm9ybS5j
IFwKIAkkKHRvcF9zcmNkaXIpL3NyYy9vcGVudnBuL21idWYuYwogCitzYW5kYm94X3Rlc3Rkcml2
ZXJfQ0ZMQUdTICA9IFwKKwktSSQodG9wX3NyY2RpcikvaW5jbHVkZSAtSSQodG9wX3NyY2Rpcikv
c3JjL2NvbXBhdCAtSSQodG9wX3NyY2Rpcikvc3JjL29wZW52cG4gXAorCUBURVNUX0NGTEFHU0AK
K3NhbmRib3hfdGVzdGRyaXZlcl9MREZMQUdTID0gQFRFU1RfTERGTEFHU0AKK3NhbmRib3hfdGVz
dGRyaXZlcl9TT1VSQ0VTID0gdGVzdF9zYW5kYm94LmMgXAorCW1vY2tfbXNnLmMgdGVzdF9jb21t
b24uaCBcCisJbW9ja19nZXRfcmFuZG9tLmMgXAorCSQodG9wX3NyY2Rpcikvc3JjL2NvbXBhdC9j
b21wYXQtc3RybGNweS5jIFwKKwkkKHRvcF9zcmNkaXIpL3NyYy9vcGVudnBuL2J1ZmZlci5jIFwK
KwkkKHRvcF9zcmNkaXIpL3NyYy9vcGVudnBuL3BsYXRmb3JtLmMgXAorCSQodG9wX3NyY2Rpcikv
c3JjL29wZW52cG4vd2luMzItdXRpbC5jIFwKKwkkKHRvcF9zcmNkaXIpL3NyYy9vcGVudnBuL3Nh
bmRib3guYworCiBtaXNjX3Rlc3Rkcml2ZXJfQ0ZMQUdTICA9IFwKIAktSSQodG9wX3NyY2Rpcikv
aW5jbHVkZSAtSSQodG9wX3NyY2Rpcikvc3JjL2NvbXBhdCAtSSQodG9wX3NyY2Rpcikvc3JjL29w
ZW52cG4gXAogCS1EU09VUkNFRElSPVwiJCh0b3Bfc3JjZGlyKVwiIEBURVNUX0NGTEFHU0AKZGlm
ZiAtLWdpdCBhL3Rlc3RzL3VuaXRfdGVzdHMvb3BlbnZwbi90ZXN0X3NhbmRib3guYyBiL3Rlc3Rz
L3VuaXRfdGVzdHMvb3BlbnZwbi90ZXN0X3NhbmRib3guYwpuZXcgZmlsZSBtb2RlIDEwMDY0NApp
bmRleCAwMDAwMDAwLi4xYTU2MzllCi0tLSAvZGV2L251bGwKKysrIGIvdGVzdHMvdW5pdF90ZXN0
cy9vcGVudnBuL3Rlc3Rfc2FuZGJveC5jCkBAIC0wLDAgKzEsNDMyIEBACisvKgorICogIE9wZW5W
UE4gLS0gQW4gYXBwbGljYXRpb24gdG8gc2VjdXJlbHkgdHVubmVsIElQIG5ldHdvcmtzCisgKiAg
ICAgICAgICAgICBvdmVyIGEgc2luZ2xlIFVEUCBwb3J0LCB3aXRoIHN1cHBvcnQgZm9yIFNTTC9U
TFMtYmFzZWQKKyAqICAgICAgICAgICAgIHNlc3Npb24gYXV0aGVudGljYXRpb24gYW5kIGtleSBl
eGNoYW5nZSwKKyAqICAgICAgICAgICAgIHBhY2tldCBlbmNyeXB0aW9uLCBwYWNrZXQgYXV0aGVu
dGljYXRpb24sIGFuZAorICogICAgICAgICAgICAgcGFja2V0IGNvbXByZXNzaW9uLgorICoKKyAq
ICBDb3B5cmlnaHQgKEMpIDIwMjYgUm9ic29uIFBlcmVpcmEgPHJvYnNvbmFwd29ya0BnbWFpbC5j
b20+CisgKgorICogIFRoaXMgcHJvZ3JhbSBpcyBmcmVlIHNvZnR3YXJlOyB5b3UgY2FuIHJlZGlz
dHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSB2ZXJzaW9uIDIKKyAqICBhcyBwdWJsaXNoZWQgYnkg
dGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbi4KKyAqCisgKiAgVGhpcyBwcm9ncmFtIGlzIGRp
c3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCisgKiAgYnV0IFdJ
VEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkgb2YK
KyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0Uu
ICBTZWUgdGhlCisgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWls
cy4KKyAqCisgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdl
bmVyYWwgUHVibGljIExpY2Vuc2UgYWxvbmcKKyAqICB3aXRoIHRoaXMgcHJvZ3JhbTsgaWYgbm90
LCBzZWUgPGh0dHBzOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisjaWZkZWYgSEFW
RV9DT05GSUdfSAorI2luY2x1ZGUgImNvbmZpZy5oIgorI2VuZGlmCisKKyNpbmNsdWRlICJzeXNo
ZWFkLmgiCisKKyNpbmNsdWRlIDxzdGRpby5oPgorI2luY2x1ZGUgPHN0ZGxpYi5oPgorI2luY2x1
ZGUgPHN0ZGFyZy5oPgorI2luY2x1ZGUgPHN0cmluZy5oPgorI2luY2x1ZGUgPHNldGptcC5oPgor
I2luY2x1ZGUgPGNtb2NrYS5oPgorCisjaW5jbHVkZSAib3B0aW9ucy5oIgorI2luY2x1ZGUgInNh
bmRib3guaCIKKyNpbmNsdWRlICJ0ZXN0X2NvbW1vbi5oIgorCisjaWZuZGVmIF9XSU4zMgorI2lu
Y2x1ZGUgPHN5cy93YWl0Lmg+CisjZW5kaWYKKworLyogZmlsZXMgbmFtZWQgYnkgb3B0aW9ucyBh
cmUgcmVhZGFibGUgYW5kIG1heSBiZSByZXBsYWNlZCBieSByZW5hbWUgKi8KKyNkZWZpbmUgT1BU
SU9OX1JFQUQgKFNBTkRCT1hfUkVBRCB8IFNBTkRCT1hfUkVQTEFDRUFCTEUpCisKKy8qIFJldHVy
biB0aGUgZmxhZ3Mgb2YgdGhlIGZpcnN0IHJ1bGUgZm9yIHBhdGgsIG9yIC0xIGlmIHRoZXJlIGlz
IG5vbmUgKi8KK3N0YXRpYyBpbnQKK3J1bGVfZmxhZ3MoY29uc3Qgc3RydWN0IHNhbmRib3hfcnVs
ZXMgKnJ1bGVzLCBjb25zdCBjaGFyICpwYXRoKQoreworICAgIGZvciAoc2l6ZV90IGkgPSAwOyBp
IDwgcnVsZXMtPmxlbjsgKytpKQorICAgIHsKKyAgICAgICAgaWYgKHN0cmVxKHJ1bGVzLT5ydWxl
c1tpXS5wYXRoLCBwYXRoKSkKKyAgICAgICAgeworICAgICAgICAgICAgcmV0dXJuIChpbnQpcnVs
ZXMtPnJ1bGVzW2ldLmZsYWdzOworICAgICAgICB9CisgICAgfQorICAgIHJldHVybiAtMTsKK30K
Kworc3RhdGljIHZvaWQKK3Rlc3RfcGFyc2VfdHlwZSh2b2lkICoqc3RhdGUpCit7CisgICAgZW51
bSBzYW5kYm94X3R5cGUgdHlwZSA9IFNBTkRCT1hfTk9ORTsKKworICAgIGFzc2VydF90cnVlKHNh
bmRib3hfcGFyc2VfdHlwZSgibGFuZGxvY2siLCAmdHlwZSkpOworICAgIGFzc2VydF9pbnRfZXF1
YWwodHlwZSwgU0FOREJPWF9MQU5ETE9DSyk7CisgICAgYXNzZXJ0X3N0cmluZ19lcXVhbChzYW5k
Ym94X3R5cGVfbmFtZSh0eXBlKSwgImxhbmRsb2NrIik7CisKKyAgICB0eXBlID0gU0FOREJPWF9O
T05FOworICAgIGFzc2VydF9mYWxzZShzYW5kYm94X3BhcnNlX3R5cGUoIkxhbmRsb2NrIiwgJnR5
cGUpKTsKKyAgICBhc3NlcnRfZmFsc2Uoc2FuZGJveF9wYXJzZV90eXBlKCJzZWNjb21wIiwgJnR5
cGUpKTsKKyAgICBhc3NlcnRfZmFsc2Uoc2FuZGJveF9wYXJzZV90eXBlKCIiLCAmdHlwZSkpOwor
ICAgIGFzc2VydF9pbnRfZXF1YWwodHlwZSwgU0FOREJPWF9OT05FKTsKKworICAgIGFzc2VydF90
cnVlKHNhbmRib3hfdHlwZV9zdXBwb3J0ZWQoU0FOREJPWF9OT05FKSk7CisjaWYgZGVmaW5lZChU
QVJHRVRfTElOVVgpICYmIGRlZmluZWQoSEFWRV9MSU5VWF9MQU5ETE9DS19IKQorICAgIGFzc2Vy
dF90cnVlKHNhbmRib3hfdHlwZV9zdXBwb3J0ZWQoU0FOREJPWF9MQU5ETE9DSykpOworI2Vsc2UK
KyAgICBhc3NlcnRfZmFsc2Uoc2FuZGJveF90eXBlX3N1cHBvcnRlZChTQU5EQk9YX0xBTkRMT0NL
KSk7CisjZW5kaWYKK30KKworc3RhdGljIHZvaWQKK3Rlc3RfcnVsZXNfYWRkX2dyb3dzKHZvaWQg
KipzdGF0ZSkKK3sKKyAgICBzdHJ1Y3QgZ2NfYXJlbmEgZ2MgPSBnY19uZXcoKTsKKyAgICBzdHJ1
Y3Qgc2FuZGJveF9ydWxlcyBydWxlcyA9IHsgMCB9OworICAgIGNoYXIgbmFtZXNbMTAwXVsxNl07
CisKKyAgICBmb3IgKGludCBpID0gMDsgaSA8IDEwMDsgKytpKQorICAgIHsKKyAgICAgICAgc25w
cmludGYobmFtZXNbaV0sIHNpemVvZihuYW1lc1tpXSksICIvcGF0aC8lZCIsIGkpOworICAgICAg
ICBzYW5kYm94X3J1bGVzX2FkZCgmcnVsZXMsIG5hbWVzW2ldLCAodW5zaWduZWQgaW50KWksICZn
Yyk7CisgICAgfQorICAgIC8qIE5VTEwgcGF0aHMgYXJlIGlnbm9yZWQgKi8KKyAgICBzYW5kYm94
X3J1bGVzX2FkZCgmcnVsZXMsIE5VTEwsIFNBTkRCT1hfUkVBRCwgJmdjKTsKKworICAgIGFzc2Vy
dF9pbnRfZXF1YWwocnVsZXMubGVuLCAxMDApOworICAgIGZvciAoaW50IGkgPSAwOyBpIDwgMTAw
OyArK2kpCisgICAgeworICAgICAgICBhc3NlcnRfc3RyaW5nX2VxdWFsKHJ1bGVzLnJ1bGVzW2ld
LnBhdGgsIG5hbWVzW2ldKTsKKyAgICAgICAgYXNzZXJ0X2ludF9lcXVhbChydWxlcy5ydWxlc1tp
XS5mbGFncywgaSk7CisgICAgfQorICAgIGdjX2ZyZWUoJmdjKTsKK30KKworc3RhdGljIHZvaWQK
K3Rlc3RfYnVpbGRfcnVsZXNfZnJvbV9vcHRpb25zKHZvaWQgKipzdGF0ZSkKK3sKKyAgICBzdHJ1
Y3QgZ2NfYXJlbmEgZ2MgPSBnY19uZXcoKTsKKyAgICBzdHJ1Y3Qgb3B0aW9ucyBvOworICAgIHN0
cnVjdCBjb25uZWN0aW9uX2VudHJ5IGNlMSwgY2UyOworICAgIHN0cnVjdCBjb25uZWN0aW9uX2Vu
dHJ5ICplbnRyaWVzWzJdID0geyAmY2UxLCAmY2UyIH07CisgICAgc3RydWN0IGNvbm5lY3Rpb25f
bGlzdCBsaXN0ID0geyAuY2FwYWNpdHkgPSAyLCAubGVuID0gMiwgLmFycmF5ID0gZW50cmllcyB9
OworICAgIHN0cnVjdCBodHRwX3Byb3h5X29wdGlvbnMgaHBvOworICAgIHN0cnVjdCBzYW5kYm94
X3J1bGVzIHJ1bGVzID0geyAwIH07CisKKyAgICBDTEVBUihvKTsKKyAgICBDTEVBUihjZTEpOwor
ICAgIENMRUFSKGNlMik7CisgICAgQ0xFQVIoaHBvKTsKKworICAgIG8uY29uZmlnID0gIi9ldGMv
b3BlbnZwbi9zZXJ2ZXIuY29uZiI7CisgICAgby5jYV9maWxlID0gIi9ldGMvb3BlbnZwbi9jYS5j
cnQiOworICAgIG8uY2VydF9maWxlID0gIi9ldGMvb3BlbnZwbi9zZXJ2ZXIuY3J0IjsKKyAgICBv
LnByaXZfa2V5X2ZpbGUgPSAiLS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tIjsKKyAgICBvLnBy
aXZfa2V5X2ZpbGVfaW5saW5lID0gdHJ1ZTsKKyAgICBvLmNybF9maWxlID0gIi9ldGMvb3BlbnZw
bi9jcmwucGVtIjsKKyAgICBvLmF1dGhfdXNlcl9wYXNzX2ZpbGUgPSAic3RkaW4iOworICAgIG8u
c3RhdHVzX2ZpbGUgPSAiL3J1bi9vcGVudnBuL3N0YXR1cy5sb2ciOworICAgIG8uaWZjb25maWdf
cG9vbF9wZXJzaXN0X2ZpbGVuYW1lID0gIi92YXIvbGliL29wZW52cG4vaXBwLnR4dCI7CisgICAg
by5jbGllbnRfY29uZmlnX2RpciA9ICIvZXRjL29wZW52cG4vY2NkIjsKKyAgICBvLnRtcF9kaXIg
PSAiL3J1bi9vcGVudnBuL3RtcCI7CisKKyAgICBjZTEudGxzX2NyeXB0X2ZpbGUgPSAiL2V0Yy9v
cGVudnBuL3RjLmtleSI7CisgICAgY2UyLnRsc19hdXRoX2ZpbGUgPSAiaW5saW5lIHRscy1hdXRo
IGtleSI7CisgICAgY2UyLnRsc19hdXRoX2ZpbGVfaW5saW5lID0gdHJ1ZTsKKyAgICBjZTIuaHR0
cF9wcm94eV9vcHRpb25zID0gJmhwbzsKKyAgICBocG8uYXV0aF9maWxlID0gIi9ldGMvb3BlbnZw
bi9wcm94eS1hdXRoIjsKKyAgICBocG8uYXV0aF9maWxlX3VwID0gInVzZXJcbnBhc3MiOworICAg
IGhwby5pbmxpbmVfY3JlZHMgPSB0cnVlOworICAgIGNlMi5zb2Nrc19wcm94eV9hdXRoZmlsZSA9
ICIvZXRjL29wZW52cG4vc29ja3MtYXV0aCI7CisgICAgby5jb25uZWN0aW9uX2xpc3QgPSAmbGlz
dDsKKworICAgIHNhbmRib3hfYnVpbGRfcnVsZXMoJm8sICZydWxlcywgJmdjKTsKKworICAgIGFz
c2VydF9pbnRfZXF1YWwocnVsZV9mbGFncygmcnVsZXMsICIvZXRjL29wZW52cG4vc2VydmVyLmNv
bmYiKSwgT1BUSU9OX1JFQUQpOworICAgIGFzc2VydF9pbnRfZXF1YWwocnVsZV9mbGFncygmcnVs
ZXMsICIvZXRjL29wZW52cG4vY2EuY3J0IiksIE9QVElPTl9SRUFEKTsKKyAgICBhc3NlcnRfaW50
X2VxdWFsKHJ1bGVfZmxhZ3MoJnJ1bGVzLCAiL2V0Yy9vcGVudnBuL3NlcnZlci5jcnQiKSwgT1BU
SU9OX1JFQUQpOworICAgIGFzc2VydF9pbnRfZXF1YWwocnVsZV9mbGFncygmcnVsZXMsICIvZXRj
L29wZW52cG4vY3JsLnBlbSIpLCBPUFRJT05fUkVBRCk7CisgICAgYXNzZXJ0X2ludF9lcXVhbChy
dWxlX2ZsYWdzKCZydWxlcywgIi9ldGMvb3BlbnZwbi9jY2QiKSwgT1BUSU9OX1JFQUQpOworICAg
IGFzc2VydF9pbnRfZXF1YWwocnVsZV9mbGFncygmcnVsZXMsICIvZXRjL29wZW52cG4vdGMua2V5
IiksIE9QVElPTl9SRUFEKTsKKyAgICBhc3NlcnRfaW50X2VxdWFsKHJ1bGVfZmxhZ3MoJnJ1bGVz
LCAiL2V0Yy9vcGVudnBuL3Byb3h5LWF1dGgiKSwgT1BUSU9OX1JFQUQpOworICAgIGFzc2VydF9p
bnRfZXF1YWwocnVsZV9mbGFncygmcnVsZXMsICIvZXRjL29wZW52cG4vc29ja3MtYXV0aCIpLCBP
UFRJT05fUkVBRCk7CisgICAgYXNzZXJ0X2ludF9lcXVhbChydWxlX2ZsYWdzKCZydWxlcywgIi9y
dW4vb3BlbnZwbi9zdGF0dXMubG9nIiksCisgICAgICAgICAgICAgICAgICAgICBTQU5EQk9YX1JF
QUQgfCBTQU5EQk9YX1dSSVRFKTsKKyAgICBhc3NlcnRfaW50X2VxdWFsKHJ1bGVfZmxhZ3MoJnJ1
bGVzLCAiL3Zhci9saWIvb3BlbnZwbi9pcHAudHh0IiksCisgICAgICAgICAgICAgICAgICAgICBT
QU5EQk9YX1JFQUQgfCBTQU5EQk9YX1dSSVRFKTsKKyAgICBhc3NlcnRfaW50X2VxdWFsKHJ1bGVf
ZmxhZ3MoJnJ1bGVzLCAiL3J1bi9vcGVudnBuL3RtcCIpLCBTQU5EQk9YX0NSRUFURSk7CisKKyAg
ICAvKiBpbmxpbmUgbWF0ZXJpYWwgYW5kIHN0ZGluIGFyZSBuZXZlciByZS1yZWFkLCBzbyBuZXZl
ciBhbGxvd2VkICovCisgICAgYXNzZXJ0X2ludF9lcXVhbChydWxlX2ZsYWdzKCZydWxlcywgIi0t
LS0tQkVHSU4gUFJJVkFURSBLRVktLS0tLSIpLCAtMSk7CisgICAgYXNzZXJ0X2ludF9lcXVhbChy
dWxlX2ZsYWdzKCZydWxlcywgImlubGluZSB0bHMtYXV0aCBrZXkiKSwgLTEpOworICAgIGFzc2Vy
dF9pbnRfZXF1YWwocnVsZV9mbGFncygmcnVsZXMsICJ1c2VyXG5wYXNzIiksIC0xKTsKKyAgICBh
c3NlcnRfaW50X2VxdWFsKHJ1bGVfZmxhZ3MoJnJ1bGVzLCAic3RkaW4iKSwgLTEpOworCisgICAg
Zm9yIChzaXplX3QgaSA9IDA7IGkgPCBydWxlcy5sZW47ICsraSkKKyAgICB7CisgICAgICAgIGFz
c2VydF9ub25fbnVsbChydWxlcy5ydWxlc1tpXS5wYXRoKTsKKyAgICB9CisKKyNpZmRlZiBUQVJH
RVRfTElOVVgKKyAgICBhc3NlcnRfaW50X2VxdWFsKHJ1bGVfZmxhZ3MoJnJ1bGVzLCAiL2V0Yy9y
ZXNvbHYuY29uZiIpLAorICAgICAgICAgICAgICAgICAgICAgU0FOREJPWF9SRUFEIHwgU0FOREJP
WF9SRVBMQUNFQUJMRSk7CisgICAgYXNzZXJ0X2ludF9lcXVhbChydWxlX2ZsYWdzKCZydWxlcywg
Ii9kZXYvbmV0L3R1biIpLCBTQU5EQk9YX0RFVklDRSk7CisgICAgLyogdGhlIGNvbnRyb2xsaW5n
IHRlcm1pbmFsIG11c3QgbmV2ZXIgYmUgd3JpdGFibGUgKFRJT0NTVEkpICovCisgICAgYXNzZXJ0
X2ludF9lcXVhbChydWxlX2ZsYWdzKCZydWxlcywgIi9kZXYvdHR5IiksIC0xKTsKKyNlbmRpZgor
CisgICAgZ2NfZnJlZSgmZ2MpOworfQorCisvKiBXaXRob3V0IGEgY29ubmVjdGlvbiBsaXN0LCB0
aGUgc2luZ2xlIGNvbm5lY3Rpb24gZW50cnkgaXMgdXNlZCAqLworc3RhdGljIHZvaWQKK3Rlc3Rf
YnVpbGRfcnVsZXNfc2luZ2xlX2VudHJ5KHZvaWQgKipzdGF0ZSkKK3sKKyAgICBzdHJ1Y3QgZ2Nf
YXJlbmEgZ2MgPSBnY19uZXcoKTsKKyAgICBzdHJ1Y3Qgb3B0aW9ucyBvOworICAgIHN0cnVjdCBz
YW5kYm94X3J1bGVzIHJ1bGVzID0geyAwIH07CisKKyAgICBDTEVBUihvKTsKKyAgICBvLmNlLnRs
c19jcnlwdF92Ml9maWxlID0gIi9ldGMvb3BlbnZwbi9jbGllbnQtdGMyLmtleSI7CisgICAgc2Fu
ZGJveF9idWlsZF9ydWxlcygmbywgJnJ1bGVzLCAmZ2MpOworCisgICAgYXNzZXJ0X2ludF9lcXVh
bChydWxlX2ZsYWdzKCZydWxlcywgIi9ldGMvb3BlbnZwbi9jbGllbnQtdGMyLmtleSIpLCBPUFRJ
T05fUkVBRCk7CisgICAgZ2NfZnJlZSgmZ2MpOworfQorCisjaWYgZGVmaW5lZChUQVJHRVRfTElO
VVgpICYmIGRlZmluZWQoSEFWRV9MSU5VWF9MQU5ETE9DS19IKQorCisjZGVmaW5lIENISUxEX1NL
SVAgNzcKKworc3RhdGljIGNoYXIgdG1wZGlyWzY0XTsKKworc3RhdGljIHZvaWQKK21ha2VfcGF0
aChjaGFyICpidWYsIHNpemVfdCBzaXplLCBjb25zdCBjaGFyICpuYW1lKQoreworICAgIHNucHJp
bnRmKGJ1Ziwgc2l6ZSwgIiVzLyVzIiwgdG1wZGlyLCBuYW1lKTsKK30KKworc3RhdGljIHZvaWQK
K3dyaXRlX2ZpbGUoY29uc3QgY2hhciAqcGF0aCwgY29uc3QgY2hhciAqY29udGVudCkKK3sKKyAg
ICBGSUxFICpmcCA9IGZvcGVuKHBhdGgsICJ3Iik7CisgICAgYXNzZXJ0X25vbl9udWxsKGZwKTsK
KyAgICBhc3NlcnRfaW50X2VxdWFsKGZwdXRzKGNvbnRlbnQsIGZwKSA+PSAwLCAxKTsKKyAgICBh
c3NlcnRfaW50X2VxdWFsKGZjbG9zZShmcCksIDApOworfQorCisvKiBSZXR1cm4gMCBpZiBvcGVu
IHN1Y2NlZWRzLCBvdGhlcndpc2UgZXJybm8gKi8KK3N0YXRpYyBpbnQKK3RyeV9vcGVuKGNvbnN0
IGNoYXIgKnBhdGgsIGludCBmbGFncykKK3sKKyAgICBpbnQgZmQgPSBvcGVuKHBhdGgsIGZsYWdz
LCAwNjAwKTsKKyAgICBpZiAoZmQgPCAwKQorICAgIHsKKyAgICAgICAgcmV0dXJuIGVycm5vOwor
ICAgIH0KKyAgICBjbG9zZShmZCk7CisgICAgcmV0dXJuIDA7Cit9CisKKyNkZWZpbmUgQ0hJTERf
Q0hFQ0soY29uZCkgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBcCisgICAgZG8gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAorICAgIHsgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIFwKKyAgICAgICAgaWYgKCEoY29uZCkpICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCisgICAg
ICAgIHsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgXAorICAgICAgICAgICAgZnByaW50ZihzdGRlcnIsICJj
aGlsZCBjaGVjayBmYWlsZWQgYXQgbGluZSAlZDogJXNcbiIsIF9fTElORV9fLCAjY29uZCk7IFwK
KyAgICAgICAgICAgIF9leGl0KDEpOyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCisgICAgICAgIH0gICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgXAorICAgIH0gd2hpbGUgKDApCisKKy8qCisgKiBSdW5zIGluIGEgZm9ya2VkIGNoaWxkOiBy
ZXN0cmljdCB0byB0aGUgdGVzdCBydWxlcywgdGhlbiBjaGVjayB0aGF0CisgKiBleGFjdGx5IHRo
ZSBhbGxvd2VkIGFjY2VzcyB3b3Jrcy4gIFRoZSBwYXJlbnQgcmVwbGFjZXMgYSBmaWxlIGJldHdl
ZW4KKyAqIHRoZSB0d28gcGlwZSBoYW5kc2hha2VzIHRvIGV4ZXJjaXNlIFNBTkRCT1hfUkVQTEFD
RUFCTEUuCisgKi8KK3N0YXRpYyB2b2lkCitsYW5kbG9ja19jaGlsZChpbnQgdG9fcGFyZW50LCBp
bnQgZnJvbV9wYXJlbnQpCit7CisgICAgc3RydWN0IGdjX2FyZW5hIGdjID0gZ2NfbmV3KCk7Cisg
ICAgc3RydWN0IHNhbmRib3hfcnVsZXMgcnVsZXMgPSB7IDAgfTsKKyAgICBjaGFyIGFsbG93ZWRb
MTI4XSwgZGVuaWVkWzEyOF0sIHJ3ZGlyWzEyOF0sIG5ld2ZpbGVbMTI4XSwgb3V0c2lkZVsxMjhd
LCBzdGF0dXNbMTI4XTsKKyAgICBjaGFyIGxpbmtbMTI4XSwgcmVhbGZpbGVbMTI4XSwgY29uZlsx
MjhdOworICAgIGNoYXIgYyA9ICd4JzsKKworICAgIG1ha2VfcGF0aChhbGxvd2VkLCBzaXplb2Yo
YWxsb3dlZCksICJhbGxvd2VkLnR4dCIpOworICAgIG1ha2VfcGF0aChkZW5pZWQsIHNpemVvZihk
ZW5pZWQpLCAiZGVuaWVkLnR4dCIpOworICAgIG1ha2VfcGF0aChyd2Rpciwgc2l6ZW9mKHJ3ZGly
KSwgInJ3Iik7CisgICAgbWFrZV9wYXRoKG5ld2ZpbGUsIHNpemVvZihuZXdmaWxlKSwgInJ3L25l
dy50eHQiKTsKKyAgICBtYWtlX3BhdGgob3V0c2lkZSwgc2l6ZW9mKG91dHNpZGUpLCAib3V0c2lk
ZS50eHQiKTsKKyAgICBtYWtlX3BhdGgoc3RhdHVzLCBzaXplb2Yoc3RhdHVzKSwgInN0YXR1cy50
eHQiKTsKKyAgICBtYWtlX3BhdGgobGluaywgc2l6ZW9mKGxpbmspLCAibGluay5jb25mIik7Cisg
ICAgbWFrZV9wYXRoKHJlYWxmaWxlLCBzaXplb2YocmVhbGZpbGUpLCAicmVhbC9yZXNvbHYuY29u
ZiIpOworICAgIG1ha2VfcGF0aChjb25mLCBzaXplb2YoY29uZiksICJjb25mL3NlcnZlci5jb25m
Iik7CisKKyAgICBzYW5kYm94X3J1bGVzX2FkZCgmcnVsZXMsIGFsbG93ZWQsIFNBTkRCT1hfUkVB
RCwgJmdjKTsKKyAgICBzYW5kYm94X3J1bGVzX2FkZCgmcnVsZXMsIGNvbmYsIE9QVElPTl9SRUFE
LCAmZ2MpOworICAgIHNhbmRib3hfcnVsZXNfYWRkKCZydWxlcywgc3RhdHVzLCBTQU5EQk9YX1JF
QUQgfCBTQU5EQk9YX1dSSVRFLCAmZ2MpOworICAgIHNhbmRib3hfcnVsZXNfYWRkKCZydWxlcywg
cndkaXIsIFNBTkRCT1hfQ1JFQVRFLCAmZ2MpOworICAgIHNhbmRib3hfcnVsZXNfYWRkKCZydWxl
cywgbGluaywgU0FOREJPWF9SRUFEIHwgU0FOREJPWF9SRVBMQUNFQUJMRSwgJmdjKTsKKyAgICBz
YW5kYm94X3J1bGVzX2FkZCgmcnVsZXMsICIvbm9uZXhpc3RlbnQvcGF0aC9pcy9za2lwcGVkIiwg
U0FOREJPWF9SRUFELCAmZ2MpOworCisgICAgaWYgKHNhbmRib3hfbGFuZGxvY2tfcmVzdHJpY3Qo
JnJ1bGVzLCBNX1dBUk4pIDwgMCkKKyAgICB7CisgICAgICAgIF9leGl0KENISUxEX1NLSVApOwor
ICAgIH0KKworICAgIC8qIHJlYWQtb25seSBmaWxlOiByZWFkIHllcywgd3JpdGUgbm8gKi8KKyAg
ICBDSElMRF9DSEVDSyh0cnlfb3BlbihhbGxvd2VkLCBPX1JET05MWSkgPT0gMCk7CisgICAgQ0hJ
TERfQ0hFQ0sodHJ5X29wZW4oYWxsb3dlZCwgT19XUk9OTFkpID09IEVBQ0NFUyk7CisKKyAgICAv
KiBzdGF0dXMtbGlrZSBmaWxlOiByZWFkLCB3cml0ZSBhbmQgdHJ1bmNhdGUgKi8KKyAgICBDSElM
RF9DSEVDSyh0cnlfb3BlbihzdGF0dXMsIE9fUkRXUiB8IE9fVFJVTkMpID09IDApOworCisgICAg
LyogYW55dGhpbmcgbm90IGxpc3RlZCBpcyBkZW5pZWQsIGluY2x1ZGluZyBjcmVhdGluZyBuZXcg
ZmlsZXMgKi8KKyAgICBDSElMRF9DSEVDSyh0cnlfb3BlbihkZW5pZWQsIE9fUkRPTkxZKSA9PSBF
QUNDRVMpOworICAgIENISUxEX0NIRUNLKHRyeV9vcGVuKG91dHNpZGUsIE9fV1JPTkxZIHwgT19D
UkVBVCkgPT0gRUFDQ0VTKTsKKyAgICBDSElMRF9DSEVDSyh0cnlfb3BlbigiL2V0Yy9wYXNzd2Qi
LCBPX1JET05MWSkgPT0gRUFDQ0VTKTsKKworICAgIC8qIGNyZWF0ZSBhbmQgcmVtb3ZlIGZpbGVz
IGluIGEgU0FOREJPWF9DUkVBVEUgZGlyZWN0b3J5ICovCisgICAgQ0hJTERfQ0hFQ0sodHJ5X29w
ZW4obmV3ZmlsZSwgT19XUk9OTFkgfCBPX0NSRUFUKSA9PSAwKTsKKyAgICBDSElMRF9DSEVDSyh1
bmxpbmsobmV3ZmlsZSkgPT0gMCk7CisgICAgQ0hJTERfQ0hFQ0sobWtkaXIobmV3ZmlsZSwgMDcw
MCkgIT0gMCAmJiBlcnJubyA9PSBFQUNDRVMpOworCisgICAgLyogZXhlY3V0aW5nIGFueXRoaW5n
IGlzIGRlbmllZDsgaWYgdGhlIGV4ZWMgZGlkIHN1Y2NlZWQsIHRoZSBzaGVsbAorICAgICAqIGV4
aXRzIHdpdGggMyBhbmQgdGhlIHBhcmVudCBzZWVzIHRoZSBmYWlsdXJlICovCisgICAgZXhlY2wo
Ii9iaW4vc2giLCAic2giLCAiLWMiLCAiZXhpdCAzIiwgKGNoYXIgKilOVUxMKTsKKyAgICBDSElM
RF9DSEVDSyhlcnJubyA9PSBFQUNDRVMpOworCisgICAgLyogcmVwbGFjZWFibGUgZmlsZXMgKGEg
c3ltbGluayB0byBhIGZpbGUsIGFuZCBhIHBsYWluIGZpbGUpIHN0YXkKKyAgICAgKiByZWFkYWJs
ZSwgYnV0IG5vdCB3cml0YWJsZSwgYWZ0ZXIgYmVpbmcgcmVwbGFjZWQgYnkgcmVuYW1lICovCisg
ICAgQ0hJTERfQ0hFQ0sodHJ5X29wZW4obGluaywgT19SRE9OTFkpID09IDApOworICAgIENISUxE
X0NIRUNLKHRyeV9vcGVuKGNvbmYsIE9fUkRPTkxZKSA9PSAwKTsKKyAgICBDSElMRF9DSEVDSyh3
cml0ZSh0b19wYXJlbnQsICZjLCAxKSA9PSAxKTsKKyAgICBDSElMRF9DSEVDSyhyZWFkKGZyb21f
cGFyZW50LCAmYywgMSkgPT0gMSk7CisgICAgQ0hJTERfQ0hFQ0sodHJ5X29wZW4obGluaywgT19S
RE9OTFkpID09IDApOworICAgIENISUxEX0NIRUNLKHRyeV9vcGVuKHJlYWxmaWxlLCBPX1dST05M
WSkgPT0gRUFDQ0VTKTsKKyAgICBDSElMRF9DSEVDSyh0cnlfb3Blbihjb25mLCBPX1JET05MWSkg
PT0gMCk7CisgICAgQ0hJTERfQ0hFQ0sodHJ5X29wZW4oY29uZiwgT19XUk9OTFkpID09IEVBQ0NF
Uyk7CisKKyAgICBnY19mcmVlKCZnYyk7CisgICAgX2V4aXQoMCk7Cit9CisKK3N0YXRpYyB2b2lk
Cit0ZXN0X2xhbmRsb2NrX2VuZm9yY2VkKHZvaWQgKipzdGF0ZSkKK3sKKyAgICBjaGFyIHBhdGhb
MTI4XSwgcGF0aDJbMTI4XTsKKyAgICBpbnQgdG9fcGFyZW50WzJdLCBmcm9tX3BhcmVudFsyXTsK
KyAgICBjaGFyIGM7CisKKyAgICBpZiAoIXNhbmRib3hfdHlwZV9zdXBwb3J0ZWQoU0FOREJPWF9M
QU5ETE9DSykpCisgICAgeworICAgICAgICBza2lwKCk7CisgICAgfQorCisgICAgc3RyY3B5KHRt
cGRpciwgIi90bXAvb3Zwbi1zYW5kYm94LVhYWFhYWCIpOworICAgIGFzc2VydF9ub25fbnVsbCht
a2R0ZW1wKHRtcGRpcikpOworCisgICAgbWFrZV9wYXRoKHBhdGgsIHNpemVvZihwYXRoKSwgImFs
bG93ZWQudHh0Iik7CisgICAgd3JpdGVfZmlsZShwYXRoLCAiYWxsb3dlZFxuIik7CisgICAgbWFr
ZV9wYXRoKHBhdGgsIHNpemVvZihwYXRoKSwgImRlbmllZC50eHQiKTsKKyAgICB3cml0ZV9maWxl
KHBhdGgsICJkZW5pZWRcbiIpOworICAgIG1ha2VfcGF0aChwYXRoLCBzaXplb2YocGF0aCksICJz
dGF0dXMudHh0Iik7CisgICAgd3JpdGVfZmlsZShwYXRoLCAic3RhdHVzXG4iKTsKKyAgICBtYWtl
X3BhdGgocGF0aCwgc2l6ZW9mKHBhdGgpLCAicnciKTsKKyAgICBhc3NlcnRfaW50X2VxdWFsKG1r
ZGlyKHBhdGgsIDA3MDApLCAwKTsKKyAgICBtYWtlX3BhdGgocGF0aCwgc2l6ZW9mKHBhdGgpLCAi
cmVhbCIpOworICAgIGFzc2VydF9pbnRfZXF1YWwobWtkaXIocGF0aCwgMDcwMCksIDApOworICAg
IG1ha2VfcGF0aChwYXRoLCBzaXplb2YocGF0aCksICJyZWFsL3Jlc29sdi5jb25mIik7CisgICAg
d3JpdGVfZmlsZShwYXRoLCAibmFtZXNlcnZlciAxOTIuMC4yLjFcbiIpOworICAgIG1ha2VfcGF0
aChwYXRoMiwgc2l6ZW9mKHBhdGgyKSwgImxpbmsuY29uZiIpOworICAgIGFzc2VydF9pbnRfZXF1
YWwoc3ltbGluayhwYXRoLCBwYXRoMiksIDApOworICAgIG1ha2VfcGF0aChwYXRoLCBzaXplb2Yo
cGF0aCksICJjb25mIik7CisgICAgYXNzZXJ0X2ludF9lcXVhbChta2RpcihwYXRoLCAwNzAwKSwg
MCk7CisgICAgbWFrZV9wYXRoKHBhdGgsIHNpemVvZihwYXRoKSwgImNvbmYvc2VydmVyLmNvbmYi
KTsKKyAgICB3cml0ZV9maWxlKHBhdGgsICJ2ZXJiIDNcbiIpOworCisgICAgYXNzZXJ0X2ludF9l
cXVhbChwaXBlKHRvX3BhcmVudCksIDApOworICAgIGFzc2VydF9pbnRfZXF1YWwocGlwZShmcm9t
X3BhcmVudCksIDApOworCisgICAgcGlkX3QgcGlkID0gZm9yaygpOworICAgIGFzc2VydF90cnVl
KHBpZCA+PSAwKTsKKyAgICBpZiAocGlkID09IDApCisgICAgeworICAgICAgICBjbG9zZSh0b19w
YXJlbnRbMF0pOworICAgICAgICBjbG9zZShmcm9tX3BhcmVudFsxXSk7CisgICAgICAgIGxhbmRs
b2NrX2NoaWxkKHRvX3BhcmVudFsxXSwgZnJvbV9wYXJlbnRbMF0pOworICAgIH0KKworICAgIC8q
IGNsb3NlIG91ciBjb3BpZXMgb2YgdGhlIGNoaWxkJ3MgZW5kcywgc28gdGhhdCBhIHJlYWQgcmV0
dXJucyBFT0YKKyAgICAgKiBpbnN0ZWFkIG9mIGJsb2NraW5nIGlmIHRoZSBjaGlsZCBleGl0cyBl
YXJseSAqLworICAgIGNsb3NlKHRvX3BhcmVudFsxXSk7CisgICAgY2xvc2UoZnJvbV9wYXJlbnRb
MF0pOworCisgICAgLyogcmVwbGFjZSByZWFsL3Jlc29sdi5jb25mIHdpdGggYSBuZXcgaW5vZGUs
IGxpa2Ugc3lzdGVtZC1yZXNvbHZlZCAqLworICAgIGludCByZXBsYWNlZCA9IDA7CisgICAgaWYg
KHJlYWQodG9fcGFyZW50WzBdLCAmYywgMSkgPT0gMSkKKyAgICB7CisgICAgICAgIG1ha2VfcGF0
aChwYXRoLCBzaXplb2YocGF0aCksICJyZWFsL3Jlc29sdi5jb25mLm5ldyIpOworICAgICAgICB3
cml0ZV9maWxlKHBhdGgsICJuYW1lc2VydmVyIDE5Mi4wLjIuMlxuIik7CisgICAgICAgIG1ha2Vf
cGF0aChwYXRoMiwgc2l6ZW9mKHBhdGgyKSwgInJlYWwvcmVzb2x2LmNvbmYiKTsKKyAgICAgICAg
cmVwbGFjZWQgPSByZW5hbWUocGF0aCwgcGF0aDIpID09IDA7CisKKyAgICAgICAgLyogYW5kIHRo
ZSBjb25maWcgZmlsZSwgbGlrZSBhbiBlZGl0b3Igb3Igc2VkIC1pIHdvdWxkICovCisgICAgICAg
IG1ha2VfcGF0aChwYXRoLCBzaXplb2YocGF0aCksICJjb25mL3NlcnZlci5jb25mLm5ldyIpOwor
ICAgICAgICB3cml0ZV9maWxlKHBhdGgsICJ2ZXJiIDRcbiIpOworICAgICAgICBtYWtlX3BhdGgo
cGF0aDIsIHNpemVvZihwYXRoMiksICJjb25mL3NlcnZlci5jb25mIik7CisgICAgICAgIHJlcGxh
Y2VkID0gcmVwbGFjZWQgJiYgcmVuYW1lKHBhdGgsIHBhdGgyKSA9PSAwOworICAgICAgICBhc3Nl
cnRfaW50X2VxdWFsKHdyaXRlKGZyb21fcGFyZW50WzFdLCAmYywgMSksIDEpOworICAgIH0KKwor
ICAgIGludCBzdGF0dXM7CisgICAgY2xvc2UoZnJvbV9wYXJlbnRbMV0pOworICAgIGFzc2VydF9p
bnRfZXF1YWwod2FpdHBpZChwaWQsICZzdGF0dXMsIDApLCBwaWQpOworICAgIGNsb3NlKHRvX3Bh
cmVudFswXSk7CisKKyAgICAvKiBjbGVhbiB1cCAqLworICAgIGNvbnN0IGNoYXIgKmZpbGVzW10g
PSB7ICJhbGxvd2VkLnR4dCIsICJkZW5pZWQudHh0IiwgInN0YXR1cy50eHQiLCAibGluay5jb25m
IiwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAicmVhbC9yZXNvbHYuY29uZiIsICJydy9u
ZXcudHh0IiwgImNvbmYvc2VydmVyLmNvbmYiIH07CisgICAgZm9yIChzaXplX3QgaSA9IDA7IGkg
PCBTSVpFKGZpbGVzKTsgKytpKQorICAgIHsKKyAgICAgICAgbWFrZV9wYXRoKHBhdGgsIHNpemVv
ZihwYXRoKSwgZmlsZXNbaV0pOworICAgICAgICB1bmxpbmsocGF0aCk7CisgICAgfQorICAgIG1h
a2VfcGF0aChwYXRoLCBzaXplb2YocGF0aCksICJyZWFsIik7CisgICAgcm1kaXIocGF0aCk7Cisg
ICAgbWFrZV9wYXRoKHBhdGgsIHNpemVvZihwYXRoKSwgImNvbmYiKTsKKyAgICBybWRpcihwYXRo
KTsKKyAgICBtYWtlX3BhdGgocGF0aCwgc2l6ZW9mKHBhdGgpLCAicnciKTsKKyAgICBybWRpcihw
YXRoKTsKKyAgICBybWRpcih0bXBkaXIpOworCisgICAgYXNzZXJ0X3RydWUoV0lGRVhJVEVEKHN0
YXR1cykpOworICAgIGlmIChXRVhJVFNUQVRVUyhzdGF0dXMpID09IENISUxEX1NLSVApCisgICAg
eworICAgICAgICAvKiBrZXJuZWwgd2l0aG91dCBMYW5kbG9jayBzdXBwb3J0ICovCisgICAgICAg
IHNraXAoKTsKKyAgICB9CisgICAgYXNzZXJ0X2ludF9lcXVhbChXRVhJVFNUQVRVUyhzdGF0dXMp
LCAwKTsKKyAgICBhc3NlcnRfdHJ1ZShyZXBsYWNlZCk7Cit9CisjZW5kaWYgLyogaWYgZGVmaW5l
ZChUQVJHRVRfTElOVVgpICYmIGRlZmluZWQoSEFWRV9MSU5VWF9MQU5ETE9DS19IKSAqLworCitj
b25zdCBzdHJ1Y3QgQ01Vbml0VGVzdCBzYW5kYm94X3Rlc3RzW10gPSB7CisgICAgY21vY2thX3Vu
aXRfdGVzdCh0ZXN0X3BhcnNlX3R5cGUpLAorICAgIGNtb2NrYV91bml0X3Rlc3QodGVzdF9ydWxl
c19hZGRfZ3Jvd3MpLAorICAgIGNtb2NrYV91bml0X3Rlc3QodGVzdF9idWlsZF9ydWxlc19mcm9t
X29wdGlvbnMpLAorICAgIGNtb2NrYV91bml0X3Rlc3QodGVzdF9idWlsZF9ydWxlc19zaW5nbGVf
ZW50cnkpLAorI2lmIGRlZmluZWQoVEFSR0VUX0xJTlVYKSAmJiBkZWZpbmVkKEhBVkVfTElOVVhf
TEFORExPQ0tfSCkKKyAgICBjbW9ja2FfdW5pdF90ZXN0KHRlc3RfbGFuZGxvY2tfZW5mb3JjZWQp
LAorI2VuZGlmCit9OworCitpbnQKK21haW4odm9pZCkKK3sKKyAgICBvcGVudnBuX3VuaXRfdGVz
dF9zZXR1cCgpOworICAgIHJldHVybiBjbW9ja2FfcnVuX2dyb3VwX3Rlc3RzKHNhbmRib3hfdGVz
dHMsIE5VTEwsIE5VTEwpOworfQotLSAKMi41My4wCgo=
--000000000000a69e940661ab7b77
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--000000000000a69e940661ab7b77
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--000000000000a69e940661ab7b77--

