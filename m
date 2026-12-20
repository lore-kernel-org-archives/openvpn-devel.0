Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF3B606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hiixjTAN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jlg/7JJq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lVc4AV1q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=anASo6d/jerXmJxsS8PEthzyrN3lkP01MXQaa6XO1uU=; b=hiixjTANmRgbjV
	oKlui2yufgZvIY00uh5jvTDg5ZaMidMnE2vTI72AWa1nLXNTBuVN50H36uGfIhCOgt9eIMzXI5vC9
	n8fJEe47Q6tBd/LJEQpjGVMtoMKsTlpAAGzP2IoBRjM6k1sMAEhI17TZM3QEwgKBks13knW4Jado7
	5HA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfGxC-000000004wH-0oMD;
	Sun, 20 Dec 2026 13:27:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xfGxA-000000004w0-2JFq for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 13:27:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=KJkvqtG4HC9aJVZRjpE5IY5WqtZ5MABXh/7VL1qu7sI=; b=j
 lg/7JJqLQul+H1DhXW9XHBfOEAGbDF5GI91J/jv8f65QZYNsCGMmvmVDV3qbFK6KesE4BSjYnjLQw
 qWNRT6tY8XumoB2qtW6+kNdqHC3izllj6ffk8aC3LDug458h523vwcr0xnU4JN9SWeo8d//8KmFIa
 t8FV3L/2zm+VloKo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KJkvqtG4HC9aJVZRjpE5IY5WqtZ5MABXh/7VL1qu7sI=; b=lVc4AV1q1i9IM6dmCwoBxINhY5
 qrSAgecCk2i4CApdQTusHzgyVv8f8UUDEy/qjeG6qZybuSQA0iaqjSP3mcSg81nEcmvv9JfwAbOZm
 0zll/Gb8C77gH9dyDamzuwncdEOq/LKqzyetEqNnrvt2TejCePLGe21mWoygLQLgHxug=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfGx9-000000001uy-0J4W for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 13:27:56 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BKDRm9x008472;
 Sun, 20 Dec 2026 14:27:48 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BKDRmiO008471;
 Sun, 20 Dec 2026 14:27:48 +0100 (CET) (envelope-from gert)
Date: Sun, 20 Dec 2026 14:27:48 +0100 (CET)
Message-Id: <202612201327.6BKDRmiO008471@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261218182611.19388-1-gert@greenie.muc.de>
References: <20261218182611.19388-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xfGx9-000000001uy-0J4W
Subject: [Openvpn-devel] [PATCH applied] Re: init: simplify
 management_callback_send_cc_message()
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

Thanks :-)

I have only stared-at-code (thoroughly so), but I'm reasonably sure this
works the same as before, with much fewer lines of code...  while I'm not
exactly on a gc_arena crusade, some of these ubiquitous uses just make
little sense for "a single local allocation of known upper size and
then deal with gc_free() in all error exits"...

Your patch has been applied to the master branch.

commit 01d752b867caa8b2fe9537d7fdeb04f9162c3984
Author: Razvan Cojocaru
Date:   Fri Dec 18 19:26:06 2026 +0100

     init: simplify management_callback_send_cc_message()

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2095
     Message-Id: <20261218182611.19388-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261218182611.19388-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
