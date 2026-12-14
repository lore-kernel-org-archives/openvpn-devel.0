Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE76606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VYz6iqJO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LVnO0Cn3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=g8qfFDUj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:In-Reply-To:
	MIME-Version:References:Message-ID:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RCshupVFCtcFC75VH/nr1w3+dJ2PwCCPotloKY4mJeg=; b=VYz6iqJOcLawzEL66jBmuMx2qU
	Qqg2Qj9qY1OtkruKKm1UQXNhHMVAuBvVfDq4rjHMF7fDugR6BoHNlFQETl02VO6IrGngmJL4VX/8+
	Ygwqv5eWmfLblOcjpDyazzENR9xi0576T3AvFQvnNJHXKYymZCxIUYT5kyp2rVat1wNE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdDsS-000000001Nc-1J6D;
	Mon, 14 Dec 2026 21:46:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xdDsQ-000000001NW-231M for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 21:46:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GUO3gAnA8/MkuX1wuosKDAhOgwoFIKRoDLPdMj53NSA=; b=LVnO0Cn3bQhK+OhkmsIwh/OvJT
 oPl9SPiSZavv6S38LaYVd/6W1V0i2NJd8BpSPy945Jq7/XfSg/XevXHGOsvIK/HAhm1ITmjKuizv6
 YtgFre8DcKoZBHueyfoVsBgrjc39XySvmqj6z8OinFmX6Dzci+nZiJfMR/miKfmdAiPQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GUO3gAnA8/MkuX1wuosKDAhOgwoFIKRoDLPdMj53NSA=; b=g8qfFDUjcDawjAYQQP1Y5CuXp2
 SXzbTC1e40YmTpOYOJBuhbmbz9+g/op5d2wkGjJNSw0lNu/+zb8+XjWCxG2yoQf85fvYZOu4JHYvh
 RoA+k2v0ZQzDQNGh9CieAt5fkQLn7WPdvBLr7OKF4FQJjifUsVySvMesg/wOW4K+l/jY=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdDsL-000000002Qx-43KH for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 21:46:34 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BELkIS0037756;
 Mon, 14 Dec 2026 22:46:18 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BELkIPu037755;
 Mon, 14 Dec 2026 22:46:18 +0100 (CET) (envelope-from gert)
Date: Mon, 14 Dec 2026 22:46:18 +0100
From: Gert Doering <gert@greenie.muc.de>
To: Pouria Mousavizadeh Tehrani <pouria@freebsd.org>
Message-ID: <ayBjo7LbzvgCkE7k@greenie.muc.de>
References: <20261214142651.23304-1-gert@greenie.muc.de>
 <202612141716.6BEHG6hW021040@chekov.greenie.muc.de>
 <c92c177b-c0a9-4d04-a7e0-a07e4e557838@FreeBSD.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <c92c177b-c0a9-4d04-a7e0-a07e4e557838@FreeBSD.org>
X-mgetty-docs: http://mgetty.greenie.net/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xdDsL-000000002Qx-43KH
Subject: Re: [Openvpn-devel] [PATCH applied] Re: metric: Enable support for
 route metric on FreeBSD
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
Content-Type: multipart/mixed; boundary="===============7007150660645560677=="
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7007150660645560677==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="rEpPbowT1CVjnqdC"
Content-Disposition: inline

--rEpPbowT1CVjnqdC
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Tue, Dec 15, 2026 at 12:14:25AM +0330, Pouria Mousavizadeh Tehrani wrote:
> > I'm a bit frustrated that this doesn't work for IPv6 - even though
> > the (FreeBSD 16) manpage's example for -metric is only showing IPv6...
> > - so this was clearly intended to work, but just doesn't (yet).  Maybe
> > I can find time to chase this more...
>=20
> It's also working with IPv6 too.
> The problem is mixing on-link (directly connected) routes with metric opt=
ion
> which behaves the same for both v4 and v6.
> I'm aware of this issue and it's expected to be fixed after D62814.

Aha!  Thanks for the explanation.  For the primary use-case where this
is important (server with --route and a matching --iroute) it might
actually work today already, or not.  This is not what I tested yet
(the full server setup is living on a freebsd 14.5 system, the 16.0 VM
only has client-side infra so far).

Will report...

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

--rEpPbowT1CVjnqdC
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQHPBAEBCAA5FiEEti5qK05WVwt73GvgHYKe/spWKBIFAmsgY6UbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwzAAoJEB2Cnv7KVigSZpgL/Rna3ucnnLGs2XrNuZcM
VLu8P6qgu+1BCNKnInfXoi0YOlePFo7T7T9Nh3TsUsYVsKaRgtOz0PAkZNTd6a7r
l4L8+EU0Wg9/Dg2qOLkIiE3YuUZtgO3QzAQVeQ5YcA58odRtfNxhnJRvqGoMoQYJ
ziwZA4bx26Nmz5+9k4NGPF5iE1Y47FzLFeq0o+O4jbZAAgiMUqmwjJDOj3cyBEIW
8U2oqKrdwOokmg+RnG3oFKkQ9lsx/xUw63jk+ukEdq+y3JNhPsN1/Yj+5rbvaP23
2FNP0/0hrahNJYU8ilEEG1eC4CrFZEv8kDGio4Bd25AY+r2J0/XknGxNh3mUYJ3Z
hKZAjwzyhGJ72Rlt6E9/b16d9oIV0qeYDMW7Hef3tZfTGwcsynUGw/1wq1NLjFQv
/Oc9mA9TtjD6l+uufBqDpNWjppyFPgpqVwoeXG365LHNqIFvgoHyznG3UKY8hTnx
wDSrdXqyhCzabDc0xaD7WDF2DK0kS8FStwSy0jBnW7JskA==
=+PwP
-----END PGP SIGNATURE-----

--rEpPbowT1CVjnqdC--


--===============7007150660645560677==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7007150660645560677==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7007150660645560677==--

