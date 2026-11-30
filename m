Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610A9606A332
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QFlcWcuN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Q5Z81piu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=L0Q1v8OC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GxXHtpmBnFJWGXVfHmH003Rl1MXS29sZvMFbQvbLysk=; b=QFlcWcuN70Lf6E
	MEg2nj17Fm+h+lq3np9t4syuos7i1tQXhX5MG2HZvIyB95FvW58+l3Q6rd33VRkGybRqgsaFauksF
	JYSHHo8E0iPnqwLmqLfKSIMVFRZ/4z/x5WDIfSSL6l6HN9xp9XvQhRhJ96oV4BT0yfOZCXRRQMELL
	Fp0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXzcc-0000000012D-1GaL;
	Mon, 30 Nov 2026 11:32:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xXzca-00000000126-2dRb for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:32:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=Idoe3O292z2vd5BZLmMowJ0UQegj0wIku4paXQScwws=; b=Q
 5Z81piuNHTQN10X8mEqvuex2Ocf3OcgJT910P7DnrTkQFbsK21T6beT6i11cFJEsxqVTJMzlzc7vb
 F+Id5/Zcm1d8JiohYaIYzfUZiHeDN5sLxn3nrMCsxEVMHwymb822EvZ7FCe3C0c4A/gsUcEbJOk/T
 l74eTJnaEmjJSnOI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Idoe3O292z2vd5BZLmMowJ0UQegj0wIku4paXQScwws=; b=L0Q1v8OCmv8Och3MxqQS1TrFhk
 OcRgm3K5uKZtvQk3r0ivfguvQ8oc+Al3LTQWaEY9HTJvDe4AiD8fjQRXoknZy1wo7DOYYLvnx1G+q
 hKdFqy+4lKf8DtdFX5+93n8dylxbfcxSSyxCiqqyTKsPH843qJrjmG065hSHgKC94AwI=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXzcZ-000000001UR-1pNC for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:32:36 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6AUBWSun013437;
 Mon, 30 Nov 2026 12:32:28 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUBWSb8013436;
 Mon, 30 Nov 2026 12:32:28 +0100 (CET) (envelope-from gert)
Date: Mon, 30 Nov 2026 12:32:28 +0100 (CET)
Message-Id: <202611301132.6AUBWSb8013436@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Gianmarco De Gregori <gianmarco@mandelbit.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261130090650.11956-1-gert@greenie.muc.de>
References: <20261130090650.11956-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xXzcZ-000000001UR-1pNC
Subject: [Openvpn-devel] [PATCH applied] Re: dco: detect local kernel
 capabilities through netlink policies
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

I have stared at this a bit - it's infrastructure work that does not
actually *do* anything yet (I do not have recent-enough kernels to see
what it doesn't do - but I can confirm it doesn't break anything either,
and that autoconf picks up the uapi availability, building dco_testdriver
on recent platforms, and not failing on older ones).

When introducing new low-level DCO infrastructure, there's always the risk
that one of the 3 DCO platforms gets a hickup - but this has all been taken
care of (and tested by BB anyway).  Good :-)

New feature, master -> 2.8 only.

Your patch has been applied to the master branch.

commit f326046475476172cc84e4efc8662f6088d22c88
Author: Gianmarco De Gregori
Date:   Mon Nov 30 10:06:45 2026 +0100

     dco: detect local kernel capabilities through netlink policies

     Signed-off-by: Gianmarco De Gregori <gianmarco@mandelbit.com>
     Acked-by: Ralf Lici <ralf@mandelbit.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1981
     Message-Id: <20261130090650.11956-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42191.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
