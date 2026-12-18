Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64802606A699
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Lq4AaZbr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VA4MNINs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=L/ktvELL;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=UwMavx7t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YHbnuZ0qGBygCTQmlCol3tl+lOSJoTcsMvd/DLFBDNw=; b=Lq4AaZbrKrVlABohS5asJT0fzW
	DvI7maGq/qkWJ0q9k35YbCfWxYZLa35axJeixlEaEicJhCirkkyzfALzLeXAjcLNQLh+K9XyiDCpD
	H5rPtbmUeTRdZ/ujj5FXCL2rvNayLCKs5nUBaBBPIhpPudndJw0S01C6UnnD5RnZHme8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeXhT-000000005fJ-0TUr;
	Fri, 18 Dec 2026 13:08:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeXhR-000000005f9-2jV3
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:08:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ahchwPmYUxSaACUEClujgQKbRaYBVxy647H2Q7sGdzg=; b=VA4MNINsVmMtvQRHqlaUykPrES
 GvuDv+Y2WnAqBIhfIf6sGIyadz6mQUE3rQJLWxGCRCjCLSfULNbpiKallDfif7oXqoFi9I1SVJjHe
 YD1TXPb1fwwHVBl9pgMCDPb7jVgiYltlwY5cG3XciwK7zBLh/HRyDP9E94u8sEly98Aw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ahchwPmYUxSaACUEClujgQKbRaYBVxy647H2Q7sGdzg=; b=L/ktvELLabt97TRtjYxnVU9HMZ
 xtX8pqHXQHCWr1HbHMSoRpoV88kH7BWaKgYenXWlPRmvb2fiK96gm+tpJ39JkMpxnuQDk9G38ZIWx
 VLEj7vSu5lJjwOqlojskU75ABZM60BuusCsBQwU9hQVsfzQ++52Az5+Y3t6XXKkzxyIg=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeXhI-000000004QP-18mV for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:08:33 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so18257685e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 05:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797599306; x=1798204106; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ahchwPmYUxSaACUEClujgQKbRaYBVxy647H2Q7sGdzg=;
 b=UwMavx7tnjWuivJ1rc5Pa4uMxMpP5EJtsWuWdA4vXSV/5UlG3An+4w5lZjgfGPI2gN
 YXL1+SQPeNCEu0df3OwE85fPo7L3vGJ35RUX+7QLfHAMYRfegczxeCN6Z0GuJThg2ijL
 ErlcHZgbXlTNCOPXZ1wwsXN5GOT4TFMMHZxZkrLv+pG/LLG8pI+0hSaTa+hfwQJCkiVS
 p0qcsOJwIircHZhQJ9/nfw3MYTRxdi5D8Nr63qTAj+d3PDuypMuO9GMo9jqim9cnqLhn
 +JEZumfZH3yBxuWIRBf71M8g0OArayihT886q4SzNaeml4HX8ZbYLo1vNzmF0LH5WtKn
 lYNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599306; x=1798204106;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ahchwPmYUxSaACUEClujgQKbRaYBVxy647H2Q7sGdzg=;
 b=egxKB8MidBTjsEXjGxkSDj3a+dO9qepoTT4wxATeOsryoRJn4OFM97BVHQ+3Itata/
 nNvLAB4HnWelynkGEeWXMegMhuAEiCiNpf57EPtegs32lVeOaKngjVTioW9vIIb6g6dq
 Uwc6A/efDuu9K7tbL7CDb1ESZA+RJlIho8Mkiqs4d7zMazT6qUqQMUd4jLXQ4Lfbouah
 wd9qgh8dDtaZH6X1ZvjTF4cxGjEHh/9+Cc0hlUpPMp+qI+ZO1z6VRQ2Rs3pOyYsgltNz
 nIvAfgHJJCLTPCUhrQZL99AOzt5JVv1nGMTrJ77BF7yHEKwm2DLHifa8amHsTdQ7MeTc
 ipDA==
X-Forwarded-Encrypted: i=1;
 AL+hErE3tsc9QBHueL7gwbQEVbqxvg+gUgwtQzG9LYTPDoQ9XQXn9cNh3qLGaFLU8EmN1it6g21s+uoNfTD/7kQk@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHaoObs77yp2leUIzakUDwNOkGUdwsIF/6qCaKuGCf1Wnb8UI83
 AY7HSmFTuKs6pvnONuYqtWCOPoIEcH+J6JFUaPbOXZ7aalKYwTlshaX1NkpA8AFcH0/Pivxafw7
 qGtd7JDgIdJ24OIITTg8SQWCD/GVO/xont8mZ9wpKMFKxbUNrcTl7/mKasN0o5G29SXGj
X-Gm-Gg: AZFdTZefbmWcokN1wh605FCInymsORRAqKTkv7Xy8BWjjy+wAt7+6rJla1/3Op0MEmW
 K2BOAf0/ODxJjr0pr56ItYS3FjVTHty8nmuM0CvQoBKK1c2rtq+Ek7LgqcQ5pRhS+QgWCmUezgJ
 1q7gwcL8ekHYHdEBcoHygVgoW+pXNU6osL5U7jnqFeVLynq08cxDssZu0E68tSr7MqQu26NwHbP
 wtju2SDNfXS34scOofVMntWSe9CF73Q7VMCVOFnVrrVTFn8WtYqD3hFRxLFCbYqDamksA7fvg4x
 9XgKSnJiTy/msv0xfjmOXd77UkvvDK5noKxrQdfycNo1Up8/nCGQgO7IRS/9vt5nDWOTCfZIL8N
 rKvAYSgXFsXpuLMLzv+KhXkXucktU8yXoDMnT7aiA0YAyxBZMTxHFwR8YdWUiAOpyUGcfQqt7rv
 9SqBqJcsJcz1KREO5O81eyN7Com+8KiN82xLAEqNfB4f0eHbDIqsJNEEr8389vc6zNWOZLYIbIn
 DQqNlHqKT7sgg8PF4T/DdxQFeRA+iwkdYkXfAHSSusELmyIN++bE6MA0Df3p+zBw3zJNuvaJRSO
 E7tlvu10JNhjHZkruvflI06lTixrkjrjMC4zFyH1AhNN/aFpnTnURiPhI+aEE6pLm0UFzzoIX2C
 4XXsLa7f0b8ZudgDm9zxhSFvkYZblrOGQVxGCMbCsq2aAazR2FGAzNGpXuejTKR/WEY7UC4iyV5
 SQEBkzE1fo3newQKVbMqVQaziu8qkziec8Dis17Q==
X-Received: by 2002:a05:600c:1d02:b0:4bb:6ac0:6dc1 with SMTP id
 5b1f17b1804b1-4bd9df44f1amr84928545e9.2.1797599305377; 
 Fri, 18 Dec 2026 05:08:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecc78fd833sm7452861f8f.28.2026.12.18.05.08.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:08:24 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 13:08:24 +0000
To: Nexory <NexoryOSS@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf
X-Gerrit-Change-Number: 2408
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2408?usp=email>
X-Gerrit-Commit: 4d11f06717af79439f9216672ffe651c4388cbd2
In-Reply-To: <gerrit.1796340891000.Ie0f44579359d735c9a903185024f1cfb1e976dcf@gerrit.openvpn.net>
References: <gerrit.1796340891000.Ie0f44579359d735c9a903185024f1cfb1e976dcf@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzQwODkxMDAwLkllMGY0NDU3OTM1OWQ3MzVjOWE5MDMxODUwMjRmMWNmYjFlOTc2ZGNmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1ea0c714f5dc7ecc350b97253d90f62b2d776004-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeXhI-000000004QP-18mV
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7955416433176818854=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7955416433176818854==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="yfZMjZxTHPw="; charset=UTF-8

--yfZMjZxTHPw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2408?usp=3Demail )

Change subject: ssl_ncp: match IV_CIPHERS a=
nd IV_COMP_STUBv2 only at the start of a line
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl_ncp: match IV_CIPHERS and IV_COMP_ST=
UBv2 only at the start of a line

Commit 06ced3fd made the peer info helper=
s look for a variable only at
the start of a line, so that UV_IV_NCP is no =
longer taken for IV_NCP=2E
Three checks still run strstr() over the whole p=
eer info:
tls_peer_supports_ncp() and ncp_get_best_cipher() for "IV_CIPHERS=
=3D"
and multi_client_connect_compress_migrate() for "IV_COMP_STUBv2=3D1"=
=2E
They also match UV_IV_CIPHERS=3D=2E=2E=2E and the value of any other va=
riable
that contains the string=2E

In ncp_get_best_cipher() the check disa=
grees with tls_peer_ncp_list()
a few lines above it=2E For a client that se=
nds UV_IV_CIPHERS without
IV_CIPHERS or IV_NCP=3D2 the cipher list is empty=
, but the OCC cipher is
ignored as well, so the function returns NULL even =
if that cipher is
in --data-ciphers=2E

Add peer_info_has_var() for the two=
 IV_CIPHERS checks and read
IV_COMP_STUBv2 with peer_info_extract_uint()=2E=


Change-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf
Signed-off-by: Nexor=
y <St4yl3r30@hotmail=2Ede>
Acked-by: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408
Message=
-Id: <20261215141945=2E5719-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2E=
kernel=2Eorg/openvpn-devel/20261215141945=2E5719-1-gert@greenie=2Emuc=2Ede
=
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/mul=
ti=2Ec
M src/openvpn/ssl_ncp=2Ec
M src/openvpn/ssl_util=2Ec
M src/openvpn/s=
sl_util=2Eh
M tests/unit_tests/openvpn/test_ncp=2Ec
5 files changed, 37 ins=
ertions(+), 3 deletions(-)




diff --git a/src/openvpn/multi=2Ec b/src/ope=
nvpn/multi=2Ec
index e083f639=2E=2Ee417226 100644
--- a/src/openvpn/multi=
=2Ec
+++ b/src/openvpn/multi=2Ec
@@ -2575,7 +2575,7 @@
 
     if (o->comp=
=2Eflags & COMP_F_MIGRATE && mi->context=2Ec2=2Etls_multi->remote_usescomp)=

     {
-        if (peer_info && strstr(peer_info, "IV_COMP_STUBv2=3D1"))
=
+        if (peer_info_extract_uint(peer_info, "IV_COMP_STUBv2=3D") =3D=3D =
1)
         {
             push_option(o, "compress stub-v2", M_USAGE);
   =
      }
diff --git a/src/openvpn/ssl_ncp=2Ec b/src/openvpn/ssl_ncp=2Ec
inde=
x 7b15f5f=2E=2Eec1332a 100644
--- a/src/openvpn/ssl_ncp=2Ec
+++ b/src/openv=
pn/ssl_ncp=2Ec
@@ -72,7 +72,7 @@
     {
         return false;
     }
-    =
else if (tls_peer_info_ncp_ver(peer_info) >=3D 2 || strstr(peer_info, "IV_C=
IPHERS=3D"))
+    else if (tls_peer_info_ncp_ver(peer_info) >=3D 2 || peer_=
info_has_var(peer_info, "IV_CIPHERS=3D"))
     {
         return true;
    =
 }
@@ -251,7 +251,7 @@
     /* non-NCP clients without OCC?  "assume nothin=
g" */
     /* For client doing the newer version of NCP (that send IV_CIPHE=
RS)
      * we cannot assume that they will accept remote_cipher */
-    if=
 (remote_cipher =3D=3D NULL || (peer_info && strstr(peer_info, "IV_CIPHERS=
=3D")))
+    if (remote_cipher =3D=3D NULL || peer_info_has_var(peer_info, =
"IV_CIPHERS=3D"))
     {
         remote_cipher =3D "";
     }
diff --git a=
/src/openvpn/ssl_util=2Ec b/src/openvpn/ssl_util=2Ec
index 6c17fe5=2E=2E58b=
2b8d 100644
--- a/src/openvpn/ssl_util=2Ec
+++ b/src/openvpn/ssl_util=2Ec
@=
@ -86,6 +86,12 @@
     return var_value;
 }
 
+bool
+peer_info_has_var(cons=
t char *peer_info, const char *var)
+{
+    return peer_info_extract_varstr=
(peer_info, var) !=3D NULL;
+}
+
 #if defined(__GNUC__) || defined(__clang_=
_)
 #pragma GCC diagnostic push
 #pragma GCC diagnostic ignored "-Wsign-con=
version"
diff --git a/src/openvpn/ssl_util=2Eh b/src/openvpn/ssl_util=2Eh
i=
ndex db5e17c=2E=2Ed9e8359 100644
--- a/src/openvpn/ssl_util=2Eh
+++ b/src/o=
penvpn/ssl_util=2Eh
@@ -68,6 +68,16 @@
 char *extract_var_peer_info(const c=
har *peer_info, const char *var, struct gc_arena *gc);
 
 /**
+ * Checks wh=
ether a variable is present in peer info
+ *
+ * @param peer_info     The p=
eer's peer_info
+ * @param var           The variable including =3D, e=2Eg=
=2E IV_CIPHERS=3D
+ *
+ * @return  true if a line of peer_info starts with =
var, false otherwise
+ */
+bool peer_info_has_var(const char *peer_info, co=
nst char *var);
+
+/**
  * Extracts the IV_PROTO variable and returns its v=
alue or 0
  * if it cannot be extracted=2E
  *
diff --git a/tests/unit_test=
s/openvpn/test_ncp=2Ec b/tests/unit_tests/openvpn/test_ncp=2Ec
index 99e1aa=
c=2E=2E4ca4f3a 100644
--- a/tests/unit_tests/openvpn/test_ncp=2Ec
+++ b/tes=
ts/unit_tests/openvpn/test_ncp=2Ec
@@ -181,6 +181,17 @@
     assert_string_=
equal("BF-CBC:FOO-BAR", peer_list);
     assert_true(tls_peer_supports_ncp(=
client_peer_info));
 
+    /* IV_CIPHERS in the name or the value of anothe=
r variable is not IV_CIPHERS */
+    client_peer_info =3D "UV_IV_CIPHERS=3D=
BF-CBC:FOO-BAR\nIV_BAR=3D7";
+    peer_list =3D tls_peer_ncp_list(client_pe=
er_info, &gc);
+    assert_string_equal("", peer_list);
+    assert_false(t=
ls_peer_supports_ncp(client_peer_info));
+
+    client_peer_info =3D "IV_GU=
I_VER=3DIV_CIPHERS=3DBF-CBC\nIV_BAR=3D7";
+    peer_list =3D tls_peer_ncp_l=
ist(client_peer_info, &gc);
+    assert_string_equal("", peer_list);
+    a=
ssert_false(tls_peer_supports_ncp(client_peer_info));
+
     client_peer_in=
fo =3D "IV_YOLO=3DNO\nIV_BAR=3D7";
     peer_list =3D tls_peer_ncp_list(cli=
ent_peer_info, &gc);
     assert_string_equal("", peer_list);
@@ -211,6 +22=
2,13 @@
 
     assert_string_equal(best_cipher, "BF-CBC");
 
+    /* UV_IV_=
CIPHERS does not make the client a NCP client, its OCC cipher is still used=
 */
+    best_cipher =3D ncp_get_best_cipher(serverlistbfcbc, "UV_IV_CIPHER=
S=3DAES-128-GCM\nIV_BAR=3D7",
+                                      "BF-CB=
C", &gc);
+
+    assert_non_null(best_cipher);
+    assert_string_equal(bes=
t_cipher, "BF-CBC");
+
 
     best_cipher =3D ncp_get_best_cipher(serverlis=
t, "IV_NCP=3D1\nIV_BAR=3D7", "AES-128-GCM", &gc);
 

-- 
To view, visit htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-B=
ranch: master
Gerrit-Change-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf
G=
errit-Change-Number: 2408
Gerrit-PatchSet: 3
Gerrit-Owner: Nexory <NexoryOS=
S@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--yfZMjZxTHPw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2408?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">ssl_ncp: match IV_CIPHERS and IV_C=
OMP_STUBv2 only at the start of a line<br><br>Commit 06ced3fd made the peer=
 info helpers look for a variable only at<br>the start of a line, so that U=
V_IV_NCP is no longer taken for IV_NCP=2E<br>Three checks still run strstr(=
) over the whole peer info:<br>tls_peer_supports_ncp() and ncp_get_best_cip=
her() for &quot;IV_CIPHERS=3D&quot;<br>and multi_client_connect_compress_mi=
grate() for &quot;IV_COMP_STUBv2=3D1&quot;=2E<br>They also match UV_IV_CIPH=
ERS=3D=2E=2E=2E and the value of any other variable<br>that contains the st=
ring=2E<br><br>In ncp_get_best_cipher() the check disagrees with tls_peer_n=
cp_list()<br>a few lines above it=2E For a client that sends UV_IV_CIPHERS =
without<br>IV_CIPHERS or IV_NCP=3D2 the cipher list is empty, but the OCC c=
ipher is<br>ignored as well, so the function returns NULL even if that ciph=
er is<br>in --data-ciphers=2E<br><br>Add peer_info_has_var() for the two IV=
_CIPHERS checks and read<br>IV_COMP_STUBv2 with peer_info_extract_uint()=2E=
<br><br>Change-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf<br>Signed-off-=
by: Nexory &lt;St4yl3r30@hotmail=2Ede&gt;<br>Acked-by: Frank Lichtenheld &l=
t;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2408<br>Message-Id: &lt;20261215141945=2E5719-1-gert@greenie=
=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/202612151=
41945=2E5719-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;g=
ert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/multi=2Ec<br>M src/openv=
pn/ssl_ncp=2Ec<br>M src/openvpn/ssl_util=2Ec<br>M src/openvpn/ssl_util=2Eh<=
br>M tests/unit_tests/openvpn/test_ncp=2Ec<br>5 files changed, 37 insertion=
s(+), 3 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/multi=2Ec b/=
src/openvpn/multi=2Ec</span><br><span>index e083f639=2E=2Ee417226 100644</s=
pan><br><span>--- a/src/openvpn/multi=2Ec</span><br><span>+++ b/src/openvpn=
/multi=2Ec</span><br><span>@@ -2575,7 +2575,7 @@</span><br><span> </span><b=
r><span>     if (o-&gt;comp=2Eflags &amp; COMP_F_MIGRATE &amp;&amp; mi-&gt;=
context=2Ec2=2Etls_multi-&gt;remote_usescomp)</span><br><span>     {</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        if (peer_info &amp;&=
amp; strstr(peer_info, &quot;IV_COMP_STUBv2=3D1&quot;))</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        if (peer_info_extract_uint(peer=
_info, &quot;IV_COMP_STUBv2=3D&quot;) =3D=3D 1)</span><br><span>         {<=
/span><br><span>             push_option(o, &quot;compress stub-v2&quot;, M=
_USAGE);</span><br><span>         }</span><br><span>diff --git a/src/openvp=
n/ssl_ncp=2Ec b/src/openvpn/ssl_ncp=2Ec</span><br><span>index 7b15f5f=2E=2E=
ec1332a 100644</span><br><span>--- a/src/openvpn/ssl_ncp=2Ec</span><br><spa=
n>+++ b/src/openvpn/ssl_ncp=2Ec</span><br><span>@@ -72,7 +72,7 @@</span><br=
><span>     {</span><br><span>         return false;</span><br><span>     }=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    else if (tls_peer=
_info_ncp_ver(peer_info) &gt;=3D 2 || strstr(peer_info, &quot;IV_CIPHERS=3D=
&quot;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if=
 (tls_peer_info_ncp_ver(peer_info) &gt;=3D 2 || peer_info_has_var(peer_info=
, &quot;IV_CIPHERS=3D&quot;))</span><br><span>     {</span><br><span>      =
   return true;</span><br><span>     }</span><br><span>@@ -251,7 +251,7 @@<=
/span><br><span>     /* non-NCP clients without OCC?  &quot;assume nothing&=
quot; */</span><br><span>     /* For client doing the newer version of NCP =
(that send IV_CIPHERS)</span><br><span>      * we cannot assume that they w=
ill accept remote_cipher */</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    if (remote_cipher =3D=3D NULL || (peer_info &amp;&amp; strstr(pee=
r_info, &quot;IV_CIPHERS=3D&quot;)))</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (remote_cipher =3D=3D NULL || peer_info_has_var(pee=
r_info, &quot;IV_CIPHERS=3D&quot;))</span><br><span>     {</span><br><span>=
         remote_cipher =3D &quot;&quot;;</span><br><span>     }</span><br><=
span>diff --git a/src/openvpn/ssl_util=2Ec b/src/openvpn/ssl_util=2Ec</span=
><br><span>index 6c17fe5=2E=2E58b2b8d 100644</span><br><span>--- a/src/open=
vpn/ssl_util=2Ec</span><br><span>+++ b/src/openvpn/ssl_util=2Ec</span><br><=
span>@@ -86,6 +86,12 @@</span><br><span>     return var_value;</span><br><s=
pan> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+peer_info_=
has_var(const char *peer_info, const char *var)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    return peer_info_extract_varstr(peer_info, var) !=3D NULL;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #if defined(__GNUC__) =
|| defined(__clang__)</span><br><span> #pragma GCC diagnostic push</span><b=
r><span> #pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span=
><br><span>diff --git a/src/openvpn/ssl_util=2Eh b/src/openvpn/ssl_util=2Eh=
</span><br><span>index db5e17c=2E=2Ed9e8359 100644</span><br><span>--- a/sr=
c/openvpn/ssl_util=2Eh</span><br><span>+++ b/src/openvpn/ssl_util=2Eh</span=
><br><span>@@ -68,6 +68,16 @@</span><br><span> char *extract_var_peer_info(=
const char *peer_info, const char *var, struct gc_arena *gc);</span><br><sp=
an> </span><br><span> /**</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * Checks whether a variable is present in peer info</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * @param peer_info     The peer&#39;s peer_info</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param var           =
The variable including =3D, e=2Eg=2E IV_CIPHERS=3D</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * @return  true if a line of peer_info starts with var, fals=
e otherwise</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+bool peer_info_has_var(c=
onst char *peer_info, const char *var);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/**</span><br><span>  * Extracts the IV_PROTO variable and returns its val=
ue or 0</span><br><span>  * if it cannot be extracted=2E</span><br><span>  =
*</span><br><span>diff --git a/tests/unit_tests/openvpn/test_ncp=2Ec b/test=
s/unit_tests/openvpn/test_ncp=2Ec</span><br><span>index 99e1aac=2E=2E4ca4f3=
a 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_ncp=2Ec</span>=
<br><span>+++ b/tests/unit_tests/openvpn/test_ncp=2Ec</span><br><span>@@ -1=
81,6 +181,17 @@</span><br><span>     assert_string_equal(&quot;BF-CBC:FOO-B=
AR&quot;, peer_list);</span><br><span>     assert_true(tls_peer_supports_nc=
p(client_peer_info));</span><br><span> </span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    /* IV_CIPHERS in the name or the value of another v=
ariable is not IV_CIPHERS */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    client_peer_info =3D &quot;UV_IV_CIPHERS=3DBF-CBC:FOO-BAR\nIV_=
BAR=3D7&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p=
eer_list =3D tls_peer_ncp_list(client_peer_info, &amp;gc);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(&quot;&quot;=
, peer_list);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_false(tls_peer_supports_ncp(client_peer_info));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    client_peer_info =3D &quot;IV_GUI_VER=3DIV_CIPHERS=3DBF-=
CBC\nIV_BAR=3D7&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    peer_list =3D tls_peer_ncp_list(client_peer_info, &amp;gc);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(&quo=
t;&quot;, peer_list);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_false(tls_peer_supports_ncp(client_peer_info));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     client_peer_=
info =3D &quot;IV_YOLO=3DNO\nIV_BAR=3D7&quot;;</span><br><span>     peer_li=
st =3D tls_peer_ncp_list(client_peer_info, &amp;gc);</span><br><span>     a=
ssert_string_equal(&quot;&quot;, peer_list);</span><br><span>@@ -211,6 +222=
,13 @@</span><br><span> </span><br><span>     assert_string_equal(best_ciph=
er, &quot;BF-CBC&quot;);</span><br><span> </span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    /* UV_IV_CIPHERS does not make the client a NCP =
client, its OCC cipher is still used */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    best_cipher =3D ncp_get_best_cipher(serverlistbfcbc=
, &quot;UV_IV_CIPHERS=3DAES-128-GCM\nIV_BAR=3D7&quot;,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                                      &q=
uot;BF-CBC&quot;, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
non_null(best_cipher);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_string_equal(best_cipher, &quot;BF-CBC&quot;);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> </span><br><span=
>     best_cipher =3D ncp_get_best_cipher(serverlist, &quot;IV_NCP=3D1\nIV_=
BAR=3D7&quot;, &quot;AES-128-GCM&quot;, &amp;gc);</span><br></pre><p>To vie=
w, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=3De=
mail">change 2408</a>=2E To unsubscribe, or for help writing mail filters, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setti=
ngs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage">=
<div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActi=
on"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2408?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></di=
v></div>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<d=
iv style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"dis=
play:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerri=
t-Change-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf </div>
<div style=3D=
"display:none"> Gerrit-Change-Number: 2408 </div>
<div style=3D"display:non=
e"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Ne=
xory &lt;NexoryOSS@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenh=
eld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel =
&lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--yfZMjZxTHPw=--


--===============7955416433176818854==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7955416433176818854==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7955416433176818854==--

