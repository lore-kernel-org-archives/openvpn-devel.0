Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6613F606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 15:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=l+O0yKJy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CNLgJifF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Rs4W61cw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5GvLKdLvG4XWkM4v3Tgkxo6GnZes7fI+zBe3/OBhtts=; b=l+O0yKJyqHpLti
	Vte650bWrEiw77r07D1GMlXZ8Dwy9H74qvpYQM72qswx49sb1YTAQHZiNPgnyawsMOMwLur7gcdyY
	Pt7Uy3rA2yua80GydSz/wAdHCQjC1EZd1V/LhI4zEOWlRYdDyOVfBokh3BaQUCg5qFyUWXRJ5B/PN
	HmM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgl79-000000001Pi-3tn9;
	Thu, 24 Dec 2026 15:52:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xgl77-000000001Pb-2wkn for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 15:52:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=YMU5sXkDob279jAFyyLqL/EgvJ4GPklyE4DYBzIfA5c=; b=C
 NLgJifFKAKx10/nMW/tdC3TBgxKEMvW2McGK+oTcSBV8ZM0YruoIERwXGJWfcs0C23C6I3PzVqRca
 CIEkAMfbswOCeLwoRfFgXZvdSL+D9q2YIR/K/NVKcgQu8NOiWe0VY/8+rn10MeDwu26NCwuN9CI29
 exropJ9I3N0zf9xA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YMU5sXkDob279jAFyyLqL/EgvJ4GPklyE4DYBzIfA5c=; b=Rs4W61cwSXBEf8DOSeLDjPIt7f
 PQtWbdVrZM1UzzZ9tzEHYJjs91vDrXQxduVi1MSC3DGe9dZKe2lw6cASNyJcH4FefUR9uAfHN8utk
 YdIWE/bhzpLpX8OW7qfG6U5V7UzEtJFePE1teisZTQfioXHHaObkfW3LjSoQPsfG7prk=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgl76-000000000gf-1xMu for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 15:52:21 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BOFqDg1084082;
 Thu, 24 Dec 2026 16:52:13 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BOFqCuq084079;
 Thu, 24 Dec 2026 16:52:12 +0100 (CET) (envelope-from gert)
Date: Thu, 24 Dec 2026 16:52:12 +0100 (CET)
Message-Id: <202612241552.6BOFqCuq084079@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261224124910.26523-1-gert@greenie.muc.de>
References: <20261224124910.26523-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xgl76-000000000gf-1xMu
Subject: [Openvpn-devel] [PATCH applied] Re: socks: convert service port to
 host byte order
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Took me a bit to figure out how to reproduce it (must use --proto tcp,
for whatever reason the "--proto udp-over-socks" path resolves differently),
and then it was obviously correct.  Also we had another report with a 
similar patch in Github today (added credits).

Your patch has been applied to the master branch.

commit d6641e809aea115dd4ac3af00b453276602f3107 (master)
commit 5606dcbf26817599f13d96096065eb7bd1f601de (release/2.7)
Author: Razvan Cojocaru
Date:   Thu Dec 24 13:49:05 2026 +0100

     socks: convert service port to host byte order

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2192
     Message-Id: <20261224124910.26523-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261224124910.26523-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
