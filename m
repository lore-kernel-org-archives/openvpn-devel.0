Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B993606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 18:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=d9Yyddg6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=L5GoLa9E;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fswy5r7z;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LmpEHbM5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=tnpzaIxVFaN50vTB9P62pA24ejsB9zqplGdFZBrQH0I=; b=d9Yyddg6kLdSBDF94c200BqBSb
	j4MSyav3hlmYhrPlUY2QNw44w4LW4Ggf+odRAIZGCb/MICmVdo1+KtLNXDW7Ziv3/kYPPT5cpgGIP
	oIS03e6UzZMsWkXs6ZX+lzRytS6cMQ8udHCLRkkhjfxbldLOCN7x5W4sj3wQtaCJs41g=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaGvn-000000003T3-0pSw;
	Sun, 06 Dec 2026 18:25:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaGvl-000000003Sx-3cEC
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:25:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2V2peq5WfbInhfPReKwjk6Qi6KmJTyy/1YZn+7jwR1o=; b=L5GoLa9EGEmaXw0UeTSLVrlOyo
 QOKaBC8VS9/GxxACnkZJLX7rHrpCmWOO6wl+60lInGSU0HN433x2tnrez+7nE8dkJct6GCHSISGD7
 S5Qk1P5Kl+aqUwljhvnDnu3crwGsMXTIrja6jqPTsJXGMv3RQNQQLcwaeMX6eg0+rUl0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2V2peq5WfbInhfPReKwjk6Qi6KmJTyy/1YZn+7jwR1o=; b=fswy5r7zetH333OynnqrTaiVgM
 yXBHDKK+6WzARKjoTjEd+uy2DOVkfCnvQvvEuclWVT06Ta8OdJzfVE1dqABAt31QxS6BtXKyn24Uq
 o70l3LbmIUMGNa29okXkhDjVgAoQ5gWkpC2a7TSv0JPLO1xzZ0dNXsZ8Nc+RgyF+GJeQ=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaGvl-000000003YM-0cuP for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:25:49 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so17038455e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 10:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796581542; x=1797186342; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2V2peq5WfbInhfPReKwjk6Qi6KmJTyy/1YZn+7jwR1o=;
 b=LmpEHbM5pBGDjYTQUsFHLOz9wbYLDheY0kKfk6uxkXSvMEwDT1QL5D2b/lI/UU3nod
 hLyQmbNKhk03u072/+fhl5UbMFaWtceBKPakS4xlIE0uBTZDmoua2hAFeVnkZLY2YzGS
 OIkT0rvvhTagO/xmDiO27PTiDxuhMQdChVOvFjLIAj0VvnNSiye8lmJimKwvRgVrFO8V
 IxdmBtPhrEPE4wVeD78MzPCfKyS5VXflq2SaRs4gZZgTp/5rOm7pSSRyCueINTg1Aqvw
 nll7BVwcR6Qz2kr7Gel+fPVE4YGewYDM3uaByHrx/7vK/PqCZkSobV6X1d38f8HrCBKS
 ZX2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796581542; x=1797186342;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2V2peq5WfbInhfPReKwjk6Qi6KmJTyy/1YZn+7jwR1o=;
 b=oqb5PS5vVjmKkOZ2s3qOa4U8wl3Iy9n45JBBbnN9rRVGeFKmN40lOJ48ZFc6CfeY1A
 +Hk5H3GDyOoisQ2szeCIJYFfi0a1J6yD2zZIFr+vkhS2X0iGm1lW+zaLv+4ARSVnLgrN
 TqkVzhzVsG5OiR8RbJaMYjardZH9oNhRSyy5Vh3HnIPhGzqvHmKBfgGiU79Iu3mqerIV
 P2QFw9RON9qR5cDi60+dXhCC0EOiOgJlJgt0aHPTN01VeX34UYwKGNhOepP1yy8rmt34
 Dx+/7menj9XPPR5OSNrKoc/64PASqekKssdxHJRPEDPTSTJruQHa8v/2NnXAL8VHgBVE
 dNCg==
X-Gm-Message-State: APuU4Z9dz+2sFistzBcZ5XcclSp334zzff8cVSXH6uAf7UEL2LavsNz2
 Hj1nEz/+ppBce8HgxxP2/1UJM1uVufybyy7qT7wnh6RjNCfKtLtarF6A40kJvRrQefrZw6ntG6O
 pJOM6JqjIn9tNafhZT/uo8N1FV6m58OWc16wcwRZwCSxyWpqJXpafOxSDONhXPYa0LYwr1YYbHS
 KJXPxV1A==
X-Gm-Gg: AZFdTZdT+gDZmcP3lDwmMpRHC8SdblARZzd8biJWo3EGbCBXZJ/WXq433cKSmyWdfXi
 Grnnvv3/hBk8OR+pnKDKNAjXlovoq5fTO3BwWRz5p0mybgmjIMJSL2N29Lad1K0ptnRZ7L4pO9e
 N6SFrL/VQ8+K9FGtCdv9mOIsZta+eye8NWrvkwZ0Dm7kV4XnKGbBHFq8kkt/RtJ98mL59XhhTUn
 dIYU9SU/8ZJKdxzBUZBLhKBSR7GSq3Lz8NaoTW0HH7NzfkkMFFkIm8K26slSLBNXTiJQCfvo5G9
 pBd/HasBLvh5jLavZ1s/FpPwW+KGee4IsBkX1FL2I7jt8mRii4oCz7RripXJjeGj7GcNvql4JX6
 KTobPv0mU/dj1+Xbqaucd+dVMxDOoywcNFJDw8RvunNFk5R7DMZU6q2WZM+Du2GKlZvOfZs+doW
 O+LDHmTShhktC1GvuxNZ07jXHkas9CjYeb1fW4Xat5pGtrdXwzXP7YzXbzEGK9A3I2IfBjEA0WC
 2uZaWDq7JN2kSpQyhT6jen3n9yXDN54m9C+EGZXBwiNRLM6AZ0OO3gLEoZnriLNd8Ig8ykF49mq
 ODsk8kLaGVY+J5YWmhsaX0Rh1c9TFsK5r8iCyPXBl8LKcNfZInXPr8rObAwVo076tgf8QCN3xTH
 e+TLWpfbtvVLx/ivXlNIL9RE7KdzXN7XpmhfqilmWn9UeUlBgk8tpgv+/jtsLl6W2/YSYdj2Osh
 DF770+zuxniDoGdA==
X-Received: by 2002:a05:600c:4746:b0:4bb:d24b:91da with SMTP id
 5b1f17b1804b1-4bbeb8f8a2emr173209505e9.33.1796581542353; 
 Sun, 06 Dec 2026 10:25:42 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174fe6fc7sm20572668f8f.57.2026.12.06.10.25.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 10:25:42 -0800 (PST)
X-Google-Original-From: "Pouria Mousavizadeh Tehrani (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 18:25:41 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb34
X-Gerrit-Change-Number: 2411
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2411?usp=email>
X-Gerrit-Commit: 9510d4e2d7dcb1e0bc90105420f54f77b0229b98
References: <gerrit.1796581540000.I6ec47cdccada46e7886632fdd5ae23d0bab0fb34@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTgxNTQwMDAwLkk2ZWM0N2NkY2NhZGE0NmU3ODg2NjMyZmRkNWFlMjNkMGJhYjBmYjM0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <166d3284ea3eb794b364c636df325bc3a855e608-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaGvl-000000003YM-0cuP
Subject: [Openvpn-devel] [S] Change in openvpn[master]: [PATCH] metric:
 Enable support for route metric on FreeBSD
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Pouria Mousavizadeh Tehrani \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: pouria@freebsd.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Pouria Mousavizadeh Tehrani \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3640948529629178513=="
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3640948529629178513==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="RWsx+657Luo="; charset=UTF-8

--RWsx+657Luo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2411?usp=3Demail

to review the following change=2E
=


Change subject: [PATCH] metric: Enable support for route metric on FreeBS=
D
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

[PATCH] me=
tric: Enable support for route metric on FreeBSD

The route metric has been=
 available since FreeBSD version 1600019=2E

Change-Id: I6ec47cdccada46e788=
6632fdd5ae23d0bab0fb34
---
M src/openvpn/networking_freebsd=2Ec
1 file chan=
ged, 12 insertions(+), 0 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/11/2411/1

diff --git a/src/openvpn/netwo=
rking_freebsd=2Ec b/src/openvpn/networking_freebsd=2Ec
index 1727bb5=2E=2E4=
224b6e 100644
--- a/src/openvpn/networking_freebsd=2Ec
+++ b/src/openvpn/ne=
tworking_freebsd=2Ec
@@ -6,6 +6,11 @@
 #include "run_command=2Eh"
 #include=
 "networking=2Eh"
 
+#ifdef TARGET_FREEBSD
+#include <sys/param=2Eh>
+#incl=
ude <net/route=2Eh>
+#endif
+
 #if defined(TARGET_FREEBSD) || defined(TARGE=
T_DRAGONFLY)
 
 static int
@@ -39,6 +44,10 @@
     {
         argv_printf_c=
at(&argv, "-fib %d", table);
     }
+#if __FreeBSD_version >=3D 1600019
+  =
  /* Without a metric, route delete matches with any metric=2E */
+    argv=
_printf_cat(&argv, "-metric %d", metric > 0 ? metric : RT_DEFAULT_METRIC);
=
+#endif
 #endif
 
     argv_msg(D_ROUTE, &argv);
@@ -82,6 +91,9 @@
     {
 =
        argv_printf_cat(&argv, "-fib %d", table);
     }
+#if __FreeBSD_ver=
sion >=3D 1600019
+    argv_printf_cat(&argv, "-metric %d", metric > 0 ? me=
tric : RT_DEFAULT_METRIC);
+#endif
 #endif
 
     argv_msg(D_ROUTE, &argv);=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2411?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerri=
t-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I6ec47cdccada46e=
7886632fdd5ae23d0bab0fb34
Gerrit-Change-Number: 2411
Gerrit-PatchSet: 1
Ger=
rit-Owner: Pouria Mousavizadeh Tehrani <pouria@freebsd=2Eorg>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <ope=
nvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-=
openvpn@rfc2549=2Eorg>

--RWsx+657Luo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Pouria Mousavizadeh Tehrani w=
ould like Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2411?usp=3Demail">View C=
hange</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospac=
e; white-space: pre-wrap;">[PATCH] metric: Enable support for route metric =
on FreeBSD<br><br>The route metric has been available since FreeBSD version=
 1600019=2E<br><br>Change-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb34<br>=
---<br>M src/openvpn/networking_freebsd=2Ec<br>1 file changed, 12 insertion=
s(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-famil=
y: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eope=
nvpn=2Enet:29418/openvpn refs/changes/11/2411/1</pre><pre style=3D"font-fam=
ily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/op=
envpn/networking_freebsd=2Ec b/src/openvpn/networking_freebsd=2Ec</span><br=
><span>index 1727bb5=2E=2E4224b6e 100644</span><br><span>--- a/src/openvpn/=
networking_freebsd=2Ec</span><br><span>+++ b/src/openvpn/networking_freebsd=
=2Ec</span><br><span>@@ -6,6 +6,11 @@</span><br><span> #include &quot;run_c=
ommand=2Eh&quot;</span><br><span> #include &quot;networking=2Eh&quot;</span=
><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef =
TARGET_FREEBSD</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#incl=
ude &lt;sys/param=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#include &lt;net/route=2Eh&gt;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span> #if defined(TARGET_FREEBSD) || defined(TARGET_DRAGONF=
LY)</span><br><span> </span><br><span> static int</span><br><span>@@ -39,6 =
+44,10 @@</span><br><span>     {</span><br><span>         argv_printf_cat(&=
amp;argv, &quot;-fib %d&quot;, table);</span><br><span>     }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#if __FreeBSD_version &gt;=3D 160=
0019</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Without =
a metric, route delete matches with any metric=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    argv_printf_cat(&amp;argv, &quot;-met=
ric %d&quot;, metric &gt; 0 ? metric : RT_DEFAULT_METRIC);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span> #endif</span=
><br><span> </span><br><span>     argv_msg(D_ROUTE, &amp;argv);</span><br><=
span>@@ -82,6 +91,9 @@</span><br><span>     {</span><br><span>         argv=
_printf_cat(&amp;argv, &quot;-fib %d&quot;, table);</span><br><span>     }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if __FreeBSD_versio=
n &gt;=3D 1600019</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  argv_printf_cat(&amp;argv, &quot;-metric %d&quot;, metric &gt; 0 ? metric=
 : RT_DEFAULT_METRIC);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#endif</span><br><span> #endif</span><br><span> </span><br><span>     ar=
gv_msg(D_ROUTE, &amp;argv);</span><br></pre><p>To view, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2411?usp=3Demail">change 2411</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2411?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I6ec=
47cdccada46e7886632fdd5ae23d0bab0fb34 </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2411 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Pouria Mousavizadeh=
 Tehrani &lt;pouria@freebsd=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--RWsx+657Luo=--


--===============3640948529629178513==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3640948529629178513==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3640948529629178513==--

