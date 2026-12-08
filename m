Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994C2606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MVg39uM9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LlFZXf0f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=B2k6N6EY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GvLMyzHRg4LrN/9M5EJNMr1hazgi/ItynnDpsD8J0ac=; b=MVg39uM9QNS7j2
	ILWfngg+fdLt0KM0zjvNMMHDRlqZ9SKNU7ZjT5gxsW/4DzKCRa7dc5ql5bHPr5ytEiM2h+bcz5VQC
	Wc2NVNlqImmTkgXU/heE5OB1WTbDE9M4dkxQlafYDrrkkJukuFxWD4poBJWbaFBcyZWZLVlqOD/m1
	XV8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaxAN-000000006Cn-0Rd2;
	Tue, 08 Dec 2026 15:31:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xaxAL-000000006Cg-1JDN for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 15:31:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=dA/QqvI1XlMePTiNLoX5syRzu1DgZ5DqjxPvcw3wTcs=; b=L
 lFZXf0fEf7FfpLt03k2lJAS2e9Uk9lC8vWQi/GAQk2MJE+83t4iJRurw4Jg1QeZLhYyI+wxusdUe1
 yV4ZuXu5nOBNB2P7JvzFNUzpjol56OhGFXR/jbXbH9167zInEn3eFyaPt6P2dyoo3jMfR7qI+Tpn8
 ME6LMfqONMI+mnRQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dA/QqvI1XlMePTiNLoX5syRzu1DgZ5DqjxPvcw3wTcs=; b=B2k6N6EYM3H5nNGgNFessTLcI+
 6050YynvBB9HBKHxd+I+ICzcJ3q3ULjt3TrJ/jJwA0E1D345/WAJkE4cnNOQss2CYF+V6i3O/gJNA
 bjQLQFqkM5BmbKk1iuF1FfeEkA53xgytxfRC1DdVEFSGax1dmJs3E83ljz/q6y0kEvRQ=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaxAJ-000000003Xx-1uS5 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 15:31:41 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B8FVSu1044449;
 Tue, 8 Dec 2026 16:31:28 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B8FVR4x044448;
 Tue, 8 Dec 2026 16:31:27 +0100 (CET) (envelope-from gert)
Date: Tue, 8 Dec 2026 16:31:27 +0100 (CET)
Message-Id: <202612081531.6B8FVR4x044448@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Heiko Hund <heiko@ist.eigentlich.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261207211824.19918-1-gert@greenie.muc.de>
References: <20261207211824.19918-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xaxAJ-000000003Xx-1uS5
Subject: [Openvpn-devel] [PATCH applied] Re: openvpnserv: let workers clean
 up when stopping on error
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Good finding.  We should not neave routes/DNS not-un-done on errors...

Tested the 2.7 backport via GHA build.

mail-archive.org is still not cooperating, so linking to lore again.

Your patch has been applied to the master and release/2.7 branch (bugfix).

commit 7812694d3b53dd0cd7e601682e75b0b53decc551 (master)
commit 04ff970125a61d5d6c97e7dcab90baf13885c401 (HEAD -> release/2.7)
Author: Heiko Hund
Date:   Mon Dec 7 22:18:20 2026 +0100

     openvpnserv: let workers clean up when stopping on error

     Signed-off-by: Heiko Hund <heiko@ist.eigentlich.net>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2115
     Message-Id: <20261207211824.19918-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261207211824.19918-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
