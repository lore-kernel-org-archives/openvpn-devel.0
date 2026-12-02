Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB5D606A322
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CKiVv46X;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=U9iWhBRZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=O5vErOLo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SpokP6cejgOGSHivre8uTGdW9/PpNNKv1sG8wKBuntk=; b=CKiVv46XRgm8rt
	3J76Mb11fkFCgP7mqefxnOfNEAXTfFW9seOiXqPhzRO/YsllKfq5WjN8gQFiIlgM0eW2CESpFD9xC
	9eVOBjzDp3VbMpMmRmJ8ZtKt9GOTrw52DiyoXygXS7Q0IMQq+SJ63fnL2IgrbQ1C162RDLPs5OaC0
	n68=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYfsB-00000000627-14ND;
	Wed, 02 Dec 2026 08:39:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xYfs9-0000000061u-2bp0 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:39:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=imWgK6ybkjJcpdPKshhtIJhlpbExvnpIKzISTpjk6FI=; b=U
 9iWhBRZHgt2ptx3Qgr5mZUEcmTvGdqEyoSGCQykObJEWqQe0BexQxIzA7F1wRUhdqvCQrmv4xiUKu
 3BSdYGfRT/cnMTo5zEm4SaG4bzjnRTq9qCzDnss8otgFXIR/LDSGS2wwhTqCzRFIfTdlgCfw6fw3T
 VJ3LxzVjwC/0oJNE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=imWgK6ybkjJcpdPKshhtIJhlpbExvnpIKzISTpjk6FI=; b=O5vErOLoF051c2msr0OyEOMTTS
 ogSqVDgIimWq/4ygV7ac7LBhILRD2kgRvDPmKzwiAmKLVEcpGLgiyI5SCNJyx2IKUwAyesR7c0JAV
 6LMzyxuK8LFflDiMlTJM5YqMDY0SE23NjIMoMbQsX78+I04I23bEVoAX8Uy3PI+x2XXI=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYfs7-000000000NQ-3k85 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:39:29 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B28dKOE009715;
 Wed, 2 Dec 2026 09:39:20 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B28dKoC009714;
 Wed, 2 Dec 2026 09:39:20 +0100 (CET) (envelope-from gert)
Date: Wed, 2 Dec 2026 09:39:20 +0100 (CET)
Message-Id: <202612020839.6B28dKoC009714@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Marvin Wunderlich <opidopiopi@gmail.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261201224313.17664-1-gert@greenie.muc.de>
References: <20261201224313.17664-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xYfs7-000000000NQ-3k85
Subject: [Openvpn-devel] [PATCH applied] Re: Implement multiline responses
 for pkcs11-id commands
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

At last :-) - so, thanks for your contribution, and helping sort out
the warts in our management interface protocol.  I can see Arne updating
opi.py right away...

I've tested this on macOS yesterday, and while I still find all this
pkcs11 stuff very confusing, at some point I managed to get output for
"old" and "new" format.  Things work as described on v7, with no change
for the default output.

This change is isolated to manage.c and will not affect anything that
is not using management interface v7.  So I'm taking the liberty to 
apply this to release/2.7 as well, because it's useful, and we sort of
have the tradition to expedite management interface improvements...

Your patch has been applied to the master and release/2.7 branch.

commit 56e0abbfab0ca9bad8105db16f77efcca8b89833 (master)
commit e95224cfc31fa7b1bdd62f827380b8f6c6693c27 (release/2.7)
Author: Marvin Wunderlich
Date:   Tue Dec 1 23:43:08 2026 +0100

     Implement multiline responses for pkcs11-id commands

     Signed-off-by: Marvin Wunderlich <opidopiopi@gmail.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2148
     Message-Id: <20261201224313.17664-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42330.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
