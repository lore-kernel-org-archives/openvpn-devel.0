Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515AD606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=amzuiAcH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MBoaJzmu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kR3vShPX;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoMHGle3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=TE/HXifKRqn3DSAl5CuGB0MR31WIpdfXS4L3J+MmIPY=; b=amzuiAcH55LTW4GWS+jlB5Osv0
	Cr0vCbcxHib5ZpUJ6jVYG/kWvjvMtmalu1u9IJ3E2O2IGcRQx9a31mzTSnrEr8f/Pjfo5H3VWW3/h
	Ya1R/o/TmjLnJsjHclaHjyJcFdDbWprW5BmuB9ZxOLY6VXvvki7f9w/uO0AL3/pXILRc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdrOh-000000005d4-0Gro;
	Wed, 16 Dec 2026 15:58:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <kirthikaditya@gmail.com>) id 1xdrOe-000000005cw-3uK6
 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 15:58:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dBewP95SmJ9zmeMVRkkUz3zb8YGdR4ozRn8RA8j81Co=; b=MBoaJzmuzGQYv4U2S3b+5TglcN
 ET8RlX41AGPADaSXNfU7n5iztjoM2OlBBEH0ivr0MbjxM/IUCNlhp78mXCiQvyAqqslaCWs39zarQ
 dlOlVs4AFca0A5uywqVvlmZAEfHoqGqPuwz9jmsNF+qkZP8hrYqdmpJcIgRkA5PVk4Hw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dBewP95SmJ9zmeMVRkkUz3zb8YGdR4ozRn8RA8j81Co=; b=kR3vShPX+FVAUp65rGAHNQX1i7
 NtT2/MqMWxvNJDT9Gv2wfWCf5Q5TeccVATw389OzxHqLGR96dcg+pjdGPUbWjzhckAlHsbLfiQTtz
 gdecHNHHUA8AB2S/UwwYAOV62yiZpos2kE6VvNzI9p3G6jBU7OsSs8ABNxBGzhXuACBo=;
Received: from mail-pg1-f177.google.com ([209.85.215.177])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdrOe-000000003Z1-2EzA for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 15:58:28 +0000
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-ce1b6a65227so941798a12.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 07:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797436703; x=1798041503; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dBewP95SmJ9zmeMVRkkUz3zb8YGdR4ozRn8RA8j81Co=;
 b=JoMHGle35UB5pLD6TYks1Lgk4+jrgrQJ+eupLVmn2h6pGmcQzW0ZzjgmxNlmECn91N
 j2/ZY+luwYJWYpBBHsV/QspeTIeasqKWUS7Zy0e92EX8bbZH3mbIGvps5MFtgd/io5dz
 RPcQRiPJjIa0Rvb2/xqVZ8mDe1sTaEgfQW/4lAAHHyrlNkPDIkVHIzEhoRsRMbKskye7
 5ysrsgC9TpHjGYiNA7KVlLo1g+Vyh+pzPf573dDQ+F2RI/Um8Utc/D/nDdf/kpqClC+n
 9oicq0x+NNUJFZnRAjVzVdKjUYCpNUXZ/R3RSyoK1Yn+vf2Z8q1Ttkl4NVl6P6eFeweH
 sIFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436703; x=1798041503;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dBewP95SmJ9zmeMVRkkUz3zb8YGdR4ozRn8RA8j81Co=;
 b=RwCkALMZDq8OL/kxDD6xWGjeCjap6MEuz+oq1hh/5mX8WzLPmzz5fVfARleBBHPAzz
 c/nHIu9d2PCW2dvoLFGpXv2PsyFPQ36iHhgEpPfZHUt+UTQZ2jvY6D7bOjdiOsYillB7
 1JQIPF2PZzWLd6gzegN+3Tdyyaiu79Yo5mebPqahXTPJLkEhm8vOUMx/UyzQHuoWWs9C
 jOypo1O0P87tNueBQkARtzm9jag9H407y/L1cMC8qQG2smoLowrFjwMwJzM30UQGLxXu
 8p1hP5lsCjcD8e5zRdULxuFjLqPzMkkXgv/nB7V8akPQHaF1tbFC9BUGACqPIzjPWcvX
 Ysgw==
X-Gm-Message-State: AB4q+uGIp5gn0yPMcYxDlA9xuvtjH12211/n2aQBCIljzjvWhd3r0lqQ
 uYgStrY6TF1qPz8W1nynZSmbe27GTAOMybveY8uBGWNzrFwTHossRUTupaXMWg==
X-Gm-Gg: AZFdTZfLDvRrnpNiVLX3sjKIPSaoLjygSH6g6fUz0541diih3eN4F/tPCQxmR095dTg
 1S+TnuJ21Ont0HMzvxnzNEdPND7oC7BMPOjKebhrwOKBnKRb8AVBo6Hs19un/yQEP7BXv57WgBQ
 3493T4AgDbbOHb2Xfwchw02QjPY4I54DCggmolFAwTEnbNNZcl3MDLdFz9/Fj+wem+G8tXAnaES
 pPjq5iYm3aIzAOSFi0JivpZ55UsuTzkuEbsX/H6rShfHW545xMIWfa77w2KCKSyjO4OlSoh+udu
 m8Yw2NCVhP82ibAdR5SBTC1a0lGSLt+dk61MOx6oA5GOC5RTxTLI3jlChi8PFLuRaYV7LJ3vNzG
 /qczTTWNRhDn0ryKa4WJI24U0uiGu/NmHUVMEZ/2FBwbFlquOV2spb0dClkwDcrAGtLQcKijfMS
 TiHgHGASosp5VeLsP60ChtRZLaioNFiVm948m/sSoWLnyITUsfWoM8iXksAok7frIQ3QSS9U0FN
 GakVgex8OSoRnDn7l7WEVfMImhdhcvRfhhYUoHLO8wdiQOx1JFIQIwM4lszkxNDESqe6TGuLG6O
 Snyqik+RXrcxAbnv+H0kqz/s9UysfXxQ/7DyTgZf3HmqD3E7bJgfLNrZSWoBofyCnTHVkiirnye
 GOHoUBw==
X-Received: by 2002:a17:903:2a8c:b0:2ef:dc24:c726 with SMTP id
 d9443c01a7336-2f5212e6fd7mr27066905ad.51.1797436702729; 
 Wed, 16 Dec 2026 07:58:22 -0800 (PST)
Received: from localhost.localdomain ([45.127.110.99])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a28e50sm51403785ad.26.2026.12.16.07.58.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:58:21 -0800 (PST)
From: Kirthik Aditya <kirthikaditya@gmail.com>
To: openvpn-devel@lists.sourceforge.net
Date: Wed, 16 Dec 2026 21:28:04 +0530
Message-ID: <20261216155804.562-1-kirthikaditya@gmail.com>
X-Mailer: git-send-email 2.47.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdrOe-000000003Z1-2EzA
Subject: [Openvpn-devel] [PATCH] error: restore exemption of mute level 0
 from --mute
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Kirthik Aditya <kirthikaditya@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit cc8cd311 ("Introduce msglvl_t to unify msglevel type handling")
dropped the "mute_level > 0" check in dont_mute() when switching
mute_level to the unsigned msglvl_t type.

Mute level 0 means "this message belongs to no mute category", so all
ordinary log messages share it. Without the check they are treated as
one repeated category and --mute suppresses almost the entire log,
including unrelated informational and error messages.

Restore the check so that only messages with a non-zero mute category
are subject to muting, as before.

Fixes: cc8cd311 ("Introduce msglvl_t to unify msglevel type handling")
Github: fixes OpenVPN/openvpn#1181
Signed-off-by: Kirthik Aditya <kirthikaditya@gmail.com>
---
 src/openvpn/error.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/openvpn/error.c b/src/openvpn/error.c
index 18d0b572..6422bb4c 100644
--- a/src/openvpn/error.c
+++ b/src/openvpn/error.c
@@ -388,7 +388,7 @@ dont_mute(msglvl_t flags)
     if (mute_cutoff > 0 && !(flags & M_NOMUTE))
     {
         const msglvl_t mute_level = DECODE_MUTE_LEVEL(flags);
-        if (mute_level == mute_category)
+        if (mute_level > 0 && mute_level == mute_category)
         {
             if (mute_count == mute_cutoff)
             {
-- 
2.47.0.windows.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
