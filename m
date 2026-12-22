Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5168606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=flKAMMw+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WI3o43Bx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=E/sx8npk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r5QsFe21JeRRx/gB7g0UCjyt5n/0idU5EqAFzmv2R9s=; b=flKAMMw+eIEoPV
	Ze0qRmox7nBU42lkcq1Its4oBm7dsQUTNeSTbNIPYu6WV+k/yRS1s12VE+2BRwAX+0WK3BgtU+PX0
	XoQXP9L2JZbO9i9zSwwc+6f3gVjjG6VN0iJ20PjsJkSPH9890LLS0MPbvDtRtDgZtmVNxZTmuTzd3
	K6s=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg86N-000000007Le-3tWy;
	Tue, 22 Dec 2026 22:12:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xg86N-000000007LY-16k7 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:12:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=q6mAUzT9Uct25a41vXbW6AJhH9qnCZPvvixbDKLgIxk=; b=W
 I3o43BxiIRoxClJ1J0Dj9PjZ2AAUvkU5+utmOW/UCqtVurDdjvrLyJt4sldq8N6sr8haYqP4Wf0CY
 aXWz6yumxkX9edCIJB7cANiNb7WDwAtMXjtGZPQsXvwfMbZGfckaLUoN2tMlNeoS+c8oj5Zha/big
 spo4P6gbn0D8bIFE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=q6mAUzT9Uct25a41vXbW6AJhH9qnCZPvvixbDKLgIxk=; b=E/sx8npkFB5rwkglGWlEkvisZ9
 lq0kKmyQZWMx8aXknz2Pz/Ib9lSRlU8kMQ1Vkc471GEQKPnGL6wsFl/iA4GRC/wNlagk5ap92qd5r
 v1Rd14tYTQs/EnsnrKioR9kEQ9de0Y6GA9QhrCOxI62rHFMeHRAYXjX38RLtU3Kl7fO4=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xg86M-000000001Rk-1vPT for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:12:59 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BMMCppQ006685;
 Tue, 22 Dec 2026 23:12:51 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BMMCp63006684;
 Tue, 22 Dec 2026 23:12:51 +0100 (CET) (envelope-from gert)
Date: Tue, 22 Dec 2026 23:12:51 +0100 (CET)
Message-Id: <202612222212.6BMMCp63006684@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Gert Doering <gert@greenie.muc.de>
X-Patchwork-State: Accepted
In-Reply-To: <20261222135716.8917-1-gert@greenie.muc.de>
References: <20261222135716.8917-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xg86M-000000001Rk-1vPT
Subject: [Openvpn-devel] [PATCH applied] Re: remove const from
 string_mod_const() return pointer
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This really is a no-op, but it helps gerrit 2449 to get its job done
without ugly and not-necessary code hoops.  BB is happy :-)

Patch has been applied to the master branch.

commit e23f3e248328ca385353cb8939e2536ea1a26f4a
Author: Gert Doering
Date:   Tue Dec 22 14:57:11 2026 +0100

     remove const from string_mod_const() return pointer

     Signed-off-by: Gert Doering <gert@greenie.muc.de>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2461
     Message-Id: <20261222135716.8917-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261222135716.8917-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
