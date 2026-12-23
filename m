Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0315A606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KSoSBgB0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NBZFZWXO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eoSMfgik
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jkbzIZ6TlpV+3/egexNhQUUneZr6JBSck0hgWYwVAd0=; b=KSoSBgB0uzeUZG
	hVHU7Kq0eDTRbI25Hp5HR38AEyu9NyW08UzMvP+oNW65h/iMX+gYpN/7R60pXdo5cUcb1ua2ctbVL
	zU4Nti3CWeUhy9DDQ6uzvl92kUu8C3seej7kos7Xm3UODkzm92K5GbRvdVaMg51IRQgh1ib/eNH59
	Mrg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgKrV-000000003Fn-47M3;
	Wed, 23 Dec 2026 11:50:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xgKrC-000000003Ec-31fA for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:50:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=YoVRQ0vF3efbz7obJEsSfBJqPMOY0rUTQQyR9zJyfNA=; b=N
 BZFZWXOpAVayDstcogPvcxDTmXEccyXMJxaOEq8QDXX4Z9PVlXtL8r9Zw7Mxs+QWpVtLrVgECOLKO
 FUkJLPoADIKBswgbiOt4hPIiHZxS5xP8dqB5UkRKKdV2tnhm5mPF3XtE5ppYVt8YMOBCT3CRKhCZH
 +7Z9GECHecD3VBko=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YoVRQ0vF3efbz7obJEsSfBJqPMOY0rUTQQyR9zJyfNA=; b=eoSMfgik8zv3St4QkFGGRx1ijF
 djCPrx/SBMVPPHYGcIICRnX6tiJ0UAdt/mswAnwxCLwgkA8f6IekP9uPhXCk0BCS4Q+tZl4GY2FBM
 7G4olbAayXlZhLsx7v5ll2p5tTLaVI4L7ghN127++sPOOCphiuYR/Gb55e7jV3+zp3lc=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgKr9-000000004f0-22Ys for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:50:10 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BNBnrkq032856;
 Wed, 23 Dec 2026 12:49:53 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BNBnqxQ032855;
 Wed, 23 Dec 2026 12:49:52 +0100 (CET) (envelope-from gert)
Date: Wed, 23 Dec 2026 12:49:52 +0100 (CET)
Message-Id: <202612231149.6BNBnqxQ032855@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261222220529.26086-1-gert@greenie.muc.de>
References: <20261222220529.26086-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xgKr9-000000004f0-22Ys
Subject: [Openvpn-devel] [PATCH applied] Re: options_parse: Change index
 parameter of check_push_update_option_flags to size_t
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

Such a small change... :-) - Razvan and BB say this is fine (without
the BB setup actually testing the PUSH_UPDATE functionality today), I
did some light review ("initialized with 0, only ever incremented, and
never compared to anything") and agree.  shit it!

Your patch has been applied to the master branch.

commit 5a746331f7227a42997eeb6f08e42afe182f49a7
Author: Frank Lichtenheld
Date:   Tue Dec 22 23:05:24 2026 +0100

     options_parse: Change index parameter of check_push_update_option_flags to size_t

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2455
     Message-Id: <20261222220529.26086-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42885.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
