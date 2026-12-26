Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F98B606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=L92SVJ5O;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bNCy6Z70;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MV5VR7lb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WojO1dXQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=UbIOXJG/b6bIpdusTyzXb1V1ui7qD15VCGx7lh4zVm0=; b=L92SVJ5O7H2J0ow+2YKJ+ktE01
	kvKP2d9C5IHyTz6yu518X4VUjfpKXAc/+OShvPfOk+QS8pwQd9xr1oLKtPpmbyCO4n6U/91KDEtuX
	9p9yUis30v4gRNQduJEQ6gp7nyQSVqshep0wg8nUl0lEfSLwlpqrBHNOVJFzB3qFNP8c=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhQtZ-000000005Rl-1RBC;
	Sat, 26 Dec 2026 12:29:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhQtY-000000005RP-0pjg
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:29:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PnHjWzEvWeZsI8GRWFYOe61llCJHI7+DJ/cvjWwTB8w=; b=bNCy6Z707NUOI8iGf5ZZPR35YW
 Ob2O/IwSAD/NcFu5sgTz2cM3ma/XJZ9Ejh057626DQXvFTuf6jkrHMsQJH51niEF2jsRUBmrdQFqQ
 Ox+6bT/jPRxwt5aPHi9vnH/HyrNtjtR+nA/Vph5SAP50wEAVO3HxR6JEh1qBTJKW49f0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PnHjWzEvWeZsI8GRWFYOe61llCJHI7+DJ/cvjWwTB8w=; b=MV5VR7lbHM/nSjaFu1kpXzG9X6
 Me4wFohIMkRNILnU6/C/hrhQE7O8L91bToNHE4oHtnwsbkSzpysMkL2amD8eikP5Td0KxhdHR5xwQ
 FJxcWLwy2ONcsq/9JdZri8OE/cShZ1l2j4sViXn2tNj6De4hsDftaTo6HJL9MuhybtSY=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhQtX-000000003nP-0K3m for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:29:08 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4f154008758so1172573f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 04:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798288140; x=1798892940; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PnHjWzEvWeZsI8GRWFYOe61llCJHI7+DJ/cvjWwTB8w=;
 b=WojO1dXQeR65tNY3SydgPu5m9W/487yl6ns9OC4nr1fKUQL7bvN44sN/U2GwGKvWNp
 XYkUwzkJFYRyidOSSM6ukVifX4l9RmpOBVW1ZF0ZcLmPr18zzMhUA4H0HJDxHC2K/VyP
 nJiClavlTUoiZEF5etuUNF0VKMpLEUsuDaxBYALnotm56wvYGyjhwJovd8ZLdJ8eo4t6
 5RL9A1D6FcnKyOSqsK3h79agtiMlcddYLlFu4f7ns5GlVR5cpV9YmxCG21fVY0p9Aosc
 j3WcmO/ytfsP08+e2XYFSZyEQXMQoDm3/3LoMQ8raGMej+CM+4blQRjoPHvwUafVLEFw
 LzdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798288140; x=1798892940;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PnHjWzEvWeZsI8GRWFYOe61llCJHI7+DJ/cvjWwTB8w=;
 b=svrkwl153mBek+uOrnm4kpvLZ4eINAiH/flA0C88N4Eu3BR0gpaHSUuPPNcX0KbA9l
 bbIdnNR3m2d1OZPpQhFJB0BK6EXmKkQvw2dy+8o2eiAQAdJOWGMjFFD+hMM9b4s0iqSC
 9oQuegdmJqu8W2YsqhDIxh+Bml0LEztqHGURwzcPpSDUgb5SYbqT7k8JfPCsXorTfode
 6Ok7ejYmpo0WKO+rBukFS5sz+HRCqTKA7LplpIWsT16JQcfLgXIDeqoUmI+WmK9h+y1X
 tpyZiArtn9VbCclHzIG8Mxs5gcslh5+1FJaQ35Y5yuZ+gs7UGt19+7bMu8BA2Opu79Ob
 B8sw==
X-Gm-Message-State: AB4q+uHv3MSgcVZLeOx6kjghqe3BdyxYQPk+uzya5po6fBy+7uyDQb/B
 I9sbnxKX1u7oNvJEOkd4hLWcmP3fxzrFwpydUXkRx+CMxghguNE4hnfXXcYoHLhK2rA8toH2jss
 zg9K/X6waXmn/YoyiKAUaDod9zVhXTR9oceL/V40LF+H43SUn/INwCMiWqry4nIEumt8Qcw8yBB
 gZ9mgwrQ==
X-Gm-Gg: AZFdTZemm3JGhRmJD6HHCtsVqJbYNgcwnGQPe0lgrHmKvryXiQuHZ7zLVN39FIX1Z8E
 /d76CXXtvlW+9Y5vsJhxC6fOHpzcU8pLfpDhJ2kaCeF8B7Uo2I4P1l8BbxRfKdR8VN05baAQIG3
 gAr9Z2RyNyWK7SFrkG/SVxpdh1NLeU4+UksS8JSqH5ViDChHy+vEnkKfZb92XqcBLYOIT6rYbOs
 IhdH1h+r4pVhHsaharqClBpWSyHAdCgHhly6aVIubZ9LG+pp/i87Jq8XgM+dH5OXXsyygHPcSZ0
 Dr+RZLT1VLbakYsGUfi1WoiK61e15zeI7hM6dijhvb11c7FnVQBkNPEcJVEU4lm1Phnw0p8INmW
 8oZ6/G8HRmeLby8T9DwEIUiF53uP2P/VX0CVkfuAEntlW+ZD2PRDBM9IYu71vBSHorZ+NrX/RFw
 JwD2aE6itprpJswenQyROn9uFEJ5ba1rM8mpPGCI7MlV2r5/+p8QtnIBTatUOLwzPBrK8Ysyw+c
 vfRjyoFN0kGoMEMK1lJCX12whkKCI0pFX4NkF7sbSgGoHxEHMiZLaBwofhDrdnozAx+CGquspNc
 91l5e2CPzgs5WqldouXeTH02hhjfe9fey01MJwXYjNPOGISjJkwYgr/mRlDgIAfrN1zV4DE7qp+
 WXcz3a29QkWgcgygfp29ZWT4GeHTtQXWDuX1lKW8QXTaCBiTsrWP8XBhsg2xsgtmG1uSPnTkmjv
 tJs5pvf3zSxb9GsasUMvDU5CpHBbwmkMdJfv/PfQ==
X-Received: by 2002:a05:6000:1862:b0:4f1:53ab:1c66 with SMTP id
 ffacd0b85a97d-4f1670aeed5mr94043f8f.1.1798288140272; 
 Sat, 26 Dec 2026 04:29:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effb00e476sm27479392f8f.41.2026.12.26.04.28.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:28:59 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 12:28:59 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ib16b93d811cae13de2684c9d27873969de3a5287
X-Gerrit-Change-Number: 2492
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2492?usp=email>
X-Gerrit-Commit: ccf2f98fe1d08ae86dea73772cf88856bbb59ab7
References: <gerrit.1798288138000.Ib16b93d811cae13de2684c9d27873969de3a5287@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTM4MDAwLkliMTZiOTNkODExY2FlMTNkZTI2ODRjOWQyNzg3Mzk2OWRlM2E1Mjg3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <40fa9aa883414850d481c35e4b9af908c18517cf-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhQtX-000000003nP-0K3m
Subject: [Openvpn-devel] [S] Change in openvpn[master]: route: ignore a
 metric that is not an integer
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?= via
 Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: camilomendoza.dev@outlook.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6332453470099517898=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6332453470099517898==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="RwSSXR0K8II="; charset=UTF-8

--RwSSXR0K8II=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2492?usp=3Demail

to review the following change=2E
=


Change subject: route: ignore a metric that is not an integer
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

route: ignore a metric=
 that is not an integer

The metric of --route and --route-ipv6, which can =
also be pushed by
the server, was read with atoi()=2E It stops at the first=
 character
that does not fit, returns 0 if there is no number and does not =
report
numbers that are too large, so "5x" was used as 5 and "abc" as 0=2E
=

Print a warning and handle the route as if it had no metric, so it
gets th=
e default metric, e=2Eg=2E the one from --route-metric=2E The route
is not =
refused, because without it the traffic for this network could
be sent outs=
ide of the tunnel, and such a route worked before=2E

A negative metric was=
 already refused together with its route=2E This
does not change=2E

Tested=
 on Linux with a server that pushes routes with correct and
malformed metri=
cs: 6 of 16 checks failed before, none with the change=2E
For IPv6 only the=
 log of the client was checked, the test machine has no
IPv6=2E

Assisted-b=
y: Claude Code:claude-opus-5-6
Change-Id: Ib16b93d811cae13de2684c9d27873969=
de3a5287
Signed-off-by: Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=2Ede=
v@outlook=2Ecom>
Co-Authored-By: Claude Opus 5=2E6 <noreply@anthropic=2Ecom=
>
Claude-Session: https://claude=2Eai/code/session_0194Lx4Qj2w4EgeFxwakRVsr=

---
M CMakeLists=2Etxt
M src/openvpn/route=2Ec
M tests/unit_tests/openvpn/=
Makefile=2Eam
3 files changed, 28 insertions(+), 4 deletions(-)



  git pu=
ll ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/92/2492/1

diff =
--git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index 97aa81b=2E=2E0e74fd3 1006=
44
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -1018,6 +1018,7 @@
    =
         src/openvpn/crypto=2Ec
             src/openvpn/crypto_epoch=2Ec
 =
            src/openvpn/fdmisc=2Ec
+            src/openvpn/options_util=2E=
c
             src/openvpn/otime=2Ec
             src/openvpn/packet_id=2Ec=

             )
diff --git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec
=
index f77d55a=2E=2Ed12d50d 100644
--- a/src/openvpn/route=2Ec
+++ b/src/ope=
nvpn/route=2Ec
@@ -40,6 +40,7 @@
 #include "manage=2Eh"
 #include "win32=2E=
h"
 #include "options=2Eh"
+#include "options_util=2Eh"
 #include "networki=
ng=2Eh"
 #include "integer=2Eh"
 #include "resolve=2Eh"
@@ -205,6 +206,27 @=
@
     return true;
 }
 
+/**
+ * Checks whether a route has a metric that =
can be used=2E A metric that cannot be
+ * parsed is ignored and not treate=
d as an error, because without the route
+ * traffic for the network could =
be sent outside of the tunnel=2E
+ */
+static bool
+is_route_metric_defined=
(const char *metric, const char *network)
+{
+    if (!is_route_parm_define=
d(metric))
+    {
+        return false;
+    }
+    if (!valid_integer(met=
ric, false))
+    {
+        msg(M_WARN, PACKAGE_NAME " ROUTE: ignoring met=
ric for network %s (%s), it is not a valid integer",
+            network, =
metric);
+        return false;
+    }
+    return true;
+}
+
 static void
=
 setenv_route_addr(struct env_set *es, const char *key, const in_addr_t add=
r, int i)
 {
@@ -396,9 +418,9 @@
     /* metric */
 
     r->metric =3D 0;
=
-    if (is_route_parm_defined(ro->metric))
+    if (is_route_metric_define=
d(ro->metric, ro->network))
     {
-        r->metric =3D atoi(ro->metric);=

+        r->metric =3D atoi_warn(ro->metric, M_WARN);
         if (r->metr=
ic < 0)
         {
             msg(M_WARN, PACKAGE_NAME " ROUTE: route met=
ric for network %s (%s) must be >=3D 0",
@@ -453,9 +475,9 @@
     /* metric=
 */
 
     r6->metric =3D -1;
-    if (is_route_parm_defined(r6o->metric))
=
+    if (is_route_metric_defined(r6o->metric, r6o->prefix))
     {
-       =
 r6->metric =3D atoi(r6o->metric);
+        r6->metric =3D atoi_warn(r6o->m=
etric, M_WARN);
         if (r6->metric < 0)
         {
             msg(M_=
WARN, PACKAGE_NAME " ROUTE: route metric for network %s (%s) must be >=3D 0=
",
diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/unit_tests/o=
penvpn/Makefile=2Eam
index de498d2=2E=2E97fa8fd 100644
--- a/tests/unit_tes=
ts/openvpn/Makefile=2Eam
+++ b/tests/unit_tests/openvpn/Makefile=2Eam
@@ -2=
45,6 +245,7 @@
 	$(top_srcdir)/src/openvpn/crypto_mbedtls=2Ec \
 	$(top_src=
dir)/src/openvpn/crypto_openssl=2Ec \
 	$(top_srcdir)/src/openvpn/fdmisc=2E=
c \
+	$(top_srcdir)/src/openvpn/options_util=2Ec \
 	$(top_srcdir)/src/open=
vpn/otime=2Ec \
 	$(top_srcdir)/src/openvpn/packet_id=2Ec \
 	$(top_srcdir)=
/src/openvpn/platform=2Ec

-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2492?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Ch=
ange-Id: Ib16b93d811cae13de2684c9d27873969de3a5287
Gerrit-Change-Number: 24=
92
Gerrit-PatchSet: 1
Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava <camilo=
mendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--RwSSXR0K8II=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Camilo Andr=C3=A9s Mendoza Pa=
va would like Arne Schwabe to <strong>review</strong> this change=2E
</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2492?usp=3Demail">Vi=
ew Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">route: ignore a metric that is not an intege=
r<br><br>The metric of --route and --route-ipv6, which can also be pushed b=
y<br>the server, was read with atoi()=2E It stops at the first character<br=
>that does not fit, returns 0 if there is no number and does not report<br>=
numbers that are too large, so &quot;5x&quot; was used as 5 and &quot;abc&q=
uot; as 0=2E<br><br>Print a warning and handle the route as if it had no me=
tric, so it<br>gets the default metric, e=2Eg=2E the one from --route-metri=
c=2E The route<br>is not refused, because without it the traffic for this n=
etwork could<br>be sent outside of the tunnel, and such a route worked befo=
re=2E<br><br>A negative metric was already refused together with its route=
=2E This<br>does not change=2E<br><br>Tested on Linux with a server that pu=
shes routes with correct and<br>malformed metrics: 6 of 16 checks failed be=
fore, none with the change=2E<br>For IPv6 only the log of the client was ch=
ecked, the test machine has no<br>IPv6=2E<br><br>Assisted-by: Claude Code:c=
laude-opus-5-6<br>Change-Id: Ib16b93d811cae13de2684c9d27873969de3a5287<br>S=
igned-off-by: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlo=
ok=2Ecom&gt;<br>Co-Authored-By: Claude Opus 5=2E6 &lt;noreply@anthropic=2Ec=
om&gt;<br>Claude-Session: https://claude=2Eai/code/session_0194Lx4Qj2w4EgeF=
xwakRVsr<br>---<br>M CMakeLists=2Etxt<br>M src/openvpn/route=2Ec<br>M tests=
/unit_tests/openvpn/Makefile=2Eam<br>3 files changed, 28 insertions(+), 4 d=
eletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monosp=
ace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Ene=
t:29418/openvpn refs/changes/92/2492/1</pre><pre style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;"><span>diff --git a/CMakeLists=2Etx=
t b/CMakeLists=2Etxt</span><br><span>index 97aa81b=2E=2E0e74fd3 100644</spa=
n><br><span>--- a/CMakeLists=2Etxt</span><br><span>+++ b/CMakeLists=2Etxt</=
span><br><span>@@ -1018,6 +1018,7 @@</span><br><span>             src/openv=
pn/crypto=2Ec</span><br><span>             src/openvpn/crypto_epoch=2Ec</sp=
an><br><span>             src/openvpn/fdmisc=2Ec</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            src/openvpn/options_util=2Ec</span=
><br><span>             src/openvpn/otime=2Ec</span><br><span>             =
src/openvpn/packet_id=2Ec</span><br><span>             )</span><br><span>di=
ff --git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec</span><br><span>in=
dex f77d55a=2E=2Ed12d50d 100644</span><br><span>--- a/src/openvpn/route=2Ec=
</span><br><span>+++ b/src/openvpn/route=2Ec</span><br><span>@@ -40,6 +40,7=
 @@</span><br><span> #include &quot;manage=2Eh&quot;</span><br><span> #incl=
ude &quot;win32=2Eh&quot;</span><br><span> #include &quot;options=2Eh&quot;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;opti=
ons_util=2Eh&quot;</span><br><span> #include &quot;networking=2Eh&quot;</sp=
an><br><span> #include &quot;integer=2Eh&quot;</span><br><span> #include &q=
uot;resolve=2Eh&quot;</span><br><span>@@ -205,6 +206,27 @@</span><br><span>=
     return true;</span><br><span> }</span><br><span> </span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * Checks whether a route has a metric that can be used=
=2E A metric that cannot be</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * parsed is ignored and not treated as an error, because without t=
he route</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * traffic =
for the network could be sent outside of the tunnel=2E</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+is_route_metric_defined(const char *metric, const char *network)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    if (!is_route_parm_defined(metric=
))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        return false;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (!valid_integer(metric, false))</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN, PACKAGE_NAME &qu=
ot; ROUTE: ignoring metric for network %s (%s), it is not a valid integer&q=
uot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            ne=
twork, metric);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return true;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span> static void</span><=
br><span> setenv_route_addr(struct env_set *es, const char *key, const in_a=
ddr_t addr, int i)</span><br><span> {</span><br><span>@@ -396,9 +418,9 @@</=
span><br><span>     /* metric */</span><br><span> </span><br><span>     r-&=
gt;metric =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    i=
f (is_route_parm_defined(ro-&gt;metric))</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    if (is_route_metric_defined(ro-&gt;metric, ro-&gt;=
network))</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        r-&gt;metric =3D atoi(ro-&gt;metric);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        r-&gt;metric =3D atoi_warn(ro-=
&gt;metric, M_WARN);</span><br><span>         if (r-&gt;metric &lt; 0)</spa=
n><br><span>         {</span><br><span>             msg(M_WARN, PACKAGE_NAM=
E &quot; ROUTE: route metric for network %s (%s) must be &gt;=3D 0&quot;,</=
span><br><span>@@ -453,9 +475,9 @@</span><br><span>     /* metric */</span>=
<br><span> </span><br><span>     r6-&gt;metric =3D -1;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    if (is_route_parm_defined(r6o-&gt;metr=
ic))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (is_rout=
e_metric_defined(r6o-&gt;metric, r6o-&gt;prefix))</span><br><span>     {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        r6-&gt;metric =
=3D atoi(r6o-&gt;metric);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        r6-&gt;metric =3D atoi_warn(r6o-&gt;metric, M_WARN);</span><b=
r><span>         if (r6-&gt;metric &lt; 0)</span><br><span>         {</span=
><br><span>             msg(M_WARN, PACKAGE_NAME &quot; ROUTE: route metric=
 for network %s (%s) must be &gt;=3D 0&quot;,</span><br><span>diff --git a/=
tests/unit_tests/openvpn/Makefile=2Eam b/tests/unit_tests/openvpn/Makefile=
=2Eam</span><br><span>index de498d2=2E=2E97fa8fd 100644</span><br><span>---=
 a/tests/unit_tests/openvpn/Makefile=2Eam</span><br><span>+++ b/tests/unit_=
tests/openvpn/Makefile=2Eam</span><br><span>@@ -245,6 +245,7 @@</span><br><=
span> 	$(top_srcdir)/src/openvpn/crypto_mbedtls=2Ec \</span><br><span> 	$(t=
op_srcdir)/src/openvpn/crypto_openssl=2Ec \</span><br><span> 	$(top_srcdir)=
/src/openvpn/fdmisc=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+	$(top_srcdir)/src/openvpn/options_util=2Ec \</span><br><span> 	$(top=
_srcdir)/src/openvpn/otime=2Ec \</span><br><span> 	$(top_srcdir)/src/openvp=
n/packet_id=2Ec \</span><br><span> 	$(top_srcdir)/src/openvpn/platform=2Ec<=
/span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2492?usp=3Demail">change 2492</a>=2E To unsubscribe, or for he=
lp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sc=
hema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"htt=
p://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2492?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: newchange </div>
<div style=3D"display:none"> Gerrit-Project: ope=
nvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div =
style=3D"display:none"> Gerrit-Change-Id: Ib16b93d811cae13de2684c9d27873969=
de3a5287 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2492 </d=
iv>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"di=
splay:none"> Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoz=
a=2Edev@outlook=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--RwSSXR0K8II=--


--===============6332453470099517898==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6332453470099517898==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6332453470099517898==--

