Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3D7606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kGtkv14f;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dnph9KNG;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=G6btfyp1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fe+HvNoCaTns5VTI5Ynw777lUV4GMQlRTXBEkwPzSEY=; b=kGtkv14fA1mj+V
	unjJHisB6HXrrhlXpdxFHvzas7e02IHvTvB/3lc3FkqjgPIU7PaDHtU63tbgdW9hXEHARAno6HXE3
	WJDkt0RZaxZY3M2o7gSw5q9O0dPNAGAN/grtCVvSwaVi7JNxAvlgyOXwB5D37LzpkAOyKMnhx8bXF
	YSI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbJKA-000000000jm-4BrD;
	Wed, 09 Dec 2026 15:11:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xbJK6-000000000je-36P6 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 15:11:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=HnWvZIMyykM6U1GzZl8RFaa8S75asQmr3OGAgbcZpXg=; b=d
 nph9KNGJ7vpF9lFuRvTKvGWoA+ykUO3cOV6RhuVGqLoaNNgD9Xnk8eaGTjtNEKJ47fp9ggxwEcjH2
 +hf1TaCTpijfF0HWCnNa1ll6aWkyTw3BofGwcrbK4d3y/9kimhL8CYXWHOkaRtB2fg6F2GOKFjvMz
 ORfohzTqNB919Z9U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HnWvZIMyykM6U1GzZl8RFaa8S75asQmr3OGAgbcZpXg=; b=G6btfyp10OiU5sF0ner3V6wYa2
 1IHbP+/kmQJ3SlGDIiWAVWptd6wj6u8SEoREzqomMXD8D5kDfPCDUzwCNQCplq51Ixyx/J2x7kSRu
 lCcfdW3CgVlB35nWJQHKBqTtNtHXEJBmO5CGzxoayYQrvJgHgMRUnIRQBD4kkxb4G0e8=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbJK3-000000006kB-2FPg for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 15:11:14 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B9FB4LN088774;
 Wed, 9 Dec 2026 16:11:04 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B9FB3hF088773;
 Wed, 9 Dec 2026 16:11:03 +0100 (CET) (envelope-from gert)
Date: Wed, 9 Dec 2026 16:11:03 +0100 (CET)
Message-Id: <202612091511.6B9FB3hF088773@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Aravind O R <aravindor@gmail.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261209125630.3997-1-gert@greenie.muc.de>
References: <20261209125630.3997-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xbJK3-000000006kB-2FPg
Subject: [Openvpn-devel] [PATCH applied] Re: configure: compile the
 hardening flag test with -c first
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

Thanks for the quick fix, and thanks Frank for the quick review.

I have test-built that on the GHA macOS 15 builders that were failing
before, and it's now all green.  BB also is all green.

Your patch has been applied to the master branch.

commit 5e09c18a613d8c2e09f44cb7a879651802687460
Author: Aravind O R
Date:   Wed Dec 9 13:56:25 2026 +0100

     configure: compile the hardening flag test with -c first

     Signed-off-by: Aravind O R <aravindor@gmail.com>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2410
     Message-Id: <20261209125630.3997-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42562.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
