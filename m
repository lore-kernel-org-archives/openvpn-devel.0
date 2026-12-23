Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865DB606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YJg4yxHC;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fDJDtcd0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fQObZyF9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MLwXHoMdh3liXYCKgIW6ePye5PBZI0IAMIB8zSJdvWc=; b=YJg4yxHCNOjbYI
	boSshWqtNhxZfnpLYaJTpucTZbg4ui8gwlldxZdK7/49JVpZXIGet5ESkZeCoccHc+tZSrnZwFPkS
	kYgRjuQcxl2qjVIrHwjvZsifqY5L5lApNX/zIDD3n7IB9Iln26A8poczPx/piro6haVSY7zO1dmlT
	uoA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgKke-000000007Sj-1Qg8;
	Wed, 23 Dec 2026 11:43:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xgKkU-000000007SX-0MPM for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:43:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=gJjsIlL4hzZtEXLbjF9z5rRLSadGN/e8KpmRo7FF9eE=; b=f
 DJDtcd0OetffUlQ9STfa2ZsztHmZQaasmBhIPYb3nuWQ9BERMwPAS75aiGPlO8hN/OybZwNDuwkVM
 xap7TICMMx1O4XHMQmCr+fc1tPrntMAE1feqP3ganihs3psXWZZGa/Xq1LeunivOcTCyZC3dmSv4j
 iZsxNRIYLfsiukHg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gJjsIlL4hzZtEXLbjF9z5rRLSadGN/e8KpmRo7FF9eE=; b=fQObZyF95cHuf622piZHtPhMVi
 IKRpmZAuNhYtNDalM1S5E2U9iO7F024+/40+r1iOa1SkaNDk1QpfTqGIH9xNrMcRRtPvQmWp+F5eK
 CBXSc7RGhKEhTw89LA3nDzmkkgE95nYbeOXHEE4RKumkjQAHMJjLKG/PdqhgxZybVdLM=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgKkS-000000002Br-0DE6 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:43:14 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BNBh4HE032521;
 Wed, 23 Dec 2026 12:43:04 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BNBh4UZ032520;
 Wed, 23 Dec 2026 12:43:04 +0100 (CET) (envelope-from gert)
Date: Wed, 23 Dec 2026 12:43:04 +0100 (CET)
Message-Id: <202612231143.6BNBh4UZ032520@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Hansaem Wi <hansaemw@gmail.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261223071520.9852-1-gert@greenie.muc.de>
References: <20261223071520.9852-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xgKkS-000000002Br-0DE6
Subject: [Openvpn-devel] [PATCH applied] Re: env_set: Clear the temporary
 copies of an env value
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for your patch, and thanks for patiently working with me to
form this into code that is nicer to maintain long-term ("less casts
means less tokens for a reader to understand, and also safeguards
against actual type mistakes").  Since Razvan is on well-earned
vacation, +2 from me (basing on his initial review, of course), and
also "BB all green".

Your patch has been applied to the master branch.

commit 68a0fbae48a64a2efed6f555162e7f8fcc3ec879
Author: Hansaem Wi
Date:   Wed Dec 23 08:15:15 2026 +0100

     env_set: Clear the temporary copies of an env value

     Signed-off-by: Hansaem Wi <hansaemw@gmail.com>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2449
     Message-Id: <20261223071520.9852-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261223071520.9852-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
