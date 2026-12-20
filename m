Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC423606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 12:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ImIAj2T2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UwbwzljZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dlU20jC7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:In-Reply-To:
	MIME-Version:References:Message-ID:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QZvGwm81e3Pu3jJexaXrRFhvR23/bQByzkeO/C9pXMU=; b=ImIAj2T2bq0B2pOpVn8MBpyL3V
	7a3IiDWc9d9JeQWFAo3ISdPPaIjGY6+wYgmutZC06j8QPUGOJEPWuVh64A9HqFkiV9ch8gYbJ6HYO
	XK1RJyJ94XSC7KzNGwGHeAdawxo2VsiiQedDbmR9QYiTaKHtsSN/jywBC7YMv9xW6ldM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfGKV-000000001Zx-0apT;
	Sun, 20 Dec 2026 12:47:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xfGKT-000000001Zj-3jOo for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 12:47:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wOHo9boSPhjrSkry3xX1v5zGpYv509/cOztMrQF9TYk=; b=UwbwzljZCbQcXHlkJXid2JQTSM
 ttzzp519SOgqZSQCfE9L3nL5DuGwYnAmH4HBtG3Ivofo8BQBr2f6f4eqxmI5mpCHX2Pstm8GqJ8UG
 QGKpibbbJwTdlBOnVl0isJXZ1mu8uUr2XpmR6h1mLnW/8mOB/tY9GNnNiy68t4ns76DY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wOHo9boSPhjrSkry3xX1v5zGpYv509/cOztMrQF9TYk=; b=dlU20jC7KR/Uu29L9nYUIZNNQE
 fBQ4p6ne2a1PxOU6f0/9CgHyIVyHaRBlJ+Jhznys1XtfQQ/iyzHoU2Hca8ZD2zbULbxwYyJ/vr301
 HCNY0VkHYpX1+HIIIQw9gA6CrlMF90uGWkX54kHGvyS/oj8ypAxvh4+wThe1DrvX5x+Y=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfGKT-000000003lK-0qn5 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 12:47:57 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BKClo5O007212;
 Sun, 20 Dec 2026 13:47:50 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BKCloUU007211;
 Sun, 20 Dec 2026 13:47:50 +0100 (CET) (envelope-from gert)
Date: Sun, 20 Dec 2026 13:47:50 +0100
From: Gert Doering <gert@greenie.muc.de>
To: Hansaem Wi <hansaemw@gmail.com>
Message-ID: <ayfOcmdGpNrg2oLo@greenie.muc.de>
References: <20261219092605.17324-1-gert@greenie.muc.de>
 <202612201245.6BKCjBGK007086@chekov.greenie.muc.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <202612201245.6BKCjBGK007086@chekov.greenie.muc.de>
X-mgetty-docs: http://mgetty.greenie.net/
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xfGKT-000000003lK-0qn5
Subject: Re: [Openvpn-devel] [PATCH applied] Re: env_set: Clear the
 temporary copies of an env value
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
Content-Type: multipart/mixed; boundary="===============5981467877296150288=="
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5981467877296150288==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="VX6NStrTQxn8ZsfW"
Content-Disposition: inline

--VX6NStrTQxn8ZsfW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Dec 20, 2026 at 01:45:11PM +0100, Gert Doering wrote:
> Your patch has been applied to the master branch.
>=20
> commit d357cf6f4d2bd6ab0cebfccc7e7f4a099834fdf4
> Author: Hansaem Wi
> Date:   Sat Dec 19 10:26:00 2026 +0100

This mail escaped.  2449 was NOT applied yet.

I had everything prepared and then decided to not move forward (because
I think we can do better than declaring a "const char" pointer and
then actually writing to the memory, so casting away the const) and
-1'ed it in gerrit - but the mail escaped due to fat fingers.

Sorry for that.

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

--VX6NStrTQxn8ZsfW
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQHPBAEBCAA5FiEEti5qK05WVwt73GvgHYKe/spWKBIFAmsnznMbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwzAAoJEB2Cnv7KVigS6xoL/A4lJxm4m4oQlgaWBj/0
05JSKn1EtwYa39BA+M99IX7mH3KDhQq5fOpqQfXhStwNNXtEqD2qHTQnup6iHvh2
QOPF9mIBTlJRAQKqTtSYtLvc7rY2Z0k4Qi163YkbRuFFCH8CIgfiegHpsSal9RkI
0qIqhDXdcsN3j2cfn2IXaMs+0k7WIJmXlJR6+eJqtPgyGVERObnmuOuOlXnmM3nV
eFA8WgIG+cikmQtHfOyI6b3zC5d+l6zWqVKjY84i5NeQheD60Zumgz+/MnRoZoXh
zfdVFvAEblB9kQiyO4ay8ag5U+akoBdgThkMWVAyzeDUHPTkdt2UQEqYUeoGpD1O
WF4QjWI/cNI+G456jW6HpdTX+3uzhAvES/IimeyJG5YZ6k79a2R+ue/fyRZ3CdEC
yFWEYPYzvhzajuBDR4IAX4revR8Bvzw3XiDBn4MAOGJjNoc4d8NHvK/nOYViqaK5
Vo233HkTOo+qvLsP/YG+p5aRN5ra7XCHXjcOJCVHYJvoog==
=Z/FP
-----END PGP SIGNATURE-----

--VX6NStrTQxn8ZsfW--


--===============5981467877296150288==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5981467877296150288==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5981467877296150288==--

