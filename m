Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910DD606A691
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZlWZ7cpZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XndU11ah;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Oel6vffO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cTzZ6jenefP0Q0G7rrb2IhUWOK3a6bWKwCiLLlW1Ia8=; b=ZlWZ7cpZxeb4P5
	/9bKQAtcvx32e/Asdflj1f9JKl3vncndG1JTZGInx3zsVVltUI9fjQ6eEcfdvCFjnUqcNKy0qPP+d
	8ZG6zURcm0vsqPq8MrmMIdBF4oAsR7D/s95ZbwLs/ehYXCB+LCwfU21scdWRV/RFREUIr9h1zqdES
	ZEA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYjS2-000000006xp-1Xq4;
	Wed, 02 Dec 2026 12:28:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xYjS0-000000006xW-0aJE for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 12:28:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=nDmCWWNMNeEGPb/33Rb2oa5Ea1OS0E05HX9jBazbAmM=; b=X
 ndU11ahCk1cCzCsBP0hJwcia7EZWrGa2jjh1UbiY5rrEk11AiPSbcYO+DwHJn7eBj3mLqEIcaGmyA
 vQ7fp9jPwcQhFfi9Cy/0jTE2AMnpG+iJMMHxp6SC2Cial7MrX0N8xhs1h7K3kodh3Kl4gieODaets
 5t/khdZO6aBV4ZTw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nDmCWWNMNeEGPb/33Rb2oa5Ea1OS0E05HX9jBazbAmM=; b=Oel6vffO3W4qFdcUXmYZm+rzSr
 izxiz9eGZT0uT9Ik/5DwXVncUwD892RMBGfIMChCTfhgYEQF5jfL6J2YPlJ/2ZzCCa1CTYkpIHymX
 1DzE6loN8IeNvgDqJw54/UK8UJl2kOQ4RKs6KO38rKKVD9et0qCwLM4ggacRpmbTzpdI=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYjRw-000000006qe-3kFP for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 12:28:44 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B2CSYFL018087;
 Wed, 2 Dec 2026 13:28:34 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B2CSYhH018086;
 Wed, 2 Dec 2026 13:28:34 +0100 (CET) (envelope-from gert)
Date: Wed, 2 Dec 2026 13:28:34 +0100 (CET)
Message-Id: <202612021228.6B2CSYhH018086@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Max Fillinger <maximilian.fillinger@sentyron.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261202115302.879-1-gert@greenie.muc.de>
References: <20261202115302.879-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xYjRw-000000006qe-3kFP
Subject: [Openvpn-devel] [PATCH applied] Re: Add cast to BN_num_bytes return
 value for AWS-LC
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

Good & integer-safe patch for the AWS LC annoyance... thanks.

Since the original patch went to "all the branches", it makes sense to
fix this too ("considered part of the original bugfix") - even though
I assume nobody would build 2.6 with AWS-LC *and* -Werror.

Our GH Action setup tests 2.7 and master on aws-lc, and that is now
back to "all green".

Your patch has been applied to the master, release/2.7, release/2.6 branch.

The list archive is acting up again, so referring to lore.kernel.org.

commit 731de6fed960f5a874ba1802ec261717485833b1 (master)
commit 9933a6ab1234888a9a4ec3b8cc5419463d49f9a4 (release/2.7)
commit f72eb19b1d9b8689af9eb2c1370c9dbc9e8357ac (release/2.6)
Author: Max Fillinger
Date:   Wed Dec 2 12:52:56 2026 +0100

     Add cast to BN_num_bytes return value for AWS-LC

     Signed-off-by: Max Fillinger <maximilian.fillinger@sentyron.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2389
     Message-Id: <20261202115302.879-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261202115302.879-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
