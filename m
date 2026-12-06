Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F66606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dk2ysKEI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MAyh1PuT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RfPMGZ02
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:In-Reply-To:
	MIME-Version:References:Message-ID:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PFEn1rSI4FZxukJ05+QIzXwxstwdPVlz62cDQ/R72WQ=; b=dk2ysKEIXkCbz5BSA1qXHVrMlW
	srEUbWXoByL2Stst2EdfxSPw868GU3zLeKRnF8FFO4XCQtqS3y1o4xVbfYpkQlmZp8JXWKGz7a8ye
	Paq+A8euq2jdhmWIEu3ex0wmlc0b0z9tu/6hxfnlLKv3tCWXpD8K0JxGvPTuf291vk3c=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaHs7-000000004tN-0Jpu;
	Sun, 06 Dec 2026 19:26:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xaHs5-000000004tE-0OYG for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:26:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KXOEv9/cj3nzcmdYQE6UWpjWLVyiSGGE8MSkqZKfnGw=; b=MAyh1PuTonXWOArOR9qCjY5dwu
 26Jm1EWvTww8Pd7YWtO7gHJcXnhqLVPDxPO/q/q5EN0a3o/FWHnTq3WZR8g1LD2OsFEpRYAFaHII/
 Dd9lw+N7k+w7OeR/3BorV+kBFdapNIKpkb0QMA7j3/wEiKLr2d7e6qpcBbHAGJy/+gBE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KXOEv9/cj3nzcmdYQE6UWpjWLVyiSGGE8MSkqZKfnGw=; b=RfPMGZ02zf8iBvJVoB8P6Z0yCM
 /dEqQZu40ULVUzurdLOp5Fi1MzoaAapXxjzWT1K7curLkRiC8bozdROIdoSczrFYBwlxHAYzmMgcJ
 oGubt30C9iI9LNmjCMXRh9+74+QFcQcAoIslI+loFm4A8yGiSY73m8KbJXRgyGFieE3A=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaHs4-000000005HI-1Wuu for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:26:05 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B6JPv4I064109;
 Sun, 6 Dec 2026 20:25:57 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B6JPvTE064108;
 Sun, 6 Dec 2026 20:25:57 +0100 (CET) (envelope-from gert)
Date: Sun, 6 Dec 2026 20:25:57 +0100
From: Gert Doering <gert@greenie.muc.de>
To: Arne Schwabe <arne@rfc2549.org>
Message-ID: <axW2xOtGK8cvhfY8@greenie.muc.de>
References: <20260609155226.30827-1-gert@greenie.muc.de>
 <202606120844.65C8i9Sw071343@chekov.greenie.muc.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <202606120844.65C8i9Sw071343@chekov.greenie.muc.de>
X-mgetty-docs: http://mgetty.greenie.net/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xaHs4-000000005HI-1Wuu
Subject: Re: [Openvpn-devel] [PATCH applied] Re: AWS-LC: Add casts and
 openssl_opt_t typdef to allow AWS-LC with -Werror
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
Content-Type: multipart/mixed; boundary="===============1474343457085364842=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1474343457085364842==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="Vx3HM6sTnDLRRQxY"
Content-Disposition: inline

--Vx3HM6sTnDLRRQxY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Jun 12, 2026 at 10:44:09AM +0200, Gert Doering wrote:
> I really dislike these "libraries claim to be compatible but aren't"
> adjustments needed in our code... but what shall we do.  *sigh*.
>=20
> Tested (especially the GHA adjustment) with a run in my repo.
>=20
> Your patch has been applied to the master branch.
>=20
> commit fe72bbec92decbf15984163bc7852f8e6dab7de7
> Author: Arne Schwabe
> Date:   Tue Jun 9 17:52:21 2026 +0200
>=20
>      AWS-LC: Add casts and openssl_opt_t typdef to allow AWS-LC with -Wer=
ror

and this to 2.7 as well...

commit 40cb77e44d50a52244a3b0736f3a0cac8b2452a7
Author: Arne Schwabe <arne@rfc2549.org>
Date:   Tue Jun 9 17:52:21 2026 +0200

    AWS-LC: Add casts and openssl_opt_t typdef to allow AWS-LC with -Werror
    (cherry picked from commit fe72bbec92decbf15984163bc7852f8e6dab7de7)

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

--Vx3HM6sTnDLRRQxY
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQHPBAEBCAA5FiEEti5qK05WVwt73GvgHYKe/spWKBIFAmsVtsQbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwzAAoJEB2Cnv7KVigSzqQL/R3Dg0xX4Jv829TUbUxk
l8IROMsalfZDPtzTRtkFskE9nLsJBOdCX3xmkVE3SXiHfFHN3VHP7rSAGCPwDDKP
9FNR7MJ8Ku1C4KHXEgUCkwTyXqjhU5KUQ0N/H1dVkl7SRWY5MfTeolIbAV4Nmiol
yaOofSu4q+tlCp02RkNZ3iY419X4/DmlwZX1VhA1iH+6QEesWdCKqfsoDGMs87EG
kxbW5onl2Z87jI4mnOYaQuWnJ2ahlj24g6fnhmJZdz3KYUX2wjOjRnr17dSAmCWw
E7osIeHSyOrAawjpPxh1PuomHNlubppB5d8H54CKiHt1jTJD82DqLH9Roel4boRO
ns1zlkshQCZIAt1nWOHkmj0zvIasieyqywU94DPqujrLSSUwwPIaCE/6XnJmJt/t
FCcI3KlGzQ7VcMeXLRjCMi5JMeddTYcqWe7xVki84V/k2m+Ixk8W45wfah6KYLZu
5ahEl/914zl25bmXUxXRRlvJB0VZb1+7stlMmPPoJpHTzg==
=MA21
-----END PGP SIGNATURE-----

--Vx3HM6sTnDLRRQxY--


--===============1474343457085364842==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1474343457085364842==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1474343457085364842==--

