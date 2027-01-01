Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7D3606A31F
	for <openvpn-devel@archiver.kernel.org>; Fri,  1 Jan 2027 21:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IvUdekeW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=L19ip+mh;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ieQx8JN7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:In-Reply-To:
	MIME-Version:References:Message-ID:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k0snvCEVYzHl3lZg1qCwtvfa7qucxjlbcrBpFiEsLfg=; b=IvUdekeWzHA9ur2vDR3MQdq0VR
	TEAAO0Qr+/+rjdi9++OTOGop3Andl7g/n/i9ViUFmcA9wCvQMeNZfTJ1fR2kNlh3xT72UXErJTint
	Ecv57wUVoVt2vN3D5SsU1JdC9y5JN+rRcHX6Zup9W278iomYCv7Cmx0HutzIuudZznDg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjkJH-000000007E8-3XfF;
	Fri, 01 Jan 2027 21:37:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xjkJF-000000007Dq-3cIj for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 21:37:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9vd2gmasMRFClDfUgA0Fz0FFTJjuXX6oMrHmv3WTCpk=; b=L19ip+mhVfs1KmVukTiOo1Zv3p
 jGdt2tm7XwzrheFQTCHKX2TkKwcpeYnUW8Qc7rF8yehz067ojMWjqy+O+eYDmFbHjO5mGhhItUA+/
 k1RKP4Eg1EKPPUmJMCLxp+rZWQX0mgFbkZ6wlRIEtIpAptt0XTpy7YejPy+w5b+f3y3M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9vd2gmasMRFClDfUgA0Fz0FFTJjuXX6oMrHmv3WTCpk=; b=ieQx8JN7U4FqrCzIl0JDJQLKYI
 qPSFQ1tSdsRTeJjYK2WKSpF9cmaoj38EUAuKpB1PsakaJDNQdVD9AX5FNrVGsC+vqBJ15CpLxQvIl
 SKSRrCA1jxU/aGoey3pD9/w87KEV0Fngt1VLmMZdSl754CiIcFCo7sKQubZKgUw3frSc=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xjkJE-000000006tk-2pjv for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 21:37:13 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 701Lb49D031256;
 Fri, 1 Jan 2027 22:37:04 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 701Lb4Jc031255;
 Fri, 1 Jan 2027 22:37:04 +0100 (CET) (envelope-from gert)
Date: Fri, 1 Jan 2027 22:37:04 +0100
From: Gert Doering <gert@greenie.muc.de>
To: Chris Anderson <chris@f3wireless.com>
Message-ID: <azgce8uXR0y0yUXS@greenie.muc.de>
References: <CAHXew1ubAv2mOC1+Ge_WfW6UzRXdjCCRHpZmtdf0Y8ff_1wEPg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAHXew1ubAv2mOC1+Ge_WfW6UzRXdjCCRHpZmtdf0Y8ff_1wEPg@mail.gmail.com>
X-mgetty-docs: http://mgetty.greenie.net/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xjkJE-000000006tk-2pjv
Subject: Re: [Openvpn-devel] [PATCH] ssl_openssl: load the OpenSSL config
 into the TLS library context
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
Content-Type: multipart/mixed; boundary="===============0866725944423996149=="
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0866725944423996149==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="OO90B14YQZmg2aSK"
Content-Disposition: inline

--OO90B14YQZmg2aSK
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Jan 01, 2027 at 12:30:23PM -0500, Chris Anderson wrote:
> +        {
> +            crypto_msg(M_FATAL, "failed to load the OpenSSL
> configuration into "

This patch was line wrapped and will not apply anymore (unless I
fix this by hand).  I could do that but I prefer to spend my time=20
with other things :-) - please send with "git send-email", or
even better, push to gerrit.openvpn.net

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

--OO90B14YQZmg2aSK
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQHPBAEBCAA5FiEEti5qK05WVwt73GvgHYKe/spWKBIFAms4HH0bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwzAAoJEB2Cnv7KVigS22sL/jK/CDz6IucxOm3XltJQ
dgGHLEz2t51Xk2XZ0/sM7tvskFBwGlGvwd4GQykWPArvXmTb+fY/n4wjl0e2qISR
IpWAxS48v96NM+1mqiFIBTZiaKsmbHZIrKXRjtr/O/uVvuf56VTyx0150H7ycYgL
zvTfaEPiUMlOaH8N9Gs5aoLs/Q5arAEijaewNSz5K02IwRN+RB+oUKwTAzgmrcxX
CHirlBPbwE2xWxlaIcjyemE0CXZBvwdhg7bP6YiS3C2j+Z5M0SvdSyxXdduORIeX
gg9/+yQeA/r/U/4+qImm/1NzsB86L0XwdYsGf+JqSJfIst/E/oHJkyzSP/rIjSuV
iv6nmF+wCtNeFiZmWe6QSZX9oGHUebNdBZQR2cXJ5wlduxhIXYiFA9cn3PbfCTvz
0eORFKmQSgNOJnnywk+bl4/3MyUaLrkIvHUPFQZvB/DkVdL/xJDuo15ZHzviqkbV
VC/l8f8RGU11XC5eUyB/wDdrY4cX6WdJZlb7hemZw4iU/g==
=4fI2
-----END PGP SIGNATURE-----

--OO90B14YQZmg2aSK--


--===============0866725944423996149==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0866725944423996149==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0866725944423996149==--

