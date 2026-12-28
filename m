Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DE7606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 09:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=khdDzTav;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OxGTtuVn;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BWUBoKpX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yw+D+kH3dPEb/VChjBHo1CywFP23DCNpbXdWXIVZEf0=; b=khdDzTavvb1EiT
	dKGHhOpOiwTAQI9vojlyMN8i6FGHsWGVSRReI0Js8t/QqXP8bZq+Fh6QDLASH6bq8XJ7zPMnuW51A
	7RdnLxJjIf5HIVnuai+EXykk1+iJWaalASXFvsIt5W2dy5uFet0ze8e7iWORFv/0s7fXpf9wmREKL
	Yas=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xi6xh-000000003Ge-2hiB;
	Mon, 28 Dec 2026 09:24:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xi6xg-000000003GY-1Eay for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 09:24:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=X6HAUlVn5z+ymLo2kvgFovskHt0EHNB6lj4UnWhPTc4=; b=O
 xGTtuVn4P2/ocVvEiSEQEGVjW4zqxeEtEHjz8foQaC1WazvOexwMxhter0aVFLmvl2iwG0V/T4KKH
 /RchXef14quFRegn6gmPhlDd/3EEOVGdsg61JBW8MuRZhZiCcvf/LJsUG4gzuovWqCLQilRnvX3w9
 yG3V3WDNQ3D0I2qo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=X6HAUlVn5z+ymLo2kvgFovskHt0EHNB6lj4UnWhPTc4=; b=BWUBoKpXAgMwe6hiMq02TOQml4
 IMIau3VB0+5NnWy2tsAbB+JuiXesRtNxAJXiGvttsqF+923GIrq4zXf8lufWQrQ/pdD6vyKIxSs9v
 5QXZ38t4mNQVY9t5xMU4OV/+kmfgVYhG8Z89qpTPGlBGszLiJdjnpFASZU8uQDp2FN9k=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xi6xe-000000003fL-1uc8 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 09:24:12 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BS9O35k030119;
 Mon, 28 Dec 2026 10:24:03 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BS9O257030118;
 Mon, 28 Dec 2026 10:24:02 +0100 (CET) (envelope-from gert)
Date: Mon, 28 Dec 2026 10:24:02 +0100 (CET)
Message-Id: <202612280924.6BS9O257030118@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261227202117.26339-1-gert@greenie.muc.de>
References: <20261227202117.26339-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xi6xe-000000003fL-1uc8
Subject: [Openvpn-devel] [PATCH applied] Re: Free address lists by DNS cache
 ownership, not --preresolve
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the 2.7 backport.  I compared "git show" for this and the
master patch, and it's the same change, just different C files.

Your patch has been applied to the release/2.7 branch.

commit 511e96d07d7a8386929c0077db8aa534bc14b334 (release/2.7)
Author: Razvan Cojocaru
Date:   Sun Dec 27 21:21:11 2026 +0100

     Free address lists by DNS cache ownership, not --preresolve

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2471
     Message-Id: <20261227202117.26339-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42992.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
