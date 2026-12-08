Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD4F606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nUHh90AQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IYyPeQLY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WQgHFTG+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9cfKZ+2MlDPUHTIJkvokzO8HqXIPDziPi80GImPiSMM=; b=nUHh90AQ5Jwwmo
	sk1BMBYIUjdmrB9vaWTDpCQjv8wZimOkXZ7p/xJxpachuXXuD6SWHASqDH8vpkdNw0jNnltewWwde
	v3pJZOJUOwQdBQI5z475NfS92Wst6r1aJJGZ/8rzWcdByGsOdDhiz9ElSyfHC9lz8USs3vcjJ9/Eg
	pxk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xar1R-0000000084E-436W;
	Tue, 08 Dec 2026 08:58:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xar15-0000000083T-3aLd for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:57:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=M40Rp/bZXiUWuCR67lAgD9Dx9jj7kyhMgng4UMgoHJo=; b=I
 YyPeQLYNZ7xA7kiOhFBXL96Z25fRV8JGNGdlkBO/0nGLKAr3Y1dTlUwTzVqppCYCYLF5g3C9PQrdi
 9TeDriK1SLuNw5KKzFVb+yzUg8dwMUkXCovMCOMGS5TgEDIUWzTnAAnyo15XRIlpJiebAbYfrPTLB
 5Fbm/OL2H3C6kMtY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M40Rp/bZXiUWuCR67lAgD9Dx9jj7kyhMgng4UMgoHJo=; b=WQgHFTG+n2Tr1ySdb7uYK+Pir1
 4bdcrZPZ3sqqWhWfSApgQ10Wdu6FRoLVCd1/VhBL2fG53edk7nxMhS5WhnUADDNqicCWN5vVrbF8X
 1wjgJwsS2GwkgSw8BSHSp7kArbJdgpjW2EbYIbpf89TYbS+gjHiDBvYm21c6kcTj5Fzc=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xar0z-000000004yd-3VBa for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:57:39 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B88vNfU027584;
 Tue, 8 Dec 2026 09:57:23 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B88vNMt027583;
 Tue, 8 Dec 2026 09:57:23 +0100 (CET) (envelope-from gert)
Date: Tue, 8 Dec 2026 09:57:23 +0100 (CET)
Message-Id: <202612080857.6B88vNMt027583@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261207215220.23294-1-gert@greenie.muc.de>
References: <20261207215220.23294-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xar0z-000000004yd-3VBa
Subject: [Openvpn-devel] [PATCH applied] Re: Avoid sign conversion warnings
 related to FD_* in musl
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As the commit message states, this is not pretty... but nothing we can
do about libc versions making strange decisions.

I find the context of the fdmisc.h patch interesting...

 #undef FD_SET /* prevent direct use of FD_SET() */

.. so maybe we need to add openvpn_fd_clr() and _isset() for symmetry?
But not today.

Integer cleanup with no actual bugs being found = master only.


mail-archive.com claims this mail does not exist, so linking Lore...

Your patch has been applied to the master branch.

commit 858717291a17f24f5d59d641d510e177b4762ff7
Author: Frank Lichtenheld
Date:   Mon Dec 7 22:52:15 2026 +0100

     Avoid sign conversion warnings related to FD_* in musl

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2390
     Message-Id: <20261207215220.23294-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261207215220.23294-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
