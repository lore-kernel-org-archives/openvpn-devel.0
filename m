Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2210606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BwU0Phrq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WdxizzOC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TuWq5T7x;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=F9czyvEG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UQwYfvLPlUbauUqJ5e6QYQlWMbty3MKW786aAYd4O08=; b=BwU0PhrqpwpvYnUJXN5L78ykam
	kiIkc8+pkO2oXJ+PzrVV2IggbEDHXJe+QHcmb6O3JLK4wmwtVU59Z6qFKzye0NikHrI1oBPq1zLIT
	cyiln9uAlsjyzyUDX6h1sATMrQuYWxBp7vrK4FmX0sm9bY7kNV2eLgwyN+mdIPLz/5Ms=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY8o5-000000005TZ-2ux6;
	Mon, 30 Nov 2026 21:21:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY8o4-000000005TS-1mpq
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 21:21:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uFgUxQQ4ZXyPcDwXlbwXnDNsVEAQBMdwZD15MZCdti4=; b=WdxizzOCtRBsJDsHnI5QH6xiSq
 O11EdsnQB/dHQrV5DobU8wKqBMllcTC9Y7LRfuL3Budhd0QZWUV1qOQsC8AeZMDKAEOkpR6MW9Yu3
 iQTEJkgmmveqvJAbbMvWPdIaof7zonZE2tu2LEJWUgbYCNYwSlP6Zgw/MS9zOd5iUArE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uFgUxQQ4ZXyPcDwXlbwXnDNsVEAQBMdwZD15MZCdti4=; b=TuWq5T7xjchlA97QMOVLgEZhel
 8ROicNbrTkaT16EqOKPiJZAaPXOw70dU4gshL1o2uvShGePPvtKjQ3Ai+7nBmewRdUs+Uz2cw0Kov
 fAZkv3xWkbXa48WjPona14uqVssWNcIHTLqmZa4cBt2MGzKpCCf4PodQhzsT6oZnAEdI=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY8o2-0000000008O-0J9Q for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 21:21:03 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so51459015e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 13:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796073655; x=1796678455; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uFgUxQQ4ZXyPcDwXlbwXnDNsVEAQBMdwZD15MZCdti4=;
 b=F9czyvEGerSeGac9VVKDId+BxmWQ4XSwoqpDl8FVb7gYzdB2POuq9no3wxsX6LBGWG
 +k2H8vrWqHVLzZ8JRXFgSZRjVmA1ZVm5bNEljjjNM9W5YT/Uvnoykx9ibrXmqvQgWcJD
 QTGUFRM0i57/afd9gXzwk0d0mvPiSLMZybgxZFota8eEvLqeWBmgBCD4+cVQCPxSPnCT
 QiiKcK0Jycd3ZRbVdNFhrctLp8RSkh+5Y25kbZt5XXwlsrM/9UYBV/FgRiqioTS3fMto
 RXJnzjO5162BVF5XjnDCrlUeMrjPMsoboYlqfKyWbjXkNgd0+BPlZIDGbcO51lkBtQJ3
 kqCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796073655; x=1796678455;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=uFgUxQQ4ZXyPcDwXlbwXnDNsVEAQBMdwZD15MZCdti4=;
 b=QXtGxiUNF6RJXOKaosV6N9I/hz5sd1h2M+tfuvUXVLTDbjY8WTJDAfrvCocEmTAlba
 yrNkiGQgKQVHDGEZweTpwMT+ObB3YmArHgCJMLbdvhiPPQ4c/A/oNsMOqVHztUDdwWRs
 tNAlsTk6fFuidHZmOG5pG7qlj4sgemIMpFFZUGR06dVE08I/pIGCAISUNtaDxW8ZLOUb
 S4qtbBSu6dRwiA+MJ4mnJchJpa9bCw8HkGpaBpl9cpm6dr7rmvNfushM62LZcWlRmvZT
 u7INsFYcE3PxdiTdornUeMw6qsd7/G1cqstkVKqSgLfoZNmIDVBuFY6Wa5kl2T3MvlU7
 vLMQ==
X-Gm-Message-State: APuU4Z+xaes+jBXTXL3B+i/FAmwY+eRdB6A16tqEVL5mMmtApExga/G5
 HmAYmx4I3miXF6yRJdtzUQFR6nWLGN1cX4ZpjRDwJTbA5iWV3q4N20l3lHZZD/JSxfUzbsUI9h8
 I9DEtaIFh7I6/ddwJEcEgq7y34krFqG6YQr2oiFXC6iNqKclHrbAaH4ZzCM9VpxJWvahn
X-Gm-Gg: AZFdTZfVAIcbEVz7OfsRNuQql9f9UujKhUYiSkaSNe0dhu2+ZkLGGtYXaFPxnzTevsm
 X0sNDDbluOnZO5K19Si1Vue1xXGjT4PcYf+UhZRHTi4eYTxZgPZAyasCMLgN0qEU9+hH+CiHnXr
 PNDdRk8H3m1TkfPAur25MW/uw6I8y1cUXls0XaEhVaa5iHb/4m5BOWgVLzioOCdA0Of3mkqzHfB
 E8zFJhS821YzdqSRVsX1oRRVL/hE9x9j7BomIy1FRLgo5r0LvGQzYqhzO5Hf1ZKNGg0F66FEUXU
 WKuM8Ve8HIR73aNt7eM6gwBmcqOFeBaDh5V49f6Ah9hdnFlLlKRfYMbAezXIznrHQaEpsolO7Iq
 RiW/gnEJeBPqJaZdT7IGEXj5reRIpWECNJGCnPgY2m6HvvUzr1u6S9uxh3PNEbW08feCNFGZfnP
 GxWpwnL3Kpf6JitOcZSaJVWDUW3SixRjFAgb48CEdRNMTbApCkRPIz57zEfZPmdlwi9H84DhIsX
 XxVkjsgpu4bqMFWADXI/M+CJYVYXtB/FKI1+3NWGNPY5Nl4hH7P9UaZjveThj1jgeRD2KuKpwnH
 hdVElGbZ2ts3Sut3jaxoME4Wzf9qkA533wFUcvPQo6xWpCl1J3xTRYo2c8+sW6q+3wJkgeg6d10
 aQwzS97/YoDuHiWILmzBj26H4CCQKBvTBPNxDL1/zWlwn83vDLmj+/ZL2CImoPvNv9tklX2OIwW
 dAKT4VJi8OHpPki+Y=
X-Received: by 2002:a05:600c:4e16:b0:4bb:69b2:d3df with SMTP id
 5b1f17b1804b1-4bb88813024mr703745675e9.25.1796073655294; 
 Mon, 30 Nov 2026 13:20:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f204sm83645386f8f.21.2026.11.30.13.20.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:20:54 -0800 (PST)
X-Google-Original-From: "Heiko Hund (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 21:20:53 +0000
To: Deri Haerudi <abcderyscreenprinting@gmail.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I5847d602a024044d9109f521de7885d55d28a968
X-Gerrit-Change-Number: 2349
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2349?usp=email>
X-Gerrit-Commit: 2c7a29678dda2b4d3d91415d2635c007b2cd2a44
In-Reply-To: <gerrit.1795675637000.I5847d602a024044d9109f521de7885d55d28a968@gerrit.openvpn.net>
References: <gerrit.1795675637000.I5847d602a024044d9109f521de7885d55d28a968@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Njc1NjM3MDAwLkk1ODQ3ZDYwMmEwMjQwNDRkOTEwOWY1MjFkZTc4ODVkNTVkMjhhOTY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <282ae40a4e2c3b73eff3229c6919fedc9bf064a5-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY8o2-0000000008O-0J9Q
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
From: "Heiko Hund \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: heiko@ist.eigentlich.net, arne-openvpn@rfc2549.org,
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net,
 abcderyscreenprinting@gmail.com
Cc: "Heiko Hund \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0117074130657215828=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0117074130657215828==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="jWqF/44E0E8="; charset=UTF-8

--jWqF/44E0E8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Deri Haerudi, Heiko Hun=
d, R=C4=83zvan Cojocaru=2E

Hello Arne Schwabe, Deri Haerudi, R=C4=83zvan C=
ojocaru, 

I'd like you to reexamine a change=2E Please visit

    https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349?usp=3Demail

to look at the new pat=
ch set (#6)=2E


Change subject: dns: restrict dns var names and values in =
the updown runner
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

dns: restrict dns var names and values in the updown runner

The updow=
n runner hands the vars it gets from the unprivileged process
to a root scr=
ipt=2E Only accept what openvpn itself would send, so that a
compromised pr=
ocess cannot affect the script beyond its DNS settings=2E

Change-Id: I5847=
d602a024044d9109f521de7885d55d28a968
Signed-off-by: Heiko Hund <heiko@ist=
=2Eeigentlich=2Enet>
---
M src/openvpn/dns=2Ec
1 file changed, 162 insertio=
ns(+), 3 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/49/2349/6

diff --git a/src/openvpn/dns=2Ec b/src/openvpn/d=
ns=2Ec
index 1bd6c85=2E=2E8c6fd97 100644
--- a/src/openvpn/dns=2Ec
+++ b/sr=
c/openvpn/dns=2Ec
@@ -591,10 +591,168 @@
 #define DNS_VARS_MAX_SIZE (64 * 1=
024)
 
 /**
+ * Check if a dns var name equals a given name
+ *
+ * @param =
 name     variable name, not NUL terminated
+ * @param  size     size of th=
e name in bytes
+ * @param  expected NUL terminated name to compare with
+ =
*
+ * @return bool to indicate if the names are equal
+ */
+static bool
+dn=
s_var_name_is(const char *name, size_t size, const char *expected)
+{
+    =
return size =3D=3D strlen(expected) && memcmp(name, expected, size) =3D=3D =
0;
+}
+
+/**
+ * Check if a dns var name is allowed
+ *
+ * Besides dev and=
 script_type, only names starting with dns_ and made of
+ * lowercase lette=
rs, digits and underscores are allowed=2E dns_vars_file is
+ * rejected, si=
nce older dns-updown scripts source the file it names=2E
+ *
+ * @param  na=
me     variable name, not NUL terminated
+ * @param  size     size of the n=
ame in bytes
+ *
+ * @return bool to indicate if the name is valid
+ */
+st=
atic bool
+dns_var_name_valid(const char *name, size_t size)
+{
+    const =
char prefix[] =3D "dns_";
+
+    if (dns_var_name_is(name, size, "dev") || =
dns_var_name_is(name, size, "script_type"))
+    {
+        return true;
+ =
   }
+
+    if (dns_var_name_is(name, size, "dns_vars_file"))
+    {
+     =
   return false;
+    }
+
+    if (size < sizeof(prefix) || strncmp(name, p=
refix, sizeof(prefix) - 1) !=3D 0)
+    {
+        return false;
+    }
+
+=
    for (size_t i =3D 0; i < size; ++i)
+    {
+        const char c =3D na=
me[i];
+        if (!((c >=3D 'a' && c <=3D 'z') || (c >=3D '0' && c <=3D '=
9') || c =3D=3D '_'))
+        {
+            return false;
+        }
+   =
 }
+
+    return true;
+}
+
+/**
+ * Check if a dns var value contains only=
 allowed characters
+ *
+ * Values are domain names, IP addresses, port num=
bers or keywords, so
+ * domain name characters and colons are allowed=2E A=
 value must not start
+ * with a dash, so that it cannot be taken for an op=
tion=2E
+ *
+ * @param  value    variable value, not NUL terminated
+ * @pa=
ram  size     size of the value in bytes
+ *
+ * @return bool to indicate i=
f the value is valid
+ */
+static bool
+dns_var_value_valid(const char *val=
ue, size_t size)
+{
+    if (size > 0 && value[0] =3D=3D '-')
+    {
+     =
   return false;
+    }
+
+    for (size_t i =3D 0; i < size; ++i)
+    {
+=
        const unsigned char c =3D (unsigned char)value[i];
+        if (!is=
_allowed_domain_ascii(c) && c !=3D ':')
+        {
+            return fals=
e;
+        }
+    }
+
+    return true;
+}
+
+/**
+ * Check if a dev value=
 contains only allowed characters
+ *
+ * Interface names may contain more =
than domain name characters, so a few
+ * characters without special meanin=
g to the shell are allowed as well=2E A
+ * slash is only allowed on Haiku,=
 where interface names look like tun/0,
+ * since it would turn the name in=
to a path elsewhere=2E A name must not start
+ * with a dash or a dot, so t=
hat it cannot be taken for an option, a hidden
+ * file or a parent directo=
ry=2E
+ *
+ * @param  value    interface name, not NUL terminated
+ * @para=
m  size     size of the name in bytes
+ *
+ * @return bool to indicate if t=
he value is valid
+ */
+static bool
+dns_var_dev_valid(const char *value, s=
ize_t size)
+{
+#if defined(TARGET_HAIKU)
+    const char extra[] =3D "+@%,=
=3D/";
+#else
+    const char extra[] =3D "+@%,=3D";
+#endif
+
+    if (siz=
e =3D=3D 0 || size >=3D IFNAMSIZ || value[0] =3D=3D '-' || value[0] =3D=3D =
'=2E')
+    {
+        return false;
+    }
+
+    for (size_t i =3D 0; i <=
 size; ++i)
+    {
+        const unsigned char c =3D (unsigned char)value[=
i];
+        if (!is_allowed_domain_ascii(c) && !memchr(extra, c, sizeof(ex=
tra) - 1))
+        {
+            return false;
+        }
+    }
+
+    r=
eturn true;
+}
+
+/**
+ * Check if a dns var has an allowed name and value
=
+ *
+ * @param  name         variable name, not NUL terminated
+ * @param  =
name_size    size of the name in bytes
+ * @param  value        variable va=
lue, not NUL terminated
+ * @param  value_size   size of the value in bytes=

+ *
+ * @return bool to indicate if the var is valid
+ */
+static bool
+dn=
s_var_valid(const char *name, size_t name_size, const char *value, size_t v=
alue_size)
+{
+    if (!dns_var_name_valid(name, name_size))
+    {
+      =
  return false;
+    }
+
+    if (dns_var_name_is(name, name_size, "dev"))
=
+    {
+        return dns_var_dev_valid(value, value_size);
+    }
+
+    =
return dns_var_value_valid(value, value_size);
+}
+
+/**
  * Add dns vars r=
eceived by the updown runner to an env set
  *
- * Every var must be a name=
=3Dvalue pair=2E If anything is invalid, the vars
- * are rejected as a who=
le=2E
+ * Every var must be a name=3Dvalue pair with a valid name and value=
=2E If
+ * anything is invalid, the vars are rejected as a whole=2E
  *
  *=
 @param  vars     NUL terminated name=3Dvalue strings, modified in place
  =
* @param  size     size of @p vars in bytes
@@ -617,7 +775,8 @@
         co=
nst size_t var_size =3D strlen(var);
         char *next =3D var + var_size=
 + 1;
         char *eq =3D memchr(var, '=3D', var_size);
-        if (!eq)=

+        if (!eq
+            || !dns_var_valid(var, (size_t)(eq - var), e=
q + 1, var_size - (size_t)(eq - var) - 1))
         {
             return f=
alse;
         }

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2349?usp=3Demail
To unsubscribe, or for help writing mail filters, vis=
it https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType:=
 newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: I5847d602a024044d9109f521de7885d55d28a968
Gerrit-Change-Number: 2349
Gerr=
it-PatchSet: 6
Gerrit-Owner: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Der=
i Haerudi <abcderyscreenprinting@gmail=2Ecom>
Gerrit-Reviewer: R=C4=83zvan =
Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@li=
sts=2Esourceforge=2Enet>
Gerrit-Attention: Deri Haerudi <abcderyscreenprint=
ing@gmail=2Ecom>
Gerrit-Attention: Heiko Hund <heiko@ist=2Eeigentlich=2Enet=
>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Att=
ention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--jWqF/44E0E8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Deri Haerudi, Heiko Hund, R=C4=83zvan C=
ojocaru=2E </p>
<p>Heiko Hund <strong>uploaded patch set #6</strong> to thi=
s change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/234=
9?usp=3Demail">View Change</a></p><pre class=3D"blocks" style=3D"font-famil=
y: monospace,monospace; white-space: pre-wrap;">dns: restrict dns var names=
 and values in the updown runner<br><br>The updown runner hands the vars it=
 gets from the unprivileged process<br>to a root script=2E Only accept what=
 openvpn itself would send, so that a<br>compromised process cannot affect =
the script beyond its DNS settings=2E<br><br>Change-Id: I5847d602a024044d91=
09f521de7885d55d28a968<br>Signed-off-by: Heiko Hund &lt;heiko@ist=2Eeigentl=
ich=2Enet&gt;<br>---<br>M src/openvpn/dns=2Ec<br>1 file changed, 162 insert=
ions(+), 3 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2E=
openvpn=2Enet:29418/openvpn refs/changes/49/2349/6</pre><pre style=3D"font-=
family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src=
/openvpn/dns=2Ec b/src/openvpn/dns=2Ec</span><br><span>index 1bd6c85=2E=2E8=
c6fd97 100644</span><br><span>--- a/src/openvpn/dns=2Ec</span><br><span>+++=
 b/src/openvpn/dns=2Ec</span><br><span>@@ -591,10 +591,168 @@</span><br><sp=
an> #define DNS_VARS_MAX_SIZE (64 * 1024)</span><br><span> </span><br><span=
> /**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Check if a =
dns var name equals a given name</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @=
param  name     variable name, not NUL terminated</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * @param  size     size of the name in bytes=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param  expected=
 NUL terminated name to compare with</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * @return bool to indicate if the names are equal</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+dns_var_name_is(const char *name, size_t size, const char *expected)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    return size =3D=3D strlen(expecte=
d) &amp;&amp; memcmp(name, expected, size) =3D=3D 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Check if a dns v=
ar name is allowed</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Besides dev and=
 script_type, only names starting with dns_ and made of</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * lowercase letters, digits and unders=
cores are allowed=2E dns_vars_file is</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * rejected, since older dns-updown scripts source the fi=
le it names=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param  name     va=
riable name, not NUL terminated</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * @param  size     size of the name in bytes</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * @return bool to indicate if the name is valid</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+dns_var_name_valid(const char *name, size_t size)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    const char prefix[] =3D &quot;dns=
_&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    if (dns_var_name_is(name, =
size, &quot;dev&quot;) || dns_var_name_is(name, size, &quot;script_type&quo=
t;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        return true;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if (dns_var_name_is(name, size, &quot;dns_vars_file&quot=
;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        return false;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if (size &lt; sizeof(prefix) || strncmp(name, prefix, si=
zeof(prefix) - 1) !=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0; i &lt; size; +=
+i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        const char c =3D name[=
i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!((c=
 &gt;=3D &#39;a&#39; &amp;&amp; c &lt;=3D &#39;z&#39;) || (c &gt;=3D &#39;0=
&#39; &amp;&amp; c &lt;=3D &#39;9&#39;) || c =3D=3D &#39;_&#39;))</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            return false;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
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
> Gerrit-PatchSet: 6 </div>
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
<div style=3D"display:none"> Gerrit-Attention: Deri=
 Haerudi &lt;abcderyscreenprinting@gmail=2Ecom&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Attention: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&g=
t; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojoca=
ru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body>=
</html>
--jWqF/44E0E8=--


--===============0117074130657215828==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0117074130657215828==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0117074130657215828==--

