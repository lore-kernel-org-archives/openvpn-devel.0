Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0531606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JNSl/9BJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NmxACtZw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QxMWMMUv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fWM2INhu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=cJ+90PDdzLoVCML0aTxre/f4qlycm+fh4x09ksxaEYM=; b=JNSl/9BJjCmB5L1GTd2jpT9j0z
	xizmo7YRua0tIysZ/l8hf7csL0yex1WDpKX7e/qzo2YjPnwFDepUaMPgDiJMa6WuDHTTIKhSFMPpF
	xY4wYDFyo4T0wwegBJZNd21aULeQsfbt8p/1EUTLLv8OcBABG4uyj1UANiX+EJnLBZZI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY4uI-000000007RE-1g44;
	Mon, 30 Nov 2026 17:11:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY4uE-000000007R2-3a0t
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:11:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=udjCljxwRwtIjH8kaf2qyz2vUNRCNY0ZaeJeQ2yMoV4=; b=NmxACtZwrfN3qHGY6NseijCio8
 /jDQJFWvyqJLdFZWnr3LpUEXcMm03yc40z/sT2JuQBx82X397P27CCgN2F8ESomprmmOcYz2ThnxR
 QZZQ5vPMXLHzXX5WgJ+7mFkfdsR8pd+Fn7Of5lC1GOZxFcWAis2zF+V4RbUKZX1lWwks=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=udjCljxwRwtIjH8kaf2qyz2vUNRCNY0ZaeJeQ2yMoV4=; b=QxMWMMUvfgyyY8gGntTnYjsL/G
 hnLd0hEdROpATR2PVMoM4KTgJMd4m9WgKSBgBcKOsuC5dJgzQ03Gi76L6+kPHUG9VdYSKP47CCyK4
 TCXGCMqOlAeNkQcOFKu4K1sk/8rjt5BQgQj55OUfsZjTqN30FxjlA9jX7xRYG6KBkEqc=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY4u9-000000002L4-31TH for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:11:07 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so48284825e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 09:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796058659; x=1796663459; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=udjCljxwRwtIjH8kaf2qyz2vUNRCNY0ZaeJeQ2yMoV4=;
 b=fWM2INhuc0irmkqg3XdtWedUwL+v2sR8eGERtsviFFf3KgQSbiT+qqAsKBoVyKQ8y8
 yesXxaivL58OjxD/5R++DRfu6yHugV0OlahwPNiaRX/PXv1dfBKN9jRiwXm3VPtImuzN
 9M/GM9J8CxSkM/zt/UrnVATU7YLUj87gYMwTnS2sJwXbaS1Ig/73d93iEdp6nj39BZLU
 wJlb+BVPJIgXYLB/PN0XoAw8TtNVYCigc4ZIr6IJPw00ad+cvrA13SjkB2jud0uuZP4t
 0R5MX4HQZBt7po5tboDoJMF+l1OrEoguW9YAAYGNtKhdLwFrK6k2Kh/u6nCpHYL7jFsV
 TadA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058659; x=1796663459;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=udjCljxwRwtIjH8kaf2qyz2vUNRCNY0ZaeJeQ2yMoV4=;
 b=dikxPb5dYY+4Y4pvm+tKl6gUZJmNAKfcmqNNnBZFGBNlgYVxBMLoXEJ2Ll1aQVZqIp
 xb/1oxXEBfvtHWYvdB/A7CZbQnoPLKszw0bbkBtETdsK1bdOP7zfGxTisTAukzNOvSGv
 5ap/3gzIJh4H/mYm34BHKr39S0Plihn/U61GYoWkIoaBt5I8ZASiBxvUMzRhrUplTbn2
 3YLg8Ax+wV1hcEp81qE070tiRIBjT1kdIMMyN89sYtfen1QepQDPdFlrcNsIYuCAcr7l
 tZcl8KnAeCl1CxCwatWc+H89OS3kaHYasoHzn8EB8NJvxfOBp0+YcgbZqpZ8q05kgRd5
 +rxg==
X-Gm-Message-State: APuU4Z/TkEa2u2zLJV5EdDwXORIe6t0pdlIjcHl3k6a4Zg89ESmTabUm
 Cu9O+ojoPOxdyK4/ll097UFMYYPA+YxBd236EPrK+DZvJWSoEszK9cL/P/uoryUGrut5nXm3iqe
 HGTz0LolFjaBaiqIhCLyMBMEiyIV4MNcukmWzcXuNuXvm7xdEGJMusXMjj8DmU3JFLoL1iN4XHc
 s51NYYzg==
X-Gm-Gg: AZFdTZeacaE6uuE9mn5qM/hhc7Axua1pCQ7o29nEu3KgQPG4AqsugWK+OCaLN5Iukvv
 gEDBuT4xgRCh+q+23/rVq7gBfkb866V2cYOMr+JxIo2NDs3lbgvIZ0dZQO810sfsgvg60X1efWu
 T6o2iAXvyULF0ngpYy9sKiAOV55KM1BhoCzsAdWWgSDXj3FqaRsMH2ksQbtIBvUeIzxkzEHJZc7
 2L9Z29GGTkwEKnoZHCHarBpkp0izi+UBtr8Cl914RBtbs1yV0cIQIsh2wj9dXEY7L0+nqPER8dn
 HrBgqHfHDOWaSYdMc1WD2omIPArhpQEu+Kh64Werjr+4sjn/bghrdh1emuX8fN0ZPb2TpC+MAoi
 wZ9qH/vmLs2JXnXMGmepKnO0+3eIKFUUR/cmii9J0zmsqqjO9AG7gE2fwjB0FTYFl/nlZPQcvcv
 14ZQGDMu5gg92LpEbFr2BYdKESC2LcZqRlN8vfJumnsAzspmDsT87X1oP7nQFNlJo19zgK3Wm4I
 J1kZ7GdFYKCCYsjHHD13oXZ2OZrGgi328uFMSgb6nX4JGm3D20pIVxCyWZ33L6EfLPDOvJi8yh7
 ECGslv59qVOXjblII8vyXz6xbPhuBJpvllIkPIU7kpk18KsbgPXCBiESq7cIA4EycGmYdlXK9p7
 0wzGlhgjcoRKmHV6baZDbIUlTr7nEDJb3LZRXacCu+eIVR5LvEUZYrK5ahqeWigGKBMrKywYFHW
 VhCjXnawUpZeMNQlw=
X-Received: by 2002:a05:600c:5249:b0:4bb:665c:a078 with SMTP id
 5b1f17b1804b1-4bb8893a89bmr691739135e9.28.1796058658791; 
 Mon, 30 Nov 2026 09:10:58 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b1ed8b6a05sm41983003f8f.43.2026.11.30.09.10.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:10:58 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 17:10:58 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f
X-Gerrit-Change-Number: 2380
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2380?usp=email>
X-Gerrit-Commit: 85c7e2c8f26aa6d9d85b524c190452fdf9d3e17f
References: <gerrit.1796058651000.Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLklhMjNjZGZjMjczNmMyZWYxYmVmMDQ0YjZjMWFkMzFlNTY2MDljYThmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6c329773b5c56856de31214b7e10b4f3abe2c92a-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY4u9-000000002L4-31TH
Subject: [Openvpn-devel] [M] Change in openvpn[master]: tapctl: Various code
 cleanups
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
Content-Type: multipart/mixed; boundary="===============2674794453807735891=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2674794453807735891==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="SUZSNj2wp7c="; charset=UTF-8

--SUZSNj2wp7c=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2380?usp=3Demail

to review the following change=2E
=


Change subject: tapctl: Various code cleanups
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

tapctl: Various code cleanups

- Switch =
to msglvl_t for x_msg() argument to make
  code more in sync with main open=
vpn source=2E
  Fixes one sign conversion warning=2E
- Remove exessive comm=
ents about error handling for Reg*
- Remove remaining #ifndef UNICODE handl=
ing=2E UNICODE is
  always enforced (see basic=2Eh)=2E
- Remove unnecessary=
 casts for malloc return value=2E

Change-Id: Ia23cdfc2736c2ef1bef044b6c1ad=
31e56609ca8f
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---=

M src/tapctl/error=2Eh
M src/tapctl/tap=2Ec
2 files changed, 23 insertions=
(+), 38 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/80/2380/1

diff --git a/src/tapctl/error=2Eh b/src/tapctl/e=
rror=2Eh
index 4424f56=2E=2Ef1848b6 100644
--- a/src/tapctl/error=2Eh
+++ b=
/src/tapctl/error=2Eh
@@ -25,11 +25,13 @@
 #include <stdbool=2Eh>
 #include=
 <stdlib=2Eh>
 
+typedef unsigned int msglvl_t;
+
 /*
  * These globals sho=
uld not be accessed directly,
  * but rather through macros or inline funct=
ions defined below=2E
  */
-extern unsigned int x_debug_level;
+extern msgl=
vl_t x_debug_level;
 extern int x_msg_line_num;
 
 /* msg() flags */
@@ -58=
,7 +60,7 @@
 
 
 /** Check muting filter */
-bool dont_mute(unsigned int fl=
ags);
+bool dont_mute(msglvl_t flags);
 
 /* Macro to ensure (and teach sta=
tic analysis tools) we exit on fatal errors */
 #ifdef _MSC_VER
@@ -84,9 +8=
6,9 @@
         EXIT_FATAL(flags);               \
     } while (false)
 
-=
void x_msg(const unsigned int flags, const char *format, =2E=2E=2E); /* sho=
uld be called via msg above */
+void x_msg(const msglvl_t flags, const char=
 *format, =2E=2E=2E); /* should be called via msg above */
 
-void x_msg_va=
(const unsigned int flags, const char *format, va_list arglist);
+void x_ms=
g_va(const msglvl_t flags, const char *format, va_list arglist);
 
 /* Inli=
ne functions */
 
@@ -98,7 +100,7 @@
 
 /** Return true if flags represent =
*/
 static inline bool
-msg_test(unsigned int flags)
+msg_test(msglvl_t fla=
gs)
 {
     return check_debug_level(flags);
 }
diff --git a/src/tapctl/tap=
=2Ec b/src/tapctl/tap=2Ec
index a3d83e9=2E=2E76ec569 100644
--- a/src/tapct=
l/tap=2Ec
+++ b/src/tapctl/tap=2Ec
@@ -394,8 +394,9 @@
     DWORD dwResult =
=3D RegQueryValueEx(hKey, szName, NULL, &dwValueType, NULL, &dwSize);
     =
if (dwResult !=3D ERROR_SUCCESS)
     {
-        SetLastError(dwResult); /*=
 MSDN does not mention RegQueryValueEx() to set GetLastError()=2E
-        =
                           But we do have an error code=2E Set last error m=
anually=2E */
+        /* MSDN does not mention RegQueryValueEx() to set Ge=
tLastError()=2E But
+           we do have an error code=2E Set last error =
manually=2E */
+        SetLastError(dwResult);
         msg(M_NONFATAL | M=
_ERRNO, "%s: enumerating \"%ls\" registry value failed", __FUNCTION__,
    =
         szName);
         return dwResult;
@@ -407,7 +408,7 @@
         ca=
se REG_EXPAND_SZ:
         {
             /* Read value=2E */
-            =
LPWSTR szValue =3D (LPWSTR)malloc(dwSize);
+            LPWSTR szValue =3D =
malloc(dwSize);
             if (szValue =3D=3D NULL)
             {
      =
           msg(M_FATAL, "%s: malloc(%u) failed", __FUNCTION__, dwSize);
@@ =
-417,9 +418,7 @@
             dwResult =3D RegQueryValueEx(hKey, szName, NU=
LL, NULL, (LPBYTE)szValue, &dwSize);
             if (dwResult !=3D ERROR_S=
UCCESS)
             {
-                SetLastError(
-                    =
dwResult); /* MSDN does not mention RegQueryValueEx() to set GetLastError()=
=2E But
-                                  we do have an error code=2E Set =
last error manually=2E */
+                SetLastError(dwResult);
        =
         msg(M_NONFATAL | M_ERRNO, "%s: reading \"%ls\" registry value fail=
ed", __FUNCTION__,
                     szName);
                 free(szVa=
lue);
@@ -429,15 +428,9 @@
             if (dwValueType =3D=3D REG_EXPAND_S=
Z)
             {
                 /* Expand the environment strings=2E */
=
-                DWORD
-                dwSizeExp =3D dwSize * 2, dwCountEx=
p =3D
-#ifdef UNICODE
-                                            dwSizeEx=
p / sizeof(WCHAR);
-#else
-                                            dwSi=
zeExp / sizeof(WCHAR)
-                                            - 1; /* =
Note: ANSI version requires one extra char=2E */
-#endif
-                L=
PWSTR szValueExp =3D (LPWSTR)malloc(dwSizeExp);
+                DWORD dwSi=
zeExp =3D dwSize * 2;
+                DWORD dwCountExp =3D dwSizeExp / siz=
eof(WCHAR);
+                LPWSTR szValueExp =3D malloc(dwSizeExp);
     =
            if (szValueExp =3D=3D NULL)
                 {
                =
     free(szValue);
@@ -465,14 +458,9 @@
                 {
               =
      /* Retry with a bigger buffer=2E */
                     free(szValue=
Exp);
-#ifdef UNICODE
                     dwSizeExp =3D dwCountExpResult *=
 sizeof(WCHAR);
-#else
-                    /* Note: ANSI version requires =
one extra char=2E */
-                    dwSizeExp =3D (dwCountExpResult +=
 1) * sizeof(WCHAR);
-#endif
                     dwCountExp =3D dwCountExp=
Result;
-                    szValueExp =3D (LPWSTR)malloc(dwSizeExp);
+   =
                 szValueExp =3D malloc(dwSizeExp);
                     if =
(szValueExp =3D=3D NULL)
                     {
                         fr=
ee(szValue);
@@ -555,9 +543,7 @@
                 continue;
             }
=
 
-            SetLastError(
-                dwResult); /* MSDN does not m=
ention RegQueryValueEx() to set GetLastError()=2E But we
-                 =
             do have an error code=2E Set last error manually=2E */
+      =
      SetLastError(dwResult);
             msg(M_NONFATAL | M_ERRNO, "%s: q=
uerying \"NetCfgInstanceId\" registry value failed",
                 __FUN=
CTION__);
             break;
@@ -973,7 +959,7 @@
 tap_set_adapter_name(_In=
_ LPCGUID pguidAdapter, _In_ LPCWSTR szName, _In_ BOOL bSilent)
 {
     DWO=
RD dwResult;
-    int msg_flag =3D bSilent ? M_WARN : M_NONFATAL;
+    msgl=
vl_t msg_flag =3D bSilent ? M_WARN : M_NONFATAL;
     msg_flag |=3D M_ERRNO=
;
 
     if (pguidAdapter =3D=3D NULL || szName =3D=3D NULL)
@@ -999,8 +985=
,7 @@
     dwResult =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_Q=
UERY_VALUE, &hKey);
     if (dwResult !=3D ERROR_SUCCESS)
     {
-        S=
etLastError(dwResult); /* MSDN does not mention RegOpenKeyEx() to set GetLa=
stError()=2E But
-                                   we do have an error co=
de=2E Set last error manually=2E */
+        SetLastError(dwResult);
      =
   msg(msg_flag, "%s: RegOpenKeyEx(HKLM, \"%ls\") failed", __FUNCTION__, sz=
RegKey);
         goto cleanup_szAdapterId;
     }
@@ -1167,8 +1152,7 @@
  =
       dwResult =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ,=
 &hKey);
         if (dwResult !=3D ERROR_SUCCESS)
         {
-            =
SetLastError(dwResult); /* MSDN does not mention RegOpenKeyEx() to set GetL=
astError()=2E
-                                       But we do have an err=
or code=2E Set last error manually=2E */
+            SetLastError(dwResult=
);
             msg(M_WARN | M_ERRNO, "%s: RegOpenKeyEx(HKLM, \"%ls\") fail=
ed", __FUNCTION__, szRegKey);
             goto cleanup_szAdapterId;
      =
   }
@@ -1187,12 +1171,11 @@
         /* Append to the list=2E */
         =
size_t hwid_size =3D (wcszlen(szzDeviceHardwareIDs) + 1) * sizeof(WCHAR);
 =
        size_t name_size =3D (wcslen(szName) + 1) * sizeof(WCHAR);
-       =
 struct tap_adapter_node *node =3D (struct tap_adapter_node *)malloc(
-    =
        sizeof(struct tap_adapter_node) + hwid_size + name_size);
+        =
size_t alloc_size =3D sizeof(struct tap_adapter_node) + hwid_size + name_si=
ze;
+        struct tap_adapter_node *node =3D malloc(alloc_size);
        =
 if (node =3D=3D NULL)
         {
-            msg(M_FATAL, "%s: malloc(%u)=
 failed", __FUNCTION__,
-                sizeof(struct tap_adapter_node) + =
hwid_size + name_size);
+            msg(M_FATAL, "%s: malloc(%zu) failed",=
 __FUNCTION__, alloc_size);
             dwResult =3D ERROR_OUTOFMEMORY;
  =
           goto cleanup_szName;
         }

-- 
To view, visit https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2380?usp=3Demail
To unsubscribe, or for help=
 writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3D=
email

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch:=
 master
Gerrit-Change-Id: Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f
Gerrit-=
Change-Number: 2380
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <fra=
nk@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
=
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--SUZSNj2wp7c=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2380?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">tapctl: Various code cleanups<br><br>- Switch to msglvl_t =
for x_msg() argument to make<br>  code more in sync with main openvpn sourc=
e=2E<br>  Fixes one sign conversion warning=2E<br>- Remove exessive comment=
s about error handling for Reg*<br>- Remove remaining #ifndef UNICODE handl=
ing=2E UNICODE is<br>  always enforced (see basic=2Eh)=2E<br>- Remove unnec=
essary casts for malloc return value=2E<br><br>Change-Id: Ia23cdfc2736c2ef1=
bef044b6c1ad31e56609ca8f<br>Signed-off-by: Frank Lichtenheld &lt;frank@lich=
tenheld=2Ecom&gt;<br>---<br>M src/tapctl/error=2Eh<br>M src/tapctl/tap=2Ec<=
br>2 files changed, 23 insertions(+), 38 deletions(-)<br><br></pre><pre cla=
ss=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/80/2=
380/1</pre><pre style=3D"font-family: monospace,monospace; white-space: pre=
-wrap;"><span>diff --git a/src/tapctl/error=2Eh b/src/tapctl/error=2Eh</spa=
n><br><span>index 4424f56=2E=2Ef1848b6 100644</span><br><span>--- a/src/tap=
ctl/error=2Eh</span><br><span>+++ b/src/tapctl/error=2Eh</span><br><span>@@=
 -25,11 +25,13 @@</span><br><span> #include &lt;stdbool=2Eh&gt;</span><br><=
span> #include &lt;stdlib=2Eh&gt;</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+typedef unsigned int msglvl_t;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /*</span><br=
><span>  * These globals should not be accessed directly,</span><br><span> =
 * but rather through macros or inline functions defined below=2E</span><br=
><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-extern uns=
igned int x_debug_level;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+extern msglvl_t x_debug_level;</span><br><span> extern int x_msg_line_=
num;</span><br><span> </span><br><span> /* msg() flags */</span><br><span>@=
@ -58,7 +60,7 @@</span><br><span> </span><br><span> </span><br><span> /** C=
heck muting filter */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
bool dont_mute(unsigned int flags);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+bool dont_mute(msglvl_t flags);</span><br><span> </span><br=
><span> /* Macro to ensure (and teach static analysis tools) we exit on fat=
al errors */</span><br><span> #ifdef _MSC_VER</span><br><span>@@ -84,9 +86,=
9 @@</span><br><span>         EXIT_FATAL(flags);               \</span><br>=
<span>     } while (false)</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-void x_msg(const unsigned int flags, const char *for=
mat, =2E=2E=2E); /* should be called via msg above */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void x_msg(const msglvl_t flags, const ch=
ar *format, =2E=2E=2E); /* should be called via msg above */</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-void x_msg_va(cons=
t unsigned int flags, const char *format, va_list arglist);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+void x_msg_va(const msglvl_t flags,=
 const char *format, va_list arglist);</span><br><span> </span><br><span> /=
* Inline functions */</span><br><span> </span><br><span>@@ -98,7 +100,7 @@<=
/span><br><span> </span><br><span> /** Return true if flags represent */</s=
pan><br><span> static inline bool</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-msg_test(unsigned int flags)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+msg_test(msglvl_t flags)</span><br><span> {</span><br>=
<span>     return check_debug_level(flags);</span><br><span> }</span><br><s=
pan>diff --git a/src/tapctl/tap=2Ec b/src/tapctl/tap=2Ec</span><br><span>in=
dex a3d83e9=2E=2E76ec569 100644</span><br><span>--- a/src/tapctl/tap=2Ec</s=
pan><br><span>+++ b/src/tapctl/tap=2Ec</span><br><span>@@ -394,8 +394,9 @@<=
/span><br><span>     DWORD dwResult =3D RegQueryValueEx(hKey, szName, NULL,=
 &amp;dwValueType, NULL, &amp;dwSize);</span><br><span>     if (dwResult !=
=3D ERROR_SUCCESS)</span><br><span>     {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        SetLastError(dwResult); /* MSDN does not mentio=
n RegQueryValueEx() to set GetLastError()=2E</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-                                   But we do have an=
 error code=2E Set last error manually=2E */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        /* MSDN does not mention RegQueryValueEx()=
 to set GetLastError()=2E But</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+           we do have an error code=2E Set last error manually=2E=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        SetLastE=
rror(dwResult);</span><br><span>         msg(M_NONFATAL | M_ERRNO, &quot;%s=
: enumerating \&quot;%ls\&quot; registry value failed&quot;, __FUNCTION__,<=
/span><br><span>             szName);</span><br><span>         return dwRes=
ult;</span><br><span>@@ -407,7 +408,7 @@</span><br><span>         case REG_=
EXPAND_SZ:</span><br><span>         {</span><br><span>             /* Read =
value=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
  LPWSTR szValue =3D (LPWSTR)malloc(dwSize);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            LPWSTR szValue =3D malloc(dwSize);</sp=
an><br><span>             if (szValue =3D=3D NULL)</span><br><span>        =
     {</span><br><span>                 msg(M_FATAL, &quot;%s: malloc(%u) f=
ailed&quot;, __FUNCTION__, dwSize);</span><br><span>@@ -417,9 +418,7 @@</sp=
an><br><span>             dwResult =3D RegQueryValueEx(hKey, szName, NULL, =
NULL, (LPBYTE)szValue, &amp;dwSize);</span><br><span>             if (dwRes=
ult !=3D ERROR_SUCCESS)</span><br><span>             {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-                SetLastError(</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-                    dwResult); /* =
MSDN does not mention RegQueryValueEx() to set GetLastError()=2E But</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                            =
      we do have an error code=2E Set last error manually=2E */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                SetLastError(dw=
Result);</span><br><span>                 msg(M_NONFATAL | M_ERRNO, &quot;%=
s: reading \&quot;%ls\&quot; registry value failed&quot;, __FUNCTION__,</sp=
an><br><span>                     szName);</span><br><span>                =
 free(szValue);</span><br><span>@@ -429,15 +428,9 @@</span><br><span>      =
       if (dwValueType =3D=3D REG_EXPAND_SZ)</span><br><span>             {=
</span><br><span>                 /* Expand the environment strings=2E */</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                DWORD</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                dwSizeE=
xp =3D dwSize * 2, dwCountExp =3D</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-#ifdef UNICODE</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                                            dwSizeExp / sizeof(WCHAR);=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#else</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-                                     =
       dwSizeExp / sizeof(WCHAR)</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-                                            - 1; /* Note: ANSI v=
ersion requires one extra char=2E */</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                LPWSTR szValueExp =3D (LPWSTR)malloc(dwSizeExp);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                DWORD dwSizeEx=
p =3D dwSize * 2;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
              DWORD dwCountExp =3D dwSizeExp / sizeof(WCHAR);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                LPWSTR szValueExp=
 =3D malloc(dwSizeExp);</span><br><span>                 if (szValueExp =3D=
=3D NULL)</span><br><span>                 {</span><br><span>              =
       free(szValue);</span><br><span>@@ -465,14 +458,9 @@</span><br><span>=
                 {</span><br><span>                     /* Retry with a big=
ger buffer=2E */</span><br><span>                     free(szValueExp);</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-#ifdef UNICODE</span><br>=
<span>                     dwSizeExp =3D dwCountExpResult * sizeof(WCHAR);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-#else</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-                    /* Note: ANSI vers=
ion requires one extra char=2E */</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-                    dwSizeExp =3D (dwCountExpResult + 1) * size=
of(WCHAR);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</spa=
n><br><span>                     dwCountExp =3D dwCountExpResult;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-                    szValueExp =
=3D (LPWSTR)malloc(dwSizeExp);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                    szValueExp =3D malloc(dwSizeExp);</span><br>=
<span>                     if (szValueExp =3D=3D NULL)</span><br><span>    =
                 {</span><br><span>                         free(szValue);<=
/span><br><span>@@ -555,9 +543,7 @@</span><br><span>                 contin=
ue;</span><br><span>             }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            SetLastError(</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                dwResult); /* MSDN does=
 not mention RegQueryValueEx() to set GetLastError()=2E But we</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-                              do h=
ave an error code=2E Set last error manually=2E */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            SetLastError(dwResult);</span><b=
r><span>             msg(M_NONFATAL | M_ERRNO, &quot;%s: querying \&quot;Ne=
tCfgInstanceId\&quot; registry value failed&quot;,</span><br><span>        =
         __FUNCTION__);</span><br><span>             break;</span><br><span=
>@@ -973,7 +959,7 @@</span><br><span> tap_set_adapter_name(_In_ LPCGUID pgu=
idAdapter, _In_ LPCWSTR szName, _In_ BOOL bSilent)</span><br><span> {</span=
><br><span>     DWORD dwResult;</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    int msg_flag =3D bSilent ? M_WARN : M_NONFATAL;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    msglvl_t msg_flag =3D bSilent=
 ? M_WARN : M_NONFATAL;</span><br><span>     msg_flag |=3D M_ERRNO;</span><=
br><span> </span><br><span>     if (pguidAdapter =3D=3D NULL || szName =3D=
=3D NULL)</span><br><span>@@ -999,8 +985,7 @@</span><br><span>     dwResult=
 =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE, &amp;hK=
ey);</span><br><span>     if (dwResult !=3D ERROR_SUCCESS)</span><br><span>=
     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        SetLast=
Error(dwResult); /* MSDN does not mention RegOpenKeyEx() to set GetLastErro=
r()=2E But</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
                        we do have an error code=2E Set last error manually=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        SetLa=
stError(dwResult);</span><br><span>         msg(msg_flag, &quot;%s: RegOpen=
KeyEx(HKLM, \&quot;%ls\&quot;) failed&quot;, __FUNCTION__, szRegKey);</span=
><br><span>         goto cleanup_szAdapterId;</span><br><span>     }</span>=
<br><span>@@ -1167,8 +1152,7 @@</span><br><span>         dwResult =3D RegOp=
enKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &amp;hKey);</span><br><s=
pan>         if (dwResult !=3D ERROR_SUCCESS)</span><br><span>         {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-            SetLastError=
(dwResult); /* MSDN does not mention RegOpenKeyEx() to set GetLastError()=
=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                  =
                     But we do have an error code=2E Set last error manuall=
y=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
SetLastError(dwResult);</span><br><span>             msg(M_WARN | M_ERRNO, =
&quot;%s: RegOpenKeyEx(HKLM, \&quot;%ls\&quot;) failed&quot;, __FUNCTION__,=
 szRegKey);</span><br><span>             goto cleanup_szAdapterId;</span><b=
r><span>         }</span><br><span>@@ -1187,12 +1171,11 @@</span><br><span>=
         /* Append to the list=2E */</span><br><span>         size_t hwid_s=
ize =3D (wcszlen(szzDeviceHardwareIDs) + 1) * sizeof(WCHAR);</span><br><spa=
n>         size_t name_size =3D (wcslen(szName) + 1) * sizeof(WCHAR);</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        struct tap_adapter_=
node *node =3D (struct tap_adapter_node *)malloc(</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-            sizeof(struct tap_adapter_node) + h=
wid_size + name_size);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        size_t alloc_size =3D sizeof(struct tap_adapter_node) + hwid_siz=
e + name_size;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   struct tap_adapter_node *node =3D malloc(alloc_size);</span><br><span>  =
       if (node =3D=3D NULL)</span><br><span>         {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            msg(M_FATAL, &quot;%s: malloc=
(%u) failed&quot;, __FUNCTION__,</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-                sizeof(struct tap_adapter_node) + hwid_size + na=
me_size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  msg(M_FATAL, &quot;%s: malloc(%zu) failed&quot;, __FUNCTION__, alloc_size=
);</span><br><span>             dwResult =3D ERROR_OUTOFMEMORY;</span><br><=
span>             goto cleanup_szName;</span><br><span>         }</span><br=
></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2380?usp=3Demail">change 2380</a>=2E To unsubscribe, or for help writin=
g mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eor=
g/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schem=
a=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2380?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 2380 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none=
"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-de=
vel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>

</body></html>
--SUZSNj2wp7c=--


--===============2674794453807735891==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2674794453807735891==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2674794453807735891==--

