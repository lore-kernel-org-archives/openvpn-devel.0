Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D89606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 21:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IgMvxI2g;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=K0GVvfNu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IUICQ2Fc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rqZLW2kHDoRRD03WOusdX3EW0Z5Gj5yMtHEBaGmd1lw=; b=IgMvxI2gzLWKzl
	FGJHtPa/dcQIl5RBQxgIRRBgwuwAUhlB8e3nuxMGVoGvxRp8ZzcGCuVbqP9MfN/kRLMbjE8P+4Gaa
	H+NxbnL+GVKv/M3rHmwhdK/CeBB7EIt6F7lCYZ6ZOFVRzguF+FawmTx2/52Et7fLoPaqMzvVJ9STo
	jwU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiISM-000000007Ly-2zGT;
	Mon, 28 Dec 2026 21:40:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xiISL-000000007Ls-0TCC for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 21:40:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=aH3bJvMJlXQWQIYiKkBq4aFsiDRnUd+r5TANUUQiKHc=; b=K
 0GVvfNuLhhfBN1aRgDcqLyKltsTu/Ca6jRqxeMbwSQbVKm+6EfVkhCc/pd/LZL8Q9eXQuyEXDFBuK
 GoRY0pd2sxWd6fjrdjPgODe5uEAosB3pEY/ZV9vO/XawPK6a2Lg2fTBgsc6SSHHbXvmRx+93u15bq
 jeoCOu4Zuc8ny1HA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aH3bJvMJlXQWQIYiKkBq4aFsiDRnUd+r5TANUUQiKHc=; b=IUICQ2FcQPP3jQ60cLcKyiulko
 cIrBdWBZ/DrVGiyE5n4xtLguFleGaWf7sTuINd+2fdGKGqJWOVPc75dpwESJjNGTi2jGDWL0Vyxbi
 u1nDR75uZctFOHkjOlUvw25V0RqzZEuJFCNraJEqYPRwMre97UcDWWNxyiFXD9Rfff6Y=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiISJ-000000005QW-2Emu for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 21:40:37 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BSLeSt6060375;
 Mon, 28 Dec 2026 22:40:28 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BSLeSIX060374;
 Mon, 28 Dec 2026 22:40:28 +0100 (CET) (envelope-from gert)
Date: Mon, 28 Dec 2026 22:40:28 +0100 (CET)
Message-Id: <202612282140.6BSLeSIX060374@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Arne Schwabe <arne@rfc2549.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261228163532.20998-1-gert@greenie.muc.de>
References: <20261228163532.20998-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xiISJ-000000005QW-2Emu
Subject: [Openvpn-devel] [PATCH applied] Re: ACC: ensure that base64 encoded
 ACC do not contain special characters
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good, unit tests pass, Razvan & BB are happy :-)

The typos in the commit message Razvan pointed out have been fixed
on the fly.

Your patch has been applied to the master branch (ACC is not in 2.7).

commit 81f4da9809156648c2951cf1425b4501410f480c
Author: Arne Schwabe
Date:   Mon Dec 28 17:35:25 2026 +0100

     ACC: ensure that base64 encoded ACC do not contain special characters

     Signed-off-by: Arne Schwabe <arne@rfc2549.org>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2497
     Message-Id: <20261228163532.20998-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261228163532.20998-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
