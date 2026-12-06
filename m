Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA64606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 15:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=blwqN4Px;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AKyu5DLf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QLb9OhnR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:In-Reply-To:
	MIME-Version:References:Message-ID:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Zly3iRxNOBwBB726J3vSnDsHRILRQg2H9K87E4XCJ3Q=; b=blwqN4Px+mX1nGL7ZQn+FmEGHY
	j0HQb9vU7mK2kycZD70u5+UBw7GxzFyYa2JYgpaIe8TEHaUmtfYPswrxHUV6I7s5v/mFktEMm4fEd
	MVxmtW0YOpZNfme4aEiQC4Lzo7B5QhTjOodOW0mgAl3EmucXRTOkX0jitAjAJh9LkzW4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaDvT-000000002L0-01aA;
	Sun, 06 Dec 2026 15:13:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xaDvR-000000002Kl-1WJ2 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 15:13:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zbNXE6tmeG0Ci5FpVHrHl8axQbVZv/qvu2vTTV/uEmc=; b=AKyu5DLfWn9UKu6PiLL8fxBdiA
 nsPyeuUwNLs6SbT0pGWaEk1XCXjF8fkMUwceQFMafdS69qhh9JjoaClZ/F23rfIz0LarLaN4LXlZy
 +vvXBDWyYjMLzGQL4/igtpAVH8p0fBmBLC+ZTduWJqpa/1J2I3UbrjE7wC+IFVXdb16M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zbNXE6tmeG0Ci5FpVHrHl8axQbVZv/qvu2vTTV/uEmc=; b=QLb9OhnRnKVAGAPYFvpAYIX31o
 rceA4Rjv9/+pOlEgCho/DyNlLTJ7UlZXHLTkkL5xwswT98KOsqFEo+B7OYTImy/D7cMwNFTE/miwd
 7EJgG6PfuLEuc9VjO6cJtxI+OGAbGZaA+51ZmdXb/I2uL5Xgh+lKSUfZ8KuOx5No16ss=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaDvQ-000000007jx-1S6X for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 15:13:17 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B6FD87w018384;
 Sun, 6 Dec 2026 16:13:08 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B6FD8qF018383;
 Sun, 6 Dec 2026 16:13:08 +0100 (CET) (envelope-from gert)
Date: Sun, 6 Dec 2026 16:13:08 +0100
From: Gert Doering <gert@greenie.muc.de>
To: Aravind O R <aravindor@gmail.com>
Message-ID: <axV7gGhm3NhEx0YP@greenie.muc.de>
References: <20261204142849.11091-1-gert@greenie.muc.de>
 <202612061316.6B6DG3Da014240@chekov.greenie.muc.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <202612061316.6B6DG3Da014240@chekov.greenie.muc.de>
X-mgetty-docs: http://mgetty.greenie.net/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xaDvQ-000000007jx-1S6X
Subject: Re: [Openvpn-devel] [PATCH applied] Re: configure: add compiler and
 linker hardening flags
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
Content-Type: multipart/mixed; boundary="===============1334937589986133825=="
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1334937589986133825==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="hg65B4a7G/jJlULH"
Content-Disposition: inline

--hg65B4a7G/jJlULH
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Dec 06, 2026 at 02:16:03PM +0100, Gert Doering wrote:
> Quite some long commit message :-) - and quite a bit of autoconf hackery
> to get that into place...
>=20
> I have not deeply reviewed it, or tested beyond "BB says it's all green,
> does it still compile here on my local machine? (FreeBSD 14, clang)"
>=20
> Your patch has been applied to the master branch.
>=20
> commit fe4f98d85890237d448d2cc1e31ed10b01e57e7a
> Author: Aravind O R
> Date:   Fri Dec 4 15:28:44 2026 +0100

Unfortunately this upsets macOS 15 clang together with -Werror...

https://github.com/OpenVPN/openvpn/actions/runs/47663229484/job/146125286429

=2E..
Making all in compat
  CC       compat-dirname.lo
  CC       compat-basename.lo
  CC       compat-gettimeofday.lo
  CC       compat-daemon.lo
clang: error: argument unused during compilation: '-fstack-clash-protection=
' [-Werror,-Wunused-command-line-argument]
clang: error: argument unused during compilation: '-fstack-clash-protection=
' [-Werror,-Wunused-command-line-argument]
clang: error: argument unused during compilation: '-fstack-clash-protection=
' [-Werror,-Wunused-command-line-argument]
clang: error: argument unused during compilation: '-fstack-clash-protection=
' [-Werror,-Wunused-command-line-argument]
make[3]: *** [compat-basename.lo] Error 1
=2E..

so how can this be fixed?  It now means all my pushes to GHA fail.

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

--hg65B4a7G/jJlULH
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQHPBAEBCAA5FiEEti5qK05WVwt73GvgHYKe/spWKBIFAmsVe4IbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwzAAoJEB2Cnv7KVigSo98L/jrfk0lB/nkPgKYV6PEf
+9w2VAGe30ZXFSSPGWu5tc1zz/8XkbDMfeWAZyrisl2wHlTkkQoQxGilz3EU0+c1
RZrS4o8z6BBhCXzrEs24oBMJfZjTNmi38Sl/T68NZPCaPt0QoqF0gr7c4tvLxfF2
7v+uGQeKQ7kJGlwihGitI4/ihvF16QYXiJ7ToCxuOL347KAvGAVbOXMqIiRTGChC
YtgfGDRwNzz2anxsiZfDEbjOe7IA9DZ1pSP0Jo4i6dEvue+yBb4L6Cy8Hdxi8/Nv
0/hLA6KNqrLrK209rh5Vhai5lWJLbMX3m7qLryCHNAbPqdcKJAG3BO4VZoKf8zqB
csH3HotEPXwMA8NRnN0QWPxOosuGcQQMm/APBtK2kIHlcf3LOlzZwIvbRVS5Hhxf
Dzq2PgcNON/NxSS/oczjr/xkKkOnPimq32CNNG6oiJPpXRrI1y+6hZiT5uOBAzLC
gxwkDwcjscvrFh2jbrebXZLrN0ZfYaFdQQWVM31FBe75ig==
=NmS1
-----END PGP SIGNATURE-----

--hg65B4a7G/jJlULH--


--===============1334937589986133825==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1334937589986133825==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1334937589986133825==--

