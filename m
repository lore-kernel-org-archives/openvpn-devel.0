Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86762606A331
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EhYP7UDF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=e2wMHzlS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mm2AJ0Sr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=us0xe7Rr9E2E7rAJ4ItEOe6XBIP83qrLgO8PKBDHPZ0=; b=EhYP7UDFrK/acV
	3YzArXgJeE1B23IC5RA1zBRaDEv5ZYXaPUB4LjP4tbI38/8yjx7h0PBovct4zmGUN04ixr1lLa26s
	e4ke3KpZIJOeV/za2CSH+rpkAhY0TlS4StSBHBNDlJoJoPF/Ymy2VTvKPey71AoW10E7rHHrB5mXR
	gAs=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc2nY-000000002T9-3D3S;
	Fri, 11 Dec 2026 15:44:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xc2nK-000000002Rw-0VtH for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:44:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=1EVRhVnBa0FAOcHpYTAx3wKrJHI3B60UsXmTgIY0uAk=; b=e
 2wMHzlS2Hl0SMX0uO19MHP8e+VfDSIDeBfMgNJ+NVBnjyRuRsSX0F3IgKcl/LoPuDojzfvVqI24bh
 aajnGUfhqPvUJ+IN87VcjsvtEYZV3/8sIqDLtcB28jsEl99EcbzyVXXMdO3K2Y7CNxI77JA0bfR5j
 cBN5Tps7K6LZWY90=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1EVRhVnBa0FAOcHpYTAx3wKrJHI3B60UsXmTgIY0uAk=; b=mm2AJ0SrV95lByFbxgq7An/aYF
 YPT6XAhTSpVWY65tt9u7kZoBMLomTuXevTUwIh8cqKxz7/RnBwblOisiSelKkv5Ab9B2rSRq8uBmB
 vxDF6E2t6YKaqMsEYbP4d25XANTskrfCcPIeLA+kV43J1lxLNX5Va08i8cBD2rdK0tXA=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xc2nH-000000005Ks-0KIz for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:44:26 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BBFi8Pi095255;
 Fri, 11 Dec 2026 16:44:08 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BBFi8lW095254;
 Fri, 11 Dec 2026 16:44:08 +0100 (CET) (envelope-from gert)
Date: Fri, 11 Dec 2026 16:44:08 +0100 (CET)
Message-Id: <202612111544.6BBFi8lW095254@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261207215143.23214-1-gert@greenie.muc.de>
References: <20261207215143.23214-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xc2nH-000000005Ks-0KIz
Subject: [Openvpn-devel] [PATCH applied] Re: event: Avoid sign conversion
 warnings related to ALLOC_ARRAY_CLEAR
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With 2392 in place, this is now "all green" in GHA as well, and another
two(!) sets of #pragma gone :-) - the change itself is straightforward.

I guess one could have changed the type of wes->capacity instead, but
this looks like "right after we'd get all the warnings for comparing
things to wes->capacity"...

Your patch has been applied to the master branch.

commit 21fa5667101956f4d18bd837ecdcb8a1ab0e1e67
Author: Frank Lichtenheld
Date:   Mon Dec 7 22:51:37 2026 +0100

     event: Avoid sign conversion warnings related to ALLOC_ARRAY_CLEAR

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2393
     Message-Id: <20261207215143.23214-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42544.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
