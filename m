Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF99606A325
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 17:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=j/mvmmk0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IPxaoOAC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=H6yMdO44
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kO+uJXJufVeiYHXK5jY019/RKSouRuEV/rdtPGzHGiw=; b=j/mvmmk0EMrToB
	LKAdB3qi29RgNepN9kut0FPX78TsIdpRG4+dspFjaNrzdpDfITNhrUbnYwDbClKuOKzbdYk/hq7S8
	xDYyRZmol9q4O6etTtd2i8f5dpGkNYPX+czaVe2X+OjucRd5Ydas7SqGG7eLaC3KvkIpwkCVuUXs1
	h3U=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXiQh-00000000222-1AKt;
	Sun, 29 Nov 2026 17:11:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xXiQf-0000000021o-28dA for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 17:11:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=MeGNHMIbvbinucADLQ6RU1EOjP6zMQgIHzGg8Jmjphc=; b=I
 PxaoOACt2G5iGhFh4fqqw0+a16zSdFsu42PRdQKWrrR402fMFLlw2tINMUimD3mkWlXktTbSsxbEb
 2Ks8Zl+YG68dTs//NqnSNQtXH5RJrfHxuGM95fAbqHlP4Guaio6cWK8kWwcewd09W4SGEH8Us5MGx
 WjoUPGtwBkZpIMiM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MeGNHMIbvbinucADLQ6RU1EOjP6zMQgIHzGg8Jmjphc=; b=H6yMdO445bGhEFSBpHgg+PSkLx
 dJE055zZ7o7VRyeBhtgTxHpIOjQF7+wddQJeMvcXBDdu1R2UjqEMBPytoacU8NOdf4+H5hf7+cqNb
 IhJTJsSGPCT26feJaYutnVzAz9iRnNPu8XerhQJB9V3etboof+JvS9Uv+hyRpxbpZUvI=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXiQe-000000004X7-2Sol for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 17:11:09 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6ATHB2PE093284;
 Sun, 29 Nov 2026 18:11:02 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6ATHB14f093283;
 Sun, 29 Nov 2026 18:11:01 +0100 (CET) (envelope-from gert)
Date: Sun, 29 Nov 2026 18:11:01 +0100 (CET)
Message-Id: <202611291711.6ATHB14f093283@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261127181217.25083-1-gert@greenie.muc.de>
References: <20261127181217.25083-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xXiQe-000000004X7-2Sol
Subject: [Openvpn-devel] [PATCH applied] Re: pkcs11_openssl: free the BIO in
 pkcs11_certificate_serial()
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

"man BIO_new()" agrees that a BIO_free() is in order...

So it's a memleak, and bugfixes go to 2.7 :-) - test compiled the 2.7
branch, and actually tested on a macOS build with a nitrokey.

Your patch has been applied to the master and release/2.7 branch.

commit 3d29d28b0578daad8f2adf5dfb5d8d138e31bc3a (master)
commit eec6b7513e0481ebe25d1b1a44cf1e2f54f452e8 (release/2.7)
Author: Razvan Cojocaru
Date:   Fri Nov 27 19:12:12 2026 +0100

     pkcs11_openssl: free the BIO in pkcs11_certificate_serial()

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2364
     Message-Id: <20261127181217.25083-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42094.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
