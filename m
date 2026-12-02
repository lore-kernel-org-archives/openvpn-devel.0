Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88247606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KiL6CJOt;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=USXPMfC5;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OB1z0a7Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:In-Reply-To:
	MIME-Version:References:Message-ID:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=069/fmq9ld7ntq8ryErhjLAUj7+RlcQpJZaXW9wFpOw=; b=KiL6CJOtmE8dnLiwVE54YlA34m
	xgRDz2KZ0sAQ5Didu1FVtIeOilvXlp0Flb8X202trDh+L9tZDiBO4vmYHttxHKrmAQFnV/E5CKqEG
	1kIMhvRslCTKT21gKgrGuJFOnNBcn+X1FUyPySq6cDXr4vIABJlguSJwrM/bhTgiRaOk=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYeV2-000000003jg-1Fz8;
	Wed, 02 Dec 2026 07:11:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xYeV0-000000003ja-1ffr for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 07:11:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=86u220Nx3UOvybBLu0d80D+6G98371vGmLphtMVv5Zg=; b=USXPMfC5Crez9TB4hoR+tIVx7P
 3VJrqfNPdWvcYiWxvjuPFNnYCewZrD5zdeSXYDEPTpmPaZcT03Ggn2D6G69eKfmeEOh92W/d5hPFg
 PJxHirv5B7xiDOBqXn/yORnX5TrY528zXFd+EFP0VhEKXVXZMlivagVkGhSz7zB6GomM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=86u220Nx3UOvybBLu0d80D+6G98371vGmLphtMVv5Zg=; b=OB1z0a7YCEe2Ca3J7+LU1mMQus
 FTQdXfKYWkOiGmxqdOFA4n1KCmT/bgTNm6eT5jDoAIeOEW9y4W71PeC3PnnKQdGxL79yPbYxSrAAz
 2td3lYbPwDM5WveM+JTOjN52eraA5TUxLk3wIaN1+j9NgdnroDvIaWVx5AIOKXxfSIoQ=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYeUx-000000003I9-3VCU for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 07:11:29 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B27BKAc098088;
 Wed, 2 Dec 2026 08:11:20 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B27BK9c098087;
 Wed, 2 Dec 2026 08:11:20 +0100 (CET) (envelope-from gert)
Date: Wed, 2 Dec 2026 08:11:20 +0100
From: Gert Doering <gert@greenie.muc.de>
To: Robson Pereira <robsonapwork@gmail.com>
Message-ID: <aw_EkQ7b4jwOfIaZ@greenie.muc.de>
References: <CAKcchauTXonEZYXLaqtjJ4oo6f2=ubsb_PQaHLGvcc9n9sZCYg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAKcchauTXonEZYXLaqtjJ4oo6f2=ubsb_PQaHLGvcc9n9sZCYg@mail.gmail.com>
X-mgetty-docs: http://mgetty.greenie.net/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xYeUx-000000003I9-3VCU
Subject: Re: [Openvpn-devel] [RFC] Optional Landlock filesystem sandbox
 after privilege drop (Linux)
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
Content-Type: multipart/mixed; boundary="===============7142464533908143809=="
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7142464533908143809==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="UveQwn1JSe4X3Yp+"
Content-Disposition: inline

--UveQwn1JSe4X3Yp+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Tue, Dec 01, 2026 at 07:40:20PM -0500, Robson Pereira wrote:
> Before writing any code I'd like to ask whether an optional, Linux-only
> sandbox based on Landlock would be welcome, and if so, how you'd want it
> scoped.

I think the suggested approach is reasonable, and would like to see
it happen.  I'd go along with most of your suggestions for the first
round :-)

A few notes

 - have a look at OpenSSH, how they do their sandboxing across various
   OSes, and if we can learn about it

 - please do not make the option "--landlock", but more something=20
   extensible for when we add, say, macOS sandboxing - so maybe=20
   "--sandbox landlock"?  Not sure this is the best way, but creating
   very platform specific options is generally making later extensibility
   more painful.

 - use of AI is fine, but you(!) own the code, and take responsibility,
   so please be sure you fully understand what you submit.

 - patch granularity - please don't go for a many-patches set, because
   "more patches =3D more work for me".  I think this can be done with just
   one larger patch - you need configure & unit test to test the actual
   code, so the only thing that could be reasonably split off is
   "options.c for the generic parts", and those are just a few lines
   which doesn't make much sense.

 - documentation, of course ;-)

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

--UveQwn1JSe4X3Yp+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQHPBAEBCAA5FiEEti5qK05WVwt73GvgHYKe/spWKBIFAmsPxJUbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwzAAoJEB2Cnv7KVigSGnQL/AiTe7yc/CUjb5Wy5c7r
J05Pm3iRT2A84KEUBRsMyPpq8tNmTMJ9Uk4jamtp9DXbRz8vd4HRgW+V2s1Lu3cD
aEqVgLhu8bvPnQLSNGnFCf7craYl462MPpchNtzQNBRl/YIPutLTSyI1QIlG04jA
qP+ow4IWsUf3LNOvD3X3KOZkyapSyYZj38hLncKa1F+6d+ggoPoM5ADToJZXG49f
veuDfkLDidpeEAh8CrsXf4PSxQJ7DifvWuLMr90KRXXkSnWgT/AHCJBVMXGoQBJu
p4Jr7PvUSftAYSVGtbaPaXsl/Bg3VyJwB+JyO+T+W1WkNmlRyvlbxj2oxIQ8AfPn
bsHYwk2oSsCdEV+iM8JGRsEJQjDQRM8NKVNgGvr8d71PswyDqpI+V6p2XgxB3dPD
76PJ2HpCza8BV+bOvucWNf67xsBNwvcQTH07iCOUTrMaxAQnmNf9ChVQg/DDcOuF
mPb4o/ZmLh1tt/YZnbeZk7v+GZozgAXXPLyraX7TD8IaZA==
=MPIU
-----END PGP SIGNATURE-----

--UveQwn1JSe4X3Yp+--


--===============7142464533908143809==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7142464533908143809==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7142464533908143809==--

