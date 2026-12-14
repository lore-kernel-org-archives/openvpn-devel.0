Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12ED0606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=P465FJCH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bs79zgpP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Oi/RhRqY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VcdzRJjaOD+Fyw/aat6gHhhPxIQqTdvqX60EnK09dzY=; b=P465FJCHs47YBx
	E0jL3V5o5t+8B8lQP8BwZY2n9E8/De48TP/NwEhyG7K3J6N3FwjAXdhxb4YHoczpk8+mWKcWy3z1R
	gI6HpxYgjTOuSjn3GmWOEacFA1t/QxAgIUb1mGO1blIxHLxu3UgpjNfrNnn97bKeqh7utyUQKWLQA
	LdA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd4cr-000000002WB-3C3g;
	Mon, 14 Dec 2026 11:53:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xd4cV-000000002Vj-34Ne for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:53:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=oWRObdNxc8ou+pfslu+fHGXVjKvPVT9WeAnz47b3esg=; b=b
 s79zgpPbV65fkrAfmV51yMtoaGQG+4cHYTlQAtOc/O2l9Wmtj3IKtOqYc1KfKMq8xmNAP5jnekbvz
 GZGdNJTGXym/IMplzQrhD3K0nEpoLzVPdXM4b8DNQKdNFq+KYveyKMzgFtCKgnHKtZNZjZDcb14ow
 FG0I8HHaLYC/NHTE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oWRObdNxc8ou+pfslu+fHGXVjKvPVT9WeAnz47b3esg=; b=Oi/RhRqYlJFUPdEH3msbHq7Uv0
 +NXBylKC3I+PTB3X9wboOYw51QyiH5ME5I/UNGUrNKl77//V/KddnwciCoqT/uK/YANrVJjGTyIl6
 zj9s5OquV8dcd5Ar4DWSwqNglaiwyZEuGhbMPTOfFMcWZDWH2+qjSYTJmOFdNQTA3uGE=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd4cL-000000007N5-40j4 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:53:24 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BEBrDWp010250;
 Mon, 14 Dec 2026 12:53:13 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BEBrCQW010243;
 Mon, 14 Dec 2026 12:53:12 +0100 (CET) (envelope-from gert)
Date: Mon, 14 Dec 2026 12:53:12 +0100 (CET)
Message-Id: <202612141153.6BEBrCQW010243@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261214102434.29336-1-gert@greenie.muc.de>
References: <20261214102434.29336-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xd4cL-000000007N5-40j4
Subject: [Openvpn-devel] [PATCH applied] Re: crypto_mbedtls: don't crash in
 the TLS 1.0 PRF without MD5 or SHA1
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

Good find.  I have no idea how common these mbedTLS configs are, but
in any case, we shall not crash.

2.7 backport tested on a GHA build.

Your patch has been applied to the master and release/2.7 branch (bugfix).

commit d00832d50912ee0b275ff1f880ca7c8580ad8c09 (master)
commit 4be08c4d3132ba6df569b3e07c3e9360645ff597 (release/2.7)
Author: Razvan Cojocaru
Date:   Mon Dec 14 11:24:29 2026 +0100

     crypto_mbedtls: don't crash in the TLS 1.0 PRF without MD5 or SHA1

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2400
     Message-Id: <20261214102434.29336-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42665.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
