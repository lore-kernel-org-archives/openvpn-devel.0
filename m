Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DB7606A33E
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZjAU+pW8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=b7TmiOys;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EMrxm3B7;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PxbTFFVw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+CMY7txd12PutVchZg8CSDSblCwLe+hq501T3IZjz4Y=; b=ZjAU+pW8UwAaMAoWCa7rCZPkox
	dtxg48eq8W/DTefV+R7raeRinxsH4QOb2KTl+Ljdw0afkS9QwqADPB9ZAdFFu3Yy4dvSxxDcPrWRn
	hJj8ct53qobtfGQcQYjLPBCYfVbtu4Xuvv79C42IMM0qbGWZBbh8T0xCjNyq5c+yXlW0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeXhT-000000004k6-0Tcw;
	Fri, 18 Dec 2026 13:08:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeXhR-000000004jt-2jUf
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:08:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=d1u5148O+haHlFC1mz94rKAuRhinwBGyerT+UgLTWnU=; b=b7TmiOysPWAMimvXMtXzdnS4iA
 +cEGbTx8gddbN3i1kdmNOAVvRB6QNRS48611/dL9oiScKNeckvesdabcTHby2yPzee62moOptRE6G
 hhfGfQHvBpVON1gXfU1wKmoVLAzz2AoWmx+RcTkOzdyHqcfmb+SN1+KVFOFBo9OcYCIo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=d1u5148O+haHlFC1mz94rKAuRhinwBGyerT+UgLTWnU=; b=EMrxm3B7qeiejgL7XZPY/6qctD
 WZHcRnbXZZ+fpGrdlliK1rJXVAGfZbDZgiapHJFGwV1whqYCA+Qo26jWD3jIJNTW++gsmiDzleEOM
 CRdM9wTO5WtsEO6tcelWR7BgySB3CkTaeE8YerjE8XM9Hyan4+j5UfKcLPPm5g7ItPEY=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeXhH-000000006Q8-1B4D for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:08:32 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so1158374f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 05:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797599305; x=1798204105; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=d1u5148O+haHlFC1mz94rKAuRhinwBGyerT+UgLTWnU=;
 b=PxbTFFVwTfnuRmP40Q3p0F/PrSRtTwj4ae5ktTbdryHYxkqhtSA/nMHXrtYeeX64Kb
 he3SbihGPDgTOKaWBHiL3vkwOJNaSTYaGbnea5KZSUdylfM+6puxBshbAVg6+SHqPm4m
 pmCPSV0dEhnArsc0Yoex5hr6e7qVh8yaUqD2T0H9P2J+vf9SA/7yHe+Z0hF3az409TL0
 rKzdVKoDX82vzC2Ws/dp1Ira48yKZ83yyQhhF4o5FYilIkTUDhsnn4VXa2+gkBDpYJ/c
 Ysj3t/2ABD2h7VeSmIK5+2wvjZTg+8M0cGLd6V99osjIVEK9Md/8miiqEXvps9AEpSLK
 m6RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599305; x=1798204105;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=d1u5148O+haHlFC1mz94rKAuRhinwBGyerT+UgLTWnU=;
 b=uQ/1tGyKAMKJ78eAM3K4mIvbrz/frQ8YLEC2QtPLzhtCvdgX+YVMuGoE40/wKbAYOI
 EtdHAp6YnJaNOzjDpN9ShOH9OkgOVvuzEs6OQFCvAwFuEUi9WUMkI08Qkx6svLvtyurb
 UjvomxThaa89dYOWgRf6LeK6cn3lnhvZd7kmu3BAc48AO8mVN2scUqjF+Qj2ho78pO06
 dCavtpIB7nJH0elCPVjsf6+pdF0Z96kP3FAWkY5Mod2MXQ25EMAcvarwj/ihN5mvqDB0
 9P/IeECfuvfTYgvmqXXitg6pnE1snJBbfTQtrFmuxA9qC11OjEXoI8QeU3JWjBp8fBj2
 6emg==
X-Gm-Message-State: AB4q+uHGvf2kltLLEOIbHJo/EsdHIV29GNic+Jr4v1bmS/9370cSW+84
 w4sF6/Cn0OAxTiAQq0a6WQoxwagjDGodlQx6zW+L+lG0uP6GrPOEDONw6T7pT0s7OaPBIPkAAve
 KjZR/gV8cYyerWimVxYLt9anc1y8QWa68sL0EtXm6hSoCShtGhf2ifp86Wbo5m708IPVi
X-Gm-Gg: AZFdTZfCOhwAUXUPNOaQDN9Hx0h+Mb4TtJxc7wYmo1ug4/qBF/hsWAhb38xxhpBnJ+X
 TBAPhBF996Ioa1lQmW0zaLylJVfDilVZQ2dZhqO9MSHY4XpLbozFmm6s88ajBUrZmp5zWGWASw1
 u2qYVbujnHtMTL/6TtVo4kB/iteOdfdCrUN+NvdHTYNKaTokbxvPZsNh3XyhosFZ6fGOr5hHAiu
 kI7bW8Lw2QAwtC4APSKDaSEgID+4962hc2am5S16Ruvc0UyVcpmMO3wtTiDpQIFznEZIWDbEwaU
 vCGC5wbL53GQ0ERtrpfr9W9jBywC20OBdvM1TFgRrd1PF2Avivwyq2GOQSCRLo1pnSsGHBwCxj+
 he/0ICJSJXvAco46muSPVNJVHX/R8NtGr8KQxOuboLcQPSc4PU8X3/1MMEZL3JGhzL0C/4CDbI0
 4zZwrzmvvmcv+zl2OKk+KNu28yP6kxmiOFbmNi/d8/rOriB7hTmezmZ7h5LPaU0kf27/AMRbmd5
 uRElCH5KSpDD75lDQmUMPufKpe9E3BHVCekcAg5++qFjZZOJ01t/eLiBZ2tyFzbXY6MRJK+koAS
 YetVb26GQjh6DUlnh27NRTx1UeD4aFQ+MPFMYsbG8eGPLvyjif1PEooqpCG0o6E+Za0n33P/aBy
 FN3LCOxmh6pajancCJnR05l/O/2HoKCw7m01znFp7QRxoojQwKQrZLLvH3dFofuAZguXOLQrnEa
 WV/hd5+MR/vruc0eJtK2wHmX0A6reuM37bReDcKQ==
X-Received: by 2002:adf:e013:0:10b0:4a7:518f:bebc with SMTP id
 ffacd0b85a97d-4ec1d0dc5cbmr7768425f8f.25.1797599304440; 
 Fri, 18 Dec 2026 05:08:24 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e616sm21014694f8f.14.2026.12.18.05.08.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:08:23 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 13:08:22 +0000
To: Nexory <NexoryOSS@gmail.com>, Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf
X-Gerrit-Change-Number: 2408
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2408?usp=email>
X-Gerrit-Commit: 4d11f06717af79439f9216672ffe651c4388cbd2
In-Reply-To: <gerrit.1796340891000.Ie0f44579359d735c9a903185024f1cfb1e976dcf@gerrit.openvpn.net>
References: <gerrit.1796340891000.Ie0f44579359d735c9a903185024f1cfb1e976dcf@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzQwODkxMDAwLkllMGY0NDU3OTM1OWQ3MzVjOWE5MDMxODUwMjRmMWNmYjFlOTc2ZGNmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1ea0c714f5dc7ecc350b97253d90f62b2d776004-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeXhH-000000006Q8-1B4D
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ssl_ncp: match
 IV_CIPHERS and IV_COMP_STUBv2 only at the start of a line
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 NexoryOSS@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6809103243498451453=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6809103243498451453==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2Ic17wTxKxs="; charset=UTF-8

--2Ic17wTxKxs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Nexory=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=3De=
mail )

The following approvals got outdated and were removed:
Build-Reques=
t+1 by Frank Lichtenheld, Code-Review+2 by Frank Lichtenheld


Change subje=
ct: ssl_ncp: match IV_CIPHERS and IV_COMP_STUBv2 only at the start of a lin=
e
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl_ncp: m=
atch IV_CIPHERS and IV_COMP_STUBv2 only at the start of a line

Commit 06ce=
d3fd made the peer info helpers look for a variable only at
the start of a =
line, so that UV_IV_NCP is no longer taken for IV_NCP=2E
Three checks still=
 run strstr() over the whole peer info:
tls_peer_supports_ncp() and ncp_get=
_best_cipher() for "IV_CIPHERS=3D"
and multi_client_connect_compress_migrat=
e() for "IV_COMP_STUBv2=3D1"=2E
They also match UV_IV_CIPHERS=3D=2E=2E=2E a=
nd the value of any other variable
that contains the string=2E

In ncp_get_=
best_cipher() the check disagrees with tls_peer_ncp_list()
a few lines abov=
e it=2E For a client that sends UV_IV_CIPHERS without
IV_CIPHERS or IV_NCP=
=3D2 the cipher list is empty, but the OCC cipher is
ignored as well, so th=
e function returns NULL even if that cipher is
in --data-ciphers=2E

Add pe=
er_info_has_var() for the two IV_CIPHERS checks and read
IV_COMP_STUBv2 wit=
h peer_info_extract_uint()=2E

Change-Id: Ie0f44579359d735c9a903185024f1cfb=
1e976dcf
Signed-off-by: Nexory <St4yl3r30@hotmail=2Ede>
Acked-by: Frank Lic=
htenheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2408
Message-Id: <20261215141945=2E5719-1-gert@greenie=2Emuc=
=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261215141945=2E5719=
-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=
=2Ede>
---
M src/openvpn/multi=2Ec
M src/openvpn/ssl_ncp=2Ec
M src/openvpn/=
ssl_util=2Ec
M src/openvpn/ssl_util=2Eh
M tests/unit_tests/openvpn/test_ncp=
=2Ec
5 files changed, 37 insertions(+), 3 deletions(-)


  git pull ssh://g=
errit=2Eopenvpn=2Enet:29418/openvpn refs/changes/08/2408/3

diff --git a/sr=
c/openvpn/multi=2Ec b/src/openvpn/multi=2Ec
index e083f639=2E=2Ee417226 100=
644
--- a/src/openvpn/multi=2Ec
+++ b/src/openvpn/multi=2Ec
@@ -2575,7 +257=
5,7 @@
 
     if (o->comp=2Eflags & COMP_F_MIGRATE && mi->context=2Ec2=2Etl=
s_multi->remote_usescomp)
     {
-        if (peer_info && strstr(peer_info=
, "IV_COMP_STUBv2=3D1"))
+        if (peer_info_extract_uint(peer_info, "IV=
_COMP_STUBv2=3D") =3D=3D 1)
         {
             push_option(o, "compres=
s stub-v2", M_USAGE);
         }
diff --git a/src/openvpn/ssl_ncp=2Ec b/src=
/openvpn/ssl_ncp=2Ec
index 7b15f5f=2E=2Eec1332a 100644
--- a/src/openvpn/ss=
l_ncp=2Ec
+++ b/src/openvpn/ssl_ncp=2Ec
@@ -72,7 +72,7 @@
     {
         r=
eturn false;
     }
-    else if (tls_peer_info_ncp_ver(peer_info) >=3D 2 |=
| strstr(peer_info, "IV_CIPHERS=3D"))
+    else if (tls_peer_info_ncp_ver(p=
eer_info) >=3D 2 || peer_info_has_var(peer_info, "IV_CIPHERS=3D"))
     {
 =
        return true;
     }
@@ -251,7 +251,7 @@
     /* non-NCP clients wit=
hout OCC?  "assume nothing" */
     /* For client doing the newer version o=
f NCP (that send IV_CIPHERS)
      * we cannot assume that they will accept=
 remote_cipher */
-    if (remote_cipher =3D=3D NULL || (peer_info && strst=
r(peer_info, "IV_CIPHERS=3D")))
+    if (remote_cipher =3D=3D NULL || peer_=
info_has_var(peer_info, "IV_CIPHERS=3D"))
     {
         remote_cipher =3D=
 "";
     }
diff --git a/src/openvpn/ssl_util=2Ec b/src/openvpn/ssl_util=2E=
c
index 6c17fe5=2E=2E58b2b8d 100644
--- a/src/openvpn/ssl_util=2Ec
+++ b/sr=
c/openvpn/ssl_util=2Ec
@@ -86,6 +86,12 @@
     return var_value;
 }
 
+bool=

+peer_info_has_var(const char *peer_info, const char *var)
+{
+    return =
peer_info_extract_varstr(peer_info, var) !=3D NULL;
+}
+
 #if defined(__GNU=
C__) || defined(__clang__)
 #pragma GCC diagnostic push
 #pragma GCC diagno=
stic ignored "-Wsign-conversion"
diff --git a/src/openvpn/ssl_util=2Eh b/sr=
c/openvpn/ssl_util=2Eh
index db5e17c=2E=2Ed9e8359 100644
--- a/src/openvpn/=
ssl_util=2Eh
+++ b/src/openvpn/ssl_util=2Eh
@@ -68,6 +68,16 @@
 char *extra=
ct_var_peer_info(const char *peer_info, const char *var, struct gc_arena *g=
c);
 
 /**
+ * Checks whether a variable is present in peer info
+ *
+ * @p=
aram peer_info     The peer's peer_info
+ * @param var           The variab=
le including =3D, e=2Eg=2E IV_CIPHERS=3D
+ *
+ * @return  true if a line of=
 peer_info starts with var, false otherwise
+ */
+bool peer_info_has_var(co=
nst char *peer_info, const char *var);
+
+/**
  * Extracts the IV_PROTO var=
iable and returns its value or 0
  * if it cannot be extracted=2E
  *
diff =
--git a/tests/unit_tests/openvpn/test_ncp=2Ec b/tests/unit_tests/openvpn/te=
st_ncp=2Ec
index 99e1aac=2E=2E4ca4f3a 100644
--- a/tests/unit_tests/openvpn=
/test_ncp=2Ec
+++ b/tests/unit_tests/openvpn/test_ncp=2Ec
@@ -181,6 +181,17=
 @@
     assert_string_equal("BF-CBC:FOO-BAR", peer_list);
     assert_true=
(tls_peer_supports_ncp(client_peer_info));
 
+    /* IV_CIPHERS in the name=
 or the value of another variable is not IV_CIPHERS */
+    client_peer_inf=
o =3D "UV_IV_CIPHERS=3DBF-CBC:FOO-BAR\nIV_BAR=3D7";
+    peer_list =3D tls_=
peer_ncp_list(client_peer_info, &gc);
+    assert_string_equal("", peer_lis=
t);
+    assert_false(tls_peer_supports_ncp(client_peer_info));
+
+    clie=
nt_peer_info =3D "IV_GUI_VER=3DIV_CIPHERS=3DBF-CBC\nIV_BAR=3D7";
+    peer_=
list =3D tls_peer_ncp_list(client_peer_info, &gc);
+    assert_string_equal=
("", peer_list);
+    assert_false(tls_peer_supports_ncp(client_peer_info))=
;
+
     client_peer_info =3D "IV_YOLO=3DNO\nIV_BAR=3D7";
     peer_list =
=3D tls_peer_ncp_list(client_peer_info, &gc);
     assert_string_equal("", =
peer_list);
@@ -211,6 +222,13 @@
 
     assert_string_equal(best_cipher, "B=
F-CBC");
 
+    /* UV_IV_CIPHERS does not make the client a NCP client, its=
 OCC cipher is still used */
+    best_cipher =3D ncp_get_best_cipher(serve=
rlistbfcbc, "UV_IV_CIPHERS=3DAES-128-GCM\nIV_BAR=3D7",
+                   =
                   "BF-CBC", &gc);
+
+    assert_non_null(best_cipher);
+  =
  assert_string_equal(best_cipher, "BF-CBC");
+
 
     best_cipher =3D ncp_=
get_best_cipher(serverlist, "IV_NCP=3D1\nIV_BAR=3D7", "AES-128-GCM", &gc);
=
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie0f4457935=
9d735c9a903185024f1cfb1e976dcf
Gerrit-Change-Number: 2408
Gerrit-PatchSet: =
3
Gerrit-Owner: Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@li=
chtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforg=
e=2Enet>

--2Ic17wTxKxs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Nexo=
ry=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=
=3Demail">View Change</a></p><p>The following approvals got outdated and we=
re removed:
Build-Request+1 by Frank Lichtenheld, Code-Review+2 by Frank Li=
chtenheld</p><pre class=3D"blocks" style=3D"font-family: monospace,monospac=
e; white-space: pre-wrap;">ssl_ncp: match IV_CIPHERS and IV_COMP_STUBv2 onl=
y at the start of a line<br><br>Commit 06ced3fd made the peer info helpers =
look for a variable only at<br>the start of a line, so that UV_IV_NCP is no=
 longer taken for IV_NCP=2E<br>Three checks still run strstr() over the who=
le peer info:<br>tls_peer_supports_ncp() and ncp_get_best_cipher() for &quo=
t;IV_CIPHERS=3D&quot;<br>and multi_client_connect_compress_migrate() for &q=
uot;IV_COMP_STUBv2=3D1&quot;=2E<br>They also match UV_IV_CIPHERS=3D=2E=2E=
=2E and the value of any other variable<br>that contains the string=2E<br><=
br>In ncp_get_best_cipher() the check disagrees with tls_peer_ncp_list()<br=
>a few lines above it=2E For a client that sends UV_IV_CIPHERS without<br>I=
V_CIPHERS or IV_NCP=3D2 the cipher list is empty, but the OCC cipher is<br>=
ignored as well, so the function returns NULL even if that cipher is<br>in =
--data-ciphers=2E<br><br>Add peer_info_has_var() for the two IV_CIPHERS che=
cks and read<br>IV_COMP_STUBv2 with peer_info_extract_uint()=2E<br><br>Chan=
ge-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf<br>Signed-off-by: Nexory &=
lt;St4yl3r30@hotmail=2Ede&gt;<br>Acked-by: Frank Lichtenheld &lt;frank@lich=
tenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2408<br>Message-Id: &lt;20261215141945=2E5719-1-gert@greenie=2Emuc=2Ede&gt=
;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261215141945=2E5719-1=
-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2E=
muc=2Ede&gt;<br>---<br>M src/openvpn/multi=2Ec<br>M src/openvpn/ssl_ncp=2Ec=
<br>M src/openvpn/ssl_util=2Ec<br>M src/openvpn/ssl_util=2Eh<br>M tests/uni=
t_tests/openvpn/test_ncp=2Ec<br>5 files changed, 37 insertions(+), 3 deleti=
ons(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:294=
18/openvpn refs/changes/08/2408/3</pre><pre style=3D"font-family: monospace=
,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/multi=2E=
c b/src/openvpn/multi=2Ec</span><br><span>index e083f639=2E=2Ee417226 10064=
4</span><br><span>--- a/src/openvpn/multi=2Ec</span><br><span>+++ b/src/ope=
nvpn/multi=2Ec</span><br><span>@@ -2575,7 +2575,7 @@</span><br><span> </spa=
n><br><span>     if (o-&gt;comp=2Eflags &amp; COMP_F_MIGRATE &amp;&amp; mi-=
&gt;context=2Ec2=2Etls_multi-&gt;remote_usescomp)</span><br><span>     {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (peer_info &a=
mp;&amp; strstr(peer_info, &quot;IV_COMP_STUBv2=3D1&quot;))</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        if (peer_info_extract_uint(=
peer_info, &quot;IV_COMP_STUBv2=3D&quot;) =3D=3D 1)</span><br><span>       =
  {</span><br><span>             push_option(o, &quot;compress stub-v2&quot=
;, M_USAGE);</span><br><span>         }</span><br><span>diff --git a/src/op=
envpn/ssl_ncp=2Ec b/src/openvpn/ssl_ncp=2Ec</span><br><span>index 7b15f5f=
=2E=2Eec1332a 100644</span><br><span>--- a/src/openvpn/ssl_ncp=2Ec</span><b=
r><span>+++ b/src/openvpn/ssl_ncp=2Ec</span><br><span>@@ -72,7 +72,7 @@</sp=
an><br><span>     {</span><br><span>         return false;</span><br><span>=
     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    else if (tl=
s_peer_info_ncp_ver(peer_info) &gt;=3D 2 || strstr(peer_info, &quot;IV_CIPH=
ERS=3D&quot;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    e=
lse if (tls_peer_info_ncp_ver(peer_info) &gt;=3D 2 || peer_info_has_var(pee=
r_info, &quot;IV_CIPHERS=3D&quot;))</span><br><span>     {</span><br><span>=
         return true;</span><br><span>     }</span><br><span>@@ -251,7 +251=
,7 @@</span><br><span>     /* non-NCP clients without OCC?  &quot;assume no=
thing&quot; */</span><br><span>     /* For client doing the newer version o=
f NCP (that send IV_CIPHERS)</span><br><span>      * we cannot assume that =
they will accept remote_cipher */</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    if (remote_cipher =3D=3D NULL || (peer_info &amp;&amp; strs=
tr(peer_info, &quot;IV_CIPHERS=3D&quot;)))</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    if (remote_cipher =3D=3D NULL || peer_info_has_v=
ar(peer_info, &quot;IV_CIPHERS=3D&quot;))</span><br><span>     {</span><br>=
<span>         remote_cipher =3D &quot;&quot;;</span><br><span>     }</span=
><br><span>diff --git a/src/openvpn/ssl_util=2Ec b/src/openvpn/ssl_util=2Ec=
</span><br><span>index 6c17fe5=2E=2E58b2b8d 100644</span><br><span>--- a/sr=
c/openvpn/ssl_util=2Ec</span><br><span>+++ b/src/openvpn/ssl_util=2Ec</span=
><br><span>@@ -86,6 +86,12 @@</span><br><span>     return var_value;</span>=
<br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+peer=
_info_has_var(const char *peer_info, const char *var)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    return peer_info_extract_varstr(peer_info, var) !=3D NU=
LL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #if defined(__GN=
UC__) || defined(__clang__)</span><br><span> #pragma GCC diagnostic push</s=
pan><br><span> #pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;=
</span><br><span>diff --git a/src/openvpn/ssl_util=2Eh b/src/openvpn/ssl_ut=
il=2Eh</span><br><span>index db5e17c=2E=2Ed9e8359 100644</span><br><span>--=
- a/src/openvpn/ssl_util=2Eh</span><br><span>+++ b/src/openvpn/ssl_util=2Eh=
</span><br><span>@@ -68,6 +68,16 @@</span><br><span> char *extract_var_peer=
_info(const char *peer_info, const char *var, struct gc_arena *gc);</span><=
br><span> </span><br><span> /**</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * Checks whether a variable is present in peer info</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * @param peer_info     The peer&#39;s peer_inf=
o</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param var     =
      The variable including =3D, e=2Eg=2E IV_CIPHERS=3D</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * @return  true if a line of peer_info starts with var=
, false otherwise</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool peer_info_has=
_var(const char *peer_info, const char *var);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+/**</span><br><span>  * Extracts the IV_PROTO variable and returns i=
ts value or 0</span><br><span>  * if it cannot be extracted=2E</span><br><s=
pan>  *</span><br><span>diff --git a/tests/unit_tests/openvpn/test_ncp=2Ec =
b/tests/unit_tests/openvpn/test_ncp=2Ec</span><br><span>index 99e1aac=2E=2E=
4ca4f3a 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_ncp=2Ec<=
/span><br><span>+++ b/tests/unit_tests/openvpn/test_ncp=2Ec</span><br><span=
>@@ -181,6 +181,17 @@</span><br><span>     assert_string_equal(&quot;BF-CBC=
:FOO-BAR&quot;, peer_list);</span><br><span>     assert_true(tls_peer_suppo=
rts_ncp(client_peer_info));</span><br><span> </span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    /* IV_CIPHERS in the name or the value of ano=
ther variable is not IV_CIPHERS */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    client_peer_info =3D &quot;UV_IV_CIPHERS=3DBF-CBC:FOO-BA=
R\nIV_BAR=3D7&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    peer_list =3D tls_peer_ncp_list(client_peer_info, &amp;gc);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(&quot;=
&quot;, peer_list);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_false(tls_peer_supports_ncp(client_peer_info));</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    client_peer_info =3D &quot;IV_GUI_VER=3DIV_CIPHERS=
=3DBF-CBC\nIV_BAR=3D7&quot;;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    peer_list =3D tls_peer_ncp_list(client_peer_info, &amp;gc);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equa=
l(&quot;&quot;, peer_list);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_false(tls_peer_supports_ncp(client_peer_info));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     client=
_peer_info =3D &quot;IV_YOLO=3DNO\nIV_BAR=3D7&quot;;</span><br><span>     p=
eer_list =3D tls_peer_ncp_list(client_peer_info, &amp;gc);</span><br><span>=
     assert_string_equal(&quot;&quot;, peer_list);</span><br><span>@@ -211,=
6 +222,13 @@</span><br><span> </span><br><span>     assert_string_equal(bes=
t_cipher, &quot;BF-CBC&quot;);</span><br><span> </span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    /* UV_IV_CIPHERS does not make the client =
a NCP client, its OCC cipher is still used */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    best_cipher =3D ncp_get_best_cipher(serverlis=
tbfcbc, &quot;UV_IV_CIPHERS=3DAES-128-GCM\nIV_BAR=3D7&quot;,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                                  =
    &quot;BF-CBC&quot;, &amp;gc);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_non_null(best_cipher);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_string_equal(best_cipher, &quot;BF-CBC&quot;);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> </span><br=
><span>     best_cipher =3D ncp_get_best_cipher(serverlist, &quot;IV_NCP=3D=
1\nIV_BAR=3D7&quot;, &quot;AES-128-GCM&quot;, &amp;gc);</span><br></pre><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?u=
sp=3Demail">change 2408</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2408?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchse=
t </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div s=
tyle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:n=
one"> Gerrit-Change-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Number: 2408 </div>
<div style=3D"=
display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerri=
t-Owner: Nexory &lt;NexoryOSS@gmail=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;fra=
nk@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: ope=
nvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body><=
/html>
--2Ic17wTxKxs=--


--===============6809103243498451453==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6809103243498451453==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6809103243498451453==--

