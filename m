Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF9B606A32D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=A9SNONzt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DNatk2fc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SPx61W+F;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YXH+Kc9U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=6VQt4TuAObLAO+qufalGVPXzE89USYSfk/qiiw1M8Vw=; b=A9SNONztmtkg0r+RGOBdpKr/uT
	clmSuMRipysl0vukNoYZLrAtxpLClg6oIViMnXGdD14viKC55Sjv/VNLK0gXxaiNxZu+bifd7q8SU
	yFG8X4KHfRZK4F18mpJHCdbmcq0IFRZh9jyJs0yUF+wg36Wb6Vggd85+87/o3eIAcsx4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbJpA-000000001LI-44Za;
	Wed, 09 Dec 2026 15:43:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbJos-000000001Ku-0llo
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 15:43:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OxQQsRFLkCZaoCsRA4TwFu9D7r9G1wlC09bmcWymyRo=; b=DNatk2fclTIMr8F8vJWWbVEZS+
 DOiizYPfK+PbTk1uypr5ZjgC9bkhahoh4LksA+z6DV3yn2bub8XP9OXvhTh5x3avgRaBHgpkgBJTU
 MrMhV7QGzilTRpBbIwlkQOj+DWEAQY58O/LxvB3Ki4hyWx7n1L55sH/ZFJKwRou65rl0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OxQQsRFLkCZaoCsRA4TwFu9D7r9G1wlC09bmcWymyRo=; b=SPx61W+F0SlM/SSZBzyUtO+gNJ
 SVMbu3iySyEFdu4SKp8wing/g3EQ4gqEXi3FkADTtigABlEZsKJfbZop1ex2FYKJUBeCP96w1lz8K
 hIkHKCOGHVmi864PbePmuBhkQxPTndAo5kHQaP8uUonFpxcJByQfoK05VB+BP66Ql1iQ=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbJon-000000007WC-26U4 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 15:43:00 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so812677f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 07:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796830971; x=1797435771; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=OxQQsRFLkCZaoCsRA4TwFu9D7r9G1wlC09bmcWymyRo=;
 b=YXH+Kc9USOgwfmywm5phhxbB7Mm7SNe4T2tm5sfXokuKIiJnoMzm8RJzhbd0QZqk1v
 ku+0oYtbZ9dntK2Bn2AGaABzCzy4UvmbmJtXXcjSNhfJnBREsJqdSwolDQr517ZAzUuR
 viums53o4w6OhXTW/7iMyxl9aG+3ohxhhbtSrgMAK77snWIgLRh+elFoJ5T3/mMtXFvc
 5f4X6sb1qATXWufdckvRjFH3CdMo0zr/KumGxDwDPlbjqKFQF8rLd4UwK9JTa345OdpX
 LazSdrOo437RSVIjyCPZL3OuIhng7zJgD50jSmKl1bDuTEZTQy2BIRpq6RuUXSDoV4f7
 HeUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796830971; x=1797435771;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OxQQsRFLkCZaoCsRA4TwFu9D7r9G1wlC09bmcWymyRo=;
 b=KW6lG/Pp/WQEdmSC2cYnw31iwRw3LMjBQl/VXYjrbnlfuXyWIhtJF0q3VPBa7X0/W9
 gB8K+uic6HBEVjJ225WJN2T1tWfb+U+FSnIDV5zAhJPCX6EDUKQc5xSYmRXljKySzpmw
 7JzXlZ0ey2z70xv0Qj1Szp3urJ1ERnIRv+gxdWKyl7UTHN6Mpqlg8A+8ZwXzvDJbpSi2
 eccKmr3q5D+v/t8qXYPeEQqoLiQaXsxIS4NGOkWzXoccWo9hNzi1RZ1d3tHC0aiBHPzr
 Zo0fhDo9cgj3gdQdRRk8xnko5Q9+6IGtO/yuIMHRwSyadRmafYz0NM+7ronAX1trhJkI
 EF+A==
X-Gm-Message-State: AB4q+uGCkM3h+/U/ptL9FWfaZttfrhjjl51kh67+KmA991AfEpaYvOE8
 NNDqbjterb24x5/ozmMiY9DwQgj8RgM0d/RgGMYRbVE822m+NvNvUMEFwugSk08bIxzLdsKio7m
 v05JDT2opRq9jlHOd9MaGVJTCfKsDxRApPQP9xY3gtcNNr5MJpl6T88080pc01zy65O8+9t0IHg
 ukobtnFg==
X-Gm-Gg: AZFdTZchF9zJQ7lua9R0fX42rdYr5GhyhUHBysQp5AYWofUS5vofoGk4iJXNaXchNIj
 5tb9z8RSqVP7H+PpQ+1+0GEcYjL5aBARE/ptHGY9vrG0lYQ91EfHQznNkgK6oH4tZpGdyZs4o4Z
 nNFpMKe6Nl56Th77IkWJRs4BWPRc7FR+C+Jkem+ffP/zzg1xSUJQ4V0NkQ6uW+INV6lJVWZ/U3I
 tDbXI3Uombi0P+IS/UjqE0WAOyxTETU8CLOxf1T/YgBs7NlgWhFgsW1ms71St8+YkOJlZOXF1QY
 28O1ypZ8S0yTKAHNtH6LCQV6EBameSXZ/bIMSsBjLZbA+60ZyO1oynHa0NBnPc9HefvnxxvFRhe
 kst+CRCR2xfizlcMB3r+cBE7SKp6fv0kjl4cOLfjLD5IAUU3Dq9L3zv4kkx6KOmzqRJx3pZkAKI
 Svte4tnGGsyvLIUk1C1M5N6Jq436cNsbYo1cxlKg6gfqRQfBgwTSSISa369gFu0vfCWsjqVMdbw
 fuxwqb0Xd6dJAFCi9Z6V0kxZqlkidDKZvd4rxgqfpTMh8JjJYeG3bpv/3bQidGaQOlkKQucT+14
 IIl4hNObUW8CF+KuxQBDXk+AfAvKZplZMA3MjhzQylez1j0AfzgDDKqIC/FbIraVPco99V5D082
 xrHWnBm8SL0mHUzvTm5edxkQkSw10iC5gqbiYbn6XYoCBxKJK0VZBtUaXBPpUMAbu4MM9niwvCV
 +wjBIFQaWIKPiccIdR/uQJ6Dx990RZ14+1HCI=
X-Received: by 2002:a05:6000:455a:b0:4a8:cf12:6f34 with SMTP id
 ffacd0b85a97d-4e03fd8e80cmr3884487f8f.4.1796830970598; 
 Wed, 09 Dec 2026 07:42:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671715sm6459894f8f.27.2026.12.09.07.42.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 07:42:50 -0800 (PST)
X-Google-Original-From: "Marco Baffo (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 15:42:49 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Icb1658c727d464bb254a024b8ea55d0494ca23e5
X-Gerrit-Change-Number: 2415
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2415?usp=email>
X-Gerrit-Commit: d447fa2854da37a3d1a88caa1e1049509f645184
References: <gerrit.1796830965000.Icb1658c727d464bb254a024b8ea55d0494ca23e5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODMwOTY1MDAwLkljYjE2NThjNzI3ZDQ2NGJiMjU0YTAyNGI4ZWE1NWQwNDk0Y2EyM2U1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9cc0e1d00719e9e92804e69ae46555f806224d59-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbJon-000000007WC-26U4
Subject: [Openvpn-devel] [M] Change in openvpn[master]: dns: rebuild DHCP
 fallback for dns-up
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Marco Baffo \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: marco@mandelbit.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Marco Baffo \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8160412148947430112=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8160412148947430112==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="HPeDEOwlerQ="; charset=UTF-8

--HPeDEOwlerQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2415?usp=3Demail

to review the following change=2E
=


Change subject: dns: rebuild DHCP fallback for dns-up
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

dns: rebuild DHCP fallback for =
dns-up

The initial pull can build a DNS server list from dhcp-option DNS=
=2E
A later PUSH_UPDATE carrying only dhcp-option DNS replaces from_dhcp=2E=

Postprocessing sees the existing server list and skips the conversion,
so =
the DNS script keeps receiving the old addresses=2E

When the explicit --dn=
s server list is empty, build the fallback from
the current from_dhcp value=
s at dns-up and save it for dns-down=2E

Keeping the DHCP fallback out of d=
ns->servers also preserves the new
foreign_option_* values for legacy --up =
scripts=2E The old server list
made postprocessing replace those values wit=
h stale addresses=2E

Only add an entry for DOMAIN when it is set=2E An emp=
ty first entry
left dns_search_domain_1 unset, so the systemd resolv=2Econf=
 fallback
and Haiku scripts skipped the entire DOMAIN-SEARCH list=2E

Chang=
e-Id: Icb1658c727d464bb254a024b8ea55d0494ca23e5
Signed-off-by: Marco Baffo =
<marco@mandelbit=2Ecom>
---
M src/openvpn/dns=2Ec
M src/openvpn/dns=2Eh
M s=
rc/openvpn/options=2Ec
3 files changed, 72 insertions(+), 48 deletions(-)

=


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/15/241=
5/1

diff --git a/src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec
index 79c3ac67=
=2E=2E637ab1b 100644
--- a/src/openvpn/dns=2Ec
+++ b/src/openvpn/dns=2Ec
@@=
 -976,6 +976,53 @@
     return true;
 }
 
+#ifndef TARGET_ANDROID
+/**
+ * =
Builds a DNS fallback from parsed DHCP options=2E
+ *
+ * @param   dns     =
    Empty DNS options whose arena owns the fallback
+ * @param   dhcp      =
  Parsed DHCP options
+ */
+static void
+dns_options_from_dhcp(struct dns_o=
ptions *dns, const struct dhcp_options *dhcp)
+{
+    if (!dhcp->dns_len &&=
 !dhcp->dns6_len)
+    {
+        return;
+    }
+
+    struct gc_arena *gc=
 =3D &dns->gc;
+    struct dns_domain **entry =3D &dns->search_domains;
+  =
  if (dhcp->domain)
+    {
+        ALLOC_OBJ_CLEAR_GC(*entry, struct dns_d=
omain, gc);
+        (*entry)->name =3D string_alloc(dhcp->domain, gc);
+  =
      entry =3D &(*entry)->next;
+    }
+
+    for (unsigned int i =3D 0; i=
 < dhcp->domain_search_list_len; ++i)
+    {
+        ALLOC_OBJ_CLEAR_GC(*e=
ntry, struct dns_domain, gc);
+        (*entry)->name =3D string_alloc(dhcp=
->domain_search_list[i], gc);
+        entry =3D &(*entry)->next;
+    }
+
=
+    struct dns_server *server =3D dns_server_get(&dns->servers, 0, gc);
+ =
   for (unsigned int i =3D 0; i < dhcp->dns_len && server->addr_count < SIZ=
E(server->addr); ++i)
+    {
+        struct dns_server_addr *addr =3D &ser=
ver->addr[server->addr_count++];
+        addr->family =3D AF_INET;
+      =
  addr->in=2Ea4=2Es_addr =3D htonl(dhcp->dns[i]);
+    }
+    for (unsigned=
 int i =3D 0; i < dhcp->dns6_len && server->addr_count < SIZE(server->addr)=
; ++i)
+    {
+        struct dns_server_addr *addr =3D &server->addr[serve=
r->addr_count++];
+        addr->family =3D AF_INET6;
+        addr->in=2Ea=
6 =3D dhcp->dns6[i];
+    }
+}
+#endif /* ifndef TARGET_ANDROID */
+
 stati=
c void
 run_up_down_command(bool up, const struct dns_options *dns, const s=
truct tuntap *tt,
                     struct dns_updown_runner_info *updow=
n_runner)
@@ -1108,8 +1155,17 @@
 {
     struct dns_options *applied =3D &d=
uri->applied_options;
     const struct dns_options *dns =3D up ? &o->dns_o=
ptions : applied;
-    if (!dns->servers)
+    struct dns_options next =3D =
{ =2Egc =3D gc_new() };
+#if !defined(_WIN32) && !defined(TARGET_ANDROID)
+=
    if (up && !dns->servers)
     {
+        dns_options_from_dhcp(&next, &=
dns->from_dhcp);
+    }
+#endif
+    const struct dns_server *s =3D next=2E=
servers ? next=2Eservers : dns->servers;
+    if (!s)
+    {
+        gc_fr=
ee(&next=2Egc);
         return;
     }
 #ifdef _WIN32
@@ -1117,12 +1173,12=
 @@
     const struct tuntap_options *tto =3D &o->tuntap_options;
     if (=
up && (tto->ip_win32_type =3D=3D IPW32_SET_DHCP_MASQ || tto->ip_win32_type =
=3D=3D IPW32_SET_ADAPTIVE))
     {
+        gc_free(&next=2Egc);
         r=
eturn;
     }
 #endif
 
     /* Warn about adding servers of unsupported AF=
 */
-    const struct dns_server *s =3D dns->servers;
     while (up && s)
=
     {
         size_t bad_count =3D 0;
@@ -1156,17 +1212,21 @@
 #ifndef _W=
IN32
         if (!dns->updown || (o->up_script && !dns_updown_user_set(dns=
) && !dns_updown_forced(dns)))
         {
+            gc_free(&next=2Egc);=

             return;
         }
 #endif
 
         /* Push processing can =
replace these options before DNS is brought down=2E */
-        struct gc_a=
rena *gc =3D &applied->gc;
-        gc_free(gc);
-        applied->search_d=
omains =3D clone_dns_domains(dns->search_domains, gc);
-        applied->se=
rvers =3D clone_dns_servers(dns->servers, gc);
-        applied->updown =3D=
 string_alloc(dns->updown, gc);
-        applied->updown_flags =3D dns->upd=
own_flags;
+        if (!next=2Eservers)
+        {
+            next=2Esea=
rch_domains =3D clone_dns_domains(dns->search_domains, &next=2Egc);
+      =
      next=2Eservers =3D clone_dns_servers(dns->servers, &next=2Egc);
+    =
    }
+        next=2Eupdown =3D string_alloc(dns->updown, &next=2Egc);
+  =
      next=2Eupdown_flags =3D dns->updown_flags;
+        gc_free(&applied-=
>gc);
+        *applied =3D next;
         dns =3D applied;
     }
 
diff -=
-git a/src/openvpn/dns=2Eh b/src/openvpn/dns=2Eh
index 63a24fa=2E=2E2a4e44f=
 100644
--- a/src/openvpn/dns=2Eh
+++ b/src/openvpn/dns=2Eh
@@ -197,6 +197,=
8 @@
 
 /**
  * Uses the current DNS settings for dns-up and saves them for=
 dns-down=2E
+ * When the --dns server list is empty, the DNS script can us=
e a fallback
+ * built from --dhcp-option=2E
  * dns-down uses the saved se=
ttings and releases the copy=2E
  *
  * @param   up          Boolean to set=
 this call to "up" when true
diff --git a/src/openvpn/options=2Ec b/src/ope=
nvpn/options=2Ec
index 178bbf0=2E=2E4b98662 100644
--- a/src/openvpn/option=
s=2Ec
+++ b/src/openvpn/options=2Ec
@@ -2871,8 +2871,7 @@
  * @brief Postpr=
ocess DNS related settings
  *
  * Discard existing --dhcp-options from the=
 env if needed and possibly
- * replace them with values from --dns=2E If n=
o --dns servers are set copy
- * the --dhcp-option values over for --dns-up=
down runs=2E
+ * replace them with values from --dns=2E
  *
  * @param o   =
  pointer to the options struct
  * @param es    env set to modify potentia=
lly
@@ -2927,44 +2926,7 @@
         }
     }
 
-    if (!dns->servers)
-   =
 {
-        /* Copy --dhcp-options to dns_options */
-        struct dhcp_o=
ptions *dhcp =3D &dns->from_dhcp;
-
-        if (dhcp->dns_len || dhcp->dns=
6_len)
-        {
-            struct dns_domain **entry =3D &dns->search_d=
omains;
-            ALLOC_OBJ_CLEAR_GC(*entry, struct dns_domain, &dns->gc=
);
-            struct dns_domain *domain =3D *entry;
-            domain->=
name =3D dhcp->domain;
-            entry =3D &domain->next;
-
-           =
 for (unsigned int i =3D 0; i < dhcp->domain_search_list_len; ++i)
-       =
     {
-                ALLOC_OBJ_CLEAR_GC(*entry, struct dns_domain, &dns-=
>gc);
-                struct dns_domain *search_domain =3D *entry;
-      =
          search_domain->name =3D dhcp->domain_search_list[i];
-           =
     entry =3D &search_domain->next;
-            }
-
-            struct d=
ns_server *server =3D dns_server_get(&dns->servers, 0, &dns->gc);
-        =
    const size_t max_addrs =3D SIZE(server->addr);
-            for (unsign=
ed int i =3D 0; i < dhcp->dns_len && server->addr_count < max_addrs; ++i)
-=
            {
-                server->addr[server->addr_count]=2Ein=2Ea4=
=2Es_addr =3D htonl(dhcp->dns[i]);
-                server->addr[server->ad=
dr_count]=2Efamily =3D AF_INET;
-                server->addr_count +=3D 1;=

-            }
-            for (unsigned int i =3D 0; i < dhcp->dns6_len =
&& server->addr_count < max_addrs; ++i)
-            {
-                ser=
ver->addr[server->addr_count]=2Ein=2Ea6 =3D dhcp->dns6[i];
-               =
 server->addr[server->addr_count]=2Efamily =3D AF_INET6;
-                s=
erver->addr_count +=3D 1;
-            }
-        }
-    }
-    else if (o-=
>up_script && !dns_updown_user_set(dns) && !dns_updown_forced(dns))
+    if=
 (dns->servers && o->up_script && !dns_updown_user_set(dns) && !dns_updown_=
forced(dns))
     {
         /* Set foreign option env vars from --dns conf=
ig */
         const struct dns_domain *d =3D dns->search_domains;

-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2415?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Icb1658c727d464bb254a024b=
8ea55d0494ca23e5
Gerrit-Change-Number: 2415
Gerrit-PatchSet: 1
Gerrit-Owner=
: Marco Baffo <marco@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--HPeDEOwlerQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Marco Baffo would like Arne S=
chwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2415?usp=3Demail">View Change</a></p><pr=
e class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;">dns: rebuild DHCP fallback for dns-up<br><br>The initial pull ca=
n build a DNS server list from dhcp-option DNS=2E<br>A later PUSH_UPDATE ca=
rrying only dhcp-option DNS replaces from_dhcp=2E<br>Postprocessing sees th=
e existing server list and skips the conversion,<br>so the DNS script keeps=
 receiving the old addresses=2E<br><br>When the explicit --dns server list =
is empty, build the fallback from<br>the current from_dhcp values at dns-up=
 and save it for dns-down=2E<br><br>Keeping the DHCP fallback out of dns-&g=
t;servers also preserves the new<br>foreign_option_* values for legacy --up=
 scripts=2E The old server list<br>made postprocessing replace those values=
 with stale addresses=2E<br><br>Only add an entry for DOMAIN when it is set=
=2E An empty first entry<br>left dns_search_domain_1 unset, so the systemd =
resolv=2Econf fallback<br>and Haiku scripts skipped the entire DOMAIN-SEARC=
H list=2E<br><br>Change-Id: Icb1658c727d464bb254a024b8ea55d0494ca23e5<br>Si=
gned-off-by: Marco Baffo &lt;marco@mandelbit=2Ecom&gt;<br>---<br>M src/open=
vpn/dns=2Ec<br>M src/openvpn/dns=2Eh<br>M src/openvpn/options=2Ec<br>3 file=
s changed, 72 insertions(+), 48 deletions(-)<br><br></pre><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git=
 pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/15/2415/1</pr=
e><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><=
span>diff --git a/src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec</span><br><span=
>index 79c3ac67=2E=2E637ab1b 100644</span><br><span>--- a/src/openvpn/dns=
=2Ec</span><br><span>+++ b/src/openvpn/dns=2Ec</span><br><span>@@ -976,6 +9=
76,53 @@</span><br><span>     return true;</span><br><span> }</span><br><sp=
an> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef TARGET_=
ANDROID</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * Builds a DNS fallback fro=
m parsed DHCP options=2E</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param   =
dns         Empty DNS options whose arena owns the fallback</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * @param   dhcp        Parsed DHCP=
 options</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+dns_options_from_dhcp(struct dns_op=
tions *dns, const struct dhcp_options *dhcp)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    if (!dhcp-&gt;dns_len &amp;&amp; !dhcp-&gt;dns6_len)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        return;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct gc_arena *gc =3D &amp;dns-&gt;gc;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    struct dns_domain **entry =3D &amp;dns-&gt;search_dom=
ains;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (dhcp-&=
gt;domain)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        ALLOC_OBJ_CLEAR=
_GC(*entry, struct dns_domain, gc);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        (*entry)-&gt;name =3D string_alloc(dhcp-&gt;domain,=
 gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        entry =
=3D &amp;(*entry)-&gt;next;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (unsigned int i =
=3D 0; i &lt; dhcp-&gt;domain_search_list_len; ++i)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        ALLOC_OBJ_CLEAR_GC(*entry, struct dns_domain, g=
c);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        (*entry)=
-&gt;name =3D string_alloc(dhcp-&gt;domain_search_list[i], gc);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        entry =3D &amp;(*entry)=
-&gt;next;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct dns_server *server =3D dns_ser=
ver_get(&amp;dns-&gt;servers, 0, gc);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    for (unsigned int i =3D 0; i &lt; dhcp-&gt;dns_len &a=
mp;&amp; server-&gt;addr_count &lt; SIZE(server-&gt;addr); ++i)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        struct dns_server_addr *addr =3D &amp=
;server-&gt;addr[server-&gt;addr_count++];</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        addr-&gt;family =3D AF_INET;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        addr-&gt;in=2Ea4=2Es_addr =
=3D htonl(dhcp-&gt;dns[i]);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    fo=
r (unsigned int i =3D 0; i &lt; dhcp-&gt;dns6_len &amp;&amp; server-&gt;add=
r_count &lt; SIZE(server-&gt;addr); ++i)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        struct dns_server_addr *addr =3D &amp;server-&gt;addr[server=
-&gt;addr_count++];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        addr-&gt;family =3D AF_INET6;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        addr-&gt;in=2Ea6 =3D dhcp-&gt;dns6[i];</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#endif /* ifndef TARGET_ANDROID */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span> static void</span><br><span> =
run_up_down_command(bool up, const struct dns_options *dns, const struct tu=
ntap *tt,</span><br><span>                     struct dns_updown_runner_inf=
o *updown_runner)</span><br><span>@@ -1108,8 +1155,17 @@</span><br><span> {=
</span><br><span>     struct dns_options *applied =3D &amp;duri-&gt;applied=
_options;</span><br><span>     const struct dns_options *dns =3D up ? &amp;=
o-&gt;dns_options : applied;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    if (!dns-&gt;servers)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    struct dns_options next =3D { =2Egc =3D gc_new() };</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#if !defined(_WIN32) &amp;=
&amp; !defined(TARGET_ANDROID)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    if (up &amp;&amp; !dns-&gt;servers)</span><br><span>     {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        dns_options_f=
rom_dhcp(&amp;next, &amp;dns-&gt;from_dhcp);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  const struct dns_server *s =3D next=2Eservers ? next=2Eservers : dns-&gt;=
servers;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!s)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp;next=2Egc);<=
/span><br><span>         return;</span><br><span>     }</span><br><span> #i=
fdef _WIN32</span><br><span>@@ -1117,12 +1173,12 @@</span><br><span>     co=
nst struct tuntap_options *tto =3D &amp;o-&gt;tuntap_options;</span><br><sp=
an>     if (up &amp;&amp; (tto-&gt;ip_win32_type =3D=3D IPW32_SET_DHCP_MASQ=
 || tto-&gt;ip_win32_type =3D=3D IPW32_SET_ADAPTIVE))</span><br><span>     =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&a=
mp;next=2Egc);</span><br><span>         return;</span><br><span>     }</spa=
n><br><span> #endif</span><br><span> </span><br><span>     /* Warn about ad=
ding servers of unsupported AF */</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    const struct dns_server *s =3D dns-&gt;servers;</span><br><=
span>     while (up &amp;&amp; s)</span><br><span>     {</span><br><span>  =
       size_t bad_count =3D 0;</span><br><span>@@ -1156,17 +1212,21 @@</spa=
n><br><span> #ifndef _WIN32</span><br><span>         if (!dns-&gt;updown ||=
 (o-&gt;up_script &amp;&amp; !dns_updown_user_set(dns) &amp;&amp; !dns_updo=
wn_forced(dns)))</span><br><span>         {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            gc_free(&amp;next=2Egc);</span><br><spa=
n>             return;</span><br><span>         }</span><br><span> #endif</=
span><br><span> </span><br><span>         /* Push processing can replace th=
ese options before DNS is brought down=2E */</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        struct gc_arena *gc =3D &amp;applied-&gt;gc;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        gc_free(gc);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        applied-&gt;se=
arch_domains =3D clone_dns_domains(dns-&gt;search_domains, gc);</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        applied-&gt;servers =3D c=
lone_dns_servers(dns-&gt;servers, gc);</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        applied-&gt;updown =3D string_alloc(dns-&gt;updown=
, gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        applied=
-&gt;updown_flags =3D dns-&gt;updown_flags;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        if (!next=2Eservers)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            next=2Esearch_domains =3D clone_dns_dom=
ains(dns-&gt;search_domains, &amp;next=2Egc);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            next=2Eservers =3D clone_dns_servers(=
dns-&gt;servers, &amp;next=2Egc);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        next=2Eupdown =3D string_alloc(dns-&gt;updown, &amp;next=2Egc);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        next=2Eupdo=
wn_flags =3D dns-&gt;updown_flags;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        gc_free(&amp;applied-&gt;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        *applied =3D next;</span><br><spa=
n>         dns =3D applied;</span><br><span>     }</span><br><span> </span>=
<br><span>diff --git a/src/openvpn/dns=2Eh b/src/openvpn/dns=2Eh</span><br>=
<span>index 63a24fa=2E=2E2a4e44f 100644</span><br><span>--- a/src/openvpn/d=
ns=2Eh</span><br><span>+++ b/src/openvpn/dns=2Eh</span><br><span>@@ -197,6 =
+197,8 @@</span><br><span> </span><br><span> /**</span><br><span>  * Uses t=
he current DNS settings for dns-up and saves them for dns-down=2E</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * When the --dns server list=
 is empty, the DNS script can use a fallback</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * built from --dhcp-option=2E</span><br><span>  *=
 dns-down uses the saved settings and releases the copy=2E</span><br><span>=
  *</span><br><span>  * @param   up          Boolean to set this call to &q=
uot;up&quot; when true</span><br><span>diff --git a/src/openvpn/options=2Ec=
 b/src/openvpn/options=2Ec</span><br><span>index 178bbf0=2E=2E4b98662 10064=
4</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/src/o=
penvpn/options=2Ec</span><br><span>@@ -2871,8 +2871,7 @@</span><br><span>  =
* @brief Postprocess DNS related settings</span><br><span>  *</span><br><sp=
an>  * Discard existing --dhcp-options from the env if needed and possibly<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">- * replace them with v=
alues from --dns=2E If no --dns servers are set copy</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- * the --dhcp-option values over for --dns-=
updown runs=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * re=
place them with values from --dns=2E</span><br><span>  *</span><br><span>  =
* @param o     pointer to the options struct</span><br><span>  * @param es =
   env set to modify potentially</span><br><span>@@ -2927,44 +2926,7 @@</sp=
an><br><span>         }</span><br><span>     }</span><br><span> </span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    if (!dns-&gt;servers)</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        /* Copy --dhcp-options to dns_optio=
ns */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        struct d=
hcp_options *dhcp =3D &amp;dns-&gt;from_dhcp;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        if (dhcp-&gt;dns_len || dhcp-&gt;dns6_len)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-            struct dns_domain **entry =3D &amp;dns-&gt;=
search_domains;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
      ALLOC_OBJ_CLEAR_GC(*entry, struct dns_domain, &amp;dns-&gt;gc);</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-            struct dns_doma=
in *domain =3D *entry;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-            domain-&gt;name =3D dhcp-&gt;domain;</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-            entry =3D &amp;domain-&gt;next;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-            for (unsigned int i =3D 0; i &lt; =
dhcp-&gt;domain_search_list_len; ++i)</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-            {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                ALLOC_OBJ_CLEAR_GC(*entry, struct dns_domain, &amp;=
dns-&gt;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
       struct dns_domain *search_domain =3D *entry;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                search_domain-&gt;name =3D =
dhcp-&gt;domain_search_list[i];</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-                entry =3D &amp;search_domain-&gt;next;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-            }</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-            struct dns_server *server =3D dns_server_get(&amp=
;dns-&gt;servers, 0, &amp;dns-&gt;gc);</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-            const size_t max_addrs =3D SIZE(server-&gt;add=
r);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            for (u=
nsigned int i =3D 0; i &lt; dhcp-&gt;dns_len &amp;&amp; server-&gt;addr_cou=
nt &lt; max_addrs; ++i)</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-            {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
          server-&gt;addr[server-&gt;addr_count]=2Ein=2Ea4=2Es_addr =3D hto=
nl(dhcp-&gt;dns[i]);</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
               server-&gt;addr[server-&gt;addr_count]=2Efamily =3D AF_INET;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                serve=
r-&gt;addr_count +=3D 1;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-            }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
       for (unsigned int i =3D 0; i &lt; dhcp-&gt;dns6_len &amp;&amp; serve=
r-&gt;addr_count &lt; max_addrs; ++i)</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-            {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                server-&gt;addr[server-&gt;addr_count]=2Ein=2Ea6 =
=3D dhcp-&gt;dns6[i];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                server-&gt;addr[server-&gt;addr_count]=2Efamily =3D AF_INET=
6;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                ser=
ver-&gt;addr_count +=3D 1;</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-            }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    else if (o-&gt;up_script &a=
mp;&amp; !dns_updown_user_set(dns) &amp;&amp; !dns_updown_forced(dns))</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (dns-&gt;servers =
&amp;&amp; o-&gt;up_script &amp;&amp; !dns_updown_user_set(dns) &amp;&amp; =
!dns_updown_forced(dns))</span><br><span>     {</span><br><span>         /*=
 Set foreign option env vars from --dns config */</span><br><span>         =
const struct dns_domain *d =3D dns-&gt;search_domains;</span><br></pre><p>T=
o view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2415?us=
p=3Demail">change 2415</a>=2E To unsubscribe, or for help writing mail filt=
ers, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">=
settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMess=
age"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vie=
wAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2415?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/=
></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: Icb1658c727d464bb254a024b8ea55d0494ca23e5 </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2415 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-O=
wner: Marco Baffo &lt;marco@mandelbit=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-dev=
el@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body>=
</html>
--HPeDEOwlerQ=--


--===============8160412148947430112==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8160412148947430112==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8160412148947430112==--

