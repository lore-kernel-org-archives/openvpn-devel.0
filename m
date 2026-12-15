Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E55606A33D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UAscagTO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EXnlRDj2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DuAIgjro
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IHDZVT+qqWG5Ycx+uTR4qXYJxAi873OqNgjziVtFE4E=; b=UAscagTO/lh9e/
	GwGSVD4k1Lxw+c0y5tm267jF3zELd0keDkq+g4WV4TjjqW1d8gr4dra9iLzbxFpnCoThLOIGb6Tlx
	ORABwtAYVjY3IOTcUAeUFJwOKy3ujULGCxsNS7tJa/RG6AS0qVzDp1Nr4TvwtfqNzX/jdQTSfkBa2
	Ni0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdZEf-000000007Sb-3VDd;
	Tue, 15 Dec 2026 20:34:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xdZEe-000000007SL-2jeL for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:34:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=xFecwjvXSY+VwXA6spOUj47rI3wrQTjz+b2bsWUECXM=; b=E
 XnlRDj2SmCES18O2iLJzwcE8JIIR5E1CuYS6wxFf/yle54bevtgSoSKuoZc3hbdx5HTAcpLqxRzBA
 wNlSxrRWazMjZ0t3dOmHLis1Tkrd1CJAmUF2hp8p/uF2QLXhmw8bkbO/F0UrseR7RWtDDYXLoXWi5
 OaZgz480IzZp+1IE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xFecwjvXSY+VwXA6spOUj47rI3wrQTjz+b2bsWUECXM=; b=DuAIgjroJLvLC3gaewLuSvCc9Z
 KBwPLyArextRvDuzTZZb8Sps7AiimdW19yjmnFFjHMxb0chOy1QWM7FS3jRf5HrV3vDoJy++J1EwZ
 gNlCuH8ZdKqwPqTsSvbG9U8zcocfkxE7XJacj80FxBgPKwvW+xt/5ffCeT6dOUStCvS4=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdZEc-000000006XR-440P for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:34:56 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BFKYlM6080672;
 Tue, 15 Dec 2026 21:34:47 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BFKYlXk080671;
 Tue, 15 Dec 2026 21:34:47 +0100 (CET) (envelope-from gert)
Date: Tue, 15 Dec 2026 21:34:47 +0100 (CET)
Message-Id: <202612152034.6BFKYlXk080671@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Aravind O R <aravindor@gmail.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261215170143.21510-1-gert@greenie.muc.de>
References: <20261215170143.21510-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xdZEc-000000006XR-440P
Subject: [Openvpn-devel] [PATCH applied] Re: CMake: add compiler and linker
 hardening flags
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

Have not tested this further, BB uses cmake more than I do and
so does Frank :-)

Your patch has been applied to the master branch.

commit cb784691fff4309b024e63098da22202d2c04a11
Author: Aravind O R
Date:   Tue Dec 15 18:01:38 2026 +0100

     CMake: add compiler and linker hardening flags

     Signed-off-by: Aravind O R <aravindor@gmail.com>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2426
     Message-Id: <20261215170143.21510-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42716.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
