Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BAC606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fAB0LLjW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AiplAS0q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gDiJf0qs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GKYLZoTkt1dlVua9m6R/V/SBt4MMvOLkLpg0CJLttcU=; b=fAB0LLjWpnV1Kv
	Fe206GWbE933kQe6+8oDtIuMEPbsLc11t8Ak0MT1tCfwmYMUXnSN5gTuezGn+2tTzSUXCtJ2gRmZp
	TFu2chCSWL0IUPUConjl2FwHrL6D5pL2J4RcNe0dOQinhJRgwllaqJn5YV+Dcjh/hEbvH6lDk/q7M
	dzk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY61q-000000004Pe-0X8g;
	Mon, 30 Nov 2026 18:23:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xY61p-000000004PX-09vx for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:23:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=N8f0A2XJ8Qg0LjuWNSKy4nC/VHUnvXu2+rpXIGoIe60=; b=A
 iplAS0qph/suh+XiRQlGisk9u5340tsynKsaxJ4RmBjP89jOs1ekpjCO3ZIeMh62PazJFUjd6oMaa
 sogUGGm/ijGsYwIyy5g3TQXY8kgoGDYgUOJS6huyJH3+DZSAAl7Id8f11dT3BjCg3o7n1QOQ+oDSN
 WMwBTAxhJaNB6JK0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=N8f0A2XJ8Qg0LjuWNSKy4nC/VHUnvXu2+rpXIGoIe60=; b=gDiJf0qsIYClJaQE70QgQu2Xcf
 uweVGebs97BCL3luvHMIfIJco2JSMfBMCxsXrufsx5xbiCd3AklM08kdfSe2HxzwlMm6GRBjlwZfV
 fl2/TCRHMFLLp3C9jVaYevWutFwfnz3J8RR/FMxJXQRzpN8hey8QEfnbPas7VVcUiWcU=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xY61m-000000004Cx-4BiC for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:23:04 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6AUIMuZP027165;
 Mon, 30 Nov 2026 19:22:56 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUIMuww027164;
 Mon, 30 Nov 2026 19:22:56 +0100 (CET) (envelope-from gert)
Date: Mon, 30 Nov 2026 19:22:56 +0100 (CET)
Message-Id: <202611301822.6AUIMuww027164@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261130152618.17524-1-gert@greenie.muc.de>
References: <20261130152618.17524-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xY61m-000000004Cx-4BiC
Subject: [Openvpn-devel] [PATCH applied] Re: mroute: remove leftovers of the
 PF removal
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

This is funny code... half of it does "(1<<5)" and the other half does
"32"...  but that's not your patch's fault, it just removes one of
the values in between :-) - BB is fine, Frank is fine, and it's good
cleanup of dead wood...

Your patch has been applied to the master branch.

commit a1a1e5ded8087bceea399bc6be86b833be31da3f
Author: Razvan Cojocaru
Date:   Mon Nov 30 16:26:10 2026 +0100

     mroute: remove leftovers of the PF removal

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2369
     Message-Id: <20261130152618.17524-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42227.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
