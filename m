Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80954606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iUdpGsqX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AlPqJcpH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kRPUoQhv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=c1BGrbCF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RW2Cy1GhMffl+vuExY0GXKzlSlmWHda83Tyrnp2Gr4A=; b=iUdpGsqX1KTpp+dKbcd81wt/9v
	d1mgSNkpZP0yqBTXAhcLP05QAr3lcvw7Nqu+RXSd3W8QGWRQO0H+i7GduJqusBlbulGGFa9ooKvjt
	PI0AH3IrTuJ148pwXGDliZWbo+XTr7uupgQOCArdePkZvcSt7j2cyETWS0YA/RZZesUQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeTsM-000000007UO-3q39;
	Fri, 18 Dec 2026 09:03:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeTsM-000000007UI-0xEo
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:03:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aeJft0ZlTexHWCBWi5ehS94witdK2E7owApab0sHEYc=; b=AlPqJcpH4E5uxXo5OGh8aofm+h
 N4lMZMAvXeZYjNTi+VDbVRgicZ9P8e+WDSSDjbF8ccjOMw9lg0VS1yhQtbX8BRcKyn9VOuTIZ4obT
 kelHR1pFd7+V86t15bCSZ6ZbvOOzgJTZtGSuMMOYBS0US1GNgr7f9sv9sWZTPzB6rb7Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aeJft0ZlTexHWCBWi5ehS94witdK2E7owApab0sHEYc=; b=kRPUoQhvDpimUofQd0UgF/5oms
 hS1rdpcMrF570Mj6Rc+g2StFeovVIygsCLyR4+StoJeHOR87+kc1Yj96rc2DhD1lEkEm3mrb6xMOE
 F1wUKkk0JI8HZLqKDKDpxi7uD0V0iC1uhCIvTPEbfwETlVumWm7AAuAmQyhYlBSUS/qk=;
Received: from mail-ed1-f43.google.com ([209.85.208.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeTsL-000000007DV-1SnR for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:03:42 +0000
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-6c94d1ef71fso1682847a12.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 01:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797584615; x=1798189415; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=aeJft0ZlTexHWCBWi5ehS94witdK2E7owApab0sHEYc=;
 b=c1BGrbCFlcPW8VvQjgc2F5KQpaERTJFdetaYgz+eUSNkudH4vJRbXhPhMam6IHGN12
 5leCSDeQ6S5R2R8K8Y0yqDdr2bxECSQWcxYecndnyqcwdTgyeVfWVI9gNIsMT68w7sNj
 jdQBmwhhSkImnFawjBt3a+sBdYUHZBwVZ/RgN+GTilbaX+w72qKDbuS9gBvlYvOflf8G
 vb32USg6BU84mLjs1y7jBJeb30ojXB7S7cpUKTLz1UHAJ0YRWdXHsBlm9vqgLKJPoI0j
 meIrZtV3rz9khSmEqXVYZ/9LY4/LQ71HTYc4rCQnBnjdwulNz7INuFG6IbJeVrEe8Wc1
 GnlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797584615; x=1798189415;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=aeJft0ZlTexHWCBWi5ehS94witdK2E7owApab0sHEYc=;
 b=U9lISVp4XWz1zusb42iI/WKlPnw7bx0vvtk7US3aS0CdWosawjAoIx/6D+0s0tF5os
 4yo0aClBz2/JTV78N29/nrWo+4tsJoScTKcdoKLEl050CVct5vz9h2n+nqiq07f7T5SB
 GTxAtSogP0Ny5fb7wA1RmcYN5vqBIrQOChm0CCJMaIXOT7AjShhb3sEGOaIJGUX2GSE1
 STxLwOliwtpK3a79P4PhIscNlSCYaPikFFLI0swzwsjDhBF8kIIrMNio4bKJlKCu8TmB
 ggzDIIid3WSwwn9pFkxvlLOpfyhmbq69a7jZZ4E8mWeP9CDgvSjDG2wgtNpFZzqzMPaK
 ld1A==
X-Forwarded-Encrypted: i=1;
 AL+hErFojHQwJPyaxToGARRH3qqOMUjtuA2+Id/bbCoJHUREBg1ofRtAmO/twIfEYa4j0ANsG+E5X2M6dtDsc/IK@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF4WyPCrokfQAlDTYcLyFiIz65ZiFc3OUU5qfmJUA9Ki4dfyCBe
 VLlpr4msl1pc5dMsbnRTvQSmH1y7Vrek9qGCVSpYuaZhJ42x6/9DAmbUg+cB03fpiTAyElTRO7z
 3BLf9tjnxiD/c44bqv85DYIbRPmPek9WT71CurC04fV6HHckdjh3zsWPFsLrJNW+qxrHK
X-Gm-Gg: AZFdTZe77RCpDn0pqyYfwFMqeSXMiXvexwcwelzIx0YB8Xtbbgu76VL0OW5cURUOD0d
 lAYCRbE3ETPyqvtYBxM/o70lRBOZ6i0PubTKaJGDWp2E8qCk+FfcCOvHDbNJQXcG1EkrCl8VR+j
 c+9cTOxEbIb5dvJjdgWYNZRID9TLG1lHbxiDqPmDEx8HDBThcjGebDr0sRnR6t3JbqHZfSmR7b1
 LfbzL6CXdVk3yXe3tUnLLfiUVaeU6C22LnRScfl48Y6U7wekO3mL8JN66Ngn435oVJf0391AKYG
 LKuIECAG5KrFEZPIhyTB7qmVa8J04K1IvljA1hIZN88BTKZ82njQl54MotZBu+FYC8liQfg34jn
 QIjbrVP12BeBG56y3Ix4TOjPWMGsUMHzsIfqEX7zrB2dSK9sEC6ocQqUZy44BmB6nfmTwRBBVct
 YgaCMW9dBcw/VNt1e1Ql2xU4JC/UzyCroqIp1WNjWQoHEOUuI1zQo1ypaD8JOGTMwKdz/diAMs6
 9m17LsQtSL3fRrqDAw6aHFl3A2o74atACtSwVl09QUSXjluaWsXUrnu6BWVSqkA52liZENlBhmv
 hLRltrgifl/R4Kgq3Rj1PbEJ13tVIUKbkvJ8qD7PoN9PmsWfdMUigMwCkgROPMkmkXBcZB41WnT
 xqIWlYsz5mrPGm3iJNzPcClfKvK21b7plZJw72xyiEj95S9NLLzu6e6e01OylNCdRDEVCZEV0dt
 5IJ0GVAvM6I1gaPV23p18Ed6P5NKjbA//YsbEf8g==
X-Received: by 2002:a05:6402:c6d3:20b0:6ba:728e:2d1f with SMTP id
 4fb4d7f45d1cf-6cb34dad677mr1971215a12.19.1797584614429; 
 Fri, 18 Dec 2026 01:03:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4648sm6881441f8f.48.2026.12.18.01.03.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:03:33 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 09:03:33 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa
X-Gerrit-Change-Number: 2432
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2432?usp=email>
X-Gerrit-Commit: 2b3fe7fb07d9161dc01f82423315060de2e5a60f
In-Reply-To: <gerrit.1797356194000.I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa@gerrit.openvpn.net>
References: <gerrit.1797356194000.I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzU2MTk0MDAwLkk2MmJiZmM3NDlmZTNmY2M4YzEzOTljOWU0ZWZjYmMxNmIwNzA4MmFhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1083b1e77828da45f0b9c7c8867e12f59638e134-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeTsL-000000007DV-1SnR
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpn: Avoid sign
 conversion warnings in wmain()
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
Content-Type: multipart/mixed; boundary="===============0424284728092486132=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0424284728092486132==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Ir/XTUDfCFM="; charset=UTF-8

--Ir/XTUDfCFM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2432?usp=3Demail )

Change subject: openvpn: Avoid sign convers=
ion warnings in wmain()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

openvpn: Avoid sign conversion warnings in wmain()

Nothing to b=
e done but casting here=2E But add some
error handling which was weirdly mi=
ssing=2E

Change-Id: I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa
Signed-off-b=
y: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <r=
azvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2432
Message-Id: <20261215201211=2E9328-1-gert@greenie=2Emuc=2Ede>
URL: h=
ttps://lore=2Ekernel=2Eorg/openvpn-devel/20261215201211=2E9328-1-gert@green=
ie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M s=
rc/openvpn/openvpn=2Ec
1 file changed, 10 insertions(+), 18 deletions(-)


=


diff --git a/src/openvpn/openvpn=2Ec b/src/openvpn/openvpn=2Ec
index d9a7=
c85=2E=2E94da727 100644
--- a/src/openvpn/openvpn=2Ec
+++ b/src/openvpn/ope=
nvpn=2Ec
@@ -352,17 +352,10 @@
 
 #ifdef _WIN32
 
-#if defined(__GNUC__) ||=
 defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ig=
nored "-Wsign-conversion"
-#endif
-
 int
 wmain(int argc, wchar_t *wargv[])=

 {
     char **argv;
-    int ret;
-    int i;
 
     /* Initialize the me=
ssage output, so that msg() can be used below */
     error_reset();
@@ -39=
3,23 +386,26 @@
         return 1;
     }
 
-    if ((argv =3D calloc(argc =
+ 1, sizeof(char *))) =3D=3D NULL)
+    if ((argv =3D calloc((size_t)argc +=
 1, sizeof(char *))) =3D=3D NULL)
     {
         LocalFree(wargv);
       =
  return 1;
     }
 
-    for (i =3D 0; i < argc; i++)
+    for (int i =3D =
0; i < argc; i++)
     {
-        int n =3D WideCharToMultiByte(CP_UTF8, 0,=
 wargv[i], -1, NULL, 0, NULL, NULL);
-        argv[i] =3D malloc(n);
-     =
   WideCharToMultiByte(CP_UTF8, 0, wargv[i], -1, argv[i], n, NULL, NULL);
+=
        int size =3D WideCharToMultiByte(CP_UTF8, 0, wargv[i], -1, NULL, 0,=
 NULL, NULL);
+        argv[i] =3D malloc((size_t)size);
+        if (!Wide=
CharToMultiByte(CP_UTF8, 0, wargv[i], -1, argv[i], size, NULL, NULL))
+    =
    {
+            msg(M_FATAL | M_ERRNO, "Failed to convert command line t=
o UTF-8=2E");
+        }
     }
     LocalFree(wargv);
 
-    ret =3D openv=
pn_main(argc, argv);
+    int ret =3D openvpn_main(argc, argv);
 
-    for =
(i =3D 0; i < argc; i++)
+    for (int i =3D 0; i < argc; i++)
     {
     =
    free(argv[i]);
     }
@@ -418,10 +414,6 @@
     return ret;
 }
 
-#if d=
efined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
=
-
 #else  /* ifdef _WIN32 */
 int
 main(int argc, char *argv[])

-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2432?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: ope=
nvpn
Gerrit-Branch: master
Gerrit-Change-Id: I62bbfc749fe3fcc8c1399c9e4efcb=
c16b07082aa
Gerrit-Change-Number: 2432
Gerrit-PatchSet: 2
Gerrit-Owner: Fra=
nk Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mai=
lbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2En=
et>

--Ir/XTUDfCFM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2432?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">openvpn: Avoid sign conversion war=
nings in wmain()<br><br>Nothing to be done but casting here=2E But add some=
<br>error handling which was weirdly missing=2E<br><br>Change-Id: I62bbfc74=
9fe3fcc8c1399c9e4efcbc16b07082aa<br>Signed-off-by: Frank Lichtenheld &lt;fr=
ank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2432<b=
r>Message-Id: &lt;20261215201211=2E9328-1-gert@greenie=2Emuc=2Ede&gt;<br>UR=
L: https://lore=2Ekernel=2Eorg/openvpn-devel/20261215201211=2E9328-1-gert@g=
reenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ed=
e&gt;<br>---<br>M src/openvpn/openvpn=2Ec<br>1 file changed, 10 insertions(=
+), 18 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;"><span>diff --git a/src/openvpn/openvpn=2Ec b=
/src/openvpn/openvpn=2Ec</span><br><span>index d9a7c85=2E=2E94da727 100644<=
/span><br><span>--- a/src/openvpn/openvpn=2Ec</span><br><span>+++ b/src/ope=
nvpn/openvpn=2Ec</span><br><span>@@ -352,17 +352,10 @@</span><br><span> </s=
pan><br><span> #ifdef _WIN32</span><br><span> </span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic=
 ignored &quot;-Wsign-conversion&quot;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-</span><br><span> int</span><br><span> wmain(int argc, wchar_t *wargv[])<=
/span><br><span> {</span><br><span>     char **argv;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    int ret;</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    int i;</span><br><span> </span><br><span>     /*=
 Initialize the message output, so that msg() can be used below */</span><b=
r><span>     error_reset();</span><br><span>@@ -393,23 +386,26 @@</span><br=
><span>         return 1;</span><br><span>     }</span><br><span> </span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    if ((argv =3D calloc(argc =
+ 1, sizeof(char *))) =3D=3D NULL)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if ((argv =3D calloc((size_t)argc + 1, sizeof(char *))) =
=3D=3D NULL)</span><br><span>     {</span><br><span>         LocalFree(warg=
v);</span><br><span>         return 1;</span><br><span>     }</span><br><sp=
an> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (i =3D 0;=
 i &lt; argc; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   for (int i =3D 0; i &lt; argc; i++)</span><br><span>     {</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        int n =3D WideCharToMultiBy=
te(CP_UTF8, 0, wargv[i], -1, NULL, 0, NULL, NULL);</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        argv[i] =3D malloc(n);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        WideCharToMultiByte(CP_UTF8, =
0, wargv[i], -1, argv[i], n, NULL, NULL);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        int size =3D WideCharToMultiByte(CP_UTF8, 0, =
wargv[i], -1, NULL, 0, NULL, NULL);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        argv[i] =3D malloc((size_t)size);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        if (!WideCharToMultiByte(CP_U=
TF8, 0, wargv[i], -1, argv[i], size, NULL, NULL))</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            msg(M_FATAL | M_ERRNO, &quot;Failed to conv=
ert command line to UTF-8=2E&quot;);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        }</span><br><span>     }</span><br><span>     Loca=
lFree(wargv);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    ret =3D openvpn_main(argc, argv);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    int ret =3D openvpn_main(argc, argv);</span=
><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (=
i =3D 0; i &lt; argc; i++)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    for (int i =3D 0; i &lt; argc; i++)</span><br><span>     {</span=
><br><span>         free(argv[i]);</span><br><span>     }</span><br><span>@=
@ -418,10 +414,6 @@</span><br><span>     return ret;</span><br><span> }</sp=
an><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if def=
ined(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-</span><br><span> #else  /* ifdef _WIN32 */</span><br><span> int</span=
><br><span> main(int argc, char *argv[])</span><br></pre><p>To view, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2432?usp=3Demail">cha=
nge 2432</a>=2E To unsubscribe, or for help writing mail filters, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2432=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div styl=
e=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:no=
ne"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chang=
e-Id: I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa </div>
<div style=3D"displa=
y:none"> Gerrit-Change-Number: 2432 </div>
<div style=3D"display:none"> Ger=
rit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lic=
htenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razva=
nc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn=
-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></htm=
l>
--Ir/XTUDfCFM=--


--===============0424284728092486132==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0424284728092486132==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0424284728092486132==--

