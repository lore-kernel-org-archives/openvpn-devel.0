Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B8DD606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 12:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BPVrzbAK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Jgru5ytW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=V8NMjjGN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fsgi4ljwsKz8OGUI4xOb/eAm82T+EZwNJnbHLbfT24A=; b=BPVrzbAKzLMIs6
	MWOvrq4spoM/+Szvb+CWyvvaJGUilK2atxhyvgS8C+0Nbgv0iNEvpTl76GH1Rre6i9PsWcpXh+6oT
	U/I5euSNM2gbGLeI2qo7RQrTYaf5ekFJMBgOfrrf6umenagYryw8y9oWzB4cLTTxWMHA3DJehA01p
	DXc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhnAa-000000003n1-2O2d;
	Sun, 27 Dec 2026 12:16:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xhnAY-000000003mt-2Wbt for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 12:16:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=WAZS2PfBUNkBhPT9fkr9/GxLdqtc3czFDcaLTHdpVxM=; b=J
 gru5ytWDkMFWem+V3TlOnYLI32Knc0j+0GrmoQShnmFtk7e/YAQTvJnnM0FbOCx/wBOIcaCH5iyzA
 PCSTKV8AZg1Qbbrxj7V3JxOsTk92g7ilWxsl+MxLivg1J33vMaO5dIz8t8VK+l5FDIP/oVIQNplaz
 okpdxGknNmPqmwNA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WAZS2PfBUNkBhPT9fkr9/GxLdqtc3czFDcaLTHdpVxM=; b=V8NMjjGNgrhe1xebRh8r3mhVDd
 JfXkQMa1ATAo8f95IR2cAxfG3lc9nACRf8D7o1NdCwm4whap5XBBojO/G7j/CsmlQ6NoeARydiy2q
 j43mK3+0n8EAQDgE4NfISv8suslCZ88CxYL+vsXBmxvF5VTP0ryzK2W/PuEjL8fjGdnI=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xhnAX-000000003Gd-1p4x for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 12:16:10 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BRCG2Kh009257;
 Sun, 27 Dec 2026 13:16:02 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BRCG2o3009256;
 Sun, 27 Dec 2026 13:16:02 +0100 (CET) (envelope-from gert)
Date: Sun, 27 Dec 2026 13:16:02 +0100 (CET)
Message-Id: <202612271216.6BRCG2o3009256@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Arne Schwabe <arne@rfc2549.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261225154707.27342-1-gert@greenie.muc.de>
References: <20261225154707.27342-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xhnAX-000000003Gd-1p4x
Subject: [Openvpn-devel] [PATCH applied] Re: Do not allow compress migrate
 to be pushed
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Your patch has been applied to the master and release/2.7 branch (bugfix).

commit 9b6d2e120e2d6fe0b5d5d6f292fb31c48005992f (master)
commit fc3f553dd7115d5f7e5115925b6d33bd4b5c6c54 (release/2.7)
Author: Arne Schwabe
Date:   Fri Dec 25 16:47:01 2026 +0100

     Do not allow compress migrate to be pushed

     Signed-off-by: Arne Schwabe <arne@rfc2549.org>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2478
     Message-Id: <20261225154707.27342-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42923.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
