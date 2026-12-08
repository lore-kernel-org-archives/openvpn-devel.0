Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5F9606A32D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IMx9CuBg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KX6CBp7H;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=P+8UixHZ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Yglmhc3B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fd9sGQGHBR2DIctbEcKevTUwrNdSi/VBtDHnKQD6FNQ=; b=IMx9CuBgqaQC5f3wt2RlQoowQM
	X3gDKsnV2rP8jaswMPxNx5kVrUTVInPX73dhc5Fy2HGBjQbHzwxJqFYebYsqvYMfAgcDoegc6bgto
	U+REMh87Pl7+Vm5ZMnMIgEVqz7ShxpSQnCVsMe/ZO4iXSjN75p2xOuJ9sJ2/J5oHZKg0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xar1Q-000000002zx-0OFm;
	Tue, 08 Dec 2026 08:58:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xar15-000000002z6-3YYR
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:57:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ImfHzq4ym57S7NwX83uGTrkX0hKVCt9yg/hHO6uwOnE=; b=KX6CBp7HaoXUKhz0XU6/4003+k
 G5Hf4ttCACnChdPiCo230Q7cLMD9wEaUoV4DBDZCQf+9dYZ6dOx6/9K4sxBhrq/Cqar7Q92/WMd6i
 k/fO8nTVZe+NAUXYeEEgA0IqqXfv/Z+1yBFWLdjJQY8DyWegXk4MZlPkJr1RXRSXPI9o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ImfHzq4ym57S7NwX83uGTrkX0hKVCt9yg/hHO6uwOnE=; b=P+8UixHZGcjAV8jclHrrCmMTnV
 YqwtOJF/MHNnQ35NJR2fkFsUzboNOzoyIFYmDTmnBzhSi+U9qwfukaw6RmGe4hz2GnhpVqFVXpN8J
 6jAmk6BGhuDv2sNk/QTMSYxYu2MJvIFa4HyMugIy7HluSNhyfzXsLlrTrDunP4lu7MsQ=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xar12-000000004z2-2hXw for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:57:42 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so3476511f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 00:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796720254; x=1797325054; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ImfHzq4ym57S7NwX83uGTrkX0hKVCt9yg/hHO6uwOnE=;
 b=Yglmhc3B0quNsMzcSvbQEN3XWsOMVqieDGxQ1K9FaT1j9ZyZcbPZp2H64uEoybhfco
 px7FkReH09BEjyFdHv7+A7xdMpP2gfbqToy3b3Gyusadx+BASb0CXTel6Zh+mDT2jmlI
 caZpADdWP3pwph/alR7qP/JpRs0qXpXrKJlD1w8RePowCyRxRMpd83WafJRja7PIFFm7
 H4/6t8yRrWKV910aZcd77nBMac3PlpqKlVHslUQDNvPhpzHQ9MA/dfJslhxlT79DFbby
 j7T0YdjIH2Y2JS+M0Tba6zMmHJs/j1NKPhxy3YUeMcnAcQySZ7h3bBlfVAix43hOiWeQ
 K7iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796720254; x=1797325054;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ImfHzq4ym57S7NwX83uGTrkX0hKVCt9yg/hHO6uwOnE=;
 b=ktRJ8R1DydLQZmPI2q3Kj3jIb22Wb+WM8cd8nlvliSeYu38vxAgPDdNOtTo4Xb+0sR
 3pAMC6H0hNrgsTa2x0S7aIhN8j94GBkJ8eIM0R8/0zX6X+IEE4yQ/XN3qCrtY0yFnxUP
 RqGAzxFjKJsux9dNI0R1pAsUsFlenl8lFs5v2TUq5kzeP7zU5avlbBWjEKRRhFzRq1a1
 B2+mksMXmIssps/wUhANDynQsl88pxTAJZbgTiJitOmHQWvKmqQb2QhKk8dpD9YqlIje
 tgcrJYR7Hw8hfyiImygJh8DqBFyyBT+liTkqtT9XIQJGK4XlZMKf7AfCnMhPhLljEfVW
 18Yw==
X-Forwarded-Encrypted: i=1;
 AL+hErFJzS6V9IHt89w3OFeMVFI/7E16e534pJRE82XB+qANG8Rl+oxOq9I0ejhld8BWAPAvWZt6ws58ShWDC3H8@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG+SFkOQVE2BU+YR4CXY+81A/rcsTM6jjyaq/eCruTsVLLGrVOW
 W4TCD2OvFuaaVM79Z/TE2sUofA/LVr53E5V4B6KvFtnj9YfF6+wW3KIOJYcCd+isACZi+UmJNzo
 m+JdwQhDT2bUhilsULIu7/O7M5x0j6IGixt2LiNk322VQ0hzmPvKh8Awx801BlCJ2wQIY
X-Gm-Gg: AZFdTZfw3nyaZ6CU6CQxCmIt+49dDQX++2V0xdsteRN/09MHQugyNNzPLjfr1EwiA8Y
 2KlHALIGQn1dOJhZQ2A5jisDyaUdHUUf4tlbEHWghi377UewRsaMpffCJ5zCuUiWyzQCY2/4cjZ
 jM7jeCuGgu3d3b5MDLiBIapTBBJSDn3ioNRSG/2eDOOuVoUVc/sULpZEebNGUXOUBoXOgu0nhXX
 VLy7JVOEUyMEyhayKQ7MSBquLqh327xlURtxvv5TzW9R8F9DKkZY89PHrvECfDbfsSA4TFiHc0U
 ho1b/C8pjiZXl4KUhB42pRflSUsSMYRq1ZcIn48OyPQZxpbQeYSp1MtSn2sapCFh/a7cssPk5N2
 PMXoEm2RhRx+frH9LzR8GvHSc45Bfhm5qu6jHahihRb45IbAGDvo4ZVdYZJhp2ORd1glK1qu2o9
 n6BWkNlTbOG4Ghx2XAjyOZ0PcBQV/r3w7ABg1HgIvS/hKYb58qtCCz17OUjDZK/DrXE7eLVTrOo
 TAh/MTGrrk2NGMMWOeKRxv0UzE9aTRuZaLA6cvEqr3RPS679RC7vV2cmlyK5flCXn4vc4j0HAi+
 Wfnq7TmVJxW498G/ZNX4zdAEJh0iZ1FveeIEF6SPXxBe0lrPDGlbVHHx3Lahm4Zb7m5LSGQCDy5
 nDURWgVA7Z3MzMhO6pHzTj1Pu7NAs9sPFDGYqomLZOEw4z+zxprPh0IZIw0UGa+YdP1MIFvriJb
 hEFIW8I0Id5tDByyvR4oFuBy5BC718kkHGbPM=
X-Received: by 2002:a05:6000:2403:b0:49f:800e:aefc with SMTP id
 ffacd0b85a97d-4d1e89e5975mr28122359f8f.14.1796720253922; 
 Tue, 08 Dec 2026 00:57:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174ef2372sm30927075f8f.59.2026.12.08.00.57.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:57:33 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 08:57:33 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I237e59c490fb50003f207b56c743429f78fc4b8e
X-Gerrit-Change-Number: 2390
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2390?usp=email>
X-Gerrit-Commit: 858717291a17f24f5d59d641d510e177b4762ff7
In-Reply-To: <gerrit.1796223614000.I237e59c490fb50003f207b56c743429f78fc4b8e@gerrit.openvpn.net>
References: <gerrit.1796223614000.I237e59c490fb50003f207b56c743429f78fc4b8e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkkyMzdlNTljNDkwZmI1MDAwM2YyMDdiNTZjNzQzNDI5Zjc4ZmM0YjhlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <87c2170543a1b2ef8f9883a5f281bfa1a47652f2-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xar12-000000004z2-2hXw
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7963967150120680881=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7963967150120680881==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="OZapmU8ml+A="; charset=UTF-8

--OZapmU8ml+A=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2390?usp=3Demail )

Change subject: Avoid sign conversion warni=
ngs related to FD_* in musl
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

Avoid sign conversion warnings related to FD_* in musl

In=
 musl FD_* do unsigned operations of the operand
without casting=2E glibc u=
ses explicit casting where
required=2E Cast the operands to an unsigned val=
ue
so that both libraries are happy=2E

The surrounding code already ensure=
s that the
fd is non-negative, so this is safe=2E

This does not work on Wi=
ndows, but most of the
code is guarded by #if SELECT, which is non-Windows
=
anyway=2E

Change-Id: I237e59c490fb50003f207b56c743429f78fc4b8e
Signed-off-=
by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <=
razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2390
Message-Id: <20261207215220=2E23294-1-gert@greenie=2Emuc=2Ede>
URL:=
 https://lore=2Ekernel=2Eorg/openvpn-devel/20261207215220=2E23294-1-gert@gr=
eenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
=
M src/openvpn/event=2Ec
M src/openvpn/fdmisc=2Eh
2 files changed, 15 insert=
ions(+), 19 deletions(-)




diff --git a/src/openvpn/event=2Ec b/src/openv=
pn/event=2Ec
index c4a856d=2E=2E06df285 100644
--- a/src/openvpn/event=2Ec
=
+++ b/src/openvpn/event=2Ec
@@ -964,8 +964,8 @@
 
     if (event >=3D 0 && =
event < ses->capacity)
     {
-        FD_CLR(event, &ses->readfds);
-     =
   FD_CLR(event, &ses->writefds);
+        FD_CLR((unsigned int)event, &ses=
->readfds);
+        FD_CLR((unsigned int)event, &ses->writefds);
         =
ses->args[event] =3D NULL;
     }
     else
@@ -1006,7 +1006,7 @@
         =
    }
             else
             {
-                FD_CLR(event, &ses-=
>readfds);
+                FD_CLR((unsigned int)event, &ses->readfds);
   =
          }
             if (rwflags & EVENT_WRITE)
             {
@@ -1014=
,7 +1014,7 @@
             }
             else
             {
-            =
    FD_CLR(event, &ses->writefds);
+                FD_CLR((unsigned int)ev=
ent, &ses->writefds);
             }
         }
     }
@@ -1029,11 +1029,11=
 @@
 se_wait_return(struct se_set *ses, const fd_set *read, const fd_set *w=
rite, struct event_set_return *out,
                int outlen)
 {
-    int=
 i, j =3D 0;
-    for (i =3D 0; i <=3D ses->maxfd && j < outlen; ++i)
+    =
int j =3D 0;
+    for (int i =3D 0; i <=3D ses->maxfd && j < outlen; ++i)
 =
    {
-        const bool r =3D FD_ISSET(i, read);
-        const bool w =
=3D FD_ISSET(i, write);
+        const bool r =3D FD_ISSET((unsigned int)i,=
 read);
+        const bool w =3D FD_ISSET((unsigned int)i, write);
       =
  if (r || w)
         {
             out->rwflags =3D 0;
diff --git a/src/=
openvpn/fdmisc=2Eh b/src/openvpn/fdmisc=2Eh
index 15ee3cd=2E=2E732427b 1006=
44
--- a/src/openvpn/fdmisc=2Eh
+++ b/src/openvpn/fdmisc=2Eh
@@ -35,23 +35,=
19 @@
 
 void set_cloexec(socket_descriptor_t fd);
 
-#if defined(__GNUC__)=
 || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic=
 ignored "-Wsign-conversion"
-#endif
-
 static inline void
 openvpn_fd_set(=
socket_descriptor_t fd, fd_set *setp)
 {
 #ifndef _WIN32 /* The Windows FD_=
SET() implementation does not overflow */
     ASSERT(fd >=3D 0 && fd < FD_=
SETSIZE);
-#endif
+    /* fd is known to be non-negative here; the cast avo=
ids
+     * -Wsign-conversion with libc implementations (e=2Eg=2E musl)
+  =
   * whose FD_SET() does unsigned arithmetic on the descriptor */
+    FD_S=
ET((unsigned int)fd, setp);
+#else
     FD_SET(fd, setp);
+#endif
 }
 #unde=
f FD_SET /* prevent direct use of FD_SET() */
 
-#if defined(__GNUC__) || d=
efined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
-#endif /* FD_MISC_=
H */
+#endif        /* FD_MISC_H */

-- 
To view, visit https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2390?usp=3Demail
To unsubscribe, or for help writin=
g mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

=
Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Ge=
rrit-Change-Id: I237e59c490fb50003f207b56c743429f78fc4b8e
Gerrit-Change-Num=
ber: 2390
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichten=
held=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvp=
n-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--OZapmU8ml+A=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2390?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Avoid sign conversion warnings rel=
ated to FD_* in musl<br><br>In musl FD_* do unsigned operations of the oper=
and<br>without casting=2E glibc uses explicit casting where<br>required=2E =
Cast the operands to an unsigned value<br>so that both libraries are happy=
=2E<br><br>The surrounding code already ensures that the<br>fd is non-negat=
ive, so this is safe=2E<br><br>This does not work on Windows, but most of t=
he<br>code is guarded by #if SELECT, which is non-Windows<br>anyway=2E<br><=
br>Change-Id: I237e59c490fb50003f207b56c743429f78fc4b8e<br>Signed-off-by: F=
rank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojoca=
ru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2390<br>Message-Id: &lt;20261207215220=2E23294-1-gert@green=
ie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/2026120=
7215220=2E23294-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &l=
t;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/event=2Ec<br>M src/op=
envpn/fdmisc=2Eh<br>2 files changed, 15 insertions(+), 19 deletions(-)<br><=
br></pre>
<pre style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;"><span>diff --git a/src/openvpn/event=2Ec b/src/openvpn/event=2Ec</sp=
an><br><span>index c4a856d=2E=2E06df285 100644</span><br><span>--- a/src/op=
envpn/event=2Ec</span><br><span>+++ b/src/openvpn/event=2Ec</span><br><span=
>@@ -964,8 +964,8 @@</span><br><span> </span><br><span>     if (event &gt;=
=3D 0 &amp;&amp; event &lt; ses-&gt;capacity)</span><br><span>     {</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        FD_CLR(event, &amp;s=
es-&gt;readfds);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   FD_CLR(event, &amp;ses-&gt;writefds);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        FD_CLR((unsigned int)event, &amp;ses-&gt;readf=
ds);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        FD_CLR(=
(unsigned int)event, &amp;ses-&gt;writefds);</span><br><span>         ses-&=
gt;args[event] =3D NULL;</span><br><span>     }</span><br><span>     else</=
span><br><span>@@ -1006,7 +1006,7 @@</span><br><span>             }</span><=
br><span>             else</span><br><span>             {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                FD_CLR(event, &amp;ses-=
&gt;readfds);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
          FD_CLR((unsigned int)event, &amp;ses-&gt;readfds);</span><br><spa=
n>             }</span><br><span>             if (rwflags &amp; EVENT_WRITE=
)</span><br><span>             {</span><br><span>@@ -1014,7 +1014,7 @@</spa=
n><br><span>             }</span><br><span>             else</span><br><spa=
n>             {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
           FD_CLR(event, &amp;ses-&gt;writefds);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                FD_CLR((unsigned int)event, &a=
mp;ses-&gt;writefds);</span><br><span>             }</span><br><span>      =
   }</span><br><span>     }</span><br><span>@@ -1029,11 +1029,11 @@</span><=
br><span> se_wait_return(struct se_set *ses, const fd_set *read, const fd_s=
et *write, struct event_set_return *out,</span><br><span>                in=
t outlen)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    int i, j =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    for (i =3D 0; i &lt;=3D ses-&gt;maxfd &amp;&amp; j &lt; outlen; ++=
i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int j =3D 0;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0=
; i &lt;=3D ses-&gt;maxfd &amp;&amp; j &lt; outlen; ++i)</span><br><span>  =
   {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        const boo=
l r =3D FD_ISSET(i, read);</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        const bool w =3D FD_ISSET(i, write);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        const bool r =3D FD_ISSET((unsigned i=
nt)i, read);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 const bool w =3D FD_ISSET((unsigned int)i, write);</span><br><span>       =
  if (r || w)</span><br><span>         {</span><br><span>             out-&=
gt;rwflags =3D 0;</span><br><span>diff --git a/src/openvpn/fdmisc=2Eh b/src=
/openvpn/fdmisc=2Eh</span><br><span>index 15ee3cd=2E=2E732427b 100644</span=
><br><span>--- a/src/openvpn/fdmisc=2Eh</span><br><span>+++ b/src/openvpn/f=
dmisc=2Eh</span><br><span>@@ -35,23 +35,19 @@</span><br><span> </span><br><=
span> void set_cloexec(socket_descriptor_t fd);</span><br><span> </span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || define=
d(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma G=
CC diagnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pr=
agma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-</span><br><span> static inline void</span><br><span> =
openvpn_fd_set(socket_descriptor_t fd, fd_set *setp)</span><br><span> {</sp=
an><br><span> #ifndef _WIN32 /* The Windows FD_SET() implementation does no=
t overflow */</span><br><span>     ASSERT(fd &gt;=3D 0 &amp;&amp; fd &lt; F=
D_SETSIZE);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* fd is known to b=
e non-negative here; the cast avoids</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+     * -Wsign-conversion with libc implementations (e=2Eg=
=2E musl)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * who=
se FD_SET() does unsigned arithmetic on the descriptor */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    FD_SET((unsigned int)fd, setp);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span=
>     FD_SET(fd, setp);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#endif</span><br><span> }</span><br><span> #undef FD_SET /* prevent dir=
ect use of FD_SET() */</span><br><span> </span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-#endif /* FD_MISC_H */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+#endif        /* FD_MISC_H */</span><br></pre><p>To view, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2390?usp=3Demail">=
change 2390</a>=2E To unsubscribe, or for help writing mail filters, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a=
>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div i=
temscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><l=
ink itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/239=
0?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></di=
v>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I237e59c490fb50003f207b56c743429f78fc4b8e </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2390 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Li=
chtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razv=
anc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvp=
n-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></ht=
ml>
--OZapmU8ml+A=--


--===============7963967150120680881==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7963967150120680881==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7963967150120680881==--

