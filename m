Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D901D606A6B6
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RJEdH7nU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lDNz/jLu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=c9hPhQJR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+VYeLpC3p3etDpJjAY4yUjHV0AyiHf93UnGxCrXdYKs=; b=RJEdH7nUpI00fA
	8SdvTugskcNtPb8fZRJuGIWosqnHkEHW8RC0galEp2ishb6kxr87Es5X7fGCWdjkh5/YqEzy/NreD
	Jq6y8A9l4eIr9Kczbc/IeR7HKswsKLndWD8chiXUp4Vu8/SO79rJEeW8kIt1V1VLOw86kwAb7C6GK
	/fk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd43U-000000008Cg-2Cmc;
	Mon, 14 Dec 2026 11:17:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xd43T-000000008CZ-02Ra for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:17:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=j6oQFA6QD0ayR6Odclzi1WEErMcHUE0bjkZx7P7r8Cg=; b=l
 DNz/jLuGPpwDJ7qnCT2gwJDMe+1Um7iDmwOY/X44TwIU8e9ho2NoIYL6zBPETOUZfMt2RGbnSdbK9
 ILKBuJwiOzjZQ7JmnO61K9cgHXpSWX9zVL+G+XNYADxPixdgm89AkVzpNE21wUeA2kPX9rR1UQh9b
 LCnHrq90r3jnynJM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=j6oQFA6QD0ayR6Odclzi1WEErMcHUE0bjkZx7P7r8Cg=; b=c9hPhQJRyQ0AaoFo5PxXiZ0p67
 sXXgqg7Gc0gwLxEPOfQKce8CN5WL34uY6K5Vf9LOQFndWyWM2pntiR15xs5gOLOFpDhVYAcfzfBto
 UeTXQskz8VzsGVLlnrVjsT5gwWRWXpZBLrHo2g2wtBBYYylA0mTrmVxR4uXLJGojZaxY=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd43R-000000002Db-0fo6 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:17:18 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BEBHASq009069;
 Mon, 14 Dec 2026 12:17:10 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BEBHAtd009068;
 Mon, 14 Dec 2026 12:17:10 +0100 (CET) (envelope-from gert)
Date: Mon, 14 Dec 2026 12:17:10 +0100 (CET)
Message-Id: <202612141117.6BEBHAtd009068@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Lev Stipakov <lev@openvpn.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261214102514.29497-1-gert@greenie.muc.de>
References: <20261214102514.29497-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xd43R-000000002Db-0fo6
Subject: [Openvpn-devel] [PATCH applied] Re: probe: Initialize the TLV value
 buffer in probe_*_find()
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ooops... overlooked that little -Werror fail down in the corner... *cough*.

Your patch has been applied to the master branch.

commit dedaff73820f788c54b95cbc199ce54b168087ab
Author: Lev Stipakov
Date:   Mon Dec 14 11:25:08 2026 +0100

     probe: Initialize the TLV value buffer in probe_*_find()

     Signed-off-by: Lev Stipakov <lev@openvpn.net>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2427
     Message-Id: <20261214102514.29497-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42666.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
