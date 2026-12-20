Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A75606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 03:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=K0cfHYOm;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OdPUXWrB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BHRcT5Zm;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7BKzs2M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Content-Type:To:Message-ID:Date
	:MIME-Version:References:In-Reply-To:From:Sender:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1LSerLydz68vRJE3or1sbaJV7PUkQl2UwR80wUxEqDc=; b=K0cfHYOmSnGOpTGtMFwVRNuIBC
	+5hEP41Q5WGB5x/LkjLSdYJziH5g7kIoC+EsHQs8bSYMDzhu47yJJv8TIcl6D9unNjU7kUvm4MLoi
	Zm0bJyaV3X7svAHTLz+rBHBq3TGU5Iki3zzyNMxtby4HK61mKLe08FqNzEWib6Wm76bg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xf84Y-000000004FG-0KN7;
	Sun, 20 Dec 2026 03:58:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <robsonapwork@gmail.com>) id 1xf84W-000000004FA-2zfD
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 03:58:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:Subject:Message-ID:Date:
 MIME-Version:References:In-Reply-To:From:Sender:Reply-To:Cc:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=L2IolDnuoJxocVcpXMGGpmplndD6q5ZzQPnd3Rthj00=; b=O
 dPUXWrBfrXUzmLwZA2GU9o8ei/QzVIjzyk1Fcj9nj5LBkebp0F9EJAYg2DY1Er+n/2kj5MrnYGvJK
 V2ip6TTVVyPtPn+0RetyQxltjLTJqrWoWlV6sr38g/mdILJD3RxQub3ILYVel0Dl2WkwncmM/vQV1
 OnonOS7abGwk4UQI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:Subject:Message-ID:Date:MIME-Version:References:
 In-Reply-To:From:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L2IolDnuoJxocVcpXMGGpmplndD6q5ZzQPnd3Rthj00=; b=BHRcT5Zm8YHwudTiJavx22kHs0
 L5RuDJOQlQ5Tly572HC9bLC6YxVAy+g0bnOmYja786p6DzdJ/cVp9ZIJfdzQmIV3xlPp0Xg0hyROg
 lzLpDFGGEw7ERSfYyUCn+NhcBU/Vqqvu074vDJdeimLYPvlGFQyJtvuGztqSTrM+hJuQ=;
Received: from mail-ej1-f47.google.com ([209.85.218.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xf84V-00000000050-43ip for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 03:58:56 +0000
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c598e30a5a8so201209066b.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 19:58:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797739129; cv=none;
 d=google.com; s=arc-20260327;
 b=ib+cyk0Vk2mxpqraH3m0krVLBlyqafXW/odzL1rMoCYk5rTNLYKeVxX19psr+EkSwF
 hUk7xDc0XbKeCgD9UtwUpc610LkmAHCqbBL5fmDhs6s0wAnC3nW4Q7DpS/PWb/1H5IU/
 +ZycbfejaoqW3PTMfTGcrLV30Fuwsd9RMemx/EvkSNIkd1bnztrxV7PatYKF3Eb7p9L2
 qcnH4yVCgwo8Rcx1O2q4m61Xb+9j/CcvscRy+Fq2hDI81vGnfH3Qvdi2aD+XsFlZkrks
 VK3pbIau7f1N8n59OPcPdraLv831ZET/AUtGLKN93ffbnk5F7lCmDZvZ54JtialmUGzz
 TH1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:mime-version:references:in-reply-to:from
 :dkim-signature;
 bh=L2IolDnuoJxocVcpXMGGpmplndD6q5ZzQPnd3Rthj00=;
 fh=4NbAC/LsuMLI0S0hprUlLSLCiHwg6SCAifhH718Jh0Q=;
 b=rFBcct6ClnhE23gCz5oq+9w47JoJpo1r/FwC8DdpaDwxAcYuPb8bCsq4RUA6Gzrtbp
 HCj0atTKf5nFKqj5ey0o6aJSAqgIakDV67pB+Ox7qyA8ff1b4xlzcsUUs3zUluGt4DvT
 Zpj+EqKt3RwlNKmBDaS7SxTxdTCHUgvwp0u1DMr+Gh6hMr3+Jd9zUv3nE4AH5GtQguG/
 ORs6dNr5SCOE8iA7NLYaoB1mRMNci56SqY+ExxVcM+WLnuA6agB11ek2opRF8TA7xIH8
 HqztXOlDyWaF279VQi3b17V2ZGR4/O181BMYr+pRcZg7jD6HNWvn/EzF9F9uU9PR2FXZ
 hPiw==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797739129; x=1798343929; darn=lists.sourceforge.net;
 h=content-type:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=L2IolDnuoJxocVcpXMGGpmplndD6q5ZzQPnd3Rthj00=;
 b=E7BKzs2MgvbGCG9vu5A+dVlFzYdnR6ZSE/DV7chlx6qHYQdsNoEMcE4tJsSOZ50EK5
 4tIywOEeXbi9hxGzq0Pna7MCb2+QpI1S2yQLAme/OXdCEr5WYtnIkeKPQcHnsZrB6V6Y
 vrYFH0DVykppXZCjG8ZA4QWGJMJ8gKOdnz3wzktpMYrVx5gEfQBJpWHlTGrp8ZYoPiSl
 J6JA/kVK5InLKHHIHCe5sRh8zw2RTOhfWwTVc/iTdHax3QaXspaBNzgV5EMXikrLs4km
 fi1fO0i3THZdlbRBNzprZfx48Jot9XgQt+RO8ULv5B9lczlQjWfE/YT4LFwR4esRLHni
 zCsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797739129; x=1798343929;
 h=content-type:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L2IolDnuoJxocVcpXMGGpmplndD6q5ZzQPnd3Rthj00=;
 b=EY9lCUrvnIxNYPe8CFR3en4I4mhDYHMyAte1hKw02dKujr78UPXa9FRT0+t2ofZC7n
 kxNkGs4NriOipiHtyjJ5Jq/ekl3rP5d6wAuK31lrWJwWCbti3IcRnN/Exyhbv/MOl330
 e29LPE4qSkpN8qDhA7+mAfGZYsTuUq9aAM1FUCc0NB6D7SE0lN8sbGDAVxYpqbv5+ns8
 DVGcoAKauFuW2gd7iIUXEl2TUuqbvwJjZxvG4xFuFPzWi99POKeZxG7FpBgnc2W74EDr
 ueVSjnlP/pzWr7QMewiiFkpK0iXcUd+cvDrVeBybinuiF5k3Mjnju6WYHenMd2MTRdlB
 py1g==
X-Gm-Message-State: AB4q+uH5rE1rcB82smrITLTvq8xVugauuz4j2SjMAeMoVUexCoF2Onlp
 oCRmZvHSCaNvqb9lwya+gcm3FfVq8M2ZWHJ1tTUYDIdUqgCa+TCvjdbq/squIh6C9FeXcEn60/G
 Zi+fFzGa1lepi0ZeRfSMG4SazwMff0OEoIQ==
X-Gm-Gg: AZFdTZfiP1z+HoNA4nIVvDJPJsZWtjmlcVNflWa6PUMv3rRe7/2F4u+wXBalcokwkJz
 u98eDGxDb+ejw7/guFIUQ74zmecatTjyiwK0IF0YQUHoF5E4SVRKSXwXXzQIZ2PLVextJzHbmEI
 /CwTcjNExq4xfkjQAt1uS8oUEpcR3+9h4keKJASdxkbSFWX5XF5MoPAUUWm6Zmf0OydNauTRVQf
 Ri2sO003J1MfdFj+k9ESBirXEh//FNhNi+czho6qrQlNypPu7bJj+pAlmlzGrsqSKAzmDTC0pEn
 CbMr9X2TQSDnfCfvyYH2bQshEutXqZhKQI1Jgkqj41zKH078zPQj+iWa0q512/U+SSJzDf8Q+ld
 fvkmFqPecyYYFhZ/lnlunbBlGl0P7Cjk1rgixKdVffxjWz+xZIEpXr3HROWI=
X-Received: by 2002:a17:907:c13:b0:c55:8878:c563 with SMTP id
 a640c23a62f3a-c599c719286mr159013566b.45.1797739129173; Sat, 19 Dec 2026
 19:58:49 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 21:58:48 -0600
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 03:58:47 +0000
From: Robson Pereira <robsonapwork@gmail.com>
In-Reply-To: <CAKcchas-5iULqOVx0OUBSnBuU65G_vFV_oj7_DUC+4G15b_hhw@mail.gmail.com>
References: <CAKcchas-5iULqOVx0OUBSnBuU65G_vFV_oj7_DUC+4G15b_hhw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 21:58:48 -0600
X-Gm-Features: Aa3M54rKJIrVpGZSZdhTmU9TPL-gXUnmI5Q6oICx27xP6g5tZYI86vOtpRdnkGA
Message-ID: <CAKcchat96pEsU022XePumje=nho5RDMPyZAsKTR0LEm0yzuhWQ@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
Content-Type: multipart/mixed; boundary="00000000000031b612066308c2e5"
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xf84V-00000000050-43ip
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000031b612066308c2e5
Content-Type: multipart/alternative; boundary="00000000000031b610066308c2e3"

--00000000000031b610066308c2e3
Content-Type: text/plain; charset="UTF-8"

Hi,

A follow-up with a real test, since the first one only faked DCO
with gdb.

This time it ran in a VM with a 7.0 kernel and the ovpn module,
with a server and a client in two network namespaces. Without the
patch both sides use an ovpn device even with the options set, and
the options do nothing: a ping to a --client-nat address gets no
reply, and IPv6 still goes through with --block-ipv6 on either the
client or the server. With the patch, the side that has the option
gets a tun device, prints the note, and the option works (the NAT'd
ping is answered, IPv6 gets "Destination unreachable"). With neither
option both sides stay on DCO. make check passes, and t_net.sh, which
needs a dummy interface my first box didn't have, passes in the VM.

On pushed options, which I left alone last time: the same test shows
a DCO client still ignores a pushed client-nat or block-ipv6. The
attached second patch refuses them in dco_check_pull_options(),
like a missing peer-id, so the client stops with a message that
points to --disable-dco. That means a client that connects today
(with the option silently ignored) would stop connecting, so it's
your call; the first patch works without it. PUSH_UPDATE can't add
them later, since DCO clients don't announce push-update support.

Tested on Linux only. The check is in common code, but I haven't
run it with dco-win or FreeBSD.

Robson

On Sat, Dec 19, 2026 03:12 PM, Robson Pereira <robsonapwork@gmail.com>
wrote:

> Hi,
>
> This is for GitHub #1165: --client-nat only works in userspace, so
> with DCO it silently does nothing. The patch adds it to
> dco_check_option(), next to --fragment and compression, so OpenVPN
> falls back to the userspace data path and prints a note saying why.
>
> I added --block-ipv6 as well, since it is in the same situation (the
> ICMPv6 answer is built in process_ip_header()), and there it means
> IPv6 goes into the tunnel even though the config asks to block it.
> Happy to drop that half if you'd rather keep this to client-nat.
> (It doesn't touch the server-side direction problem from #1191, which
> PR #1197 is working on.)
>
> I don't have a kernel with ovpn here, so I tested with a DCO-enabled
> build and gdb forcing dco_available() to return true: before the
> patch OpenVPN kept DCO on with either option, now it turns it off and
> prints the note. Without the options nothing changes. make check
> passes, apart from t_net, which needs a dummy interface my test box
> doesn't have.
>
> One thing I left alone: a server can also push both options, and a
> DCO client still ignores them then. Rejecting them in
> dco_check_pull_options() would stop clients that connect fine today,
> so that seemed like your call. I can add it if you want.
>
> Patch attached (git format-patch). Frank, if Gerrit is easier, feel
> free to push it there like last time. It was written with help from
> Claude, as the Assisted-by line says.
>
> Robson
>

--00000000000031b610066308c2e3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi,<br><br>A follow-up with a real test, sinc=
e the first one only faked DCO<br>with gdb.<br><br>This time it ran in a VM=
 with a 7.0 kernel and the ovpn module,<br>with a server and a client in tw=
o network namespaces. Without the<br>patch both sides use an ovpn device ev=
en with the options set, and<br>the options do nothing: a ping to a --clien=
t-nat address gets no<br>reply, and IPv6 still goes through with --block-ip=
v6 on either the<br>client or the server. With the patch, the side that has=
 the option<br>gets a tun device, prints the note, and the option works (th=
e NAT&#39;d<br>ping is answered, IPv6 gets &quot;Destination unreachable&qu=
ot;). With neither<br>option both sides stay on DCO. make check passes, and=
 t_net.sh, which<br>needs a dummy interface my first box didn&#39;t have, p=
asses in the VM.<br><br>On pushed options, which I left alone last time: th=
e same test shows<br>a DCO client still ignores a pushed client-nat or bloc=
k-ipv6. The<br>attached second patch refuses them in dco_check_pull_options=
(),<br>like a missing peer-id, so the client stops with a message that<br>p=
oints to --disable-dco. That means a client that connects today<br>(with th=
e option silently ignored) would stop connecting, so it&#39;s<br>your call;=
 the first patch works without it. PUSH_UPDATE can&#39;t add<br>them later,=
 since DCO clients don&#39;t announce push-update support.<br><br>Tested on=
 Linux only. The check is in common code, but I haven&#39;t<br>run it with =
dco-win or FreeBSD.<br><br>Robson<br></div></body></html><br><div class=3D"=
gmail_extra"><div>On Sat, Dec 19, 2026 03:12 PM, Robson Pereira &lt;<a href=
=3D"mailto:robsonapwork@gmail.com">robsonapwork@gmail.com</a>&gt; wrote:<br=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex"><div><div dir=3D"auto">Hi,<br><br>This is f=
or GitHub #1165: --client-nat only works in userspace, so<br>with DCO it si=
lently does nothing. The patch adds it to<br>dco_check_option(), next to --=
fragment and compression, so OpenVPN<br>falls back to the userspace data pa=
th and prints a note saying why.<br><br>I added --block-ipv6 as well, since=
 it is in the same situation (the<br>ICMPv6 answer is built in process_ip_h=
eader()), and there it means<br>IPv6 goes into the tunnel even though the c=
onfig asks to block it.<br>Happy to drop that half if you&#39;d rather keep=
 this to client-nat.<br>(It doesn&#39;t touch the server-side direction pro=
blem from #1191, which<br>PR #1197 is working on.)<br><br>I don&#39;t have =
a kernel with ovpn here, so I tested with a DCO-enabled<br>build and gdb fo=
rcing dco_available() to return true: before the<br>patch OpenVPN kept DCO =
on with either option, now it turns it off and<br>prints the note. Without =
the options nothing changes. make check<br>passes, apart from t_net, which =
needs a dummy interface my test box<br>doesn&#39;t have.<br><br>One thing I=
 left alone: a server can also push both options, and a<br>DCO client still=
 ignores them then. Rejecting them in<br>dco_check_pull_options() would sto=
p clients that connect fine today,<br>so that seemed like your call. I can =
add it if you want.<br><br>Patch attached (git format-patch). Frank, if Ger=
rit is easier, feel<br>free to push it there like last time. It was written=
 with help from<br>Claude, as the Assisted-by line says.<br><br>Robson<br><=
/div></div></blockquote></div></div>

--00000000000031b610066308c2e3--
--00000000000031b612066308c2e5
Content-Type: text/x-patch; charset="UTF-8"; 
	name="0002-dco-refuse-pushed-client-nat-and-block-ipv6.patch"
Content-Disposition: attachment; 
	filename="0002-dco-refuse-pushed-client-nat-and-block-ipv6.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: 998e5e618d13c302_0.1

RnJvbSA1ZjFiZDA3NjkwMTMwZWU5NjE1Y2JiMmZmZTk3YjRlMDFhZWI5OWFjIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2Jzb24gUGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWlsLmNv
bT4KRGF0ZTogU3VuLCAyMCBEZWMgMjAyNiAwMTo1MzoyMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hd
IGRjbzogcmVmdXNlIHB1c2hlZCAtLWNsaWVudC1uYXQgYW5kIC0tYmxvY2staXB2NgoKVGhlIHBy
ZXZpb3VzIHBhdGNoIG1ha2VzIE9wZW5WUE4gZmFsbCBiYWNrIHRvIHRoZSB1c2Vyc3BhY2UgZGF0
YSBwYXRoCndoZW4gZWl0aGVyIG9wdGlvbiBpcyBpbiB0aGUgbG9jYWwgY29uZmlnLiBBIHNlcnZl
ciBjYW4gYWxzbyBwdXNoCnRoZW0sIGFuZCB0aGVuIGEgRENPIGNsaWVudCBzdGlsbCBpZ25vcmVz
IHRoZW06IHB1c2hlZCBjbGllbnQtbmF0CnJ1bGVzIGFyZSBuZXZlciBhcHBsaWVkLCBhbmQgYSBw
dXNoZWQgYmxvY2staXB2NiBsZXRzIElQdjYgaW50byB0aGUKdHVubmVsLgoKQnkgdGhlIHRpbWUg
dGhlIHB1c2ggcmVwbHkgYXJyaXZlcyB0aGUgY29ubmVjdGlvbiBpcyBhbHJlYWR5IHNldCB1cApm
b3Igb2ZmbG9hZCwgc28gdHJlYXQgdGhlbSBsaWtlIGEgbWlzc2luZyBwZWVyLWlkIGluCmRjb19j
aGVja19wdWxsX29wdGlvbnMoKTogcmVmdXNlIHRoZSBwdXNoIHdpdGggYSBtZXNzYWdlIHRoYXQg
cG9pbnRzCnRvIC0tZGlzYWJsZS1kY28uCgpUZXN0ZWQgd2l0aCB0aGUgb3ZwbiBtb2R1bGUgb24g
TGludXggNy4wIChzZXJ2ZXIgYW5kIGNsaWVudCBpbiB0d28KbmV0d29yayBuYW1lc3BhY2VzKTog
YmVmb3JlLCB0aGUgY2xpZW50IGNvbm5lY3RlZCBhbmQgaWdub3JlZCBib3RoCnB1c2hlZCBvcHRp
b25zOyBub3cgaXQgbG9ncyAiU2VydmVyIHB1c2hlZCAtLWJsb2NrLWlwdjYsIHdoaWNoIGlzIG5v
dApzdXBwb3J0ZWQgd2l0aCBkYXRhIGNoYW5uZWwgb2ZmbG9hZCIgKG9yIHRoZSAtLWNsaWVudC1u
YXQgb25lKSBhbmQKZG9lcyBub3QgY29ubmVjdC4gV2l0aG91dCB0aGUgcHVzaGVkIG9wdGlvbnMg
bm90aGluZyBjaGFuZ2VzLgpQVVNIX1VQREFURSBjYW4ndCBkZWxpdmVyIHRoZW0gZWl0aGVyLCBz
aW5jZSBEQ08gY2xpZW50cyBkb24ndAphbm5vdW5jZSBJVl9QUk9UT19QVVNIX1VQREFURS4KCkFz
c2lzdGVkLWJ5OiBDbGF1ZGUgQ29kZTpjbGF1ZGUtb3B1cy01LTUKU2lnbmVkLW9mZi1ieTogUm9i
c29uIFBlcmVpcmEgPHJvYnNvbmFwd29ya0BnbWFpbC5jb20+Ci0tLQogc3JjL29wZW52cG4vZGNv
LmMgfCAxNyArKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDE3IGluc2VydGlvbnMo
KykKCmRpZmYgLS1naXQgYS9zcmMvb3BlbnZwbi9kY28uYyBiL3NyYy9vcGVudnBuL2Rjby5jCmlu
ZGV4IGE1NWYwZDFhLi5lNzlkYzhiZiAxMDA2NDQKLS0tIGEvc3JjL29wZW52cG4vZGNvLmMKKysr
IGIvc3JjL29wZW52cG4vZGNvLmMKQEAgLTUzNyw2ICs1MzcsMjMgQEAgZGNvX2NoZWNrX3B1bGxf
b3B0aW9ucyhtc2dsdmxfdCBtc2dsZXZlbCwgY29uc3Qgc3RydWN0IG9wdGlvbnMgKm8pCiAgICAg
ICAgICAgICAgICAgICAgICAgImZvcm1hdCByZXF1aXJlZCBmb3IgZGF0YSBjaGFubmVsIG9mZmxv
YWQiKTsKICAgICAgICAgcmV0dXJuIGZhbHNlOwogICAgIH0KKworICAgIC8qIHNlZSBkY29fY2hl
Y2tfb3B0aW9uKCk6IHdoZW4gdGhlc2UgYXJlIHB1c2hlZCwgdGhlIGNvbm5lY3Rpb24gaXMKKyAg
ICAgKiBhbHJlYWR5IHNldCB1cCBmb3Igb2ZmbG9hZCwgc28gd2UgY2FuIG9ubHkgcmVmdXNlIHRo
ZW0gKi8KKyAgICBpZiAoby0+Y2xpZW50X25hdCkKKyAgICB7CisgICAgICAgIG1zZyhtc2dsZXZl
bCwgIk9QVElPTlMgSU1QT1JUOiBTZXJ2ZXIgcHVzaGVkIC0tY2xpZW50LW5hdCwgd2hpY2ggaXMg
bm90ICIKKyAgICAgICAgICAgICAgICAgICAgICAic3VwcG9ydGVkIHdpdGggZGF0YSBjaGFubmVs
IG9mZmxvYWQiKTsKKyAgICAgICAgcmV0dXJuIGZhbHNlOworICAgIH0KKworICAgIGlmIChvLT5i
bG9ja19pcHY2KQorICAgIHsKKyAgICAgICAgbXNnKG1zZ2xldmVsLCAiT1BUSU9OUyBJTVBPUlQ6
IFNlcnZlciBwdXNoZWQgLS1ibG9jay1pcHY2LCB3aGljaCBpcyBub3QgIgorICAgICAgICAgICAg
ICAgICAgICAgICJzdXBwb3J0ZWQgd2l0aCBkYXRhIGNoYW5uZWwgb2ZmbG9hZCIpOworICAgICAg
ICByZXR1cm4gZmFsc2U7CisgICAgfQorCiAgICAgcmV0dXJuIHRydWU7CiB9CiAKLS0gCjIuNDMu
MAoK
--00000000000031b612066308c2e5
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--00000000000031b612066308c2e5
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--00000000000031b612066308c2e5--

