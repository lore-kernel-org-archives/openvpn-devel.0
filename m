Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7775F606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Zro8ntkH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bIsy0XgD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NY/tXm+V;
	dkim=neutral header.d=lichtenheld.com header.i=@lichtenheld.com header.a=rsa-sha256 header.s=MBO0001 header.b=f/b941Bv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:To:From:Date:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=gOBfUzix8QgUIR4mfhFHzFCPNR2GrNJ+cLTr746QqqI=; b=Zro8ntkHUxkHm5fpFscH8+qYU+
	BzgONCQaFlJQICpHviZ7jomA25X7jUmbzOjmwoRM9VH3fgbDccdJGcc5ng9VV8GcR8Vv8zoycgFt4
	dcO43KZXXoxA1gBrGnHnhmskTlKkQ9QfqA9CZKj5awIqhn3E+zJC4yF/3Mz1rpSW3u+I=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7mI-000000007VH-4BtX;
	Thu, 03 Dec 2026 14:27:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <frank@lichtenheld.com>) id 1xZ7mG-000000007V2-0t8v;
 Thu, 03 Dec 2026 14:27:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:MIME-Version:Message-ID:Subject:To:
 From:Date:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=It40C4PSXqIi2CSO1kPGTeBoTozt5YDdO89XG5k3RZY=; b=bIsy0XgDPePoJwLPgSptioWgJ8
 VmOsgjwZyo/mRWHu4clvezOPP/sNjrHaZC9bU/Lq06M/l/gImWRP3ddfFlJlnFpo5m32IHO0PjIX3
 aiPJMkph2ZwwatqxP2jJoL6gprrs1iixeZNhVUC/WxyTGY5VIjgN0zKDGnQDcAhPJsLw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:MIME-Version:Message-ID:Subject:To:From:Date:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=It40C4PSXqIi2CSO1kPGTeBoTozt5YDdO89XG5k3RZY=; b=NY/tXm+V8zZHWS1vsaEQHPHc13
 zzIwSyrQaZBBB+oXMSN9J+2xgf97I82aDEhqvmAW6w8Ycg6Ne19KgvByXuPiKT5UV6ZWi//H69qbs
 Ib5hVcOIQTuRh201vlocBFMqNuh+SQbgzDRTSCqH+30dIbo5yaxmfJo2llCFtIbXnWIA=;
Received: from mout-p-201.mailbox.org ([80.241.56.171])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZ7mC-000000003SN-3F3X; Thu, 03 Dec 2026 14:27:15 +0000
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jgH542JvdzMkr7;
 Thu, 03 Dec 2026 15:27:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lichtenheld.com;
 s=MBO0001; t=1796308024;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type;
 bh=It40C4PSXqIi2CSO1kPGTeBoTozt5YDdO89XG5k3RZY=;
 b=f/b941Bv7jvAQcTSwnzXzwuqfE1yCpwIgR684Odls6s9S7mglU/RVx4wuFm3o7o/q/NK9j
 bUrJn06IiMDY/SFVAyTaVFRdENzdBruWmq+UvJoEGFqqIV4lc8oNoC//hvQMpw9PXeW/Sg
 Nmt65Q5kMREuE50MMvWW+3aCJLRJHZDXwf9TIltQrf1jrH3YfFmz4sdyrJIGhMAGDIucyV
 06ICdbGGFCpgzqmw7bFkINeQpgVI45koUYlej1icTYUie96PecCtIUa1KSFcz6CH45BxY3
 V4O1Pz//7oT2RINPEnDJu+9tsXp7K79pdDp6NmgYtenzdNMU8zzOSAVYKXbZtA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of frank@lichtenheld.com designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=frank@lichtenheld.com
Date: Thu, 3 Dec 2026 15:27:02 +0100
From: Frank Lichtenheld <frank@lichtenheld.com>
To: Openvpn-announce@lists.sourceforge.net,
 Openvpn-devel@lists.sourceforge.net, Openvpn-users@lists.sourceforge.net
Message-ID: <axF8Nuv56CpV8kM_@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-Rspamd-Queue-Id: 4jgH542JvdzMkr7
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xZ7mC-000000003SN-3F3X
Subject: [Openvpn-devel] OpenVPN 2.7.10 released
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OpenVPN community project team is proud to release OpenVPN 2.7.10. This is a 
bugfix release fixing several security issues.

Security fixes:

* avoid crash bug on sufficiently-malformed incoming UDP packets (CVE-2026-142094). 
  Those could be sent from hosts on the same link as an OpenVPN server, or by 
  authenticated TAP VPN clients through the tunnel.
  (Issue found & fix provided by Razvan Cojocaru)
* avoid CPU starvation bug in TLS handshake on mbedTLS builds when receiving 
  oversized certificates (CVE-2026-135412).
  (Issue reported by Arturs Parker and Jim Biniyaz, ResilientX Security)
* harden DNS config mechanism (--dns-updown + runner) on Non-Windows- Platforms 
  mechanisms against abuse (CVE-2026-142125)
  (Issue reported by a number of security researchers: Paul Jenkins, Deri Haerudi, 
  Bhabani Sankar Das)

Bug fixes:

* multi: don't let compression corrupt queued broadcast packets
  Some compression modes modified the outgoing packet in-place, and for multicast 
  packets that meant "after the first outgoing send, all further packets were 
  broken" (GH OpenVPN/openvpn#461)
* tapctl: don't crash on missing or oversized argument to --hwid
* dco: fix handling of "status" command on the management-interface during a 
  reconnect with no active c2.tls_multi. In some circumstances it would just return 
  "nothing" (confusing management clients), in other circumstances it could trigger 
  an ASSERT() in dco_freebsd.c, or a NULL-pointer crash in dco_linux.c (GH 
  OpenVPN/openvpn#1146).
* clinat: locate the TCP/UDP header via the IP header length (fixing client-nat for 
  IP packets with IP options set)
* win32: options: let the interactive service add routes again
  Up to 2.7.8, openvpn.exe would ignore --route-method <anything> when being run 
  from service, so it did no harm. With 2.7.9, argument ordering was changed, 
  leading to client connection failures if --route-method is in the config (GH 
  OpenVPN/openvpn#1151)
* socket_util: check the address family in addrlist_match()
  This could lead to a stack over-read in certain conditions, but no malicious 
  effects could be achieved.
* ssl_openssl: don't log inline CRL contents
  An inline <crl-verify> config would log the wrong string, ending up with the full 
  CRL in the log, not just the name / <<inline>> tag
* route: initialize the table of block-local routes
  Such routes could end up in a non-default routing table on Linux with SITNL.

User-visible Changes / New features:

* incoming certificates with a serial number that is longer than 40 bytes are now 
  always rejected (CVE-2026-135412 fix, see above) - this is unlikely to have 
  negative effects, as RFC5280 forbids "more than 20" already.
* implement multi-line responses for pkcs11-id commands, bringing those in line with 
  the normal command/response/status protocol. Only activated for management-clients 
  that use "version 7" management.
* multi: raise the open files limit for --max-clients
  On a TCP server that has a --max-clients setting above the number of allowed file 
  descriptors (one FD needed per client), at some point FDs would run out and 
  accept() starts to fail. This change checks the limits set and tries raising the 
  system limit. If that's not possible, clearly log the problem. (GH 
  OpenVPN/openvpn#1148)
* ssl_verify: remove script temp files on all exit paths
* manage: fix "cr-response" typo in unsupported command error
* sitnl: clear inet_address_t locals with CLEAR()
  (zero-initializing unions in C with "union x = {0}" will not clear the full 
  memory, just the first member, leading to issues with IPv6 routes)
* reflect_filter: initialise warning_displayed in the rate limiter
* comp: use the wire byte when escaping v2 uncompressed packets
  This would lead to broken packets starting with 0x50 on stub-v2 and lz4-v2 
  compression (triggerable in TAP mode with MAC destinations starting with 0x50)

More details can be found in the Changes document:

<https://github.com/OpenVPN/openvpn/blob/v2.7.10/Changes.md>

Source code and Windows installers can be downloaded from our download page:

<https://openvpn.net/community/>

Packages for Debian, Ubuntu, Fedora, RHEL, and openSUSE are available in the various 
official Community repositories:

<https://community.openvpn.net/Pages/OpenVPN%20software%20repos>

Kind regards,
-- 
  Frank Lichtenheld


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
