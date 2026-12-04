Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7E4606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=M68klay7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=djWPPYYQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VarXr9/S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:In-Reply-To:
	MIME-Version:References:Message-ID:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NEnuNNwDpo/sTadHaO2vweJcyAGX/tgUSXO5KcFvxHY=; b=M68klay7fnypvH/g9cs6FdRzd7
	caRufpMj0V8j1tXNJekyixp3HEf+TZYLMBSFv9M3aXTI8pzE0WVQ/71DrtnFcCEC7P247s5+n00x6
	J5Cy1INPXetB+iTYxPRWA0hYXLdo5ZpqIY1HpMMxUVxgHoWmsnLaeNvH2qVPZTHFdC4E=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZUFO-0000000087g-0Kta;
	Fri, 04 Dec 2026 14:26:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xZUFL-0000000087a-4Azk for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:26:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gc9Vib/G6sN2GMU5gAUMU4ksSq5MD/EsKsPKydvaHsU=; b=djWPPYYQnLqr//Rujokc8S5ETo
 e/e7H9Zbldq5EetOOlrxJANaUWOzmwGHeuHCJZ8GXWwqjKx8dEmxfNVELMMC+xs3Vrs+S/KBdorMH
 4AQWr5fRjzDLomAU5F5tl7vmiAEohm7PxKU1PyLl+TZ3YbbGrI/laZmv9vC6qAvbXg5U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gc9Vib/G6sN2GMU5gAUMU4ksSq5MD/EsKsPKydvaHsU=; b=VarXr9/SUaebOOzt4ccL66eVX5
 YIfG6Q6hN6pcP7a70FdO00aC5+rA1X7HbMeTZaGnvmSO2Ku/VPV2km7jkW0nur0S4rwlVBRPJzSFv
 6IyQMocErrWTzILrI+5gjan5pctDsM4dDPB2qzd7RECNPCFC+mkg3T+jimJ0VsF3BZZo=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZUFK-000000002ZW-1vni for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:26:47 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B4EQc1J021353;
 Fri, 4 Dec 2026 15:26:38 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B4EQb5q021352;
 Fri, 4 Dec 2026 15:26:37 +0100 (CET) (envelope-from gert)
Date: Fri, 4 Dec 2026 15:26:37 +0100
From: Gert Doering <gert@greenie.muc.de>
To: Hans Carlos Hofmann <carlos@hchs.de>
Message-ID: <axLNmtVcqgJaLNgx@greenie.muc.de>
References: <sig.17989adbb3.a9fa58de-0052-4d61-8e52-a1e20a8b47bf@hchs.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <sig.17989adbb3.a9fa58de-0052-4d61-8e52-a1e20a8b47bf@hchs.de>
X-mgetty-docs: http://mgetty.greenie.net/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xZUFK-000000002ZW-1vni
Subject: Re: [Openvpn-devel] [RFC] Protocol Independent Header Compression
 (PIhC) ??? ~45% header reduction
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
Content-Type: multipart/mixed; boundary="===============1849773017782299886=="
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1849773017782299886==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="SVgxSUGhwjqPbbIL"
Content-Disposition: inline

--SVgxSUGhwjqPbbIL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 04, 2026 at 01:49:45PM +0100, Hans Carlos Hofmann via Openvpn-d=
evel wrote:
> Would there be interest in exploring PIhC as an optional header-only
> compression module or plugin for OpenVPN? Feedback and critique on the
> design are very welcome.

Thanks for your work.  It is certainly interesting.

OTOH with the direction OpenVPN is evolving to, this is not exactly
the direction we are taking - we're actively removing complexity from
the forwarding plane so in-kernel implementations can be made lean
and small, and fast.

We could do it in userland, but if it only works for TCP or for
"UDP with added functionality in the reliability layer" it needs
protocol changes in very critical areas of the code, so lots of=20
testing and review required, and also, continuous testing of that
functionality, which is not trival to set up.  And that boils down
to "the core team does not really have time to add another lump to
the things we need to work on".

sorry,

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

--SVgxSUGhwjqPbbIL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQHPBAEBCAA5FiEEti5qK05WVwt73GvgHYKe/spWKBIFAmsSzZsbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwzAAoJEB2Cnv7KVigSo0IL/AoB6kDENw/tU5XhhMUQ
088FHZYo+fv2AhqRwO/Busi691GUi4cTQdDOAfVeT+5Q/gO9+KHwmlfrcsqKy9bC
PGJGsvjcx41Q3lMV9oaMNH5a0M/koOrw+OrMob/BhpgeqGIY32/D0SlC6JaHH0/G
s+Hov46CHgvT2gnVDOPwY/u+rHYBLVw1H6yrEhX5GZa1S0wItIIwOp/NnlLOdqa3
tuhmotHzeCOlDqWDplDPqZd5nuUOEZSn2DGTWRLIpQCCrA6Mtixqmol3fMvcyQZd
2Fc9EC1OPSHDXMyLFopPiOFcWbqeh8FAeq+RaDb2y4ljYw1q8nrGP3Xs9eRTp6xJ
EUQQEjFS7Qt0oYeICZ7ynTD0EU6K3mtVTvFAlx9e0vZpeJ0sfbGFLkiue7vaX31j
sa1bfEkqGtQ9fdwoFQG5uSbfTAJEYO/GJDt9SDhQwxpqCKxP65dsjAqCMSm4VMzv
GlTno/zUj0DfRqt+3tStf7y5Ce3RpBQF4YJlgaj8zgHTAQ==
=Ix4t
-----END PGP SIGNATURE-----

--SVgxSUGhwjqPbbIL--


--===============1849773017782299886==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1849773017782299886==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1849773017782299886==--

