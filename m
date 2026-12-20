Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5AED606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 17:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IXQkF5Ux;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h+8yiUbv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=b46kBI0w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:In-Reply-To:
	MIME-Version:References:Message-ID:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kTxZB+/anGnlp68t5aI9TYBSgeXBuskFqaiqXmirbmc=; b=IXQkF5Ux/OLp3zmUYWirZXnpiu
	99khAisyaNBx2cjlxkb67XvXRxBgwb1fM0E5aKxtq5ntSGVcWL6TQL0tTIKRMot8mgUU+JpgDhU5F
	uLjPVmVzbUL/GQt0P+XrSVLaJS6+KwNa3plZIXznUkj29NkMM+sun5nv1+P1nDfizBKg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfKt1-000000005Ah-2tTf;
	Sun, 20 Dec 2026 17:39:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xfKsy-000000005AX-09PZ for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 17:39:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Gap3J0McgrDvSOhviI8AK18G5e90d0/oV52qbIoPr7E=; b=h+8yiUbvfD5VmRSuSAcZav5XdF
 mBYSMhfUU1xrpMyJixTJEqEQrxV/Jt9GcpdwcUkE7o73ANFbi9IbYFiv+1tELRLbWGfexb9J/Xjl5
 qb0DPlFJ1ogAtNU8hdqAGF42U1b7CaHXp3JzWexwF4aK3+Ag3EC76TOAueaWePfMBlEw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Gap3J0McgrDvSOhviI8AK18G5e90d0/oV52qbIoPr7E=; b=b46kBI0wpdgrmT40z5zDmCcYcK
 FKZFfn8Se+4Mn+o4HYi8+dVNhxuE18ASU+9973GM8Z4QieOFyA7HdqeF3lAKzALVL6cpcuJZHTza+
 6k/nMF+75dvJxukBO2PLjsml9B7WFwS+xhP2fk/pDdUF6sDjcUR7qiFX5IF6KTFhQE4s=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfKsx-000000001VV-01r1 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 17:39:51 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BKHdhtY017651;
 Sun, 20 Dec 2026 18:39:43 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BKHdhLN017650;
 Sun, 20 Dec 2026 18:39:43 +0100 (CET) (envelope-from gert)
Date: Sun, 20 Dec 2026 18:39:43 +0100
From: Gert Doering <gert@greenie.muc.de>
To: Robson Pereira <robsonapwork@gmail.com>, gofursp@gmail.com
Message-ID: <aygS2_szpj9-Jg7g@greenie.muc.de>
References: <CAKcchas-5iULqOVx0OUBSnBuU65G_vFV_oj7_DUC+4G15b_hhw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAKcchas-5iULqOVx0OUBSnBuU65G_vFV_oj7_DUC+4G15b_hhw@mail.gmail.com>
X-mgetty-docs: http://mgetty.greenie.net/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xfKsx-000000001VV-01r1
Subject: Re: [Openvpn-devel] [PATCH] dco: let --client-nat and --block-ipv6
 disable data channel offload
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
Content-Type: multipart/mixed; boundary="===============7431282476973721879=="
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7431282476973721879==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="UCzBKMelYuJQJXt3"
Content-Disposition: inline

--UCzBKMelYuJQJXt3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Sat, Dec 19, 2026 at 12:12:55PM -0800, Robson Pereira wrote:
> One thing I left alone: a server can also push both options, and a
> DCO client still ignores them then. Rejecting them in
> dco_check_pull_options() would stop clients that connect fine today,
> so that seemed like your call. I can add it if you want.

Patch looks good so far.  Parallel work was done by "gofur triad" in
https://github.com/OpenVPN/openvpn/pull/1202 - only covering client_nat,
but also covering pushed clinat, as you proposed.

I think we should do both, because I can easily imagine someone using
this in a managed scenario (=3D pushing all) and getting caught by surprise.

Can you join forces and do a joint patch that does both for both options? ;=
-)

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

--UCzBKMelYuJQJXt3
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQHPBAEBCAA5FiEEti5qK05WVwt73GvgHYKe/spWKBIFAmsoEt0bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwzAAoJEB2Cnv7KVigSBwIL/3mY/q0EPQFBematebT3
eUoEftu3Y/W1pTysResvvXkzUUEJxtWEQPXKLzH0hnZ3Z2HrcR+DaddWf/lAsQOS
FyHVqNcgD3R6pvvlR1CuoKlm9eGvzGqEBf0sumKQDCreSNkNJjr6pi8c92mcceOj
M0AbRwKPVBleosDXw2y4pta3q/zIX5zhRPXA2VDQO/Fz8H4bNiqW8qagTrdLsJ8U
tF6U/xmydCprM6vO5YamlK9eKWgi7GvajKqerDphog6Sx+ln2Mfw39rPXJlThsrf
aiaEMrnMCcYianeef8nliZRu2B+o4HHxbF91cbA3Qm7Co6vRIJMudFkg2LrFGkZ3
wj7oj4Jj3fhEPQVYvdrq2mrsCESlXRN+UHK1Y1bTZBz2AglSOUQkySveXJl3atft
zd04gbj15hFBg7L/OW5kqpZOQjGItJCMt8CiRym6dUg/XqV0qbosFj4FkkgGSgaj
Wy1vu8isu3Wwy3o9UKXDnHGuZItjxVIWv3W0ZuPESe0I6g==
=pAYQ
-----END PGP SIGNATURE-----

--UCzBKMelYuJQJXt3--


--===============7431282476973721879==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7431282476973721879==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7431282476973721879==--

