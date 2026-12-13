Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B99606A327
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PdYsgPo1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VAWyG28o;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=W1bNb4LJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dQd+xh22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7fU260EEYsso0dlxLdCAV7CA111OWuZrwiWOREM4+M8=; b=PdYsgPo1m/snYMJiD9WSZtG8mR
	IeW/gu/EPdUk/URQpKqFxa5/kk2cubLvMkMMb48eDuuixT2OPJBAY2AhDDPIUqGEkBRFYDTfNoV6I
	drS/dewwdMEUOsYpRCCEDhQTzzDASM3+rLpb9Xj+5itG8cAurwbO2LWYCITeXYWP1XyI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmqW-000000000jL-0Av2;
	Sun, 13 Dec 2026 16:54:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcmqT-000000000jC-27tH
 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:54:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=s6do8yxO34C4wEuE96weolwDTMWcR1fH85hJVe38bFU=; b=VAWyG28onoS8OeqjB1yEMow8ff
 Kf7AWm7FXN/8ZTCpJaVmUvW7/iiuAuNRvHSvz7rxY+yQo3irL2a92gKmD8gvH+HIlLpPBlqhc1cZo
 g7ZgzGvtUVNsiAiL/NJU8AelUoB4P8kycZLOY2n6IUwznwryT1CjFdM0DveNvLK7qR58=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=s6do8yxO34C4wEuE96weolwDTMWcR1fH85hJVe38bFU=; b=W1bNb4LJ9mBAmk4ngopU86YJDg
 rw/jyY+ct4bJrsWsPFEnBaagTSbHoN2rQIsf6dS/fQt2p1w1MNMsVBVz8C7nHIvXYJv0ZeWYrTN/h
 9ktQ4+6/2wAijiiLJmz++cFH/KPGNLetc4j6Es19ZAUH3zKUdHkaXg2i6sBQsvOHJ+e8=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcmqS-000000000KE-0Fq8 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:54:45 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bc1ec9e134so13098815e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 08:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797180877; x=1797785677; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=s6do8yxO34C4wEuE96weolwDTMWcR1fH85hJVe38bFU=;
 b=dQd+xh22Jx/aIoJPtswDv2bNBLoAoIBSJDFoc5ZRYBD2yITfEVvVG/sIsiASVd/MAx
 lyVC0AnG/IBfAMZCIzIWvPJeZ76MpdqO8Cbj7EhW4z7Yw2FTcy79k4uZLB64XD9pX3yu
 3dNCPNZMXRREV+6TA3N/hCHl6DMjVbjZNM5GMtlnnJ4lO4TAXQS81AnsBZrdTp3OYR5j
 o6bwOCPa/Ypi/whX+ON3F62qIHPnJsDLngi12zG/NGgUTuVzDwbD14Sm+P3+x5p2/mYG
 KUZe0NoKVaYX26Sag/3PP8EZzYSMwIeyoK9FpMpEacUyzurbAitO03qYnmCg/ZbaL8EE
 HJUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797180877; x=1797785677;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=s6do8yxO34C4wEuE96weolwDTMWcR1fH85hJVe38bFU=;
 b=S16jClxXvSLAp2lGAHtHrFCarFJD7fQJNACAWHZ796YW921RdbZZIiwGNFUdRvOGP/
 nh1OGRSoLCOWTQ1P2hGcUCBbV5ilNFLq3pDfsgrwAs5mPz5TVmaWG/Tmz8HQgVNY4Lk2
 f5LaTJRYbs2j11dAlmG4gvpTaMmL9/AK7iHOXMce+pFyC3VA8QZGkWQU2DJ0MKvP8EaX
 5+1pD2KBG4s9Dqc+6+G+4215JiZ2rQomZHO+06hAp8orwqIHy7TyfdyoaK1Tg1xbC525
 evv91NfY7fbRHBCgF+k0Vh76AWZJoOcpwPOaEn1hMyWRRx7UK/tqdSFuHOUnY9p+JtGE
 xQug==
X-Gm-Message-State: APuU4Z8wmNo44DCGn/53TfUhmpbh3VPmOS5b4C7yhUf/Rlykusdk9Vp1
 nC0sf8XPtmD4bJc7fKRxNRof0pjSjarkF5YGS4bnhcZm2Mn8L5iO3T0UqJWoln7+euJ/UMQvoUQ
 tt3nQMi2hltrTpbJ3JyGjRZJTfCl81uuv/fqOPK0jD/w67Lj0rQNFVjSzGesJsYULI9Nr
X-Gm-Gg: AZFdTZdDWdl26IMXp2ttI6lVeL1h8vdiGe3Nqp8osyI2D30f2QljirJ08p+Aa87Yu30
 UySY0cJx9xGY3aX6ylUqW5SQa4zFzmsdA0HdiYbXPqj16OnZKehRRgYrUzymICtJ8DlnnKDGamv
 /qFHSN+eTCmJ/9q8Ur0qNws0k3ulOjSnBfbP+pIFCKjtvkPWItr009HaOfgaR0twMlODOgnlpJd
 jnQ9tvXug7bFpucWRGCyhBcueocUqVAVhX6iO20q/u+ahvu0OqEM4jai8hwdlrNAxbW0oAj8KQp
 BIt0iwMoR+keUGaoslwEdnO4fmgyV+2G11PqxuUmj6HKUZialrk19SnX7LRXAGUsU37/UXx1xQL
 KPyBtSqtEBnrrrJrrEgT3pbsrn7y+hdsccIKit11DmdBgt5m2pTU25e0MmE9AcYFHGcaQ3pUWPN
 p1I9fBITSFtwJQGzIF/NKkfOBHB7PNnY76Od3vcFySYqnrZOioiHLyMmgtvdg1b+LJrYcrcxB5T
 XA5kgP2FA6IFACFJqvA7jVzoZcyt8gEoD6NuLFIW2UZSgSVMvXwmKnwa2d5uRX8WmRE0GIYSUq6
 4cJE0C3vklBXmT4bCmz+Yn6NEIdwcu8Iux74uVcyaAUZZbQJkclFUf/cNM7gxlryIkmkV8C2vA9
 lPEDBeEvMzeqppIwBJ1gaCIsv8EWdKrEb5Gf0bw9oOvafIrkdzfcu9D/po2vcGM7bLJl3wlDqGU
 GFfMzEDEdbH6iM97mGgS9yKiGPC1mHHZXjTJ8P
X-Received: by 2002:a05:600c:1d0d:b0:4bc:1bdd:f603 with SMTP id
 5b1f17b1804b1-4bc3688e275mr70743115e9.11.1797180877273; 
 Sun, 13 Dec 2026 08:54:37 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd83021f3bsm9891395e9.1.2026.12.13.08.54.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 08:54:36 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 13 Dec 2026 16:54:35 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe
X-Gerrit-Change-Number: 2421
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2421?usp=email>
X-Gerrit-Commit: aa858db8e7c12fab62826d585f3a283acefc38a3
In-Reply-To: <gerrit.1797004363000.I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe@gerrit.openvpn.net>
References: <gerrit.1797004363000.I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkk0ZjhkZGEzMWUzZTRjZmQ3Y2E4ODk1ZTA3NzFlNmMzZDBhZjRlN2ZlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <23358190732bcfc14c54ce495215a4e4684c74fc-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcmqS-000000000KE-0Fq8
Subject: [Openvpn-devel] [S] Change in openvpn[master]: buffer: Switch
 buf_parse param size to size_t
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============9016215907227853514=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9016215907227853514==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="SxnIHfP4nok="; charset=UTF-8

--SxnIHfP4nok=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
421?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: buffer: Switch buf_p=
arse param size to size_t
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

buffer: Switch buf_parse param size to size_t

Most callers a=
lready used it that way, switch the
few remaining ones over=2E

Change-Id: =
I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe
Signed-off-by: Frank Lichtenheld =
<frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>=

Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421
Message-Id: <2=
0261212212333=2E3730-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-arc=
hive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42648=2Ehtml
Signed-o=
ff-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/buffer=2Ec
=
M src/openvpn/buffer=2Eh
M src/openvpn/misc=2Ec
M src/openvpn/options_parse=
=2Ec
M src/openvpn/pool=2Ec
5 files changed, 9 insertions(+), 17 deletions(=
-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/21/=
2421/3

diff --git a/src/openvpn/buffer=2Ec b/src/openvpn/buffer=2Ec
index =
c33a987=2E=2E126de0c 100644
--- a/src/openvpn/buffer=2Ec
+++ b/src/openvpn/=
buffer=2Ec
@@ -780,10 +780,10 @@
  */
 
 bool
-buf_parse(struct buffer *buf=
, const int delim, char *line, const int size)
+buf_parse(struct buffer *bu=
f, const int delim, char *line, const size_t size)
 {
     bool eol =3D fal=
se;
-    int n =3D 0;
+    size_t n =3D 0;
     int c;
 
     ASSERT(size >=
 0);
diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=2Eh
index 32b=
49d3=2E=2E09ef677 100644
--- a/src/openvpn/buffer=2Eh
+++ b/src/openvpn/buf=
fer=2Eh
@@ -913,7 +913,7 @@
  *         extracted; true otherwise (includin=
g when a delimiter was found
  *         or \c line was truncated)=2E
  */
=
-bool buf_parse(struct buffer *buf, const int delim, char *line, const int =
size);
+bool buf_parse(struct buffer *buf, const int delim, char *line, con=
st size_t size);
 
 /** @name Hex Dump
  *  @brief Output a binary buffer t=
o a hex string and return it=2E
diff --git a/src/openvpn/misc=2Ec b/src/ope=
nvpn/misc=2Ec
index 9a307a2=2E=2E3986a31 100644
--- a/src/openvpn/misc=2Ec
=
+++ b/src/openvpn/misc=2Ec
@@ -133,7 +133,7 @@
         return NULL;
     }=

 
-    const int work_len =3D (int)len + 1;
+    const size_t work_len =3D=
 len + 1;
     char *work =3D (char *)gc_malloc(work_len, false, gc);
 
   =
  struct buffer b;
diff --git a/src/openvpn/options_parse=2Ec b/src/openvpn=
/options_parse=2Ec
index 0a5eae5=2E=2E404f914 100644
--- a/src/openvpn/opti=
ons_parse=2Ec
+++ b/src/openvpn/options_parse=2Ec
@@ -234,17 +234,13 @@
   =
  } u;
 };
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diag=
nostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 =
static bool
-in_src_get(const struct in_src *is, char *line, const int size=
)
+in_src_get(const struct in_src *is, char *line, const size_t size)
 {
  =
   if (is->type =3D=3D IS_TYPE_FP)
     {
-        return BOOL_CAST(fgets(l=
ine, size, is->u=2Efp));
+        ASSERT(size <=3D INT_MAX);
+        retur=
n BOOL_CAST(fgets(line, (int)size, is->u=2Efp));
     }
     else if (is->t=
ype =3D=3D IS_TYPE_BUF)
     {
@@ -284,7 +280,7 @@
         if (!buf_safe(&=
buf, strlen(line) + 1))
         {
             /* Increase buffer size */
=
-            struct buffer buf2 =3D alloc_buf(buf=2Ecapacity * 2);
+       =
     struct buffer buf2 =3D alloc_buf(buf_forward_capacity_total(&buf) * 2)=
;
             ASSERT(buf_copy(&buf2, &buf));
             buf_clear(&buf);=

             free_buf(&buf);
@@ -303,10 +299,6 @@
     return ret;
 }
 
-#=
if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#en=
dif
-
 static int
 check_inline_file(const struct in_src *is, char *p[], st=
ruct gc_arena *gc)
 {
diff --git a/src/openvpn/pool=2Ec b/src/openvpn/pool=
=2Ec
index eafd553=2E=2E9ee7601 100644
--- a/src/openvpn/pool=2Ec
+++ b/src=
/openvpn/pool=2Ec
@@ -589,7 +589,7 @@
 void
 ifconfig_pool_read(struct ifco=
nfig_pool_persist *persist, struct ifconfig_pool *pool)
 {
-    const int b=
uf_size =3D 128;
+    const size_t buf_size =3D 128;
 
     update_time();
=
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4f8dda31e3=
e4cfd7ca8895e0771e6c3d0af4e7fe
Gerrit-Change-Number: 2421
Gerrit-PatchSet: =
3
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Co=
jocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>

--SxnIHfP4nok=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2421?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">buffer: Switch buf_parse param size to size_t<br><br>Most callers alrea=
dy used it that way, switch the<br>few remaining ones over=2E<br><br>Change=
-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe<br>Signed-off-by: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;ra=
zvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2421<br>Message-Id: &lt;20261212212333=2E3730-1-gert@greenie=2Emuc=
=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Eso=
urceforge=2Enet/msg42648=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@gre=
enie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/buffer=2Ec<br>M src/openvpn/buf=
fer=2Eh<br>M src/openvpn/misc=2Ec<br>M src/openvpn/options_parse=2Ec<br>M s=
rc/openvpn/pool=2Ec<br>5 files changed, 9 insertions(+), 17 deletions(-)<br=
><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/21/2421/3</pre><pre style=3D"font-family: monospace,monospac=
e; white-space: pre-wrap;"><span>diff --git a/src/openvpn/buffer=2Ec b/src/=
openvpn/buffer=2Ec</span><br><span>index c33a987=2E=2E126de0c 100644</span>=
<br><span>--- a/src/openvpn/buffer=2Ec</span><br><span>+++ b/src/openvpn/bu=
ffer=2Ec</span><br><span>@@ -780,10 +780,10 @@</span><br><span>  */</span><=
br><span> </span><br><span> bool</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-buf_parse(struct buffer *buf, const int delim, char *line, const=
 int size)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+buf_parse=
(struct buffer *buf, const int delim, char *line, const size_t size)</span>=
<br><span> {</span><br><span>     bool eol =3D false;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    int n =3D 0;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    size_t n =3D 0;</span><br><span>     int c=
;</span><br><span> </span><br><span>     ASSERT(size &gt; 0);</span><br><sp=
an>diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=2Eh</span><br><=
span>index 32b49d3=2E=2E09ef677 100644</span><br><span>--- a/src/openvpn/bu=
ffer=2Eh</span><br><span>+++ b/src/openvpn/buffer=2Eh</span><br><span>@@ -9=
13,7 +913,7 @@</span><br><span>  *         extracted; true otherwise (inclu=
ding when a delimiter was found</span><br><span>  *         or \c line was =
truncated)=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-bool buf_parse(struct buffer *buf, const int delim, char *line=
, const int size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+b=
ool buf_parse(struct buffer *buf, const int delim, char *line, const size_t=
 size);</span><br><span> </span><br><span> /** @name Hex Dump</span><br><sp=
an>  *  @brief Output a binary buffer to a hex string and return it=2E</spa=
n><br><span>diff --git a/src/openvpn/misc=2Ec b/src/openvpn/misc=2Ec</span>=
<br><span>index 9a307a2=2E=2E3986a31 100644</span><br><span>--- a/src/openv=
pn/misc=2Ec</span><br><span>+++ b/src/openvpn/misc=2Ec</span><br><span>@@ -=
133,7 +133,7 @@</span><br><span>         return NULL;</span><br><span>     =
}</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  const int work_len =3D (int)len + 1;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    const size_t work_len =3D len + 1;</span><br><span> =
    char *work =3D (char *)gc_malloc(work_len, false, gc);</span><br><span>=
 </span><br><span>     struct buffer b;</span><br><span>diff --git a/src/op=
envpn/options_parse=2Ec b/src/openvpn/options_parse=2Ec</span><br><span>ind=
ex 0a5eae5=2E=2E404f914 100644</span><br><span>--- a/src/openvpn/options_pa=
rse=2Ec</span><br><span>+++ b/src/openvpn/options_parse=2Ec</span><br><span=
>@@ -234,17 +234,13 @@</span><br><span>     } u;</span><br><span> };</span>=
<br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if define=
d(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-#pragma GCC diagnostic push</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&qu=
ot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> static bool</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-in_src_get(const struct i=
n_src *is, char *line, const int size)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+in_src_get(const struct in_src *is, char *line, const si=
ze_t size)</span><br><span> {</span><br><span>     if (is-&gt;type =3D=3D I=
S_TYPE_FP)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        return BOOL_CAST(fgets(line, size, is-&gt;u=2Efp));</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        ASSERT(size &lt=
;=3D INT_MAX);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   return BOOL_CAST(fgets(line, (int)size, is-&gt;u=2Efp));</span><br><span=
>     }</span><br><span>     else if (is-&gt;type =3D=3D IS_TYPE_BUF)</span=
><br><span>     {</span><br><span>@@ -284,7 +280,7 @@</span><br><span>     =
    if (!buf_safe(&amp;buf, strlen(line) + 1))</span><br><span>         {</=
span><br><span>             /* Increase buffer size */</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-            struct buffer buf2 =3D alloc_b=
uf(buf=2Ecapacity * 2);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            struct buffer buf2 =3D alloc_buf(buf_forward_capacity_total=
(&amp;buf) * 2);</span><br><span>             ASSERT(buf_copy(&amp;buf2, &a=
mp;buf));</span><br><span>             buf_clear(&amp;buf);</span><br><span=
>             free_buf(&amp;buf);</span><br><span>@@ -303,10 +299,6 @@</spa=
n><br><span>     return ret;</span><br><span> }</span><br><span> </span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || define=
d(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma G=
CC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#end=
if</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> s=
tatic int</span><br><span> check_inline_file(const struct in_src *is, char =
*p[], struct gc_arena *gc)</span><br><span> {</span><br><span>diff --git a/=
src/openvpn/pool=2Ec b/src/openvpn/pool=2Ec</span><br><span>index eafd553=
=2E=2E9ee7601 100644</span><br><span>--- a/src/openvpn/pool=2Ec</span><br><=
span>+++ b/src/openvpn/pool=2Ec</span><br><span>@@ -589,7 +589,7 @@</span><=
br><span> void</span><br><span> ifconfig_pool_read(struct ifconfig_pool_per=
sist *persist, struct ifconfig_pool *pool)</span><br><span> {</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    const int buf_size =3D 128;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    const size_t buf_si=
ze =3D 128;</span><br><span> </span><br><span>     update_time();</span><br=
></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2421?usp=3Demail">change 2421</a>=2E To unsubscribe, or for help writin=
g mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eor=
g/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schem=
a=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2421?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </d=
iv>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D=
"display:none"> Gerrit-Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe=
 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2421 </div>
<div=
 style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:no=
ne"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--SxnIHfP4nok=--


--===============9016215907227853514==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9016215907227853514==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9016215907227853514==--

