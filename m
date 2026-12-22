Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F3F606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FsWOaAsc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hRYzdtbz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cYn8gcRh;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjmQ/qGe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=q8CJS/rJuneoeh4vMx6DtscfKePPtEr7D0eYNTpNcyA=; b=FsWOaAscEz24W4VxgcfvrxUq7j
	97yb6lcqQT72y1nx1pC2J1DUZRIG4M28cUX/uALWuTgH46Wa1baTo56zt1XCfQEPnPjkKOAthamFj
	LsgxqrdVdHaoNw2mD3bBzfXeg5u9OIhSaW7s+mohnJcYO1sDW4mLZV25/Qtwedi869UA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg1jr-000000006SB-2qaQ;
	Tue, 22 Dec 2026 15:25:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chenwei791129@gmail.com>) id 1xg1jq-000000006S5-1vDW
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 15:25:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=d/gjmzwnwpje0nxQ5dD9+8VWJgTBH0TFw8SvB3Ji+6E=; b=hRYzdtbzp38T1d/z62ypkV6RD3
 sFlGtFPvp+GB+6aAENn0xC3wRVrcWkBAtqj7LO1AUX/dI1b9V6wO3tBNBBMRqGbKZdI2Xwkkk/bnv
 aUlrugSghRv5BzJ+QtqlNl6dwWyGK6Bh0AXkilfS6OiWSedf/UvFzlo8Tww1Cf/sTNYw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=d/gjmzwnwpje0nxQ5dD9+8VWJgTBH0TFw8SvB3Ji+6E=; b=cYn8gcRhv/yPXEDc7FwifElCbL
 2uFzatps+VBkrKJP1DDKGVyJbPmJFr+dwnwSog615maoo/97GNgz0e2Pq79CLd2Q0HT9u6E650aR9
 5h+UapL+xtCA2TQPk2FjX5MmHRrVPGlSPKKoxacvQNyxOIdR61RqjdE3VZ/rhIJlRhes=;
Received: from mail-pg1-f170.google.com ([209.85.215.170])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg1jm-0000000060V-2xVE for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 15:25:18 +0000
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-ce14d974ca7so291761a12.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 07:25:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797953109; x=1798557909; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=d/gjmzwnwpje0nxQ5dD9+8VWJgTBH0TFw8SvB3Ji+6E=;
 b=wjmQ/qGefJJbVGZ6oLQKd7jssEg1NJNRGAcAT8ZBmStDn2hHhzIcIJ8ghmP+ziq21d
 usFxnNc6C/YOlbtXKhzVAE5naTdr4bdzIeHTOFu4CI8zGVtEsI+38hdXhh0dkLwBESu5
 L2Oh5NUxoOEEFoCMKK3QvkltTppSA8gWlVXGsAjCTwVYqiyhCJ1X8Mg495c6K27+GXxV
 u9RU8vXGuGTqn0KIUobzChoAJAmoAR8L8an7WYe3Yv7sZJk3n82v1pWPXQMCPeDxmtoR
 ZyM5N+m920r1hdQvIIFS+Lclhv7Xy4iAiOoJS8wf449ibVRZ8yiQiwpMd5aiiLdavYLl
 Ky4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797953109; x=1798557909;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d/gjmzwnwpje0nxQ5dD9+8VWJgTBH0TFw8SvB3Ji+6E=;
 b=w/JgNgTELctRvr4zTpyVV3XWaU4//8+8Ykrjo0dkK+VWWkIY6+V+NuQFVh1BBjYRA6
 f+3ictnCdJi+cK3+JL/RaQAlrf7wbXoDqE4VFkNxXPxYn/8veyMkQruJkEkYtLDt2jP7
 nUgA1gO7J1wb9SVMDMnH/BxRPt3VHw7dHRMqpQ1W8FHz4B04KlbE/ai02wnzIpiA0zzC
 3D/6IdXDGNeQ21Ieq6hPFfB8qeiN9pwKBFYMWsgrWXtxL392ZUIn7pi+clyYJoFzHA0+
 jyb4KSNcsXOWmTAvgwrCHa+n4RWhzp4Z727gVUYga5oWKTQuPWFi569AqLA8J3Om2CfG
 8TZQ==
X-Gm-Message-State: AB4q+uEHlrhL839HbfPauX9ntC1DmnVrAJHfwp+Jc/SFkJSaPwLpE4cn
 i5WwJL8fQKeDstLkkZlRzn3nRidZ5ZAgykeg42awLnzAnePKgNUWiGww2VZhd49F9Ks=
X-Gm-Gg: AZFdTZcgcqMhghgBKVgM6rSjK1xmnk0ikt4YWe+IpW4eclTN+tDJnCkGyCF5ynaGW6J
 uBuAh+eQdX4dsxNgDvKhhZospsVZLHJU2Br5//tO5pueuTvweqI4rmY48wRyWpzhBXIput4upsA
 HQlHMc0JLxpVVJj1X54LG8vVPU3BA96eSjeLK7JtOALQPHi99nKODWEVx6Hxqt5R/tGmr97Ukkf
 7X7eIydFDdjdGgoe7VMgd9A3lWDJn1bYWDFrJNvAYgMHntRaLAhb3d8/xeXv2ln2/Xpc0h/csmZ
 yr9ZoUYZYhv1U/FwzsRkVGDhiKBxnWcQFvXCn2TcskeGBEtuMwMrg2AUGRHcsi/BB2nQfQQ9+V2
 Os5k+BrAgThqre1B8Z9T0+xF2/f3Eej28nK5f2xrhbgHK+TB9TMFuontUsMdhQFdMtfWiS1dy5K
 +htodzSQRaX1IyZps1BVaZo3spsAP5B8D2xMHydxnb0m2ap9bozGsMfqtQHSfejhZd0WUnUsSpb
 PbdWS8HPFFqqtB2njidIUIIoBPWq1oPh/hi6FeyhlRyzXKz0jyA/RfjprW3Z5mq2X1K/yZE/C5Q
 e28pvlIwFCDKON4Ro9G09zwzbhzjb7x7I8sIMQ3rWUhKEnb7T0BKkKvSm7zj61kSQ/VcoBdjhDj
 MuQlu9e0ortAuT6AceK/65KlDp5ZT4YW8EQBKm1O10lE=
X-Received: by 2002:a17:90a:e7ce:b0:3bb:ae46:1297 with SMTP id
 98e67ed59e1d1-3bbbb7c1e84mr2004206a91.54.1797953108694; 
 Tue, 22 Dec 2026 07:25:08 -0800 (PST)
Received: from localhost.localdomain (122-116-94-179.hinet-ip.hinet.net.
 [122.116.94.179]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db76246sm10718918a91.4.2026.12.22.07.25.07
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 22 Dec 2026 07:25:08 -0800 (PST)
From: Chen-Wei Sun <chenwei791129@gmail.com>
To: openvpn-devel@lists.sourceforge.net
Date: Tue, 22 Dec 2026 23:25:05 +0800
Message-ID: <20261222152505.63096-1-chenwei791129@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xg1jm-0000000060V-2xVE
Subject: [Openvpn-devel] [PATCH] macOS: Allow reporting the hardware MAC
 address in IV_HWADDR
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Gert Doering <gert@greenie.muc.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On macOS, Private Wi-Fi Address can cause IV_HWADDR to differ from
the hardware address registered with a VPN server. Users may have
to disable this privacy feature on each Wi-Fi network to connect.

Let a VPN profile request the hardware address of the IPv4 default
route interface without disabling Private Wi-Fi Address. Accept
use-real-mac-address-as-iv-hwaddr only in configuration files, not
on the command line or via server push.

Use SystemConfiguration only when sending full peer information.
Omit IV_HWADDR if the hardware address is unavailable. Leave the
default behaviour and the push-peer-info setting unchanged.

Signed-off-by: Chen-Wei Sun <chenwei791129@gmail.com>
---
Target branch: master
Base commit: 730aacbb59552c8e250cae96b8cb503b402f5049

This follows up on the RFC:
https://sourceforge.net/p/openvpn/mailman/message/59452624/

Thanks to Jonathan K. Bullard and Gert Doering for the feedback.
Unlike the command-line-only approach discussed in the RFC, this
patch lets a VPN provider request the hardware address in a profile.
A stable address can identify a device across networks, so the manual
recommends using the option only with trusted servers.

On macOS arm64, I also built the patch with Autotools using
./configure --enable-werror and make -j4. make check passed (21 passed,
2 skipped). t_server_null.sh and t_client.sh were skipped because their
local .rc files were not configured.

I built OpenVPN on macOS arm64 with CMake and tested configuration
file parsing, command-line and server push rejection, and peer info
reporting. I also tested the same change in Tunnelblick's bundled
OpenVPN against a live VPN. The existing profile failed the server's
device check. With the option added, the connection succeeded. I did
not inspect the raw IV_HWADDR value on the server.

 CMakeLists.txt                      |  4 ++++
 Changes.md                          |  7 ++++++
 configure.ac                        |  1 +
 doc/man-sections/client-options.rst | 11 +++++++++
 src/openvpn/init.c                  |  1 +
 src/openvpn/options.c               | 17 ++++++++++++++
 src/openvpn/options.h               |  1 +
 src/openvpn/ssl.c                   | 47 ++++++++++++++++++++++++++++++++++++-
 src/openvpn/ssl_common.h            |  1 +
 9 files changed, 89 insertions(+), 1 deletion(-)

diff --git a/CMakeLists.txt b/CMakeLists.txt
index 97aa81b2..346f7982 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -667,6 +667,10 @@ add_executable(openvpn ${SOURCE_FILES})
 
 add_library_deps(openvpn)
 
+if (APPLE)
+    target_link_libraries(openvpn PUBLIC "-framework SystemConfiguration" "-framework CoreFoundation")
+endif ()
+
 target_compile_options(openvpn PRIVATE -DDEFAULT_DNS_UPDOWN=\"${DNS_UPDOWN_PATH}\")
 
 if(MINGW)
diff --git a/Changes.md b/Changes.md
index a2f2a692..3e18d3ca 100644
--- a/Changes.md
+++ b/Changes.md
@@ -78,6 +78,13 @@
 
 ## New features
 
+* **Optional hardware MAC address reporting on macOS**
+
+  With `--push-peer-info`, a client configuration can now request the
+  hardware MAC address of the IPv4 default route interface in `IV_HWADDR`
+  using `use-real-mac-address-as-iv-hwaddr`. This leaves Private Wi-Fi
+  Address enabled but can identify the device across networks.
+
 * **Multi-socket support for servers**
 
   OpenVPN servers now can listen on multiple sockets at the same time. Multiple
diff --git a/configure.ac b/configure.ac
index 803498d0..1008105a 100644
--- a/configure.ac
+++ b/configure.ac
@@ -338,6 +338,7 @@ case "$host" in
 		;;
 	*-*-darwin*)
 		AC_DEFINE([TARGET_DARWIN], [1], [Are we running on Mac OS X?])
+		LIBS="${LIBS} -framework SystemConfiguration -framework CoreFoundation"
 		AC_DEFINE_UNQUOTED([TARGET_PREFIX], ["M"], [Target prefix])
 		AC_SUBST([DNS_UPDOWN_TYPE], ["macos"])
 		have_tap_header="yes"
diff --git a/doc/man-sections/client-options.rst b/doc/man-sections/client-options.rst
index 16309f90..8d429485 100644
--- a/doc/man-sections/client-options.rst
+++ b/doc/man-sections/client-options.rst
@@ -491,6 +491,17 @@ configuration.
         Client environment variables whose names start with
         :code:`UV_`
 
+--use-real-mac-address-as-iv-hwaddr
+  On macOS, set ``IV_HWADDR`` to the IPv4 default route interface's
+  hardware MAC address instead of its current MAC address. If the route or
+  hardware address is unavailable, omit ``IV_HWADDR``. This option does
+  not enable ``--push-peer-info`` or change the interface's address.
+
+  This option is disabled by default. Set it only in a client configuration
+  file, not on the command line. The server cannot push it. Use it only
+  with trusted servers: the hardware address can identify the device across
+  networks even when Private Wi-Fi Address is enabled.
+
 --remote args
   Remote host name or IP address, port and protocol.
 
diff --git a/src/openvpn/init.c b/src/openvpn/init.c
index fdb26ab5..d43aaf99 100644
--- a/src/openvpn/init.c
+++ b/src/openvpn/init.c
@@ -3256,6 +3256,7 @@ do_init_crypto_tls(struct context *c, const unsigned int flags)
     to.single_session = options->single_session;
     to.mode = options->mode;
     to.pull = options->pull;
+    to.use_real_mac_address_as_iv_hwaddr = options->use_real_mac_address_as_iv_hwaddr;
     if (options->push_peer_info) /* all there is */
     {
         to.push_peer_info_detail = 3;
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 68d80628..9a75de8b 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -272,6 +272,10 @@ static const char usage_message[] =
     "                   ICMPv6 host unreachable packets to the client.\n"
     "--client-nat snat|dnat network netmask alias : on client add 1-to-1 NAT rule.\n"
     "--push-peer-info : (client only) push client info to server.\n"
+#ifdef TARGET_DARWIN
+    "--use-real-mac-address-as-iv-hwaddr : Use the hardware MAC for IV_HWADDR with\n"
+    "                  --push-peer-info (macOS, configuration file only).\n"
+#endif
     "--setenv name value : Set a custom environmental variable to pass to script.\n"
     "--setenv FORWARD_COMPATIBLE 1 : Relax config file syntax checking to allow\n"
     "                  directives for future OpenVPN versions to be ignored.\n"
@@ -7282,6 +7286,19 @@ add_option(struct options *options, char *p[], bool is_inline, const char *file,
         VERIFY_PERMISSION(OPT_P_GENERAL);
         options->single_session = true;
     }
+#ifdef TARGET_DARWIN
+    else if (streq(p[0], "use-real-mac-address-as-iv-hwaddr") && !p[1])
+    {
+        VERIFY_PERMISSION(OPT_P_GENERAL);
+        /* Only read_config_file() increments level; config strings also have a file label. */
+        if (level == 0)
+        {
+            msg(msglevel, "--%s is only allowed in a configuration file", p[0]);
+            goto err;
+        }
+        options->use_real_mac_address_as_iv_hwaddr = true;
+    }
+#endif
     else if (streq(p[0], "push-peer-info") && !p[1])
     {
         VERIFY_PERMISSION(OPT_P_GENERAL);
diff --git a/src/openvpn/options.h b/src/openvpn/options.h
index 0112c5fb..57357bb2 100644
--- a/src/openvpn/options.h
+++ b/src/openvpn/options.h
@@ -683,6 +683,7 @@ struct options
     bool single_session;
 
     bool push_peer_info;
+    bool use_real_mac_address_as_iv_hwaddr;
 
     bool tls_exit;
 
diff --git a/src/openvpn/ssl.c b/src/openvpn/ssl.c
index 86543e83..a8693ab3 100644
--- a/src/openvpn/ssl.c
+++ b/src/openvpn/ssl.c
@@ -56,6 +56,9 @@
 
 #include "crypto_epoch.h"
 #include "ssl.h"
+#ifdef TARGET_DARWIN
+#include <SystemConfiguration/SystemConfiguration.h>
+#endif
 #include "acc.h"
 #include "ssl_verify.h"
 #include "ssl_backend.h"
@@ -1915,6 +1918,38 @@ read_string(struct buffer *buf, char *str, const unsigned int capacity)
     return len;
 }
 
+#ifdef TARGET_DARWIN
+static void
+push_hardware_address(struct buffer *out, const char *iface)
+{
+    CFArrayRef interfaces = SCNetworkInterfaceCopyAll();
+    if (!interfaces)
+    {
+        return;
+    }
+
+    for (CFIndex i = 0; i < CFArrayGetCount(interfaces); ++i)
+    {
+        SCNetworkInterfaceRef interface = CFArrayGetValueAtIndex(interfaces, i);
+        CFStringRef name = SCNetworkInterfaceGetBSDName(interface);
+        char bsd_name[IFNAMSIZ];
+        if (name && CFStringGetCString(name, bsd_name, sizeof(bsd_name), kCFStringEncodingASCII)
+            && strcmp(bsd_name, iface) == 0)
+        {
+            CFStringRef address = SCNetworkInterfaceGetHardwareAddressString(interface);
+            char mac[sizeof("00:00:00:00:00:00")];
+            if (address && CFStringGetLength(address) == sizeof(mac) - 1
+                && CFStringGetCString(address, mac, sizeof(mac), kCFStringEncodingASCII))
+            {
+                buf_printf(out, "IV_HWADDR=%s\n", mac);
+            }
+            break;
+        }
+    }
+    CFRelease(interfaces);
+}
+#endif
+
 static char *
 read_string_alloc(struct buffer *buf)
 {
@@ -2090,7 +2125,17 @@ push_peer_info(struct buffer *buf, const struct tls_multi *multi, struct tls_ses
             /* push mac addr */
             struct route_gateway_info rgi;
             get_default_gateway(&rgi, 0, session->opt->net_ctx);
-            if (rgi.flags & RGI_HWADDR_DEFINED)
+#ifdef TARGET_DARWIN
+            if (session->opt->use_real_mac_address_as_iv_hwaddr)
+            {
+                if (rgi.flags & RGI_IFACE_DEFINED)
+                {
+                    push_hardware_address(&out, rgi.iface);
+                }
+            }
+            else
+#endif
+                if (rgi.flags & RGI_HWADDR_DEFINED)
             {
                 buf_printf(&out, "IV_HWADDR=%s\n", format_hex_ex(rgi.hwaddr, 6, 0, 1, ":", &gc));
             }
diff --git a/src/openvpn/ssl_common.h b/src/openvpn/ssl_common.h
index 3736cc22..6e6fbf51 100644
--- a/src/openvpn/ssl_common.h
+++ b/src/openvpn/ssl_common.h
@@ -337,6 +337,7 @@ struct tls_options
      *     enabled by --push-peer-info
      */
     int push_peer_info_detail;
+    bool use_real_mac_address_as_iv_hwaddr;
     int transition_window;
     int handshake_window;
     interval_t packet_timeout;
-- 
2.98.0



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
