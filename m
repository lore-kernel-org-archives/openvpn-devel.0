Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFFF606A327
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LbqfqLwZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZuB4FSwG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=InWQ1KXs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nTcztatCKGD8LIu1L2f/W9DXen0JCVMGUf1tvpLbLik=; b=LbqfqLwZUK7jg2
	zCnk6+DL4hlSDet6yc2gwv3nMjSMc1C3tOxD9PSCe9OJQ5y1e5e36mdY5H4TCYgoChKz468bAAhws
	wugmD/LLjDQz5fObO/Rb3SI9k4P2MAA0s2gHh6eq4a1qfJjNMLtNmR48u0J9hgPLTJ47UDsCohtkv
	tls=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmuA-000000005Bo-2n3a;
	Sun, 13 Dec 2026 16:58:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xcmu9-000000005Bh-26kd for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:58:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=ZIHPQrewCTgtOPh3gH5UUGfLvMA3avxbY/gJ91Q/PvU=; b=Z
 uB4FSwGvip/NGogu7K2spRuyNi/vgGi6Ub877BIZdJdS2VrP9LkSIPxm6nwNoiE6SV+YjMHkVSPqg
 kCpiW2zTh8ZGSDTUmCGhy+AbVtzUcYRD+NbpF3ao/1j37NegBOta1D0WhmoXoS1iT0YL80EdHUQwQ
 pb0APx28SV0aGt7s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZIHPQrewCTgtOPh3gH5UUGfLvMA3avxbY/gJ91Q/PvU=; b=InWQ1KXsjZbx2TqOxNin4nJojs
 X5T809jvQ6KM4Ok6GJlAWAVjnw4u3ly0EHOr9xIRweZnbwdAI0bJ1Y4glhAbzF4QDqY+6VcjS+Zif
 i18+vL/JrMv10yvAqdhbFky6f8CE//kJFDQ2tpwci/rh2X0Cms+dd5jTnH8chTwvMgPU=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcmu8-000000000Zd-2F8O for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:58:33 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BDGwH2d085898;
 Sun, 13 Dec 2026 17:58:17 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BDGwH5e085891;
 Sun, 13 Dec 2026 17:58:17 +0100 (CET) (envelope-from gert)
Date: Sun, 13 Dec 2026 17:58:17 +0100 (CET)
Message-Id: <202612131658.6BDGwH5e085891@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261211232744.3963-1-gert@greenie.muc.de>
References: <20261211232744.3963-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xcmu8-000000000Zd-2F8O
Subject: [Openvpn-devel] [PATCH applied] Re: push: Remove push_options
 wrapper function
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We are very good at doing simple things in a very complex way, adding
at least one something_ex() function for the very purpose, no...? ;-)

Nice detective work!

You mention that it's somewhat of a bugfix - let me know if you want to
see this in release/2.7 (I agree it is, but I'm not sure if anyone has
ever reported an issue with it, so it's not anything like "urgent").

Your patch has been applied to the master branch.

commit 464b529cf0ace95855028c0e794e4c4aa5009358
Author: Frank Lichtenheld
Date:   Sat Dec 12 00:27:39 2026 +0100

     push: Remove push_options wrapper function

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2422
     Message-Id: <20261211232744.3963-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261211232744.3963-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
