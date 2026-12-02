Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D016B606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fgSUatxC;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Sj5OtGSB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FgKA810y;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RAJns7cI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tinwiXyi1qFLtVMxeyjAY0on301GCldxqKN5ysLKnoc=; b=fgSUatxCxpjobCwkqZJa8R9zIh
	Ao2VM1xzwvRj6xrK+0ayOodoQlAoy2V3JPFsTStRJMHlWm4Y+q3qPXTdXvG8Tn1nuZBPbi99LbVDy
	ZfIjIv3wfingfmuL+0iNgSmwI5m/1n2DyqFktaJZmh4S1WgQ1iSvk320fEMLm+r/jEoU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYiAp-000000000Oo-3FCl;
	Wed, 02 Dec 2026 11:06:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYiAo-000000000Of-18Vw
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:06:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MyvVePz7bkZGrJWqJXsWYWT4RrFIaMHsEfNs1S/jZSg=; b=Sj5OtGSBaXatHl5ajeAOlgP7Hq
 X2tKUxghOrNVJjDxQtD3XaLgt+wA5x3qdTcfaHhUuZb8XIoYFrGjoacf3MB62++eYEV8eZGD2ew1K
 EIkZidtKWA2vgxobmWuTu2kj+P4X2QNUYaLeKglvDswpjK3rW2jOma9eYT1hlkGp3Zqc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MyvVePz7bkZGrJWqJXsWYWT4RrFIaMHsEfNs1S/jZSg=; b=FgKA810yuYiT/w/at+HokBx+ag
 rvN+poBaY/RaWhIEpcsxZ3InOYWbRskMDZc52SXS03CAP24tB+MW8EOcKPk/Hkdx66EmjWCVpEJy8
 wJfawkdHsggnI0SuqO58P+8dJbM8JGZMkYQYo5pFNBp/XvdN4qH6+RY21mrCr6XarCPM=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYiAm-000000001KA-1MZd for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:06:53 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb606491faso66403525e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 03:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796209606; x=1796814406; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=MyvVePz7bkZGrJWqJXsWYWT4RrFIaMHsEfNs1S/jZSg=;
 b=RAJns7cIl+bTFFpgWkZS3ao9UaMBvgnLCUv1ddpHlkH2ctMP28hWhF2AXPIeGF+z5K
 tdy32Dz/Ex8+RJJF1FO5VhDsZkCQQRc7EuaPsne3/QiN+LfPx4P2Gudg1uM2D4EHzzVc
 ttKTTe683UFp58k/1ZWt44XpZbzbLturyi62XW2tDpcyTbU2xrdX8H9PVVJwZU4Lgjiv
 ZAYGffY4paWh7WMvbop09EYQ4hsVUF4GphQ7PHxiaP0khu6uCfvGIGCmmK/Y0z5RJFT+
 MwqhXkCur31hDR31xwYQyQQoBQuiral2M0V7ns2Mvm113V/Ia618+HeQKPR07zOD/sgi
 UAPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796209606; x=1796814406;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=MyvVePz7bkZGrJWqJXsWYWT4RrFIaMHsEfNs1S/jZSg=;
 b=NUdIHLGesaPdv3u0x2RRnEUqC+1rqWZi9/G6lR3qygulaH0QC2t3tk3TOLLSPlMzaF
 NTnOWlE2du0KRATVmGSOl+6CZsTrbJS+lszx/KtOJRrS4WGBXYTVFW3712E2zrKmsaLf
 LxyxoENWFdRh8uC3lro8WARyg3qhfXR5OnjRaLRXeIgKjODCgxsMpxFnjG1A8ZmUQSc3
 8rpiIZhvDZ3mlIv7QyJo48BzcmEJhhHSqhBdUtBJmvh5PMvSXs41BOEC8TZseIPKe3/9
 YJGbje15E867Qg8QC7VYinD6qZcOhRwlIEEMQutHrKindL2ADKGDvP4VwjTQ3p8+DPtF
 Z1cQ==
X-Gm-Message-State: APuU4Z9u+4Nktk06b+USp6rmll8ymSyDm9RODVypqhPKUZ+YVFByip33
 ZgddljerVxSvovNx7PrL4tGFIPR6TRs3rwGPXAiZZ9IW0v4FvZyoVlMDhfDcZsD7UXRx/FLPubJ
 XNP4F5xyYDqr/EwWbYixfFYFcVOHHQFHsNjaLQt4knmRfW3qc4JH8U1c3J0Fw05otmbSM
X-Gm-Gg: AZFdTZfHhccAhS7zIk0BlPUdJh0Xh0Kb0Nq0GdXnXxP2CF13SMgRvMTq3vsaBJYgpGz
 w8LMoRINlCqSyUK3+jMiv5ONOlDDrBxrbdIHZEMrITxlf8rtFtrONKaShWJWEyKCcKqWEzLIid5
 mUJ8c5mn9ANuhLHV3RyBErPo57NWNw51qFZ+xpe/r1rIHibhvxdoW+HBpnNoFktxVX5upo/PODj
 /NdTe4HcO6QTdtf7+Bn2cMUu37uTYIjCnLMMG+gm0DiS+QnsYNp+11TvwB802tkLv4e7w9gH3q+
 wFTeBQnHiqCiM4HTaqk3TmQxnPUhuWIBwQlM/0Dpbjz12Ry+bGK1qVNpiEVmWMld5ZvHLR6E9lA
 405L3/sebpYuRtK6Z88dZnjUE0fVH6EcFMEZOGxt9Pr33ZR27hmS9R3Zf64TTGuHjg3KhQSqCOe
 bVf6NoSLckhl4PxEqlYh99DjQNcO8emPUc+HmrVfHMwaIvLOaX91kvieYlQcX05nLXIHRKoE9uZ
 e8geYC4GBl39SoYx5dxn9uru4n8nDJumg2x6JO1Fs+elynHOfg+cfCdqnkIpHi36OUFyplADxwK
 wkaYuSPlNg24CkWKvgcWGNW+tZiOczeg0hgYE4T0VVT7jfZ2dmd04w9SqiXyGwSUgDtFwPio7iF
 Edk9JCzeJ5BZXNaT3IMzkRTQLFOYG0BTVG30ZIM2UrN1HwVoojDdYN+Jq/xnAOYDOvIsDTh/nzt
 LYZEO1RfSQRwl5dA==
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id
 5b1f17b1804b1-4bb8882445cmr736372045e9.26.1796209605235; 
 Wed, 02 Dec 2026 03:06:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61e53asm84534327f8f.59.2026.12.02.03.06.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:06:44 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 11:06:44 +0000
To: Deri Haerudi <abcderyscreenprinting@gmail.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I5847d602a024044d9109f521de7885d55d28a968
X-Gerrit-Change-Number: 2349
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2349?usp=email>
X-Gerrit-Commit: 87262fe749c61d28bbad4e6e65dba8c9bace4ef6
In-Reply-To: <gerrit.1795675637000.I5847d602a024044d9109f521de7885d55d28a968@gerrit.openvpn.net>
References: <gerrit.1795675637000.I5847d602a024044d9109f521de7885d55d28a968@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Njc1NjM3MDAwLkk1ODQ3ZDYwMmEwMjQwNDRkOTEwOWY1MjFkZTc4ODVkNTVkMjhhOTY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a9c4443efd37f02f9ceb9119e5982806bea4609a-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYiAm-000000001KA-1MZd
Subject: [Openvpn-devel] [M] Change in openvpn[master]: dns: restrict dns
 var names and values in the updown runner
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, abcderyscreenprinting@gmail.com,
 heiko@ist.eigentlich.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5216798124192181549=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5216798124192181549==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Fgpo5hG5yf0="; charset=UTF-8

--Fgpo5hG5yf0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#7) to the change originally cre=
ated by Heiko Hund=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349?usp=
=3Demail )

The following approvals got outdated and were removed:
Code-Rev=
iew+2 by R=C4=83zvan Cojocaru


Change subject: dns: restrict dns var names=
 and values in the updown runner
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

dns: restrict dns var names and values in the updown ru=
nner

The updown runner hands the vars it gets from the unprivileged proces=
s
to a root script=2E Only accept what openvpn itself would send, so that a=

compromised process cannot affect the script beyond its DNS settings=2E

C=
hange-Id: I5847d602a024044d9109f521de7885d55d28a968
Signed-off-by: Heiko Hu=
nd <heiko@ist=2Eeigentlich=2Enet>
Acked-by: Razvan Cojocaru <razvanc@mailbo=
x=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349
Messag=
e-Id: <20261201142316=2E30318-1-gert@greenie=2Emuc=2Ede>
URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42317=2Eht=
ml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/=
dns=2Ec
1 file changed, 162 insertions(+), 3 deletions(-)


  git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/49/2349/7

diff --git a=
/src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec
index 1bd6c85=2E=2E8c6fd97 10064=
4
--- a/src/openvpn/dns=2Ec
+++ b/src/openvpn/dns=2Ec
@@ -591,10 +591,168 @=
@
 #define DNS_VARS_MAX_SIZE (64 * 1024)
 
 /**
+ * Check if a dns var name=
 equals a given name
+ *
+ * @param  name     variable name, not NUL termin=
ated
+ * @param  size     size of the name in bytes
+ * @param  expected NU=
L terminated name to compare with
+ *
+ * @return bool to indicate if the n=
ames are equal
+ */
+static bool
+dns_var_name_is(const char *name, size_t =
size, const char *expected)
+{
+    return size =3D=3D strlen(expected) && =
memcmp(name, expected, size) =3D=3D 0;
+}
+
+/**
+ * Check if a dns var nam=
e is allowed
+ *
+ * Besides dev and script_type, only names starting with =
dns_ and made of
+ * lowercase letters, digits and underscores are allowed=
=2E dns_vars_file is
+ * rejected, since older dns-updown scripts source th=
e file it names=2E
+ *
+ * @param  name     variable name, not NUL terminat=
ed
+ * @param  size     size of the name in bytes
+ *
+ * @return bool to i=
ndicate if the name is valid
+ */
+static bool
+dns_var_name_valid(const ch=
ar *name, size_t size)
+{
+    const char prefix[] =3D "dns_";
+
+    if (d=
ns_var_name_is(name, size, "dev") || dns_var_name_is(name, size, "script_ty=
pe"))
+    {
+        return true;
+    }
+
+    if (dns_var_name_is(name, =
size, "dns_vars_file"))
+    {
+        return false;
+    }
+
+    if (siz=
e < sizeof(prefix) || strncmp(name, prefix, sizeof(prefix) - 1) !=3D 0)
+  =
  {
+        return false;
+    }
+
+    for (size_t i =3D 0; i < size; ++i=
)
+    {
+        const char c =3D name[i];
+        if (!((c >=3D 'a' && c=
 <=3D 'z') || (c >=3D '0' && c <=3D '9') || c =3D=3D '_'))
+        {
+    =
        return false;
+        }
+    }
+
+    return true;
+}
+
+/**
+ * C=
heck if a dns var value contains only allowed characters
+ *
+ * Values are=
 domain names, IP addresses, port numbers or keywords, so
+ * domain name c=
haracters and colons are allowed=2E A value must not start
+ * with a dash,=
 so that it cannot be taken for an option=2E
+ *
+ * @param  value    varia=
ble value, not NUL terminated
+ * @param  size     size of the value in byt=
es
+ *
+ * @return bool to indicate if the value is valid
+ */
+static bool=

+dns_var_value_valid(const char *value, size_t size)
+{
+    if (size > 0 =
&& value[0] =3D=3D '-')
+    {
+        return false;
+    }
+
+    for (si=
ze_t i =3D 0; i < size; ++i)
+    {
+        const unsigned char c =3D (uns=
igned char)value[i];
+        if (!is_allowed_domain_ascii(c) && c !=3D ':'=
)
+        {
+            return false;
+        }
+    }
+
+    return tru=
e;
+}
+
+/**
+ * Check if a dev value contains only allowed characters
+ *
=
+ * Interface names may contain more than domain name characters, so a few
=
+ * characters without special meaning to the shell are allowed as well=2E =
A
+ * slash is only allowed on Haiku, where interface names look like tun/0=
,
+ * since it would turn the name into a path elsewhere=2E A name must not=
 start
+ * with a dash or a dot, so that it cannot be taken for an option, =
a hidden
+ * file or a parent directory=2E
+ *
+ * @param  value    interfa=
ce name, not NUL terminated
+ * @param  size     size of the name in bytes
=
+ *
+ * @return bool to indicate if the value is valid
+ */
+static bool
+d=
ns_var_dev_valid(const char *value, size_t size)
+{
+#if defined(TARGET_HAI=
KU)
+    const char extra[] =3D "+@%,=3D/";
+#else
+    const char extra[] =
=3D "+@%,=3D";
+#endif
+
+    if (size =3D=3D 0 || size >=3D IFNAMSIZ || va=
lue[0] =3D=3D '-' || value[0] =3D=3D '=2E')
+    {
+        return false;
+=
    }
+
+    for (size_t i =3D 0; i < size; ++i)
+    {
+        const unsi=
gned char c =3D (unsigned char)value[i];
+        if (!is_allowed_domain_as=
cii(c) && !memchr(extra, c, sizeof(extra) - 1))
+        {
+            ret=
urn false;
+        }
+    }
+
+    return true;
+}
+
+/**
+ * Check if a d=
ns var has an allowed name and value
+ *
+ * @param  name         variable =
name, not NUL terminated
+ * @param  name_size    size of the name in bytes=

+ * @param  value        variable value, not NUL terminated
+ * @param  va=
lue_size   size of the value in bytes
+ *
+ * @return bool to indicate if t=
he var is valid
+ */
+static bool
+dns_var_valid(const char *name, size_t n=
ame_size, const char *value, size_t value_size)
+{
+    if (!dns_var_name_v=
alid(name, name_size))
+    {
+        return false;
+    }
+
+    if (dns_=
var_name_is(name, name_size, "dev"))
+    {
+        return dns_var_dev_val=
id(value, value_size);
+    }
+
+    return dns_var_value_valid(value, valu=
e_size);
+}
+
+/**
  * Add dns vars received by the updown runner to an env=
 set
  *
- * Every var must be a name=3Dvalue pair=2E If anything is invali=
d, the vars
- * are rejected as a whole=2E
+ * Every var must be a name=3Dv=
alue pair with a valid name and value=2E If
+ * anything is invalid, the va=
rs are rejected as a whole=2E
  *
  * @param  vars     NUL terminated name=
=3Dvalue strings, modified in place
  * @param  size     size of @p vars in=
 bytes
@@ -617,7 +775,8 @@
         const size_t var_size =3D strlen(var);
=
         char *next =3D var + var_size + 1;
         char *eq =3D memchr(va=
r, '=3D', var_size);
-        if (!eq)
+        if (!eq
+            || !dn=
s_var_valid(var, (size_t)(eq - var), eq + 1, var_size - (size_t)(eq - var) =
- 1))
         {
             return false;
         }

-- 
To view, visit =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349?usp=3Demail
To unsubscribe,=
 or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
=
Gerrit-Branch: master
Gerrit-Change-Id: I5847d602a024044d9109f521de7885d55d=
28a968
Gerrit-Change-Number: 2349
Gerrit-PatchSet: 7
Gerrit-Owner: Heiko Hu=
nd <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-Reviewer: Deri Haerudi <abcderyscreenprinting@gmai=
l=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--Fgpo5hG5yf0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #7</strong> to the change originally created by Heik=
o Hund=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349?=
usp=3Demail">View Change</a></p><p>The following approvals got outdated and=
 were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=3D"block=
s" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">dns: =
restrict dns var names and values in the updown runner<br><br>The updown ru=
nner hands the vars it gets from the unprivileged process<br>to a root scri=
pt=2E Only accept what openvpn itself would send, so that a<br>compromised =
process cannot affect the script beyond its DNS settings=2E<br><br>Change-I=
d: I5847d602a024044d9109f521de7885d55d28a968<br>Signed-off-by: Heiko Hund &=
lt;heiko@ist=2Eeigentlich=2Enet&gt;<br>Acked-by: Razvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2349<br>Message-Id: &lt;20261201142316=2E30318-1-gert@greenie=2Emuc=2Ede=
&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcef=
orge=2Enet/msg42317=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=
=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/dns=2Ec<br>1 file changed, 162 inse=
rtions(+), 3 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-=
family: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/49/2349/7</pre><pre style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/=
src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec</span><br><span>index 1bd6c85=2E=
=2E8c6fd97 100644</span><br><span>--- a/src/openvpn/dns=2Ec</span><br><span=
>+++ b/src/openvpn/dns=2Ec</span><br><span>@@ -591,10 +591,168 @@</span><br=
><span> #define DNS_VARS_MAX_SIZE (64 * 1024)</span><br><span> </span><br><=
span> /**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Check i=
f a dns var name equals a given name</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * @param  name     variable name, not NUL terminated</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @param  size     size of the name in b=
ytes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param  expe=
cted NUL terminated name to compare with</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * @return bool to indicate if the names are equal</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+dns_var_name_is(const char *name, size_t size, const char *expec=
ted)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    return size =3D=3D strlen(exp=
ected) &amp;&amp; memcmp(name, expected, size) =3D=3D 0;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Check if a dn=
s var name is allowed</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Besides dev =
and script_type, only names starting with dns_ and made of</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * lowercase letters, digits and und=
erscores are allowed=2E dns_vars_file is</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * rejected, since older dns-updown scripts source the=
 file it names=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param  name    =
 variable name, not NUL terminated</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * @param  size     size of the name in bytes</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * @return bool to indicate if the name is valid</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+dns_var_name_valid(const char *name, size_t si=
ze)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    const char prefix[] =3D &quot;=
dns_&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (dns_var_name_is(nam=
e, size, &quot;dev&quot;) || dns_var_name_is(name, size, &quot;script_type&=
quot;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        return true;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (dns_var_name_is(name, size, &quot;dns_vars_file&qu=
ot;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        return false;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    if (size &lt; sizeof(prefix) || strncmp(name, prefix, s=
izeof(prefix) - 1) !=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0; i &lt; size; =
++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        const char c =3D name=
[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!((=
c &gt;=3D &#39;a&#39; &amp;&amp; c &lt;=3D &#39;z&#39;) || (c &gt;=3D &#39;=
0&#39; &amp;&amp; c &lt;=3D &#39;9&#39;) || c =3D=3D &#39;_&#39;))</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            return false;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    return true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * Check if a dns var value contains only allowed chara=
cters</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * Values are domain names, IP =
addresses, port numbers or keywords, so</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * domain name characters and colons are allowed=2E A v=
alue must not start</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * with a dash, so that it cannot be taken for an option=2E</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * @param  value    variable value, not NUL terminat=
ed</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param  size  =
   size of the value in bytes</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @ret=
urn bool to indicate if the value is valid</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+static bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+d=
ns_var_value_valid(const char *value, size_t size)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (size &gt; 0 &amp;&amp; value[0] =3D=3D &#39;-&#39;)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        return false;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    for (size_t i =3D 0; i &lt; size; ++i)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        const unsigned char c =3D (unsigned char)value[i];=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!is_all=
owed_domain_ascii(c) &amp;&amp; c !=3D &#39;:&#39;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            return false;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return tr=
ue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * Check if a dev value contains only allowed characters</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * Interface names may contain more than domain n=
ame characters, so a few</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * characters without special meaning to the shell are allowed as well=
=2E A</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * slash is on=
ly allowed on Haiku, where interface names look like tun/0,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * since it would turn the name int=
o a path elsewhere=2E A name must not start</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * with a dash or a dot, so that it cannot be taken=
 for an option, a hidden</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * file or a parent directory=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * @param  value    interface name, not NUL terminated</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * @param  size     size of the name in=
 bytes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * @return bool to indicate if=
 the value is valid</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+dns_var_dev_valid(const =
char *value, size_t size)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(=
TARGET_HAIKU)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    co=
nst char extra[] =3D &quot;+@%,=3D/&quot;;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    const char extra[] =3D &quot;+@%,=3D&quot;;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    if (size =3D=3D 0 || size &gt;=3D IFNAMSIZ || value[0] =3D=3D &#39=
;-&#39; || value[0] =3D=3D &#39;=2E&#39;)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        return false;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0=
; i &lt; size; ++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const =
unsigned char c =3D (unsigned char)value[i];</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        if (!is_allowed_domain_ascii(c) &amp;&amp;=
 !memchr(extra, c, sizeof(extra) - 1))</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            return false;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    return true;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Check =
if a dns var has an allowed name and value</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * @param  name         variable name, not NUL terminated</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * @param  name_size    size of=
 the name in bytes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* @param  value        variable value, not NUL terminated</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * @param  value_size   size of the v=
alue in bytes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return bool to indi=
cate if the var is valid</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+dns_var_valid(const=
 char *name, size_t name_size, const char *value, size_t value_size)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    if (!dns_var_name_valid(name, name_size)=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        return false;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (dns_var_name_is(name, name_size, &quot;dev&quot;))</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        return dns_var_dev_valid(value=
, value_size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    return dns_var_value_valid(value, =
value_size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+/**</span><br><span>  * Add dns vars receive=
d by the updown runner to an env set</span><br><span>  *</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">- * Every var must be a name=3Dvalue pair=
=2E If anything is invalid, the vars</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">- * are rejected as a whole=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * Every var must be a name=3Dvalue pair with a va=
lid name and value=2E If</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * anything is invalid, the vars are rejected as a whole=2E</span><br>=
<span>  *</span><br><span>  * @param  vars     NUL terminated name=3Dvalue =
strings, modified in place</span><br><span>  * @param  size     size of @p =
vars in bytes</span><br><span>@@ -617,7 +775,8 @@</span><br><span>         =
const size_t var_size =3D strlen(var);</span><br><span>         char *next =
=3D var + var_size + 1;</span><br><span>         char *eq =3D memchr(var, &=
#39;=3D&#39;, var_size);</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        if (!eq)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        if (!eq</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        || !dns_var_valid(var, (size_t)(eq - var), eq + 1, var_size - (size=
_t)(eq - var) - 1))</span><br><span>         {</span><br><span>            =
 return false;</span><br><span>         }</span><br></pre><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349?usp=3Demail">ch=
ange 2349</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: I5847d602a024044d9109f521de7885d55d28a968 </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 2349 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 7 </div>
<div style=3D"display:none"> Gerrit-Owner: Heik=
o Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Deri Haerudi &lt;abcderyscr=
eenprinting@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>

</body></html>
--Fgpo5hG5yf0=--


--===============5216798124192181549==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5216798124192181549==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5216798124192181549==--

