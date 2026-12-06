Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8CE606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZebE5wri;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Qvows5mj;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Y2s5Y6VD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HUO4NV2Es+qyoVqwxFYRswOQ6oFXjDKXP3fCEuJ2BUg=; b=ZebE5wrirXMlrh
	7dpWL2HkYA1w+xhR1xI9N6hfpA41k010OqmJMnEM4GBf44xc5bIi4Tr232ExC5cHYsk9I7ZKkvVVO
	iij+KAqUKvpe0kFYYZVHcy21ynmI9r7l/cJfxEaLUqKuVVAQ1rWhQBZeiwKEmKDAqJnxGFuiIz0lJ
	vAQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaFJt-000000005q8-2NVe;
	Sun, 06 Dec 2026 16:42:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xaFJn-000000005px-3X98 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 16:42:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=dEbbfq9g9FnjwsnQRn7NGSNwikPlHF99sStSqHKK6MU=; b=Q
 vows5mjer5dMlVkq2Bw3ENuThOscGtKf2D32DvjqeCXZkkKdKddycmtX8x7oIZTVYVbsNCiwpvYOC
 5cg2FFvG+OIMHV+dxPqOFVIgj83Ac1m2THfLbIWoERUN/cf/i8XGz2oygX0I47X+wOuOeXrPmKw4P
 u3bkHYEm5yzKs4AY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dEbbfq9g9FnjwsnQRn7NGSNwikPlHF99sStSqHKK6MU=; b=Y2s5Y6VDytCRGk30f+jCJODs4u
 05+/0KUnaPRJkmLo3u37v+ZjoPV7IUi+eXBRCPft+4sT1pl234KXMXhKCqUZ/dNMfBikwIHnfavDa
 itTqzPKgL6zCct9HjWtftsCSHKI+4mUO4SD8WxNNnEs7Ix/6z6xNltn+gctbklpjyCfc=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaFJl-000000001J8-1xk7 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 16:42:31 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B6GgMgF055976;
 Sun, 6 Dec 2026 17:42:22 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B6GgMPG055975;
 Sun, 6 Dec 2026 17:42:22 +0100 (CET) (envelope-from gert)
Date: Sun, 6 Dec 2026 17:42:22 +0100 (CET)
Message-Id: <202612061642.6B6GgMPG055975@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Arne Schwabe <arne@rfc2549.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261204143746.12171-1-gert@greenie.muc.de>
References: <20261204143746.12171-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xaFJl-000000001J8-1xk7
Subject: [Openvpn-devel] [PATCH applied] Re: Add python scripts that
 demonstrate using the mangement interface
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

Thanks for the work on this one.  Having basic modules in the repo to
talk to the management interface helps other implementors to get going
(there will be a "version 7 support" patch coming to omi.py I have
heard...).  There is not anything to test in here right now, but
I see thorough review by OpenVPN Corp colleagues that understand 
mgmt if & python - so welcome that.

I don't do python, so I just did a cursory review "does this touch
anything in code or build?" - it doesn't, just a bunch of new .py files.

Tested "make distcheck", because of experience... :-)

Your patch has been applied to the master branch.

commit 06ce5536b6e1ab1cf97a302db864c08baeea411b
Author: Arne Schwabe
Date:   Fri Dec 4 15:37:41 2026 +0100

     Add python scripts that demonstrate using the mangement interface

     Signed-off-by: Arne Schwabe <arne@rfc2549.org>
     Acked-by: Mateusz Mazurek <Mateusz Mazurek>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1859
     Message-Id: <20261204143746.12171-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42465.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
