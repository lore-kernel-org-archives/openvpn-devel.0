Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1854D606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gEXyE7UI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ObwaNDsB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BWxuOECt;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dWSBa1KR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gg1ghpj6GOBxBPB3fWDOLrM4j67kSJr4WIQfDjvlW5k=; b=gEXyE7UIkrgKW6rrrCiUgZlYbG
	t+Jkzje9qYP3vV3HAS+wJ1fA7VmSdeW2XeduoaqDV4bNouJJ9aEIg/EgMHQb6PWEH2qOqvalFOl+/
	bOXBtJOo7Zvne8gCGSAAz+ycLAUSuHPLq+jBnmREwl2fDzDathvxjPhquV5bRJv9BJ3U=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY9RO-000000001UL-2XrP;
	Mon, 30 Nov 2026 22:01:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY9RN-000000001UF-1vC9
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:01:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uiSw+PdkLsKbjRKZcCO9p6BbHzPJeyjGzhf4QLRBSDI=; b=ObwaNDsBWIl1L+CU6n9gdwQ7lY
 QJHusg/tqP2YPFXq7UoPK39jBKSXFLmjwjCrZfMR8R54iaFuaFr+gcosp3lBzyO6PiX5v/lt65C8v
 jb9Uq5y0RmOWqYUzezPy/rp2dfZxlTFgNVb6NPBP2l+UDY0/qckSaFdL4Mx8GHn2mEKk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uiSw+PdkLsKbjRKZcCO9p6BbHzPJeyjGzhf4QLRBSDI=; b=BWxuOECtSyd5HPPgvdY/2W8WP4
 xKLgv9LRtTQGqrLpnCCdDAlHnNJ7mvq22Zsm/sPqUKDkMfMTPUeRDdOeGMT6OKHUYoRJQzvfGOiPO
 BUypF9dvl/eIabJb8ihqJ8tcp0kdNhyOyQRTWuyg47M5vbU0Te46yDPF/9cYD0iOhYNs=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY9RL-0000000016P-0CfP for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:01:41 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso9805061f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 14:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796076092; x=1796680892; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uiSw+PdkLsKbjRKZcCO9p6BbHzPJeyjGzhf4QLRBSDI=;
 b=dWSBa1KRDe2l6MwO0AvQPiiZSEKwkH+xyJwiw0Zu0OhIAC7C5frnQBPY3GzQaSiczK
 larg4d/XgwBtF0xBFApOwFeMAn8msbXBVja2Z1xYdGaTEKO9Iy/OUhPExQdRFly22Sqj
 VSkm+QZWGh1oktZ9skCx6peJgcgiAK7Y41TINNn+Xumlk5Exs4Donx/D/SIJzdeP7n2T
 RyQDi2dWgAsdhOYb0VjOpdGtKiMPl9Q5D0m7czYYde3zBQXsgZHlQ6JdTG73QZjSKrF2
 LfI4bMTAjkXyx8YZaOoFc6iVek0VIlbpQqKVCbHgAHmNJpSRT3T1Zlk9iTQouwEbwgvD
 Ubvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796076092; x=1796680892;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=uiSw+PdkLsKbjRKZcCO9p6BbHzPJeyjGzhf4QLRBSDI=;
 b=qfYwBGwINAILoxaLptINWOzJtXUpd97A0esTsckH9iRONqxQaFGteXrQ8rd+01lT/E
 4eDs1Qd/VymIfopmV9969KBT8LP/vVATSTYQGjx1Uv/jHEPQWRapi9Tr01wQgbd+quKy
 DsmlHjNfb5MWRuMOaKinDI+1OzWBneoheZ2jqeBhVQ86FYc07ojHo1eYjHsx5jgL6nr+
 FllkEux2H2svAr/ioVMtkZelOxXe7bCjnfSVNfn3iaTJV5h9NiKE+Zkcj/XnLQaYcvmi
 a+UUTaUvrnQqevWONauh/nePoc/7B7eyrg6eNFVsnRHL9sYNQP+2U9MLRHTKMiJxEtF7
 aXDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHck4S/OUu5L/9OpzU9TsRebF8ob3YE+ygPL6lzUbVBw1Ex1eCryLmy+2k5BFe0ac95ZLFRspfpMWqRiZm3@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9lZH5c8k7Fqu0yvsOpAd4myKVVn7YyJjhGTbhEtX0E3Zv8iGx+
 mjcTDjGY5plz8JOFOnKv0Bks+X4JXpKq4MKqzaet1sK19I2dZDnFWK2R8RNn5bW2wb9ClVbmrlV
 /xuaMS+wwsfdIhmMOex4nl6eerFjbaquQ9qRicEPekEeuFXt+YRnBQ1pZSdDcF+65C4JR
X-Gm-Gg: AZFdTZfLgiavE6m3JKuYADdheShclrx9c7b9/914WjFnOxA9NbL4Tu/sLhxxYwerIVH
 zuZf6mj3hNneisbwsfZCTHluyogwEzpt+QBHn2KAfOjlpyCDdGQbisAEWFIRW9TO5KLI6HYnIzZ
 CEGnoEx/5114CPJK2QRJgpiqs4P0csvd/gjGCfCj0e37fA+5fafz8DiR1deSdoBFMQNpnKkmjf1
 u7GYBZmF8U/o4cvhhX9UdiV1PXDzz+0C4zYVMLKwhowNYlf6HPXXEXbsQ2UpibpCvSAvcGWPBY8
 +vRXSyGtTkeUWzpsiaGdm1wpdFBNUJ376vsvL8TbTb26lNglfmOsbEboN866Xu0BGAUpI7/C/f4
 NZ0QspA5KVAxHno0sTNNoD9+jszitxdzQApSaEKR8zQOWxeyTZldFeTxPJwLxoNDUbp2Rg7W6ss
 wLYk7DbycbFc6qnS5xbITeByhLYXwzbgk+Ufgqe4vZn2vuUyMvobZxp8fxJ38MnBSXnETFf8i3g
 6wQ0pkh322fAaOVT/gMuM+jgeoTD1NBKYV8nRQyz95PVQdxgtGxVNWebHui+ZfhlZzXShOsDg7t
 ppWm3EAY6A5V2i+9sC4qzjqwZe7hcrYBTajXyO55HBlqN7cGRKoqqhjO3NSX+JsImAaMKNvmxPP
 zUI1toHNHeFApGzLzXuSISQi9qwgOck2az6YPeZZxZ+SVmGs4mlw9HFH8zGPEPCcMICH4vhd0IJ
 4SNfhvZkg83/dLXtE=
X-Received: by 2002:a5d:5888:0:b0:48e:4300:c70e with SMTP id
 ffacd0b85a97d-4abb46bc414mr65416329f8f.46.1796076092390; 
 Mon, 30 Nov 2026 14:01:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110c50sm65958203f8f.37.2026.11.30.14.01.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 14:01:32 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 22:01:31 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f
X-Gerrit-Change-Number: 2380
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2380?usp=email>
X-Gerrit-Commit: 7c82173ecba2d3d71c285c55aaa23af7dda822ae
In-Reply-To: <gerrit.1796058651000.Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f@gerrit.openvpn.net>
References: <gerrit.1796058651000.Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLklhMjNjZGZjMjczNmMyZWYxYmVmMDQ0YjZjMWFkMzFlNTY2MDljYThmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5ac401a6275b296c15972921529ebc5807acb660-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY9RL-0000000016P-0CfP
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2087615978006856010=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2087615978006856010==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="iG1cY289e28="; charset=UTF-8

--iG1cY289e28=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2380?usp=3Demail )

Change subject: tapctl: Various code cleanu=
ps
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

tapctl: Va=
rious code cleanups

- Switch to msglvl_t for x_msg() argument to make
  co=
de more in sync with main openvpn source=2E
  Fixes one sign conversion war=
ning=2E
- Remove exessive comments about error handling for Reg*
- Remove r=
emaining #ifndef UNICODE handling=2E UNICODE is
  always enforced (see basi=
c=2Eh)=2E
- Remove unnecessary casts for malloc return value=2E

Change-Id:=
 Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f
Signed-off-by: Frank Lichtenheld=
 <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg=
>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2380
Message-Id: <=
20261130174451=2E31979-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-a=
rchive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42234=2Ehtml
Signed=
-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/tapctl/error=2Eh
=
M src/tapctl/tap=2Ec
2 files changed, 23 insertions(+), 38 deletions(-)



=

diff --git a/src/tapctl/error=2Eh b/src/tapctl/error=2Eh
index 4424f56=2E=
=2Ef1848b6 100644
--- a/src/tapctl/error=2Eh
+++ b/src/tapctl/error=2Eh
@@ =
-25,11 +25,13 @@
 #include <stdbool=2Eh>
 #include <stdlib=2Eh>
 
+typedef =
unsigned int msglvl_t;
+
 /*
  * These globals should not be accessed direc=
tly,
  * but rather through macros or inline functions defined below=2E
  *=
/
-extern unsigned int x_debug_level;
+extern msglvl_t x_debug_level;
 exte=
rn int x_msg_line_num;
 
 /* msg() flags */
@@ -58,7 +60,7 @@
 
 
 /** Chec=
k muting filter */
-bool dont_mute(unsigned int flags);
+bool dont_mute(msg=
lvl_t flags);
 
 /* Macro to ensure (and teach static analysis tools) we ex=
it on fatal errors */
 #ifdef _MSC_VER
@@ -84,9 +86,9 @@
         EXIT_FATA=
L(flags);               \
     } while (false)
 
-void x_msg(const unsigned=
 int flags, const char *format, =2E=2E=2E); /* should be called via msg abo=
ve */
+void x_msg(const msglvl_t flags, const char *format, =2E=2E=2E); /* =
should be called via msg above */
 
-void x_msg_va(const unsigned int flags=
, const char *format, va_list arglist);
+void x_msg_va(const msglvl_t flags=
, const char *format, va_list arglist);
 
 /* Inline functions */
 
@@ -98,=
7 +100,7 @@
 
 /** Return true if flags represent */
 static inline bool
-m=
sg_test(unsigned int flags)
+msg_test(msglvl_t flags)
 {
     return check_=
debug_level(flags);
 }
diff --git a/src/tapctl/tap=2Ec b/src/tapctl/tap=2Ec=

index a3d83e9=2E=2E76ec569 100644
--- a/src/tapctl/tap=2Ec
+++ b/src/tapct=
l/tap=2Ec
@@ -394,8 +394,9 @@
     DWORD dwResult =3D RegQueryValueEx(hKey,=
 szName, NULL, &dwValueType, NULL, &dwSize);
     if (dwResult !=3D ERROR_S=
UCCESS)
     {
-        SetLastError(dwResult); /* MSDN does not mention Re=
gQueryValueEx() to set GetLastError()=2E
-                                 =
  But we do have an error code=2E Set last error manually=2E */
+        /*=
 MSDN does not mention RegQueryValueEx() to set GetLastError()=2E But
+    =
       we do have an error code=2E Set last error manually=2E */
+        S=
etLastError(dwResult);
         msg(M_NONFATAL | M_ERRNO, "%s: enumerating =
\"%ls\" registry value failed", __FUNCTION__,
             szName);
       =
  return dwResult;
@@ -407,7 +408,7 @@
         case REG_EXPAND_SZ:
       =
  {
             /* Read value=2E */
-            LPWSTR szValue =3D (LPWST=
R)malloc(dwSize);
+            LPWSTR szValue =3D malloc(dwSize);
         =
    if (szValue =3D=3D NULL)
             {
                 msg(M_FATAL, "=
%s: malloc(%u) failed", __FUNCTION__, dwSize);
@@ -417,9 +418,7 @@
        =
     dwResult =3D RegQueryValueEx(hKey, szName, NULL, NULL, (LPBYTE)szValue=
, &dwSize);
             if (dwResult !=3D ERROR_SUCCESS)
             {
- =
               SetLastError(
-                    dwResult); /* MSDN does n=
ot mention RegQueryValueEx() to set GetLastError()=2E But
-                =
                  we do have an error code=2E Set last error manually=2E */=

+                SetLastError(dwResult);
                 msg(M_NONFATAL |=
 M_ERRNO, "%s: reading \"%ls\" registry value failed", __FUNCTION__,
      =
               szName);
                 free(szValue);
@@ -429,15 +428,9 @=
@
             if (dwValueType =3D=3D REG_EXPAND_SZ)
             {
       =
          /* Expand the environment strings=2E */
-                DWORD
- =
               dwSizeExp =3D dwSize * 2, dwCountExp =3D
-#ifdef UNICODE
-  =
                                          dwSizeExp / sizeof(WCHAR);
-#else=

-                                            dwSizeExp / sizeof(WCHAR)
-  =
                                          - 1; /* Note: ANSI version requir=
es one extra char=2E */
-#endif
-                LPWSTR szValueExp =3D (LPW=
STR)malloc(dwSizeExp);
+                DWORD dwSizeExp =3D dwSize * 2;
+  =
              DWORD dwCountExp =3D dwSizeExp / sizeof(WCHAR);
+            =
    LPWSTR szValueExp =3D malloc(dwSizeExp);
                 if (szValueEx=
p =3D=3D NULL)
                 {
                     free(szValue);
@@ -4=
65,14 +458,9 @@
                 {
                     /* Retry with a big=
ger buffer=2E */
                     free(szValueExp);
-#ifdef UNICODE
   =
                  dwSizeExp =3D dwCountExpResult * sizeof(WCHAR);
-#else
- =
                   /* Note: ANSI version requires one extra char=2E */
-   =
                 dwSizeExp =3D (dwCountExpResult + 1) * sizeof(WCHAR);
-#en=
dif
                     dwCountExp =3D dwCountExpResult;
-                =
    szValueExp =3D (LPWSTR)malloc(dwSizeExp);
+                    szValueE=
xp =3D malloc(dwSizeExp);
                     if (szValueExp =3D=3D NULL)
=
                     {
                         free(szValue);
@@ -555,9 +5=
43,7 @@
                 continue;
             }
 
-            SetLastErr=
or(
-                dwResult); /* MSDN does not mention RegQueryValueEx() =
to set GetLastError()=2E But we
-                              do have an e=
rror code=2E Set last error manually=2E */
+            SetLastError(dwResu=
lt);
             msg(M_NONFATAL | M_ERRNO, "%s: querying \"NetCfgInstanceI=
d\" registry value failed",
                 __FUNCTION__);
             br=
eak;
@@ -973,7 +959,7 @@
 tap_set_adapter_name(_In_ LPCGUID pguidAdapter, _=
In_ LPCWSTR szName, _In_ BOOL bSilent)
 {
     DWORD dwResult;
-    int msg=
_flag =3D bSilent ? M_WARN : M_NONFATAL;
+    msglvl_t msg_flag =3D bSilent=
 ? M_WARN : M_NONFATAL;
     msg_flag |=3D M_ERRNO;
 
     if (pguidAdapter=
 =3D=3D NULL || szName =3D=3D NULL)
@@ -999,8 +985,7 @@
     dwResult =3D R=
egOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE, &hKey);
     =
if (dwResult !=3D ERROR_SUCCESS)
     {
-        SetLastError(dwResult); /*=
 MSDN does not mention RegOpenKeyEx() to set GetLastError()=2E But
-       =
                            we do have an error code=2E Set last error manu=
ally=2E */
+        SetLastError(dwResult);
         msg(msg_flag, "%s: Reg=
OpenKeyEx(HKLM, \"%ls\") failed", __FUNCTION__, szRegKey);
         goto cl=
eanup_szAdapterId;
     }
@@ -1167,8 +1152,7 @@
         dwResult =3D RegOp=
enKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &hKey);
         if (dwR=
esult !=3D ERROR_SUCCESS)
         {
-            SetLastError(dwResult); /=
* MSDN does not mention RegOpenKeyEx() to set GetLastError()=2E
-          =
                             But we do have an error code=2E Set last error=
 manually=2E */
+            SetLastError(dwResult);
             msg(M_WAR=
N | M_ERRNO, "%s: RegOpenKeyEx(HKLM, \"%ls\") failed", __FUNCTION__, szRegK=
ey);
             goto cleanup_szAdapterId;
         }
@@ -1187,12 +1171,11=
 @@
         /* Append to the list=2E */
         size_t hwid_size =3D (wcs=
zlen(szzDeviceHardwareIDs) + 1) * sizeof(WCHAR);
         size_t name_size =
=3D (wcslen(szName) + 1) * sizeof(WCHAR);
-        struct tap_adapter_node =
*node =3D (struct tap_adapter_node *)malloc(
-            sizeof(struct tap=
_adapter_node) + hwid_size + name_size);
+        size_t alloc_size =3D siz=
eof(struct tap_adapter_node) + hwid_size + name_size;
+        struct tap_a=
dapter_node *node =3D malloc(alloc_size);
         if (node =3D=3D NULL)
  =
       {
-            msg(M_FATAL, "%s: malloc(%u) failed", __FUNCTION__,
-=
                sizeof(struct tap_adapter_node) + hwid_size + name_size);
+=
            msg(M_FATAL, "%s: malloc(%zu) failed", __FUNCTION__, alloc_size=
);
             dwResult =3D ERROR_OUTOFMEMORY;
             goto cleanup_s=
zName;
         }

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2380?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia=
23cdfc2736c2ef1bef044b6c1ad31e56609ca8f
Gerrit-Change-Number: 2380
Gerrit-P=
atchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit=
-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-=
devel@lists=2Esourceforge=2Enet>

--iG1cY289e28=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2380?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">tapctl: Various code cleanups<br><=
br>- Switch to msglvl_t for x_msg() argument to make<br>  code more in sync=
 with main openvpn source=2E<br>  Fixes one sign conversion warning=2E<br>-=
 Remove exessive comments about error handling for Reg*<br>- Remove remaini=
ng #ifndef UNICODE handling=2E UNICODE is<br>  always enforced (see basic=
=2Eh)=2E<br>- Remove unnecessary casts for malloc return value=2E<br><br>Ch=
ange-Id: Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f<br>Signed-off-by: Frank =
Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2380<br>Message-Id: &lt;20261130174451=2E31979-1-gert@greenie=2E=
muc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=
=2Esourceforge=2Enet/msg42234=2Ehtml<br>Signed-off-by: Gert Doering &lt;ger=
t@greenie=2Emuc=2Ede&gt;<br>---<br>M src/tapctl/error=2Eh<br>M src/tapctl/t=
ap=2Ec<br>2 files changed, 23 insertions(+), 38 deletions(-)<br><br></pre>
=
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><sp=
an>diff --git a/src/tapctl/error=2Eh b/src/tapctl/error=2Eh</span><br><span=
>index 4424f56=2E=2Ef1848b6 100644</span><br><span>--- a/src/tapctl/error=
=2Eh</span><br><span>+++ b/src/tapctl/error=2Eh</span><br><span>@@ -25,11 +=
25,13 @@</span><br><span> #include &lt;stdbool=2Eh&gt;</span><br><span> #in=
clude &lt;stdlib=2Eh&gt;</span><br><span> </span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+typedef unsigned int msglvl_t;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /*</span><br><span>  * =
These globals should not be accessed directly,</span><br><span>  * but rath=
er through macros or inline functions defined below=2E</span><br><span>  */=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-extern unsigned int x=
_debug_level;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+extern=
 msglvl_t x_debug_level;</span><br><span> extern int x_msg_line_num;</span>=
<br><span> </span><br><span> /* msg() flags */</span><br><span>@@ -58,7 +60=
,7 @@</span><br><span> </span><br><span> </span><br><span> /** Check muting=
 filter */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-bool dont_m=
ute(unsigned int flags);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+bool dont_mute(msglvl_t flags);</span><br><span> </span><br><span> /* =
Macro to ensure (and teach static analysis tools) we exit on fatal errors *=
/</span><br><span> #ifdef _MSC_VER</span><br><span>@@ -84,9 +86,9 @@</span>=
<br><span>         EXIT_FATAL(flags);               \</span><br><span>     =
} while (false)</span><br><span> </span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-void x_msg(const unsigned int flags, const char *format, =2E=2E=
=2E); /* should be called via msg above */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+void x_msg(const msglvl_t flags, const char *format,=
 =2E=2E=2E); /* should be called via msg above */</span><br><span> </span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-void x_msg_va(const unsigned =
int flags, const char *format, va_list arglist);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+void x_msg_va(const msglvl_t flags, const char=
 *format, va_list arglist);</span><br><span> </span><br><span> /* Inline fu=
nctions */</span><br><span> </span><br><span>@@ -98,7 +100,7 @@</span><br><=
span> </span><br><span> /** Return true if flags represent */</span><br><sp=
an> static inline bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-msg_test(unsigned int flags)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+msg_test(msglvl_t flags)</span><br><span> {</span><br><span>     =
return check_debug_level(flags);</span><br><span> }</span><br><span>diff --=
git a/src/tapctl/tap=2Ec b/src/tapctl/tap=2Ec</span><br><span>index a3d83e9=
=2E=2E76ec569 100644</span><br><span>--- a/src/tapctl/tap=2Ec</span><br><sp=
an>+++ b/src/tapctl/tap=2Ec</span><br><span>@@ -394,8 +394,9 @@</span><br><=
span>     DWORD dwResult =3D RegQueryValueEx(hKey, szName, NULL, &amp;dwVal=
ueType, NULL, &amp;dwSize);</span><br><span>     if (dwResult !=3D ERROR_SU=
CCESS)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        SetLastError(dwResult); /* MSDN does not mention RegQueryVa=
lueEx() to set GetLastError()=2E</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-                                   But we do have an error code=
=2E Set last error manually=2E */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        /* MSDN does not mention RegQueryValueEx() to set Get=
LastError()=2E But</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
          we do have an error code=2E Set last error manually=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        SetLastError(dwResu=
lt);</span><br><span>         msg(M_NONFATAL | M_ERRNO, &quot;%s: enumerati=
ng \&quot;%ls\&quot; registry value failed&quot;, __FUNCTION__,</span><br><=
span>             szName);</span><br><span>         return dwResult;</span>=
<br><span>@@ -407,7 +408,7 @@</span><br><span>         case REG_EXPAND_SZ:<=
/span><br><span>         {</span><br><span>             /* Read value=2E */=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            LPWSTR sz=
Value =3D (LPWSTR)malloc(dwSize);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            LPWSTR szValue =3D malloc(dwSize);</span><br><spa=
n>             if (szValue =3D=3D NULL)</span><br><span>             {</spa=
n><br><span>                 msg(M_FATAL, &quot;%s: malloc(%u) failed&quot;=
, __FUNCTION__, dwSize);</span><br><span>@@ -417,9 +418,7 @@</span><br><spa=
n>             dwResult =3D RegQueryValueEx(hKey, szName, NULL, NULL, (LPBY=
TE)szValue, &amp;dwSize);</span><br><span>             if (dwResult !=3D ER=
ROR_SUCCESS)</span><br><span>             {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-                SetLastError(</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                    dwResult); /* MSDN does=
 not mention RegQueryValueEx() to set GetLastError()=2E But</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-                                  we =
do have an error code=2E Set last error manually=2E */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                SetLastError(dwResult);<=
/span><br><span>                 msg(M_NONFATAL | M_ERRNO, &quot;%s: readin=
g \&quot;%ls\&quot; registry value failed&quot;, __FUNCTION__,</span><br><s=
pan>                     szName);</span><br><span>                 free(szV=
alue);</span><br><span>@@ -429,15 +428,9 @@</span><br><span>             if=
 (dwValueType =3D=3D REG_EXPAND_SZ)</span><br><span>             {</span><b=
r><span>                 /* Expand the environment strings=2E */</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                DWORD</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                dwSizeExp =3D dw=
Size * 2, dwCountExp =3D</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-#ifdef UNICODE</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
                                        dwSizeExp / sizeof(WCHAR);</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-#else</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-                                            dw=
SizeExp / sizeof(WCHAR)</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-                                            - 1; /* Note: ANSI version re=
quires one extra char=2E */</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
       LPWSTR szValueExp =3D (LPWSTR)malloc(dwSizeExp);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                DWORD dwSizeExp =3D dwS=
ize * 2;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
     DWORD dwCountExp =3D dwSizeExp / sizeof(WCHAR);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                LPWSTR szValueExp =3D mal=
loc(dwSizeExp);</span><br><span>                 if (szValueExp =3D=3D NULL=
)</span><br><span>                 {</span><br><span>                     f=
ree(szValue);</span><br><span>@@ -465,14 +458,9 @@</span><br><span>        =
         {</span><br><span>                     /* Retry with a bigger buff=
er=2E */</span><br><span>                     free(szValueExp);</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-#ifdef UNICODE</span><br><span>  =
                   dwSizeExp =3D dwCountExpResult * sizeof(WCHAR);</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-#else</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-                    /* Note: ANSI version requ=
ires one extra char=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-                    dwSizeExp =3D (dwCountExpResult + 1) * sizeof(WCHAR=
);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><s=
pan>                     dwCountExp =3D dwCountExpResult;</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                    szValueExp =3D (LPW=
STR)malloc(dwSizeExp);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                    szValueExp =3D malloc(dwSizeExp);</span><br><span>  =
                   if (szValueExp =3D=3D NULL)</span><br><span>            =
         {</span><br><span>                         free(szValue);</span><b=
r><span>@@ -555,9 +543,7 @@</span><br><span>                 continue;</spa=
n><br><span>             }</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-            SetLastError(</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-                dwResult); /* MSDN does not ment=
ion RegQueryValueEx() to set GetLastError()=2E But we</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                              do have an er=
ror code=2E Set last error manually=2E */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            SetLastError(dwResult);</span><br><span> =
            msg(M_NONFATAL | M_ERRNO, &quot;%s: querying \&quot;NetCfgInsta=
nceId\&quot; registry value failed&quot;,</span><br><span>                 =
__FUNCTION__);</span><br><span>             break;</span><br><span>@@ -973,=
7 +959,7 @@</span><br><span> tap_set_adapter_name(_In_ LPCGUID pguidAdapter=
, _In_ LPCWSTR szName, _In_ BOOL bSilent)</span><br><span> {</span><br><spa=
n>     DWORD dwResult;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    int msg_flag =3D bSilent ? M_WARN : M_NONFATAL;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    msglvl_t msg_flag =3D bSilent ? M_WAR=
N : M_NONFATAL;</span><br><span>     msg_flag |=3D M_ERRNO;</span><br><span=
> </span><br><span>     if (pguidAdapter =3D=3D NULL || szName =3D=3D NULL)=
</span><br><span>@@ -999,8 +985,7 @@</span><br><span>     dwResult =3D RegO=
penKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE, &amp;hKey);</spa=
n><br><span>     if (dwResult !=3D ERROR_SUCCESS)</span><br><span>     {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        SetLastError(dwR=
esult); /* MSDN does not mention RegOpenKeyEx() to set GetLastError()=2E Bu=
t</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                    =
               we do have an error code=2E Set last error manually=2E */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        SetLastError(d=
wResult);</span><br><span>         msg(msg_flag, &quot;%s: RegOpenKeyEx(HKL=
M, \&quot;%ls\&quot;) failed&quot;, __FUNCTION__, szRegKey);</span><br><spa=
n>         goto cleanup_szAdapterId;</span><br><span>     }</span><br><span=
>@@ -1167,8 +1152,7 @@</span><br><span>         dwResult =3D RegOpenKeyEx(H=
KEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &amp;hKey);</span><br><span>     =
    if (dwResult !=3D ERROR_SUCCESS)</span><br><span>         {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-            SetLastError(dwResult=
); /* MSDN does not mention RegOpenKeyEx() to set GetLastError()=2E</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-                             =
          But we do have an error code=2E Set last error manually=2E */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            SetLastErro=
r(dwResult);</span><br><span>             msg(M_WARN | M_ERRNO, &quot;%s: R=
egOpenKeyEx(HKLM, \&quot;%ls\&quot;) failed&quot;, __FUNCTION__, szRegKey);=
</span><br><span>             goto cleanup_szAdapterId;</span><br><span>   =
      }</span><br><span>@@ -1187,12 +1171,11 @@</span><br><span>         /*=
 Append to the list=2E */</span><br><span>         size_t hwid_size =3D (wc=
szlen(szzDeviceHardwareIDs) + 1) * sizeof(WCHAR);</span><br><span>         =
size_t name_size =3D (wcslen(szName) + 1) * sizeof(WCHAR);</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-        struct tap_adapter_node *node =
=3D (struct tap_adapter_node *)malloc(</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-            sizeof(struct tap_adapter_node) + hwid_size + =
name_size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
size_t alloc_size =3D sizeof(struct tap_adapter_node) + hwid_size + name_si=
ze;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct t=
ap_adapter_node *node =3D malloc(alloc_size);</span><br><span>         if (=
node =3D=3D NULL)</span><br><span>         {</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-            msg(M_FATAL, &quot;%s: malloc(%u) failed=
&quot;, __FUNCTION__,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                sizeof(struct tap_adapter_node) + hwid_size + name_size);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(M_FAT=
AL, &quot;%s: malloc(%zu) failed&quot;, __FUNCTION__, alloc_size);</span><b=
r><span>             dwResult =3D ERROR_OUTOFMEMORY;</span><br><span>      =
       goto cleanup_szName;</span><br><span>         }</span><br></pre><p>T=
o view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2380?us=
p=3Demail">change 2380</a>=2E To unsubscribe, or for help writing mail filt=
ers, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">=
settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMess=
age"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vie=
wAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2380?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/=
></div></div>

<div style=3D"display:none"> Gerrit-MessageType: merged </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2380 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=


</body></html>
--iG1cY289e28=--


--===============2087615978006856010==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2087615978006856010==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2087615978006856010==--

