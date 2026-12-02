Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21006606A322
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lqc7dkrH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DySS9U51;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ap6N6H4i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sSJAruwiS1OzXBg72TCVnjNS8KDkvBSadbiVRPW77fU=; b=lqc7dkrHyniiSt
	LvN74ELt8BMJo8utWz/+5fdQD1FE7aZiHoMTCYEDni1owmi7V/sWfAbYMTVnbzXYbtivIcG/KbQjT
	Cqa1OE7Wvhjkjj0/Y78HmhRK8dOI4fbWmKsQpX+MjPUm3Qe/XTuj75YfI9UGoumnwOYlBI18nUtZS
	J2o=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYiy5-000000004UM-2Cuc;
	Wed, 02 Dec 2026 11:57:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xYiy4-000000004UB-1UpQ for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:57:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=Z791PABRslulloz45f7rj8+9rNFzS3JjOb2SH70S4lU=; b=D
 ySS9U51iMKaB2b33jFcdax9ZvafCWJ1NVe6MiwUIyNWr9j/9iD217qIX+Bc3VAY7CNS6krPx3HJ3b
 SbBAMvy+JzRbA6+/ReEAozDjdoqKyNVUUsaAMYSxoXYWjAer+RS8n+Rd3ibFkSjUSQJfuBcc7p4+I
 OVGNPRPOxxUp2rvc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Z791PABRslulloz45f7rj8+9rNFzS3JjOb2SH70S4lU=; b=ap6N6H4iXpSimfQCCfXxQZYwFG
 Ky+u5iCtfmfq7hUbeXPcVU+h0sZUbwfXYLBc/bcHdGx0H/hcDSaYOaBsvfF0jN7CmcaltmqESf6sS
 ITmFlc55VcnnMKIqLJl1Q0iUYtYkGQwrdPiZK+zA3CGQzSll88sSIm5MYyY3WTuYqrFY=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYiy2-000000007IU-2wxT for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:57:48 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B2Bve0r016985;
 Wed, 2 Dec 2026 12:57:40 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B2Bve31016984;
 Wed, 2 Dec 2026 12:57:40 +0100 (CET) (envelope-from gert)
Date: Wed, 2 Dec 2026 12:57:40 +0100 (CET)
Message-Id: <202612021157.6B2Bve31016984@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Gianmarco De Gregori <gianmarco@mandelbit.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261130190054.7645-1-gert@greenie.muc.de>
References: <20261130190054.7645-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xYiy2-000000007IU-2wxT
Subject: [Openvpn-devel] [PATCH applied] Re: manage: stop polling the listen
 socket while a client is connected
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

Part of the same series - as for 2210, this would be good to have in
release/2.7, but without 2210, *this* does not make much sense.

Your patch has been applied to the master branch.

commit 7d545017e5b48a47affd22663958db93c69569d2
Author: Gianmarco De Gregori
Date:   Mon Nov 30 20:00:48 2026 +0100

     manage: stop polling the listen socket while a client is connected

     Signed-off-by: Gianmarco De Gregori <gianmarco@mandelbit.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2212
     Message-Id: <20261130190054.7645-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42243.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
