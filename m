Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7EAC606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mlw0UQyg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BtBhV2OG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=E/dAe+bv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WBeQ6EJM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mC0WRoESb4Y7lODymcP0iliHGm+DLREZ3q+rQnS/a1c=; b=mlw0UQygzPL8pxm+QTh6g8aSfR
	kAL36fenaLcCBs8hHzl262QY9B2iqCD1IDhQ8i86AqU/ASKcNUj7sJznRoHBn1NYFWzjswYZqSj2h
	HWG5DkEYHN2zUY143xoHTEC8LpWFrNHbSnbmTVwhmeGfsamt/7DjyOlhzYGUdq4QX+jw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYiAt-000000001ym-1slg;
	Wed, 02 Dec 2026 11:06:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYiAr-000000001yf-2JSM
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:06:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bqsk413uRB4oZAugoaQqgrAbW+I7U5DwrdEt6ml1hzc=; b=BtBhV2OGy3u5WBZvE7tP9Kwu1C
 2F6KQnidS40Dq/w3fTj+jFIDIiZv9Q5K3/Vlg/rUW9VND0hkdshBtPQ3qrgWcMOMJDw9kg5XMwNhx
 iu9+BlXg1SoHdiVs7W4VPsJBheOS1DeJhVg5j3GwcVULdDMZ+9Invbp41jEqhXpINHIg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bqsk413uRB4oZAugoaQqgrAbW+I7U5DwrdEt6ml1hzc=; b=E/dAe+bvzaWQyTJNMak+NBzWGp
 1Mod0trq+ykGY/rijf1jfsoJdvaldndfyV5K0sgqFYD1MSSAffTVD86OMznHztzHjBpANdYWmmE0b
 mkLZQHSSf/A+2exvpdyWJrL1c92AEIarLTWABl9B7awmokQyJukvSQT16cPPsy4InuFg=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYiAn-000000001KE-2DkJ for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:06:57 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so111864185e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 03:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796209607; x=1796814407; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bqsk413uRB4oZAugoaQqgrAbW+I7U5DwrdEt6ml1hzc=;
 b=WBeQ6EJMf+MdXWaYi/evf6oqKAbGEerbkJGq6wr+W8zhnvo3dKOz5YMTonYwZsuUbm
 y6wL6EXn9cH5460K5RrwJ2lrKFIHQl1p8ocYZuUge3k5NwlUGa5naZa9zKMweuDgV0hI
 sQBTkTBxKoS3zL4oRuJlXBdgQyKZkwXn8jPQrmIU01Yh36ct143RZA10B6yOTsVNj21E
 B3hcsm4H6ZmhOP32GToe6MTUxXe4nMOHNyNMeQ/W/HgKdRm56B4AbuflAMxMEt7Nyzs2
 WrPO+ihyfMpJD7Ncm74/pf36nId5itLM3f7V6Kflt/0FnPF/yHoVzEk4QXlEoua6ITeV
 7Hnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796209607; x=1796814407;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=bqsk413uRB4oZAugoaQqgrAbW+I7U5DwrdEt6ml1hzc=;
 b=xbPBcfNQrSGg1hbt/GDib6xByhDXLs09gkRtVEGZcNMc2Ez0k9iLPZXEa1LvKh+F2C
 h5VkhErQkN1pp6fUCI4udyuY5/rCQZg+sBmHhfkYcVz9VPuS2FR5K3upguOMWzZV8OhG
 GGmn4D0hWV1KzCgUkFltD7/mKfA/nQ42qeeWnC+x7/GndacoAcTOgkLGMvDNf6gNWUBB
 J3ayxv5e2glR9n5hMUBunoyxJbGzhgVDYboqVKJS1ZKC3BCUKrUMc0PchIZnIgVUhQYW
 8s5Xk/bUWqx5uBkisCGomGnLuXuEnCZR9eClpUdeiGos59Y9iXmjuuqJ03q4mPRCTRsm
 ZP2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErG/5zpi18fF7LFWnaOBqypuO4xPyMR2Xlu6UmdF166urgyyPonmXl625fyP1N/KgEYG3YOBFn6QBRC+I/9P@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+gKlwxg4iqFtBCp5Xmid5kFtH6mSg9o6WCYaACvtr5h9fooLQf
 oFXC0pP3F8savJO4kB+GsLPPwZYdb32N0TKxQ5tfukejuWqx8SB9lwj27j2EQSR+Xbgo0/IvBfD
 rqMHS792jpaql/JQLv+h9FF0U3smtzATovyd+uhRuFKy91S2y+4iu4qKr6/bARgW6FrkU
X-Gm-Gg: AZFdTZek6Pm9MQWP4lhUbPr25hLgX4/n/5ZjOveoFkOAhaHLFx1vgKWf9hBvr0n0U3e
 JI+uD5GWaOPlgW0uMwelHu3N+crswHZcbyUZAcdsQnKj99hb02sFyO1+gF0s/OrhbIwVSyVYGMn
 qLELtR8Zw4m/f5LeUmU3h2S4p+++RQ+5VGRfgEp2a9xfvud+SIvkiWayUuyaTnrXT9qcNKXsEaI
 ZYvDddkJlspZVal6X+oOS/M2tE27+UdnWadHprheWDBmmbMX6xj70zzMxraGEYVmNVOlFNdrJVh
 6k7jjq0SF9Ajghfzkf868uSkxW2FIg8erWlyYyjnKe389MBeSaLOWXrm9mp6i35vUeUAP6E/7aE
 QEUggShhXpxGmmzokQCYd+F94bH48Iw30FQbjkwBkcP+kcI/RcM1dXfcIBSd/RKG12QrSee1znx
 eXZkvfmYHn4WNzxAwWxaQFMcogbC38wYLR/DTYoiRwji901vWiul+TLGVUNQavRA9v+JhSQPcFk
 DyxEOcqtm+m9IxBzAyK4HpOBo6zYNC640paV1GgnhX36DF2f0rhhIgnltsDvBilZCTmHs4koJfK
 vyisOqbdIhAonYDO8dwLwuIz6Qyr8J6Fw7a9wbxo8kIIbwVlZeSjxL+J2gPj/8vjMI5h0glmzpI
 laE11W6Iyc0iOLqB60res+fkKI179FQUNZVriZRAA1CWqYK4SYjo/xFPD9E7nu/7h1KAGwY7Wuk
 npgXTf6jr8Tdjryg==
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id
 5b1f17b1804b1-4bb88813b35mr810926985e9.17.1796209606795; 
 Wed, 02 Dec 2026 03:06:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9846sm1259275265e9.11.2026.12.02.03.06.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:06:46 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 11:06:46 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I5847d602a024044d9109f521de7885d55d28a968
X-Gerrit-Change-Number: 2349
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2349?usp=email>
X-Gerrit-Commit: 87262fe749c61d28bbad4e6e65dba8c9bace4ef6
In-Reply-To: <gerrit.1795675637000.I5847d602a024044d9109f521de7885d55d28a968@gerrit.openvpn.net>
References: <gerrit.1795675637000.I5847d602a024044d9109f521de7885d55d28a968@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Njc1NjM3MDAwLkk1ODQ3ZDYwMmEwMjQwNDRkOTEwOWY1MjFkZTc4ODVkNTVkMjhhOTY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a9c4443efd37f02f9ceb9119e5982806bea4609a-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xYiAn-000000001KE-2DkJ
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Deri Haerudi <abcderyscreenprinting@gmail.com>
Content-Type: multipart/mixed; boundary="===============1720740516892106158=="
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,
	T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1720740516892106158==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="5jJRASkVA8s="; charset=UTF-8

--5jJRASkVA8s=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2349?usp=3Demail )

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




diff --git a/=
src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec
index 1bd6c85=2E=2E8c6fd97 100644=

--- a/src/openvpn/dns=2Ec
+++ b/src/openvpn/dns=2Ec
@@ -591,10 +591,168 @@=

 #define DNS_VARS_MAX_SIZE (64 * 1024)
 
 /**
+ * Check if a dns var name =
equals a given name
+ *
+ * @param  name     variable name, not NUL termina=
ted
+ * @param  size     size of the name in bytes
+ * @param  expected NUL=
 terminated name to compare with
+ *
+ * @return bool to indicate if the na=
mes are equal
+ */
+static bool
+dns_var_name_is(const char *name, size_t s=
ize, const char *expected)
+{
+    return size =3D=3D strlen(expected) && m=
emcmp(name, expected, size) =3D=3D 0;
+}
+
+/**
+ * Check if a dns var name=
 is allowed
+ *
+ * Besides dev and script_type, only names starting with d=
ns_ and made of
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

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerri=
t-Branch: master
Gerrit-Change-Id: I5847d602a024044d9109f521de7885d55d28a96=
8
Gerrit-Change-Number: 2349
Gerrit-PatchSet: 7
Gerrit-Owner: Heiko Hund <h=
eiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Reviewer: Deri Haerudi <abcderyscreenprinting@gmail=2Ec=
om>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC=
: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--5jJRASkVA8s=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2349?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">dns: restrict dns var names and va=
lues in the updown runner<br><br>The updown runner hands the vars it gets f=
rom the unprivileged process<br>to a root script=2E Only accept what openvp=
n itself would send, so that a<br>compromised process cannot affect the scr=
ipt beyond its DNS settings=2E<br><br>Change-Id: I5847d602a024044d9109f521d=
e7885d55d28a968<br>Signed-off-by: Heiko Hund &lt;heiko@ist=2Eeigentlich=2En=
et&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit=
 URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349<br>Message-Id: &lt;20=
261201142316=2E30318-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Ema=
il-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42317=2Ehtml<br=
>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M sr=
c/openvpn/dns=2Ec<br>1 file changed, 162 insertions(+), 3 deletions(-)<br><=
br></pre>
<pre style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;"><span>diff --git a/src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec</span><=
br><span>index 1bd6c85=2E=2E8c6fd97 100644</span><br><span>--- a/src/openvp=
n/dns=2Ec</span><br><span>+++ b/src/openvpn/dns=2Ec</span><br><span>@@ -591=
,10 +591,168 @@</span><br><span> #define DNS_VARS_MAX_SIZE (64 * 1024)</spa=
n><br><span> </span><br><span> /**</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * Check if a dns var name equals a given name</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * @param  name     variable name, not NUL termina=
ted</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param  size =
    size of the name in bytes</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * @param  expected NUL terminated name to compare with</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * @return bool to indicate if the names are e=
qual</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+dns_var_name_is(const char *name, size_=
t size, const char *expected)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    retu=
rn size =3D=3D strlen(expected) &amp;&amp; memcmp(name, expected, size) =3D=
=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * Check if a dns var name is allowed</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * Besides dev and script_type, only names starting with dns_ and=
 made of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * lowercas=
e letters, digits and underscores are allowed=2E dns_vars_file is</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * rejected, since older dns-=
updown scripts source the file it names=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * @param  name     variable name, not NUL terminated</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * @param  size     size of the nam=
e in bytes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return bool to indicat=
e if the name is valid</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+dns_var_name_valid(co=
nst char *name, size_t size)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const=
 char prefix[] =3D &quot;dns_&quot;;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  if (dns_var_name_is(name, size, &quot;dev&quot;) || dns_var_name_is(name,=
 size, &quot;script_type&quot;))</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       return true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    if (dns_var_name_is(name, siz=
e, &quot;dns_vars_file&quot;))</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (size &lt; sizeof(prefix) |=
| strncmp(name, prefix, sizeof(prefix) - 1) !=3D 0)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return false;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (si=
ze_t i =3D 0; i &lt; size; ++i)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      const char c =3D name[i];</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        if (!((c &gt;=3D &#39;a&#39; &amp;&amp; c &lt;=3D &#39;=
z&#39;) || (c &gt;=3D &#39;0&#39; &amp;&amp; c &lt;=3D &#39;9&#39;) || c =
=3D=3D &#39;_&#39;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    return true;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * Check if a dns var value=
 contains only allowed characters</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
Values are domain names, IP addresses, port numbers or keywords, so</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * domain name characters a=
nd colons are allowed=2E A value must not start</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * with a dash, so that it cannot be taken for =
an option=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param  value    vari=
able value, not NUL terminated</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * @param  size     size of the value in bytes</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * @return bool to indicate if the value is valid</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+dns_var_value_valid(const char *value, size_t si=
ze)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (size &gt; 0 &amp;&amp; val=
ue[0] =3D=3D &#39;-&#39;)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0; i &lt; size; +=
+i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        const unsigned char c =
=3D (unsigned char)value[i];</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if (!is_allowed_domain_ascii(c) &amp;&amp; c !=3D &#39;:&#=
39;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            return false;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    return true;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * Check if a dev value contains only all=
owed characters</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Interface names ma=
y contain more than domain name characters, so a few</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * characters without special meaning to =
the shell are allowed as well=2E A</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * slash is only allowed on Haiku, where interface names loo=
k like tun/0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * sin=
ce it would turn the name into a path elsewhere=2E A name must not start</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * with a dash or a do=
t, so that it cannot be taken for an option, a hidden</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * file or a parent directory=2E</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * @param  value    interface name, not NUL t=
erminated</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param =
 size     size of the name in bytes</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* @return bool to indicate if the value is valid</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+dns_var_dev_valid(const char *value, size_t size)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#if defined(TARGET_HAIKU)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    const char extra[] =3D &quot;+@%,=3D/&quot;;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    const char extra[] =3D &quot;+@%,=
=3D&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (size =3D=3D 0 || size &gt;=3D IFN=
AMSIZ || value[0] =3D=3D &#39;-&#39; || value[0] =3D=3D &#39;=2E&#39;)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        return false;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    for (size_t i =3D 0; i &lt; size; ++i)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        const unsigned char c =3D (unsigned char)value[i];</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!is_allow=
ed_domain_ascii(c) &amp;&amp; !memchr(extra, c, sizeof(extra) - 1))</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            return false;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    return true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * Check if a dns var has an allowed name and value</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * @param  name         variable name, n=
ot NUL terminated</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 @param  name_size    size of the name in bytes</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * @param  value        variable value, not NUL=
 terminated</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @para=
m  value_size   size of the value in bytes</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * @return bool to indicate if the var is valid</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+dns_var_valid(const char *name, size_t name_size, const char *val=
ue, size_t value_size)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!dns_va=
r_name_valid(name, name_size))</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (dns_var_name_is(name, name=
_size, &quot;dev&quot;))</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        r=
eturn dns_var_dev_valid(value, value_size);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    retur=
n dns_var_value_valid(value, value_size);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><=
span>  * Add dns vars received by the updown runner to an env set</span><br=
><span>  *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * Every va=
r must be a name=3Dvalue pair=2E If anything is invalid, the vars</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">- * are rejected as a whole=2E</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Every var must be =
a name=3Dvalue pair with a valid name and value=2E If</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * anything is invalid, the vars are reje=
cted as a whole=2E</span><br><span>  *</span><br><span>  * @param  vars    =
 NUL terminated name=3Dvalue strings, modified in place</span><br><span>  *=
 @param  size     size of @p vars in bytes</span><br><span>@@ -617,7 +775,8=
 @@</span><br><span>         const size_t var_size =3D strlen(var);</span><=
br><span>         char *next =3D var + var_size + 1;</span><br><span>      =
   char *eq =3D memchr(var, &#39;=3D&#39;, var_size);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        if (!eq)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        if (!eq</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            || !dns_var_valid(var, (size_t)(eq - v=
ar), eq + 1, var_size - (size_t)(eq - var) - 1))</span><br><span>         {=
</span><br><span>             return false;</span><br><span>         }</spa=
n><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2349?usp=3Demail">change 2349</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2349?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </=
div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I5847d602a024044d9109f521de7885d55d28a=
968 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2349 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 7 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: D=
eri Haerudi &lt;abcderyscreenprinting@gmail=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2E=
org&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;op=
envpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--5jJRASkVA8s=--


--===============1720740516892106158==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1720740516892106158==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1720740516892106158==--

