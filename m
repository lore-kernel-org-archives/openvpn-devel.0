Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CDA606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZdVUxQEb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Dr5TgPRo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iy4rctXd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=abGbDyjwtY/5Wls9QufdwwOYqbAvitz8sJ42MRFS2RM=; b=ZdVUxQEbC/o8X1
	+YzGp0sXDN+pkxZvMhNmVOYtPCH6CELVVzZ+OuOCCDF4xQ2b8/ssILT0G6EffeswCJ2vmyG8soOmH
	1ANP9ok079hfX2dnyjHX/S0rd5zgIDv3egQOb2pLPgFoUANlfogU2wXmKXXuP9MMLeAmFk4h2K++Z
	uL0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgLER-0000000080f-3fwl;
	Wed, 23 Dec 2026 12:14:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xgLEQ-0000000080X-1SvI for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 12:14:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=3t0NL7HPhXIRmvzJxlqKmYYxfjALZ1UrVFNVRFXT9iw=; b=D
 r5TgPRoUIzufKdw53HAH5TmlrCvjsPs1Q9BtaAUC7oeOkMna5PrucYOc8EH3vr6nGhP/G3xwhN28r
 690J79ug7XwLqql7Wmqe9SVV9JGyLoh9A4esHqOjhQqbaijAIcr3v/BssEBjnoS3D+22RMItDpsGr
 xQZS5cUt1XiW8H4k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3t0NL7HPhXIRmvzJxlqKmYYxfjALZ1UrVFNVRFXT9iw=; b=iy4rctXdOx2mxRHmXp1fyQgyBN
 6oFXFWjcuc3MBUNUPgCZzG1D3aKWczu5Atu60Aokl+YTMSHNAw2BFFFCCt5V03IN1GHiSxtk8ABZJ
 Bp4IEgB7VFns6RJks5qlcJkUEowxuYYuWaX9oc3o62VUFPZ4Q/vOYagt4YETDHUerT18=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgLEN-000000005K1-1KNE for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 12:14:10 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BNCDp0H034175;
 Wed, 23 Dec 2026 13:13:51 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BNCDpnx034174;
 Wed, 23 Dec 2026 13:13:51 +0100 (CET) (envelope-from gert)
Date: Wed, 23 Dec 2026 13:13:51 +0100 (CET)
Message-Id: <202612231213.6BNCDpnx034174@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261222220626.26222-1-gert@greenie.muc.de>
References: <20261222220626.26222-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xgLEN-000000005K1-1KNE
Subject: [Openvpn-devel] [PATCH applied] Re: Windows: make
 overlapped_io->status a DWORD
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

Makes sense... Windows APIs just love shouting :-) - applying this out
of sequence because 2459 has no +2 yet, but tested this via GHA build
first (which does mingw/windows and msvc/windows builds with -Werror).

Your patch has been applied to the master branch.

commit 2e4b7e003e41300be9df8738dcbd6965dc084d0d
Author: Frank Lichtenheld
Date:   Tue Dec 22 23:06:21 2026 +0100

     Windows: make overlapped_io->status a DWORD

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2460
     Message-Id: <20261222220626.26222-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42884.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
