Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91998606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dEd+W+Oj;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aWUgdb4M;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=empRuoXl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:In-Reply-To:
	MIME-Version:References:Message-ID:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/2q+4TBFzFUm+hZkWfdjZISjWDNggxWtIQ/YQFCv8AU=; b=dEd+W+OjrcJA75WTpEKjbfbKX5
	ngXAv3Yoc60bPl89wBf7Okv289mc+4uW/CkUWxkJWVJSgx8cmYdh/xNp0Aq59cqObqSsoySOai9W2
	TT35P38MjyB8hjVYWqi3hMFbZVKtxHIRAwChGfTqSpsih57GyMxAo/ipfotCrBnxhIFw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xftrM-000000002ir-0zwe;
	Tue, 22 Dec 2026 07:00:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xftr7-000000002ib-2yzk for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 07:00:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XvBP+pcdt26xy5TBgPWyzpimmbOmVaU28Nx/Yj5KQD8=; b=aWUgdb4MsC/+UV5wyeE8gokZ1l
 HiQqOKPQ9BPgO2yNzIA18z3o4tvAI+iH6Q2lsM7/fcvHRYiyA88K3FW3f1NNufOvxkqSZ7OM2B+E5
 1W2iNPpztan+Y821h3AK23NHQ830QTZOWRGGAlFlLD3rhf7sEsnzZOunQhmqfCfNs5LQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XvBP+pcdt26xy5TBgPWyzpimmbOmVaU28Nx/Yj5KQD8=; b=empRuoXlI+O0fr1s2j1UozPXmO
 QjHefGe/m5DsRkxhBhpi/mgyg06NJH+mGGlH3+fhUnMH0dbCa/J9ray10j4qa39hXtIiOLSbAJd9w
 nW8NJaRndFX1mqe1h5PfB4VYD99CbUQmYqfTjGXGPKQxvODgVM5bf5n1u9WbV2zKWQl8=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xftr3-000000008AX-0j2U for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 07:00:17 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BM705Nd079088;
 Tue, 22 Dec 2026 08:00:05 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BM705fI079085;
 Tue, 22 Dec 2026 08:00:05 +0100 (CET) (envelope-from gert)
Date: Tue, 22 Dec 2026 08:00:05 +0100
From: Gert Doering <gert@greenie.muc.de>
To: "Jonathan K. Bullard" <jkbullard@gmail.com>
Message-ID: <ayof8J5m3STesxE9@greenie.muc.de>
References: <CAHjAkRQ-fgj0nTzK+87thM_copPFzSqyun6PdTpjvf3SqfV8ZA@mail.gmail.com>
 <CAEsd45T0b8RQqhQxReqesHne8bp_LA2==B7-WTtcnfAX72BX=Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAEsd45T0b8RQqhQxReqesHne8bp_LA2==B7-WTtcnfAX72BX=Q@mail.gmail.com>
X-mgetty-docs: http://mgetty.greenie.net/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xftr3-000000008AX-0j2U
Subject: Re: [Openvpn-devel] [RFC] Support reporting the hardware MAC
 address in IV_HWADDR on macOS with Private Wi-Fi Address enabled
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
Content-Type: multipart/mixed; boundary="===============2317775074188938286=="
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2317775074188938286==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="pEamnpGRQpyMuWsp"
Content-Disposition: inline

--pEamnpGRQpyMuWsp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

just one side note:

On Tue, Dec 22, 2026 at 12:56:37AM -0500, Jonathan K. Bullard wrote:
> The configuration file should also contain:
>=20
>       pull-filter ignore "use-real-mac-address-as-iv-hwaddr"

This will not be needed - OpenVPN itself can flag options as "non-pushable",
but even if it were, it would be "too late".  IV_HWADDR is sent with the
initial handshake, before PUSH_REQUEST/PUSH_REPLY take place - so whatever
the server does it wouldn't affect IV_ variables sent.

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

--pEamnpGRQpyMuWsp
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQHPBAEBCAA5FiEEti5qK05WVwt73GvgHYKe/spWKBIFAmsqH/IbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwzAAoJEB2Cnv7KVigS1IoL/AziKov/I0rsH7p8tZHt
0xFNehxds5uuQGLn/3NW0jjWHdu4rYZcmL7zD/EurVMtClxKZMQc4dZOYG7kjEXI
f8boc9ivjaYgXLOV9g2dZaTAAKj1q34MImI8etkc1KwM0F1w8NsKNPhupFYIcFb6
rfwA93hzFshd/Wu//Mp+berh7idlCtqACgRg++Pz6n+MwXNNhQQPCY26pAb4wW0r
Zs+5kQm9aDlntzxVyeBA0pTPYVKhGjXDKEpeOBbC6nZ2CFqlTXBQ0Nh84VASekHn
X9AVtOOyHpMskJUSYZwcAOokJ1rqv52/52quFa5j4hV31LFVhEFbcaWSHavmWqSw
rtbs6sMPWVuR2Al95hgS1KVdsQRu+S5mHaYDzEgjuYQCHb0w9wtRSWO2aaaYOFs6
v4QeUHEtRLRr4GSZkPui695zY/7+Roz+utsMSFqsSnDDpZwGfTpQteE/OV/xoKwO
luA5keb5B6eBHdw2WT8WVg61XU/GSZ9yQ+gqZtvQuH2HSw==
=MXaI
-----END PGP SIGNATURE-----

--pEamnpGRQpyMuWsp--


--===============2317775074188938286==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2317775074188938286==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2317775074188938286==--

