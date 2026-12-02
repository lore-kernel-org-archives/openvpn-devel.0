Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A7A606A32E
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fAbMcBGE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JHhckWK9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=F8prZfmV;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ces53cmV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=97fIfG6DgtD2aYl2sKTn03YMXhjte7gS+Vg3sYn2i3k=; b=fAbMcBGExq9w/HCFtakZfGcyOX
	iBM2+tQ63iesC7gVmweLhnBZWiASLrMkeBxigbKlIr1C5aK/jdzLmNyJ/uAgUHbRFy0hZKhohr+WE
	NZoH2oy5OyAnzyTHZqx1EPVA5b7oEX1XHo2vrNrFse1QeZblKU5dw29tQ10zcGqNU+/s=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYlot-000000007AG-0sOT;
	Wed, 02 Dec 2026 15:00:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYlor-000000007A9-4BbN
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 15:00:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YVgnu9RvOp/Zm6ZKpyb6ueQn2O4Qju9YihFHnPQOfwM=; b=JHhckWK9GFJfhE9aTJBveeEjsP
 a4D0moc1Ox5Ut+GbYLh6SYbMo/3rawlPaq2NCYdg8UjFZ5JUVqEB/iry5+DFXIhiiOj0M1cHU6BKe
 0Fv6IDHyT0gpY94Y91WOzx3Huvj2+b/T1uSMV4FaBLGiKshfcCQxhteBVbK3UVj1UAmE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YVgnu9RvOp/Zm6ZKpyb6ueQn2O4Qju9YihFHnPQOfwM=; b=F8prZfmVURDDClcGJ16ouWm9v4
 889Job/PNTSNcXNVHDYKtvwdmPJ1sLwWlrTWsrtmZHFmA5TaGd+oddcWnkJYIJInbMYwNFUjQHirg
 5pXtiJeZmdfKl756J6wNUPDlsBC20Bc+oM4cSgZfwiU8kneQNYRcaRu1S5dGVLcGd1jg=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYloq-000000000YO-0y75 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 15:00:29 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4a207b02a2cso94615245e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 07:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796223622; x=1796828422; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YVgnu9RvOp/Zm6ZKpyb6ueQn2O4Qju9YihFHnPQOfwM=;
 b=ces53cmVONrCVwPv08WmAXLLc+C2O8ulyfs04vRAcm+BJqy4vktak/7XvxmlOyJkPy
 yGGUr/gXOTAyJBIYSQbrAF/v1EROAgJqF8pJ2f2zwMYL+INpIdBcIce/DbhE0vS2trrw
 YnjnIa8KOoHBze98lvcw0st11bhvEgAgH53KgcyrWFU+EaQn3oZGWTmwrBM8Q/PFxtGN
 6Pp8+SD7VPBfUKmdhsnBwEflrMR+N73Q3tM468OOdkpXCYNLQqadEbl5zOAseUvk9WMk
 qTjCv42hCFs/JgqvLaw4zDooMbGE6DrSlyB4aFPwFDm3dKYzKBtVJIzmD72y8kX6dGWn
 hWnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796223622; x=1796828422;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YVgnu9RvOp/Zm6ZKpyb6ueQn2O4Qju9YihFHnPQOfwM=;
 b=RAfP+NlBMmCM7QbnoPxkPymfG41F7Lk4a7A17d/j0rs/sEMqgEnfjrYm1TfxzoqM0H
 tnqdCS19e95hD9WBgzWIVecgqZKt2ZbRLracPC7m/bT6SvjL2WGE8GQ6NvmCqNmp0ubt
 ZvwfBLvWGD5Efe8KjjLEaGFg4MM23RscC/BuNAWuUZIAPgLCHbqdMHfBGv2XZRuWi/Re
 EmLYneQs/kRUijI1lnjRy27pW0Xcc2/pNRYblitutKRMzU9XSbIo4C4Tdr4Q/YBMG5Hb
 fSL8TfZRDuReaAcs4BHUhAa2qkL05c9JMzjojbEKmdfPxMS9xZ+qcBoprLQP7WJKQAIv
 vALw==
X-Gm-Message-State: APuU4Z+XldK3B2zStq048r7mGcE9js77FjORblJarbJUj/w3ZL+X8pj9
 hwAcSRGB8eYuewIVo9S3zZ/3TbsWJ7uY0mSj2gW2zKx377Gpb/oDhzZ4MuasqSzFG7c3byMhC+h
 frW2R4oxALT16k5q4kHFV55CVuNk/Mav8eJXnR7kFgMBctGVdEpxtYxQX7KWdcBlFdM4Ne0OC6n
 WLDgRz5w==
X-Gm-Gg: AZFdTZdaONwrniPHRMqQtjBwBac7DZ2YS+gcGuzRARm/yiqRRzJ5vYmkwj5tH6lmgnQ
 PkuwvYY+b8cefpq+D/FQI/4e37JrEPnHOMooBj8xD8cqZySmX0Tj7F4YH2e5AcBvXIkorjjfhCJ
 cAXSocLQ6jPEPCDcBzwKi0hlyc7PaOiB7A6XZDPk9gslujsuf8ELxDQTvoplIfMSbiT/Y+1dBsl
 CQ8S35R3wuUyYHuf7iXCaMGbLr6E3NDL1VN9HxBWHW5hpkd4XJyBXLUBIiOWfh/bAfCVO3tpEq0
 /yCw++ba5v1wLO+KZ69qKUKz0Klhrgyoim+jNubQVCt9YrvpxfVrUrBXxADfjRdsvK1LoVCeS1n
 FPoBzDWE1+CZOSnTx9aWzWjiCQS2N+EPXsZmrvlGOZrikWzR4fh12bGQTLrStEFDhp25phC+P//
 7BGQvxB0OdS89uDVlOhlaq3sVvxVfnGJ1Tj/6e7cam/3GMfyyp0vrtR3/8IpOaO8M8AsfG/gbqe
 2TPhpQ/7d1BQDoX491ywWBEaYkdDFRi/CeWauSn7eA4Zgu4k6Wj9L16GKX0yZr4ic9+1kJQeQW9
 TOMENnz8Jar5Rz06Fo8d2t4pgkXLcJaBd5+Jl9fg6N6DzT6HSlyazdM/fSUNIWTQmdw5vuiu468
 xJiS5x3y37XAxB7G3qhzE290wCJAq+0NIOHU3ytM9drdjTi1/5SSrelrFfAF14cPSxjb7Xm0E9z
 knIHg/0h8ZoN+OWQ==
X-Received: by 2002:a05:600c:a02:b0:4bb:d968:7cd6 with SMTP id
 5b1f17b1804b1-4bbd9687e4bmr34008865e9.8.1796223621321; 
 Wed, 02 Dec 2026 07:00:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884ab091sm1490578955e9.11.2026.12.02.07.00.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 07:00:21 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 15:00:20 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I237e59c490fb50003f207b56c743429f78fc4b8e
X-Gerrit-Change-Number: 2390
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2390?usp=email>
X-Gerrit-Commit: 88c8af654e3d36dae5b8f40c80c47834e77883a7
References: <gerrit.1796223614000.I237e59c490fb50003f207b56c743429f78fc4b8e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkkyMzdlNTljNDkwZmI1MDAwM2YyMDdiNTZjNzQzNDI5Zjc4ZmM0YjhlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f52455778874d2805b6560e92bc55aa6a7adfeee-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYloq-000000000YO-0y75
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Avoid sign
 conversion warnings related to FD_* in musl
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8252346072539417071=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8252346072539417071==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="WRl+jfDXxPs="; charset=UTF-8

--WRl+jfDXxPs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2390?usp=3Demail

to review the following change=2E
=


Change subject: Avoid sign conversion warnings related to FD_* in musl
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Avoid sign co=
nversion warnings related to FD_* in musl

In musl FD_* do unsigned operati=
ons of the operand
without casting=2E glibc uses explicit casting where
req=
uired=2E Cast the operands to an unsigned value
so that both libraries are =
happy=2E

The surrounding code already ensures that the
fd is non-negative,=
 so this is safe=2E

This does not work on Windows, but most of the
code is=
 guarded by #if SELECT, which is non-Windows
anyway=2E

Change-Id: I237e59c=
490fb50003f207b56c743429f78fc4b8e
Signed-off-by: Frank Lichtenheld <frank@l=
ichtenheld=2Ecom>
---
M src/openvpn/event=2Ec
M src/openvpn/fdmisc=2Eh
2 fi=
les changed, 15 insertions(+), 19 deletions(-)



  git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/90/2390/1

diff --git a/src/ope=
nvpn/event=2Ec b/src/openvpn/event=2Ec
index c4a856d=2E=2E06df285 100644
--=
- a/src/openvpn/event=2Ec
+++ b/src/openvpn/event=2Ec
@@ -964,8 +964,8 @@
 =

     if (event >=3D 0 && event < ses->capacity)
     {
-        FD_CLR(eve=
nt, &ses->readfds);
-        FD_CLR(event, &ses->writefds);
+        FD_CLR=
((unsigned int)event, &ses->readfds);
+        FD_CLR((unsigned int)event, =
&ses->writefds);
         ses->args[event] =3D NULL;
     }
     else
@@ -1=
006,7 +1006,7 @@
             }
             else
             {
-         =
       FD_CLR(event, &ses->readfds);
+                FD_CLR((unsigned int)=
event, &ses->readfds);
             }
             if (rwflags & EVENT_WRIT=
E)
             {
@@ -1014,7 +1014,7 @@
             }
             else
  =
           {
-                FD_CLR(event, &ses->writefds);
+             =
   FD_CLR((unsigned int)event, &ses->writefds);
             }
         }
 =
    }
@@ -1029,11 +1029,11 @@
 se_wait_return(struct se_set *ses, const fd_=
set *read, const fd_set *write, struct event_set_return *out,
             =
   int outlen)
 {
-    int i, j =3D 0;
-    for (i =3D 0; i <=3D ses->maxfd=
 && j < outlen; ++i)
+    int j =3D 0;
+    for (int i =3D 0; i <=3D ses->m=
axfd && j < outlen; ++i)
     {
-        const bool r =3D FD_ISSET(i, read)=
;
-        const bool w =3D FD_ISSET(i, write);
+        const bool r =3D F=
D_ISSET((unsigned int)i, read);
+        const bool w =3D FD_ISSET((unsigne=
d int)i, write);
         if (r || w)
         {
             out->rwflags =
=3D 0;
diff --git a/src/openvpn/fdmisc=2Eh b/src/openvpn/fdmisc=2Eh
index 1=
5ee3cd=2E=2E732427b 100644
--- a/src/openvpn/fdmisc=2Eh
+++ b/src/openvpn/f=
dmisc=2Eh
@@ -35,23 +35,19 @@
 
 void set_cloexec(socket_descriptor_t fd);
=
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push=

-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 static inli=
ne void
 openvpn_fd_set(socket_descriptor_t fd, fd_set *setp)
 {
 #ifndef _=
WIN32 /* The Windows FD_SET() implementation does not overflow */
     ASSE=
RT(fd >=3D 0 && fd < FD_SETSIZE);
-#endif
+    /* fd is known to be non-neg=
ative here; the cast avoids
+     * -Wsign-conversion with libc implementat=
ions (e=2Eg=2E musl)
+     * whose FD_SET() does unsigned arithmetic on the=
 descriptor */
+    FD_SET((unsigned int)fd, setp);
+#else
     FD_SET(fd, =
setp);
+#endif
 }
 #undef FD_SET /* prevent direct use of FD_SET() */
 
-#i=
f defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#end=
if
-
-#endif /* FD_MISC_H */
+#endif        /* FD_MISC_H */

-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2390?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openv=
pn
Gerrit-Branch: master
Gerrit-Change-Id: I237e59c490fb50003f207b56c743429=
f78fc4b8e
Gerrit-Change-Number: 2390
Gerrit-PatchSet: 1
Gerrit-Owner: Frank=
 Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-=
openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esour=
ceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--WRl+jfDXxPs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2390?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">Avoid sign conversion warnings related to FD_* in musl<br>=
<br>In musl FD_* do unsigned operations of the operand<br>without casting=
=2E glibc uses explicit casting where<br>required=2E Cast the operands to a=
n unsigned value<br>so that both libraries are happy=2E<br><br>The surround=
ing code already ensures that the<br>fd is non-negative, so this is safe=2E=
<br><br>This does not work on Windows, but most of the<br>code is guarded b=
y #if SELECT, which is non-Windows<br>anyway=2E<br><br>Change-Id: I237e59c4=
90fb50003f207b56c743429f78fc4b8e<br>Signed-off-by: Frank Lichtenheld &lt;fr=
ank@lichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/event=2Ec<br>M src/openvp=
n/fdmisc=2Eh<br>2 files changed, 15 insertions(+), 19 deletions(-)<br><br><=
/pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white=
-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs=
/changes/90/2390/1</pre><pre style=3D"font-family: monospace,monospace; whi=
te-space: pre-wrap;"><span>diff --git a/src/openvpn/event=2Ec b/src/openvpn=
/event=2Ec</span><br><span>index c4a856d=2E=2E06df285 100644</span><br><spa=
n>--- a/src/openvpn/event=2Ec</span><br><span>+++ b/src/openvpn/event=2Ec</=
span><br><span>@@ -964,8 +964,8 @@</span><br><span> </span><br><span>     i=
f (event &gt;=3D 0 &amp;&amp; event &lt; ses-&gt;capacity)</span><br><span>=
     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        FD_CLR(=
event, &amp;ses-&gt;readfds);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        FD_CLR(event, &amp;ses-&gt;writefds);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        FD_CLR((unsigned int)event, &amp;=
ses-&gt;readfds);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      FD_CLR((unsigned int)event, &amp;ses-&gt;writefds);</span><br><span> =
        ses-&gt;args[event] =3D NULL;</span><br><span>     }</span><br><spa=
n>     else</span><br><span>@@ -1006,7 +1006,7 @@</span><br><span>         =
    }</span><br><span>             else</span><br><span>             {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-                FD_CLR(eve=
nt, &amp;ses-&gt;readfds);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                FD_CLR((unsigned int)event, &amp;ses-&gt;readfds);</=
span><br><span>             }</span><br><span>             if (rwflags &amp=
; EVENT_WRITE)</span><br><span>             {</span><br><span>@@ -1014,7 +1=
014,7 @@</span><br><span>             }</span><br><span>             else</=
span><br><span>             {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                FD_CLR(event, &amp;ses-&gt;writefds);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                FD_CLR((unsigned =
int)event, &amp;ses-&gt;writefds);</span><br><span>             }</span><br=
><span>         }</span><br><span>     }</span><br><span>@@ -1029,11 +1029,=
11 @@</span><br><span> se_wait_return(struct se_set *ses, const fd_set *rea=
d, const fd_set *write, struct event_set_return *out,</span><br><span>     =
           int outlen)</span><br><span> {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    int i, j =3D 0;</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    for (i =3D 0; i &lt;=3D ses-&gt;maxfd &amp;&amp; j &l=
t; outlen; ++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
int j =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for=
 (int i =3D 0; i &lt;=3D ses-&gt;maxfd &amp;&amp; j &lt; outlen; ++i)</span=
><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    const bool r =3D FD_ISSET(i, read);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        const bool w =3D FD_ISSET(i, write);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        const bool r =3D FD_ISSE=
T((unsigned int)i, read);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        const bool w =3D FD_ISSET((unsigned int)i, write);</span><br>=
<span>         if (r || w)</span><br><span>         {</span><br><span>     =
        out-&gt;rwflags =3D 0;</span><br><span>diff --git a/src/openvpn/fdm=
isc=2Eh b/src/openvpn/fdmisc=2Eh</span><br><span>index 15ee3cd=2E=2E732427b=
 100644</span><br><span>--- a/src/openvpn/fdmisc=2Eh</span><br><span>+++ b/=
src/openvpn/fdmisc=2Eh</span><br><span>@@ -35,23 +35,19 @@</span><br><span>=
 </span><br><span> void set_cloexec(socket_descriptor_t fd);</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC=
__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-#pragma GCC diagnostic push</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-</span><br><span> static inline void</spa=
n><br><span> openvpn_fd_set(socket_descriptor_t fd, fd_set *setp)</span><br=
><span> {</span><br><span> #ifndef _WIN32 /* The Windows FD_SET() implement=
ation does not overflow */</span><br><span>     ASSERT(fd &gt;=3D 0 &amp;&a=
mp; fd &lt; FD_SETSIZE);</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* fd =
is known to be non-negative here; the cast avoids</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+     * -Wsign-conversion with libc implementa=
tions (e=2Eg=2E musl)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+     * whose FD_SET() does unsigned arithmetic on the descriptor */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    FD_SET((unsigned int)=
fd, setp);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</sp=
an><br><span>     FD_SET(fd, setp);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#endif</span><br><span> }</span><br><span> #undef FD_SET /*=
 prevent direct use of FD_SET() */</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnosti=
c pop</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-#endif /* FD_MISC_H */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#endif        /* FD_MISC_H */</span><br></pre><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2390?u=
sp=3Demail">change 2390</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2390?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: I237e59c490fb50003f207b56c743429f78fc4b8e </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2390 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-=
Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--WRl+jfDXxPs=--


--===============8252346072539417071==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8252346072539417071==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8252346072539417071==--

