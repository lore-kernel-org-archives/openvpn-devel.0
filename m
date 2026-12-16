Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A412606A33F
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jY8+u53q;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iK33kenP;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=N2qKqo1w;
	dkim=neutral header.d=lichtenheld.com header.i=@lichtenheld.com header.a=rsa-sha256 header.s=MBO0001 header.b=xik1Jkrx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:To:From:Date:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=F79qEa2vx3Fr3axOl4grD68NcIFHQuI9tOADHEYjhjU=; b=jY8+u53qdRpZ/as+CZ9Y/gMtpw
	SRbB38+oqRk06eXiusDgX3K6CkCNnvlgo4bP4FtcxFtKzg5kd464vsLsT7VUvHPyq+qRbzcUlc92u
	GGdf6+toFVBoS4HpMWBGYV436DBM3ELodZgrULhDfmc0iwGvuYiQoyaFtddFZpXg6DK4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdveX-000000002N2-2Flz;
	Wed, 16 Dec 2026 20:31:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <frank@lichtenheld.com>) id 1xdveU-000000002Me-2ANo;
 Wed, 16 Dec 2026 20:31:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:MIME-Version:Message-ID:Subject:To:
 From:Date:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YhzhjoUpTGk8eNih24N3D+a0BGKiyq4iIAAdUO6BBGg=; b=iK33kenPjj0JljoEK15XSWIkP1
 SXqLnyi0DPuBY6tmakWqL2GQpxCTU1wAmiP8jd2Cr3QFHyQUFlwsqvsbWBNgCmv+qHgzWa8BMU1rb
 50xOsg0STi6gXEWmstd3Ek/M24V7/TNVK1twO5JyzMc2If3VmmvCltU/is6HCi/XOvD0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:MIME-Version:Message-ID:Subject:To:From:Date:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YhzhjoUpTGk8eNih24N3D+a0BGKiyq4iIAAdUO6BBGg=; b=N2qKqo1wR1PLOWkIYCg907ZIxp
 IsEIaAqoRUIKN/oUFAgFCzy8J/+HTqeeycqEQagsRc+HxkhwZlGp5QnJNxsv+6wUwHUKLk/n+vTkY
 MEzpFheIazPi0PpWRBr9dgFhJkpJW+bCNecD3D6MD76U3/USyouETAZB7gzFMSQr/yDQ=;
Received: from mout-p-201.mailbox.org ([80.241.56.171])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdveT-000000001v9-1xLM; Wed, 16 Dec 2026 20:31:06 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jqQXx0jFvzMlt0;
 Wed, 16 Dec 2026 21:30:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lichtenheld.com;
 s=MBO0001; t=1797453057;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type;
 bh=YhzhjoUpTGk8eNih24N3D+a0BGKiyq4iIAAdUO6BBGg=;
 b=xik1JkrxzsWsC2ly9ySXFMnHjQdR3NIAJRRr4IEnYHeZTTgmX0OSDTNaYSz5DB4Pj07Gxe
 pjQWv/i6hBy8y8EiDQreMEtmq5OKIXq7epy3CgVYjPjFe695LiOVychTFPi0nkW5leNXWt
 oSGoPmXE1sfvlLejpZqJb16gcYdiNxeFbLEgzHwB/0A3882oie9uKjcOyRmmX8BbqfVwmd
 VfAjBvTzzXaBo6gaoIcu6neSxCcO8m/QVQsHdHwd3bxCwU0Nn2vNYRz3wNiWPR3A/YsahN
 Gg40/Lff/lYFKUbOY6OwtyRdJaAQ7tByB2SJj0ySQIu3Qx7wSk2Zoc/iXF4szg==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of frank@lichtenheld.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=frank@lichtenheld.com
Date: Wed, 16 Dec 2026 21:30:54 +0100
From: Frank Lichtenheld <frank@lichtenheld.com>
To: Openvpn-announce@lists.sourceforge.net,
 Openvpn-devel@lists.sourceforge.net, Openvpn-users@lists.sourceforge.net
Message-ID: <ayL0_sAxZeVplCwl@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-Rspamd-Queue-Id: 4jqQXx0jFvzMlt0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdveT-000000001v9-1xLM
Subject: [Openvpn-devel] OpenVPN 2.6.24 released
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OpenVPN community project team is proud to release OpenVPN 2.6.24. This is a 
bugfix release fixing several security issues.

Security fixes:

* avoid crash bug on sufficiently-malformed incoming UDP packets (CVE-2026-142094). 
  Those could be sent from hosts on the same link as an OpenVPN server, or by 
  authenticated TAP VPN clients through the tunnel.

  (Issue found & fix provided by Razvan Cojocaru)

* avoid CPU starvation bug in TLS handshake on mbedTLS builds when receiving 
  oversized certificates (CVE-2026-135412).

  (Issue reported by Arturs Parker and Jim Biniyaz, ResilientX Security)

* socket_util: check the address family in addrlist_match()

  This could lead to a stack over-read in certain conditions, but no malicious 
  effects could be achieved.

* Check for NULL-Bytes in certificate subjects - refuse all such certificates now as 
  "invalid" (CVE-2026-84790).

  (Bug reported by Vivek Parikh)

Bug fixes:

* check_file_access: fix --extra-certs access check

* tls_crypt: append cipher final output at buffer end (more a safeguard than a real 
  bugfix)

More details can be found in the Changes document:

<https://github.com/OpenVPN/openvpn/blob/v2.6.24/Changes.rst>

Source code can be downloaded from our download page:

<https://community.openvpn.net/Downloads#openvpn-2624-released-16-december-2026>

A few notes on the 2.6.x support status:

Due to limited support capacity for older releases the OpenVPN community doesn't 
generally provide Windows installers or Linux packages for current 2.6.x releases.

If you still rely on 2.6.x we recommend you follow the release/2.6 branch in Git and 
do not wait for official release tags. We will generally backport fixes from 2.7.x 
as soon as possible but only tag a new release when a few fixes have accumulated. 
Only selected fixes will be backported.

Regards,
-- 
  Frank Lichtenheld


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
