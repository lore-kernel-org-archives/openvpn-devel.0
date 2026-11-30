Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ACFE606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dsDllmdw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VdrNgTIX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SMx6YxaP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s7CEtUbEpc0jfDguPTtSrbLYreK2QlnSs+d9BZUH+m8=; b=dsDllmdwtUkTPk
	RpwtKe0rbWoaWYqPtEjy8iBMUwIDb6MFQdjtAGSS6hC7MasQiVFLFXme7feRnSojEzsW60S5wilNL
	LarM1qWy0pHHvVNkD52zi2WAidHF5gv862SkOQDW6nhcgb7bTBeOAx6A8urFp5WYajMYK90tL+But
	j8c=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY9g7-000000002dq-1ZVz;
	Mon, 30 Nov 2026 22:16:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xY9g6-000000002bh-0xx6 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:16:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3GrmqIN3T8QAhLMaJIfp+GQaL+/tDr+pMWHBSyJ31cM=; b=VdrNgTIXsPFGg9irWqJpY6Jpwv
 mtRsfMMqDFBNRhyHYh9AKSAddfl1AZFqnENBdsyvdsMLIb4mPKO5G0Ak0qwMpknJ8A5jRxJF4tqO4
 NvUT3fz70iosYMofRwf4EopEhl+9az+K7OXhmGqVQg3ShGHi/ASnAYzkGdKWfvVM9+6Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3GrmqIN3T8QAhLMaJIfp+GQaL+/tDr+pMWHBSyJ31cM=; b=SMx6YxaPL5nUBog1ZPZfybUTPZ
 Ke4FZ7E5W/WN0une78bz+f/4f2oG7UQ2fmSOQudoAQ6DSjEgjG/wkgHve1qvvNCrj5tA2r2skG4EA
 Q7GTdraaX5jGog+kI7Rb5sLAZwPgedrrzdxIZA18ys5tSz4DJB8qWo1y8OOXohfdKBhQ=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xY9g4-000000001Tl-0HrV for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:16:52 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6AUMGjc3027190
 for <openvpn-devel@lists.sourceforge.net>; Mon, 30 Nov 2026 23:16:45 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUMGj2R027189
 for openvpn-devel@lists.sourceforge.net; Mon, 30 Nov 2026 23:16:45 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 30 Nov 2026 23:16:40 +0100
Message-ID: <20261130221645.27178-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1795978080000.Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d@gerrit.openvpn.net>
References: <gerrit.1795978080000.Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xY9g4-000000001Tl-0HrV
Subject: [Openvpn-devel] [PATCH v1] options: share the plain --dns server
 lookup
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Razvan Cojocaru <razvanc@mailbox.org>

tuntap_options_postprocess_dns() and dhcp_options_postprocess_dns() had
identical loops to find the first server without a non-plain transport,
DNSSEC or a non-standard port. Move them to first_plain_dns_server().

Change-Id: Ia7a1b164810c9304c72d1fe2ae66b2fa9a5ade2d
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2371
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2371
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Frank Lichtenheld <frank@lichtenheld.com>

        
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 1e0b4d8..24f4680 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -2727,6 +2727,35 @@
     }
 }
 
+/**
+ * Return the first server that needs no more than plain DNS on port 53,
+ * or NULL if there is none.
+ */
+static const struct dns_server *
+first_plain_dns_server(const struct dns_server *s)
+{
+    for (; s; s = s->next)
+    {
+        bool non_standard_server_port = false;
+        for (size_t i = 0; i < s->addr_count; ++i)
+        {
+            if (s->addr[i].port && s->addr[i].port != 53)
+            {
+                non_standard_server_port = true;
+                break;
+            }
+        }
+        if ((s->transport && s->transport != DNS_TRANSPORT_PLAIN)
+            || (s->dnssec && s->dnssec != DNS_SECURITY_NO) || non_standard_server_port)
+        {
+            /* Skip servers requiring unsupported config to be set */
+            continue;
+        }
+        return s;
+    }
+    return NULL;
+}
+
 #if defined(_WIN32) || defined(TARGET_ANDROID)
 /**
  * @brief Postprocess DNS related settings
@@ -2793,49 +2822,30 @@
     tt->dns_len = 0;
     tt->dns6_len = 0;
 
-    const struct dns_server *s = dns->servers;
-    while (s)
+    const struct dns_server *s = first_plain_dns_server(dns->servers);
+    if (s)
     {
-        bool non_standard_server_port = false;
+        bool overflow = false;
         for (size_t i = 0; i < s->addr_count; ++i)
         {
-            if (s->addr[i].port && s->addr[i].port != 53)
+            if (s->addr[i].family == AF_INET && tt->dns_len + 1 < N_DHCP_ADDR)
             {
-                non_standard_server_port = true;
-                break;
+                tt->dns[tt->dns_len++] = ntohl(s->addr[i].in.a4.s_addr);
+            }
+            else if (tt->dns6_len + 1 < N_DHCP_ADDR)
+            {
+                tt->dns6[tt->dns6_len++] = s->addr[i].in.a6;
+            }
+            else
+            {
+                overflow = true;
             }
         }
-        if ((s->transport && s->transport != DNS_TRANSPORT_PLAIN)
-            || (s->dnssec && s->dnssec != DNS_SECURITY_NO) || non_standard_server_port)
+        if (overflow)
         {
-            /* Skip servers requiring unsupported config to be set */
-            s = s->next;
+            msg(M_WARN, "WARNING: couldn't copy all --dns server addresses to TUN/TAP");
         }
-        else
-        {
-            bool overflow = false;
-            for (size_t i = 0; i < s->addr_count; ++i)
-            {
-                if (s->addr[i].family == AF_INET && tt->dns_len + 1 < N_DHCP_ADDR)
-                {
-                    tt->dns[tt->dns_len++] = ntohl(s->addr[i].in.a4.s_addr);
-                }
-                else if (tt->dns6_len + 1 < N_DHCP_ADDR)
-                {
-                    tt->dns6[tt->dns6_len++] = s->addr[i].in.a6;
-                }
-                else
-                {
-                    overflow = true;
-                }
-            }
-            if (overflow)
-            {
-                msg(M_WARN, "WARNING: couldn't copy all --dns server addresses to TUN/TAP");
-            }
-            tt->dhcp_options |= DHCP_OPTIONS_DHCP_OPTIONAL;
-            return;
-        }
+        tt->dhcp_options |= DHCP_OPTIONS_DHCP_OPTIONAL;
     }
 }
 
@@ -2948,43 +2958,24 @@
             d = d->next;
         }
 
-        const struct dns_server *s = dns->servers;
-        while (s)
+        const struct dns_server *s = first_plain_dns_server(dns->servers);
+        if (s)
         {
-            bool non_standard_server_port = false;
             for (size_t i = 0; i < s->addr_count; ++i)
             {
-                if (s->addr[i].port && s->addr[i].port != 53)
+                const char *option;
+                const char *value;
+                if (s->addr[i].family == AF_INET)
                 {
-                    non_standard_server_port = true;
-                    break;
+                    option = "DNS";
+                    value = print_in_addr_t(s->addr[i].in.a4.s_addr, IA_NET_ORDER, &gc);
                 }
-            }
-            if ((s->transport && s->transport != DNS_TRANSPORT_PLAIN)
-                || (s->dnssec && s->dnssec != DNS_SECURITY_NO) || non_standard_server_port)
-            {
-                /* Skip servers requiring unsupported config to be set */
-                s = s->next;
-            }
-            else
-            {
-                for (size_t i = 0; i < s->addr_count; ++i)
+                else
                 {
-                    const char *option;
-                    const char *value;
-                    if (s->addr[i].family == AF_INET)
-                    {
-                        option = "DNS";
-                        value = print_in_addr_t(s->addr[i].in.a4.s_addr, IA_NET_ORDER, &gc);
-                    }
-                    else
-                    {
-                        option = "DNS6";
-                        value = print_in6_addr(s->addr[i].in.a6, 0, &gc);
-                    }
-                    setenv_foreign_option(o, option, value, es);
+                    option = "DNS6";
+                    value = print_in6_addr(s->addr[i].in.a6, 0, &gc);
                 }
-                break;
+                setenv_foreign_option(o, option, value, es);
             }
         }
     }


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
