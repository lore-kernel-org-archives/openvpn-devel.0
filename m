Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026C3606A336
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SuA8Enfg;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jUzAj7tB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=h5v/zdw0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a8m91rQBCIoogrhzQqzCK41EphyuKkdilQyGya4j7dQ=; b=SuA8Enfgs3LQAI
	pSWFVYUMbFsGREl5uYfyxxxvmf+e72uA+For6kr2BWEnzsuscsVwqyp40tdO1O1qJXRy7qeF45YA/
	luL9yo0cjjRMG+Esr1KcaS4qOaZl1ixdDtL8qmmm03eueyKnPXSYHyU0XR3duJzQK5x4MyEoZl0SP
	yds=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfZxO-0000000014w-3Y1W;
	Mon, 21 Dec 2026 09:45:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xfZxO-0000000014n-0Hn3 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 09:45:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=0Abhp2Q2l3hgtvJu4lsXEP/TXMzr9iDm3W/PSOkpv6k=; b=j
 UzAj7tBj+NDBLBfuhu2F2rhwGuG5ElcyCQVPRLnnfjS7HWzl7sEFn4lC63X9bIREQ9R06NluTdVfV
 HofLbr+3NgI00xMnU0kSHaSsMIaAiwszfkV2Xqhj1HWT6pW2i8Hw9DZu7yPDZ4i9d5OoT8S56f0mb
 eurZ5TGelEtvWKW4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0Abhp2Q2l3hgtvJu4lsXEP/TXMzr9iDm3W/PSOkpv6k=; b=h5v/zdw0hL3bFpzaUQcYN/iLgx
 GFYnawoBRTmkp5mXbsQHdgJ5GrMpJPFNdn/1Ue43JTaKuoIwtXOC6oWVlSVSS491jNaif82maGgWi
 BUctYdEcuUgeGtaO1eVqHavo0DmQsw5cSF1csHp/Usdy/1xn4HreMesVlAOwGh2euSGk=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfZxK-000000005BD-1ZR5 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 09:45:25 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BL9jFoa039906;
 Mon, 21 Dec 2026 10:45:15 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BL9jFT0039905;
 Mon, 21 Dec 2026 10:45:15 +0100 (CET) (envelope-from gert)
Date: Mon, 21 Dec 2026 10:45:15 +0100 (CET)
Message-Id: <202612210945.6BL9jFT0039905@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Alejandro Pacheco <alepacheco99@gmail.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261220094055.7017-1-gert@greenie.muc.de>
References: <20261220094055.7017-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xfZxK-000000005BD-1ZR5
Subject: [Openvpn-devel] [PATCH applied] Re: Keep the outgoing control
 packet in a buffer owned by tls_multi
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested this with a full t_client/t_server run (all fine).

Discussed the 2.7 backport with Arne.  The patch itself applies fine 
(conflict in ssl.c, because git refuses to remove the two now-obsolete
functions, as they are not byte-identical due to master-only fixes),
the unit test needed a bit more whacking (due to the new probe testing
code in master) - but the end result looks sane, and passes all tests
including full GHA build.

Your patch has been applied to the master and release/2.7 branch
(it's not technically a "bugfix", but it's improving these code paths
in ways that should prevent further CVEs for good now)

commit b9612ed53cc11485279db31f9e9a67ba5d892b1e (master)
commit c6d12676b1375423bf4de7dc9918a87d18db4cad (release/2.7)
Author: Alejandro Pacheco
Date:   Sun Dec 20 10:40:49 2026 +0100

     Keep the outgoing control packet in a buffer owned by tls_multi

     Signed-off-by: Alejandro Pacheco <alepacheco99@gmail.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2002
     Message-Id: <20261220094055.7017-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42820.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
