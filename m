Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E62606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 14:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cCwrjlVg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jagHy2pP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WTaa9Fnd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WYL4AD3Jql1ZiznB4OpEoIab7r2GdZjvvE/yohgnxJs=; b=cCwrjlVgXgCmcs
	QUjz0FhSAEMP251FZTuhuF0Ckbm7PJ4DxySlpW89mS/k1mbxQbABcWAU4OlRXlPhUk+b33SIhzwAA
	ydqaXof0M1YbW9Q5nAtJUd8iSlXraFJSd6TpIsh4szyEhXVQZT2JOncE5+MVWaA5WjA5Fxz44GJh5
	4xs=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaDZH-000000000OJ-00gs;
	Sun, 06 Dec 2026 14:50:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xaDZF-000000000O8-47Th for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 14:50:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=lzjgnU7OBi4Y/427ep/kJfV18ky7u4x4uqe3/UIWPBM=; b=j
 agHy2pPJLLBgdWjFqgygWsvO4gwIISyQ7vqkuazp37NO1hViFbWuJwuLSGBHc3PhxLxwDLnbKxmnB
 Cs6HLziuecqnUnHa+6a5zrtmV0kQX6Kl1kQf2R2hpn8lSsXXUj8oVy8wwh4BWpPVuzZZfYZDkToQj
 TMxBsSI1tdXfAaq0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lzjgnU7OBi4Y/427ep/kJfV18ky7u4x4uqe3/UIWPBM=; b=WTaa9FndXdGFlNo7Ct6k7VUB8V
 u0BKo+NImtJlaixgcMt5RyDwNETQKc3MT+jKwBrNWKUkIkzn5uH8SlOnGfGjQxcKawpuwnmXqWu/U
 iSShBS1iOBCr+orSg14QuW43XDxuKdQ6Uxl0sPb6TtRdL6d+53Q3wzfcPLZcdfhMQc+U=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaDZE-000000005Om-4538 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 14:50:21 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B6EoEOk019918;
 Sun, 6 Dec 2026 15:50:14 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B6EoEJg019917;
 Sun, 6 Dec 2026 15:50:14 +0100 (CET) (envelope-from gert)
Date: Sun, 6 Dec 2026 15:50:14 +0100 (CET)
Message-Id: <202612061450.6B6EoEJg019917@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261130221645.27178-1-gert@greenie.muc.de>
References: <20261130221645.27178-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xaDZE-000000005Om-4538
Subject: [Openvpn-devel] [PATCH applied] Re: options: share the plain --dns
 server lookup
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Stared-at-code for a bit, good catch, useful simplification of common
paths.  BB all green, Frank happy, here we go.

Since this is general code improvement and no functional change, no
need to pull this into release/2.7

Your patch has been applied to the master branch.

commit ad89a773cfae46b2ccbfdf088ef4d5742eec3ad4
Author: Razvan Cojocaru
Date:   Mon Nov 30 23:16:40 2026 +0100

     options: share the plain --dns server lookup

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2371
     Message-Id: <20261130221645.27178-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42292.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
