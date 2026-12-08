Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1B9606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=G9ofyW3D;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FR2gtkYD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ShPhUT+q;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PEMKWoDr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RSzTaXN8sbtbSG6BNs+4fs3ByWUriY1EUfVOjPzsqac=; b=G9ofyW3DZaUfCHH3vYI2VGZrFN
	KqbpG6UHAqjolkJC/66w0rktYRRvBHbYQ+QkGi+QA/SZ2WCV4Ch9iXCgQOUF+HK7gZnUY47pa//0J
	4SuV78FPprISNAvaIgPUZeThlqQXnmhkcu5x7B0arzziGMPb5KCHrUMhW0fG20pQFwK4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xar1P-000000003jn-2CKw;
	Tue, 08 Dec 2026 08:58:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xar15-000000003i0-3pFA
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:57:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oEVBUMuGemthsnsKfyQ1u5uj6lrVkIcaQeW146Ia22Y=; b=FR2gtkYDQTofFzQ3HwRt7eNVAE
 deOtPbhXvZqRgBYt4ZFn3oqG1Tnv+cCzra1HDHAzIFEIWwwajY8GEJ7jGVsV8qzx5R0IXyJzkRxVq
 0KV8CNkAQm8nBdGBGvF2X4cw69L2c7hb6uS8laib/msFLPs4QjKcKu+B6oV/MvSyyhuc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oEVBUMuGemthsnsKfyQ1u5uj6lrVkIcaQeW146Ia22Y=; b=ShPhUT+qJ1SWPfWegWFEhjobWe
 7sBIH3TzpeE9bqlJu74uS85VKc+PG+D0W1vlPqKdvDNtZki1R9gdSJRHfuFq+xXBHjkzd9xY7nGPq
 q/m3/2Fi0sLu2f8wx8/f62Rn44p6HeQV56CcGQlfQKNXMDITqsvG0H8ALmYh6hgLWUEc=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xar12-000000000rT-0LIT for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:57:41 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso204242f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 00:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796720253; x=1797325053; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oEVBUMuGemthsnsKfyQ1u5uj6lrVkIcaQeW146Ia22Y=;
 b=PEMKWoDrCZytk52kRd0NqWVyKDgB3y6l5GjgIW0J2LguIhpiAtN5ywTWF6kDJ8hCCx
 /oQ2NFmAJGmVUXVkg3bGT+y3CMxWQtNCgbVeEnbG5CXd8OcoTf7N2UrbBlE1o5l3cNQK
 XHSLiz/UAJ80wS+i4D/taCAoAHyPEqe2Pdmx+pYtuQAn6y6IdSIBZ5et6WhpMKOenD+6
 FELyzHbVrJArIvRdY2fFqOF5naQC1ik16H74K1iElzbuuIzKLbW1yvmKTYFd3UUkYPJD
 +E35uMvEOI5sC45uWdupwfGlJcIMxEe4ICw3HT0WCh+nj1/dAbZ1ZQ6wHgC95Pm7dmSk
 apWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796720253; x=1797325053;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=oEVBUMuGemthsnsKfyQ1u5uj6lrVkIcaQeW146Ia22Y=;
 b=HVTo6NdlzrAC6cvmzS8MK/wJJgxRKuQPyVAanQEeHirregDzU/5AsI+jP/mg0xTdGi
 YKlM/McFQ+tMVHSI5t8ikPIK2HejAxzDHuxDqLRZ060gMicJz+F7u/qA5Soda9NISpjj
 3Mcqxd5fZNDpj0EVG/I8uh22LS3wIuXMwoT/qiHatn6dn9is9ZyFKPtj4N46i4SZ4PfF
 jzpqGPoQUjxsal5QRiKxsoso7UZuKivRlpyx4xpxvD0UZwFQY6k1cKEo4oOmt5bL/dvS
 OGhlAEneTE4xbYD4HFgTBwkMmNvZCuv24ZgnYaJbiUyWJaP0L7hRMBGP96ygrB6NYi67
 2iYg==
X-Gm-Message-State: AB4q+uE3QCdu3kq8CEPIY/AixSRTmy7fWIMVEo9tKpMg8w2urIN5oKSh
 lX9Y9EmeYRAUQX2LV2ivqyK/KFGlDOK+ZHwvzXf8OqzncIza1BK1yzJVSQoSU8hZdYimAsdn0Nx
 C9ynpjlAB9QfdytIGBkTuFBE65bm56ZPXM+hSrAhcHbTXN3UlTn/y9wzox5qx+SH/zEDz
X-Gm-Gg: AZFdTZdstqxcdSCdlMG3gjB1kEjvHJkDpjSmjMVc/6S37hPWMGQ8TAFg1oX2yrXQWhU
 n+wIznRpXP9RKqaZ1TGNnZcGliYxPb39UFr2islQQQj5nE0YEqU5LdPoNMWoVLomM+IOAt+kQMh
 OeN006rfYnoAp/KqWWPPWgX6/iK4E5UjXitXmWOJ0unP8TTmdhgGhgShvjwhtqmY6GB+jPsMEVD
 sYvCM0MwYlvMAy+mKgWC1ittQ/g7kQH5WhWqTY+/xd2ogdVQK7Fy5HXMmld3uF+6+3a/5Zm9eF4
 UPjXu8zW9q4qtgMRTsjNpdPPS4TBJS/3PO0ttJ2ChSvuYLBOsVfVcIczkhO7tf2h5ZBMhlVztPD
 aOlC4rw2yhoQRJOgMowg4DlPb5J3Mh+yX942WJ4CMI3CcCgJrsoLbENL50hRXwTSgfmNXDBORKg
 LUcitFFqW+ui3MWq+vsB1Dr1jz6o0x8Pf507cvgxI36VSF7np5A7zNprh0BM7kKDqDkDLhu8e2W
 5eTNgnzdSy+b+KDW0ZeKf0LZGrAsWKpoDZhrez/eyocxRZKXXarRljuO+4PuM2ST0fBsUQpQHDz
 oU42V+JrANjtAY3n/rLoM+DkHt3N+nyiTNqmHnYx4WblPpcG9RQpYvCaaVtL0hAe7j0/e3EQHl4
 nv9JF9PlB2v3wOuoH6GnqXymupI03ZIWXTm3M7mLNsvcWeqC16nnbeRb6k87SifLgM/8v0l3I/7
 1zCIiACVwPAdMEMw==
X-Received: by 2002:a05:6000:2997:10b0:4ad:5e91:8fcb with SMTP id
 ffacd0b85a97d-4d1e974df54mr19604312f8f.25.1796720253260; 
 Tue, 08 Dec 2026 00:57:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435dbccsm31357435f8f.47.2026.12.08.00.57.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:57:32 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 08:57:31 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I237e59c490fb50003f207b56c743429f78fc4b8e
X-Gerrit-Change-Number: 2390
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2390?usp=email>
X-Gerrit-Commit: 858717291a17f24f5d59d641d510e177b4762ff7
In-Reply-To: <gerrit.1796223614000.I237e59c490fb50003f207b56c743429f78fc4b8e@gerrit.openvpn.net>
References: <gerrit.1796223614000.I237e59c490fb50003f207b56c743429f78fc4b8e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkkyMzdlNTljNDkwZmI1MDAwM2YyMDdiNTZjNzQzNDI5Zjc4ZmM0YjhlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <87c2170543a1b2ef8f9883a5f281bfa1a47652f2-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xar12-000000000rT-0LIT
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0464101710714394063=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0464101710714394063==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="7nnPaZyjCMg="; charset=UTF-8

--7nnPaZyjCMg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
390?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: Avoid sign conversio=
n warnings related to FD_* in musl
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

Avoid sign conversion warnings related to FD_* in mu=
sl

In musl FD_* do unsigned operations of the operand
without casting=2E g=
libc uses explicit casting where
required=2E Cast the operands to an unsign=
ed value
so that both libraries are happy=2E

The surrounding code already =
ensures that the
fd is non-negative, so this is safe=2E

This does not work=
 on Windows, but most of the
code is guarded by #if SELECT, which is non-Wi=
ndows
anyway=2E

Change-Id: I237e59c490fb50003f207b56c743429f78fc4b8e
Signe=
d-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojo=
caru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2390
Message-Id: <20261207215220=2E23294-1-gert@greenie=2Emuc=2Ede=
>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261207215220=2E23294-1-g=
ert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede=
>
---
M src/openvpn/event=2Ec
M src/openvpn/fdmisc=2Eh
2 files changed, 15 =
insertions(+), 19 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn refs/changes/90/2390/2

diff --git a/src/openvpn/event=2Ec b/sr=
c/openvpn/event=2Ec
index c4a856d=2E=2E06df285 100644
--- a/src/openvpn/eve=
nt=2Ec
+++ b/src/openvpn/event=2Ec
@@ -964,8 +964,8 @@
 
     if (event >=
=3D 0 && event < ses->capacity)
     {
-        FD_CLR(event, &ses->readfds=
);
-        FD_CLR(event, &ses->writefds);
+        FD_CLR((unsigned int)ev=
ent, &ses->readfds);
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
-                FD_CLR(eve=
nt, &ses->readfds);
+                FD_CLR((unsigned int)event, &ses->read=
fds);
             }
             if (rwflags & EVENT_WRITE)
             {=

@@ -1014,7 +1014,7 @@
             }
             else
             {
-   =
             FD_CLR(event, &ses->writefds);
+                FD_CLR((unsign=
ed int)event, &ses->writefds);
             }
         }
     }
@@ -1029,11=
 +1029,11 @@
 se_wait_return(struct se_set *ses, const fd_set *read, const =
fd_set *write, struct event_set_return *out,
                int outlen)
 {=

-    int i, j =3D 0;
-    for (i =3D 0; i <=3D ses->maxfd && j < outlen; +=
+i)
+    int j =3D 0;
+    for (int i =3D 0; i <=3D ses->maxfd && j < outle=
n; ++i)
     {
-        const bool r =3D FD_ISSET(i, read);
-        const =
bool w =3D FD_ISSET(i, write);
+        const bool r =3D FD_ISSET((unsigned=
 int)i, read);
+        const bool w =3D FD_ISSET((unsigned int)i, write);
=
         if (r || w)
         {
             out->rwflags =3D 0;
diff --git=
 a/src/openvpn/fdmisc=2Eh b/src/openvpn/fdmisc=2Eh
index 15ee3cd=2E=2E73242=
7b 100644
--- a/src/openvpn/fdmisc=2Eh
+++ b/src/openvpn/fdmisc=2Eh
@@ -35,=
23 +35,19 @@
 
 void set_cloexec(socket_descriptor_t fd);
 
-#if defined(__=
GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC dia=
gnostic ignored "-Wsign-conversion"
-#endif
-
 static inline void
 openvpn_=
fd_set(socket_descriptor_t fd, fd_set *setp)
 {
 #ifndef _WIN32 /* The Wind=
ows FD_SET() implementation does not overflow */
     ASSERT(fd >=3D 0 && f=
d < FD_SETSIZE);
-#endif
+    /* fd is known to be non-negative here; the c=
ast avoids
+     * -Wsign-conversion with libc implementations (e=2Eg=2E mu=
sl)
+     * whose FD_SET() does unsigned arithmetic on the descriptor */
+ =
   FD_SET((unsigned int)fd, setp);
+#else
     FD_SET(fd, setp);
+#endif
 }=

 #undef FD_SET /* prevent direct use of FD_SET() */
 
-#if defined(__GNUC_=
_) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
-#endif /* F=
D_MISC_H */
+#endif        /* FD_MISC_H */

-- 
To view, visit https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2390?usp=3Demail
To unsubscribe, or for help=
 writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3D=
email

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branc=
h: master
Gerrit-Change-Id: I237e59c490fb50003f207b56c743429f78fc4b8e
Gerri=
t-Change-Number: 2390
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <f=
rank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--7nnPaZyjCMg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2390?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">Avoid sign conversion warnings related to FD_* in musl<br><br>In musl F=
D_* do unsigned operations of the operand<br>without casting=2E glibc uses =
explicit casting where<br>required=2E Cast the operands to an unsigned valu=
e<br>so that both libraries are happy=2E<br><br>The surrounding code alread=
y ensures that the<br>fd is non-negative, so this is safe=2E<br><br>This do=
es not work on Windows, but most of the<br>code is guarded by #if SELECT, w=
hich is non-Windows<br>anyway=2E<br><br>Change-Id: I237e59c490fb50003f207b5=
6c743429f78fc4b8e<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Ge=
rrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2390<br>Message-Id: &l=
t;20261207215220=2E23294-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=
=2Ekernel=2Eorg/openvpn-devel/20261207215220=2E23294-1-gert@greenie=2Emuc=
=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---=
<br>M src/openvpn/event=2Ec<br>M src/openvpn/fdmisc=2Eh<br>2 files changed,=
 15 insertions(+), 19 deletions(-)<br><br></pre><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/90/2390/2</pre><pre sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff =
--git a/src/openvpn/event=2Ec b/src/openvpn/event=2Ec</span><br><span>index=
 c4a856d=2E=2E06df285 100644</span><br><span>--- a/src/openvpn/event=2Ec</s=
pan><br><span>+++ b/src/openvpn/event=2Ec</span><br><span>@@ -964,8 +964,8 =
@@</span><br><span> </span><br><span>     if (event &gt;=3D 0 &amp;&amp; ev=
ent &lt; ses-&gt;capacity)</span><br><span>     {</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        FD_CLR(event, &amp;ses-&gt;readfds);</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        FD_CLR(event, &a=
mp;ses-&gt;writefds);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        FD_CLR((unsigned int)event, &amp;ses-&gt;readfds);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        FD_CLR((unsigned int)event=
, &amp;ses-&gt;writefds);</span><br><span>         ses-&gt;args[event] =3D =
NULL;</span><br><span>     }</span><br><span>     else</span><br><span>@@ -=
1006,7 +1006,7 @@</span><br><span>             }</span><br><span>          =
   else</span><br><span>             {</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-                FD_CLR(event, &amp;ses-&gt;readfds);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                FD_CLR((u=
nsigned int)event, &amp;ses-&gt;readfds);</span><br><span>             }</s=
pan><br><span>             if (rwflags &amp; EVENT_WRITE)</span><br><span> =
            {</span><br><span>@@ -1014,7 +1014,7 @@</span><br><span>       =
      }</span><br><span>             else</span><br><span>             {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-                FD_CLR(e=
vent, &amp;ses-&gt;writefds);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                FD_CLR((unsigned int)event, &amp;ses-&gt;writefds=
);</span><br><span>             }</span><br><span>         }</span><br><spa=
n>     }</span><br><span>@@ -1029,11 +1029,11 @@</span><br><span> se_wait_r=
eturn(struct se_set *ses, const fd_set *read, const fd_set *write, struct e=
vent_set_return *out,</span><br><span>                int outlen)</span><br=
><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int i, j=
 =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (i =3D=
 0; i &lt;=3D ses-&gt;maxfd &amp;&amp; j &lt; outlen; ++i)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    int j =3D 0;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt;=3D ses-&gt=
;maxfd &amp;&amp; j &lt; outlen; ++i)</span><br><span>     {</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        const bool r =3D FD_ISSET(i,=
 read);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        const =
bool w =3D FD_ISSET(i, write);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        const bool r =3D FD_ISSET((unsigned int)i, read);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        const bool w =3D F=
D_ISSET((unsigned int)i, write);</span><br><span>         if (r || w)</span=
><br><span>         {</span><br><span>             out-&gt;rwflags =3D 0;</=
span><br><span>diff --git a/src/openvpn/fdmisc=2Eh b/src/openvpn/fdmisc=2Eh=
</span><br><span>index 15ee3cd=2E=2E732427b 100644</span><br><span>--- a/sr=
c/openvpn/fdmisc=2Eh</span><br><span>+++ b/src/openvpn/fdmisc=2Eh</span><br=
><span>@@ -35,23 +35,19 @@</span><br><span> </span><br><span> void set_cloe=
xec(socket_descriptor_t fd);</span><br><span> </span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic=
 ignored &quot;-Wsign-conversion&quot;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-</span><br><span> static inline void</span><br><span> openvpn_fd_set(sock=
et_descriptor_t fd, fd_set *setp)</span><br><span> {</span><br><span> #ifnd=
ef _WIN32 /* The Windows FD_SET() implementation does not overflow */</span=
><br><span>     ASSERT(fd &gt;=3D 0 &amp;&amp; fd &lt; FD_SETSIZE);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* fd is known to be non-negative her=
e; the cast avoids</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
    * -Wsign-conversion with libc implementations (e=2Eg=2E musl)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+     * whose FD_SET() does un=
signed arithmetic on the descriptor */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    FD_SET((unsigned int)fd, setp);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span>     FD_SET(fd, se=
tp);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><b=
r><span> }</span><br><span> #undef FD_SET /* prevent direct use of FD_SET()=
 */</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
#if defined(__GNUC__) || defined(__clang__)</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif /*=
 FD_MISC_H */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif=
        /* FD_MISC_H */</span><br></pre><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2390?usp=3Demail">change 2390</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2390?usp=3Demail"/><met=
a itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"di=
splay:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:n=
one"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Br=
anch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I237e59c=
490fb50003f207b56c743429f78fc4b8e </div>
<div style=3D"display:none"> Gerri=
t-Change-Number: 2390 </div>
<div style=3D"display:none"> Gerrit-PatchSet: =
2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;f=
rank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eo=
rg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;ope=
nvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--7nnPaZyjCMg=--


--===============0464101710714394063==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0464101710714394063==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0464101710714394063==--

