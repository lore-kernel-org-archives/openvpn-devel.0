Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8AE606A32D
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=U2XHUsUj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Lv1Zf04p;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=flY6awQz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g4NIS0JhgixVvjwoLS1T1Av4fuG0L14YvA2nCIgCHvw=; b=U2XHUsUjqzsCHy
	nRk7U9/ix3tf3C8sa7PVtL3hIrf+1ilRKbUGAXTBBooJmFJhRq6N/Wr4oDuWf8q9pyInDT7zX1bDy
	wWVczhWOQjLzYRs23C0q08TDuhSb9iPx2WyBuED5sjVZSOiZHiOviJTo6ZADMCpkf557WsNeb7fXG
	TYY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xagGt-000000005XT-193o;
	Mon, 07 Dec 2026 21:29:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xagGr-000000005XJ-11tg for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 21:29:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qksmqZpFI9Gy1m+kn8+8meReVsCdqIqLElmL/xt+o8c=; b=Lv1Zf04pIxaAxPr+/XaNYdBOor
 TATKOi6+QkKZoOXyIz+umHXfQMxC/WB8jceoPl294FlHV9tNxpu40g1ZGtUrVd1kz2dmm7qy8AEIv
 kntj5iM1Iy9pIkt6i/S3s5NT9NMAWnw5N6hYWt7+8CY7pfrvYfU9851huMwlSqtaqKjc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qksmqZpFI9Gy1m+kn8+8meReVsCdqIqLElmL/xt+o8c=; b=flY6awQzB2UKiJ90I66kGhg1eA
 L7b2iCZQpb+6ljKzd8FGnTdSnYuopqb4BmRnExvPt/Jyw0l+15cgGuv6WxZVGVKlX/E5TqozjCa+z
 /DZ+OZz5Idq2vf0aJ9JdzC+TRVDgCwiux3riMrODqOvpmpOhTu+XsUrlRaEfJGDixIxM=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xagGq-0000000065C-1nUT for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 21:29:17 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B7LTAiQ020944
 for <openvpn-devel@lists.sourceforge.net>; Mon, 7 Dec 2026 22:29:10 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B7LT9VB020943
 for openvpn-devel@lists.sourceforge.net; Mon, 7 Dec 2026 22:29:09 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon,  7 Dec 2026 22:29:04 +0100
Message-ID: <20261207212909.20927-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796074236000.I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae@gerrit.openvpn.net>
References: <gerrit.1796074236000.I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xagGq-0000000065C-1nUT
Subject: [Openvpn-devel] [PATCH v1] domain_helper: add doxygen comments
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Heiko Hund <heiko@ist.eigentlich.net>

Document that the domain name character check also accepts non-ASCII
bytes, which its name does not suggest.

Change-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae
Signed-off-by: Heiko Hund <heiko@ist.eigentlich.net>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2383
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2383
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/domain_helper.h b/src/openvpn/domain_helper.h
index be9c116..ea21a22 100644
--- a/src/openvpn/domain_helper.h
+++ b/src/openvpn/domain_helper.h
@@ -21,6 +21,16 @@
  *  51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA.
  */
 
+/**
+ * Check if a character is allowed in a domain name
+ *
+ * Besides letters and digits, dots, dashes and underscores are allowed.
+ * Non-ASCII bytes are accepted as well, so that UTF-8 encoded names pass.
+ *
+ * @param  c        character to check
+ *
+ * @return bool to indicate if the character is allowed
+ */
 static inline bool
 is_allowed_domain_ascii(unsigned char c)
 {
@@ -30,6 +40,13 @@
            || c == '.' || c == '-' || c == '_' || c >= 0x80;
 }
 
+/**
+ * Check if a domain name contains only allowed characters
+ *
+ * @param  domain   NUL terminated domain name
+ *
+ * @return bool to indicate if the domain name is valid
+ */
 static inline bool
 validate_domain(const char *domain)
 {


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
