Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F83606A322
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Mhwhra/h;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CF93RIzC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=C6s74k3E;
	dkim=neutral header.d=unstable.cc header.i=@unstable.cc header.a=rsa-sha256 header.s=MBO0001 header.b=ag9J8me2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:References:To:From:MIME-Version:Date:Message-ID:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/hCEpO7mpg3mQWpSV+PGtVzWXPy2l8KOt5oXCuIgHGQ=; b=Mhwhra/hu0nVyu
	Up2fu6qnYBuwrWGUdM1aFQnupYaWKUTZK6RWIytzuqbTTpyQv5azk0J0XLc2//hNWJUf2NRdz1p73
	9tuJHIiIDLuAF5EPzgdt7KVpUCh7o/KkGqHR6tq5UvE3EdcmKq6AJhoJK1B0HETDi8xpFWgFr22PC
	5Z4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdOnr-000000000J8-1Izm;
	Tue, 15 Dec 2026 09:26:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <a@unstable.cc>) id 1xdOnl-000000000IK-0ZVG;
 Tue, 15 Dec 2026 09:26:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 References:To:From:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Vs/meeCZMOFFbK+kXsdLsCZaxMkhJFfSYS/evpqF/R0=; b=CF93RIzCNCA4qymse3vGYErORj
 1dP3xI89sRvfkD9XA3JyBXgBCA6uBkzoIURJo1moUkPmQhxbRjU4QsdZ2WVyolz3fHodm7VNAHkaI
 NXdAWfy3/OjfDAwZesxMn8kFuEXhx9yAa91xK5W4yWLpLu430+6qhLsz/fJB4sMUfq3o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:To:From:
 Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Vs/meeCZMOFFbK+kXsdLsCZaxMkhJFfSYS/evpqF/R0=; b=C6s74k3Epb4Qghc4Mpg4I+nzJV
 Brs+1BkXHr8QRM2y8XbZLuqzJV3g6JeDRjO9Add12X+D0brX7qTKcoMYG3+eHg3fknBscuJ9Z0VHY
 8h47ihpal2boaS/zLiCozq8vNd0V29MqCALAM+5meOpv4/rJ6gK+lWYgiFCQFYuDqcb0=;
Received: from mout-p-102.mailbox.org ([80.241.56.152])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdOni-000000004ID-09d5; Tue, 15 Dec 2026 09:26:29 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jpWrT70PJzKnC2;
 Tue, 15 Dec 2026 10:26:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unstable.cc; s=MBO0001;
 t=1797326778;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Vs/meeCZMOFFbK+kXsdLsCZaxMkhJFfSYS/evpqF/R0=;
 b=ag9J8me2zk7J0EMBrzxmnQW45XYKcDQEBmaC653XOi5nD6U5wukXJ1N8EbvmN6xLFKg6El
 kScurum5Xa/QHy+ozxPo88fMK3B/TgBWCdcwDclropXjf/C3y220i+0RHxMTMBlnRtgM4d
 9xE8d1v5/0iNkhxlfWyfqDXh6ivKK2WnHDenCWq9EbtYNe8e8FIydBiXfl1mr+/a5CP0Ki
 TPQp3NAmPkhbzcC9xxBulrNRGP9g7mlZwCL6bhItw9N8CEC9yhWTuH0noxG4Th467qFfdn
 QlzGD5nghXXhX53JaPnmtTa72TvIXJF3LoHodRqNmFOTw4iII2cFLsFcK9fKBg==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of a@unstable.cc designates
 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=a@unstable.cc
Message-ID: <059e2736-ce24-42db-9d9a-e94667b6c08d@unstable.cc>
Date: Tue, 15 Dec 2026 10:26:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Antonio Quartulli <a@unstable.cc>
To: openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 openvpn-users <openvpn-users@lists.sourceforge.net>
References: <cf67ba55-8980-4253-90d5-16dc3b5eb58a@unstable.cc>
Content-Language: en-US
In-Reply-To: <cf67ba55-8980-4253-90d5-16dc3b5eb58a@unstable.cc>
X-Rspamd-Queue-Id: 4jpWrT70PJzKnC2
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdOni-000000004ID-09d5
Subject: Re: [Openvpn-devel] [ANNOUNCE] Introducing uvpn and libdco: a
 post-quantum only, OpenVPN-compatible,
 mesh daemon and DCO library - testers wanted
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

FWIW, the repos have been moved to a different GitHub organisation: 
'microvpn'.

Therefore you can find the two (and more) projects at:

* https://github.com/microvpn/libdco
* https://github.com/microvpn/uvpn


Regards,


-- 
Antonio Quartulli



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
