Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D705606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gp5QXubm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gddHz+KY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FiZlhq2m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:In-Reply-To:
	MIME-Version:References:Message-ID:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2BTjDGPyVEwsD4yg6oQI9SMIPl57mZYnSLBaFneZGfQ=; b=gp5QXubmR29EUhs9ErThTGw4DY
	t9B70Z6Oq5obn6EJnkW8RYu1QcaO8x3VbmHfYsiBQpkL9FMCSAE40I3/IJFLsuprliJ10Zfrlwkc2
	C2vmXXprs5abGzCC+MmjkgK+KFOMB4Mo/sf1rmd5eYxrcHD1gwDK9IVO2RYu0S14oimw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaHrW-0000000019H-3wJU;
	Sun, 06 Dec 2026 19:25:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xaHrW-0000000019A-0roQ for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:25:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cYvk78FKkxrjhwAdSCnh97M1kAIXaM4ln9fGM7xhcjY=; b=gddHz+KYTdALiumsla0sqFsIem
 n+YciEGWJmfoBcXuKmpZlkhc42swnYPDeJ5szl11OnjHTbjVq7DZIrQP/pad4uBkHFJ2kChEB9RIe
 vKV9brqF3CxaPw9DSCzM0UmL69OuPsjv7wSTRQRJkRukQe31ZeRbbR7vpGlDe6ORXKDE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cYvk78FKkxrjhwAdSCnh97M1kAIXaM4ln9fGM7xhcjY=; b=FiZlhq2mYP20iR37sITLV2wyd+
 VAWNreUDzQY/2Ir1CYZ7UU+xAkXpk/DeqhXGgPEXCBF+4Y9J1TcP7GsRca15832pxp4MZT6OqpzKK
 +webEDTpA8Wpl9Q02KCGu7H/kRImQcocN8Ag0bwTZRK0HJ+L0od1rfB1EKUWy+JiqmwI=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaHrU-000000005Gc-1umY for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:25:30 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B6JPK82064062;
 Sun, 6 Dec 2026 20:25:20 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B6JPKB7064061;
 Sun, 6 Dec 2026 20:25:20 +0100 (CET) (envelope-from gert)
Date: Sun, 6 Dec 2026 20:25:20 +0100
From: Gert Doering <gert@greenie.muc.de>
To: Arne Schwabe <arne@rfc2549.org>
Message-ID: <axW2nTwzD928YbQq@greenie.muc.de>
References: <20260609155211.30747-1-gert@greenie.muc.de>
 <202606102044.65AKiEZf006740@chekov.greenie.muc.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <202606102044.65AKiEZf006740@chekov.greenie.muc.de>
X-mgetty-docs: http://mgetty.greenie.net/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xaHrU-000000005Gc-1umY
Subject: Re: [Openvpn-devel] [PATCH applied] Re: AWS-LC: Use
 openssl_stack_size_t for declaring stack size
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
Content-Type: multipart/mixed; boundary="===============0249890069859169531=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0249890069859169531==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="CVqkp1SSAQgWAuN5"
Content-Disposition: inline

--CVqkp1SSAQgWAuN5
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Jun 10, 2026 at 10:44:14PM +0200, Gert Doering wrote:
> This is seriously ugly... (why can't AWS-LC just not do type changes?!) -
> but I guess this is the least ugly way if we want to support AWS-LC with
> full sign checking.  Meh.
>=20
> Tested via GHA (the OpenSSL part doesn't actually change anything, and
> GH has AWS-LC tests).
>=20
> Your patch has been applied to the master branch.
>=20
> commit c9b5f9ea2e9cf29a1880a7f7c3775c4b359d913f
> Author: Arne Schwabe
> Date:   Tue Jun 9 17:52:06 2026 +0200

This was not applied to 2.7 previously, because "new SSL library, why
bother?", but we added AWS LC builders with -Werror to buildbot in the
meantime, and they break...

So:

commit 15ce571d3156fa0d1b5e913293eb49b36297ea17
Author: Arne Schwabe <arne@rfc2549.org>
Date:   Tue Jun 9 17:52:06 2026 +0200

    AWS-LC: Use openssl_stack_size_t for declaring stack size
    (cherry picked from commit c9b5f9ea2e9cf29a1880a7f7c3775c4b359d913f)

(as instructed by Frank, tested via GHA build)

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

--CVqkp1SSAQgWAuN5
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQHPBAEBCAA5FiEEti5qK05WVwt73GvgHYKe/spWKBIFAmsVtp4bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwzAAoJEB2Cnv7KVigS73kMAITO4HUf5iVqeFeksney
vUZAIyHDWqjDoYO+YzbNWJyvCqzQ/60DTzdCI1IjxsaSEFUFu5H++v5HRTFMBavE
mJ+Qi2mk2pFIQS0C/Q/xMQnnBclbnBFObHwUVcXGZ3NDFLVedOBKlEuoIDakDTIj
6vXwjG1tukRmQj701njfKII7x/MnYCpJIzNYTlfLEoKa8IhyQoxVGyjtXtC9s48B
VSmmyJJmzZV2/arVBrTs35PoWhCMXjSuUnb/crYwnStbdptw458K2NI0E5ZGEwOg
zXE8Pw8l6GRWnm/S0PW2BdfrUoVONa+2G/4za00p5OEddhDuUgMFvITobYuR2bqb
cpuHDLcGoN+XQhP5MXAwg78sSMBX9fPWFxXXIVdgmxL+MP5xXvP6UKGac+XGYXsB
2nxEwIDJ91JYU5qL2GJNk4xY0Cp/+86lQYbuQKCg0a4rWUm/udGLA+cK0Twgc8h/
qV2xn6P1gM1Z8o23gIpZYXRfPVd0QRXy5qB7anZIqzgf+Q==
=3e4G
-----END PGP SIGNATURE-----

--CVqkp1SSAQgWAuN5--


--===============0249890069859169531==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0249890069859169531==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0249890069859169531==--

