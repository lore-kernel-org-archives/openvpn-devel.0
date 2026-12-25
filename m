Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47EF606A31F
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 15:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HleQ8GDh;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BHczyyvs;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=nP5d28GH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Dtjwb7MIbRJYyuV9ymBz/N++KPZhVmS0RLOMHN4976Q=; b=HleQ8GDhQHyhza
	HVQMa69XoW2V/q9kGP9ptSaHutpHiRYDaS2k37A6NWVJKJlNhGReIL6XVSdllDXks2goCGomN0vsV
	B0dbugnRY8uEvDaYa/r0DPFK3ftQjXL4U+NHQ+Y+HUFlrolNELqOhGpgfl/aNpXtAIGJBT08BTGcW
	nm4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xh7Vs-000000005kb-2TLX;
	Fri, 25 Dec 2026 15:47:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xh7Vk-000000005kR-18KY for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 15:47:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xnU7FHKbAXBaWD1M4GFYGIP1MmRNnz6VfcE6j2lHKic=; b=BHczyyvslxAL5jGflWQHykJskV
 2901IDxvIEyfz9TtG9ioWQTREs6UGaPTEr+nB2vC6/Y+4LNKl259FAMwv0kow2X4zfrZwUOfJ25on
 TpWyrAIYW7vrGIlq2iMlvtQCl3I3PvQ5fMItTQWURbA17VfdDJC7LPn5NsNswVhbwVXg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xnU7FHKbAXBaWD1M4GFYGIP1MmRNnz6VfcE6j2lHKic=; b=nP5d28GH4gs2Cp+eRsvgXo8JD6
 tlG1v3M653H8Y5AN6uq/c2MkNEWlJbin8OlsHfXCyXqs21JKC7N+Y3caV/GHeqzjDmY9nfKMP3yHZ
 1+IiZ0OCJpP06juuT4RopV2YteCOxV/kFAhF8VOQHihh1fda2qGM4xMUGiS2Iw76QlRA=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xh7Vi-000000003xi-2CvS for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 15:47:16 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BPFl7kO027362
 for <openvpn-devel@lists.sourceforge.net>; Fri, 25 Dec 2026 16:47:07 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BPFl76u027361
 for openvpn-devel@lists.sourceforge.net; Fri, 25 Dec 2026 16:47:07 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 25 Dec 2026 16:47:01 +0100
Message-ID: <20261225154707.27342-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1798206914000.I13a916207869a84b609909497eb7090517824226@gerrit.openvpn.net>
References: <gerrit.1798206914000.I13a916207869a84b609909497eb7090517824226@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xh7Vi-000000003xi-2CvS
Subject: [Openvpn-devel] [PATCH v2] Do not allow compress migrate to be
 pushed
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arne Schwabe <arne@rfc2549.org>

This can clear the allow-compression setting which is not intended and
can force a client into decompressing compressed packets when it should
reject them.

Reported-By: justwild
GitHub: closes OpenVPN/openvpn#1210
Change-Id: I13a916207869a84b609909497eb7090517824226
Signed-off-by: Arne Schwabe <arne@rfc2549.org>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2478
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2478
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 68d8062..fb71d92 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -6773,6 +6773,7 @@
         }
         else if (streq(alg, "migrate"))
         {
+            VERIFY_PERMISSION(OPT_P_GENERAL);
             options->comp.alg = COMP_ALG_UNDEF;
             options->comp.flags = COMP_F_MIGRATE;
         }


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
