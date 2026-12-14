Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1EA606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QozyO17w;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IBbeUrNf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fV17+DNv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:In-Reply-To:
	MIME-Version:References:Message-ID:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ASMJKE5sk3j7C0c9lUT+HlwCsnrWPHMHsrkqW+RLK8M=; b=QozyO17wXZwvg/5bTJ5fFWzAs9
	o3/e/yOsbBjUVdcinkG7rmjk9ws/MCFR9Tz71JBCuVdACGc3frOw/wZOUhwzwvugmaQoRi1yQwgzE
	23u2tXkVFzg7ZDbOsWwZ1nKmxSHZCAqyDiUaKxuVDz1rA5nwvqO5mLob2s0/bUl1pVUQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd6wO-000000002mx-0fF8;
	Mon, 14 Dec 2026 14:22:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xd6w7-000000002lP-04HT for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 14:21:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xBMqb0Uf+G8lbZ7xrdTaK5DUEnJg4TwbjmUa322D4FY=; b=IBbeUrNfKEpKxSh8sxl20XzCXK
 kWleBgB/U5UobCJJ1xCZfEYe/eyr/7F9HzYDCV17It8ZxDv+asHeK7RvuzPI+v+y8MpX6k8WZv9Xn
 Yxk7T0q72jUZLHKxXXroD223j67h4PkcAGfC9GSRXrPo9pLF6fxC2756vO/sxUdOdKAE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xBMqb0Uf+G8lbZ7xrdTaK5DUEnJg4TwbjmUa322D4FY=; b=fV17+DNvC3riAfrOyqqtsFgTDY
 9xRYuelY5bAd+cCmPaXKWrZAsMnS7d5exdB9NGdZfG+fRyDczeXbK1a7IHEoVSGZnlWv4xsMME7OL
 21QVTLMiCBCVlnRXJv7Me2pJ2TbQ8xfhzDZMuHLRF7Vlxeh6EJXe1cqYeBBW+A2CRzjE=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd6vv-000000004KH-3GdY for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 14:21:46 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BEELRT2015280;
 Mon, 14 Dec 2026 15:21:27 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BEELR1x015279;
 Mon, 14 Dec 2026 15:21:27 +0100 (CET) (envelope-from gert)
Date: Mon, 14 Dec 2026 15:21:27 +0100
From: Gert Doering <gert@greenie.muc.de>
To: Pouria Mousavizadeh Tehrani <pouria@freebsd.org>
Message-ID: <ax_7PVIZfiDvLBi_@greenie.muc.de>
References: <20260805103633.91569-1-pouria@FreeBSD.org>
 <anMwiTf7PSoMg5QP@greenie.muc.de>
 <57dfa5d3-ad8a-40c4-9ded-31e6a20b9177@FreeBSD.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <57dfa5d3-ad8a-40c4-9ded-31e6a20b9177@FreeBSD.org>
X-mgetty-docs: http://mgetty.greenie.net/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xd6vv-000000004KH-3GdY
Subject: Re: [Openvpn-devel] [PATCH] metric: Enable support for route metric
 on FreeBSD
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Gert Doering <gert@greenie.muc.de>, openvpn-devel@lists.sourceforge.net
Content-Type: multipart/mixed; boundary="===============1946942715495992952=="
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	LOTS_OF_MONEY,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1946942715495992952==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="KNTK6eBXXPOKestn"
Content-Disposition: inline

--KNTK6eBXXPOKestn
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Aug 05, 2026 at 05:45:29PM +0330, Pouria Mousavizadeh Tehrani wrote:
> > Is there some documentation what this does?  As in, can you now install
> > two routes for the same prefix, with different metrics, and the one
> > with the "lowest metric wins"?
>=20
> Yes, the route(8) manual is updated.
> https://man.freebsd.org/cgi/man.cgi?query=3Droute&sektion=3D8&manpath=3Df=
reebsd-current
>=20
> To answer your question:
> ```
> % mdo route -n4 add -net 172.31.0.0/16 -gateway 192.168.1.1 -metric 10
> add net 172.31.0.0: gateway 192.168.1.1
> % mdo route -n4 add -net 172.31.0.0/16 -gateway 192.168.1.2 -metric 1
> add net 172.31.0.0: gateway 192.168.1.2
> % netstat -rn4W | grep 172.31.0.0
> 172.31.0.0/16 192.168.1.1 UGS 0 1500 bridge0 10
> 172.31.0.0/16 192.168.1.2 UGS 0 1500 bridge0  1

I tried to test your patch on "what pkg install gives me" FreeBSD 16
as of yesterday (main-n292643-fc71b89d21ee), and this seems to be
IPv4-only?  For IPv4, this works, but for IPv6, I do get a metric listed
(netstat -rnW), but adding a second route with a different next-hop and
metric just gives me "EEXIST"...

$ /sbin/route add -inet6 fd00:abcd:194::/48 -iface tun0 -metric 10
$ netstat -rnW |grep 194::/48
fd00:abcd:194::/48                link#4                        US         =
10   1500             tun0      10

$ /sbin/route add -inet6 fd00:abcd:194::/48 2001:608:4:b00b::2 -metric 1
route: message indicates error: File exists
add net fd00:abcd:194::/48: gateway 2001:608:4:b00b::2 fib 0: route already=
 in table

=2E.. this is a bit frustrating.

Who was working on this on the FreeBSD side?  Can you forward this in=20
a suitable manner, to fix this for IPv6 routes?

thanks,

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

--KNTK6eBXXPOKestn
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQHPBAEBCAA5FiEEti5qK05WVwt73GvgHYKe/spWKBIFAmsf+z8bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwzAAoJEB2Cnv7KVigSvKoL/iIJ4T7RX3sGUS2wL+/F
Eck6/wD8BE2N7DtGRZQ8Hy3EsXNfQt5UcozKzkFPgAdkcI6GxXYL5sEZYedhQthU
msLSaPWUkwdQr5Avsd7SSzFgBJIo0Fca3DH/b7ePL+j9KtMZXvBA98bTKEfr60L0
7MUl6kF9R0xwPtgDimszISFRI91VLNKbYuKsc2r9/BlDmLM/TWBsXaJBHcbzkq2s
EyB5zQqTJegMPFmmcfCvcwOgq8Hkjak5v6UTKXpYSKxxxAozqj2+n5TPX30NMKjW
AWdu1aIleT6nR6d5h54veCl8gTeqrR84MGinW2dX7ujzqtxzHzZqreoXZcOL7owa
n+Cv1D61MFVue29NGMIt7fiFYiadVjSqYbODHVcG9J27zXkErqCLZ4eDydcIBWOQ
ViczIfFi5ixpZFYEwQusHUJlGnNq0+Dk0g4zc++K8da+QqDoTKWS2GPcYkRE0UvH
ydaGYXE0S/3dCxH/+29PN6H7g9tEocWHgcOSJgfZg6hPKg==
=gr3w
-----END PGP SIGNATURE-----

--KNTK6eBXXPOKestn--


--===============1946942715495992952==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1946942715495992952==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1946942715495992952==--

