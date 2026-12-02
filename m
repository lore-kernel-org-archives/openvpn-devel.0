Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B86606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ROtQupTc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h2cDfKub;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dpLqaOiq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tdsqvVEk9AstYmWfMNKeMryf8AvNlCH3BAv5vyBjjXA=; b=ROtQupTcXaLFXF
	2JEYKhyQ6U6Fc98FOZOKBbS/5vhAcs5NEkLp9w665vqBCvyWwFnjlxe93/E7ds/c2AlUbXIpNgkEg
	GS4Vxq6QJJ98Ycer5j7M3JxG9sKDld3xnWlnd3MLVLd3vClOdq1YF8asC+MqjkvVMfaL7mnM+D5Bl
	HFo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYmsa-000000000NY-04vA;
	Wed, 02 Dec 2026 16:08:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xYmsY-000000000NQ-3gxc for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 16:08:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=VW2792r73HJUQEZUC5StY9iTfsODM1X+X/DD8EOlwjQ=; b=h
 2cDfKubvToPmPHLBZ9ED2LaO4vFOAOFtq0fEnzsvp1DQQlg06r6HL7fi9uEtCAxdt7/uraU7ijwlm
 UrafOo6ftpvdH9NoArRuA2tFlSklm/QaMiWem+ark4t1H1yOfiqE2kOkN09rHEfCt3Xh9gZGyZSW1
 A6EFwCUGSejuuJyo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VW2792r73HJUQEZUC5StY9iTfsODM1X+X/DD8EOlwjQ=; b=dpLqaOiqYA1ggCk5lKWm13Naas
 RdNIvvqU5FEim+mi2bxo4VSNugtPAjQRxGsGdsB5/eqQEOEamZB8JfJw7h4h77y8jMKDWOjBQURQa
 zkAhWqlqVVPNcW/C3MD81QbmUA15i/4JpefRdoKhanIVNUe1rCkjP7+P5EzxelYvjx4c=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYmsW-000000008K6-3TWo for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 16:08:22 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B2G8ELZ025397;
 Wed, 2 Dec 2026 17:08:14 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B2G8ESF025396;
 Wed, 2 Dec 2026 17:08:14 +0100 (CET) (envelope-from gert)
Date: Wed, 2 Dec 2026 17:08:14 +0100 (CET)
Message-Id: <202612021608.6B2G8ESF025396@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261202145451.19416-1-gert@greenie.muc.de>
References: <20261202145451.19416-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xYmsW-000000008K6-3TWo
Subject: [Openvpn-devel] [PATCH applied] Re: forward: drop datagrams from an
 unspecified source address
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

Very well spotted, and *just* in time for a hectic last-moment review
to be able keep the 2.7.10 release date... :-)

BB has tested this privately, Ralf has verified the issue & the fix - thank
you all.

For 2.7, I have just cherry-picked this (because it's still mostly the
same code basis, and the cherry-pick comes out identically).  For 2.6,
there is a separate patch coming.

Your patch has been applied to the master and release/2.7 branch.

commit d8da832e5bd899b7be59b95f1db511d70b492cfb (master)
commit 3033d1b80820756a8457bb54c9a13c62e741411a (release/2.7)
Author: Razvan Cojocaru
Date:   Wed Dec 2 15:54:46 2026 +0100

     forward: drop datagrams from an unspecified source address

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Ralf Lici <ralf@mandelbit.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn-private/+/2385
     Message-Id: <20261202145451.19416-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42361.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
