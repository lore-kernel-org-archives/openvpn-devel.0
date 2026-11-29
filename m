Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458A2606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 16:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fTkIwdJN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lrE132dn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=W9rkgz4a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MUPejDnXwUa9uon7Cp3chbf+KiaUzfrGBuBLfeqKa/Q=; b=fTkIwdJN2+FdFC
	RBg9SClMCkvoSU3qKsc75hRZ/Ps4dMHLWX1m/SVuw1svg9lAWHsUHzLdq13yiImT1HtXV3tHl90OT
	t9Ecq5+1zuHCejaHUj6KjkCBcFwHRB1BJLOhPTdNRXuKvuwEp9ABCMq+fMbhdVmmoIAtlisYmbf4R
	hmw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXiEy-000000005L7-1w6A;
	Sun, 29 Nov 2026 16:59:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xXiEw-000000005Kt-2rtt for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 16:59:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=PHiem0mJ/+eFlBHDErCL3boFk8uphb3P+FuYF55XsrQ=; b=l
 rE132dnjhrAhP3jKRHd7W0yhjDGVUWlhu+a0XKQRfrnG4aCdxrn5WFjqnJUbTHBKGnuC07Vh8727X
 d6isktpDe4j1izKt59XBIsRwGhxuCDWeBbKivgt4KMHl10ZMhkGvbu3xtKFgsnxMPlkoVkFfQGO56
 aPQFPIYu0tj5pcX4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PHiem0mJ/+eFlBHDErCL3boFk8uphb3P+FuYF55XsrQ=; b=W9rkgz4a35c3z5KHLUdghiDR2d
 rmmcOqKpfYI27y4iRvux9kJRGexuVyUWTEcZ1q6ACJn8KTmkfhbZIXpZ50121lQhIRc9g5vlOFQMS
 0IdiqwNbPJnuxubY3J+tIbed6Hnsr9aQXY2PqnhUfbnZ+DBhFp5kQPQBfVDmG/ZXKTqI=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXiEv-000000004Kf-2bKl for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 16:59:02 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6ATGwt0N092583;
 Sun, 29 Nov 2026 17:58:55 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6ATGwt5T092582;
 Sun, 29 Nov 2026 17:58:55 +0100 (CET) (envelope-from gert)
Date: Sun, 29 Nov 2026 17:58:55 +0100 (CET)
Message-Id: <202611291658.6ATGwt5T092582@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261127181312.25173-1-gert@greenie.muc.de>
References: <20261127181312.25173-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xXiEv-000000004Kf-2bKl
Subject: [Openvpn-devel] [PATCH applied] Re: openvpn: unload providers
 before freeing the options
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

Yeah, obviously so... :-) - not sure why that landed after
uninit_options()...

Not sure it will ever have adverse effects, but it could create random
crashes at OpenVPN exit time, which look silly.  So fixed in 2.7 too

Your patch has been applied to the master and release/2.7 branch.

commit 302d7922923509cccc912622c6a523de6119510b (master)
commit 1c413114a7a71213027d4b5cb21a083ac975df93 (release/2.7)
Author: Razvan Cojocaru
Date:   Fri Nov 27 19:13:07 2026 +0100

     openvpn: unload providers before freeing the options

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2362
     Message-Id: <20261127181312.25173-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42097.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
