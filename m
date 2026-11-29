Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFD7606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 19:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AoVKC0gL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JrlbzLzH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Od3sgEAW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/VrZj0Ri26ejY/cjw/1O1wh4K9C+1trOhLHGpYt6ypU=; b=AoVKC0gL2Ukp3J
	IWdbMvYmUCmVZu6OgEUrP/HsH6nqC1EgEQSZRLtFdY4a3KJiJwnFvPHtzRN7ZpvGd1CjXf6/t+YU4
	V6pgR196bK6ovzWj13pC10fmAg86PYPj7yISLcjGNKrAuV18DjQh5c00pAyRAIsW31nQS0/4wD9Rm
	AoU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXk9R-000000008TN-3xa0;
	Sun, 29 Nov 2026 19:01:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xXk9O-000000008TF-0EMB for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:01:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=bqps5ByDdN8k5DrsIx4SzrhBt774ptRQSRUlWPL8huk=; b=J
 rlbzLzHYRQ/W1sJAOteR42Kjv6L/reQw/1dGGI0HyjROckYkMRvKHH8pmMlWvgc7fDQBF7LRi1Ktr
 xFn/qnuXspHK/jg/I+Ka67tDXdhm4QzphhDofkPO5I+ch7Ybc91ADuJjrgm3/O6PP3dNFuaGaUoWZ
 4UBwDx/ki042yS8k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bqps5ByDdN8k5DrsIx4SzrhBt774ptRQSRUlWPL8huk=; b=Od3sgEAWFi8Z7qLEMdBO3QZ4ZM
 ajeFFdUSJf8+Mf34aZjlx456JdctPivZubQDLBRHA0CCvJZmeIpgavFUQ7ZvAnNy9LkuU2xWLIzhd
 5Q/71L4QLMG3eoKGWWHy7TSElWiS1HdarTt8KLeVjf6vVgr6ApOGQJbEa1lJDz4VvWXM=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXk9M-000000005wn-0qK7 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:01:25 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6ATJ1EmU096780;
 Sun, 29 Nov 2026 20:01:14 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6ATJ1Eup096779;
 Sun, 29 Nov 2026 20:01:14 +0100 (CET) (envelope-from gert)
Date: Sun, 29 Nov 2026 20:01:14 +0100 (CET)
Message-Id: <202611291901.6ATJ1Eup096779@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Heiko Hund <heiko@ist.eigentlich.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261105134724.6621-1-gert@greenie.muc.de>
References: <20261105134724.6621-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xXk9M-000000005wn-0qK7
Subject: [Openvpn-devel] [PATCH applied] Re: openvpnserv: report error if
 the pipe cannot be created on start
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

So this properly propagates the various errors that could happen here
upstream, which is a good diagnostic aid.  As this builds on top of 2112
which also was requested as "master is good enough", so is this...

BB has tested this, and I've also added a local mingw compile test.

Your patch has been applied to the master branch.

commit 881ad81b30ba2404b5984a03b6d0ec85b8978350
Author: Heiko Hund
Date:   Thu Nov 5 14:47:19 2026 +0100

     openvpnserv: report error if the pipe cannot be created on start

     Signed-off-by: Heiko Hund <heiko@ist.eigentlich.net>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2113
     Message-Id: <20261105134724.6621-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg40741.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
