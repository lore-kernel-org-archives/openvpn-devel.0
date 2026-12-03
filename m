Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82682606A336
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WqK5FV+o;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dtjdyRh5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Mwnnqr40;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dbxhnAxt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BtEHjlOWo5MdjCB4xHktSGCUJL5kyqqtkWV3bfqCkzA=; b=WqK5FV+ou/IVVU63TW48CGUTBm
	mcpvux0FDGwN6nqOOAsT+tMrhp/CejtV1maVhhd7o8t3fBywZh80Ne+WkqYyoE6d/P8GUrKiDhFjR
	I2cib9kSku1RFnHsnMySlqxYsOuwuPVJQs/VIdpKK/K62SXEZtWjyUDyZ4/jluIfNAfk=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7Fs-000000008DB-0z5j;
	Thu, 03 Dec 2026 13:53:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ7Fr-000000008D4-2CAe
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:53:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LJicuIt19XLmkK541CygqiVcXv1lnT+MSPQVmsX2WAk=; b=dtjdyRh5QQfrSBBGzySPPrEvTv
 FRn3jfMEr3Ft+dte5TapeTCMrt1jbdkDJjHDgNS7fhLsKEn7ptI4oGA5r8TRJqz63pdmnyBL69hPi
 RG+XEDMYpx5ofpKZIkV+nlFuc/UpcYTyHRmPJYY9q7sThLUsNNUhEM+Qfj6CTYa2ZP2Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LJicuIt19XLmkK541CygqiVcXv1lnT+MSPQVmsX2WAk=; b=Mwnnqr405a+3qR6yQyviapEo+6
 MeuVxbi86w8t6AQpop33YkkEKKj2djJvKbsMjkKtnfmOeEr1yCfntgaV1z61GVh64QLV9SasIIphX
 bQxhwmaoAdv+meIerESdFyuNR/qI3y2pjJk8xHsPUPRpgs+wJ69x92mhoGB4dTM0affU=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ7Fp-000000008IS-1paE for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:53:47 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so101265585e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 05:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796306019; x=1796910819; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LJicuIt19XLmkK541CygqiVcXv1lnT+MSPQVmsX2WAk=;
 b=dbxhnAxtw6hQYX4qaVCvQS/zZ64lJcli+vr5mLtgs2exw+iRECS18DDCmt8UlU6FI1
 U445MtenROdtBYqs+TX92DbE4loFnuZ1OfTMGx0gN/conZwGKRamy30ptLkIMeaFSpIg
 jtNs3XTYnIzr8F5f6ky5KVP6XIKCo5OIcszD2lmlNdWkiXol7eer2n0PeN/Yk6n+1cQh
 3XcfGNZ4udLgaWbMr3g/JpBNbus0sDt3C7q9h5aFl55pbcUXS8nMptm0rojoLEsna6PH
 6v3Z4t+aMXoE1qyc8T2VghM3J/tllT4Eu3ZYaFllPmz6v2oE0UaWZZLEkOhda031jQKA
 6pOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796306019; x=1796910819;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LJicuIt19XLmkK541CygqiVcXv1lnT+MSPQVmsX2WAk=;
 b=a6Ck5qplbJwOcipX6Nry4UkxL9z5ajqekFfMjcJHGbJGZx/H2Z+QZn1wJwpk+8O4UA
 CGYQiDoiQ6Q5luRcDsBY/Q3CpJfK5hJwrb2BfZiqwaMQNdfbU9teK/MVlH4yMIaZB48z
 lVZ5lLxLPaejmQc767AQVyjvM73QJfDG4PeOQ1722Vu8EkOtwaOMfpOrhneU7yRZzNg2
 5ZBljzMXURKjn+r7XkDt9tt3So4IlpBQ915EdVk9jNA1BRWvXMmia/IEo0VLZgRT/VcC
 jVW3mNn9+BFrcVCHQ3dzNMf4d0d7NFrO0XIepGcGX9+yQKSMs2iGptx5nKElqCw7BKwb
 c+9w==
X-Gm-Message-State: APuU4Z+TGfRRe/fjVlYkaplKeR4vjsYgJCpZxbiRjAuddbL8vsS+MU8n
 VPNBaHYnQ9n4U7JACStdvRlLGDR/5CF7+U8J4+03dD/uANaPl1NEXWNujfLeYqo7SoPvzR4Ymb7
 ayHkp8Nw4AzVUE5mtT20KYFPt2HwseskqVNhCmZCfSLXbbFsqnFEndxgT25Fi9EVTl+Yt7/YKZU
 G6qanKsA==
X-Gm-Gg: AZFdTZde09Ec4I681MISrht0rHq/pzq0oN98MO/LknJOUauwAvoN5SuxufnWVZ2TrvR
 tHsr3quZ2/9ie4tCZlu+qyjptEkwlTY67PxlRz7Bj/TuX0bsumbJxs4FWH6dVGrvhBSO6UAtWrP
 34XfvTAUGCibcieC4a7BX0L4yKZtb9LXESpPL2lK0+Lj1oQDzyx1j8mWPoOxODo6NznIVMOahCh
 0eyMIJmeBS+jLg8lJadLMIluXEhr4katg0f8YkJf/5wU6lrB8kz/DfwbHF2osO192Atp1ehqx0I
 r03TNHTZ9Lrm/uR/0Ow/ZKplUaDhX6nWoNeGo331SyfBiBlEq1tQVNxdrxwYkSgMM+hcek0zx7c
 gwrcQx0wSYuYFOCGAJAtMC2v1UHStG6tSlYt/F9fr/rJkj8Pl1Pzy+nrTki7QXCB114HS0/M8+J
 EpmcxRfLhcM56BB0gJiiWAyWeUJA4MCm9uu120eaL8fdy9I5Kn2QxrVIjzzNu2aG4bM5bjJngUo
 rNwsZ1yt+oNFtoBOtUDUoUyVYfLRcbeuNbWdg03Hy3J5BGZwn0LyLSGaDu3gjgs/DFAJGw+Nr/V
 M0DmlbF5wpVvZywrbBA5TU+3voJt3QK2iatzZUF4de0Oh2ktK7KcZrsHYlMH8MUQ0dKDD3TEC4i
 vmGEKB0QF/ZYEpqsCwBtUUPvdUId64pO/dQ1RKehcL7FcgzVTdcDxYp0qdnRdzi4SasA30BlpgT
 kfXKNq5MK5p/NQ5Q==
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id
 5b1f17b1804b1-4bb88938d2dmr820233815e9.32.1796306018446; 
 Thu, 03 Dec 2026 05:53:38 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbdff50723sm117381795e9.0.2026.12.03.05.53.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 05:53:38 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 13:53:33 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 9
X-Gerrit-Change-Id: I695967524bb9e83887b8c07d0d09baff6e41acf4
X-Gerrit-Change-Number: 2037
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2037?usp=email>
X-Gerrit-Commit: 39fedf5f15fbcf1163ee77f64262f8e1068a93e9
In-Reply-To: <gerrit.1793043747000.I695967524bb9e83887b8c07d0d09baff6e41acf4@gerrit.openvpn.net>
References: <gerrit.1793043747000.I695967524bb9e83887b8c07d0d09baff6e41acf4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzMDQzNzQ3MDAwLkk2OTU5Njc1MjRiYjllODM4ODdiOGMwN2QwZDA5YmFmZjZlNDFhY2Y0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <22a0cd0252ff64292e0f72d4903b638fb4270a77-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZ7Fp-000000008IS-1paE
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Add python scripts
 that demonstrate the ACC protocol
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 ralf@mandelbit.com
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2583168309940410737=="
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,
	T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2583168309940410737==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="PqEjefPTepw="; charset=UTF-8

--PqEjefPTepw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Mateusz Mazurek, Ralf Lici=2E

Arne S=
chwabe has uploaded a new patch set (#9)=2E ( https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2037?usp=3Demail )


Change subject: Add python scripts that =
demonstrate the ACC protocol
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

Add python scripts that demonstrate the ACC protocol

This=
 adds a small protocol called sys_info that let's the server
query various =
details about the client to demonstrate the capabilities
of the ACC functio=
nality=2E

Change-Id: I695967524bb9e83887b8c07d0d09baff6e41acf4
Signed-off-=
by: Arne Schwabe <arne@rfc2549=2Eorg>
---
A sample/management/acc_sysinfo_c=
lient_demo=2Epy
A sample/management/acc_sysinfo_server_demo=2Epy
2 files ch=
anged, 297 insertions(+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvp=
n=2Enet:29418/openvpn refs/changes/37/2037/9

diff --git a/sample/managemen=
t/acc_sysinfo_client_demo=2Epy b/sample/management/acc_sysinfo_client_demo=
=2Epy
new file mode 100755
index 0000000=2E=2E2c3e3cf
--- /dev/null
+++ b/s=
ample/management/acc_sysinfo_client_demo=2Epy
@@ -0,0 +1,156 @@
+#!/usr/bin=
/env python3
+# Copyright (c) 2026 OpenVPN Inc <sales@openvpn=2Enet>
+# Cop=
yright (c) 2026 Arne Schwabe <arne@rfc2549=2Eorg>
+#
+# Permission is hereb=
y granted, free of charge, to any person obtaining a copy
+# of this softwa=
re and associated documentation files (the "Software"), to deal
+# in the S=
oftware without restriction, including without limitation the rights
+# to =
use, copy, modify, merge, publish, distribute, sublicense, and/or sell
+# c=
opies of the Software, and to permit persons to whom the Software is
+# fur=
nished to do so, subject to the following conditions:
+#
+# The above copyr=
ight notice and this permission notice shall be included in all
+# copies o=
r substantial portions of the Software=2E
+#
+# THE SOFTWARE IS PROVIDED "A=
S IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+# IMPLIED, INCLUDING BUT N=
OT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+# FITNESS FOR A PARTICULA=
R PURPOSE AND NONINFRINGEMENT=2E IN NO EVENT SHALL THE
+# AUTHORS OR COPYRI=
GHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
+# LIABILITY, WHETHER=
 IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
+# OUT OF OR IN=
 CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
+# SOFTWA=
RE=2E
+
+# This implements a small demonstration of using the
+# OpenVPN Ac=
cess Server Management Interface (OMI) and an app Custom Control
+# protoco=
l (sys_info) to retrieve a number of system information from the
+# client =
and push them to the server=2E To use this use on the server
+
+# --managem=
ent-client-auth
+# --app-custom-control sys_info
+# --management /path/to/a=
cc_sysinfo_server_demo=2Epy unix-script
+
+# and on the client
+# --app-cus=
tom-control sys_info
+# --management /path/to/acc_sysinfo_client_demo=2Epy =
unix-script
+
+# Note this is just a demonstration and not a production-rea=
dy solution=2E
+# When modifying this code, keep the security in mind=2E It=
 is easy to
+# introduce a security problem when executing commands on the =
client=2E
+
+import asyncio
+import json
+import logging
+import os
+import=
 platform
+import subprocess
+from asyncio import CancelledError, Future
+
=
+logging=2EbasicConfig()
+
+from omi_tools import run_main, start_managemen=
t_protocol, ConnectData
+from omi_client_protocol import OMIClientProtocol
=
+
+logger =3D logging=2EgetLogger(__name__)
+logger=2EsetLevel(logging=2EIN=
FO)
+
+
+class OmiSysInfoClientProtocol(OMIClientProtocol):
+    def __init=
__(self, finish_future: Future, connect_data: ConnectData):
+        super(=
)=2E__init__(finish_future, connect_data)
+
+    async def receive_acc_sys_=
info(self, acc_message: bytes) -> None:
+        logger=2Edebug(f"Received =
sys_info message: {acc_message!r}")
+        try:
+            msg =3D json=
=2Eloads(acc_message)
+
+            await self=2Esend_info_response(msg)
+=
        except Exception as e:
+            logger=2Eerror(f"Error processi=
ng sysinfo request: {e}")
+
+    async def send_info_response(self, msg: di=
ct) -> None:
+        response =3D {}
+        if msg=2Eget("uname", False)=
:
+            response['uname'] =3D platform=2Euname()=2E_asdict()
+
+    =
    if msg=2Eget("username", False):
+            try:
+                res=
ponse['username'] =3D os=2Egetlogin()
+            except OSError as ose:
+=
                response['username'] =3D f"(error encountered fetching user=
name: {ose})"
+
+        if msg=2Eget("hostname", False):
+            resp=
onse['hostname'] =3D platform=2Enode()
+
+        if msg=2Eget("dns-google=
=2Ecom", False):
+            try:
+                loop =3D asyncio=2Eget_=
running_loop()
+                addrs =3D [x[4][0] for x in await loop=2Ege=
taddrinfo('google=2Ecom', 443)]
+                response["dns-google=2Ecom=
"] =3D addrs
+
+            except Exception as e:
+                logger=
=2Eerror(f"Error resolving DNS for google=2Ecom: {e}", exc_info=3DTrue)
+  =
              response["dns-google=2Ecom"] =3D None
+
+        if msg=2Eget=
("route", False):
+            response['route'] =3D await self=2Eget_route=
s(False)
+
+        if msg=2Eget("route6", False):
+            response['r=
oute6'] =3D await self=2Eget_routes(True)
+
+        msg =3D json=2Edumps(r=
esponse)=2Eencode()
+
+        await self=2Esend_acc_msg("sys_info", msg)
+=

+    @staticmethod
+    async def get_routes(v6: bool) -> str:
+        tr=
y:
+            if platform=2Esystem() =3D=3D 'Linux':
+                if =
not os=2Epath=2Eexists('/usr/sbin/ip'):
+                    return "Comman=
d /usr/sbin/ip does not exist"
+                cmd =3D '/usr/sbin/ip'
+   =
             if v6:
+                    args =3D ['-6', 'route', 'show']
+=
                else:
+                    args =3D ['-4', 'route', 'show']=

+            elif platform=2Esystem() =3D=3D 'Darwin' or platform=2Esystem=
() =3D=3D 'FreeBSD':
+                # FreeBSD and macOS
+                =
if os=2Epath=2Eexists('/usr/sbin/netstat'):
+                    cmd =3D '/=
usr/sbin/netstat'
+                else:
+                    cmd =3D '/usr=
/bin/netstat'
+
+                if v6:
+                    args =3D ['-f'=
, 'inet6', '-rn']
+                else:
+
+                    args =3D ['=
-f', 'inet', '-rn']
+            else:
+                return "Unsupported=
 platform"
+
+            proc =3D await asyncio=2Esubprocess=2Ecreate_subp=
rocess_exec(cmd, *args, stdout=3Dsubprocess=2EPIPE)
+
+            output, =
_ =3D await asyncio=2Ewait_for(proc=2Ecommunicate(), timeout=3D15)
+       =
 except (asyncio=2ETimeoutError, OSError):
+            proc=2Ekill()
+    =
        return "Timeout while waiting for command output"
+
+        return=
 output=2Edecode()
+
+
+async def main(connect_data: ConnectData):
+    tra=
nsport, protocol, finish_future =3D await start_management_protocol(connect=
_data, OmiSysInfoClientProtocol)
+
+    management_version =3D await protoc=
ol=2Emanagement_ready()
+    logger=2Edebug(f"Management interface version:=
 {management_version}")
+
+    await protocol=2Eset_bytecount_interval(5)
+=

+    try:
+        await finish_future
+    except CancelledError:
+      =
  # Ignore errors like ones caused by Control+C in the demo script
+       =
 pass
+
+
+if __name__ =3D=3D '__main__':
+    run_main(main)
diff --git a/=
sample/management/acc_sysinfo_server_demo=2Epy b/sample/management/acc_sysi=
nfo_server_demo=2Epy
new file mode 100755
index 0000000=2E=2E9918e11
--- /d=
ev/null
+++ b/sample/management/acc_sysinfo_server_demo=2Epy
@@ -0,0 +1,141=
 @@
+#! /usr/bin/env python3
+# Copyright (c) 2026 OpenVPN Inc <sales@openv=
pn=2Enet>
+# Copyright (c) 2026 Arne Schwabe <arne@rfc2549=2Eorg>
+#
+# Per=
mission is hereby granted, free of charge, to any person obtaining a copy
+=
# of this software and associated documentation files (the "Software"), to =
deal
+# in the Software without restriction, including without limitation t=
he rights
+# to use, copy, modify, merge, publish, distribute, sublicense, =
and/or sell
+# copies of the Software, and to permit persons to whom the So=
ftware is
+# furnished to do so, subject to the following conditions:
+#
+#=
 The above copyright notice and this permission notice shall be included in=
 all
+# copies or substantial portions of the Software=2E
+#
+# THE SOFTWAR=
E IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+# IMPLIED,=
 INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+# FITNESS=
 FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT=2E IN NO EVENT SHALL THE
+# A=
UTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
+# LI=
ABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,=

+# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS =
IN THE
+# SOFTWARE=2E
+
+# This implements a small demonstration of using t=
he
+# OpenVPN Access Server Management Interface (OMI) and an app Custom Co=
ntrol
+# protocol (sys_info) to retrieve a number of system information fro=
m the
+# client and push them to the server=2E To use this use on the serve=
r
+
+# --management-client-auth
+# --app-custom-control sys_info
+# --manag=
ement /path/to/acc_sysinfo_server_demo=2Epy unix-script
+
+# and on the cli=
ent
+# --app-custom-control sys_info
+# --management /path/to/acc_sysinfo_c=
lient_demo=2Epy unix-script
+
+# Note this is just a demonstration and not =
a production-ready solution=2E
+# When modifying this code, keep the securi=
ty in mind=2E It is easy to
+# introduce a security problem when executing =
commands on the client=2E
+
+import asyncio
+import json
+import logging
+i=
mport random
+from dataclasses import dataclass
+
+from omi_server_protocol=
 import OMIServerProtocol, ConnectedClient
+from omi_tools import run_main,=
 start_management_protocol, ConnectData
+
+logging=2EbasicConfig()
+logger =
=3D logging=2EgetLogger(__name__)
+logger=2EsetLevel(logging=2EINFO)
+
+
+@=
dataclass
+class SysInfoConnectedClient(ConnectedClient):
+    # Remember t=
he key-id that we authenticated
+    authenticated_kid: int =3D -1
+    use=
rname: str =3D ""
+    common_name: str =3D ""
+
+
+class OMISysInfoServerP=
rotocol(OMIServerProtocol):
+    def __init__(self, finish_future, connect_=
data: ConnectData):
+        super()=2E__init__(finish_future, connect_data=
)
+        self=2E_connected_client_class =3D SysInfoConnectedClient
+
+   =
 def client_event_ESTABLISHED(self, client: SysInfoConnectedClient, kid: in=
t, env: dict, extra: str):
+        logger=2Edebug(f"CLient connected: {cli=
ent}")
+
+        kid =3D client=2Eauthenticated_kid
+        client=2Euser=
name =3D env=2Eget("username", "(no username found)")
+        client=2Ecom=
mon_name =3D env=2Eget("common_name", "(no common name found)")
+        se=
lf=2Eadd_background_task(self=2E_send_sys_info_command(client, kid))
+
+   =
 def client_event_CONNECT(self, client: SysInfoConnectedClient, kid: int, e=
nv: dict, extra: str):
+        logger=2Edebug(f"Authenticating client {cli=
ent=2Ecid}, {kid}")
+        self=2Equeue_command(f"client-auth-nt {client=
=2Ecid} {kid}")
+        client=2Eauthenticated_kid =3D kid
+
+    def clie=
nt_event_REAUTH(self, client: SysInfoConnectedClient, kid: int, env: dict, =
extra: str):
+        logger=2Edebug(f"Re-authenticating client {client} on=
 re-negotiation")
+        _ =3D self=2Equeue_command(f"client-auth-nt {cli=
ent=2Ecid} {kid}")
+        client=2Eauthenticated_kid =3D kid
+
+    async=
 def _send_sys_info_command(self, client: SysInfoConnectedClient, kid: int)=
:
+        # Give the client some time to settle its routes
+        await =
asyncio=2Esleep(5)
+
+        if "sys_info" not in client=2Eacc_negotiated_=
protocols:
+            logger=2Einfo(
+                f"Client {client=2E=
cid} (Username: {client=2Eusername!r}, CN: {client=2Ecommon_name!r}) does n=
ot support sys_info protocol")
+            return
+
+        info =3D ["ro=
ute", "route6", "dns-google=2Ecom", "username", "hostname", "uname"]
+
+   =
     # Pick 3 random infos to request from the client
+        random=2Eshu=
ffle(info)
+        infos =3D info[:3]
+        request =3D {k: True for k =
in infos}
+
+        req_str =3D json=2Edumps(request)=2Eencode()
+
+      =
  logger=2Einfo(f"Sending sysinfo request for client {client=2Ecid} with in=
fos: {infos}")
+
+        acc_protocol =3D "sys_info"
+
+        await self=
=2Esend_acc_msg(client, kid, acc_protocol, req_str)
+
+    def receive_acc_=
client_sys_info(self, client: SysInfoConnectedClient, kid: int, acc_msg: by=
tes):
+        try:
+            logger=2Einfo(
+                f"Received=
 sysinfo from client {client=2Ecid} (Username: {client=2Eusername!r}, CN: {=
client=2Ecommon_name!r})")
+
+            response =3D json=2Eloads(acc_msg=
)
+            for key in response=2Ekeys():
+                logger=2Einfo=
(f"=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D {key!r} =3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D")
+                if isinstance(response[key],=
 str):
+                    for line in response[key]=2Esplit("\n"):
+     =
                   logger=2Einfo(repr(line))
+                else:
+      =
              logger=2Einfo(repr(response[key]))
+
+        except Exceptio=
n as e:
+            logger=2Eerror(f"Error processing sysinfo from client =
{client=2Ecid}: {e}")
+
+
+async def main(connect_data: ConnectData):
+    =
transport, protocol, finish_future =3D await start_management_protocol(conn=
ect_data, OMISysInfoServerProtocol)
+
+    management_version =3D await pro=
tocol=2Emanagement_ready()
+    logger=2Edebug(f"Management interface versi=
on: {management_version}")
+
+    await protocol=2Eenable_log()
+
+    awai=
t protocol=2Eset_bytecount_interval(5)
+
+    await finish_future
+
+
+if _=
_name__ =3D=3D '__main__':
+    run_main(main)

-- 
To view, visit https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2037?usp=3Demail
To unsubscribe, or for =
help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-B=
ranch: master
Gerrit-Change-Id: I695967524bb9e83887b8c07d0d09baff6e41acf4
G=
errit-Change-Number: 2037
Gerrit-PatchSet: 9
Gerrit-Owner: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-CC: Mateusz Mazurek
Gerrit-CC: Ralf Lici <=
ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>
Gerrit-Attention: Mateusz Mazurek
Gerrit-Attention: Ralf Lici=
 <ralf@mandelbit=2Ecom>

--PqEjefPTepw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Mateusz Mazurek, Ralf Lici=2E </p>
<p>Arne Schwabe <s=
trong>uploaded patch set #9</strong> to this change=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2037?usp=3Demail">View Change</a></=
p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;">Add python scripts that demonstrate the ACC protocol<br><br=
>This adds a small protocol called sys_info that let&#39;s the server<br>qu=
ery various details about the client to demonstrate the capabilities<br>of =
the ACC functionality=2E<br><br>Change-Id: I695967524bb9e83887b8c07d0d09baf=
f6e41acf4<br>Signed-off-by: Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;<br>---<=
br>A sample/management/acc_sysinfo_client_demo=2Epy<br>A sample/management/=
acc_sysinfo_server_demo=2Epy<br>2 files changed, 297 insertions(+), 0 delet=
ions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn refs/changes/37/2037/9</pre><pre style=3D"font-family: monospac=
e,monospace; white-space: pre-wrap;"><span>diff --git a/sample/management/a=
cc_sysinfo_client_demo=2Epy b/sample/management/acc_sysinfo_client_demo=2Ep=
y</span><br><span>new file mode 100755</span><br><span>index 0000000=2E=2E2=
c3e3cf</span><br><span>--- /dev/null</span><br><span>+++ b/sample/managemen=
t/acc_sysinfo_client_demo=2Epy</span><br><span>@@ -0,0 +1,156 @@</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#!/usr/bin/env python3</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+# Copyright (c) 2026 OpenVP=
N Inc &lt;sales@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+# Copyright (c) 2026 Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+# Permission is hereby granted, free o=
f charge, to any person obtaining a copy</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+# of this software and associated documentation files =
(the &quot;Software&quot;), to deal</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# in the Software without restriction, including without li=
mitation the rights</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# copies of the Sof=
tware, and to permit persons to whom the Software is</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# furnished to do so, subject to the foll=
owing conditions:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+# The above copyrigh=
t notice and this permission notice shall be included in all</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+# copies or substantial portions o=
f the Software=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+# THE SOFTWARE IS PR=
OVIDED &quot;AS IS&quot;, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+# IMPLIED, INCLUDING BUT NOT=
 LIMITED TO THE WARRANTIES OF MERCHANTABILITY,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRIN=
GEMENT=2E IN NO EVENT SHALL THE</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES=
 OR OTHER</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# LIABILIT=
Y, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+# OUT OF OR IN CONNECTION=
 WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+# SOFTWARE=2E</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+# This implements a small demonstration of using the</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+# OpenVPN Access Server Manageme=
nt Interface (OMI) and an app Custom Control</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+# protocol (sys_info) to retrieve a number of syst=
em information from the</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+# client and push them to the server=2E To use this use on the server</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+# --management-client-auth</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+# --app-custom-control sys_info</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+# --management /path/=
to/acc_sysinfo_server_demo=2Epy unix-script</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+# and on the client</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+# --app-custom-control sys_info</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+# --management /path/to/acc_sysinfo_client_demo=2Epy unix-=
script</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+# Note this is just a demonstrat=
ion and not a production-ready solution=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+# When modifying this code, keep the security in min=
d=2E It is easy to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
 introduce a security problem when executing commands on the client=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+import asyncio</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+import json</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+import logging</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+import os</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+import platform</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+import subprocess</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
from asyncio import CancelledError, Future</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+logging=2EbasicConfig()</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+from omi_to=
ols import run_main, start_management_protocol, ConnectData</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+from omi_client_protocol import OMI=
ClientProtocol</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+logger =3D logging=2Eget=
Logger(__name__)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+log=
ger=2EsetLevel(logging=2EINFO)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+class OmiSysInfoClientProto=
col(OMIClientProtocol):</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    def __init__(self, finish_future: Future, connect_data: ConnectData=
):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        super()=
=2E__init__(finish_future, connect_data)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    async def receive_acc_sys_info(self, acc_message: bytes) -&gt; None:<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        logger=2Edeb=
ug(f&quot;Received sys_info message: {acc_message!r}&quot;)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        try:</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            msg =3D json=2Eloads(acc_mess=
age)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            await self=2Esend_info=
_response(msg)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   except Exception as e:</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            logger=2Eerror(f&quot;Error processing sysinfo request: {=
e}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    async def send_info_respo=
nse(self, msg: dict) -&gt; None:</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        response =3D {}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        if msg=2Eget(&quot;uname&quot;, False):</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            response[&#39;unam=
e&#39;] =3D platform=2Euname()=2E_asdict()</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        if msg=2Eget(&quot;username&quot;, False):</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            try:</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                response[&#39;username&#3=
9;] =3D os=2Egetlogin()</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            except OSError as ose:</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                response[&#39;username&#39;] =3D f&quot;=
(error encountered fetching username: {ose})&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        if msg=2Eget(&quot;hostname&quot;, False):</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            response[&#39;hostna=
me&#39;] =3D platform=2Enode()</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
if msg=2Eget(&quot;dns-google=2Ecom&quot;, False):</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            try:</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                loop =3D asyncio=2Eget_running_=
loop()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
   addrs =3D [x[4][0] for x in await loop=2Egetaddrinfo(&#39;google=2Ecom&#=
39;, 443)]</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
       response[&quot;dns-google=2Ecom&quot;] =3D addrs</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            except Exception as e:</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                logger=2Eerror(f&quot;Err=
or resolving DNS for google=2Ecom: {e}&quot;, exc_info=3DTrue)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                response[&quot;d=
ns-google=2Ecom&quot;] =3D None</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 if msg=2Eget(&quot;route&quot;, False):</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            response[&#39;route&#39;] =3D await self=
=2Eget_routes(False)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if msg=2Eg=
et(&quot;route6&quot;, False):</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            response[&#39;route6&#39;] =3D await self=2Eget_rout=
es(True)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        msg =3D json=2Edumps(r=
esponse)=2Eencode()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        await self=
=2Esend_acc_msg(&quot;sys_info&quot;, msg)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    @staticmethod</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    async def get_routes(v6: bool) -&gt; str:</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        try:</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            if platform=2Esystem() =3D=3D &#39;Linux&#=
39;:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 if not os=2Epath=2Eexists(&#39;/usr/sbin/ip&#39;):</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                    return &quot;Command =
/usr/sbin/ip does not exist&quot;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                cmd =3D &#39;/usr/sbin/ip&#39;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                if v6:</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                    args =3D [&=
#39;-6&#39;, &#39;route&#39;, &#39;show&#39;]</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                else:</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                    args =3D [&#39;-4&#39;, &#3=
9;route&#39;, &#39;show&#39;]</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            elif platform=2Esystem() =3D=3D &#39;Darwin&#39; or p=
latform=2Esystem() =3D=3D &#39;FreeBSD&#39;:</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                # FreeBSD and macOS</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                if os=2Epath=2Eexi=
sts(&#39;/usr/sbin/netstat&#39;):</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                    cmd =3D &#39;/usr/sbin/netstat&#39;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                else:</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                    cmd=
 =3D &#39;/usr/bin/netstat&#39;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
         if v6:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
                args =3D [&#39;-f&#39;, &#39;inet6&#39;, &#39;-rn&#39;]</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                else:</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                    args =3D [&#39;-f&#3=
9;, &#39;inet&#39;, &#39;-rn&#39;]</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            else:</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                return &quot;Unsupported platform&quot;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            proc =3D await asyncio=2Esubproce=
ss=2Ecreate_subprocess_exec(cmd, *args, stdout=3Dsubprocess=2EPIPE)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            output, _ =3D await asyncio=2Ewait=
_for(proc=2Ecommunicate(), timeout=3D15)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        except (asyncio=2ETimeoutError, OSError):</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            proc=2Ekill(=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            return=
 &quot;Timeout while waiting for command output&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        return output=2Edecode()</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+async def =
main(connect_data: ConnectData):</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    transport, protocol, finish_future =3D await start_managem=
ent_protocol(connect_data, OmiSysInfoClientProtocol)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    management_version =3D await protocol=2Emanagement_ready=
()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    logger=2Edebu=
g(f&quot;Management interface version: {management_version}&quot;)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    await protocol=2Eset_bytecount_interval(5)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    try:</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        await finish_future</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    except CancelledError:</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        # Ignore errors like ones =
caused by Control+C in the demo script</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        pass</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+if __name__ =3D=3D &#39;__=
main__&#39;:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    run=
_main(main)</span><br><span>diff --git a/sample/management/acc_sysinfo_serv=
er_demo=2Epy b/sample/management/acc_sysinfo_server_demo=2Epy</span><br><sp=
an>new file mode 100755</span><br><span>index 0000000=2E=2E9918e11</span><b=
r><span>--- /dev/null</span><br><span>+++ b/sample/management/acc_sysinfo_s=
erver_demo=2Epy</span><br><span>@@ -0,0 +1,141 @@</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#! /usr/bin/env python3</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# Copyright (c) 2026 OpenVPN Inc &lt;sale=
s@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
# Copyright (c) 2026 Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+# Permission is hereby granted, free of charge, to a=
ny person obtaining a copy</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+# of this software and associated documentation files (the &quot;Sof=
tware&quot;), to deal</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+# in the Software without restriction, including without limitation the r=
ights</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# to use, copy=
, modify, merge, publish, distribute, sublicense, and/or sell</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+# copies of the Software, and to =
permit persons to whom the Software is</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+# furnished to do so, subject to the following condition=
s:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+# The above copyright notice and th=
is permission notice shall be included in all</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+# copies or substantial portions of the Software=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+# THE SOFTWARE IS PROVIDED &quot;A=
S IS&quot;, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# IMPLIED, INCLUDING BUT NOT LIMITED TO T=
HE WARRANTIES OF MERCHANTABILITY,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT=2E IN =
NO EVENT SHALL THE</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
 AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+# LIABILITY, WHETHER IN=
 AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+# OUT OF OR IN CONNECTION WITH THE SOF=
TWARE OR THE USE OR OTHER DEALINGS IN THE</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+# SOFTWARE=2E</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# T=
his implements a small demonstration of using the</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+# OpenVPN Access Server Management Interface =
(OMI) and an app Custom Control</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+# protocol (sys_info) to retrieve a number of system informatio=
n from the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# client =
and push them to the server=2E To use this use on the server</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+# --management-client-auth</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+# --app-custom-control sys_info</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+# --management /path/to/acc_sysinf=
o_server_demo=2Epy unix-script</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# and on=
 the client</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# --app-=
custom-control sys_info</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+# --management /path/to/acc_sysinfo_client_demo=2Epy unix-script</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+# Note this is just a demonstration and not a=
 production-ready solution=2E</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+# When modifying this code, keep the security in mind=2E It is ea=
sy to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# introduce a =
security problem when executing commands on the client=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+import asyncio</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+import json</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+import logging</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+import random</span><br><span style=3D"color: hsl(120, 100%, 40%);">+from =
dataclasses import dataclass</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+from omi_s=
erver_protocol import OMIServerProtocol, ConnectedClient</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+from omi_tools import run_main, start_=
management_protocol, ConnectData</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+loggin=
g=2EbasicConfig()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+lo=
gger =3D logging=2EgetLogger(__name__)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+logger=2EsetLevel(logging=2EINFO)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+@dat=
aclass</span><br><span style=3D"color: hsl(120, 100%, 40%);">+class SysInfo=
ConnectedClient(ConnectedClient):</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    # Remember the key-id that we authenticated</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    authenticated_kid: int =3D -1=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    username: str =
=3D &quot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 common_name: str =3D &quot;&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+class OMISysInfoServerP=
rotocol(OMIServerProtocol):</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    def __init__(self, finish_future, connect_data: ConnectData):</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        super()=2E__i=
nit__(finish_future, connect_data)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        self=2E_connected_client_class =3D SysInfoConnectedC=
lient</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    def client_event_ESTABLISHED(=
self, client: SysInfoConnectedClient, kid: int, env: dict, extra: str):</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        logger=2Edebug(=
f&quot;CLient connected: {client}&quot;)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        kid =3D client=2Eauthenticated_kid</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        client=2Eusername =3D env=2Eget(&quot;user=
name&quot;, &quot;(no username found)&quot;)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        client=2Ecommon_name =3D env=2Eget(&quot;c=
ommon_name&quot;, &quot;(no common name found)&quot;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        self=2Eadd_background_task(self=
=2E_send_sys_info_command(client, kid))</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    def client_event_CONNECT(self, client: SysInfoConnectedClient, kid: in=
t, env: dict, extra: str):</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        logger=2Edebug(f&quot;Authenticating client {client=2Ecid}, =
{kid}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 self=2Equeue_command(f&quot;client-auth-nt {client=2Ecid} {kid}&quot;)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        client=2Eauthen=
ticated_kid =3D kid</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    def client_even=
t_REAUTH(self, client: SysInfoConnectedClient, kid: int, env: dict, extra: =
str):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        logger=
=2Edebug(f&quot;Re-authenticating client {client} on re-negotiation&quot;)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        _ =3D self=
=2Equeue_command(f&quot;client-auth-nt {client=2Ecid} {kid}&quot;)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        client=2Eauthenticat=
ed_kid =3D kid</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    async def _send_sys_=
info_command(self, client: SysInfoConnectedClient, kid: int):</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        # Give the client some ti=
me to settle its routes</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        await asyncio=2Esleep(5)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if &quot;sys_info&quot; not in client=2Eacc_negotiated_protocols:</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            logger=2Ein=
fo(</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
f&quot;Client {client=2Ecid} (Username: {client=2Eusername!r}, CN: {client=
=2Ecommon_name!r}) does not support sys_info protocol&quot;)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            return</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        info =3D [&quot;route&quot;, &quot;route6&quot=
;, &quot;dns-google=2Ecom&quot;, &quot;username&quot;, &quot;hostname&quot;=
, &quot;uname&quot;]</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        # Pick 3 r=
andom infos to request from the client</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        random=2Eshuffle(info)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        infos =3D info[:3]</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        request =3D {k: True for k in =
infos}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        req_str =3D json=2Edumps=
(request)=2Eencode()</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        logger=2Ei=
nfo(f&quot;Sending sysinfo request for client {client=2Ecid} with infos: {i=
nfos}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        acc_protocol =3D &=
quot;sys_info&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        await self=
=2Esend_acc_msg(client, kid, acc_protocol, req_str)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    def receive_acc_client_sys_info(self, client: SysInfoCon=
nectedClient, kid: int, acc_msg: bytes):</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        try:</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            logger=2Einfo(</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                f&quot;Received sysinfo from client {c=
lient=2Ecid} (Username: {client=2Eusername!r}, CN: {client=2Ecommon_name!r}=
)&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            response =3D json=
=2Eloads(acc_msg)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          for key in response=2Ekeys():</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                logger=2Einfo(f&quot;=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D {key!r} =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
          if isinstance(response[key], str):</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                    for line in response[key]=2Esp=
lit(&quot;\n&quot;):</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                        logger=2Einfo(repr(line))</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                else:</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                    logger=2Einfo(repr(re=
sponse[key]))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        except Exception =
as e:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            lo=
gger=2Eerror(f&quot;Error processing sysinfo from client {client=2Ecid}: {e=
}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+async def main(connect_data: ConnectData):</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    transport, protocol, f=
inish_future =3D await start_management_protocol(connect_data, OMISysInfoSe=
rverProtocol)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    management_version =
=3D await protocol=2Emanagement_ready()</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    logger=2Edebug(f&quot;Management interface version:=
 {management_version}&quot;)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    await =
protocol=2Eenable_log()</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    await proto=
col=2Eset_bytecount_interval(5)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    awa=
it finish_future</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+if __name__ =3D=3D &#39;__main__&#39;:</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    run_main(main)</sp=
an><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2037?usp=3Demail">change 2037</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2037?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I695967524bb9e83887b8c07d0d09baff6e=
41acf4 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2037 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 9 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: Mateusz Mazurek </div>
<div st=
yle=3D"display:none"> Gerrit-CC: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel=
@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-A=
ttention: Mateusz Mazurek </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>

</body></html>
--PqEjefPTepw=--


--===============2583168309940410737==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2583168309940410737==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2583168309940410737==--

