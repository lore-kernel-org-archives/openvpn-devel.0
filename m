Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25809606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 10:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZqkjBl3n;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FthfRPHh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=j9rIXWNE;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iqhVD/sE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=mpKmuVFw63nItim+mJMcy7rUKXZPtDHB1Ih+EFRfdTc=; b=ZqkjBl3nrZs7royjVbDetjvAwE
	9cg9sMAM/iQVKyMqd18NwxRv41F2ZCmmV1nmk1JWDSjZOAX/0Q0UiuxHEtVn5o6ayjk58912t56sN
	LnLT5zIVIsPBE4i/VLnhnzVei81Mwyu4Jm9mpB7du7KQ4av/LUSoBECqudvMjLY9jBDY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhOho-000000003vm-2juv;
	Sat, 26 Dec 2026 10:08:52 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gofursp@gmail.com>) id 1xhOhn-000000003vg-2j27
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 10:08:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=n1O2dyzUmgli+81K7h0ZJwxnfiEtz6bLxQavLhjChKo=; b=FthfRPHhhXtQbO+pQfruXp+mcW
 +XiPJL1icqWZ/qT/OYV+vATP3ia6lQNjkOdA8vozhoWmyq6vTHhl9+wpn/0FOLvVxuANecSyfW83A
 pYkcxIUxUJMW+kjuY+U1fhfduNdZn6yqYBHqh6MbkNRZ96zw7dXXUDX/bnMOP40V4GX0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=n1O2dyzUmgli+81K7h0ZJwxnfiEtz6bLxQavLhjChKo=; b=j9rIXWNEj5sBL0I+6th4erif1C
 wH5sWgOoCaxEuvHtkIkTnhQT6VDgnSXS4A+M+BGpJJc5ebl7jkeRXr/lc1SI/wKrjr89BJcz2s6cZ
 NrwGq1zPVr/+iaPqxldc6wfcL7IPuFmWgajLJ3p6BIblAC1lSsOjbRYaOKA3rdXahxS8=;
Received: from mail-dy1-f176.google.com ([74.125.82.176])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhOhn-000000008AS-15FB for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 10:08:51 +0000
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-33fb4680717so6045907eec.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 02:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798279726; x=1798884526; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n1O2dyzUmgli+81K7h0ZJwxnfiEtz6bLxQavLhjChKo=;
 b=iqhVD/sEW8yEndFodv+/Kzt6l72OFkBsPFuqX/LouiX0+JHRnpgwNJS+WiP/MtoD4k
 upOlq8zCvYR9nQf34bBgT+kH4sTZ0Hbj8mxrVzczIcfOEBjRLGF41AJXSl1F0g/AZsTi
 2dv+ybUMTFanyXqoMh8ixO4ac7AGoS6zPzItk29BU8rjyM2tpgrFg9V+npwpl6mPg14k
 VB+WPsv0EEyGThC0G7kWLfdtCtmPSrgnwMIOJccDNS/C7FAGR2Rpv6Qih8be8VXnvjgX
 UU/zzmQ3uaDN0kp5U594fsCwigqxAeZrfcC1ww18Nh9PcgDUl4qMNEGY25vyKZPYxRn/
 a/aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798279726; x=1798884526;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=n1O2dyzUmgli+81K7h0ZJwxnfiEtz6bLxQavLhjChKo=;
 b=gjpFhicydcq+Gstq28btNWuzaF2QG/tG124DmryaywqPnMzCwYfzWBwhZB+Q2Fx0ss
 zw9cMZbx3/TVQgu6/M1NDTusdkjsuot6QIwTbtavL2qkUArUMzpEuiMATz1UJWlGllLh
 eS9IOj/CoWwSdzhj0/s6cmjeSDho5/nMBwUYRyEPzIx+frGrLLSB2mnkhu4fJUZRHw4O
 53jk5yojg5sTouNJ9qabEUHcHB1KLuXZqjWYjB+6ZceYAIR7KyMikqSjYeIPhPZIwIVQ
 dm36imWjDC4Q3uVN6vk5+SSE52cde1itzPEFrxXv0vh9SO3hCPjOYgPKBVG5jSZ6RamL
 +8yg==
X-Gm-Message-State: AB4q+uG8yXTiNRPzQ1bzIyskORGB2w/tsFE+ZOI6nRH/PDVM9AaPnBxd
 s1mtNpMmZUU+D7xjPQ94uzhBl2wjFlSbVfvzMarRxiIXutvM9UkQy42rsmf8f8x2tp4=
X-Gm-Gg: AZFdTZeBGvugAB/t1AwA+j/H25rhsjJtkQKXrWCsm92fXNSlYS+3Fxl+VXqMPEFicDp
 qKBUiF24BNR2s89+OPLu1TQCh1WpzJp2T2caSBdJoUZlpKg1wj+6dl34dPZ4z81hw2sxsSzMt4Q
 eBHayw+Yzu71QAFbsUZkIJ5l+sruW/K+7TJfdJ5KhhbdhGKdNP3PVLLFALWDQWcfQtyz1ptWp/K
 eWiT6TgNjAzygvrM7310irqpmoCTSekKDTp+AalcC1MB1JN02OTGJvvSIY7k/oFi1j72ITT2ADg
 2iwf1rIktpQPCBP3xbRFHpy/IP3lnNiZrwQ7MhLRAhjBXhmxvggGC/pPBQqcbtmobFOmFkot6s0
 idavGRlmwF2fly2dPxH/CSVqBx5TGgmJ9rXWb66OS9Z7AVyyjw5y6HE0RcpEYku3kZ3ykDx1G9G
 3AfxfksZKjQ7VOfamVARGnI0Wx2IEKamMQuzVatPmdWpmyXFfGN0tCrKjgqybQfLhkRbX76r7Ay
 NlhpH9abDw33jgG2ACsoX2mPYFCWo1zBzjRq9V/vNPhS/ZxJupGhl+PoZmTbeqL3AR6etEnMZJO
 4u/1aHEeDjrf1guhr/8l1TinhXtM9/4qopLzujeBYidPxliFj5FfRaVEkNOMow==
X-Received: by 2002:a05:7300:1150:20b0:38d:1c2:d950 with SMTP id
 5a478bee46e88-38d01c2dacamr12652315eec.31.1798279725541; 
 Sat, 26 Dec 2026 02:08:45 -0800 (PST)
Received: from DESKTOP-2P7I3B9 ([125.166.116.70])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38ab4b131c0sm66586958eec.4.2026.12.26.02.08.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 02:08:45 -0800 (PST)
From: gofur <gofursp@gmail.com>
To: openvpn-devel@lists.sourceforge.net
Date: Sat, 26 Dec 2026 17:08:36 +0700
Message-ID: <20261226100836.28453-1-gofursp@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <ay-QzJGTkHOxC50F@greenie.muc.de>
References: <ay-QzJGTkHOxC50F@greenie.muc.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhOhn-000000008AS-15FB
Subject: [Openvpn-devel] [PATCH v2] options: make --bind-dev non-pushable,
 protect service route-method
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: gert@greenie.muc.de, gofur <gofursp@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--bind-dev and --socket-flags are the only OPT_P_SOCKFLAGS options,
and --socket-flags is a no-op these days.  Drop OPT_P_SOCKFLAGS from
the pull permission mask so a server can no longer push --bind-dev
and move the client socket to another local interface (the value
would also survive SIGUSR1 restarts).

--route-method stays pushable for setups that rely on it, but a
pushed value is now ignored when the interactive service adds the
routes (--msg-channel), mirroring the existing guard in
options_postprocess() which options_postprocess_pull() does not run.

Signed-off-by: gofur triad <gofursp@gmail.com>
---

Changes in v2 (per Gert's review):
- --bind-dev: drop OPT_P_SOCKFLAGS from the pull permission mask
  instead of warn+ignore in the handler (--socket-flags, the only
  other user, is a no-op).
- --route-method: only ignore a pushed value when the interactive
  service adds the routes (pull_mode && msg_channel); setups that
  rely on a pushed --route-method keep working.
 src/openvpn/init.c    |  2 +-
 src/openvpn/options.c | 10 +++++++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/src/openvpn/init.c b/src/openvpn/init.c
index a393ccb..4ba3c42 100644
--- a/src/openvpn/init.c
+++ b/src/openvpn/init.c
@@ -2473,7 +2473,7 @@ do_update(struct context *c, uint64_t option_types_found)
 uint64_t
 pull_permission_mask(const struct context *c)
 {
-    uint64_t flags = OPT_P_UP | OPT_P_ROUTE_EXTRAS | OPT_P_SOCKBUF | OPT_P_SOCKFLAGS
+    uint64_t flags = OPT_P_UP | OPT_P_ROUTE_EXTRAS | OPT_P_SOCKBUF
                      | OPT_P_SETENV | OPT_P_SHAPER | OPT_P_TIMER | OPT_P_COMP | OPT_P_PERSIST
                      | OPT_P_MESSAGES | OPT_P_EXPLICIT_NOTIFY | OPT_P_ECHO | OPT_P_PULL_MODE
                      | OPT_P_PEER_ID | OPT_P_NCP | OPT_P_PUSH_MTU;
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 68d8062..2ac1b3b 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -6306,7 +6306,15 @@ add_option(struct options *options, char *p[], bool is_inline, const char *file,
     else if (streq(p[0], "route-method") && p[1] && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_ROUTE_EXTRAS);
-        if (streq(p[1], "adaptive"))
+        if (pull_mode && options->msg_channel)
+        {
+            /* routes are added by the interactive service, a server must
+             * not be able to override that (setups without the service
+             * may legitimately rely on a pushed --route-method) */
+            msg(M_WARN, "WARNING: ignoring pushed --route-method, "
+                        "routes are added by the interactive service");
+        }
+        else if (streq(p[1], "adaptive"))
         {
             options->route_method = ROUTE_METHOD_ADAPTIVE;
         }
-- 
2.53.0.windows.2



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
