Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006EE606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 10:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AhMILjx6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=U1ShJ6Sh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WoHqy4db
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:In-Reply-To:
	MIME-Version:References:Message-ID:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nSyGGL7gL9Nc4kd7Dmk+of8g3R45YKncXR3H5VBp4xc=; b=AhMILjx69loxciG1vXYPvmFcRE
	r0Hp8ENDvW3k/ApVnzNzBxDGIsPxDFE32C6W8n7mhfQp1QQWbEJ1569NmrXstdEDh+BoXC6PF7HT6
	2zJ9VhXRFyqxwOurJDy20/9FkiWixX4xh2+rFJc7CaALK4/A/EjsQHy9KL8KrMb4yiQ8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhOcI-000000003iR-3XFk;
	Sat, 26 Dec 2026 10:03:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xhOcE-000000003iE-2VkP for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 10:03:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OPF775d1ixPAFCX0f+QryqcqQAsxN0rb9V72UlMQU7w=; b=U1ShJ6ShjfJLjk29dlYFTqQjs7
 kiKdP88EkOG+XzEO9pG0NBMe3Rep2gHkbHIxMydkkjJ+SGt8OvQ4R7O4Z/QY5i9vezJOZTShYCk6y
 3ZVxW5igki5LzsZ4JVzhocahEYPRv3cWoGqxn1Sen+BM1MpUAKLvHhrmgFolJapeS93U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OPF775d1ixPAFCX0f+QryqcqQAsxN0rb9V72UlMQU7w=; b=WoHqy4dbELVllhNXzJlzxF7WxJ
 O5Tfq4JH9wu5jxgwOd/uNsubJZkWOtu3C+psyZVmK+btjOCmMH5I8c9reCKtZ+QHqQ1Q8bSCR4UR1
 ZwfIeAXN2YhMW164B2MxRLkciA4HfLqNjxxWhp4+76OE0zVzu+3QZC7vXLXp41CrgFSc=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xhOcC-0000000082g-2xd4 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 10:03:06 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BQA2v8r061098;
 Sat, 26 Dec 2026 11:02:57 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BQA2vt7061097;
 Sat, 26 Dec 2026 11:02:57 +0100 (CET) (envelope-from gert)
Date: Sat, 26 Dec 2026 11:02:57 +0100
From: Gert Doering <gert@greenie.muc.de>
To: gofur <gofursp@gmail.com>
Message-ID: <ay-QzJGTkHOxC50F@greenie.muc.de>
References: <20261226095252.28429-1-gofursp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261226095252.28429-1-gofursp@gmail.com>
X-mgetty-docs: http://mgetty.greenie.net/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xhOcC-0000000082g-2xd4
Subject: Re: [Openvpn-devel] [PATCH] options: ignore pushed --route-method
 and --bind-dev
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
Content-Type: multipart/mixed; boundary="===============5964798190095581720=="
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5964798190095581720==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="YUyS+fvquSJ3fY23"
Content-Disposition: inline

--YUyS+fvquSJ3fY23
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Sat, Dec 26, 2026 at 04:52:51PM +0700, gofur wrote:
> Two client-local options can currently be set by a server through
> PUSH_REPLY, overriding the local configuration: --route-method on
> Windows and --bind-dev on Linux.

Thanks for the report and the patch.  Indeed we should fix that.

This said:

> @@ -4984,7 +4984,14 @@ add_option(struct options *options, char *p[], boo=
l is_inline, const char *file,
>      else if (streq(p[0], "bind-dev") && p[1])
>      {
>          VERIFY_PERMISSION(OPT_P_SOCKFLAGS);
> -        if (strlen(p[1]) < IFNAMSIZ)
> +        if (pull_mode)
> +        {
> +            /* which local device to bind to is a local decision, a serv=
er
> +             * must not be able to move the client socket to another
> +             * interface (the value would also survive SIGUSR1 restarts)=
 */
> +            msg(M_WARN, "WARNING: ignoring pushed --bind-dev");
> +        }
> +        else if (strlen(p[1]) < IFNAMSIZ)

=2E.. I would prefer if we can find some OPT_P setting that is not pushable
instead.  Adding extra code when we can doit in VERIFY_PERMISSION() should
be avoided.

This does not need to stay OPT_P_SOCKFLAGS - these OPT_P things are basical=
ly
just ways to group "these 5 options are all sort of similar, and should have
identical permissions".

Now, the only other use of OPT_P_SOCKFLAGS is "socket-flags", which is
a no-op these days...  so maybe just make this one non-pushable, and be
done with.


> @@ -6306,7 +6313,14 @@ add_option(struct options *options, char *p[], boo=
l is_inline, const char *file,
>      else if (streq(p[0], "route-method") && p[1] && !p[2])
>      {
>          VERIFY_PERMISSION(OPT_P_ROUTE_EXTRAS);
> -        if (streq(p[1], "adaptive"))
> +        if (pull_mode)
> +        {
> +            /* how routes are added locally (in particular via the
> +             * interactive service) is a local decision, a server must
> +             * not be able to override it */
> +            msg(M_WARN, "WARNING: ignoring pushed --route-method");
> +        }
> +        else if (streq(p[1], "adaptive"))

Same thing here, but I'm afraid (actually I'm really sure...) there are
people whose setup relies on having the server push this.  So maybe we
need to combine this into "if (pull_mode && options->msg_channel)"
to get the desired result without side effects on existing setups.

This said, route-method is planned to go away, I'm just not sure how
much progress Heiko made with that ;-)

gert
--=20
"If was one thing all people took for granted, was conviction that if you=
=20
 feed honest figures into a computer, honest figures come out. Never doubte=
d=20
 it myself till I met a computer with a sense of humor."
                             Robert A. Heinlein, The Moon is a Harsh Mistre=
ss

Gert Doering - Munich, Germany                             gert@greenie.muc=
=2Ede

--YUyS+fvquSJ3fY23
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQHPBAEBCAA5FiEEti5qK05WVwt73GvgHYKe/spWKBIFAmsvkM8bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwzAAoJEB2Cnv7KVigSJgoL/3DQpQ1V+giHXai8L4Ul
GgKRLb3vgNMPaT2/Sr707Qe22y42GM1oXdYivPPjfmxI4Yl93ikMicqj4FZ6tF72
f+e/xELnNoJ/09XK7LaCbuCwjyc5xY/nTrB0UmycBcP1fyZR/7+t43G92LAM1W9M
ux+1xV8OKEKQ9zHBXTW+JafeJyZGjts8C379h69fNtlUMyg/GvpLAeWezp9iNukS
J2/Gx7cPmN1gmEnqZSG4uVVn4SFUHiGjFEkw/gOqA92AqF3ZQraoOABeBkgVeXtW
J4A/Cgb9U03EYrgvyzqhMnzzji72dGY66433nvAJ+zi4mgQL+1i9SbTCu9nxndQ6
w3DK8zSEwWKkglBND8Cd+CZae+rZcTlNYw/lFA3iH7WJxcINAk8wge/mpiqI5ppm
m0aGMoK2G6tWEnzdq1Je9mOl5V4NhzuZeyl5o2dV5t+x/1xPx+wnqxfnWM/MGJz3
1zqk1CZCckiu3NIVKr5vmAPUMJHV/+/azUhSmB7CsuLxmQ==
=fu1s
-----END PGP SIGNATURE-----

--YUyS+fvquSJ3fY23--


--===============5964798190095581720==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5964798190095581720==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5964798190095581720==--

