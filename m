Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF11C606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bl48+Ehn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jBu/zck+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RkQQousk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RiSI3CX8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yal48kmOoqqOmv8IRFPUDbWofVZC3eqDIDgn4vVYc4k=; b=bl48+Ehn3m1SAo3BjkTluiEk87
	dsMP0MO/ViPGbg0il59cIoEjT4iMMw88Px1pTLb4a854/YZfmUQGMC7CBjR/ZHSESMdl1MVR9p77U
	6Hz2llPuabfCOJ5EYwxa/iMYsQzw5aHtyj1EffexFTHr/SiY0oj7p9pNeNDKLeB1C94A=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7Fv-0000000007n-1y6V;
	Thu, 03 Dec 2026 13:53:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ7Fu-0000000007e-0lAs
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:53:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yW/hW6Kl/yLrRpG7s04Gw1bupQ1qTmk/zuO667Q1fE8=; b=jBu/zck+u113EyL6u2QOAg33GX
 ey6xnIUcFgn2fk1jwEbLqRQofdS0T+vG5wzLlxedP51tqOHSfUmF3aRAEVU0iK+OSi4xYcg/UPMWd
 29+t3na0KVYV+Tt/eS5eT3hS+LeswjN37ESgZqOJ9TKWVS+DKcFlr4f1RoJlGpaFuEFI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yW/hW6Kl/yLrRpG7s04Gw1bupQ1qTmk/zuO667Q1fE8=; b=RkQQouskKas28E4sLN889ARGuR
 H7SSCmhxUWNIiOg3iTj12RGb9HZCoWCD/znZ/qcSrX5nAvUfi9AGndo+hfpkkjFcHo+aDKJK8yw1w
 vqH5XeSQBmRCxDgP2FUR/rY+uKEzkbMJFtdoUjFeI2cXMkH5Z4cdYwTyjWetv2j3lfkU=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ7Fq-000000002ht-10J4 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:53:50 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso134477645e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 05:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796306020; x=1796910820; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yW/hW6Kl/yLrRpG7s04Gw1bupQ1qTmk/zuO667Q1fE8=;
 b=RiSI3CX8xfVpd2KC7B/g+v4K/ZADfhMEVSyGt58Rpt/h7yfBHR7EGy+YYjXE5Bh0IL
 ia913Xc43Wz9d1XEDO0CSBWhpWZ5qHtTx3wOadhozc4W273YJE4kGVgP3iO1soxZRORE
 jppbmjk0Q8f2uAFILapakCZW43IKTsm0K8Nwwk+tbFHcMUQQ9FdfvMjUI/MbhZpChQOf
 JR/MsbVgP0BtQJ00avsfr161Npb3IZzHULj2Txzn/4nXqY6Vx/ZqrdmJWbSw8+HH0s/7
 gYxbszmY2slWLWCufElXH8qqQerLl9AZydA+QI14EktKHBWG6gzv0i9gGX+Tnixk2zC9
 3e0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796306020; x=1796910820;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yW/hW6Kl/yLrRpG7s04Gw1bupQ1qTmk/zuO667Q1fE8=;
 b=Niufreb5b5X5ieC43O9mKC+4KiMorgouGNIS2e1hZ2/bgpw3swRxEetthUdFIOgqDs
 RbA/JAJ9l62OB5G94zMQDm0ZBZxt8ocZ8EkEh/gaXX5+ZfuqB/obvQvXlyN4szEUv+Ik
 zOKKlFOE3Z94IhQv5f09mU+ZSGn5meglWwmdbZPaHbObAC4urUAWeJcaNAwFnziuBaqS
 yMlFgGTyhFkzrQttt5R8GVo4/6tDxczOrGpC1ztxDPFPpAILEJnNPQhmAp3LEtls5PuI
 PsYj9NNcR0/89cAzrhmtmDGAnyFva4ihupV56zrZw1cwLjuKkTsz+X3AxvEq1rP9Yy3a
 OzrQ==
X-Gm-Message-State: APuU4Z9CfHxGs234eLHCTOOcWnenyo5RuNQMtbX6ok+pexvN/v6Eesw3
 7ajO9NZhYpkkzpusMaJWuQ0jLC6VI7kp8LbScGIdXK0qydlMMpt8PqdO3XFjdolhaH9otUPCRxT
 fIllpqFmjerB0Sr7/kM6llSVLKkSTf3Rci7myUyozr0T+2T3GGRJ+aBejiBpwMMTEc/lvOgV5rM
 DlGvvrwA==
X-Gm-Gg: AZFdTZelOd3VC/BUoitMsCprRF/lrV8vesZACgRwXvpi4Gb6qwRzTiAGBmM4tmbqUtA
 6JOQIjDaK1fR01Zisb88mXJHiJP617/l0y3Z2nkOjo1KdyxAc/6be4dCeLb0eM51kd8SGiJoUMR
 AF58k5wAB5gGtl9rDDb734T8rEdjt9cEHjzJkckdRzw/Wy06O0ws1siQQhv8EpGg1HDDwqoj4pa
 YiXkrPVgBq88WicB6DLl2iq7A+UPzKf+ySNzlolyTVlTkq9gv5fBmzKN7Th2ddPbN6nFfj/yKba
 d041vMcrUlWK4cxuQ1GzGhPj+55DzYJC8lVVeK3IwO1/Mub5RtGpgB65txm5IOtxQpfBxUQuEMl
 FFGErLj/HU9uL272umguibV0BsW1poBDdwHFP5/UWLc33rHMAumr4jVZuVzARhvqCXDL6V9ozuI
 LEV+p0D1U87cA0rdghmm1AhQP3bwKzAWMe3HQcq1OBY56LESbVdJc/n+Q4fiSMUC/jpOuuBHjoM
 rDSa21qiCIXbxC6ifcLyVh4Wvr6HdG3xUsOyYrI3LGAMI3ryovFc82vFkeb0X0Q6ftikD0X1lWF
 /VMwLeku1FuUx8UqUGz8hxyKD0E9HIXSnD/H++yC+Qzne+UuF7JnvDxPRMc0iduoMzgv2w5bsZO
 UW3AQ5tsz/xMpvx9h1ed3PFDRUEKxTJmFwwuuEusU4eiJT75ABKS28R6FFm+Pm8cPKg3gVaR9xm
 0yeBtm/FkYgxTxUw==
X-Received: by 2002:a05:600c:8b5c:b0:4bb:741d:ea0 with SMTP id
 5b1f17b1804b1-4bb8880f621mr947417835e9.17.1796306019321; 
 Thu, 03 Dec 2026 05:53:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe21895edsm63217725e9.15.2026.12.03.05.53.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 05:53:39 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 13:53:33 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 10
X-Gerrit-Change-Id: Ie20289737d502a25eedc60677d3c350ddc3b3c22
X-Gerrit-Change-Number: 1860
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1860?usp=email>
X-Gerrit-Commit: 4c4cef4bf60266eed7395f693bea715892e1e0bc
In-Reply-To: <gerrit.1787345416000.Ie20289737d502a25eedc60677d3c350ddc3b3c22@gerrit.openvpn.net>
References: <gerrit.1787345416000.Ie20289737d502a25eedc60677d3c350ddc3b3c22@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzg3MzQ1NDE2MDAwLkllMjAyODk3MzdkNTAyYTI1ZWVkYzYwNjc3ZDNjMzUwZGRjM2IzYzIyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <be016fa27091f5d535f494ebf4c98b2437083f20-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZ7Fq-000000002ht-10J4
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Add python scripts
 that demonstrate using the dpc1 ACC protocol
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
Content-Type: multipart/mixed; boundary="===============0214303615211394362=="
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,
	T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0214303615211394362==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Cb2Zv33qaqs="; charset=UTF-8

--Cb2Zv33qaqs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Mateusz Mazurek, Ralf Lici=2E

Arne S=
chwabe has uploaded a new patch set (#10)=2E ( https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1860?usp=3Demail )


Change subject: Add python scripts that=
 demonstrate using the dpc1 ACC protocol
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

Add python scripts that demonstrate using the =
dpc1 ACC protocol

The dpc1 protocol is used by the OpenVPN Connect clients=
 and
OpenVPN Connexa=2E

Change-Id: Ie20289737d502a25eedc60677d3c350ddc3b3c=
22
Signed-off-by: Arne Schwabe <arne@rfc2549=2Eorg>
---
A sample/management=
/acc_dpc1_client_demo=2Epy
A sample/management/acc_dpc1_server_demo=2Epy
2 =
files changed, 288 insertions(+), 0 deletions(-)


  git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/60/1860/10

diff --git a/sample=
/management/acc_dpc1_client_demo=2Epy b/sample/management/acc_dpc1_client_d=
emo=2Epy
new file mode 100755
index 0000000=2E=2E11cd579
--- /dev/null
+++ =
b/sample/management/acc_dpc1_client_demo=2Epy
@@ -0,0 +1,118 @@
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
l (dpc1)=2E To use this use on the client use
+
+# --management-client-auth=

+# --app-custom-control dpc1
+# --management /path/to/acc_dpc1_client_demo=
=2Epy unix-script
+
+import base64
+import json
+import logging
+import pla=
tform
+import time
+from asyncio import CancelledError, Future
+
+logging=
=2EbasicConfig()
+
+from omi_tools import run_main, start_management_protoc=
ol, ConnectData
+from omi_client_protocol import OMIClientProtocol
+
+logge=
r =3D logging=2EgetLogger(__name__)
+
+class OmiDpc1ClientProtocol(OMIClien=
tProtocol):
+    def __init__(self, finish_future: Future, connect_data: Co=
nnectData):
+        super()=2E__init__(finish_future, connect_data)
+
+   =
 async def receive_acc_dpc1(self, acc_message: bytes):
+        msg =3D jso=
n=2Eloads(acc_message)
+
+        logger=2Eerror(f"Received dpc1 message: {=
acc_message}")
+
+        dpc_request =3D msg["dpc_request"]
+        ver =
=3D dpc_request["ver"]
+        if ver !=3D "1=2E0":
+            logger=2E=
warning(f"Received unknown ACC protocol version: {ver}")
+            retur=
n
+
+        client_info =3D dpc_request=2Eget("client_info", False)
+     =
   antivirus =3D "antivirus" in dpc_request
+        disk_encryption =3D "d=
isk_encryption" in dpc_request
+
+        logger=2Einfo(
+            f"Rec=
eived DPC1 request: antivirus=3D{antivirus}, disk_encryption=3D{disk_encryp=
tion}, client_info=3D{client_info}")
+
+        if client_info:
+          =
  await self=2E_send_dpc1_client_info(dpc_request)
+
+    async def _send_d=
pc1_client_info(self, dpc_request:dict):
+        system =3D platform=2Esys=
tem()
+        if system =3D=3D "Darwin":
+            system =3D "MacOS"
+=

+        response =3D {
+            "dpc_response": {
+                "v=
er": "1=2E0",
+                "client_info": {
+                    "os": =
{
+                        "type": system,
+                        "versio=
n": platform=2Erelease(),
+                        "extra":
+              =
              {
+                                "arch": platform=2Emachine=
(),
+                            }
+                    }
+                =
}
+            }
+        }
+
+        # Only send correlation_id and times=
tamp if the sender has had them
+        if "correlation_id" in dpc_request=
:
+            response["correlation_id"] =3D dpc_request["correlation_id"]=

+
+        if "timestamp" in dpc_request:
+            response["timestamp=
"] =3D int(time=2Etime() * 1000)
+
+        acc_msg =3D json=2Edumps(respon=
se)=2Eencode()
+        await self=2Esend_acc_msg("dpc1", acc_msg)
+
+
+asy=
nc def main(connect_data: ConnectData):
+    transport, protocol, finish_fu=
ture =3D await start_management_protocol(connect_data, OmiDpc1ClientProtoco=
l)
+
+    management_version =3D await protocol=2Emanagement_ready()
+    l=
ogger=2Edebug(f"Management interface version: {management_version}")
+
+   =
 await protocol=2Eset_bytecount_interval(5)
+
+    try:
+        await fini=
sh_future
+    except CancelledError:
+        # Ignore errors like ones ca=
used by Control+C in the demo script
+        pass
+
+
+if __name__ =3D=3D =
'__main__':
+    run_main(main)
diff --git a/sample/management/acc_dpc1_ser=
ver_demo=2Epy b/sample/management/acc_dpc1_server_demo=2Epy
new file mode 1=
00755
index 0000000=2E=2E2061e9b
--- /dev/null
+++ b/sample/management/acc_=
dpc1_server_demo=2Epy
@@ -0,0 +1,170 @@
+#!/usr/bin/env python3
+# Copyrigh=
t (c) 2026 OpenVPN Inc <sales@openvpn=2Enet>
+# Copyright (c) 2026 Arne Sch=
wabe <arne@rfc2549=2Eorg>
+#
+# Permission is hereby granted, free of charg=
e, to any person obtaining a copy
+# of this software and associated docume=
ntation files (the "Software"), to deal
+# in the Software without restrict=
ion, including without limitation the rights
+# to use, copy, modify, merge=
, publish, distribute, sublicense, and/or sell
+# copies of the Software, a=
nd to permit persons to whom the Software is
+# furnished to do so, subject=
 to the following conditions:
+#
+# The above copyright notice and this per=
mission notice shall be included in all
+# copies or substantial portions o=
f the Software=2E
+#
+# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY =
OF ANY KIND, EXPRESS OR
+# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRAN=
TIES OF MERCHANTABILITY,
+# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRING=
EMENT=2E IN NO EVENT SHALL THE
+# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FO=
R ANY CLAIM, DAMAGES OR OTHER
+# LIABILITY, WHETHER IN AN ACTION OF CONTRAC=
T, TORT OR OTHERWISE, ARISING FROM,
+# OUT OF OR IN CONNECTION WITH THE SOF=
TWARE OR THE USE OR OTHER DEALINGS IN THE
+# SOFTWARE=2E
+
+# This implemen=
ts a small demonstration of using the
+# OpenVPN Access Server Management I=
nterface (OMI) and an app Custom Control
+# protocol (dpc1)=2E To use this =
use on the server
+
+# --management-client-auth
+# --app-custom-control dpc=
1
+# --management /path/to/acc_dpc1_server_demo=2Epy unix-script
+
+# Note =
this is just a demonstration and not a production-ready solution=2E
+# When=
 modifying this code, keep the security in mind=2E It is easy to
+# introdu=
ce a security problem when writing scripts handling authentication
+
+impor=
t asyncio
+import json
+import logging
+from asyncio import Future
+from da=
taclasses import field, dataclass
+from typing import Dict
+
+logging=2Ebas=
icConfig()
+
+from omi_server_protocol import OMIServerProtocol, ConnectedC=
lient
+from omi_tools import start_management_protocol, ConnectData, run_ma=
in
+
+logger =3D logging=2EgetLogger(__name__)
+
+
+@dataclass
+class DpcCo=
nnectedClient(ConnectedClient):
+    # Remember the key-id is still pending=
 authentication
+    pending_dpc_kid: int =3D -1
+    env: Dict[str, str] =
=3D field(default_factory=3Ddict)
+
+
+class OmiDPCServerProtocol(OMIServer=
Protocol):
+    def __init__(self, finish_future: Future, connect_data: Con=
nectData):
+        super()=2E__init__(finish_future, connect_data)
+      =
  self=2E_connected_client_class =3D DpcConnectedClient
+
+    def receive_=
acc_client_dpc1(self, client: DpcConnectedClient, kid: int, acc_message: by=
tes):
+        logger=2Einfo(f"Received DPC1 message: {acc_message!r}")
+  =
      msg =3D json=2Eloads(acc_message)
+
+        dpc_response =3D msg["dp=
c_response"]
+        ver =3D dpc_response["ver"]
+        if ver !=3D "1=
=2E0":
+            logger=2Eerror(f"Received unknown ACC protocol version:=
 {ver}")
+            return
+
+        client_info =3D dpc_response=2Eget(=
"client_info", {})
+        antivirus =3D "antivirus" in dpc_response
+    =
    disk_encryption =3D "disk_encryption" in dpc_response
+
+        logger=
=2Einfo(
+            f"Received DPC1 response: antivirus=3D{antivirus}, di=
sk_encryption=3D{disk_encryption}, client_info=3D{client_info}")
+
+       =
 # Normally here would be a check that the response matches the policy
+   =
     # this demo script just allows everyone with a response that has a
+  =
      # client_info to pass
+        if kid =3D=3D client=2Epending_dpc_kid=
 and client_info:
+            client=2Epending_dpc_kid =3D -1
+           =
 self=2Eadd_background_task(self=2Eauthenticate_client(client, kid))
+     =
   else:
+            client=2Epending_dpc_kid =3D -1
+            self=2Ea=
dd_background_task(self=2Esend_client_deny_rejected(client, kid))
+
+
+    =
async def authenticate_client(self, client: DpcConnectedClient, kid:int):
+=
        # Simulate that we think a bit about the response
+        await as=
yncio=2Esleep(3)
+        await self=2Equeue_command(f"client-auth-nt {clie=
nt=2Ecid} {kid}")
+
+    async def dpc_request_timeout(self, client: DpcCon=
nectedClient, kid: int, timeout: int):
+        await asyncio=2Esleep(timeo=
ut)
+        if client=2Epending_dpc_kid !=3D kid:
+            return
+
+ =
       client_deny =3D f'client-deny {client=2Ecid} {kid} "dpc1 timeout" "T=
imeout on device posture"'
+        await self=2Equeue_command(client_deny)=

+
+    def client_event_ESTABLISHED(self, client: DpcConnectedClient, kid:=
 int, env: dict, extra: str):
+        print(f"CLient connected: {client}")=

+
+    async def send_client_deny_no_dpc1(self, client: DpcConnectedClient=
, kid: int):
+        client_reason =3D "ACC[protocol dpc1]: To connect to =
this server you " \
+                        "need to upgrade to a client t=
hat supports the " \
+                        "OpenVPN Inc device posture p=
rotocol and has it " \
+                        "enabled, e=2Eg=2E OpenVPN =
for Android, openvpn3-linux, " \
+                        "or OpenVPN Conne=
ct"
+        client_deny =3D f'client-deny {client=2Ecid} {kid} "no dpc1 su=
pport" "{client_reason}"'
+        await self=2Equeue_command(client_deny)
=
+
+    async def send_client_deny_rejected(self, client: DpcConnectedClient=
, kid: int):
+        reason =3D "DPC1 protocol invalid or incomplete=2E"
+=
        client_deny =3D f'client-deny {client=2Ecid} {kid} "{reason}" "{rea=
son}"'
+
+    def client_event_CONNECT(self, client: DpcConnectedClient, ki=
d: int, env: dict, extra: str):
+        print(f"Authenticating client {cli=
ent}, {kid}, protos: {client=2Eacc_negotiated_protocols}")
+        client=
=2Eenv =3D env
+        self=2Eadd_background_task(self=2Echeck_client_post=
ure(client, kid))
+
+    def client_event_REAUTH(self, client: DpcConnected=
Client, kid: int, env: dict, extra: str):
+        print(f"Re-authenticatin=
g client {client}, {kid}, protos: {client=2Eacc_negotiated_protocols}")
+  =
      client=2Eenv =3D env
+        # Check client posture again on renegot=
iation
+        self=2Eadd_background_task(self=2Echeck_client_posture(clie=
nt, kid))
+
+    async def check_client_posture(self, client: DpcConnectedC=
lient, kid: int):
+        await self=2Equeue_command(
+            f"clien=
t-pending-auth {client=2Ecid} {kid} \"NOTIFY::Checking your device posture,=
 please wait\" 180")
+
+        await self=2Equeue_command(f"client-pending=
-auth {client=2Ecid} {kid} ACC 180")
+        # In this example we wait for=
 20 seconds to simulate a posture check on the server
+        await asynci=
o=2Esleep(20)
+
+        if "dpc1" not in client=2Eacc_negotiated_protocols=
:
+            await self=2Esend_client_deny_no_dpc1(client, kid)
+        =
    return
+
+        # The format of correlation_id is opaque to the clien=
t, so we can get away with
+        # sending a fixed string=2E The timesta=
mp format is also not clear at the moment, so
+        # send a dummy one u=
ntil we have a decision for a proper format=2E
+        dpc_cmd =3D {"dpc_r=
equest": {"ver": "1=2E0", "correlation_id": "n/a", "timestamp": "yesterday"=
, "client_info": True,
+                                   "disk_encryption=
": {"full": True}, "antivirus": {}}}
+
+        dpc_cmd_str =3D json=2Edump=
s(dpc_cmd)
+        acc_protocol =3D "dpc1"
+
+        client=2Epending_dpc=
_kid =3D kid
+        await self=2Esend_acc_msg(client, kid, acc_protocol, =
dpc_cmd_str=2Eencode())
+        self=2Eadd_background_task(self=2Edpc_requ=
est_timeout(client, kid, 60))
+
+
+async def main(connect_data: ConnectData=
):
+    transport, protocol, finish_future =3D await start_management_proto=
col(connect_data, OmiDPCServerProtocol)
+
+    management_version =3D await=
 protocol=2Emanagement_ready()
+    logger=2Edebug(f"Management interface v=
ersion: {management_version}")
+
+    await protocol=2Eenable_log()
+
+    =
await protocol=2Eset_bytecount_interval(5)
+
+    await finish_future
+
+
+=
if __name__ =3D=3D '__main__':
+    run_main(main)

-- 
To view, visit http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860?usp=3Demail
To unsubscribe, or =
for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerr=
it-Branch: master
Gerrit-Change-Id: Ie20289737d502a25eedc60677d3c350ddc3b3c=
22
Gerrit-Change-Number: 1860
Gerrit-PatchSet: 10
Gerrit-Owner: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: Mateusz Mazurek
Gerrit-CC: Ralf L=
ici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>
Gerrit-Attention: Mateusz Mazurek
Gerrit-Attention: Ralf=
 Lici <ralf@mandelbit=2Ecom>

--Cb2Zv33qaqs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Mateusz Mazurek, Ralf Lici=2E </p>
<p>Arne Schwabe <s=
trong>uploaded patch set #10</strong> to this change=2E</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">Add python scripts that demonstrate using the dpc1 ACC pro=
tocol<br><br>The dpc1 protocol is used by the OpenVPN Connect clients and<b=
r>OpenVPN Connexa=2E<br><br>Change-Id: Ie20289737d502a25eedc60677d3c350ddc3=
b3c22<br>Signed-off-by: Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;<br>---<br>A=
 sample/management/acc_dpc1_client_demo=2Epy<br>A sample/management/acc_dpc=
1_server_demo=2Epy<br>2 files changed, 288 insertions(+), 0 deletions(-)<br=
><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/60/1860/10</pre><pre style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;"><span>diff --git a/sample/management/acc_dpc1_c=
lient_demo=2Epy b/sample/management/acc_dpc1_client_demo=2Epy</span><br><sp=
an>new file mode 100755</span><br><span>index 0000000=2E=2E11cd579</span><b=
r><span>--- /dev/null</span><br><span>+++ b/sample/management/acc_dpc1_clie=
nt_demo=2Epy</span><br><span>@@ -0,0 +1,118 @@</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#!/usr/bin/env python3</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+# Copyright (c) 2026 OpenVPN Inc &lt;sales@op=
envpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# Co=
pyright (c) 2026 Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+# Permission is hereby granted, free of charge, to any p=
erson obtaining a copy</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+# of this software and associated documentation files (the &quot;Softwar=
e&quot;), to deal</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# =
in the Software without restriction, including without limitation the right=
s</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# to use, copy, mo=
dify, merge, publish, distribute, sublicense, and/or sell</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+# copies of the Software, and to perm=
it persons to whom the Software is</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+# furnished to do so, subject to the following conditions:</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+# The above copyright notice and this p=
ermission notice shall be included in all</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+# copies or substantial portions of the Software=2E</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+# THE SOFTWARE IS PROVIDED &quot;AS IS&=
quot;, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WAR=
RANTIES OF MERCHANTABILITY,</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT=2E IN NO EVE=
NT SHALL THE</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# AUTHO=
RS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+# LIABILITY, WHETHER IN AN AC=
TION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+# OUT OF OR IN CONNECTION WITH THE SOFTWARE =
OR THE USE OR OTHER DEALINGS IN THE</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# SOFTWARE=2E</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# This im=
plements a small demonstration of using the</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+# OpenVPN Access Server Management Interface (OMI) =
and an app Custom Control</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+# protocol (dpc1)=2E To use this use on the client use</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+# --management-client-auth</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+# --app-custom-control dpc1</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+# --management /path/to/acc_dpc1_clien=
t_demo=2Epy unix-script</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+import base64</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+import json</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+import logging</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+import platform</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+import time</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+from asyncio import CancelledError, Future</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+logging=2EbasicConfig()</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+from omi_tools import run_main, start_management_protoco=
l, ConnectData</span><br><span style=3D"color: hsl(120, 100%, 40%);">+from =
omi_client_protocol import OMIClientProtocol</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+logger =3D logging=2EgetLogger(__name__)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+class OmiDpc1ClientProtocol(OMIClientProtocol):</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    def __init__(self, finish_future: F=
uture, connect_data: ConnectData):</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        super()=2E__init__(finish_future, connect_data)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    async def receive_acc_dpc1(self, acc_=
message: bytes):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     msg =3D json=2Eloads(acc_message)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        logger=2Eerror(f&quot;Received dpc1 message: {acc_message}&quot;)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        dpc_request =3D msg[&quot;dpc_re=
quest&quot;]</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 ver =3D dpc_request[&quot;ver&quot;]</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        if ver !=3D &quot;1=2E0&quot;:</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            logger=2Ewarning(f&quot;Re=
ceived unknown ACC protocol version: {ver}&quot;)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            return</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        client_info =3D dpc_request=2Eget(&quot;client_info&quot;=
, False)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ant=
ivirus =3D &quot;antivirus&quot; in dpc_request</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        disk_encryption =3D &quot;disk_encrypti=
on&quot; in dpc_request</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        logger=
=2Einfo(</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 f&quot;Received DPC1 request: antivirus=3D{antivirus}, disk_encryption=3D{=
disk_encryption}, client_info=3D{client_info}&quot;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        if client_info:</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            await self=2E_send_dpc1_client_info(dpc_requ=
est)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    async def _send_dpc1_client_in=
fo(self, dpc_request:dict):</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        system =3D platform=2Esystem()</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        if system =3D=3D &quot;Darwin&quot;:</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            system =3D =
&quot;MacOS&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        response =3D =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            &quot;=
dpc_response&quot;: {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                &quot;ver&quot;: &quot;1=2E0&quot;,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                &quot;client_info&quot;: =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                  =
  &quot;os&quot;: {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                        &quot;type&quot;: system,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                        &quot;version&quot;: =
platform=2Erelease(),</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                        &quot;extra&quot;:</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                            {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                                &quot;ar=
ch&quot;: platform=2Emachine(),</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                            }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                    }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        # Onl=
y send correlation_id and timestamp if the sender has had them</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        if &quot;correlation_id&=
quot; in dpc_request:</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            response[&quot;correlation_id&quot;] =3D dpc_request[&quot;co=
rrelation_id&quot;]</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if &quot;ti=
mestamp&quot; in dpc_request:</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            response[&quot;timestamp&quot;] =3D int(time=2Etime()=
 * 1000)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        acc_msg =3D json=2Edum=
ps(response)=2Eencode()</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        await self=2Esend_acc_msg(&quot;dpc1&quot;, acc_msg)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+async def main(connect_data: ConnectData):</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    transport, protocol, finish_future =3D aw=
ait start_management_protocol(connect_data, OmiDpc1ClientProtocol)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    management_version =3D await protocol=2Eman=
agement_ready()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
logger=2Edebug(f&quot;Management interface version: {management_version}&qu=
ot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    await protocol=2Eset_bytecount=
_interval(5)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    try:</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        await finish_future</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    except CancelledError:</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        # Ignore error=
s like ones caused by Control+C in the demo script</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        pass</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+if __name__ =
=3D=3D &#39;__main__&#39;:</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    run_main(main)</span><br><span>diff --git a/sample/management/ac=
c_dpc1_server_demo=2Epy b/sample/management/acc_dpc1_server_demo=2Epy</span=
><br><span>new file mode 100755</span><br><span>index 0000000=2E=2E2061e9b<=
/span><br><span>--- /dev/null</span><br><span>+++ b/sample/management/acc_d=
pc1_server_demo=2Epy</span><br><span>@@ -0,0 +1,170 @@</span><br><span styl=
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
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
 This implements a small demonstration of using the</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# OpenVPN Access Server Management Interf=
ace (OMI) and an app Custom Control</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# protocol (dpc1)=2E To use this use on the server</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+# --management-client-auth</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+# --app-custom-control dpc1</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+# --management /path/to/acc_dpc1=
_server_demo=2Epy unix-script</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# Note th=
is is just a demonstration and not a production-ready solution=2E</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+# When modifying this code, k=
eep the security in mind=2E It is easy to</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+# introduce a security problem when writing scripts h=
andling authentication</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+import asyncio</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+import json</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+import logging</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+from asyncio import Future</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+from dataclasses import fie=
ld, dataclass</span><br><span style=3D"color: hsl(120, 100%, 40%);">+from t=
yping import Dict</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+logging=2EbasicConfig=
()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+from omi_server_protocol import OMIS=
erverProtocol, ConnectedClient</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+from omi_tools import start_management_protocol, ConnectData, ru=
n_main</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+logger =3D logging=2EgetLogger(_=
_name__)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+@dataclass</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+class DpcConnectedClient(ConnectedClient):</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    # Remember the key-id is still =
pending authentication</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    pending_dpc_kid: int =3D -1</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    env: Dict[str, str] =3D field(default_factory=3Ddict)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+class OmiDPCServerProtocol(OMIServerProtocol):</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    def __init__(self, finish_fut=
ure: Future, connect_data: ConnectData):</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        super()=2E__init__(finish_future, connect_data=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        self=2E_co=
nnected_client_class =3D DpcConnectedClient</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    def receive_acc_client_dpc1(self, client: DpcConnectedClient, kid:=
 int, acc_message: bytes):</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        logger=2Einfo(f&quot;Received DPC1 message: {acc_message!r}&=
quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg =
=3D json=2Eloads(acc_message)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        d=
pc_response =3D msg[&quot;dpc_response&quot;]</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        ver =3D dpc_response[&quot;ver&quot;]</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        if ver !=3D &qu=
ot;1=2E0&quot;:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        logger=2Eerror(f&quot;Received unknown ACC protocol version: {ver}&=
quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            r=
eturn</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        client_info =3D dpc_respo=
nse=2Eget(&quot;client_info&quot;, {})</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        antivirus =3D &quot;antivirus&quot; in dpc_respo=
nse</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        disk_enc=
ryption =3D &quot;disk_encryption&quot; in dpc_response</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        logger=2Einfo(</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            f&quot;Received DPC1 response: antivirus=3D=
{antivirus}, disk_encryption=3D{disk_encryption}, client_info=3D{client_inf=
o}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        # Normally here would=
 be a check that the response matches the policy</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        # this demo script just allows everyon=
e with a response that has a</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        # client_info to pass</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        if kid =3D=3D client=2Epending_dpc_kid and clien=
t_info:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
client=2Epending_dpc_kid =3D -1</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            self=2Eadd_background_task(self=2Eauthenticate_clie=
nt(client, kid))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     else:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   client=2Epending_dpc_kid =3D -1</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            self=2Eadd_background_task(self=2Esend_client_de=
ny_rejected(client, kid))</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    async def authenticate_clien=
t(self, client: DpcConnectedClient, kid:int):</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        # Simulate that we think a bit about the =
response</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        awa=
it asyncio=2Esleep(3)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        await self=2Equeue_command(f&quot;client-auth-nt {client=2Ecid} {=
kid}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    async def dpc_request_t=
imeout(self, client: DpcConnectedClient, kid: int, timeout: int):</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        await asyncio=2Esleep=
(timeout)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if=
 client=2Epending_dpc_kid !=3D kid:</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            return</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    client_deny =3D f&#39;client-deny {client=2Ecid} {kid} &quot;dpc1 timeo=
ut&quot; &quot;Timeout on device posture&quot;&#39;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        await self=2Equeue_command(client=
_deny)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    def client_event_ESTABLISHED=
(self, client: DpcConnectedClient, kid: int, env: dict, extra: str):</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        print(f&quot;CLien=
t connected: {client}&quot;)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    async =
def send_client_deny_no_dpc1(self, client: DpcConnectedClient, kid: int):</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        client_reason=
 =3D &quot;ACC[protocol dpc1]: To connect to this server you &quot; \</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                        &=
quot;need to upgrade to a client that supports the &quot; \</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                        &quot;OpenV=
PN Inc device posture protocol and has it &quot; \</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                        &quot;enabled, e=2Eg=
=2E OpenVPN for Android, openvpn3-linux, &quot; \</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                        &quot;or OpenVPN Conn=
ect&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cl=
ient_deny =3D f&#39;client-deny {client=2Ecid} {kid} &quot;no dpc1 support&=
quot; &quot;{client_reason}&quot;&#39;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        await self=2Equeue_command(client_deny)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    async def send_client_deny_rejected(self, c=
lient: DpcConnectedClient, kid: int):</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        reason =3D &quot;DPC1 protocol invalid or incompl=
ete=2E&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 client_deny =3D f&#39;client-deny {client=2Ecid} {kid} &quot;{reason}&quot=
; &quot;{reason}&quot;&#39;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    def cli=
ent_event_CONNECT(self, client: DpcConnectedClient, kid: int, env: dict, ex=
tra: str):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        p=
rint(f&quot;Authenticating client {client}, {kid}, protos: {client=2Eacc_ne=
gotiated_protocols}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        client=2Eenv =3D env</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        self=2Eadd_background_task(self=2Echeck_client_post=
ure(client, kid))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    def client_event_=
REAUTH(self, client: DpcConnectedClient, kid: int, env: dict, extra: str):<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        print(f&quot=
;Re-authenticating client {client}, {kid}, protos: {client=2Eacc_negotiated=
_protocols}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       client=2Eenv =3D env</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        # Check client posture again on renegotiation</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        self=2Eadd_background_tas=
k(self=2Echeck_client_posture(client, kid))</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    async def check_client_posture(self, client: DpcConnectedClient, k=
id: int):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        aw=
ait self=2Equeue_command(</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            f&quot;client-pending-auth {client=2Ecid} {kid} \&quot;NO=
TIFY::Checking your device posture, please wait\&quot; 180&quot;)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        await self=2Equeue_command(f&quot;client=
-pending-auth {client=2Ecid} {kid} ACC 180&quot;)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        # In this example we wait for 20 seco=
nds to simulate a posture check on the server</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        await asyncio=2Esleep(20)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        if &quot;dpc1&quot; not in client=2Eacc_negoti=
ated_protocols:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        await self=2Esend_client_deny_no_dpc1(client, kid)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            return</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        # The format of correlation_id is opaque to the =
client, so we can get away with</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        # sending a fixed string=2E The timestamp format is als=
o not clear at the moment, so</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        # send a dummy one until we have a decision for a proper =
format=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        dp=
c_cmd =3D {&quot;dpc_request&quot;: {&quot;ver&quot;: &quot;1=2E0&quot;, &q=
uot;correlation_id&quot;: &quot;n/a&quot;, &quot;timestamp&quot;: &quot;yes=
terday&quot;, &quot;client_info&quot;: True,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                                   &quot;disk_encr=
yption&quot;: {&quot;full&quot;: True}, &quot;antivirus&quot;: {}}}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        dpc_cmd_str =3D json=2Edumps(dpc_cmd)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        acc_protocol=
 =3D &quot;dpc1&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        client=2E=
pending_dpc_kid =3D kid</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        await self=2Esend_acc_msg(client, kid, acc_protocol, dpc_cmd_st=
r=2Eencode())</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  self=2Eadd_background_task(self=2Edpc_request_timeout(client, kid, 60))</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+async def main(connect_data: ConnectData):</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    transport, protocol, finish_futu=
re =3D await start_management_protocol(connect_data, OmiDPCServerProtocol)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    management_version =3D await protoc=
ol=2Emanagement_ready()</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    logger=2Edebug(f&quot;Management interface version: {management_ver=
sion}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    await protocol=2Eenabl=
e_log()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    await protocol=2Eset_byteco=
unt_interval(5)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    await finish_future=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+if __name__ =3D=3D &#39;__main__&#39;:</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    run_main(main)</span><br></pre><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860?u=
sp=3Demail">change 1860</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/1860?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchse=
t </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div s=
tyle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:n=
one"> Gerrit-Change-Id: Ie20289737d502a25eedc60677d3c350ddc3b3c22 </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Number: 1860 </div>
<div style=3D"=
display:none"> Gerrit-PatchSet: 10 </div>
<div style=3D"display:none"> Gerr=
it-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: Mateusz Mazurek </div>
<div style=3D"display:=
none"> Gerrit-CC: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Mate=
usz Mazurek </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici=
 &lt;ralf@mandelbit=2Ecom&gt; </div>

</body></html>
--Cb2Zv33qaqs=--


--===============0214303615211394362==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0214303615211394362==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0214303615211394362==--

