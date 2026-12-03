Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17110606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HT2ieNLp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KgeQKaFN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EEoiPjdt;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LOmbH3mC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SWEXqJZJquryXiDyiJStJceqSLBvqu8v5xZCs0IZ8Bk=; b=HT2ieNLpH5Fx6PddMUJHcCH2D+
	4kl2XI7DCy+JlObsqo/E4zWWB5kX46kCUKffhgelMnRcxu6CrHnRhF3u59Nn8QJfrcxxj6Qs8c1MW
	xso6DyA1BTjCV3tJvBqSoBX7SJ9YhGu18PTsrOOGKJ76/c16/Sw/an6D1GEnsJ9o8hGs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7Fx-000000006Si-3FY4;
	Thu, 03 Dec 2026 13:53:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ7Fw-000000006Sc-292v
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:53:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V1UjDTQVwOlBtrZ07RwQBJxHaiYwZpTaTysdEDt4VZo=; b=KgeQKaFNfV9p1iRPREVbXkO4xF
 ry8pc7b1LiV8gh3rm9TEfVE6eZUNXeVi7XiYZ0l70pcsDWiidOULxAC+zWLVWHE2awMF3/epJ8WaK
 nIEm7Ff8/VvbMpJOZh0ReLUWRG0QnIzHRxVuOpABlD040TPlQDGzy2mCa55PqTFceTpE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V1UjDTQVwOlBtrZ07RwQBJxHaiYwZpTaTysdEDt4VZo=; b=EEoiPjdtI0oT0p+fCh8z+fmhAB
 IOIvz+ywwiG3DgSihiCGFPBoWcw1OSN5AhimaTmO/b3iLid2BcVDk6jlxLii5IIKFOaR6lhd/dE+0
 6k0CF0x9Cb5k8ECJ59b/ORLYrMuFQrovW1lP3xyxLRBQM7h6JFkEdqfEeckSdxbTrqzA=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ7Fo-000000002hs-3nOA for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:53:52 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so8652062f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 05:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796306018; x=1796910818; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=V1UjDTQVwOlBtrZ07RwQBJxHaiYwZpTaTysdEDt4VZo=;
 b=LOmbH3mC4L/DDyQyQ7t3cwYXpOHMegCdA2XHav68XMzPD5tam7Smwsm1qmizh3da4/
 wwV1YBX0le/zUHKhMkbPVqvQePSM7QUCmEhWBS4SyOSN4OkOHENeaKzmjcJScb291BmD
 lOg/LEBQlrGdM7ahJZ7di9O7b3MvFGD8Uf3FkPysUAXk+AFHwiYWZVjntZoKnkQvTIpG
 /m1ywL1TPu8YBx9FR304WmgSxaCq3+VxVBOlV6QbHY3kL+CNg65T/upf4pIz2fAY4uI4
 gTVTceUYTIRVGUmNwHfTCvlYCVPbodIZZSSpN20QXdNqUFGGQvKFShGotkBv9/KAx50B
 cDbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796306018; x=1796910818;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=V1UjDTQVwOlBtrZ07RwQBJxHaiYwZpTaTysdEDt4VZo=;
 b=tqYQsm1llZD3nlFDCDDoz96p3eJ1R6FyqwMPVMY1hTsxA0nfZ4NgBbN0tt5B8ZIKBX
 HyYR/dcjNlwlf19cGM3jt33azxfd0QvYoJgczrUsFmvONWzYHX7DhOJOJWEvxL1L0EPs
 YMZX2+BTNqb3BgLs9O9PPBoWJ2ZM/l/2S2bWuqIi5tm2cK/oUM2V8v+5tDPPa/HbVJgP
 kM2vpFU9jsZlulxftp+cf7U+494r4anjHheI2TNxRnU/ygrpYQk5GKHMqlL7Yt98Td1z
 xCGbEKUf0GnLveAeYxPJCqlzdAL54/0XICAqVKfEJ5FBQTQ9V7nSwlcYmq0dusyq9XlM
 ZkjQ==
X-Gm-Message-State: APuU4Z+F4vv8UabFEhCx5bLSOI60eLj88oH7A36FFhh1SzgIMW9AyPic
 rfEerOlGvmoi9kL+OpBcNy8mIN1DUWJEZpnpBkJU+YnsDbOFHu2mEFAlt5cujd44zN+gMdyqBo7
 /bW2j2ozZEbiH+iagLWi3fpru61BKXNshZVpjPVE8EUOgPmeFW0JiOVu2/FRrNktTq1RIf3LrVL
 n14rZh5g==
X-Gm-Gg: AZFdTZd0ED8c5G+OncNNdJz2JCagsGWdcwGhzBLRA3cCuZImUcAbEvszBb9QV9PtgSS
 cpXF1rt1ovqFUJWdQL2aJwUDinYPIRuprsKLTGbIg8ncya0R79llM6L4oRkaFWYghW3a+gCT6Go
 XJMamYsIzn7NQsp4YnlsDU9dkA/JynhINy+DXqRWz2Q82InZCYZnWkjb3Shd8CxszSVkCR5qbLQ
 m6ROMtOYlprZX3IlN2EXjYUxD2mxM6/o8LWRXBUSwsnPJUTauIIGxILKoEgWsD5gyLpWgPDl4YI
 8DfjDPLWu9C9fQeRL7nsuQtxB+iXUMZxBIodXburtOscvjtynJWwHsH8WrxNnSeWP8mgjJyY5fX
 OErNHnCh2Dmlg3uMHOSQ+qBqcKYFmi8aiprngpcDtxGgEPTETE5F7jtcxmyDqk2mySuB3Mmb2Hm
 ZaN+eOCg6dh35d0FSDyrQF1xWK8vhhaCwP/PXdMd7NvrLmTVKGZXU1YtL6PZN8fvQ006axkeWuR
 MEbo0wQD63pQrKJ61Zs6hbxKExd4FoRq/+zq8tdBEiyTVInABR6e19Dee6ne1Ab5rSLSAA9DgZ7
 Czm9yAWObWUHF2ghJwGAPvfLptP/6mR7e0+hKAk77xZ9A0PqxwsSzbM4cqeFkxgiuIS79vobYtY
 Rvc8rtrt0F0U0/6eMpFZByHGu0HX1aorDAFOkg9sTBn9LV0xvSQJO5kz8e+0E1lDmr7OycJizU3
 aLc/xtOLQ3V9pTfYX/zVkjVjdWK96o6E5Qhdc=
X-Received: by 2002:a05:6000:4310:b0:4a7:b365:19df with SMTP id
 ffacd0b85a97d-4abb5eabd28mr82960261f8f.35.1796306017448; 
 Thu, 03 Dec 2026 05:53:37 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab9cf005f2sm70910940f8f.45.2026.12.03.05.53.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 05:53:37 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 13:53:33 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 12
X-Gerrit-Change-Id: Ib09bafabf612e9501ea757647c86a450c73228a5
X-Gerrit-Change-Number: 1859
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1859?usp=email>
X-Gerrit-Commit: a2e7d2e67945a202880c1ec6ac3403559d4167b0
In-Reply-To: <gerrit.1787327336000.Ib09bafabf612e9501ea757647c86a450c73228a5@gerrit.openvpn.net>
References: <gerrit.1787327336000.Ib09bafabf612e9501ea757647c86a450c73228a5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzg3MzI3MzM2MDAwLkliMDliYWZhYmY2MTJlOTUwMWVhNzU3NjQ3Yzg2YTQ1MGM3MzIyOGE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c6249854246543a70e1394ff6972014bfb9dbcf9-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZ7Fo-000000002hs-3nOA
Subject: [Openvpn-devel] [XL] Change in openvpn[master]: Add python scripts
 that demonstrate using the mangement interface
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
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6815841703097971782=="
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,MIME_HTML_MOSTLY,MISSING_HEADERS,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6815841703097971782==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="CzcFG7goesk="; charset=UTF-8

--CzcFG7goesk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Mateusz Mazurek=2E

Arne Schwabe has =
uploaded a new patch set (#12)=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1859?usp=3Demail )


Change subject: Add python scripts that demonstrat=
e using the mangement interface
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

Add python scripts that demonstrate using the mangement=
 interface

Change-Id: Ib09bafabf612e9501ea757647c86a450c73228a5
Signed-off=
-by: Arne Schwabe <arne@rfc2549=2Eorg>
---
M sample/Makefile=2Eam
A sample/=
management/omi=2Epy
A sample/management/omi_client_protocol=2Epy
A sample/m=
anagement/omi_server_demo=2Epy
A sample/management/omi_server_protocol=2Epy=

A sample/management/omi_tools=2Epy
6 files changed, 1,132 insertions(+), 0=
 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/=
changes/59/1859/12

diff --git a/sample/Makefile=2Eam b/sample/Makefile=2Ea=
m
index f3528ba=2E=2E28574d9 100644
--- a/sample/Makefile=2Eam
+++ b/sample=
/Makefile=2Eam
@@ -16,6 +16,7 @@
        $(builddir)/sample-plugins/Makefil=
e
 
 EXTRA_DIST =3D \
+	management \
 	sample-plugins \
 	sample-config-fil=
es \
 	sample-keys \
diff --git a/sample/management/omi=2Epy b/sample/manag=
ement/omi=2Epy
new file mode 100644
index 0000000=2E=2E75eeece
--- /dev/nul=
l
+++ b/sample/management/omi=2Epy
@@ -0,0 +1,364 @@
+# Copyright (c) 2026 =
OpenVPN Inc <sales@openvpn=2Enet>
+# Copyright (c) 2026 Arne Schwabe <arne@=
rfc2549=2Eorg>
+#
+# Permission is hereby granted, free of charge, to any p=
erson obtaining a copy
+# of this software and associated documentation fil=
es (the "Software"), to deal
+# in the Software without restriction, includ=
ing without limitation the rights
+# to use, copy, modify, merge, publish, =
distribute, sublicense, and/or sell
+# copies of the Software, and to permi=
t persons to whom the Software is
+# furnished to do so, subject to the fol=
lowing conditions:
+#
+# The above copyright notice and this permission not=
ice shall be included in all
+# copies or substantial portions of the Softw=
are=2E
+#
+# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND=
, EXPRESS OR
+# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MER=
CHANTABILITY,
+# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT=2E IN=
 NO EVENT SHALL THE
+# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM=
, DAMAGES OR OTHER
+# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR =
OTHERWISE, ARISING FROM,
+# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR TH=
E USE OR OTHER DEALINGS IN THE
+# SOFTWARE=2E
+
+# This is an example imple=
mentation in python and asyncio to drive OpenVPN's
+# management interface =
(OMI)=2E The permissive license allows you to use this
+# code in other pro=
jects=2E
+
+"""
+Implementation of the OpenVPN management interface (OMI) p=
rotocol=2E
+
+This implements the generic part of the OMI protocol that is =
common
+to both client and server=2E
+"""
+import asyncio
+import inspect
+=
import logging
+import re
+from asyncio import Future, Event, Task, Queue
+=
from dataclasses import dataclass
+from datetime import datetime
+from func=
tools import partial
+from typing import override, List, Optional, Awaitabl=
e, Coroutine
+
+OMI_PASSWORD_PROMPT =3D b"ENTER PASSWORD:"
+
+logger =3D lo=
gging=2EgetLogger(__name__)
+
+@dataclass
+class OmiCommandResult:
+    com=
mand: str
+    result: List[str]
+    error: bool
+    status_text: str
+
+=

+@dataclass
+class OmiSendCommand:
+    command: str
+    result: Future[O=
miCommandResult]
+
+
+@dataclass
+class ConnectionProperties:
+    """
+   =
 Properties for connecting to the management interface=2E
+    """
+    pas=
sword: Optional[str]
+
+
+class OmiProtocol(asyncio=2EProtocol):
+    def _=
_init__(self, finish_future: Future, connect_data: ConnectionProperties):
+=
        super()=2E__init__()
+        self=2E_connect_data: ConnectionPrope=
rties =3D connect_data
+
+        self=2Ebytes_received: int =3D 0
+       =
 self=2Ebytes_sent: int =3D 0
+        self=2Eversion: int =3D -1
+        =
self=2Erecv_buffer: bytes =3D b""
+        self=2Efinish_future: Future =3D=
 finish_future
+        self=2Etransport: Optional[asyncio=2ETransport] =3D=
 None
+
+        # Event to allow waiting for status of the underlying sock=
et
+        # to become available for writing
+        self=2E_can_send: Ev=
ent =3D asyncio=2EEvent()
+        self=2E_can_send=2Eclear()
+
+        # =
Event to track when the management interface is ready to receive
+        #=
 commands from us
+        self=2E_management_ready: Event =3D asyncio=2EEv=
ent()
+        self=2E_management_ready=2Eclear()
+        self=2E_response=
 =3D []
+
+        self=2E_response_ready: Event =3D asyncio=2EEvent()
+   =
     self=2E_response_ready=2Eclear()
+
+        self=2E_send_queue: Queue =
=3D asyncio=2EQueue()
+        self=2E_send_task: Task =3D asyncio=2Ecreate=
_task(self=2E_send_loop())
+
+        self=2Erunning_tasks =3D set()
+
+
+ =
   @override
+    def eof_received(self) -> None:
+        logger=2Einfo('E=
OF received=2E Shutting down=2E')
+        self=2E_stop()
+
+    @override
=
+    def connection_lost(self, exc: Exception | None) -> None:
+        if =
exc:
+            logger=2Ewarning(f'Connection lost ({exc})=2E Shutting do=
wn=2E')
+        else:
+            logger=2Ewarning(f'Connection lost=2E S=
hutting down=2E')
+        self=2E_stop()
+
+    def _stop(self) -> None:
+=
        if not self=2Efinish_future=2Edone():
+            # If we are disc=
onnected or stop, there is no sense trying
+            # to still send com=
mands to the management interface
+            self=2E_send_task=2Ecancel()=

+            self=2Efinish_future=2Eset_result(True)
+
+    async def _sen=
d_loop(self) -> None:
+        while True:
+            command: OmiSendCom=
mand =3D await self=2E_send_queue=2Eget()
+            await self=2E_can_se=
nd=2Ewait()
+            self=2Esend_line(command=2Ecommand)
+
+           =
 response: List[str] =3D []
+            response_complete =3D False
+
+   =
         # This is a bit brittle as it will loop forever if not getting a
+=
            # line that starts with ERROR or SUCCESS=2E With a normal OpenV=
PN
+            # daemon that speak the correct protocol this should not be=
 a
+            # problem
+            while not response_complete:
+      =
          await self=2E_response_ready=2Ewait()
+
+                line =3D=
 self=2E_response=2Epop(0)
+                response=2Eappend(line)
+
+    =
            if not self=2E_response:
+                    self=2E_response_=
ready=2Eclear()
+
+                lastline =3D response[-1]
+             =
   if lastline=2Estartswith('ERROR: '):
+                    error =3D True=

+                    response_complete =3D True
+                    _, st=
atus_text =3D lastline=2Esplit(": ", 1)
+
+                elif lastline=2E=
startswith('SUCCESS: '):
+                    error =3D False
+            =
        response_complete =3D True
+                    _, status_text =3D =
lastline=2Esplit(": ", 1)
+                elif lastline =3D=3D "END":
+   =
                 error =3D False
+                    response_complete =3D=
 True
+                    status_text =3D None
+                else:
+   =
                 # Other lines do not complete a response
+                =
    pass
+
+            # logger=2Edebug(f'Result received command: {respon=
se}')
+            result =3D OmiCommandResult(command=2Ecommand, response[=
:-1], error, status_text)
+
+            if not command=2Eresult=2Ecancelle=
d():
+                command=2Eresult=2Eset_result(result)
+
+            =
logger=2Edebug(f"Command done=2E")
+
+    @override
+    def pause_writing(=
self) -> None:
+        self=2E_can_send=2Eclear()
+
+    @override
+    de=
f resume_writing(self) -> None:
+        self=2E_can_send=2Eset()
+
+    @o=
verride
+    def connection_made(self, transport) -> None:
+        peernam=
e =3D transport=2Eget_extra_info('peername')
+        logger=2Einfo('Connec=
tion from {}'=2Eformat(peername))
+        self=2Etransport =3D transport
+=
        self=2E_can_send=2Eset()
+
+    def _check_pw_response(self, fut: F=
uture[OmiCommandResult]) -> None:
+        if fut=2Eexception():
+         =
   logger=2Eerror(f"Error authenticating with password: {fut=2Eexception()}=
")
+            self=2Etransport=2Eclose()
+            return
+
+        r=
esult =3D fut=2Eresult()
+
+        if result=2Eerror or result=2Estatus_te=
xt !=3D "password is correct":
+            logger=2Eerror(f"Received unexp=
ected status after trying to authenticate: {result=2Estatus_text!r}")
+    =
        self=2Etransport=2Eclose()
+            return
+
+    def handle_pa=
ssword_prompt(self) -> None:
+        # OMI expects us to authenticate with=
 the password just on
+        # its own on a line
+        if self=2E_conn=
ect_data=2Epassword:
+            fut =3D self=2Equeue_command(f"{self=2E_c=
onnect_data=2Epassword}")
+            fut=2Eadd_done_callback(self=2E_chec=
k_pw_response)
+        else:
+            logger=2Eerror("No password prov=
ided for authentication")
+            self=2Etransport=2Eclose()
+
+    @o=
verride
+    def data_received(self, data: bytes) -> None:
+        # OMI p=
rotocol is pure text so decode everything as UTF-8
+        message =3D dat=
a
+        self=2Erecv_buffer +=3D message
+
+        # Management protocol=
 does not add a newline after the password prompt
+        if not self=2E_m=
anagement_ready=2Eis_set() and self=2Erecv_buffer=2Estartswith(OMI_PASSWORD=
_PROMPT):
+            logger=2Edebug(f"Received password prompt")
+       =
     self=2Erecv_buffer =3D self=2Erecv_buffer[len(OMI_PASSWORD_PROMPT) + 1=
:]
+            self=2Ehandle_password_prompt()
+            return
+
+    =
    parts =3D self=2Erecv_buffer=2Esplit(b"\r\n")
+
+        # pass complet=
e lines to recvLine
+        for part in parts[:-1]:
+            part =3D =
part=2Edecode()
+            logger=2Edebug(f'Line received: {part!r}')
+  =
          self=2Erecv_line(part)
+
+        # keep the last incomplete line=
 for the next call
+        self=2Erecv_buffer =3D parts[-1]
+
+    def rec=
v_line(self, line: str) -> None:
+        if line=2Estartswith(">"):
+     =
       # this is an asynchronous message
+            self=2Erecv_notify(li=
ne)
+        else:
+            # normal message get passed to the _send_lo=
op task
+            self=2E_response=2Eappend(line)
+            self=2E_r=
esponse_ready=2Eset()
+
+    def recv_notify(self, line: str) -> None:
+   =
     if not ":" in line:
+            logger=2Ewarning("Invalid line receiv=
ed: " + line)
+            return
+
+        command, args =3D line[1:]=2Es=
plit(":", 1)
+
+        # do dynamic dispatch based on command to call a ha=
ndler
+        if not self=2Edispatch_to_handler(f"recv_notify_{command}", =
args):
+            logger=2Einfo("Unknown notify line received: " + line)
=
+
+
+
+
+
+    def dispatch_to_handler(self, handlername:str, *args, **kwar=
gs):
+        """
+        Looks up if this class or a subclass has a handl=
er for the given
+        command and either directly calls it or schedules=
 it as a coroutine=2E
+        :return: true if a handler was found and cal=
led
+        """
+        if hasattr(self, handlername):
+            handl=
er =3D getattr(self, handlername)
+            if inspect=2Eiscoroutinefunc=
tion(handler):
+                logger=2Edebug(f"Calling async handler {han=
dler}")
+                task =3D self=2Eadd_background_task(handler(*args,=
 **kwargs), handlername)
+            else:
+                try:
+        =
            logger=2Edebug(f"Calling handler {handler}")
+                 =
   handler(*args, **kwargs)
+                except Exception as e:
+      =
              logger=2Eerror(f"Error executing handler {handlername}: {e}",=
 exc_info=3DTrue)
+
+            return True
+        else:
+            re=
turn False
+
+    def _background_task_done(self, handler_name:str, task: T=
ask):
+        self=2Erunning_tasks=2Eremove(task)
+        if task=2Eexcep=
tion():
+            logger=2Eerror(f"Error executing background task {hand=
ler_name}: {task=2Eexception()}")
+
+    def add_background_task(self, func=
:Coroutine, name:Optional[str]=3DNone) -> Task:
+        """
+        Sched=
ules an async task to run in the background and keep a
+        reference t=
o the task so it will not be garbage collected=2E
+        """
+        tas=
k =3D asyncio=2Ecreate_task(func)
+        self=2Erunning_tasks=2Eadd(task)=

+
+        if not name:
+            name =3D repr(func)
+
+        task=
=2Eadd_done_callback(partial(self=2E_background_task_done, name))
+        =
return task
+
+
+    def recv_notify_INFO(self, args: str) -> None:
+      =
  m =3D re=2Ematch(r"OpenVPN Management Interface Version (?P<version>\d+)"=
, args)
+        if m:
+            self=2Eversion =3D int(m=2Egroup("versi=
on"))
+            self=2Equeue_command("version 6")
+            self=2E_m=
anagement_ready=2Eset()
+        else:
+            logger=2Ewarning(f"Unkn=
own INFO line received: {args}")
+
+    def recv_notify_BYTECOUNT(self, arg=
s: str) -> None:
+        bytes_received, bytes_sent =3D args=2Esplit(",", =
1)
+        self=2Ebytes_sent =3D int(bytes_sent)
+        self=2Ebytes_rec=
eived =3D int(bytes_received)
+
+    async def _release_hold_task(self, hol=
d_time: int =3D 0) -> None:
+        await asyncio=2Esleep(hold_time)
+    =
    await self=2Equeue_command("hold release")
+
+    def recv_notify_HOLD(=
self, args):
+        _text, hold_time =3D args=2Esplit(":", 1)
+        ho=
ld_time =3D int(hold_time)
+
+        self=2Eadd_background_task(self=2E_re=
lease_hold_task(hold_time))
+
+    def queue_command(self, command: str) ->=
 Future[OmiCommandResult]:
+        cmd =3D OmiSendCommand(command, Future(=
))
+        self=2E_send_queue=2Eput_nowait(cmd)
+        return cmd=2Eresu=
lt
+
+    async def management_ready(self) -> int:
+        """
+        Wa=
its until the management interface is ready=2E Returns the management inter=
face version=2E
+        """
+        await self=2E_management_ready=2Ewait=
()
+        return self=2Eversion
+
+    def send_line(self, line: str) -> =
None:
+        logger=2Edebug(f"Sending line: {line}")
+        self=2Etran=
sport=2Ewrite(f"{line}\n"=2Eencode())
+
+    """
+    Set the bytecount int=
erval=2E Use 0 to disable
+    """
+
+    async def set_bytecount_interval(=
self, interval: int):
+        return await self=2Equeue_command(f"bytecoun=
t {interval}")
+
+    async def enable_log(self):
+        return await sel=
f=2Equeue_command("log on")
+
+    def recv_notify_LOG(self, args):
+      =
  # >LOG:1786453401,D,MANAGEMENT: CMD 'bytecount 30'
+        timestamp, le=
vel, message =3D args=2Esplit(",", 2)
+
+        timestamp =3D datetime=2Ef=
romtimestamp(int(timestamp))
+        level =3D level=2Estrip()
+        me=
ssage =3D message=2Estrip()
+        self=2Elog_message(timestamp, level, m=
essage)
+
+    def log_message(self, time:datetime, level:str, message:str)=
:
+        """
+        A new log message has been received=2E This method =
is intended
+        to be overridden by a subclass to handle the log messa=
ges=2E
+        :param time:    time in local time format
+        :param l=
evel:   level of the log message
+        :param message: the log message i=
tself
+        :return:
+        """
+        logger=2Edebug(f"Received log=
 message: {time}, {level}, {message}")
diff --git a/sample/management/omi_c=
lient_protocol=2Epy b/sample/management/omi_client_protocol=2Epy
new file m=
ode 100644
index 0000000=2E=2E75a31d5
--- /dev/null
+++ b/sample/management=
/omi_client_protocol=2Epy
@@ -0,0 +1,131 @@
+#!/usr/bin/env python3
+# Copy=
right (c) 2026 OpenVPN Inc <sales@openvpn=2Enet>
+# Copyright (c) 2026 Arne=
 Schwabe <arne@rfc2549=2Eorg>
+#
+# Permission is hereby granted, free of c=
harge, to any person obtaining a copy
+# of this software and associated do=
cumentation files (the "Software"), to deal
+# in the Software without rest=
riction, including without limitation the rights
+# to use, copy, modify, m=
erge, publish, distribute, sublicense, and/or sell
+# copies of the Softwar=
e, and to permit persons to whom the Software is
+# furnished to do so, sub=
ject to the following conditions:
+#
+# The above copyright notice and this=
 permission notice shall be included in all
+# copies or substantial portio=
ns of the Software=2E
+#
+# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRA=
NTY OF ANY KIND, EXPRESS OR
+# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WA=
RRANTIES OF MERCHANTABILITY,
+# FITNESS FOR A PARTICULAR PURPOSE AND NONINF=
RINGEMENT=2E IN NO EVENT SHALL THE
+# AUTHORS OR COPYRIGHT HOLDERS BE LIABL=
E FOR ANY CLAIM, DAMAGES OR OTHER
+# LIABILITY, WHETHER IN AN ACTION OF CON=
TRACT, TORT OR OTHERWISE, ARISING FROM,
+# OUT OF OR IN CONNECTION WITH THE=
 SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
+# SOFTWARE=2E
+import asynci=
o
+import base64
+import logging
+from asyncio import Future
+from typing i=
mport Tuple
+
+from omi import OmiProtocol, OmiCommandResult, ConnectionPro=
perties
+
+logger =3D logging=2EgetLogger(__name__)
+
+
+class OMIClientPro=
tocol(OmiProtocol):
+    """
+    Implement the management protocol for the=
 client  
+    """
+
+    def __init__(self, finish_future: Future, connect=
_data: ConnectionProperties):
+        super()=2E__init__(finish_future=3Df=
inish_future, connect_data=3Dconnect_data)
+        self=2E_partial_acc_msg=
 =3D b""
+        self=2E_protocol_acc_msg =3D ""
+        self=2E_acc_frag=
ment_length =3D 980
+        self=2E_acc_negotiated_protocols =3D []
+
+   =
 async def send_acc_msg(self, protocol: str, msg: bytes):
+        """
+   =
     Sends out an ACC to the server using the specified ACC message length
=
+        :param protocol:
+        :param msg:
+        :param fragment_len=
gth:
+        :return:
+        """
+        if protocol not in self=2E_acc=
_negotiated_protocols:
+            logger=2Eerror(f"Error: trying to send =
ACC message with protocol "
+                         f"{protocol} is not i=
n the negotiated list of "
+                         f"protocols ({self=2E_=
acc_negotiated_protocols})")
+            return
+
+        # See init=2Ec =
for the explanation for the length calculation
+        max_header_size =3D=
 len("ACC,") + len(protocol) + 1 + 4 + 1 + 2 + 1
+
+        # calculate fra=
gment size with base64 encoding
+        fragment_length =3D self=2E_acc_fr=
agment_length * 6 // 8 - max_header_size
+
+        commands =3D []
+      =
  for part_start in range(0, len(msg), fragment_length):
+
+            msg=
_part =3D msg[part_start:part_start + fragment_length]
+            # This =
creates a multiline base64 message but that is what
+            # we want =
for the management interface to have a not overlong
+            # lines
+ =
           b64msg =3D base64=2Eencodebytes(msg_part)=2Edecode()
+
+        =
    flags =3D "6"
+            if part_start + fragment_length < len(msg):
=
+                flags +=3D "F"
+
+            commands=2Eappend(f"acc-msg\=
n{protocol}\n{flags}\n{b64msg}\nEND")
+
+        cmd_futures =3D []
+      =
  for command in commands:
+            cmd_futures=2Eappend(self=2Equeue_c=
ommand(command))
+
+        cmd_results: Tuple[OmiCommandResult] =3D await =
asyncio=2Egather(*cmd_futures)
+
+        for cmd_result in cmd_results:
+ =
           if cmd_result=2Eerror:
+                logger=2Eerror(f"Error: =
sending ACC message failed: {cmd_result}")
+
+    def recv_notify_ACC_PROTO=
COLS(self, args: str):
+        params =3D args=2Esplit(",")
+        acc_p=
arams =3D {}
+
+        for p in params:
+            k, v =3D p=2Esplit("=
=3D", 1)
+            acc_params[k=2Estrip()] =3D v=2Estrip()
+
+        se=
lf=2E_acc_negotiated_protocols =3D acc_params['protocols']=2Esplit(":")
+
+=
        self=2E_acc_fragment_length =3D int(acc_params['message_len'])
+
+ =
   def recv_notify_ACC(self, args: str):
+        protocol, fragment, b64ms=
g =3D args=2Esplit(",", 2)
+
+        if self=2E_partial_acc_msg and self=
=2E_protocol_acc_msg !=3D protocol:
+            logger=2Eerror(f"Received =
ACC message with protocol {protocol} before "
+                         f"p=
revious ACC message with protocol {self=2E_protocol_acc_msg} was complete")=

+            self=2E_partial_acc_msg =3D b""
+
+        try:
+            =
msg =3D base64=2Edecodebytes(b64msg=2Eencode())
+            self=2E_partia=
l_acc_msg +=3D msg
+            self=2E_protocol_acc_msg =3D protocol
+    =
    except Exception as e:
+            logger=2Eerror(f"Error parsing ACC =
message: {e}", exc_info=3DTrue)
+            self=2E_partial_acc_msg =3D b"=
"
+            return
+
+        fragmented =3D fragment !=3D "0"
+        =
logger=2Edebug(
+            f"Received ACC message (fragment {fragmented},=
 protocol {protocol!r}), with payload {msg=2Edecode()!r}")
+
+        # Mes=
sage is not yet complete=2E Wait for more fragments=2E
+        if fragment=
ed:
+            return
+
+        if not self=2Edispatch_to_handler(f"rece=
ive_acc_{protocol}", self=2E_partial_acc_msg):
+            logger=2Einfo(f=
"Received unhandled ACC protocol: {protocol}")
+
+        self=2E_partial_a=
cc_msg =3D b""
+        self=2E_protocol_acc_msg =3D ""
diff --git a/sample=
/management/omi_server_demo=2Epy b/sample/management/omi_server_demo=2Epy
n=
ew file mode 100755
index 0000000=2E=2Ec0fd4f5
--- /dev/null
+++ b/sample/m=
anagement/omi_server_demo=2Epy
@@ -0,0 +1,305 @@
+#! /usr/bin/env python3
+=
# Copyright (c) 2026 OpenVPN Inc <sales@openvpn=2Enet>
+# Copyright (c) 202=
6 Arne Schwabe <arne@rfc2549=2Eorg>
+#
+# Permission is hereby granted, fre=
e of charge, to any person obtaining a copy
+# of this software and associa=
ted documentation files (the "Software"), to deal
+# in the Software withou=
t restriction, including without limitation the rights
+# to use, copy, mod=
ify, merge, publish, distribute, sublicense, and/or sell
+# copies of the S=
oftware, and to permit persons to whom the Software is
+# furnished to do s=
o, subject to the following conditions:
+#
+# The above copyright notice an=
d this permission notice shall be included in all
+# copies or substantial =
portions of the Software=2E
+#
+# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT=
 WARRANTY OF ANY KIND, EXPRESS OR
+# IMPLIED, INCLUDING BUT NOT LIMITED TO =
THE WARRANTIES OF MERCHANTABILITY,
+# FITNESS FOR A PARTICULAR PURPOSE AND =
NONINFRINGEMENT=2E IN NO EVENT SHALL THE
+# AUTHORS OR COPYRIGHT HOLDERS BE=
 LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
+# LIABILITY, WHETHER IN AN ACTION =
OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
+# OUT OF OR IN CONNECTION WI=
TH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
+# SOFTWARE=2E
+
+impor=
t asyncio
+import logging
+from asyncio import Future
+from base64 import s=
tandard_b64decode
+from dataclasses import field, dataclass
+from typing im=
port Dict, Optional
+
+from omi_server_protocol import OMIServerProtocol, C=
onnectedClient
+from omi_tools import run_main, start_management_protocol, =
ConnectData
+from omi_tools import openvpn_escape
+
+# This implement a sma=
ll demonstration of using the
+# OpenVPN Access Server Management Interface=
 (OMI)
+# and a script that does various action on the client depending
+# =
on the username the user connects with
+# ensure that you have a proper cer=
tificate based authentication setup
+# before using this script
+# (e=2Eg=
=2E https://github=2Ecom/openvpn/openvpn/blob/master/doc/man-sections/examp=
le-fingerprint=2Erst)
+
+# usage:
+# --management /path/to/omi_server_demo=
=2Epy unix-script
+
+# The main purpose of this script is to test/force cer=
tain client/server
+# behaviour=2E As a test script this is done on the use=
rname but also serves
+# as an example how to implement something similar f=
or normal usage=2E
+#
+# if a username is prefixed with url it uses the old=
 OPEN_URL method (e=2Eg=2E urlrick)
+#
+# - fail: sends AUTH_FAILED
+# - fa=
iln: sends AUTH_FAILED wiht \n
+# - failtemp: sends AUTH_FAILED,TEMP:Go awa=
y for a while
+# - failtemp42: sends AUTH_FAILED,TEMP and backoff for 42s
+=
#     - failtempnr: sends AUTH_FAILED,TEMP and instructs to go the next rem=
ote
+# - success: sends AUTH_SUCCESS
+# - faildelay: sends AUTH_FAILED afte=
r 20s
+# - successdelay: sends AUTH_SUCCESS after 20s
+# - rick: sends you =
to a certain youtube site and auth you
+# - openvpn: sends you to community=
=2Eopenvpn=2Enet
+# - totp: Does crtext based 2FA with secret "totpinsecure=
totp"
+# - google: sends you to https://www=2Egoogle=2Ecom/search?q=3Dhidde=
n without any flags
+# - googleext: sends you to https://www=2Egoogle=2Ecom=
/search?q=3Dexternal with external flags and WEBAUTH \
+#         - dnssec:=
 send only dnssec servers
+# - nodns: no dns servers
+# - dnssecfb: dns ser=
ver with fallback to dns without dnnsec
+# - dnsdhcp: dns options and dhcp_=
options
+# - dnsport: dns server with custom port
+# - failaccdpc1: auth fa=
iled message indicating that the client is missing dpc1 ACC support=2E
+# -=
 failaccdpc1user: auth failed message indicating that the client is missing=
 dpc1 ACC support indicating a auth-token and user for reconnecting
+#     =
- failaccflower: auth failed message indicating that the client is missing =
flower and power ACC support=2E
+# - default: push DNS 8=2E8=2E8=2E8 and de=
fault route
+# - notify: Gives the client a message to display to the user =
via notify protocol
+
+# The hard-coded secret
+totp_secret =3D "totpinsecu=
retotp"
+
+logging=2EbasicConfig()
+logger =3D logging=2EgetLogger(__name__=
)
+logger=2EsetLevel(logging=2EINFO)
+
+try:
+    import pyotp
+except Impo=
rtError:
+    logger=2Einfo("pyotp module not found=2E TOTP testing disable=
d")
+
+
+@dataclass
+class ServerDemoConnectedClient(ConnectedClient):
+   =
 # Remember the key-id that we authenticated
+    authenticated_kid: int =
=3D -1
+    env: Dict[str, str] =3D field(default_factory=3Ddict)
+
+
+clas=
s ServerDemoProtocol(OMIServerProtocol):
+    def __init__(self, finish_fut=
ure: Future, connect_data: ConnectData =3D None):
+        super()=2E__init=
__(finish_future, connect_data)
+        self=2E_connected_client_class =3D=
 ServerDemoConnectedClient
+
+    def client_event_ESTABLISHED(self, client=
: ServerDemoConnectedClient, kid: int, env: Dict, extra: str):
+        pri=
nt(f"CLient connected: {client}")
+
+    def client_event_CONNECT(self, cli=
ent: ServerDemoConnectedClient, kid: int, env: Dict, extra: str) -> None:
+=
        print(f"Authenticating client {client=2Ecid}, {kid}")
+        clie=
nt=2Eauthenticated_kid =3D kid
+        client=2Eenv =3D env
+
+        sel=
f=2Eadd_background_task(self=2Edo_client_auth(client, kid))
+
+    def clie=
nt_event_REAUTH(self, client: ServerDemoConnectedClient, kid: int, env: dic=
t, extra: str):
+        print(f"Re-authenticating client {client}, {kid}")=

+        client=2Eenv =3D env
+        _ =3D self=2Equeue_command(f"client=
-auth-nt {client=2Ecid} {kid}")
+
+
+    async def deny_client(self, client=
: ServerDemoConnectedClient, kid: int, reason: str,
+                      =
    client_reason: Optional[str] =3D None) -> None:
+        # Note, for th=
is test script sending your real reason if you do not
+        # specify a =
client reason is okay=2E In a real environment, this kind
+        # of inf=
ormation is potentially bad
+
+        if not client_reason:
+            c=
lient_reason =3D reason
+        client_deny =3D f'client-deny {client=2Eci=
d} {kid} "{openvpn_escape(reason)}" "{openvpn_escape(client_reason)}"'
+   =
     await self=2Equeue_command(client_deny)
+
+    async def do_client_aut=
h(self, client: ServerDemoConnectedClient, kid: int) -> None:
+        user=
name =3D client=2Eenv=2Eget("username", "(empty username)")
+
+        # su=
ccess
+        if username=2Estartswith("url"):
+            username =3D u=
sername[3:]
+            method =3D "openurl"
+            webauth =3D "OPE=
N_URL:"
+        else:
+            method =3D "webauth"
+            webau=
th =3D "WEB_AUTH::"
+
+        if username =3D=3D 'fail' or 'UV_FAIL' in cl=
ient=2Eenv:
+            await self=2Edeny_client(client, kid, "fail")
+   =
     elif username =3D=3D 'failtemp':
+            await self=2Edeny_client=
(client, kid, "TEMP:Go away for a while")
+        elif username =3D=3D 'fa=
iln':
+            await self=2Edeny_client(client, kid, "Bonus new line fo=
r you!\n")
+        elif username =3D=3D 'failn2':
+            await self=
=2Edeny_client(client, kid, "Bonus new line for you!\nand another one\n")
+=
        elif username =3D=3D 'failtemp42':
+            await self=2Edeny_c=
lient(client, kid, "TEMP[backoff 42]:Go away for a 42s")
+        elif user=
name =3D=3D 'failtempnr':
+            await self=2Edeny_client(client, kid=
, "TEMP[backoff 11,advance remote]:Annoy the next server!")
+        elif u=
sername =3D=3D 'failaccdpc1':
+            await self=2Edeny_client(client,=
 kid,
+                                   "ACC[protocol dpc1]: To connect t=
o this server you need to upgrade to a client that supports the OpenVPN Inc=
 device posture protocol, e=2Eg=2E OpenVPN Connect version 1=2E2=2E3 or lat=
er")
+        elif username =3D=3D 'failaccflower':
+            await self=
=2Edeny_client(client, kid, "ACC[protocol flower power]: You need to embrac=
e the flower power")
+        elif username =3D=3D 'failaccdpc1user':
+    =
        await self=2Edeny_client(client, kid,
+                            =
       "ACC[protocol flower power, user c3VjY2Vzcw=3D=3D, pass MTIzNDU2Nzg=
=3D]: Please come back again  after you enabled dpc1")
+        elif userna=
me =3D=3D 'success':
+            await self=2Esend_client_auth(client, kid=
)
+        elif username =3D=3D 'faildelay':
+            await asyncio=2Es=
leep(20)
+            await self=2Edeny_client(client, kid, "I thought 20s =
about it and rejected you after that time")
+        elif username =3D=3D '=
successdelay':
+            await asyncio=2Esleep(20)
+            await se=
lf=2Esend_client_auth(client, kid)
+        elif username=2Estartswith('tot=
p'):
+            timeout =3D 90
+            extra =3D f"CR_TEXT:E,R:Pleas=
e enter your TOTP code, {username}!"
+            logger=2Einfo(f"The TOTP =
the client needs to provide is: {self=2Eget_current_totp_code()}")
+       =
     await self=2Esend_pending_auth(client, kid, extra, timeout)
+        e=
lif username =3D=3D 'rick':
+            await asyncio=2Esleep(3)
+        =
    await self=2Esend_pending_auth(client, kid, webauth + "https://www=2Eyo=
utube=2Ecom/watch?v=3DdQw4w9WgXcQ")
+            await asyncio=2Esleep(10)
=
+            await self=2Edeny_client(client, kid, "I got you")
+        el=
if username =3D=3D 'openvpn':
+            await self=2Esend_pending_auth(c=
lient, kid, webauth + "https://community=2Eopenvpn=2Enet")
+            awa=
it self=2Esend_client_auth(client, kid)
+        elif username =3D=3D 'goog=
leext':
+            await self=2Esend_pending_auth(client, kid, "WEB_AUTH:=
external:https://www=2Egoogle=2Ecom/search?q=3Dexternal")
+            awai=
t asyncio=2Esleep(10)
+            await self=2Esend_client_auth(client, ki=
d)
+        elif username =3D=3D 'google':
+            await self=2Esend_p=
ending_auth(client, kid, "WEB_AUTH::https://www=2Egoogle=2Ecom/search?q=3De=
xternal")
+            await asyncio=2Esleep(10)
+            await self=2E=
send_client_auth(client, kid)
+        elif username =3D=3D 'special':
+   =
         extra =3D f"CR_TEXT:E:This special username is known, doing nothin=
g, really"
+            await self=2Esend_pending_auth(client, kid, extra)
=
+        elif username in ['dnssec', 'nodns', 'dnssecfb', 'dnsdhcp', 'dnspo=
rt', 'default']:
+            await asyncio=2Esleep(1)
+            await s=
elf=2Esend_client_auth(client, kid)
+        elif username =3D=3D "notify":=

+            await self=2Esend_pending_auth(client, kid,
+                =
                         "NOTIFY::Please wait for 23s to let the server thi=
nk if it want to admit you")
+            await asyncio=2Esleep(23)
+      =
      await self=2Esend_client_auth(client, kid)
+        else:
+          =
  await self=2Edeny_client(client, kid,
+                                  =
 f"The username you used ({username}) is unknown, please pick one that I kn=
ow")
+
+    async def send_client_auth(self, client: ServerDemoConnectedCli=
ent, kid: int) -> None:
+        username =3D client=2Eenv=2Eget("username"=
, "(empty username)")
+
+        config =3D ""
+        if username =3D=3D =
'dnssec':
+            config +=3D """
+            push "dns server 7 addr=
ess 8=2E8=2E8=2E8:53"
+            push "dns server 7 dnssec yes"
+        =
    """
+        elif username =3D=3D 'nodns':
+            pass
+        e=
lif username =3D=3D 'dnssecfb':
+            config +=3D """
+            p=
ush "dns server 7 address 8=2E8=2E8=2E8:53"
+            push "dns server 7=
 dnssec yes"
+            push "dns server 10 address 8=2E8=2E8=2E8"
+     =
       push "dns server 10 transport DoT"
+            push "dns server 12 =
address 8=2E8=2E8=2E8"
+            push "dns server 12 transport DoH"
+   =
         push "dns server 19 address 8=2E8=2E8=2E8:53"
+            """
+  =
      elif username =3D=3D 'dnsdhcp':
+            config +=3D """
+       =
     push "dns server 19 address 8=2E8=2E8=2E8:53"
+            push "dhcp-=
options dns server 1=2E1=2E1=2E1"
+            """
+        elif username =
=3D=3D 'dnsport':
+            config +=3D """
+            push "dns serve=
r 20 address 8=2E8=2E8=2E8:5353"
+            """
+        elif username =
=3D=3D 'default':
+            config +=3D """
+            push "dns serve=
r 19 address 8=2E8=2E8=2E8:53"
+            push "dhcp-options dns server 1=
=2E1=2E1=2E1"
+            push "redirect-gateway def1"
+            """
+
=
+        if not config:
+            await self=2Equeue_command(f"client-au=
th-nt {client=2Ecid} {kid}")
+        else:
+            await self=2Equeue=
_command(f"client-auth {client=2Ecid} {kid}\n{config}\nEND\n")
+
+    async=
 def send_pending_auth(self, client: ServerDemoConnectedClient, kid: int, e=
xtra: str,
+                                timeout: int =3D 180) -> None:
=
+        auth_pending_totp_cmd =3D f'client-pending-auth {client=2Ecid} {ki=
d} "{openvpn_escape(extra)}" {timeout}'
+        await self=2Equeue_command=
(auth_pending_totp_cmd)
+
+    def client_event_CR_RESPONSE(self, client: S=
erverDemoConnectedClient, kid: int, env: Dict, extra: str) -> None:
+      =
  client=2Eenv =3D env
+        self=2Eadd_background_task(self=2Eclient_cr=
response(client, kid, extra))
+
+    @staticmethod
+    def get_current_tot=
p_code() -> str:
+        try:
+            import pyotp
+        except Im=
portError:
+            return "pyotp not found"
+
+        totp =3D pyotp=
=2ETOTP(totp_secret)
+        return totp=2Enow()
+
+    async def client_c=
rresponse(self, client: ServerDemoConnectedClient, kid: int, response: str)=
 -> None:
+        # Try importing the pyotp here to allow the script run w=
ithout pyotp
+        # installed
+        try:
+            import pyotp
+=
        except ImportError:
+            await self=2Edeny_client(client, k=
id, "pytop module not found=2E Cannot do MFA testing")
+            return
=
+
+        try:
+            response =3D standard_b64decode(response)
+   =
         response =3D response=2Edecode()=2Estrip()
+        except Excepti=
on as e:
+            await self=2Edeny_client(client, kid, f"Decoding totp=
 response failed: {e}")
+            return
+
+        totp =3D pyotp=2ETOT=
P(totp_secret)
+
+        logger=2Einfo(f"\nCR: expected totp '{totp=2Enow(=
)}', response was '{response}'\n")
+        # Check if the code is valid (a=
nd also allow code +/-1)
+
+        if totp=2Everify(response, valid_window=
=3D1):
+            await self=2Esend_client_auth(client, kid)
+        els=
e:
+            await self=2Edeny_client(client, kid, "TOTP verification fa=
iled")
+
+
+async def main(connect_data: ConnectData):
+    transport, prot=
ocol, finish_future =3D await start_management_protocol(connect_data, Serve=
rDemoProtocol)
+
+    management_version =3D await protocol=2Emanagement_re=
ady()
+    logger=2Einfo(f"Management interface version: {management_versio=
n}")
+
+    await protocol=2Eenable_log()
+
+    await protocol=2Eset_bytec=
ount_interval(5)
+
+    await finish_future
+
+
+if __name__ =3D=3D '__main=
__':
+    run_main(main)
diff --git a/sample/management/omi_server_protocol=
=2Epy b/sample/management/omi_server_protocol=2Epy
new file mode 100644
ind=
ex 0000000=2E=2Ece84bbe
--- /dev/null
+++ b/sample/management/omi_server_pr=
otocol=2Epy
@@ -0,0 +1,239 @@
+#!/usr/bin/env python3
+# Copyright (c) 2026=
 OpenVPN Inc <sales@openvpn=2Enet>
+# Copyright (c) 2026 Arne Schwabe <arne=
@rfc2549=2Eorg>
+#
+# Permission is hereby granted, free of charge, to any =
person obtaining a copy
+# of this software and associated documentation fi=
les (the "Software"), to deal
+# in the Software without restriction, inclu=
ding without limitation the rights
+# to use, copy, modify, merge, publish,=
 distribute, sublicense, and/or sell
+# copies of the Software, and to perm=
it persons to whom the Software is
+# furnished to do so, subject to the fo=
llowing conditions:
+#
+# The above copyright notice and this permission no=
tice shall be included in all
+# copies or substantial portions of the Soft=
ware=2E
+#
+# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIN=
D, EXPRESS OR
+# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF ME=
RCHANTABILITY,
+# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT=2E I=
N NO EVENT SHALL THE
+# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAI=
M, DAMAGES OR OTHER
+# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR=
 OTHERWISE, ARISING FROM,
+# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR T=
HE USE OR OTHER DEALINGS IN THE
+# SOFTWARE=2E
+
+import asyncio
+import ba=
se64
+import logging
+from asyncio import Future
+from dataclasses import d=
ataclass, field
+from typing import List, Tuple, Dict, Optional
+
+from omi=
 import OmiProtocol, ConnectionProperties, OmiCommandResult
+
+logger =3D l=
ogging=2EgetLogger(__name__)
+logger=2EsetLevel(logging=2EINFO)
+
+
+@datac=
lass
+class ConnectedClient:
+    """This represents a connected client ins=
tance=2E"""
+    cid: int
+    bytes_sent: int =3D 0
+    bytes_received: i=
nt =3D 0
+    _partial_acc_msg: bytes =3D b""
+    _protocol_acc_msg: str =
=3D ""
+    _kid_acc_msg: int =3D -1
+    _acc_fragment_length: int =3D 980=

+    acc_negotiated_protocols: List[str] =3D field(default_factory=3Dlist)=

+
+
+class OMIServerProtocol(OmiProtocol):
+    """
+    This class implem=
ent common method for the OMI when OpenVPN is running
+    as a server=2E T=
hese are mainly helper function and functionality that
+    is only availab=
le/useful for OpenVPN running as a server
+    """
+
+    # Connected clien=
t class, can be overridden by subclasses to store
+    # more information a=
bout the connected client
+    _connected_client_class =3D ConnectedClient
=
+
+    def __init__(self, finish_future: Future, connect_data: ConnectionPr=
operties):
+        super()=2E__init__(finish_future, connect_data)
+      =
  self=2E_reset_pending_client_event()
+        self=2E_connected_clients: =
Dict =3D {}
+
+    def _reset_pending_client_event(self) -> None:
+        =
self=2E_pending_client_event: str =3D ""
+        self=2E_pending_client_ev=
ent_cid: int =3D -1
+        self=2E_pending_client_event_kid: int =3D -1
+=
        self=2E_pending_client_event_extra_args: str =3D None
+        self=
=2E_client_env: Dict =3D {}
+
+    def recv_notify_CLIENT(self, args: str) =
-> None:
+        event, args =3D args=2Esplit(",", 1)
+
+        if event =
=3D=3D "ENV":
+            if args =3D=3D "END":
+                # Client =
environment is finished, trigger previous client
+                # event t=
hat contained an ENV
+                self=2E_trigger_client_event(self=2E_=
pending_client_event, self=2E_pending_client_event_cid,
+                  =
                         self=2E_pending_client_event_kid, self=2E_client_e=
nv,
+                                           self=2E_pending_client_even=
t_extra_args)
+                self=2E_reset_pending_client_event()
+      =
      else:
+                key, value =3D args=2Esplit("=3D", 1)
+       =
         self=2E_client_env[key] =3D value
+
+        elif event in ("ESTAB=
LISHED", "DISCONNECT"):
+            # This event is followed by a client e=
nvironment=2E Wait for
+            # the client environment to be complete=
d before triggering the event
+            cid =3D int(args)
+
+           =
 self=2E_pending_client_event =3D event
+            self=2E_pending_client=
_event_cid =3D int(cid)
+            self=2E_pending_client_event_kid =3D N=
one
+            if event =3D=3D "ESTABLISHED":
+                self=2E_ad=
d_client(cid)
+
+        elif event in ("CONNECT", "REAUTH"):
+            =
# This event is similar to other event but also carries the key-id
+       =
     cid, kid =3D args=2Esplit(",", 1)
+            cid, kid =3D int(cid), =
int(kid)
+            self=2E_add_client(cid)
+
+            self=2E_pendin=
g_client_event =3D event
+            self=2E_pending_client_event_cid =3D =
int(cid)
+            self=2E_pending_client_event_kid =3D int(kid)
+      =
  elif event =3D=3D "CR_RESPONSE":
+            # This event is similar to =
CONNECT and REAUTH but has an extra
+            # parameter with the crtex=
t response
+            cid, kid, response =3D args=2Esplit(",", 2)
+      =
      cid, kid =3D int(cid), int(kid)
+
+            self=2E_pending_client=
_event =3D event
+            self=2E_pending_client_event_cid =3D int(cid)=

+            self=2E_pending_client_event_kid =3D int(kid)
+            se=
lf=2E_pending_client_event_extra_args =3D response
+        elif event =3D=
=3D "ACC":
+            cid, kid, acc_args =3D args=2Esplit(",", 2)
+      =
      self=2E_trigger_client_event(event, int(cid), int(kid), None, acc_arg=
s)
+        elif event =3D=3D "ADDRESS":
+            # >CLIENT:ADDRESS,{CI=
D},{ADDR},{PRI}
+            cid, extra =3D args=2Esplit(",", 1)
+         =
   self=2E_trigger_client_event(event, int(cid), -1, None, extra)
+        =
else:
+            logger=2Einfo(f"Client event {event} not handled=2E (mes=
sage: {args!r})")
+
+    def client_event_ACC(self, client: ConnectedClient=
, kid: int, env: Dict, extra: str) -> None:
+        protocol, fragment, b6=
4msg =3D extra=2Esplit(",", 2)
+
+        if client=2E_partial_acc_msg and =
client=2E_protocol_acc_msg !=3D protocol:
+            logger=2Eerror(f"Rec=
ieved ACC message with protocol {protocol} before "
+                      =
   f"previous ACC message with protocol {client=2E_protocol_acc_msg} was co=
mplete")
+            client=2E_partial_acc_msg =3D b""
+
+        if clien=
t=2E_partial_acc_msg and client=2E_kid_acc_msg !=3D kid:
+            logge=
r=2Eerror(f"Recieved ACC message with different key id {kid} before "
+    =
                     f"previous ACC message with key id {client=2E_kid_acc_=
msg} "
+                         f"was complete=2E This is currently not ha=
ndled")
+            client=2E_partial_acc_msg =3D b""
+
+        try:
+   =
         msg =3D base64=2Edecodebytes(b64msg=2Eencode())
+            clien=
t=2E_partial_acc_msg +=3D msg
+            client=2E_protocol_acc_msg =3D p=
rotocol
+            client=2E_kid_acc_msg =3D kid
+
+            # Message=
 is not yet complete=2E Wait for more fragments=2E
+            if fragment=
 !=3D "0":
+                return
+
+            handler_name =3D f"receiv=
e_acc_client_{protocol}"
+            if not self=2Edispatch_to_handler(han=
dler_name, client, kid, client=2E_partial_acc_msg):
+                logger=
=2Einfo(f"Received unhandled ACC protocol: {protocol}, handler {handler_nam=
e} not found")
+
+            client=2E_partial_acc_msg =3D b""
+          =
  client=2E_protocol_acc_msg =3D protocol
+
+        except Exception as e:=

+            logger=2Eerror(f"Error parsing ACC message from client: {e}",=
 exc_info=3DTrue)
+
+        client=2E_partial_acc_msg =3D b""
+
+    def r=
ecv_notify_BYTECOUNT_CLI(self, args: str) -> None:
+        cid, bytes_rece=
ived, bytes_sent =3D args=2Esplit(",", 2)
+
+        client =3D self=2E_con=
nected_clients=2Eget(int(cid))
+        if client:
+            client=2Eby=
tes_sent =3D int(bytes_sent)
+            client=2Ebytes_received =3D int(b=
ytes_received)
+
+    def _trigger_client_event(self, event: str, cid: int,=
 kid: int, env: Optional[Dict], extra):
+        client =3D self=2E_connect=
ed_clients=2Eget(cid, None)
+
+        # Remember ACC protocol options if p=
resent
+        if event =3D=3D "CONNECT" and "acc_protocols" in env:
+    =
        client=2Eacc_negotiated_protocols =3D [p=2Estrip() for p in env["ac=
c_protocols"]=2Esplit(":")]
+            client=2E_acc_fragment_length =3D =
int(env['acc_message_len'])
+
+        handler_name =3D f"client_event_{eve=
nt}"
+        if not self=2Edispatch_to_handler(handler_name, client, kid, =
env, extra):
+            logger=2Einfo(f"Client event {event} not handled=
=2E Method {handler_name} does not exist=2E")
+
+    def _add_client(self, =
cid: int) -> None:
+        if not cid in self=2E_connected_clients:
+     =
       self=2E_connected_clients[cid] =3D self=2E_connected_client_class(ci=
d=3Dcid)
+
+    def _remove_client(self, cid: int) -> bool:
+        if cid=
 in self=2E_connected_clients:
+            del self=2E_connected_clients[c=
id]
+            return True
+        else:
+            return False
+
+  =
  async def get_client_status(self) -> OmiCommandResult:
+        cmd_resul=
t =3D self=2Equeue_command("status 3")
+        return await cmd_result
+
+=
    async def send_acc_msg(self, client: ConnectedClient, kid: int, protoco=
l: str, msg: bytes) -> None:
+        """
+        Sends out an ACC to the =
client=2E
+        """
+        if protocol not in client=2Eacc_negotiated_=
protocols:
+            logger=2Eerror(f"Error: trying to send ACC message =
with protocol"
+                         f" {protocol} is not in the negoti=
ated list of "
+                         f"protocols ({client=2Eacc_negotia=
ted_protocols})")
+            return
+
+        # See init=2Ec for the exp=
lanation for the length
+        max_header_size =3D len("ACC,") + len(prot=
ocol) + 1 + 4 + 1 + 2 + 1
+
+        # calculate fragment size with base64 =
encoding
+        fragment_length =3D client=2E_acc_fragment_length * 6 // =
8 - max_header_size
+
+        commands =3D []
+        for part_start in r=
ange(0, len(msg), fragment_length):
+
+            msg_part =3D msg[part_st=
art:part_start + fragment_length]
+            # This creates a multiline b=
ase64 message but that is what
+            # we want for the management in=
terface to have a not overlong
+            # lines
+            b64msg =3D=
 base64=2Eencodebytes(msg_part)=2Edecode()
+
+            flags =3D "6"
+  =
          if part_start + fragment_length < len(msg):
+                flag=
s +=3D "F"
+
+            commands=2Eappend(f"client-acc-msg {client=2Ecid}=
 {kid}\n{protocol}\n{flags}\n{b64msg}\nEND")
+
+        cmd_futures =3D []
=
+        for command in commands:
+            cmd_futures=2Eappend(self=2E=
queue_command(command))
+
+        cmd_results: Tuple[OmiCommandResult] =3D=
 await asyncio=2Egather(*cmd_futures)
+        for cmd_result in cmd_result=
s:
+            if cmd_result=2Eerror:
+                logger=2Eerror(f"Er=
ror: sending ACC message failed: {cmd_result}")
+
+    def client_event_DIS=
CONNECT(self, client: ConnectedClient, kid: int, _env: dict, _extra: str):
=
+        self=2E_remove_client(client=2Ecid)
diff --git a/sample/management=
/omi_tools=2Epy b/sample/management/omi_tools=2Epy
new file mode 100644
ind=
ex 0000000=2E=2E28cf5ba
--- /dev/null
+++ b/sample/management/omi_tools=2Ep=
y
@@ -0,0 +1,92 @@
+#! /usr/bin/python3
+# Copyright (c) 2026 OpenVPN Inc <=
sales@openvpn=2Enet>
+# Copyright (c) 2026 Arne Schwabe <arne@rfc2549=2Eorg=
>
+#
+# Permission is hereby granted, free of charge, to any person obtaini=
ng a copy
+# of this software and associated documentation files (the "Soft=
ware"), to deal
+# in the Software without restriction, including without l=
imitation the rights
+# to use, copy, modify, merge, publish, distribute, s=
ublicense, and/or sell
+# copies of the Software, and to permit persons to =
whom the Software is
+# furnished to do so, subject to the following condit=
ions:
+#
+# The above copyright notice and this permission notice shall be =
included in all
+# copies or substantial portions of the Software=2E
+#
+# =
THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
=
+# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,=

+# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT=2E IN NO EVENT SHA=
LL THE
+# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR =
OTHER
+# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, AR=
ISING FROM,
+# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHE=
R DEALINGS IN THE
+# SOFTWARE=2E
+import asyncio
+import os
+import re
+fro=
m dataclasses import dataclass
+
+from omi import OmiProtocol, ConnectionPr=
operties
+
+
+@dataclass
+class ConnectData(ConnectionProperties):
+    soc=
ket: str
+
+
+openvpn_escape_re =3D re=2Ecompile(r'(["\\])')
+filt_ctrl_re =
=3D re=2Ecompile(r"[\x00-\x1f\x7f]+")
+
+
+def openvpn_escape(text:str) -> =
str :
+    """Escapes a string to be safely used for OpenVPN inside
+    a =
quoted string
+
+    Something like 'client-deny 2 3 "{openvpn_escape(reaso=
n)}" "{openvpn_escape(client_reason)}"'
+    """
+    text =3D re=2Esub(fil=
t_ctrl_re, ' ', text)
+    text =3D re=2Esub(openvpn_escape_re, r'\\\1', te=
xt)
+    return text=2Erstrip()
+
+
+def get_unix_script_environment() -> C=
onnectData | None:
+    password =3D os=2Eenviron=2Eget("MANAGEMENT_PASSWOR=
D", None)
+    socket =3D os=2Eenviron=2Eget("MANAGEMENT_SOCKET", None)
+
+=
    if password and socket:
+        return ConnectData(password=3Dpassword=
, socket=3Dsocket)
+    else:
+        return None
+
+
+async def start_man=
agement_protocol(connect_data: ConnectData, protocol: OmiProtocol):
+    # =
Get a reference to the event loop as we plan to use
+    # low-level APIs=
=2E
+    loop =3D asyncio=2Eget_running_loop()
+
+    finish_future =3D loo=
p=2Ecreate_future()
+
+    print(f"Connecting to management socket {connect=
_data=2Esocket}=2E=2E=2E")
+    transport, protocol =3D await loop=2Ecreate=
_unix_connection(lambda: protocol(finish_future, connect_data),
+          =
                                                  connect_data=2Esocket)
+
=
+    return transport, protocol, finish_future
+
+
+def run_main(main_func,=
 connect_parameters: ConnectData =3D None):
+    """
+    Example function =
to run a main function to be either using the
+    environment variable for=
 the unix-script or to use=2E If the unix-script
+    environment are detec=
ted, the function will run the main_func
+    with the ConnectData from the=
 environment=2E If the environment variables
+    are not available, it wil=
l fall back to the connect_parameters
+    if present=2E
+    :param connec=
t_parameters:  fallback connect parameters if unix-script is not available
=
+    :param main_func:           The function to call=2E
+    :return:
+   =
 """
+    unix_script_parameters =3D get_unix_script_environment()
+    if =
unix_script_parameters:
+        asyncio=2Erun(main_func(unix_script_parame=
ters))
+    elif connect_parameters:
+        asyncio=2Erun(main_func(conne=
ct_parameters))
+    else:
+        print(f"Must be called via unix-script"=
)

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1859?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ib09bafabf6=
12e9501ea757647c86a450c73228a5
Gerrit-Change-Number: 1859
Gerrit-PatchSet: =
12
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: Mateu=
sz Mazurek
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>
Gerrit-Attention: Mateusz Mazurek

--CzcFG7goesk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Mateusz Mazurek=2E </p>
<p>Arne Schwabe <strong>uploa=
ded patch set #12</strong> to this change=2E</p><p><a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1859?usp=3Demail">View Change</a></p><pre cla=
ss=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;">Add python scripts that demonstrate using the mangement interface<br>=
<br>Change-Id: Ib09bafabf612e9501ea757647c86a450c73228a5<br>Signed-off-by: =
Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;<br>---<br>M sample/Makefile=2Eam<br=
>A sample/management/omi=2Epy<br>A sample/management/omi_client_protocol=2E=
py<br>A sample/management/omi_server_demo=2Epy<br>A sample/management/omi_s=
erver_protocol=2Epy<br>A sample/management/omi_tools=2Epy<br>6 files change=
d, 1,132 insertions(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" s=
tyle=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull =
ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/59/1859/12</pre><pr=
e style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>=
diff --git a/sample/Makefile=2Eam b/sample/Makefile=2Eam</span><br><span>in=
dex f3528ba=2E=2E28574d9 100644</span><br><span>--- a/sample/Makefile=2Eam<=
/span><br><span>+++ b/sample/Makefile=2Eam</span><br><span>@@ -16,6 +16,7 @=
@</span><br><span>        $(builddir)/sample-plugins/Makefile</span><br><sp=
an> </span><br><span> EXTRA_DIST =3D \</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+	management \</span><br><span> 	sample-plugins \</span><=
br><span> 	sample-config-files \</span><br><span> 	sample-keys \</span><br>=
<span>diff --git a/sample/management/omi=2Epy b/sample/management/omi=2Epy<=
/span><br><span>new file mode 100644</span><br><span>index 0000000=2E=2E75e=
eece</span><br><span>--- /dev/null</span><br><span>+++ b/sample/management/=
omi=2Epy</span><br><span>@@ -0,0 +1,364 @@</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+# Copyright (c) 2026 OpenVPN Inc &lt;sales@openvpn=
=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# Copyrig=
ht (c) 2026 Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# Permission is hereby granted, free of charge, to any pers=
on obtaining a copy</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
# of this software and associated documentation files (the &quot;Software&q=
uot;), to deal</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# in =
the Software without restriction, including without limitation the rights</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+# to use, copy, modif=
y, merge, publish, distribute, sublicense, and/or sell</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+# copies of the Software, and to permit =
persons to whom the Software is</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+# furnished to do so, subject to the following conditions:</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# The above copyright notice and this per=
mission notice shall be included in all</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+# copies or substantial portions of the Software=2E</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# THE SOFTWARE IS PROVIDED &quot;AS IS&qu=
ot;, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRA=
NTIES OF MERCHANTABILITY,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT=2E IN NO EVENT=
 SHALL THE</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# AUTHORS=
 OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+# LIABILITY, WHETHER IN AN ACTI=
ON OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR=
 THE USE OR OTHER DEALINGS IN THE</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+# SOFTWARE=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# This is a=
n example implementation in python and asyncio to drive OpenVPN&#39;s</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+# management interface (O=
MI)=2E The permissive license allows you to use this</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# code in other projects=2E</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+&quot;&quot;&quot;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+Implementation of the OpenVPN management interface (O=
MI) protocol=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+This implements the gen=
eric part of the OMI protocol that is common</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+to both client and server=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+&quot;&quot;&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+import asyncio</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+import inspect</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+import logging</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+import re</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+from asyncio import Future, Event, Task, Queue</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+from dataclasses import dataclass</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+from datetime import date=
time</span><br><span style=3D"color: hsl(120, 100%, 40%);">+from functools =
import partial</span><br><span style=3D"color: hsl(120, 100%, 40%);">+from =
typing import override, List, Optional, Awaitable, Coroutine</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+OMI_PASSWORD_PROMPT =3D b&quot;ENTER PASSWORD:&quot;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+logger =3D logging=2EgetLogger(__name__=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+@dataclass</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+class OmiCommandResult:</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    command: str</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    result: List[str]</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    error: bool</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    status_text: str</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+@datacl=
ass</span><br><span style=3D"color: hsl(120, 100%, 40%);">+class OmiSendCom=
mand:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    command: s=
tr</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    result: Futur=
e[OmiCommandResult]</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+@dataclass</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+class ConnectionProperties:</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    &quot;&quot;&quot;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    Properties for connecting to the=
 management interface=2E</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    &quot;&quot;&quot;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    password: Optional[str]</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+class OmiProtocol(asyn=
cio=2EProtocol):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 def __init__(self, finish_future: Future, connect_data: ConnectionProperti=
es):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        super()=
=2E__init__()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  self=2E_connect_data: ConnectionProperties =3D connect_data</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        self=2Ebytes_received: int =3D 0</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        self=2Ebytes_sent: int =
=3D 0</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        self=
=2Eversion: int =3D -1</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        self=2Erecv_buffer: bytes =3D b&quot;&quot;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        self=2Efinish_future: Future =3D=
 finish_future</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   self=2Etransport: Optional[asyncio=2ETransport] =3D None</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        # Event to allow waiting for status of the und=
erlying socket</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   # to become available for writing</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        self=2E_can_send: Event =3D asyncio=2EEvent()</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        self=2E_can_send=
=2Eclear()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        # Event to track whe=
n the management interface is ready to receive</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        # commands from us</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        self=2E_management_ready: Event =
=3D asyncio=2EEvent()</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        self=2E_management_ready=2Eclear()</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        self=2E_response =3D []</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        self=2E_response_ready: Event =3D asyncio=2EEvent=
()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        self=2E_r=
esponse_ready=2Eclear()</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        self=2E=
_send_queue: Queue =3D asyncio=2EQueue()</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        self=2E_send_task: Task =3D asyncio=2Ecreate_t=
ask(self=2E_send_loop())</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        self=
=2Erunning_tasks =3D set()</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    @override</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    def eof_received(self) -&gt; None=
:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        logger=2Ei=
nfo(&#39;EOF received=2E Shutting down=2E&#39;)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        self=2E_stop()</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    @override</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    def connection_lost(self, exc: Exception | None) -&gt; None:</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        if exc:</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            logger=2Ewarning=
(f&#39;Connection lost ({exc})=2E Shutting down=2E&#39;)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        else:</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            logger=2Ewarning(f&#39;Connectio=
n lost=2E Shutting down=2E&#39;)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        self=2E_stop()</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 def _stop(self) -&gt; None:</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if not self=2Efinish_future=2Edone():</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            # If we are disconnected or =
stop, there is no sense trying</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            # to still send commands to the management interface=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            self=2E=
_send_task=2Ecancel()</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            self=2Efinish_future=2Eset_result(True)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    async def _send_loop(self) -&gt; None:</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        while True:</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            command: OmiSendCommand =
=3D await self=2E_send_queue=2Eget()</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            await self=2E_can_send=2Ewait()</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            self=2Esend_line(comma=
nd=2Ecommand)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            response: Lis=
t[str] =3D []</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      response_complete =3D False</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       # This is a bit brittle as it will loop forever if not getting a</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            # line that=
 starts with ERROR or SUCCESS=2E With a normal OpenVPN</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            # daemon that speak the corr=
ect protocol this should not be a</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            # problem</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            while not response_complete:</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                await self=2E_response=
_ready=2Ewait()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                line =
=3D self=2E_response=2Epop(0)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                response=2Eappend(line)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                if not self=2E_response:</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                    self=2E_response_read=
y=2Eclear()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                lastline =
=3D response[-1]</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
             if lastline=2Estartswith(&#39;ERROR: &#39;):</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                    error =3D True</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                    re=
sponse_complete =3D True</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                    _, status_text =3D lastline=2Esplit(&quot;: &quot;=
, 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                elif lastline=2Est=
artswith(&#39;SUCCESS: &#39;):</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                    error =3D False</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                    response_complete =3D True</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    _=
, status_text =3D lastline=2Esplit(&quot;: &quot;, 1)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                elif lastline =3D=3D &quo=
t;END&quot;:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
             error =3D False</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                    response_complete =3D True</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                    status_text =3D Non=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                el=
se:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
    # Other lines do not complete a response</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                    pass</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            # logger=2Edebug(f&#39;Result received command: {res=
ponse}&#39;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     result =3D OmiCommandResult(command=2Ecommand, response[:-1], error, s=
tatus_text)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            if not command=
=2Eresult=2Ecancelled():</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                command=2Eresult=2Eset_result(result)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            logger=2Edebug(f&quot;Command done=2E&quot;=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    @override</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    def pause_writing(self) -&gt; None:</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        self=2E_can_s=
end=2Eclear()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    @override</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    def resume_writing(self) -&=
gt; None:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        se=
lf=2E_can_send=2Eset()</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    @override</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    def connection_mad=
e(self, transport) -&gt; None:</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        peername =3D transport=2Eget_extra_info(&#39;peername&#3=
9;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        logger=
=2Einfo(&#39;Connection from {}&#39;=2Eformat(peername))</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        self=2Etransport =3D transport=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        self=2E_can=
_send=2Eset()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    def _check_pw_respons=
e(self, fut: Future[OmiCommandResult]) -&gt; None:</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if fut=2Eexception():</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            logger=2Eerror(f&quot;=
Error authenticating with password: {fut=2Eexception()}&quot;)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            self=2Etransport=2Ec=
lose()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            r=
eturn</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        result =3D fut=2Eresult()=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if result=2Eerror or result=2E=
status_text !=3D &quot;password is correct&quot;:</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            logger=2Eerror(f&quot;Received un=
expected status after trying to authenticate: {result=2Estatus_text!r}&quot=
;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            self=
=2Etransport=2Eclose()</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            return</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    def handle_pa=
ssword_prompt(self) -&gt; None:</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        # OMI expects us to authenticate with the password just=
 on</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        # its ow=
n on a line</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
if self=2E_connect_data=2Epassword:</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            fut =3D self=2Equeue_command(f&quot;{self=2E_co=
nnect_data=2Epassword}&quot;)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            fut=2Eadd_done_callback(self=2E_check_pw_response)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        else:</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            logger=2Eerror(&=
quot;No password provided for authentication&quot;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            self=2Etransport=2Eclose()</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    @override</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    def data_received(self, data: bytes) -&gt; =
None:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        # OMI =
protocol is pure text so decode everything as UTF-8</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        message =3D data</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        self=2Erecv_buffer +=3D mess=
age</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        # Management protocol does =
not add a newline after the password prompt</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        if not self=2E_management_ready=2Eis_set() =
and self=2Erecv_buffer=2Estartswith(OMI_PASSWORD_PROMPT):</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            logger=2Edebug(f&quot;Rec=
eived password prompt&quot;)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            self=2Erecv_buffer =3D self=2Erecv_buffer[len(OMI_PASS=
WORD_PROMPT) + 1:]</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           self=2Ehandle_password_prompt()</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            return</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        parts =3D self=2Erecv_buffer=2Esplit(b&quot;\r\n&quot;)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        # pass complete lines to recvLine</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        for part in parts=
[:-1]:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            p=
art =3D part=2Edecode()</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            logger=2Edebug(f&#39;Line received: {part!r}&#39;)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            self=2Erecv_line=
(part)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        # keep the last incomple=
te line for the next call</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        self=2Erecv_buffer =3D parts[-1]</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    def recv_line(self, line: str) -&gt; None:</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        if line=2Estartswith(&quot;&gt;&=
quot;):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
# this is an asynchronous message</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            self=2Erecv_notify(line)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        else:</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            # normal message get passed to the _se=
nd_loop task</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     self=2E_response=2Eappend(line)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            self=2E_response_ready=2Eset()</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    def recv_notify(self, line: str) -&gt; None:</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        if not &quot;:&qu=
ot; in line:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     logger=2Ewarning(&quot;Invalid line received: &quot; + line)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            return</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        command, args =3D line[1:]=2Esplit(&quot;=
:&quot;, 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        # do dynamic dispat=
ch based on command to call a handler</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        if not self=2Edispatch_to_handler(f&quot;recv_not=
ify_{command}&quot;, args):</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            logger=2Einfo(&quot;Unknown notify line received: &quot=
; + line)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    def dispatch_to_handler(se=
lf, handlername:str, *args, **kwargs):</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        &quot;&quot;&quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        Looks up if this class or a subclass has =
a handler for the given</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        command and either directly calls it or schedules it as a corou=
tine=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        :ret=
urn: true if a handler was found and called</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        &quot;&quot;&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if hasattr(self, handlername):</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            handler =3D g=
etattr(self, handlername)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            if inspect=2Eiscoroutinefunction(handler):</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                logger=2Edebug(f&q=
uot;Calling async handler {handler}&quot;)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                task =3D self=2Eadd_background_task(=
handler(*args, **kwargs), handlername)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            else:</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                try:</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                    logger=2Edebug(f&quot;Calling handler=
 {handler}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                  handler(*args, **kwargs)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                except Exception as e:</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                    logger=2Eerro=
r(f&quot;Error executing handler {handlername}: {e}&quot;, exc_info=3DTrue)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            return True</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        else:</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            return False</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    def _background_task_done(self, handler_name:str, =
task: Task):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 self=2Erunning_tasks=2Eremove(task)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        if task=2Eexception():</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            logger=2Eerror(f&quot;Error executi=
ng background task {handler_name}: {task=2Eexception()}&quot;)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    def add_background_task(self, func:Coroutine, n=
ame:Optional[str]=3DNone) -&gt; Task:</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        &quot;&quot;&quot;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        Schedules an async task to run in the back=
ground and keep a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      reference to the task so it will not be garbage collected=2E</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        &quot;&quot;&quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        task =3D asyn=
cio=2Ecreate_task(func)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        self=2Erunning_tasks=2Eadd(task)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        if not name:</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            name =3D repr(func)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        task=2Eadd_done_callback(partial(self=2E_background_task_done, name=
))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return ta=
sk</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    def recv_notify_INFO(self, args: str) -&gt; None:</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        m =3D re=2Ema=
tch(r&quot;OpenVPN Management Interface Version (?P&lt;version&gt;\d+)&quot=
;, args)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if =
m:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            self=
=2Eversion =3D int(m=2Egroup(&quot;version&quot;))</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            self=2Equeue_command(&quot;versi=
on 6&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    self=2E_management_ready=2Eset()</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        else:</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            logger=2Ewarning(f&quot;Unknown INFO line received: =
{args}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    def recv_notify_BYTEC=
OUNT(self, args: str) -&gt; None:</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        bytes_received, bytes_sent =3D args=2Esplit(&quot;,&q=
uot;, 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        sel=
f=2Ebytes_sent =3D int(bytes_sent)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        self=2Ebytes_received =3D int(bytes_received)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    async def _release_hold_task(self, hold_t=
ime: int =3D 0) -&gt; None:</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        await asyncio=2Esleep(hold_time)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        await self=2Equeue_command(&quot;hold =
release&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    def recv_notify_HOLD=
(self, args):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  _text, hold_time =3D args=2Esplit(&quot;:&quot;, 1)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        hold_time =3D int(hold_time)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        self=2Eadd_background_task(self=
=2E_release_hold_task(hold_time))</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    d=
ef queue_command(self, command: str) -&gt; Future[OmiCommandResult]:</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        cmd =3D OmiSendCom=
mand(command, Future())</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        self=2E_send_queue=2Eput_nowait(cmd)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        return cmd=2Eresult</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    async def management_ready(self) -&gt; int:</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        &quot;&quot;&quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        Waits until th=
e management interface is ready=2E Returns the management interface version=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &quot;&q=
uot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        a=
wait self=2E_management_ready=2Ewait()</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        return self=2Eversion</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    def send_line(self, line: str) -&gt; None:</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        logger=2Edebug(f&quot;Sending =
line: {line}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        self=2Etransport=2Ewrite(f&quot;{line}\n&quot;=2Eencode())</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    &quot;&quot;&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    Set the bytecount interval=2E Use 0 to d=
isable</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;&qu=
ot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    async def set_bytecount_i=
nterval(self, interval: int):</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        return await self=2Equeue_command(f&quot;bytecount {inter=
val}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    async def enable_log(se=
lf):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return =
await self=2Equeue_command(&quot;log on&quot;)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    def recv_notify_LOG(self, args):</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        # &gt;LOG:1786453401,D,MANAGEMENT: CMD &#3=
9;bytecount 30&#39;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        timestamp, level, message =3D args=2Esplit(&quot;,&quot;, 2)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        timestamp =3D datetime=2Efromtimestam=
p(int(timestamp))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      level =3D level=2Estrip()</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        message =3D message=2Estrip()</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        self=2Elog_message(timestamp, level, =
message)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    def log_message(self, time=
:datetime, level:str, message:str):</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        &quot;&quot;&quot;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        A new log message has been received=2E This =
method is intended</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       to be overridden by a subclass to handle the log messages=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        :param time:    tim=
e in local time format</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        :param level:   level of the log message</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        :param message: the log message i=
tself</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        :retur=
n:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &quot;&qu=
ot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        lo=
gger=2Edebug(f&quot;Received log message: {time}, {level}, {message}&quot;)=
</span><br><span>diff --git a/sample/management/omi_client_protocol=2Epy b/=
sample/management/omi_client_protocol=2Epy</span><br><span>new file mode 10=
0644</span><br><span>index 0000000=2E=2E75a31d5</span><br><span>--- /dev/nu=
ll</span><br><span>+++ b/sample/management/omi_client_protocol=2Epy</span><=
br><span>@@ -0,0 +1,131 @@</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#!/usr/bin/env python3</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+# Copyright (c) 2026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+# Copyright (c) 2026 Arn=
e Schwabe &lt;arne@rfc2549=2Eorg&gt;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
 Permission is hereby granted, free of charge, to any person obtaining a co=
py</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# of this softwar=
e and associated documentation files (the &quot;Software&quot;), to deal</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+# in the Software with=
out restriction, including without limitation the rights</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+# to use, copy, modify, merge, publish=
, distribute, sublicense, and/or sell</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+# copies of the Software, and to permit persons to whom t=
he Software is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# fur=
nished to do so, subject to the following conditions:</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# The above copyright notice and this permission notice sha=
ll be included in all</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+# copies or substantial portions of the Software=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# THE SOFTWARE IS PROVIDED &quot;AS IS&quot;, WITHOUT WARRA=
NTY OF ANY KIND, EXPRESS OR</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTA=
BILITY,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# FITNESS FO=
R A PARTICULAR PURPOSE AND NONINFRINGEMENT=2E IN NO EVENT SHALL THE</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+# AUTHORS OR COPYRIGHT HOLD=
ERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TO=
RT OR OTHERWISE, ARISING FROM,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER =
DEALINGS IN THE</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# SO=
FTWARE=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+import asy=
ncio</span><br><span style=3D"color: hsl(120, 100%, 40%);">+import base64</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+import logging</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+from asyncio import Future=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+from typing import =
Tuple</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+from omi import OmiProtocol, OmiC=
ommandResult, ConnectionProperties</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+logg=
er =3D logging=2EgetLogger(__name__)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+class OMIClientProtoc=
ol(OmiProtocol):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 &quot;&quot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    Implement the management protocol for the client  </span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    &quot;&quot;&quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    def __init__(self, finish_future: Future, connect_da=
ta: ConnectionProperties):</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        super()=2E__init__(finish_future=3Dfinish_future, connect_da=
ta=3Dconnect_data)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       self=2E_partial_acc_msg =3D b&quot;&quot;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        self=2E_protocol_acc_msg =3D &quot;&qu=
ot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        self=2E_=
acc_fragment_length =3D 980</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        self=2E_acc_negotiated_protocols =3D []</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    async def send_acc_msg(self, protocol: str, msg: bytes=
):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &quot;&qu=
ot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        Se=
nds out an ACC to the server using the specified ACC message length</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        :param protocol:</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        :param msg:</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        :param fragmen=
t_length:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        :r=
eturn:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &quot=
;&quot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  if protocol not in self=2E_acc_negotiated_protocols:</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            logger=2Eerror(f&quot;Error:=
 trying to send ACC message with protocol &quot;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                         f&quot;{protocol} is =
not in the negotiated list of &quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                         f&quot;protocols ({self=2E_acc_ne=
gotiated_protocols})&quot;)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            return</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        # Se=
e init=2Ec for the explanation for the length calculation</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        max_header_size =3D len(&quot=
;ACC,&quot;) + len(protocol) + 1 + 4 + 1 + 2 + 1</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        # calculate fragment size with base64 encoding</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        fragment_length =3D se=
lf=2E_acc_fragment_length * 6 // 8 - max_header_size</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        commands =3D []</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        for part_start in range(0, len(msg), fragment_le=
ngth):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            msg_part =3D msg[par=
t_start:part_start + fragment_length]</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            # This creates a multiline base64 message but=
 that is what</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      # we want for the management interface to have a not overlong</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            # lines</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            b64msg =3D base=
64=2Eencodebytes(msg_part)=2Edecode()</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           flags =3D &quot;6&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            if part_start + fragment_length &lt; len(msg):</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                flags=
 +=3D &quot;F&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            command=
s=2Eappend(f&quot;acc-msg\n{protocol}\n{flags}\n{b64msg}\nEND&quot;)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        cmd_futures =3D []</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        for command in commands:</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            cmd_futures=
=2Eappend(self=2Equeue_command(command))</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        cmd_results: Tuple[OmiCommandResult] =3D await asyncio=2Egather(*=
cmd_futures)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        for cmd_result in =
cmd_results:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     if cmd_result=2Eerror:</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                logger=2Eerror(f&quot;Error: sending ACC message fa=
iled: {cmd_result}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    def recv_=
notify_ACC_PROTOCOLS(self, args: str):</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        params =3D args=2Esplit(&quot;,&quot;)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        acc_params =3D {}</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        for p in params:</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            k, v =3D p=2Esplit(&quot=
;=3D&quot;, 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       acc_params[k=2Estrip()] =3D v=2Estrip()</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        self=2E_acc_negotiated_protocols =3D acc_params[&#39;protoc=
ols&#39;]=2Esplit(&quot;:&quot;)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  self=2E_acc_fragment_length =3D int(acc_params[&#39;message_len&#39;])</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    def recv_notify_ACC(self, args: str):=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        protocol, f=
ragment, b64msg =3D args=2Esplit(&quot;,&quot;, 2)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        if self=2E_partial_acc_msg and self=2E_protocol_acc_msg=
 !=3D protocol:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        logger=2Eerror(f&quot;Received ACC message with protocol {protocol}=
 before &quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
                    f&quot;previous ACC message with protocol {self=2E_prot=
ocol_acc_msg} was complete&quot;)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            self=2E_partial_acc_msg =3D b&quot;&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        try:</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            msg =3D base64=2Edecodebytes(b64msg=2Eenc=
ode())</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            s=
elf=2E_partial_acc_msg +=3D msg</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            self=2E_protocol_acc_msg =3D protocol</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        except Exception as e:</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            logger=2Ee=
rror(f&quot;Error parsing ACC message: {e}&quot;, exc_info=3DTrue)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            self=2E_partial_=
acc_msg =3D b&quot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            return</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        fragme=
nted =3D fragment !=3D &quot;0&quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        logger=2Edebug(</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            f&quot;Received ACC message (fragment {fra=
gmented}, protocol {protocol!r}), with payload {msg=2Edecode()!r}&quot;)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        # Message is not yet complete=2E =
Wait for more fragments=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if fragmented:</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            return</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if=
 not self=2Edispatch_to_handler(f&quot;receive_acc_{protocol}&quot;, self=
=2E_partial_acc_msg):</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            logger=2Einfo(f&quot;Received unhandled ACC protocol: {protoc=
ol}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        self=2E_partial_acc_=
msg =3D b&quot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        self=2E_protocol_acc_msg =3D &quot;&quot;</span><br><span>diff --=
git a/sample/management/omi_server_demo=2Epy b/sample/management/omi_server=
_demo=2Epy</span><br><span>new file mode 100755</span><br><span>index 00000=
00=2E=2Ec0fd4f5</span><br><span>--- /dev/null</span><br><span>+++ b/sample/=
management/omi_server_demo=2Epy</span><br><span>@@ -0,0 +1,305 @@</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#! /usr/bin/env python3</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+# Copyright (c) 2026 Open=
VPN Inc &lt;sales@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# Copyright (c) 2026 Arne Schwabe &lt;arne@rfc2549=2Eorg&gt=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+# Permission is hereby granted, free=
 of charge, to any person obtaining a copy</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+# of this software and associated documentation file=
s (the &quot;Software&quot;), to deal</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+# in the Software without restriction, including without =
limitation the rights</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+# to use, copy, modify, merge, publish, distribute, sublicense, and/or se=
ll</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# copies of the S=
oftware, and to permit persons to whom the Software is</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+# furnished to do so, subject to the fol=
lowing conditions:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# The above copyrig=
ht notice and this permission notice shall be included in all</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+# copies or substantial portions =
of the Software=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# THE SOFTWARE IS P=
ROVIDED &quot;AS IS&quot;, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+# IMPLIED, INCLUDING BUT NO=
T LIMITED TO THE WARRANTIES OF MERCHANTABILITY,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRI=
NGEMENT=2E IN NO EVENT SHALL THE</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGE=
S OR OTHER</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# LIABILI=
TY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+# OUT OF OR IN CONNECTIO=
N WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+# SOFTWARE=2E</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+import asyncio</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+import logging</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+from asyncio import Future</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+from base64 import standard_b64decode</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+from dataclasses import field, dataclass</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+from typing import Dict, Opt=
ional</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+from omi_server_protocol import O=
MIServerProtocol, ConnectedClient</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+from omi_tools import run_main, start_management_protocol, Co=
nnectData</span><br><span style=3D"color: hsl(120, 100%, 40%);">+from omi_t=
ools import openvpn_escape</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# This imple=
ment a small demonstration of using the</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+# OpenVPN Access Server Management Interface (OMI)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+# and a script that does=
 various action on the client depending</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+# on the username the user connects with</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+# ensure that you have a proper ce=
rtificate based authentication setup</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+# before using this script</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+# (e=2Eg=2E https://github=2Ecom/openvpn/openvpn/bl=
ob/master/doc/man-sections/example-fingerprint=2Erst)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+# usage:</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+# --management /path/to/omi_server_demo=2Epy unix-script</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+# The main purpose of this script is to test/force ce=
rtain client/server</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
# behaviour=2E As a test script this is done on the username but also serve=
s</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# as an example ho=
w to implement something similar for normal usage=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# if a username is prefixed with url it uses the old OPEN_U=
RL method (e=2Eg=2E urlrick)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# - fail:=
 sends AUTH_FAILED</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
 - failn: sends AUTH_FAILED wiht \n</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# - failtemp: sends AUTH_FAILED,TEMP:Go away for a while</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+# - failtemp42: sends =
AUTH_FAILED,TEMP and backoff for 42s</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#     - failtempnr: sends AUTH_FAILED,TEMP and instructs t=
o go the next remote</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+# - success: sends AUTH_SUCCESS</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+# - faildelay: sends AUTH_FAILED after 20s</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+# - successdelay: sends AUTH_SUCCESS af=
ter 20s</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# - rick: se=
nds you to a certain youtube site and auth you</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+# - openvpn: sends you to community=2Eopenvpn=2E=
net</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# - totp: Does c=
rtext based 2FA with secret &quot;totpinsecuretotp&quot;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+# - google: sends you to https://www=
=2Egoogle=2Ecom/search?q=3Dhidden without any flags</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# - googleext: sends you to https://www=
=2Egoogle=2Ecom/search?q=3Dexternal with external flags and WEBAUTH \</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#         - dnssec: send =
only dnssec servers</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
# - nodns: no dns servers</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+# - dnssecfb: dns server with fallback to dns without dnnsec</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+# - dnsdhcp: dns options and=
 dhcp_options</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# - dn=
sport: dns server with custom port</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+# - failaccdpc1: auth failed message indicating that the cli=
ent is missing dpc1 ACC support=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+# - failaccdpc1user: auth failed message indicating that the=
 client is missing dpc1 ACC support indicating a auth-token and user for re=
connecting</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#     - f=
ailaccflower: auth failed message indicating that the client is missing flo=
wer and power ACC support=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+# - default: push DNS 8=2E8=2E8=2E8 and default route</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+# - notify: Gives the client a m=
essage to display to the user via notify protocol</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+# The hard-coded secret</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+totp_secret =3D &quot;totpinsecuretotp&quot;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+logging=2EbasicConfig()</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+logger =3D logging=2EgetLogger(__name__)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+logger=2EsetLevel(logging=2EI=
NFO)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+try:</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    import pyotp</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+except ImportError:</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    logger=2Einfo(&quot;pyotp module not found=2E TO=
TP testing disabled&quot;)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+@dataclass</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+class ServerDemoConnectedClient(Connecte=
dClient):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    # Reme=
mber the key-id that we authenticated</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    authenticated_kid: int =3D -1</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    env: Dict[str, str] =3D field(default=
_factory=3Ddict)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+class ServerDemoProtocol(OMIServerProtoco=
l):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    def __init__=
(self, finish_future: Future, connect_data: ConnectData =3D None):</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        super()=2E__init__(f=
inish_future, connect_data)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        self=2E_connected_client_class =3D ServerDemoConnectedClien=
t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    def client_event_ESTABLISHED(self=
, client: ServerDemoConnectedClient, kid: int, env: Dict, extra: str):</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        print(f&quot;CLi=
ent connected: {client}&quot;)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    def =
client_event_CONNECT(self, client: ServerDemoConnectedClient, kid: int, env=
: Dict, extra: str) -&gt; None:</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        print(f&quot;Authenticating client {client=2Ecid}, {kid=
}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cli=
ent=2Eauthenticated_kid =3D kid</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        client=2Eenv =3D env</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        self=2Eadd_background_task(self=2Edo_client_auth(client, kid))</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    def client_event_REAUTH(self, client:=
 ServerDemoConnectedClient, kid: int, env: dict, extra: str):</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        print(f&quot;Re-authentic=
ating client {client}, {kid}&quot;)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        client=2Eenv =3D env</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        _ =3D self=2Equeue_command(f&quot;client-a=
uth-nt {client=2Ecid} {kid}&quot;)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    async def deny_clie=
nt(self, client: ServerDemoConnectedClient, kid: int, reason: str,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                          cl=
ient_reason: Optional[str] =3D None) -&gt; None:</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        # Note, for this test script sending y=
our real reason if you do not</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        # specify a client reason is okay=2E In a real environmen=
t, this kind</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 # of information is potentially bad</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if not client_reason:</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            client_reason =3D reason</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        client_deny =3D f&#39;client-deny {client=
=2Ecid} {kid} &quot;{openvpn_escape(reason)}&quot; &quot;{openvpn_escape(cl=
ient_reason)}&quot;&#39;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        await self=2Equeue_command(client_deny)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    async def do_client_auth(self, client: ServerDemoConnect=
edClient, kid: int) -&gt; None:</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        username =3D client=2Eenv=2Eget(&quot;username&quot;, &=
quot;(empty username)&quot;)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        # =
success</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if u=
sername=2Estartswith(&quot;url&quot;):</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            username =3D username[3:]</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            method =3D &quot;openurl&q=
uot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            web=
auth =3D &quot;OPEN_URL:&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        else:</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            method =3D &quot;webauth&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            webauth =3D &quot;WEB_AUTH::&quot;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        if username =3D=3D &#39;fail&#3=
9; or &#39;UV_FAIL&#39; in client=2Eenv:</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            await self=2Edeny_client(client, kid, &quo=
t;fail&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  elif username =3D=3D &#39;failtemp&#39;:</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            await self=2Edeny_client(client, kid, &q=
uot;TEMP:Go away for a while&quot;)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        elif username =3D=3D &#39;failn&#39;:</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            await self=2Edeny_cli=
ent(client, kid, &quot;Bonus new line for you!\n&quot;)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        elif username =3D=3D &#39;failn=
2&#39;:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
await self=2Edeny_client(client, kid, &quot;Bonus new line for you!\nand an=
other one\n&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       elif username =3D=3D &#39;failtemp42&#39;:</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            await self=2Edeny_client(client, =
kid, &quot;TEMP[backoff 42]:Go away for a 42s&quot;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        elif username =3D=3D &#39;failtem=
pnr&#39;:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  await self=2Edeny_client(client, kid, &quot;TEMP[backoff 11,advance remot=
e]:Annoy the next server!&quot;)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        elif username =3D=3D &#39;failaccdpc1&#39;:</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            await self=2Edeny_=
client(client, kid,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                                   &quot;ACC[protocol dpc1]: To connect to =
this server you need to upgrade to a client that supports the OpenVPN Inc d=
evice posture protocol, e=2Eg=2E OpenVPN Connect version 1=2E2=2E3 or later=
&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        elif=
 username =3D=3D &#39;failaccflower&#39;:</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            await self=2Edeny_client(client, kid, &qu=
ot;ACC[protocol flower power]: You need to embrace the flower power&quot;)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        elif usernam=
e =3D=3D &#39;failaccdpc1user&#39;:</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            await self=2Edeny_client(client, kid,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                             =
      &quot;ACC[protocol flower power, user c3VjY2Vzcw=3D=3D, pass MTIzNDU2=
Nzg=3D]: Please come back again  after you enabled dpc1&quot;)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        elif username =3D=3D &#3=
9;success&#39;:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        await self=2Esend_client_auth(client, kid)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        elif username =3D=3D &#39;faildelay&=
#39;:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            aw=
ait asyncio=2Esleep(20)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            await self=2Edeny_client(client, kid, &quot;I thought 20s a=
bout it and rejected you after that time&quot;)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        elif username =3D=3D &#39;successdelay&=
#39;:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            aw=
ait asyncio=2Esleep(20)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            await self=2Esend_client_auth(client, kid)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        elif username=2Estartswith(&=
#39;totp&#39;):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        timeout =3D 90</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            extra =3D f&quot;CR_TEXT:E,R:Please enter your TOTP code, {u=
sername}!&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        logger=2Einfo(f&quot;The TOTP the client needs to provide is: {self=
=2Eget_current_totp_code()}&quot;)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            await self=2Esend_pending_auth(client, kid, extr=
a, timeout)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
elif username =3D=3D &#39;rick&#39;:</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            await asyncio=2Esleep(3)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            await self=2Esend_pending_aut=
h(client, kid, webauth + &quot;https://www=2Eyoutube=2Ecom/watch?v=3DdQw4w9=
WgXcQ&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     await asyncio=2Esleep(10)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            await self=2Edeny_client(client, kid, &quot;I got yo=
u&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        eli=
f username =3D=3D &#39;openvpn&#39;:</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            await self=2Esend_pending_auth(client, kid, we=
bauth + &quot;https://community=2Eopenvpn=2Enet&quot;)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            await self=2Esend_client_aut=
h(client, kid)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   elif username =3D=3D &#39;googleext&#39;:</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            await self=2Esend_pending_auth(client,=
 kid, &quot;WEB_AUTH:external:https://www=2Egoogle=2Ecom/search?q=3Dexterna=
l&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 await asyncio=2Esleep(10)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            await self=2Esend_client_auth(client, kid)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        elif username =3D=3D &#39=
;google&#39;:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      await self=2Esend_pending_auth(client, kid, &quot;WEB_AUTH::https://w=
ww=2Egoogle=2Ecom/search?q=3Dexternal&quot;)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            await asyncio=2Esleep(10)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            await self=2Esend_cl=
ient_auth(client, kid)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        elif username =3D=3D &#39;special&#39;:</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            extra =3D f&quot;CR_TEXT:E:This =
special username is known, doing nothing, really&quot;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            await self=2Esend_pending_au=
th(client, kid, extra)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        elif username in [&#39;dnssec&#39;, &#39;nodns&#39;, &#39;dnssec=
fb&#39;, &#39;dnsdhcp&#39;, &#39;dnsport&#39;, &#39;default&#39;]:</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            await asyncio=2E=
sleep(1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 await self=2Esend_client_auth(client, kid)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        elif username =3D=3D &quot;notify&quot;:</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            await self=
=2Esend_pending_auth(client, kid,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                                         &quot;NOTIFY::Please=
 wait for 23s to let the server think if it want to admit you&quot;)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            await asyncio=
=2Esleep(23)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     await self=2Esend_client_auth(client, kid)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        else:</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            await self=2Edeny_client(client, kid,</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                       =
            f&quot;The username you used ({username}) is unknown, please pi=
ck one that I know&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    async def=
 send_client_auth(self, client: ServerDemoConnectedClient, kid: int) -&gt; =
None:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        userna=
me =3D client=2Eenv=2Eget(&quot;username&quot;, &quot;(empty username)&quot=
;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        config =3D &quot;&quot;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        if username =3D=
=3D &#39;dnssec&#39;:</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            config +=3D &quot;&quot;&quot;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            push &quot;dns server 7 address 8=2E8=
=2E8=2E8:53&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          push &quot;dns server 7 dnssec yes&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            &quot;&quot;&quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        elif username =3D=3D &#39=
;nodns&#39;:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     pass</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        el=
if username =3D=3D &#39;dnssecfb&#39;:</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            config +=3D &quot;&quot;&quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            push &quot;dns server=
 7 address 8=2E8=2E8=2E8:53&quot;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            push &quot;dns server 7 dnssec yes&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            push &quot;dns s=
erver 10 address 8=2E8=2E8=2E8&quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            push &quot;dns server 10 transport DoT&quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            push &quo=
t;dns server 12 address 8=2E8=2E8=2E8&quot;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            push &quot;dns server 12 transport DoH&=
quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            pu=
sh &quot;dns server 19 address 8=2E8=2E8=2E8:53&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            &quot;&quot;&quot;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        elif username =3D=3D &=
#39;dnsdhcp&#39;:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          config +=3D &quot;&quot;&quot;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            push &quot;dns server 19 address 8=2E8=2E8=
=2E8:53&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      push &quot;dhcp-options dns server 1=2E1=2E1=2E1&quot;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            &quot;&quot;&quot;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        elif username =
=3D=3D &#39;dnsport&#39;:</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            config +=3D &quot;&quot;&quot;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            push &quot;dns server 20 address 8=
=2E8=2E8=2E8:5353&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            &quot;&quot;&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        elif username =3D=3D &#39;default&#39;:</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            config +=3D &quot;&q=
uot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   push &quot;dns server 19 address 8=2E8=2E8=2E8:53&quot;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            push &quot;dhcp-options =
dns server 1=2E1=2E1=2E1&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            push &quot;redirect-gateway def1&quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            &quot;&quot;&quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if not config:</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            await self=2Equeue_command=
(f&quot;client-auth-nt {client=2Ecid} {kid}&quot;)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        else:</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            await self=2Equeue_command(f&quot;clie=
nt-auth {client=2Ecid} {kid}\n{config}\nEND\n&quot;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    async def send_pending_auth(self, client: ServerDemoConn=
ectedClient, kid: int, extra: str,</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                                timeout: int =3D 180) -&gt; =
None:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        auth_p=
ending_totp_cmd =3D f&#39;client-pending-auth {client=2Ecid} {kid} &quot;{o=
penvpn_escape(extra)}&quot; {timeout}&#39;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        await self=2Equeue_command(auth_pending_totp=
_cmd)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    def client_event_CR_RESPONSE(=
self, client: ServerDemoConnectedClient, kid: int, env: Dict, extra: str) -=
&gt; None:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        c=
lient=2Eenv =3D env</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        self=2Eadd_background_task(self=2Eclient_crresponse(client, kid, ex=
tra))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    @staticmethod</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    def get_current_totp_code() -&g=
t; str:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        try:=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            import =
pyotp</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        except=
 ImportError:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      return &quot;pyotp not found&quot;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        totp =3D pyotp=2ETOTP(totp_secret)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        return totp=2Enow()</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    async def client_crresponse(self, client: ServerDemoConn=
ectedClient, kid: int, response: str) -&gt; None:</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        # Try importing the pyotp here to all=
ow the script run without pyotp</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        # installed</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        try:</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            import pyotp</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        except ImportError:</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            await self=2Edeny_client(client, kid, &quot;p=
ytop module not found=2E Cannot do MFA testing&quot;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            return</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        try:</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            response =3D standard_b64decode(response)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            response =3D response=
=2Edecode()=2Estrip()</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        except Exception as e:</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            await self=2Edeny_client(client, kid, f&quot;Decod=
ing totp response failed: {e}&quot;)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            return</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     totp =3D pyotp=2ETOTP(totp_secret)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        logger=2Einfo(f&quot;\nCR: expected totp &#39;{totp=2Enow()}&#39;,=
 response was &#39;{response}&#39;\n&quot;)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        # Check if the code is valid (and also allo=
w code +/-1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        if totp=2Everify(r=
esponse, valid_window=3D1):</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            await self=2Esend_client_auth(client, kid)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        else:</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            await self=2Edeny_client(c=
lient, kid, &quot;TOTP verification failed&quot;)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+async de=
f main(connect_data: ConnectData):</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    transport, protocol, finish_future =3D await start_manag=
ement_protocol(connect_data, ServerDemoProtocol)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    management_version =3D await protocol=2Emanagement_ready()</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    logger=2Einfo(f&qu=
ot;Management interface version: {management_version}&quot;)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    await protocol=2Eenable_log()</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    await protocol=2Eset_bytecount_interval(5)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    await finish_future</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+if __name=
__ =3D=3D &#39;__main__&#39;:</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    run_main(main)</span><br><span>diff --git a/sample/management=
/omi_server_protocol=2Epy b/sample/management/omi_server_protocol=2Epy</spa=
n><br><span>new file mode 100644</span><br><span>index 0000000=2E=2Ece84bbe=
</span><br><span>--- /dev/null</span><br><span>+++ b/sample/management/omi_=
server_protocol=2Epy</span><br><span>@@ -0,0 +1,239 @@</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#!/usr/bin/env python3</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+# Copyright (c) 2026 OpenVPN Inc &lt;=
sales@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+# Copyright (c) 2026 Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+# Permission is hereby granted, free of charge, =
to any person obtaining a copy</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+# of this software and associated documentation files (the &quot=
;Software&quot;), to deal</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+# in the Software without restriction, including without limitation t=
he rights</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# to use, =
copy, modify, merge, publish, distribute, sublicense, and/or sell</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+# copies of the Software, and=
 to permit persons to whom the Software is</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+# furnished to do so, subject to the following condi=
tions:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+# The above copyright notice an=
d this permission notice shall be included in all</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+# copies or substantial portions of the Softw=
are=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+# THE SOFTWARE IS PROVIDED &quo=
t;AS IS&quot;, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+# IMPLIED, INCLUDING BUT NOT LIMITED TO=
 THE WARRANTIES OF MERCHANTABILITY,</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT=2E I=
N NO EVENT SHALL THE</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+# LIABILITY, WHETHER =
IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+# OUT OF OR IN CONNECTION WITH THE S=
OFTWARE OR THE USE OR OTHER DEALINGS IN THE</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+# SOFTWARE=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+i=
mport asyncio</span><br><span style=3D"color: hsl(120, 100%, 40%);">+import=
 base64</span><br><span style=3D"color: hsl(120, 100%, 40%);">+import loggi=
ng</span><br><span style=3D"color: hsl(120, 100%, 40%);">+from asyncio impo=
rt Future</span><br><span style=3D"color: hsl(120, 100%, 40%);">+from datac=
lasses import dataclass, field</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+from typing import List, Tuple, Dict, Optional</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+from omi import OmiProtocol, ConnectionProperties, OmiCo=
mmandResult</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+logger =3D logging=2EgetLog=
ger(__name__)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+logger=
=2EsetLevel(logging=2EINFO)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+@dataclass</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+class ConnectedClient:</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    &quot;&quot;&quot;This represent=
s a connected client instance=2E&quot;&quot;&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    cid: int</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    bytes_sent: int =3D 0</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    bytes_received: int =3D 0</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    _partial_acc_msg: bytes =3D b&q=
uot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    _prot=
ocol_acc_msg: str =3D &quot;&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    _kid_acc_msg: int =3D -1</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    _acc_fragment_length: int =3D 980</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    acc_negotiated_protocols: Lis=
t[str] =3D field(default_factory=3Dlist)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+class OMIServerPr=
otocol(OmiProtocol):</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    &quot;&quot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    This class implement common method for the OMI when OpenVPN is runn=
ing</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as a server=
=2E These are mainly helper function and functionality that</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    is only available/useful for Op=
enVPN running as a server</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    &quot;&quot;&quot;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    # Conn=
ected client class, can be overridden by subclasses to store</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    # more information about the c=
onnected client</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
_connected_client_class =3D ConnectedClient</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    def __init__(self, finish_future: Future, connect_data: Connection=
Properties):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 super()=2E__init__(finish_future, connect_data)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        self=2E_reset_pending_client_event()</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        self=2E_conne=
cted_clients: Dict =3D {}</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    def _rese=
t_pending_client_event(self) -&gt; None:</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        self=2E_pending_client_event: str =3D &quot;&q=
uot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        self=2E=
_pending_client_event_cid: int =3D -1</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        self=2E_pending_client_event_kid: int =3D -1</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        self=2E_pending_=
client_event_extra_args: str =3D None</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        self=2E_client_env: Dict =3D {}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    def recv_notify_CLIENT(self, args: str) -&gt; None:<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        event, args =
=3D args=2Esplit(&quot;,&quot;, 1)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    if event =3D=3D &quot;ENV&quot;:</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            if args =3D=3D &quot;END&quot;:</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                # Client environme=
nt is finished, trigger previous client</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                # event that contained an ENV</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                self=2E_trigg=
er_client_event(self=2E_pending_client_event, self=2E_pending_client_event_=
cid,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
                            self=2E_pending_client_event_kid, self=2E_clien=
t_env,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
                              self=2E_pending_client_event_extra_args)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                self=2E_=
reset_pending_client_event()</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            else:</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                key, value =3D args=2Esplit(&quot;=3D&quot;, 1)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                self=2E_=
client_env[key] =3D value</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        elif =
event in (&quot;ESTABLISHED&quot;, &quot;DISCONNECT&quot;):</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            # This event is followe=
d by a client environment=2E Wait for</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            # the client environment to be completed befo=
re triggering the event</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            cid =3D int(args)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       self=2E_pending_client_event =3D event</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            self=2E_pending_client_event_cid =3D =
int(cid)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 self=2E_pending_client_event_kid =3D None</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            if event =3D=3D &quot;ESTABLISHED&quot;:=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                sel=
f=2E_add_client(cid)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        elif event=
 in (&quot;CONNECT&quot;, &quot;REAUTH&quot;):</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            # This event is similar to other eve=
nt but also carries the key-id</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            cid, kid =3D args=2Esplit(&quot;,&quot;, 1)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            cid, kid =3D int=
(cid), int(kid)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        self=2E_add_client(cid)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     self=2E_pending_client_event =3D event</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            self=2E_pending_client_event_cid =3D in=
t(cid)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            s=
elf=2E_pending_client_event_kid =3D int(kid)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        elif event =3D=3D &quot;CR_RESPONSE&quot;:=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            # This =
event is similar to CONNECT and REAUTH but has an extra</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            # parameter with the crtext=
 response</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  cid, kid, response =3D args=2Esplit(&quot;,&quot;, 2)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            cid, kid =3D int(cid), int(=
kid)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            self=2E_pending_client=
_event =3D event</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         self=2E_pending_client_event_cid =3D int(cid)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            self=2E_pending_client_event=
_kid =3D int(kid)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          self=2E_pending_client_event_extra_args =3D response</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        elif event =3D=3D &quot;=
ACC&quot;:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   cid, kid, acc_args =3D args=2Esplit(&quot;,&quot;, 2)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            self=2E_trigger_client_eve=
nt(event, int(cid), int(kid), None, acc_args)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        elif event =3D=3D &quot;ADDRESS&quot;:</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            # &gt;CLIE=
NT:ADDRESS,{CID},{ADDR},{PRI}</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            cid, extra =3D args=2Esplit(&quot;,&quot;, 1)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            self=2E_trigger=
_client_event(event, int(cid), -1, None, extra)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        else:</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            logger=2Einfo(f&quot;Client event {event}=
 not handled=2E (message: {args!r})&quot;)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    def client_event_ACC(self, client: ConnectedClient, kid: int, env: =
Dict, extra: str) -&gt; None:</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        protocol, fragment, b64msg =3D extra=2Esplit(&quot;,&quot=
;, 2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        if client=2E_partial_acc_=
msg and client=2E_protocol_acc_msg !=3D protocol:</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            logger=2Eerror(f&quot;Recieved AC=
C message with protocol {protocol} before &quot;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                         f&quot;previous ACC m=
essage with protocol {client=2E_protocol_acc_msg} was complete&quot;)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            client=2E_par=
tial_acc_msg =3D b&quot;&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
if client=2E_partial_acc_msg and client=2E_kid_acc_msg !=3D kid:</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            logger=2Eerror(f&q=
uot;Recieved ACC message with different key id {kid} before &quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                         f&q=
uot;previous ACC message with key id {client=2E_kid_acc_msg} &quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                         f&=
quot;was complete=2E This is currently not handled&quot;)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            client=2E_partial_acc_msg=
 =3D b&quot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        try:</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            msg =3D base64=
=2Edecodebytes(b64msg=2Eencode())</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            client=2E_partial_acc_msg +=3D msg</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            client=2E_protocol_acc=
_msg =3D protocol</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          client=2E_kid_acc_msg =3D kid</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            # Message is not yet complete=2E Wait for more fragments=2E</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            if fragmen=
t !=3D &quot;0&quot;:</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                return</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            ha=
ndler_name =3D f&quot;receive_acc_client_{protocol}&quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            if not self=2Edispatch_to=
_handler(handler_name, client, kid, client=2E_partial_acc_msg):</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                logger=2Einfo(f=
&quot;Received unhandled ACC protocol: {protocol}, handler {handler_name} n=
ot found&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            client=2E_p=
artial_acc_msg =3D b&quot;&quot;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            client=2E_protocol_acc_msg =3D protocol</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        except Exception as e:</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            logger=2Eerror(f&quot;Erro=
r parsing ACC message from client: {e}&quot;, exc_info=3DTrue)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        client=2E_partial_acc_msg =3D b&quot;&quot;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    def recv_notify_BYTECOUNT_CLI(self=
, args: str) -&gt; None:</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        cid, bytes_received, bytes_sent =3D args=2Esplit(&quot;,&quot;=
, 2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        client =3D self=2E_connect=
ed_clients=2Eget(int(cid))</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if client:</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            client=2Ebytes_sent =3D int(bytes_sent)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            client=2Ebytes_received =
=3D int(bytes_received)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    def _trigge=
r_client_event(self, event: str, cid: int, kid: int, env: Optional[Dict], e=
xtra):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        clien=
t =3D self=2E_connected_clients=2Eget(cid, None)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        # Remember ACC protocol options if present</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        if event =3D=3D &quot;CONN=
ECT&quot; and &quot;acc_protocols&quot; in env:</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            client=2Eacc_negotiated_protocols =
=3D [p=2Estrip() for p in env[&quot;acc_protocols&quot;]=2Esplit(&quot;:&qu=
ot;)]</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            cl=
ient=2E_acc_fragment_length =3D int(env[&#39;acc_message_len&#39;])</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        handler_name =3D f&quot;client_event_{=
event}&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 if not self=2Edispatch_to_handler(handler_name, client, kid, env, extra):<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            logger=
=2Einfo(f&quot;Client event {event} not handled=2E Method {handler_name} do=
es not exist=2E&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    def _add_cli=
ent(self, cid: int) -&gt; None:</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        if not cid in self=2E_connected_clients:</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            self=2E_connected_clie=
nts[cid] =3D self=2E_connected_client_class(cid=3Dcid)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    def _remove_client(self, cid: int) -&gt; bool:</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        if cid in self=2E_co=
nnected_clients:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         del self=2E_connected_clients[cid]</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            return True</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        else:</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            return False</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    async def get_client_status(self) -&gt; OmiCommandResult:</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmd_result =3D se=
lf=2Equeue_command(&quot;status 3&quot;)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        return await cmd_result</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    async def send_acc_msg(self, client: ConnectedClient, ki=
d: int, protocol: str, msg: bytes) -&gt; None:</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        &quot;&quot;&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        Sends out an ACC to the client=2E=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &quot;&quot=
;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if p=
rotocol not in client=2Eacc_negotiated_protocols:</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            logger=2Eerror(f&quot;Error: tryi=
ng to send ACC message with protocol&quot;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                         f&quot; {protocol} is not i=
n the negotiated list of &quot;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                         f&quot;protocols ({client=2Eacc_negoti=
ated_protocols})&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            return</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        # See in=
it=2Ec for the explanation for the length</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        max_header_size =3D len(&quot;ACC,&quot;) + l=
en(protocol) + 1 + 4 + 1 + 2 + 1</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  # calculate fragment size with base64 encoding</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        fragment_length =3D client=2E_acc_frag=
ment_length * 6 // 8 - max_header_size</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        commands =3D []</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        for part_start in range(0, len(msg), fragment_length):</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            msg_part =3D msg[part_start:part_st=
art + fragment_length]</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            # This creates a multiline base64 message but that is what</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            # we want=
 for the management interface to have a not overlong</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            # lines</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            b64msg =3D base64=2Eencodebyt=
es(msg_part)=2Edecode()</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            fla=
gs =3D &quot;6&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            if part_start + fragment_length &lt; len(msg):</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                flags +=3D &quot;F&=
quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            commands=2Eappend(f&q=
uot;client-acc-msg {client=2Ecid} {kid}\n{protocol}\n{flags}\n{b64msg}\nEND=
&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        cmd_futures =3D []</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        for command in c=
ommands:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 cmd_futures=2Eappend(self=2Equeue_command(command))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        cmd_results: Tuple[OmiCommandResult] =3D await async=
io=2Egather(*cmd_futures)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        for cmd_result in cmd_results:</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            if cmd_result=2Eerror:</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                logger=2Eerror(f&qu=
ot;Error: sending ACC message failed: {cmd_result}&quot;)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    def client_event_DISCONNECT(self, client: ConnectedC=
lient, kid: int, _env: dict, _extra: str):</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        self=2E_remove_client(client=2Ecid)</span><b=
r><span>diff --git a/sample/management/omi_tools=2Epy b/sample/management/o=
mi_tools=2Epy</span><br><span>new file mode 100644</span><br><span>index 00=
00000=2E=2E28cf5ba</span><br><span>--- /dev/null</span><br><span>+++ b/samp=
le/management/omi_tools=2Epy</span><br><span>@@ -0,0 +1,92 @@</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#! /usr/bin/python3</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+# Copyright (c) 2026 OpenVPN Inc =
&lt;sales@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+# Copyright (c) 2026 Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+# Permission is hereby granted, free of char=
ge, to any person obtaining a copy</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+# of this software and associated documentation files (the &=
quot;Software&quot;), to deal</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+# in the Software without restriction, including without limitati=
on the rights</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# to u=
se, copy, modify, merge, publish, distribute, sublicense, and/or sell</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+# copies of the Software,=
 and to permit persons to whom the Software is</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+# furnished to do so, subject to the following c=
onditions:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+# The above copyright notic=
e and this permission notice shall be included in all</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# copies or substantial portions of the S=
oftware=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+# THE SOFTWARE IS PROVIDED =
&quot;AS IS&quot;, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+# IMPLIED, INCLUDING BUT NOT LIMITE=
D TO THE WARRANTIES OF MERCHANTABILITY,</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT=
=2E IN NO EVENT SHALL THE</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OT=
HER</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# LIABILITY, WHE=
THER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+# OUT OF OR IN CONNECTION WITH =
THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+# SOFTWARE=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+import asyncio</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+import os</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+import re</span><br><span style=3D"color: hsl(120, 100%, 40%);">+fr=
om dataclasses import dataclass</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+from om=
i import OmiProtocol, ConnectionProperties</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+@dataclass</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+class ConnectData(Connec=
tionProperties):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 socket: str</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+openvpn_escape_re =3D re=2Ecompile(r&#39;([&q=
uot;\\])&#39;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+filt_=
ctrl_re =3D re=2Ecompile(r&quot;[\x00-\x1f\x7f]+&quot;)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+de=
f openvpn_escape(text:str) -&gt; str :</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    &quot;&quot;&quot;Escapes a string to be safely used=
 for OpenVPN inside</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    a quoted string</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    Something like =
&#39;client-deny 2 3 &quot;{openvpn_escape(reason)}&quot; &quot;{openvpn_es=
cape(client_reason)}&quot;&#39;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    &quot;&quot;&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    text =3D re=2Esub(filt_ctrl_re, &#39; &#39;, text)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    text =3D re=2Esub(ope=
nvpn_escape_re, r&#39;\\\1&#39;, text)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    return text=2Erstrip()</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+def get_unix=
_script_environment() -&gt; ConnectData | None:</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    password =3D os=2Eenviron=2Eget(&quot;MANAG=
EMENT_PASSWORD&quot;, None)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    socket =3D os=2Eenviron=2Eget(&quot;MANAGEMENT_SOCKET&quot;, No=
ne)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    if password and socket:</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        return ConnectData(=
password=3Dpassword, socket=3Dsocket)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    else:</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        return None</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+async def start_management_pro=
tocol(connect_data: ConnectData, protocol: OmiProtocol):</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    # Get a reference to the event loo=
p as we plan to use</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    # low-level APIs=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    loop =3D asyncio=2Eget_running_loop()</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    finish_future =3D loop=2Ecreate_future()</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    print(f&quot;Connecting to management socket {connect_da=
ta=2Esocket}=2E=2E=2E&quot;)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    transport, protocol =3D await loop=2Ecreate_unix_connection(la=
mbda: protocol(finish_future, connect_data),</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                                                  =
          connect_data=2Esocket)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    re=
turn transport, protocol, finish_future</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+def run_main(main_=
func, connect_parameters: ConnectData =3D None):</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    &quot;&quot;&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    Example function to run a main functi=
on to be either using the</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    environment variable for the unix-script or to use=2E If the unix=
-script</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    environm=
ent are detected, the function will run the main_func</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    with the ConnectData from the environ=
ment=2E If the environment variables</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    are not available, it will fall back to the connect_pa=
rameters</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if pres=
ent=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    :param co=
nnect_parameters:  fallback connect parameters if unix-script is not availa=
ble</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    :param main_=
func:           The function to call=2E</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    :return:</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    &quot;&quot;&quot;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    unix_script_parameters =3D get_unix_script_environment(=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if unix_script=
_parameters:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 asyncio=2Erun(main_func(unix_script_parameters))</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    elif connect_parameters:</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        asyncio=2Erun(main_func(conn=
ect_parameters))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 else:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        print=
(f&quot;Must be called via unix-script&quot;)</span><br></pre><p>To view, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1859?usp=3Demail=
">change 1859</a>=2E To unsubscribe, or for help writing mail filters, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings<=
/a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div=
 itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction">=
<link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1=
859?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></=
div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<=
div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"di=
splay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerr=
it-Change-Id: Ib09bafabf612e9501ea757647c86a450c73228a5 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 1859 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 12 </div>
<div style=3D"display:none"> Gerrit-Owner=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: Mateusz Mazurek </div>
<div style=3D"display:none"> G=
errit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Attention: Mateusz Mazurek </div>

=
</body></html>
--CzcFG7goesk=--


--===============6815841703097971782==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6815841703097971782==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6815841703097971782==--

