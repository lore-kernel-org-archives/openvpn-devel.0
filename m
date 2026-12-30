Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9523E606A682
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 11:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JLB01wW6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CgWMNul4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=e//gGshp;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dFCcy2js
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=gEG4dknaJMnFkx17VwbkfiF1B4KP6weOAzboH3oY1eE=; b=JLB01wW6VV5eXyGbT7Jf5b3bja
	HGVG8YZ6VkQSRipz3+9T0+Kzw4aczQL1bQ9yAvghy9EGAJTioeeRtfwLKtdP2fYH5iSxnDnrxpDvg
	GXwE+TV9qNtrp9iQBCBiUsv38ZQt1YTFc3qWDGTbXC8UTLAzOvqetBHv2Xsirn56BHqw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xirvJ-000000007k1-0gXL;
	Wed, 30 Dec 2026 11:32:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xirv0-000000007jf-25XH
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 11:32:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Mh16IJoZQ30r9qv1SzA4QWU3BUo8T4jLg6HnJN0PTgk=; b=CgWMNul456SzOhnlzHhoknOvyT
 rjLVMJRh4akGWD02RKAPqq+NE+ilEJLzNAk5B3pyBiiSms35lyIi1zadvpYYYQGeK7ILBrfsGIoIi
 PQXXJhpMjMfZGc5FlafGtcIJdRIJYgWvg55k6x8f2SvFmpRR5y0bF6+RscJrQkAbefrU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Mh16IJoZQ30r9qv1SzA4QWU3BUo8T4jLg6HnJN0PTgk=; b=e//gGshpkaN+8ABFskAAN6vpGy
 +K4cdhRDScQ7BYO80XBacZXuKI08gmbh7kLsCNSdXPlmAWUF8CmBZAQ9DlieBXDyFP/uOjB4ll4QB
 gzhSxO6b+TpN7Gy9/HCsALZF1c5iyhv4j2fWF1jRj+w2DtncVmQjcx3zbidvCtNwK4+s=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xirus-0000000076P-2sSU for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 11:32:28 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca78bso46497725e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 03:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798630340; x=1799235140; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Mh16IJoZQ30r9qv1SzA4QWU3BUo8T4jLg6HnJN0PTgk=;
 b=dFCcy2jsas6cOEMD6/gz/7wzBXE2yv0XWlF772NJfL2cgUDYQ+vPAypYJ1n8JOfCOF
 psOLqMe47woYt/ifTe8s0OlxlW2UNJZNGQQDTkAabBk/yeqS8zGvX23RPRV8hESlHFCz
 qCD6SovKuCbfnxEz+ikU9iqnBhWae8tSMbgHHfbKVu0HVjO9nB7eBrH5XmKEA/tcFMFd
 MwtCNgq+ctkDnwQd3yip1OQwv4V38Rn4R6U8XAvqHYOiqLtgtZxUPQ1wc7bRN4Xo0xg8
 rpWnR4458kK73WCpByk+UZ+Ry5SiSkQwv3r9FouFi1qOns0mNv2xDEicXF5xIIrbtLxd
 axyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798630340; x=1799235140;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Mh16IJoZQ30r9qv1SzA4QWU3BUo8T4jLg6HnJN0PTgk=;
 b=tPlqvkFDIMVP30mpbJ0xk8QayrPi870wd0b2oU5x2J3wQX2YL1bG6bxXrrCW/0kBhR
 1eKyk+nUcw1/KvMuPmBaG/LDDTmKros4mlOsoyDo7nmcDwcVpJQ4VkHbUkQEgPtqKQzI
 aUYEMyENPzRhSrV75IS0p8iR/OXpdcq/CPtXnktbJR0KtXHMVm67PgOSiWshU44H0+Gb
 x4M7mhWXuMgVhePSCVt5z9NL8Po8ROqo0by5z4wr+3XfI/WJH3j8hHfdL+SZtrgxYaZK
 PUv/efTrb5RQusRgJGdHT0vIAquEQCvgDpCz4g3p3xgadFOXCyRtLU8ZHT52a8f+gBBB
 R7kw==
X-Gm-Message-State: AB4q+uHMw5HlUeo5p6rHkaipWBTVVmsIbQllLkZve4gB96+F8SJP6MjJ
 HCX7oRNLpCIAmiIufvuGMiJVQqz3sVqMctJcjqmlJDyGFeBa2hS6kTQY7ezKWb4UXw8U7VyLi9H
 A/OkwVBLgwjiopxHeN+KNjhEp/3j20DttXvPnojjaEni5fv/678BKOT+GMy7evpPflDzuK3sV4R
 9A0uxVhA==
X-Gm-Gg: AZFdTZeGVu9ZygQp458rYpNGYjNVNy0zDuC+e0OEBvNQmPn0fEDUh0j8Ycv1dS8RRym
 27SLBCdwGM1R58jqGs7w4UMkeKmrCC/+QzHRl1ThR5UBetsQUrsOQ5O/HCZhrvArW6rLsV6xV8x
 exnpVxzwVO/AGZkdaqkVvEUemu/o+OqATqElMccHlFDtjngv/ucJ4NnWX9jPrmv62sdrXUKBm5s
 EA0HHkMC3zX5HFJM1JmuRzZavYrHn14LbrLqHPj7yuw7NZ9Z30z97lIzhkU1no5IW4xHg1a4poL
 ObaY6oGcvfqeOJxFxERiY1BTr3dSEnj7JdJY8Ybbs4hdDH5JLlGb8pa2dfrEbr5aFnBnr6N6aS9
 /9HxVNszuyMpJHb4gMkhkffBBvZAHt1UjnOGar0ZNr44prG1pi8sV9hSguSxyHxiDciUUzjFsPz
 if4I9y5kStnZV2ics2c590n115OmvAyGrbLARpIQWkIO2csO6rAqu1OCXxVrtHgTAMBZzDLWs2F
 XCabzI145J7SckchO2YJ3bJHLFrHdOOjlDnbcaEhXUDWsUs/I4ySPUAC3TWxVZyBlZunMZBJY4A
 QyKJr4IRMs6eWAYPfh99wLL+gWl+jXvVc/yzG+nsx3GOxu8bK6w9jzmPHNnACpM2nw5BkjYYbIj
 S4MlxxdEDdzE8yVGzsFGdoyNpilX28drbFPChzXbKomaFUW5/24RVu98PHpvYzOXO0Jm5Jyvgpv
 ophzAprE/qvAmUC9xksXDqP0jMsQXC6y/gwt3gkA==
X-Received: by 2002:a05:600c:e41a:b0:4bd:46dd:e650 with SMTP id
 5b1f17b1804b1-4bdcf85bdcdmr336144475e9.1.1798630339696; 
 Wed, 30 Dec 2026 03:32:19 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda3635415sm426495675e9.0.2026.12.30.03.32.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 03:32:19 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 11:32:18 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I011e4086ce4b187c69c85018c07c90712415957f
X-Gerrit-Change-Number: 2512
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2512?usp=email>
X-Gerrit-Commit: cc105928389721ea5ee84e1b05d054c4a63c5522
References: <gerrit.1798630336000.I011e4086ce4b187c69c85018c07c90712415957f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjMwMzM2MDAwLkkwMTFlNDA4NmNlNGIxODdjNjljODUwMThjMDdjOTA3MTI0MTU5NTdmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <12e2aa49a6deae290d204fae9683b8ab6fd2c4de-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xirus-0000000076P-2sSU
Subject: [Openvpn-devel] [M] Change in openvpn[master]: tls-crypt-v2: check
 max age before replying to clients
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3109081791320397555=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3109081791320397555==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/+OXIb6K9FI="; charset=UTF-8

--/+OXIb6K9FI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2512?usp=3Demail

to review the following change=2E
=


Change subject: tls-crypt-v2: check max age before replying to clients
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

tls-crypt-v2:=
 check max age before replying to clients

We only checked --tls-crypt-v2-m=
ax-age once a session was created=2E So a
UDP server would still reply to t=
he first packet of a client with an
expired key, complete the cookie handsh=
ake, and create a session, only
to then refuse the client=2E

Move the max =
age to the tls_wrap_ctx, so that the check is also applied
to packets we ha=
ndle before creating a session=2E Clients with a key that
is too old, or th=
at has no timestamp, now no longer get any reply from a
UDP server and will=
 time out=2E The server still logs why it refused the
client=2E For TCP not=
hing changes=2E

The --tls-crypt-v2-verify script still only runs after the=
 cookie
handshake, because running a script blocks the server=2E

Since any=
one who captured an expired wrapped key can now trigger the max
age errors =
with a single packet, log them as D_TLS_ERRORS instead of
M_WARN, like the =
other errors for such packets=2E

Change-Id: I011e4086ce4b187c69c85018c07c9=
0712415957f
Signed-off-by: Steffan Karger <steffan@karger=2Eme>
---
M src/o=
penvpn/init=2Ec
M src/openvpn/ssl_common=2Eh
M src/openvpn/tls_crypt=2Ec
M =
src/openvpn/tls_crypt=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
M tests/u=
nit_tests/openvpn/test_tls_crypt=2Ec
6 files changed, 95 insertions(+), 11 =
deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/=
changes/12/2512/1

diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec=

index 4737ec4=2E=2Eedb09a5 100644
--- a/src/openvpn/init=2Ec
+++ b/src/ope=
nvpn/init=2Ec
@@ -3370,8 +3370,8 @@
         if (options->tls_server)
     =
    {
             to=2Etls_wrap=2Etls_crypt_v2_server_key =3D c->c1=2Eks=
=2Etls_crypt_v2_server_key;
+            to=2Etls_wrap=2Etls_crypt_v2_max_a=
ge =3D c->options=2Etls_crypt_v2_max_age;
             to=2Etls_crypt_v2_ve=
rify_script =3D c->options=2Etls_crypt_v2_verify_script;
-            to=2E=
tls_crypt_v2_max_age =3D c->options=2Etls_crypt_v2_max_age;
             if=
 (options->ce=2Etls_crypt_v2_force_cookie)
             {
                 =
to=2Etls_wrap=2Eopt=2Eflags |=3D CO_FORCE_TLSCRYPTV2_COOKIE;
diff --git a/s=
rc/openvpn/ssl_common=2Eh b/src/openvpn/ssl_common=2Eh
index 3736cc2=2E=2E7=
168ef2 100644
--- a/src/openvpn/ssl_common=2Eh
+++ b/src/openvpn/ssl_common=
=2Eh
@@ -282,6 +282,8 @@
     struct crypto_options opt;              /**< =
Crypto state */
     struct buffer work;                     /**< Work buff=
er (only for --tls-crypt) */
     struct key_ctx tls_crypt_v2_server_key; /=
**< Decrypts client keys */
+    int tls_crypt_v2_max_age;               /*=
*< Maximum age of client keys in
+                                         =
    *   days, 0 for no limit */
     const struct buffer *tls_crypt_v2_wkc;=
  /**< Wrapped client key,
                                              * =
  sent to server */
     bool cleanup_key_ctx;                   /**< opt=
=2Ekey_ctx_bi is owned by
@@ -384,7 +386,6 @@
 
     bool tls_crypt_v2;
   =
  const char *tls_crypt_v2_verify_script;
-    int tls_crypt_v2_max_age;
 
=
     /** TLS handshake wrapping state */
     struct tls_wrap_ctx tls_wrap;=

diff --git a/src/openvpn/tls_crypt=2Ec b/src/openvpn/tls_crypt=2Ec
index 5=
617ad3=2E=2E2861115 100644
--- a/src/openvpn/tls_crypt=2Ec
+++ b/src/openvp=
n/tls_crypt=2Ec
@@ -532,14 +532,14 @@
 {
     if (BLENZ(tls_crypt_v2_metada=
ta) < 1 + sizeof(int64_t))
     {
-        msg(M_WARN, "ERROR: Client key m=
etadata is too small to contain a timestamp=2E");
+        msg(D_TLS_ERRORS=
, "ERROR: Client key metadata is too small to contain a timestamp=2E");
   =
      return false;
     }
 
     const uint8_t *metadata =3D CBPTR(tls_cry=
pt_v2_metadata);
     if (*metadata !=3D TLS_CRYPT_METADATA_TYPE_TIMESTAMP)=

     {
-        msg(M_WARN, "ERROR: Client key does not have a timestamp=
=2E");
+        msg(D_TLS_ERRORS, "ERROR: Client key does not have a timest=
amp=2E");
         return false;
     }
 
@@ -549,7 +549,7 @@
     int64_t =
max_age_in_seconds =3D (int64_t)max_days * 24 * 60 * 60;
     if (now - tim=
estamp > max_age_in_seconds)
     {
-        msg(M_WARN, "ERROR: Client key=
 is too old=2E");
+        msg(D_TLS_ERRORS, "ERROR: Client key is too old=
=2E");
         return false;
     }
     return true;
@@ -673,7 +673,8 @@
=
         goto error;
     }
 
-    if (opt && opt->tls_crypt_v2_max_age > 0=
 && !tls_crypt_v2_check_client_key_age(&tls_crypt_v2_metadata, opt->tls_cry=
pt_v2_max_age))
+    if (ctx->tls_crypt_v2_max_age > 0
+        && !tls_cry=
pt_v2_check_client_key_age(&tls_crypt_v2_metadata, ctx->tls_crypt_v2_max_ag=
e))
     {
         goto error;
     }
diff --git a/src/openvpn/tls_crypt=
=2Eh b/src/openvpn/tls_crypt=2Eh
index 8e5567f=2E=2Eb4bf423 100644
--- a/sr=
c/openvpn/tls_crypt=2Eh
+++ b/src/openvpn/tls_crypt=2Eh
@@ -199,7 +199,8 @@=

  * @param buf   Buffer containing a received P_CONTROL_HARD_RESET_CLIENT_=
V3
  *              message=2E
  * @param ctx   tls-wrap context to be init=
ialized with the client key=2E
- * @param opt   TLS options, used for \c tl=
s-crypt-v2-verify script=2E
+ * @param opt   TLS options, used for \c tls-c=
rypt-v2-verify script=2E  The
+ *              script is not run if this is=
 NULL=2E
  *
  * @returns true if a key was successfully extracted=2E
  */
=
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openv=
pn/test_pkt=2Ec
index 23f28b2=2E=2E34950bd 100644
--- a/tests/unit_tests/op=
envpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=2Ec
@@ -93,6 +93=
,32 @@
                           "-----END OpenVPN Static key V1-----\n"
 =
                          "</tls-auth>\n";
 
+static const char tls_crypt_v=
2_server_key[] =3D
+    "-----BEGIN OpenVPN tls-crypt-v2 server key-----\n"=

+    "Ia2XWSUJAgWX7bpHu1qXCkmiDO2ZM/YasZs3e4uayasgjblLO7n9BRIJg5LEzO7R\n"
=
+    "ugilb3ETPFPBr7zNMLW4/Td745emPvCpKyHabwsZeXih8cNQHgwyjCpEdL/a7xHH\n"
+=
    "hHGYMnGPbh9jnly9YbTc8ar/ZxOnTQjTHdosJaeTKMk=3D\n"
+    "-----END OpenV=
PN tls-crypt-v2 server key-----\n";
+
+static const char tls_crypt_v2_clien=
t_key[] =3D
+    "-----BEGIN OpenVPN tls-crypt-v2 client key-----\n"
+    "=
Lm43KRMlWHXMynOOGVmEQs51QjN7LhcqlhZ9XRzincFN+0iSpp1mfOUnB/oKXbKq\n"
+    "P=
yH1sToo0zjJKQ1Bkb/cprcORcQSW1vcIDnlTdbVnLlbciaGQ6ipr58zEeV65hSq\n"
+    "l5=
jtQynh+nojbdhHfx5b8W05dxZUbYdLzzqABQrl/ti2QX4u1jwzxTx43NrUbEWr\n"
+    "a6f=
tgZFQ7kkzYTFMVJmciPYnwqnzguPRSJGXoptXaYAtX1qz8ON46zft1Nr9Ss/O\n"
+    "uEAi=
4LYT3VIdKN0T6Yuld4+pKamYCA0fkz/VmhPYeWN00349k5b9VLFfBqyRlUZX\n"
+    "FF4nZ=
EgatKn+re+VMKg9DASfqxmgIz1+QMNAlpytZ+22742Xhr/WnjLdRo5f1it7\n"
+    "UhxqTf=
WqxnTvNLyVCE2jBQqzsHRfsVIej58ddZCOn45T7nwJD/r4GSLVJobO8TST\n"
+    "FzGUKlf=
URZ5X+lrMVpkFJhMZchfsXps4976YydBCmb5QKXDbYbcPW4Gfd4NZkNPo\n"
+    "EWo4pjIk=
9wge5mAntay1elQOMoTkbBGJxUdzzZ7eEND9JH0VJixic2wq4ZJwoGlp\n"
+    "zMNvlRklj=
18FtH7RcHpC68cJX5DH7mY+jpWFruYnE1+SHXpSQkYse6vdtg8zurMC\n"
+    "+Y5RbK1J5u=
3Ts/BKD8CzJGO0S/4jAOFGrQNUuk0GlAAT9NtyCNbUPob9Ssd2kfT0\n"
+    "R6csdyWDN2a=
ZRQNPapdLJhHuY/kWfnKIhwEr\n"
+    "-----END OpenVPN tls-crypt-v2 client key=
-----\n";
+
+/* Timestamp in the metadata of tls_crypt_v2_client_key */
+st=
atic const time_t tls_crypt_v2_client_key_created =3D 1792302135;
+
 const =
uint8_t client_reset_v2_none[] =3D { 0x38, 0x68, 0x91, 0x92, 0x3f, 0xa3, 0x=
10,
                                          0x34, 0x37, 0x00, 0x00, 0x00,=
 0x00, 0x00 };
 
@@ -785,6 +811,62 @@
     free_tas(&tas);
 }
 
+static voi=
d
+test_tls_decrypt_lite_tls_crypt_v2_max_age(void **ut_state)
+{
+    cons=
t time_t day =3D 24 * 60 * 60;
+    struct link_socket_actual from =3D { 0 =
};
+    struct tls_pre_decrypt_state state =3D { 0 };
+    struct session_i=
d client_id =3D { { 0, 1, 2, 3, 4, 5, 6, 7 } };
+    struct session_id serv=
er_id =3D { { 8, 9, 0, 9, 8, 7, 6, 2 } };
+
+    struct tls_auth_standalone=
 tas_server =3D { 0 };
+    tas_server=2Etls_wrap=2Eopt=2Eflags |=3D CO_IGN=
ORE_PACKET_ID;
+    tls_crypt_v2_init_server_key(&tas_server=2Etls_wrap=2Et=
ls_crypt_v2_server_key, false,
+                                 tls_crypt_=
v2_server_key, true);
+
+    struct buffer wkc =3D { 0 };
+    struct tls_a=
uth_standalone tas_client =3D { 0 };
+    struct frame frame =3D { =2Ebuf =
=3D { =2Eheadroom =3D 200, =2Epayload_size =3D 1400 }, 0 };
+    tas_client=
=2Eframe =3D frame;
+    tas_client=2Eworkbuf =3D alloc_buf(1600);
+    tas=
_client=2Etls_wrap=2Ework =3D alloc_buf(1600);
+    tas_client=2Etls_wrap=
=2Emode =3D TLS_WRAP_CRYPT;
+    tas_client=2Etls_wrap=2Eopt=2Eflags |=3D C=
O_PACKET_ID_LONG_FORM;
+    tls_crypt_v2_init_client_key(&tas_client=2Etls_=
wrap=2Eopt=2Ekey_ctx_bi,
+                                 &tas_client=2Etl=
s_wrap=2Eoriginal_wrap_keydata, &wkc,
+                                 tls=
_crypt_v2_client_key, true);
+    tas_client=2Etls_wrap=2Etls_crypt_v2_wkc =
=3D &wkc;
+    packet_id_init(&tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, =
5, "UNITTEST", 0);
+
+    now =3D tls_crypt_v2_client_key_created;
+    uin=
t8_t header =3D 0 | (P_CONTROL_HARD_RESET_CLIENT_V3 << P_OPCODE_SHIFT);
+  =
  struct buffer buf =3D tls_reset_standalone(&tas_client=2Etls_wrap, &tas_c=
lient, &client_id,
+                                             &server_id=
, header, false);
+
+    tas_server=2Etls_wrap=2Etls_crypt_v2_max_age =3D 3=
0;
+    now =3D tls_crypt_v2_client_key_created + 29 * day;
+    enum first=
_packet_verdict verdict =3D tls_pre_decrypt_lite(&tas_server, &state, &from=
, &buf);
+    assert_int_equal(verdict, VERDICT_VALID_RESET_V3);
+    free_=
tls_pre_decrypt_state(&state);
+
+    now =3D tls_crypt_v2_client_key_creat=
ed + 31 * day;
+    verdict =3D tls_pre_decrypt_lite(&tas_server, &state, &=
from, &buf);
+    assert_int_equal(verdict, VERDICT_INVALID);
+    free_tls=
_pre_decrypt_state(&state);
+
+    tas_server=2Etls_wrap=2Etls_crypt_v2_max=
_age =3D 0;
+    verdict =3D tls_pre_decrypt_lite(&tas_server, &state, &fro=
m, &buf);
+    assert_int_equal(verdict, VERDICT_VALID_RESET_V3);
+    free=
_tls_pre_decrypt_state(&state);
+
+    packet_id_free(&tas_client=2Etls_wra=
p=2Eopt=2Epacket_id);
+    free_buf(&wkc);
+    free_key_ctx(&tas_server=2E=
tls_wrap=2Etls_crypt_v2_server_key);
+    free_tas(&tas_client);
+    free_=
tas(&tas_server);
+}
+
 /* Wrap a probe request as a standalone P_CONTROL_V=
2 with the client side of a
  * tls-auth/tls-crypt pair (or with neither), =
run it through the server's
  * stateless first-packet path, and check the =
verdict, the recovered session id
@@ -1097,6 +1179,7 @@
         cmocka_uni=
t_test(test_generate_reset_packet_resend_wkc),
         cmocka_unit_test(te=
st_generate_reset_packet_tls_auth),
         cmocka_unit_test(test_wkc_not_=
appended_without_key),
+        cmocka_unit_test(test_tls_decrypt_lite_tls_=
crypt_v2_max_age),
         cmocka_unit_test(test_control_v2_standalone_pla=
in),
         cmocka_unit_test(test_control_v2_standalone_tls_auth),
      =
   cmocka_unit_test(test_control_v2_standalone_tls_crypt),
diff --git a/tes=
ts/unit_tests/openvpn/test_tls_crypt=2Ec b/tests/unit_tests/openvpn/test_tl=
s_crypt=2Ec
index 00de73a=2E=2Ea616270 100644
--- a/tests/unit_tests/openvp=
n/test_tls_crypt=2Ec
+++ b/tests/unit_tests/openvpn/test_tls_crypt=2Ec
@@ -=
700,12 +700,10 @@
     struct tls_wrap_ctx wrap_ctx =3D {
         =2Emode =
=3D TLS_WRAP_CRYPT,
         =2Etls_crypt_v2_server_key =3D ctx->server_key=
s=2Eencrypt,
+        =2Etls_crypt_v2_max_age =3D 30,
     };
 
-    struct=
 tls_options tls_options =3D {
-        =2Etls_crypt_v2_max_age =3D 30
-   =
 };
-
+    struct tls_options tls_options =3D { 0 };
 
     struct buffer t=
mp =3D create_client_key_input(ctx, 29);
     assert_true(tls_crypt_v2_extr=
act_client_key(&tmp, &wrap_ctx, &tls_options));

-- 
To view, visit https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2512?usp=3Demail
To unsubscribe, or for=
 help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: I011e4086ce4b187c69c85018c07c90712415957f
Ge=
rrit-Change-Number: 2512
Gerrit-PatchSet: 1
Gerrit-Owner: Steffan Karger <s=
teffan@karger=2Eme>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerr=
it-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--/+OXIb6K9FI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Steffan Karger would like Arn=
e Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2512?usp=3Demail">View Change</a></p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">tls-crypt-v2: check max age before replying to clients<br><br=
>We only checked --tls-crypt-v2-max-age once a session was created=2E So a<=
br>UDP server would still reply to the first packet of a client with an<br>=
expired key, complete the cookie handshake, and create a session, only<br>t=
o then refuse the client=2E<br><br>Move the max age to the tls_wrap_ctx, so=
 that the check is also applied<br>to packets we handle before creating a s=
ession=2E Clients with a key that<br>is too old, or that has no timestamp, =
now no longer get any reply from a<br>UDP server and will time out=2E The s=
erver still logs why it refused the<br>client=2E For TCP nothing changes=2E=
<br><br>The --tls-crypt-v2-verify script still only runs after the cookie<b=
r>handshake, because running a script blocks the server=2E<br><br>Since any=
one who captured an expired wrapped key can now trigger the max<br>age erro=
rs with a single packet, log them as D_TLS_ERRORS instead of<br>M_WARN, lik=
e the other errors for such packets=2E<br><br>Change-Id: I011e4086ce4b187c6=
9c85018c07c90712415957f<br>Signed-off-by: Steffan Karger &lt;steffan@karger=
=2Eme&gt;<br>---<br>M src/openvpn/init=2Ec<br>M src/openvpn/ssl_common=2Eh<=
br>M src/openvpn/tls_crypt=2Ec<br>M src/openvpn/tls_crypt=2Eh<br>M tests/un=
it_tests/openvpn/test_pkt=2Ec<br>M tests/unit_tests/openvpn/test_tls_crypt=
=2Ec<br>6 files changed, 95 insertions(+), 11 deletions(-)<br><br></pre><pr=
e class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes=
/12/2512/1</pre><pre style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;"><span>diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec=
</span><br><span>index 4737ec4=2E=2Eedb09a5 100644</span><br><span>--- a/sr=
c/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec</span><br><sp=
an>@@ -3370,8 +3370,8 @@</span><br><span>         if (options-&gt;tls_serve=
r)</span><br><span>         {</span><br><span>             to=2Etls_wrap=2E=
tls_crypt_v2_server_key =3D c-&gt;c1=2Eks=2Etls_crypt_v2_server_key;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            to=2Etls_wrap=
=2Etls_crypt_v2_max_age =3D c-&gt;options=2Etls_crypt_v2_max_age;</span><br=
><span>             to=2Etls_crypt_v2_verify_script =3D c-&gt;options=2Etls=
_crypt_v2_verify_script;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-            to=2Etls_crypt_v2_max_age =3D c-&gt;options=2Etls_crypt_v2_m=
ax_age;</span><br><span>             if (options-&gt;ce=2Etls_crypt_v2_forc=
e_cookie)</span><br><span>             {</span><br><span>                 t=
o=2Etls_wrap=2Eopt=2Eflags |=3D CO_FORCE_TLSCRYPTV2_COOKIE;</span><br><span=
>diff --git a/src/openvpn/ssl_common=2Eh b/src/openvpn/ssl_common=2Eh</span=
><br><span>index 3736cc2=2E=2E7168ef2 100644</span><br><span>--- a/src/open=
vpn/ssl_common=2Eh</span><br><span>+++ b/src/openvpn/ssl_common=2Eh</span><=
br><span>@@ -282,6 +282,8 @@</span><br><span>     struct crypto_options opt=
;              /**&lt; Crypto state */</span><br><span>     struct buffer w=
ork;                     /**&lt; Work buffer (only for --tls-crypt) */</spa=
n><br><span>     struct key_ctx tls_crypt_v2_server_key; /**&lt; Decrypts c=
lient keys */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    in=
t tls_crypt_v2_max_age;               /**&lt; Maximum age of client keys in=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
                          *   days, 0 for no limit */</span><br><span>     =
const struct buffer *tls_crypt_v2_wkc;  /**&lt; Wrapped client key,</span><=
br><span>                                              *   sent to server *=
/</span><br><span>     bool cleanup_key_ctx;                   /**&lt; opt=
=2Ekey_ctx_bi is owned by</span><br><span>@@ -384,7 +386,6 @@</span><br><sp=
an> </span><br><span>     bool tls_crypt_v2;</span><br><span>     const cha=
r *tls_crypt_v2_verify_script;</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    int tls_crypt_v2_max_age;</span><br><span> </span><br><span>  =
   /** TLS handshake wrapping state */</span><br><span>     struct tls_wrap=
_ctx tls_wrap;</span><br><span>diff --git a/src/openvpn/tls_crypt=2Ec b/src=
/openvpn/tls_crypt=2Ec</span><br><span>index 5617ad3=2E=2E2861115 100644</s=
pan><br><span>--- a/src/openvpn/tls_crypt=2Ec</span><br><span>+++ b/src/ope=
nvpn/tls_crypt=2Ec</span><br><span>@@ -532,14 +532,14 @@</span><br><span> {=
</span><br><span>     if (BLENZ(tls_crypt_v2_metadata) &lt; 1 + sizeof(int6=
4_t))</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        msg(M_WARN, &quot;ERROR: Client key metadata is too small to=
 contain a timestamp=2E&quot;);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        msg(D_TLS_ERRORS, &quot;ERROR: Client key metadata is t=
oo small to contain a timestamp=2E&quot;);</span><br><span>         return =
false;</span><br><span>     }</span><br><span> </span><br><span>     const =
uint8_t *metadata =3D CBPTR(tls_crypt_v2_metadata);</span><br><span>     if=
 (*metadata !=3D TLS_CRYPT_METADATA_TYPE_TIMESTAMP)</span><br><span>     {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_WARN, &q=
uot;ERROR: Client key does not have a timestamp=2E&quot;);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        msg(D_TLS_ERRORS, &quot;ERRO=
R: Client key does not have a timestamp=2E&quot;);</span><br><span>        =
 return false;</span><br><span>     }</span><br><span> </span><br><span>@@ =
-549,7 +549,7 @@</span><br><span>     int64_t max_age_in_seconds =3D (int64=
_t)max_days * 24 * 60 * 60;</span><br><span>     if (now - timestamp &gt; m=
ax_age_in_seconds)</span><br><span>     {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        msg(M_WARN, &quot;ERROR: Client key is too old=
=2E&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
msg(D_TLS_ERRORS, &quot;ERROR: Client key is too old=2E&quot;);</span><br><=
span>         return false;</span><br><span>     }</span><br><span>     ret=
urn true;</span><br><span>@@ -673,7 +673,8 @@</span><br><span>         goto=
 error;</span><br><span>     }</span><br><span> </span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    if (opt &amp;&amp; opt-&gt;tls_crypt_v2_max_=
age &gt; 0 &amp;&amp; !tls_crypt_v2_check_client_key_age(&amp;tls_crypt_v2_=
metadata, opt-&gt;tls_crypt_v2_max_age))</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    if (ctx-&gt;tls_crypt_v2_max_age &gt; 0</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        &amp;&amp; !tls_crypt_=
v2_check_client_key_age(&amp;tls_crypt_v2_metadata, ctx-&gt;tls_crypt_v2_ma=
x_age))</span><br><span>     {</span><br><span>         goto error;</span><=
br><span>     }</span><br><span>diff --git a/src/openvpn/tls_crypt=2Eh b/sr=
c/openvpn/tls_crypt=2Eh</span><br><span>index 8e5567f=2E=2Eb4bf423 100644</=
span><br><span>--- a/src/openvpn/tls_crypt=2Eh</span><br><span>+++ b/src/op=
envpn/tls_crypt=2Eh</span><br><span>@@ -199,7 +199,8 @@</span><br><span>  *=
 @param buf   Buffer containing a received P_CONTROL_HARD_RESET_CLIENT_V3</=
span><br><span>  *              message=2E</span><br><span>  * @param ctx  =
 tls-wrap context to be initialized with the client key=2E</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">- * @param opt   TLS options, used for =
\c tls-crypt-v2-verify script=2E</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * @param opt   TLS options, used for \c tls-crypt-v2-verify s=
cript=2E  The</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *    =
          script is not run if this is NULL=2E</span><br><span>  *</span><b=
r><span>  * @returns true if a key was successfully extracted=2E</span><br>=
<span>  */</span><br><span>diff --git a/tests/unit_tests/openvpn/test_pkt=
=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>index 23f28b2=
=2E=2E34950bd 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_pk=
t=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br=
><span>@@ -93,6 +93,32 @@</span><br><span>                           &quot;=
-----END OpenVPN Static key V1-----\n&quot;</span><br><span>               =
            &quot;&lt;/tls-auth&gt;\n&quot;;</span><br><span> </span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+static const char tls_crypt_v2_s=
erver_key[] =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
&quot;-----BEGIN OpenVPN tls-crypt-v2 server key-----\n&quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    &quot;Ia2XWSUJAgWX7bpHu1qXCkm=
iDO2ZM/YasZs3e4uayasgjblLO7n9BRIJg5LEzO7R\n&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    &quot;ugilb3ETPFPBr7zNMLW4/Td745emPvCpKyH=
abwsZeXih8cNQHgwyjCpEdL/a7xHH\n&quot;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    &quot;hHGYMnGPbh9jnly9YbTc8ar/ZxOnTQjTHdosJaeTKMk=3D\=
n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;--=
---END OpenVPN tls-crypt-v2 server key-----\n&quot;;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static const char tls_crypt_v2_client_key[] =3D</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    &quot;-----BEGIN OpenVPN tls=
-crypt-v2 client key-----\n&quot;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    &quot;Lm43KRMlWHXMynOOGVmEQs51QjN7LhcqlhZ9XRzincFN+0iSpp1=
mfOUnB/oKXbKq\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    &quot;PyH1sToo0zjJKQ1Bkb/cprcORcQSW1vcIDnlTdbVnLlbciaGQ6ipr58zEeV65hS=
q\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;=
l5jtQynh+nojbdhHfx5b8W05dxZUbYdLzzqABQrl/ti2QX4u1jwzxTx43NrUbEWr\n&quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;a6ftgZFQ7kkz=
YTFMVJmciPYnwqnzguPRSJGXoptXaYAtX1qz8ON46zft1Nr9Ss/O\n&quot;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    &quot;uEAi4LYT3VIdKN0T6Yuld4+p=
KamYCA0fkz/VmhPYeWN00349k5b9VLFfBqyRlUZX\n&quot;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    &quot;FF4nZEgatKn+re+VMKg9DASfqxmgIz1+QMNA=
lpytZ+22742Xhr/WnjLdRo5f1it7\n&quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    &quot;UhxqTfWqxnTvNLyVCE2jBQqzsHRfsVIej58ddZCOn45T7nwJ=
D/r4GSLVJobO8TST\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    &quot;FzGUKlfURZ5X+lrMVpkFJhMZchfsXps4976YydBCmb5QKXDbYbcPW4Gfd4NZ=
kNPo\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &qu=
ot;EWo4pjIk9wge5mAntay1elQOMoTkbBGJxUdzzZ7eEND9JH0VJixic2wq4ZJwoGlp\n&quot;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;zMNvlRklj=
18FtH7RcHpC68cJX5DH7mY+jpWFruYnE1+SHXpSQkYse6vdtg8zurMC\n&quot;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    &quot;+Y5RbK1J5u3Ts/BKD8CzJ=
GO0S/4jAOFGrQNUuk0GlAAT9NtyCNbUPob9Ssd2kfT0\n&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    &quot;R6csdyWDN2aZRQNPapdLJhHuY/kWfnK=
IhwEr\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &q=
uot;-----END OpenVPN tls-crypt-v2 client key-----\n&quot;;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+/* Timestamp in the metadata of tls_crypt_v2_client_key=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static const tim=
e_t tls_crypt_v2_client_key_created =3D 1792302135;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> const uint8_t client_re=
set_v2_none[] =3D { 0x38, 0x68, 0x91, 0x92, 0x3f, 0xa3, 0x10,</span><br><sp=
an>                                          0x34, 0x37, 0x00, 0x00, 0x00, =
0x00, 0x00 };</span><br><span> </span><br><span>@@ -785,6 +811,62 @@</span>=
<br><span>     free_tas(&amp;tas);</span><br><span> }</span><br><span> </sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+test_tls_decrypt_lite_tls_crypt=
_v2_max_age(void **ut_state)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const=
 time_t day =3D 24 * 60 * 60;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct link_socket_actual from =3D { 0 };</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct tls_pre_decrypt_state state =
=3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t session_id client_id =3D { { 0, 1, 2, 3, 4, 5, 6, 7 } };</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    struct session_id server_id =3D =
{ { 8, 9, 0, 9, 8, 7, 6, 2 } };</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct tls_auth_standalone tas_server =3D { 0 };</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    tas_server=2Etls_wrap=2Eopt=2Eflags |=3D CO_I=
GNORE_PACKET_ID;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 tls_crypt_v2_init_server_key(&amp;tas_server=2Etls_wrap=2Etls_crypt_v2_ser=
ver_key, false,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
                             tls_crypt_v2_server_key, true);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    struct buffer wkc =3D { 0 };</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    struct tls_auth_standalone tas_clien=
t =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct frame frame =3D { =2Ebuf =3D { =2Eheadroom =3D 200, =2Epayload_size =3D=
 1400 }, 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ta=
s_client=2Eframe =3D frame;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    tas_client=2Eworkbuf =3D alloc_buf(1600);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    tas_client=2Etls_wrap=2Ework =3D allo=
c_buf(1600);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tas=
_client=2Etls_wrap=2Emode =3D TLS_WRAP_CRYPT;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    tas_client=2Etls_wrap=2Eopt=2Eflags |=3D CO_P=
ACKET_ID_LONG_FORM;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    tls_crypt_v2_init_client_key(&amp;tas_client=2Etls_wrap=2Eopt=2Ekey_ctx=
_bi,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
                  &amp;tas_client=2Etls_wrap=2Eoriginal_wrap_keydata, &amp;=
wkc,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
                  tls_crypt_v2_client_key, true);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    tas_client=2Etls_wrap=2Etls_crypt_v2_wkc =
=3D &amp;wkc;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pa=
cket_id_init(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNIT=
TEST&quot;, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    now =3D tls_crypt_v=
2_client_key_created;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    uint8_t header =3D 0 | (P_CONTROL_HARD_RESET_CLIENT_V3 &lt;&lt; P_OPC=
ODE_SHIFT);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct buffer buf =3D tls_reset_standalone(&amp;tas_client=2Etls_wrap, &amp;tas=
_client, &amp;client_id,</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                                             &amp;server_id, header, f=
alse);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    tas_server=2Etls_wrap=2Etls_=
crypt_v2_max_age =3D 30;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    now =3D tls_crypt_v2_client_key_created + 29 * day;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    enum first_packet_verdict verd=
ict =3D tls_pre_decrypt_lite(&amp;tas_server, &amp;state, &amp;from, &amp;b=
uf);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_=
equal(verdict, VERDICT_VALID_RESET_V3);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    free_tls_pre_decrypt_state(&amp;state);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    now =3D tls_crypt_v2_client_key_created + 31 *=
 day;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    verdict =
=3D tls_pre_decrypt_lite(&amp;tas_server, &amp;state, &amp;from, &amp;buf);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equa=
l(verdict, VERDICT_INVALID);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    free_tls_pre_decrypt_state(&amp;state);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    tas_server=2Etls_wrap=2Etls_crypt_v2_max_age =3D 0;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    verdict =3D tls_pre_=
decrypt_lite(&amp;tas_server, &amp;state, &amp;from, &amp;buf);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(verdict, V=
ERDICT_VALID_RESET_V3);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    free_tls_pre_decrypt_state(&amp;state);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    packet_id_free(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_buf(&amp;wk=
c);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_key_ctx=
(&amp;tas_server=2Etls_wrap=2Etls_crypt_v2_server_key);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    free_tas(&amp;tas_client);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    free_tas(&amp;tas_server=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /* Wrap a probe r=
equest as a standalone P_CONTROL_V2 with the client side of a</span><br><sp=
an>  * tls-auth/tls-crypt pair (or with neither), run it through the server=
&#39;s</span><br><span>  * stateless first-packet path, and check the verdi=
ct, the recovered session id</span><br><span>@@ -1097,6 +1179,7 @@</span><b=
r><span>         cmocka_unit_test(test_generate_reset_packet_resend_wkc),</=
span><br><span>         cmocka_unit_test(test_generate_reset_packet_tls_aut=
h),</span><br><span>         cmocka_unit_test(test_wkc_not_appended_without=
_key),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmock=
a_unit_test(test_tls_decrypt_lite_tls_crypt_v2_max_age),</span><br><span>  =
       cmocka_unit_test(test_control_v2_standalone_plain),</span><br><span>=
         cmocka_unit_test(test_control_v2_standalone_tls_auth),</span><br><=
span>         cmocka_unit_test(test_control_v2_standalone_tls_crypt),</span=
><br><span>diff --git a/tests/unit_tests/openvpn/test_tls_crypt=2Ec b/tests=
/unit_tests/openvpn/test_tls_crypt=2Ec</span><br><span>index 00de73a=2E=2Ea=
616270 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_tls_crypt=
=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_tls_crypt=2Ec</spa=
n><br><span>@@ -700,12 +700,10 @@</span><br><span>     struct tls_wrap_ctx =
wrap_ctx =3D {</span><br><span>         =2Emode =3D TLS_WRAP_CRYPT,</span><=
br><span>         =2Etls_crypt_v2_server_key =3D ctx-&gt;server_keys=2Eencr=
ypt,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2Etls_=
crypt_v2_max_age =3D 30,</span><br><span>     };</span><br><span> </span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    struct tls_options tls_opt=
ions =3D {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =2E=
tls_crypt_v2_max_age =3D 30</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    };</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_options tls_o=
ptions =3D { 0 };</span><br><span> </span><br><span>     struct buffer tmp =
=3D create_client_key_input(ctx, 29);</span><br><span>     assert_true(tls_=
crypt_v2_extract_client_key(&amp;tmp, &amp;wrap_ctx, &amp;tls_options));</s=
pan><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2512?usp=3Demail">change 2512</a>=2E To unsubscribe, or for help=
 writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sche=
ma=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:=
//schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2512?usp=3Demail"/><meta itemprop=3D"name" conten=
t=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Messag=
eType: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvp=
n </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div sty=
le=3D"display:none"> Gerrit-Change-Id: I011e4086ce4b187c69c85018c07c9071241=
5957f </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2512 </div>=

<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"displ=
ay:none"> Gerrit-Owner: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-de=
vel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>

</body></html>
--/+OXIb6K9FI=--


--===============3109081791320397555==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3109081791320397555==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3109081791320397555==--

