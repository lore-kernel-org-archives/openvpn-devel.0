Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AE0606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 13:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AAH7EmqA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aQXzBGow;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RmMPm/ZY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yii09J2h6mY5WS8jJUNKRLFuWOVBl7TJkw4orVRAaQE=; b=AAH7EmqAs4V4P/
	2QlG2Lb8B337DSKRFCHIecLcmQOPYMxHz9CSupYzhR1a9OqfiaaZBH8hJK/uhsLuz5AAyeqrGojch
	b7n6W5GpQ4YOAQ3CBQuBPTS6H19/qzNej1oES05ANdZDSEscA3CfhK35YKLXACah98fT2qnjP3TWF
	B5c=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaC6B-000000004HG-0gJ0;
	Sun, 06 Dec 2026 13:16:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xaC69-000000004H7-2rYh for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 13:16:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=Kb407XRxj3xWlH9435xvQlhTVQzMnDu34O8Dqf5slG4=; b=a
 QXzBGowKu1bOKQcM70wmrSlKaMtuXcKPeUM8RQMDu7c8daaM5moVwpE8v7lLrulNeTnOlxAbVAXr+
 cDOQ2s/46Nr33gDh7UXfNQx+OaULqdfslwAd/ks50Jr69NgeIyJiSbZn9zJzrVecNxyU+kw6q0wp/
 5Wj5kShXHi/AUk0M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Kb407XRxj3xWlH9435xvQlhTVQzMnDu34O8Dqf5slG4=; b=RmMPm/ZYsqgH5IZH+7/7hJiBqv
 AIQh0VSdzv1GifPiSFPPOtl6+VXX+zJGoJ0dPgbioMXAxchge6uCbXDGpaMzbRaheIXbIkVktXaqf
 UwukdbcsHRWJ85nAGJQz+dBpvawY8b32nLl4bkJstukxVGWiUZpZq5T/pNBJsAb4N94o=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaC68-000000003Lg-02kq for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 13:16:13 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B6DG3n5014247;
 Sun, 6 Dec 2026 14:16:03 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B6DG3Da014240;
 Sun, 6 Dec 2026 14:16:03 +0100 (CET) (envelope-from gert)
Date: Sun, 6 Dec 2026 14:16:03 +0100 (CET)
Message-Id: <202612061316.6B6DG3Da014240@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Aravind O R <aravindor@gmail.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261204142849.11091-1-gert@greenie.muc.de>
References: <20261204142849.11091-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xaC68-000000003Lg-02kq
Subject: [Openvpn-devel] [PATCH applied] Re: configure: add compiler and
 linker hardening flags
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

Quite some long commit message :-) - and quite a bit of autoconf hackery
to get that into place...

I have not deeply reviewed it, or tested beyond "BB says it's all green,
does it still compile here on my local machine? (FreeBSD 14, clang)"

Your patch has been applied to the master branch.

commit fe4f98d85890237d448d2cc1e31ed10b01e57e7a
Author: Aravind O R
Date:   Fri Dec 4 15:28:44 2026 +0100

     configure: add compiler and linker hardening flags

     Signed-off-by: Aravind O R <aravindor@gmail.com>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2213
     Message-Id: <20261204142849.11091-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42462.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
