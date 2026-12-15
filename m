Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C44606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=R2jTdH1S;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=a/uBO7Od;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mHZSUuAt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r6UrTH20+oUGXyIpDf+Y6wewRd6ppR6UVFUXA+tKVv0=; b=R2jTdH1S3fe7MD
	Y5EoYN2neYVwa+UC3IEVL0u3FHySOgOpvGzK4v8/dCfvstrIko9y6X5VuBEPmFNDa5SOzC/Ztt2NN
	VarZydxY0KulvhFrdmMk1PP/3bV3bYYvm+M76OOcI0L4K9+O+ZYUGV5WC/ac/U2R42RFpBmQEJbZD
	+yI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdYq7-000000005Fj-0qGm;
	Tue, 15 Dec 2026 20:09:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xdYq5-000000005FS-2euV for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:09:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=2dQBQ2Um8CC2KpTFRWNYyCEgOiyWretNH6yqVz3w3CE=; b=a
 /uBO7OdM/6YAgUK8MV1FqI15vNkIz+dSqnRNhjHM+WJ4oHmKg20wguewNFhcdGgngFhLW4vzqHMoK
 DoVoASR2m3Sjq8ev0mSEU6CpFxnDcTa4VUJYYRuYQcl+rdVnk9Lgx8W5jy/0aBSAIdPiv52Ej1BZg
 itXXZobAUrtuzaUA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2dQBQ2Um8CC2KpTFRWNYyCEgOiyWretNH6yqVz3w3CE=; b=mHZSUuAtbjrhI9Dl3ho7rnx8Ov
 RE18+RITJfwG0Gh5XCqg2qhLEF4TA5xvAt7FtWhJ3VQlN3BUCa4A2shqxl68RyVe3eDWeajHpZ13f
 O2w69hQzZNPbXa2gvzUumiCUE23kdkC0ngrvGBQ6IEsb9d+4cpuoOrg1DSg5CFxYX3hs=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdYq3-000000005al-1rf3 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:09:33 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BFK9ODY079672;
 Tue, 15 Dec 2026 21:09:24 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BFK9NlU079665;
 Tue, 15 Dec 2026 21:09:23 +0100 (CET) (envelope-from gert)
Date: Tue, 15 Dec 2026 21:09:23 +0100 (CET)
Message-Id: <202612152009.6BFK9NlU079665@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261214165652.6622-1-gert@greenie.muc.de>
References: <20261214165652.6622-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xdYq3-000000005al-1rf3
Subject: [Openvpn-devel] [PATCH applied] Re: ssl_verify: share fingerprint
 and x509 env helpers between backends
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nice cleanup, again.  Tested on one of the t_server instances that uses
fingerprint verification :-)

Since it does not fix anything user-visible, this gem is for master only.

Your patch has been applied to the master branch.

commit 319a994f2be8cab83145e6adb40d816a6bd706dd
Author: Razvan Cojocaru
Date:   Mon Dec 14 17:56:47 2026 +0100

     ssl_verify: share fingerprint and x509 env helpers between backends

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2145
     Message-Id: <20261214165652.6622-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42685.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
