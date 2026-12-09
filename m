Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1161B606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=T7gj11Ac;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iWuM950e;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FGtZCrX6;
	dkim=neutral header.d=unstable.cc header.i=@unstable.cc header.a=rsa-sha256 header.s=MBO0001 header.b=hN3X4gfh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HriC85Us05tS7UoY1AsJ/BASNykEjEwsT9jYEJ48vkE=; b=T7gj11Acvtaovy
	981ANH+/6X1BdbQfcfC9fStCJ+HiwgX97tNQnalHaMjwl5+hkA53qKX5OeH07DbrbhZTezNgjeepU
	ZUSuOZlHqyZ30nhVzr7wrwefJ5QiUDs4RZlT99FLcFzo24BxzEEKFi94wG44vsgBh9l3wgWL5PkhD
	NyE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbPkN-0000000037B-06l5;
	Wed, 09 Dec 2026 22:02:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <a@unstable.cc>) id 1xbPkJ-0000000036i-1Deo
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 22:02:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :References:In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jc01HZG4gH4H5fajK6Mjq7C32mNMDt6GfBv2vOHiUjw=; b=iWuM950e/dlyo5kROFKyCvkLOw
 kYIaoU1hOCRIHXTq63w6bsT9f0CG/V/4dkfPDMhG8rvXklmP+xsYHf+GIhuNBP4GdS6tLVqfwhN1o
 uu+EeFCAuCVFC2NY/GB+Nxes03PqyP46RkbFH1AgqS0NHALtN4J3vNy/7ONVOpRdhGNo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jc01HZG4gH4H5fajK6Mjq7C32mNMDt6GfBv2vOHiUjw=; b=FGtZCrX6yOIWxSPSOgerpbqW60
 W2yPF//BFWbxFsDNlN1O8AfwFksA95fbwTchnjaY/x2ETp3bD8zCzkgxIll4omVhkah/r5I6FJig0
 VS1iLJwOUWh9xmddyFuMBzYr7k3MXEugKbr04QB+c+Bvr60GZgtDKARYhzt5XlJJdcYY=;
Received: from mout-p-103.mailbox.org ([80.241.56.161])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbPkH-000000007Xp-0sAy for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 22:02:43 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jl8vs1ZRnzKmXt;
 Wed, 09 Dec 2026 23:02:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unstable.cc; s=MBO0001;
 t=1796853753;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jc01HZG4gH4H5fajK6Mjq7C32mNMDt6GfBv2vOHiUjw=;
 b=hN3X4gfhwNX0NJPLlosY/d60tkeoeUxEMDU23rho54C9pRjEGyOeyH8L5m+iCQ1gOFl83L
 X8EHGG62IGudAKQXmz49jNe21XjxkgF0qgczgvu7gaFVSIVqNTVyshOvvAGdeHOXuclVog
 Q7jhpt4YEKu8iLKKxlKBQsYdLWW6IwmMUM6ENhWBGiE4dv5dR3d9crJiG0hLLBgxz9sKuB
 S1WqZ62mmZKbeP3AAIwEiYb4IWN80Z6sd2iaPxJ+mhPMFFG1f6b7aE/TXy8Kn9u7aCGzcB
 rFWvgXMBPb5gGVqgYwj4FbpszFMsgo7DSBJL58DbEUA4e6zZCeyyQlkndz9QEA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of a@unstable.cc designates
 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=a@unstable.cc
From: Antonio Quartulli <a@unstable.cc>
To: openvpn-devel@lists.sourceforge.net,
 Antonio Quartulli <antonio@mandelbit.com>
Date: Wed,  9 Dec 2026 23:02:31 +0100
Message-ID: <179685371543.3274716.18271479881638788878.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125135652.1805444-1-a@unstable.cc>
References: <20261125135652.1805444-1-a@unstable.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jl8vs1ZRnzKmXt
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbPkH-000000007Xp-0sAy
Subject: Re: [Openvpn-devel] [PATCH ovpn net v5] ovpn: avoid nesting TCP
 transport socket locks
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 14:56:52 +0100, Antonio Quartulli wrote:
> A TCP transport socket may transmit while its spinlock is held, e.g. in
> ovpn_tcp_send_skb(), ovpn_tcp_release() or the TCP RX/timer paths. If
> the outer packet is routed into an ovpn interface, ovpn_tcp_send_skb()
> takes the spinlock of the selected peer's socket while the first one is
> still held. This deadlocks when it is the same socket or when two peers
> are routed through each other.
> 
> [...]

Applied, thanks!

[1/1] ovpn: avoid nesting TCP transport socket locks
      commit: 51141234d3dd5a338b8f3967d10ba454e02bd82b

Best regards,
-- 
Antonio Quartulli <a@unstable.cc>


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
