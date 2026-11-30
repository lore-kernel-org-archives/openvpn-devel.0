Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423C4606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=B9hdE0P+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IDKL8/b7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=j6wRnCaL;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=IDhUe1Tz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2WyG8MlQCaJLbuGcIywuI05RQrCr3fAocbXQX2wvEyw=; b=B9hdE0P+4MbHC/iBr1g1x0CCDa
	RagsvQhmzdCzMt8aaGDpre8qNNL6L75wM2N6vTe1JAVm2bD6PkDODnHMvuASYgpDQ5vjdAdzK174N
	NEvbJGW/eHu8mleC5PwdnEj5YhAu82jWGA5svMf48mCPz+XwtEZ8aEJHpcJkBIRkiU3g=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY9RP-000000002Yp-3wWN;
	Mon, 30 Nov 2026 22:01:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY9RO-000000002Yc-3wnC
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:01:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Pz2EFKabAWV7VydIWCRlA+RzjSqsEIV1y0kIx1x7OJU=; b=IDKL8/b77O8Bdwpv7e4KgpzZ9k
 emNeY2iIHJINhRb1AUNSG2A4VWBepbZnbnTFJ91qIPdKyT06GDWolTrT2+KR2312Ny2DQF/xuIJDT
 PBawWzLXRZFAFJQmu54Q8qSw5tjiOneHsIZj0kPtsuBUYEW6qRg1QKurFkW4VZsDYDfg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Pz2EFKabAWV7VydIWCRlA+RzjSqsEIV1y0kIx1x7OJU=; b=j6wRnCaLbJV7VorIxcercAalhK
 7ESbvXIH68fdvN8mHS4lmnwF0SpKg8wBwYFOynOddMUSmZuKNpVjcsOdE48yPGnLmpo2OPLbvfQg/
 rbdTwk8bwxdm3SVcDOM8sLOWHvVoGRaofxDnbaqtaOoujoWPz6liGiswIQulhDOxFpc0=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY9RK-0000000045S-2Yu8 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:01:42 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso9805056f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 14:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796076092; x=1796680892; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Pz2EFKabAWV7VydIWCRlA+RzjSqsEIV1y0kIx1x7OJU=;
 b=IDhUe1TzmxXBQs9Rb0BQ45M43AVE7unvrLXaAJidXkLU3EoKFN+kezsrNlRALvcA2C
 ksVtYxTqTM9N0mdORG/GSwC1GLFQW7KnbnsCR2kjQN59a3zdBp3e0q8lbTu0yccNHCHo
 37B8XeEZ1nIrkvpeHUR2bxmC2NZo4ONpA+Oon6WiwP8nJ6ALhPSoR2vufhLgOZvQxHzk
 m8skFuknzSes7giVEaSeHO3nbSisDcG9MvvSYbhIT15lzQSvGcHHNnPrhR5zh89/FdKZ
 GgMItrF9MIsnuW40txFBDT2Ba+GRpRO0YE/o5EyMq8pCJDKBkBkDm42xoYxzELFTEBnd
 qmlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796076092; x=1796680892;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Pz2EFKabAWV7VydIWCRlA+RzjSqsEIV1y0kIx1x7OJU=;
 b=SVjNLb7Idht84oqVahFc05M+QLQoDqpDwMgYwmTBwuDRWJtzFs119HOzjEdkJn7Vjv
 ++IGujj29aphU3pgkgWl7HmBWKH8cRrZjGO4oNTFUz83BVKlxZKVufUNlQr43MTr7tJC
 xAPDgbu9WJuCT1pwYh1igXcozrNdFnU9R54uh1B/RMwj8+C+d6CaGY71DN1qOZcTGDR9
 WtKckHTAQXsYtLIJXwOb6BCQESItB5O7+rlLTPzSvRPHb6QNcqyYIckje++yzzqt53d8
 MKkyFAUTEGMOim7ePDa3Wre3ZAnZP9UgWtf3JxOT24pt/uGXobbMpmHhz+9ZfSzWx0cW
 74RQ==
X-Gm-Message-State: APuU4Z/HvjvnHPSvTIaNAWwcq1XYX+I2t/9FjlSLz4aTwqC5x0r5NUtn
 0qb/IE4F5bocL/ZLsNOeiiFxInKoi5slXi/vVKdkhMxnZTnFYwF6XfO3II2V1TnE9OvwYHvyI//
 LEKG4erIGLWLAKNQviNHi2QtrpzC6ScSPpQR2W7WtoUdrzGw6qOK3WOUINCGdn3skimGC5b84/W
 KMNRDXPQ==
X-Gm-Gg: AZFdTZeYNDtc48+NrABvGuT8GwkZq8oprU8J9uICz3uSSnIJfcI0Unpctckc/wgrveh
 iaFCEXtSSkAp4efno3SDm80G0Bf6NLyY32Sj/KO2U+V7Dswa9/WRkOqIas0NyanQNI3c454qQwF
 VwF94OaM0oglkIlDULC4UuF7zvtqo71Caox/TpD8zl3VwlgB/qVQcHczRFACzw6NtsPBpUUEXnv
 5GOrEyM/g6AL5jGS4C5WI92S/95ixHwKHDQ9dldBlXntPjC99suciaB7MxKpkxGXEIHC9qt37mc
 4Du/fgkWQWMJoUpvnlIYq58VnMBJAzHt6pZkHt9FYP2IVw9gBR8rUtlC71teRVDIM7lg7HF9QNM
 I0cVKL1A4mxBg9ZzcQR0pGT6/s1TMzmhPAS6OLJUytnWXywmfTGZnrx0Afv56HZUPyzuS7kpKzS
 xz0VREB3wY+JNDHVv19u7lkaS3dWKppPxIDhu2lhTemUiHFXr39kl0CLZxjBAPLwR87JrF2tosp
 FDtmLS/qpNPApyCb7/ncai9YZ9+lY4xogsoSHURZ4k1j50DhLeCUkT+aguSlaGEgUj4MQZhxu6r
 CEH9her74QhcMhaffp8GAcCAEpgS6eiE6acNvvlN/aNif/n3ZFAQ3Llddyu7stjtmGGEvwlFilu
 7rEiS778U9BvQCk9rd2lIeaufqMne39PNDhoXjvbwVy5i2gnSO5AouXJCgdjHqrDAmBs1JXPJwN
 HGDiatsm0jCOp9Sk0=
X-Received: by 2002:a05:6000:4617:b0:48e:2bdc:5e5e with SMTP id
 ffacd0b85a97d-4abb30b83aamr67494582f8f.29.1796076091601; 
 Mon, 30 Nov 2026 14:01:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a68048esm70298786f8f.29.2026.11.30.14.01.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 14:01:31 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 22:01:30 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f
X-Gerrit-Change-Number: 2380
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2380?usp=email>
X-Gerrit-Commit: 7c82173ecba2d3d71c285c55aaa23af7dda822ae
In-Reply-To: <gerrit.1796058651000.Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f@gerrit.openvpn.net>
References: <gerrit.1796058651000.Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLklhMjNjZGZjMjczNmMyZWYxYmVmMDQ0YjZjMWFkMzFlNTY2MDljYThmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5ac401a6275b296c15972921529ebc5807acb660-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY9RK-0000000045S-2Yu8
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2400527198298925290=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2400527198298925290==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="B3WrYeSIZ7k="; charset=UTF-8

--B3WrYeSIZ7k=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
380?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: tapctl: Various code=
 cleanups
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

t=
apctl: Various code cleanups

- Switch to msglvl_t for x_msg() argument to =
make
  code more in sync with main openvpn source=2E
  Fixes one sign conve=
rsion warning=2E
- Remove exessive comments about error handling for Reg*
-=
 Remove remaining #ifndef UNICODE handling=2E UNICODE is
  always enforced =
(see basic=2Eh)=2E
- Remove unnecessary casts for malloc return value=2E

C=
hange-Id: Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f
Signed-off-by: Frank Li=
chtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mail=
box=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2380
Mess=
age-Id: <20261130174451=2E31979-1-gert@greenie=2Emuc=2Ede>
URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42234=2Eht=
ml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/tapctl/e=
rror=2Eh
M src/tapctl/tap=2Ec
2 files changed, 23 insertions(+), 38 deletio=
ns(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/=
80/2380/2

diff --git a/src/tapctl/error=2Eh b/src/tapctl/error=2Eh
index 4=
424f56=2E=2Ef1848b6 100644
--- a/src/tapctl/error=2Eh
+++ b/src/tapctl/erro=
r=2Eh
@@ -25,11 +25,13 @@
 #include <stdbool=2Eh>
 #include <stdlib=2Eh>
 
=
+typedef unsigned int msglvl_t;
+
 /*
  * These globals should not be acces=
sed directly,
  * but rather through macros or inline functions defined bel=
ow=2E
  */
-extern unsigned int x_debug_level;
+extern msglvl_t x_debug_lev=
el;
 extern int x_msg_line_num;
 
 /* msg() flags */
@@ -58,7 +60,7 @@
 
 
=
 /** Check muting filter */
-bool dont_mute(unsigned int flags);
+bool dont=
_mute(msglvl_t flags);
 
 /* Macro to ensure (and teach static analysis too=
ls) we exit on fatal errors */
 #ifdef _MSC_VER
@@ -84,9 +86,9 @@
         =
EXIT_FATAL(flags);               \
     } while (false)
 
-void x_msg(const=
 unsigned int flags, const char *format, =2E=2E=2E); /* should be called vi=
a msg above */
+void x_msg(const msglvl_t flags, const char *format, =2E=2E=
=2E); /* should be called via msg above */
 
-void x_msg_va(const unsigned =
int flags, const char *format, va_list arglist);
+void x_msg_va(const msglv=
l_t flags, const char *format, va_list arglist);
 
 /* Inline functions */
=
 
@@ -98,7 +100,7 @@
 
 /** Return true if flags represent */
 static inlin=
e bool
-msg_test(unsigned int flags)
+msg_test(msglvl_t flags)
 {
     retu=
rn check_debug_level(flags);
 }
diff --git a/src/tapctl/tap=2Ec b/src/tapct=
l/tap=2Ec
index a3d83e9=2E=2E76ec569 100644
--- a/src/tapctl/tap=2Ec
+++ b/=
src/tapctl/tap=2Ec
@@ -394,8 +394,9 @@
     DWORD dwResult =3D RegQueryValu=
eEx(hKey, szName, NULL, &dwValueType, NULL, &dwSize);
     if (dwResult !=
=3D ERROR_SUCCESS)
     {
-        SetLastError(dwResult); /* MSDN does not=
 mention RegQueryValueEx() to set GetLastError()=2E
-                      =
             But we do have an error code=2E Set last error manually=2E */
=
+        /* MSDN does not mention RegQueryValueEx() to set GetLastError()=
=2E But
+           we do have an error code=2E Set last error manually=2E =
*/
+        SetLastError(dwResult);
         msg(M_NONFATAL | M_ERRNO, "%s:=
 enumerating \"%ls\" registry value failed", __FUNCTION__,
             szN=
ame);
         return dwResult;
@@ -407,7 +408,7 @@
         case REG_EXPAN=
D_SZ:
         {
             /* Read value=2E */
-            LPWSTR szVal=
ue =3D (LPWSTR)malloc(dwSize);
+            LPWSTR szValue =3D malloc(dwSiz=
e);
             if (szValue =3D=3D NULL)
             {
                 m=
sg(M_FATAL, "%s: malloc(%u) failed", __FUNCTION__, dwSize);
@@ -417,9 +418,=
7 @@
             dwResult =3D RegQueryValueEx(hKey, szName, NULL, NULL, (L=
PBYTE)szValue, &dwSize);
             if (dwResult !=3D ERROR_SUCCESS)
    =
         {
-                SetLastError(
-                    dwResult); /=
* MSDN does not mention RegQueryValueEx() to set GetLastError()=2E But
-   =
                               we do have an error code=2E Set last error m=
anually=2E */
+                SetLastError(dwResult);
                 msg=
(M_NONFATAL | M_ERRNO, "%s: reading \"%ls\" registry value failed", __FUNCT=
ION__,
                     szName);
                 free(szValue);
@@ -42=
9,15 +428,9 @@
             if (dwValueType =3D=3D REG_EXPAND_SZ)
         =
    {
                 /* Expand the environment strings=2E */
-           =
     DWORD
-                dwSizeExp =3D dwSize * 2, dwCountExp =3D
-#ifde=
f UNICODE
-                                            dwSizeExp / sizeof(W=
CHAR);
-#else
-                                            dwSizeExp / size=
of(WCHAR)
-                                            - 1; /* Note: ANSI v=
ersion requires one extra char=2E */
-#endif
-                LPWSTR szValu=
eExp =3D (LPWSTR)malloc(dwSizeExp);
+                DWORD dwSizeExp =3D dw=
Size * 2;
+                DWORD dwCountExp =3D dwSizeExp / sizeof(WCHAR);
=
+                LPWSTR szValueExp =3D malloc(dwSizeExp);
                 =
if (szValueExp =3D=3D NULL)
                 {
                     free(sz=
Value);
@@ -465,14 +458,9 @@
                 {
                     /* Ret=
ry with a bigger buffer=2E */
                     free(szValueExp);
-#ifde=
f UNICODE
                     dwSizeExp =3D dwCountExpResult * sizeof(WCHA=
R);
-#else
-                    /* Note: ANSI version requires one extra ch=
ar=2E */
-                    dwSizeExp =3D (dwCountExpResult + 1) * sizeof=
(WCHAR);
-#endif
                     dwCountExp =3D dwCountExpResult;
-   =
                 szValueExp =3D (LPWSTR)malloc(dwSizeExp);
+               =
     szValueExp =3D malloc(dwSizeExp);
                     if (szValueExp =
=3D=3D NULL)
                     {
                         free(szValue);=

@@ -555,9 +543,7 @@
                 continue;
             }
 
-         =
   SetLastError(
-                dwResult); /* MSDN does not mention RegQu=
eryValueEx() to set GetLastError()=2E But we
-                             =
 do have an error code=2E Set last error manually=2E */
+            SetLas=
tError(dwResult);
             msg(M_NONFATAL | M_ERRNO, "%s: querying \"Ne=
tCfgInstanceId\" registry value failed",
                 __FUNCTION__);
  =
           break;
@@ -973,7 +959,7 @@
 tap_set_adapter_name(_In_ LPCGUID pg=
uidAdapter, _In_ LPCWSTR szName, _In_ BOOL bSilent)
 {
     DWORD dwResult;=

-    int msg_flag =3D bSilent ? M_WARN : M_NONFATAL;
+    msglvl_t msg_fla=
g =3D bSilent ? M_WARN : M_NONFATAL;
     msg_flag |=3D M_ERRNO;
 
     if =
(pguidAdapter =3D=3D NULL || szName =3D=3D NULL)
@@ -999,8 +985,7 @@
     d=
wResult =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE, =
&hKey);
     if (dwResult !=3D ERROR_SUCCESS)
     {
-        SetLastError(=
dwResult); /* MSDN does not mention RegOpenKeyEx() to set GetLastError()=2E=
 But
-                                   we do have an error code=2E Set la=
st error manually=2E */
+        SetLastError(dwResult);
         msg(msg_f=
lag, "%s: RegOpenKeyEx(HKLM, \"%ls\") failed", __FUNCTION__, szRegKey);
   =
      goto cleanup_szAdapterId;
     }
@@ -1167,8 +1152,7 @@
         dwRes=
ult =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &hKey);
   =
      if (dwResult !=3D ERROR_SUCCESS)
         {
-            SetLastError=
(dwResult); /* MSDN does not mention RegOpenKeyEx() to set GetLastError()=
=2E
-                                       But we do have an error code=2E=
 Set last error manually=2E */
+            SetLastError(dwResult);
       =
      msg(M_WARN | M_ERRNO, "%s: RegOpenKeyEx(HKLM, \"%ls\") failed", __FUN=
CTION__, szRegKey);
             goto cleanup_szAdapterId;
         }
@@ -1=
187,12 +1171,11 @@
         /* Append to the list=2E */
         size_t hwi=
d_size =3D (wcszlen(szzDeviceHardwareIDs) + 1) * sizeof(WCHAR);
         si=
ze_t name_size =3D (wcslen(szName) + 1) * sizeof(WCHAR);
-        struct ta=
p_adapter_node *node =3D (struct tap_adapter_node *)malloc(
-            si=
zeof(struct tap_adapter_node) + hwid_size + name_size);
+        size_t all=
oc_size =3D sizeof(struct tap_adapter_node) + hwid_size + name_size;
+     =
   struct tap_adapter_node *node =3D malloc(alloc_size);
         if (node =
=3D=3D NULL)
         {
-            msg(M_FATAL, "%s: malloc(%u) failed", =
__FUNCTION__,
-                sizeof(struct tap_adapter_node) + hwid_size =
+ name_size);
+            msg(M_FATAL, "%s: malloc(%zu) failed", __FUNCTIO=
N__, alloc_size);
             dwResult =3D ERROR_OUTOFMEMORY;
            =
 goto cleanup_szName;
         }

-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2380?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
=
Gerrit-Change-Id: Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f
Gerrit-Change-N=
umber: 2380
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@licht=
enheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--B3WrYeSIZ7k=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2380?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">tapctl: Various code cleanups<br><br>- Switch to msglvl_t for x_msg() a=
rgument to make<br>  code more in sync with main openvpn source=2E<br>  Fix=
es one sign conversion warning=2E<br>- Remove exessive comments about error=
 handling for Reg*<br>- Remove remaining #ifndef UNICODE handling=2E UNICOD=
E is<br>  always enforced (see basic=2Eh)=2E<br>- Remove unnecessary casts =
for malloc return value=2E<br><br>Change-Id: Ia23cdfc2736c2ef1bef044b6c1ad3=
1e56609ca8f<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom=
&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit U=
RL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2380<br>Message-Id: &lt;2026=
1130174451=2E31979-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email=
-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42234=2Ehtml<br>S=
igned-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/=
tapctl/error=2Eh<br>M src/tapctl/tap=2Ec<br>2 files changed, 23 insertions(=
+), 38 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family=
: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopen=
vpn=2Enet:29418/openvpn refs/changes/80/2380/2</pre><pre style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/tap=
ctl/error=2Eh b/src/tapctl/error=2Eh</span><br><span>index 4424f56=2E=2Ef18=
48b6 100644</span><br><span>--- a/src/tapctl/error=2Eh</span><br><span>+++ =
b/src/tapctl/error=2Eh</span><br><span>@@ -25,11 +25,13 @@</span><br><span>=
 #include &lt;stdbool=2Eh&gt;</span><br><span> #include &lt;stdlib=2Eh&gt;<=
/span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+ty=
pedef unsigned int msglvl_t;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span> /*</span><br><span>  * These globals should not =
be accessed directly,</span><br><span>  * but rather through macros or inli=
ne functions defined below=2E</span><br><span>  */</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-extern unsigned int x_debug_level;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+extern msglvl_t x_debug_level;<=
/span><br><span> extern int x_msg_line_num;</span><br><span> </span><br><sp=
an> /* msg() flags */</span><br><span>@@ -58,7 +60,7 @@</span><br><span> </=
span><br><span> </span><br><span> /** Check muting filter */</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-bool dont_mute(unsigned int flags);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool dont_mute(msglv=
l_t flags);</span><br><span> </span><br><span> /* Macro to ensure (and teac=
h static analysis tools) we exit on fatal errors */</span><br><span> #ifdef=
 _MSC_VER</span><br><span>@@ -84,9 +86,9 @@</span><br><span>         EXIT_F=
ATAL(flags);               \</span><br><span>     } while (false)</span><br=
><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-void x_msg(co=
nst unsigned int flags, const char *format, =2E=2E=2E); /* should be called=
 via msg above */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+vo=
id x_msg(const msglvl_t flags, const char *format, =2E=2E=2E); /* should be=
 called via msg above */</span><br><span> </span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-void x_msg_va(const unsigned int flags, const char *fo=
rmat, va_list arglist);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+void x_msg_va(const msglvl_t flags, const char *format, va_list arglist=
);</span><br><span> </span><br><span> /* Inline functions */</span><br><spa=
n> </span><br><span>@@ -98,7 +100,7 @@</span><br><span> </span><br><span> /=
** Return true if flags represent */</span><br><span> static inline bool</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-msg_test(unsigned int fl=
ags)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+msg_test(msglvl=
_t flags)</span><br><span> {</span><br><span>     return check_debug_level(=
flags);</span><br><span> }</span><br><span>diff --git a/src/tapctl/tap=2Ec =
b/src/tapctl/tap=2Ec</span><br><span>index a3d83e9=2E=2E76ec569 100644</spa=
n><br><span>--- a/src/tapctl/tap=2Ec</span><br><span>+++ b/src/tapctl/tap=
=2Ec</span><br><span>@@ -394,8 +394,9 @@</span><br><span>     DWORD dwResul=
t =3D RegQueryValueEx(hKey, szName, NULL, &amp;dwValueType, NULL, &amp;dwSi=
ze);</span><br><span>     if (dwResult !=3D ERROR_SUCCESS)</span><br><span>=
     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        SetLast=
Error(dwResult); /* MSDN does not mention RegQueryValueEx() to set GetLastE=
rror()=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
                       But we do have an error code=2E Set last error manua=
lly=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /*=
 MSDN does not mention RegQueryValueEx() to set GetLastError()=2E But</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+           we do have an =
error code=2E Set last error manually=2E */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        SetLastError(dwResult);</span><br><span>   =
      msg(M_NONFATAL | M_ERRNO, &quot;%s: enumerating \&quot;%ls\&quot; reg=
istry value failed&quot;, __FUNCTION__,</span><br><span>             szName=
);</span><br><span>         return dwResult;</span><br><span>@@ -407,7 +408=
,7 @@</span><br><span>         case REG_EXPAND_SZ:</span><br><span>        =
 {</span><br><span>             /* Read value=2E */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            LPWSTR szValue =3D (LPWSTR)mall=
oc(dwSize);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    LPWSTR szValue =3D malloc(dwSize);</span><br><span>             if (szV=
alue =3D=3D NULL)</span><br><span>             {</span><br><span>          =
       msg(M_FATAL, &quot;%s: malloc(%u) failed&quot;, __FUNCTION__, dwSize=
);</span><br><span>@@ -417,9 +418,7 @@</span><br><span>             dwResul=
t =3D RegQueryValueEx(hKey, szName, NULL, NULL, (LPBYTE)szValue, &amp;dwSiz=
e);</span><br><span>             if (dwResult !=3D ERROR_SUCCESS)</span><br=
><span>             {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                SetLastError(</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                    dwResult); /* MSDN does not mention RegQueryVal=
ueEx() to set GetLastError()=2E But</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-                                  we do have an error code=2E=
 Set last error manually=2E */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                SetLastError(dwResult);</span><br><span>        =
         msg(M_NONFATAL | M_ERRNO, &quot;%s: reading \&quot;%ls\&quot; regi=
stry value failed&quot;, __FUNCTION__,</span><br><span>                    =
 szName);</span><br><span>                 free(szValue);</span><br><span>@=
@ -429,15 +428,9 @@</span><br><span>             if (dwValueType =3D=3D REG=
_EXPAND_SZ)</span><br><span>             {</span><br><span>                =
 /* Expand the environment strings=2E */</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                DWORD</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                dwSizeExp =3D dwSize * 2, dwCountExp =3D=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#ifdef UNICODE</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                            =
                dwSizeExp / sizeof(WCHAR);</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-#else</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                                            dwSizeExp / sizeof(WCHAR)<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-                      =
                      - 1; /* Note: ANSI version requires one extra char=2E=
 */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-                LPWSTR szValueExp=
 =3D (LPWSTR)malloc(dwSizeExp);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                DWORD dwSizeExp =3D dwSize * 2;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                DWORD dwCountExp =
=3D dwSizeExp / sizeof(WCHAR);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                LPWSTR szValueExp =3D malloc(dwSizeExp);</span><=
br><span>                 if (szValueExp =3D=3D NULL)</span><br><span>     =
            {</span><br><span>                     free(szValue);</span><br=
><span>@@ -465,14 +458,9 @@</span><br><span>                 {</span><br><s=
pan>                     /* Retry with a bigger buffer=2E */</span><br><spa=
n>                     free(szValueExp);</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-#ifdef UNICODE</span><br><span>                     dwSi=
zeExp =3D dwCountExpResult * sizeof(WCHAR);</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-#else</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                    /* Note: ANSI version requires one extra char=2E =
*/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                   =
 dwSizeExp =3D (dwCountExpResult + 1) * sizeof(WCHAR);</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span>                   =
  dwCountExp =3D dwCountExpResult;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-                    szValueExp =3D (LPWSTR)malloc(dwSizeExp);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    =
szValueExp =3D malloc(dwSizeExp);</span><br><span>                     if (=
szValueExp =3D=3D NULL)</span><br><span>                     {</span><br><s=
pan>                         free(szValue);</span><br><span>@@ -555,9 +543,=
7 @@</span><br><span>                 continue;</span><br><span>           =
  }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
            SetLastError(</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-                dwResult); /* MSDN does not mention RegQueryValueEx() t=
o set GetLastError()=2E But we</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-                              do have an error code=2E Set last er=
ror manually=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           SetLastError(dwResult);</span><br><span>             msg(M_NONFA=
TAL | M_ERRNO, &quot;%s: querying \&quot;NetCfgInstanceId\&quot; registry v=
alue failed&quot;,</span><br><span>                 __FUNCTION__);</span><b=
r><span>             break;</span><br><span>@@ -973,7 +959,7 @@</span><br><=
span> tap_set_adapter_name(_In_ LPCGUID pguidAdapter, _In_ LPCWSTR szName, =
_In_ BOOL bSilent)</span><br><span> {</span><br><span>     DWORD dwResult;<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int msg_flag =3D b=
Silent ? M_WARN : M_NONFATAL;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    msglvl_t msg_flag =3D bSilent ? M_WARN : M_NONFATAL;</span><b=
r><span>     msg_flag |=3D M_ERRNO;</span><br><span> </span><br><span>     =
if (pguidAdapter =3D=3D NULL || szName =3D=3D NULL)</span><br><span>@@ -999=
,8 +985,7 @@</span><br><span>     dwResult =3D RegOpenKeyEx(HKEY_LOCAL_MACH=
INE, szRegKey, 0, KEY_QUERY_VALUE, &amp;hKey);</span><br><span>     if (dwR=
esult !=3D ERROR_SUCCESS)</span><br><span>     {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        SetLastError(dwResult); /* MSDN does not=
 mention RegOpenKeyEx() to set GetLastError()=2E But</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                                   we do ha=
ve an error code=2E Set last error manually=2E */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        SetLastError(dwResult);</span><br><sp=
an>         msg(msg_flag, &quot;%s: RegOpenKeyEx(HKLM, \&quot;%ls\&quot;) f=
ailed&quot;, __FUNCTION__, szRegKey);</span><br><span>         goto cleanup=
_szAdapterId;</span><br><span>     }</span><br><span>@@ -1167,8 +1152,7 @@<=
/span><br><span>         dwResult =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRe=
gKey, 0, KEY_READ, &amp;hKey);</span><br><span>         if (dwResult !=3D E=
RROR_SUCCESS)</span><br><span>         {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-            SetLastError(dwResult); /* MSDN does not men=
tion RegOpenKeyEx() to set GetLastError()=2E</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-                                       But we do hav=
e an error code=2E Set last error manually=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            SetLastError(dwResult);</span><br>=
<span>             msg(M_WARN | M_ERRNO, &quot;%s: RegOpenKeyEx(HKLM, \&quo=
t;%ls\&quot;) failed&quot;, __FUNCTION__, szRegKey);</span><br><span>      =
       goto cleanup_szAdapterId;</span><br><span>         }</span><br><span=
>@@ -1187,12 +1171,11 @@</span><br><span>         /* Append to the list=2E =
*/</span><br><span>         size_t hwid_size =3D (wcszlen(szzDeviceHardware=
IDs) + 1) * sizeof(WCHAR);</span><br><span>         size_t name_size =3D (w=
cslen(szName) + 1) * sizeof(WCHAR);</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        struct tap_adapter_node *node =3D (struct tap_adapter=
_node *)malloc(</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
      sizeof(struct tap_adapter_node) + hwid_size + name_size);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        size_t alloc_size =3D s=
izeof(struct tap_adapter_node) + hwid_size + name_size;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        struct tap_adapter_node *node =
=3D malloc(alloc_size);</span><br><span>         if (node =3D=3D NULL)</spa=
n><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-            msg(M_FATAL, &quot;%s: malloc(%u) failed&quot;, __FUNCTION__,<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-                sizeof=
(struct tap_adapter_node) + hwid_size + name_size);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            msg(M_FATAL, &quot;%s: malloc=
(%zu) failed&quot;, __FUNCTION__, alloc_size);</span><br><span>            =
 dwResult =3D ERROR_OUTOFMEMORY;</span><br><span>             goto cleanup_=
szName;</span><br><span>         }</span><br></pre><p>To view, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2380?usp=3Demail">change 23=
80</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2380?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2380 </div>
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
--B3WrYeSIZ7k=--


--===============2400527198298925290==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2400527198298925290==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2400527198298925290==--

