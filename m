Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CCF3606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eWUdfwI2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZOlWdOtl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OahyvrzZ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QpkIZy4k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=48L5nnEcWLGj6Pu3WnpehgSvdyvvdsZNW9+X+50ocww=; b=eWUdfwI2O4aB4vZkKttSb8O3N9
	2IX/KPIhDuvw//S0JWAcRJy5hwiipJw3dTEjvirr+UlwY5hNFuzo5gEkF2sySnMSVw6cGeo5zZW5v
	SHDPH4T++S8qp+VM+xG2uG/7p4x7zeK22qlRychgn49LycQxFsrD4pNshk7/RMAXZhIo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY4uH-000000008Pp-33l4;
	Mon, 30 Nov 2026 17:11:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY4uE-000000008Pg-3ZcT
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:11:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=o4xkkPZ1TXZle6+GHAevW1yzHWtsKtuMo/MGTCUClaQ=; b=ZOlWdOtlAPmACC+U8KktleCbj2
 3rkwxSbWEgKrxHnpNhiw7QJiv2L2Vz4FvIqJWl6WX4aSRl1/XFk4lE4R5tMK1dTLk1Ithiqe3Cbki
 0gbMaLniLGsnh+QWeQZrwZJOJ9+6rtOU4gF1i7Y49dog1juDNAwoJdekX3eJ6+oLeeGg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=o4xkkPZ1TXZle6+GHAevW1yzHWtsKtuMo/MGTCUClaQ=; b=OahyvrzZQkH8BNNYQgkWJZV6vj
 xCBhwtfGex/yZDnyr+ozuiJQbmXbgxNzv4GyaD/rlj3IPvju8L/8a8L6L6ACaKpEwpx5UOMxu5xem
 Gz3kY8CTCjE+3qiEmJLNBQ1TlEcQgfoX6+XE4UN6Xyf0gie/U6Yfg6nGwKtRyEF8JB9Q=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY4uA-0000000057O-1JQG for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:11:08 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so9537855f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 09:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796058660; x=1796663460; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=o4xkkPZ1TXZle6+GHAevW1yzHWtsKtuMo/MGTCUClaQ=;
 b=QpkIZy4kTnf3ifDfUl1ZcuJaeCjeDrOTp3YXwqp/scpO43K7iraWhlNqY8la2wXE/L
 hTjhFYimhMhg/sr8BE+PW/cMruhZPS4QmXFqjimJqv1MOYIi3jGjzKKEfR+A7a+atPpk
 JhzGeODyQmElnX2OYzHutNJzcNyz5vHxUrDehqtHYqiqLIrxxiosogGNaWn42kzsposq
 fp/ZyY6tAMywaHbj5DirB1z+ASfhAO7iwmlJZx+KzqKt+yimdO5mfkqdAoM1dw88hQvb
 EIw3cVyP9bcDWCx5xZq74zMPkK1uc6Gj870FE4r7hStmlUjhQ/5vWjzVq9RynpsGtzl0
 Yafg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058660; x=1796663460;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o4xkkPZ1TXZle6+GHAevW1yzHWtsKtuMo/MGTCUClaQ=;
 b=03s0oLx9aoBFo8TPrfSZ5mlQNeYyc/i7q9AmQhN5siaGYm33Py94+utDvoNbRCEJ37
 k4ME+amd/zv9g1/Ne+L0dp4nYGTDz7qzQ+FMu8yBRcNtV+pM+vJd2g5WLutk4lff+F1Z
 /9buwH2wQFjK9iWK5XWPI9YG3GpojIPQ/R1FTZ3aXBRyBUo1BlvwgF76eF4KNrfmJkG4
 w0511F7Fqk5eRE23rZU3mxPkX+gPT430H5WqRnNB7OWmQyWkiczoSKYHFOZpdFAPwcvG
 18q2LAQoQypa/CymS84TwQIGjt6RhRO1WfMwvsQUYgYsH+DpLU6GSup68Qyz8SqwSSt5
 wJnw==
X-Gm-Message-State: APuU4Z/Zm3nEbYBLBo95nWT6NovKbT0f/2xuLdKem3iCrYAtIS6X5IiA
 +Y2wApjFiC2bgRA09KtCnt3BFrtYgaiTML+CMUrdA929DFR2F7mogyacu3F/IVkcotAlaixh4Vp
 cVtk7xRbhdX7szTlc8/2RbriJ7UEKbx9oondhliMzCrSRuL27v26kJxmJamaQ9/m/AcHgcS6DYp
 2RxXJWuA==
X-Gm-Gg: AZFdTZcSHgN7vu38jMP50NJNB27xdpAqkexNfuf4dBFCgtWYK0PTMTcrxocxprWQsPK
 rGOu7vgsyMzgBLK+EuHuZMabEXe5Dz0t7lXOZuvRHA6NE1f62UKESJQLlhU53qQvqvPDBZSVY29
 ljOIj5ppTt+lgQZipQ/ik6nRezaVuJYhWOIx+mSUhg57InpixffaqlIurkNKRJVjvzNXYAzlkmN
 Mt4OOUB5/HHpSk+12lDwERcyTyr22NtX+XyTv9VNSs3yZ8ez2pWt6AkVa0QcSu0mmDBe0t2QoXM
 40TywAkmtDeg/jSk2G0d1ByDnfHc/iK+l/9cC34022GIQYFugUIONsBFHSFzmbSXR0mWolc5ZUi
 qB/HAhStKQOVLFClAbiv4YGGe+PAmvRA6LDfRrJpYg7ta2UvgxynPqkwQ9tLj06tOsiZt+AqZPd
 A/uj3z6X1Md25jX60IK1T2rb1lLAF9XKpgebCRcUK/07XUxgNEJg6BwI+LKSpQjDV4QIL6cG4kl
 +ZI6luhtofa0w4HKcmWb26PkV5SnWfv4j1UikAKVj+UPVAooiZzUrzTvdYLFdXYHrBdVu+jFSP7
 eNk5KTLKyiAKe85X4qLkcZELaI3gRlXLZAHHDfJQ6KttCyPZQLjs/2E7xPeEe6i/TTJv7brj3iI
 7wzGXb5L1ANqJcAs0JxjPBjVv7frZf25C/BxK5xL7xrseIxkF1OAJzgegEtjps+b8YVzWGc6fsf
 cdjXEeD12UXv34Wj6DGOUFdw4q9Y4dcp+RSbHk7A==
X-Received: by 2002:a05:600c:1da9:b0:4b1:2026:6b41 with SMTP id
 5b1f17b1804b1-4bb88819294mr708363355e9.30.1796058659492; 
 Mon, 30 Nov 2026 09:10:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbc98e876asm44466835e9.7.2026.11.30.09.10.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:10:59 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 17:10:58 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I473c876cecffb4d057f6ffb23e50c3274de95989
X-Gerrit-Change-Number: 2381
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2381?usp=email>
X-Gerrit-Commit: 5c3555caf99e58392d290c8e51f98629e927f59f
References: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkk0NzNjODc2Y2VjZmZiNGQwNTdmNmZmYjIzZTUwYzMyNzRkZTk1OTg5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <49cb9f9ea004f9e276bf51e133a270198155bba1-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY4uA-0000000057O-1JQG
Subject: [Openvpn-devel] [M] Change in openvpn[master]: tapctl: Fix sign
 conversion warnings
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
Content-Type: multipart/mixed; boundary="===============2094007275845320437=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2094007275845320437==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="nLRwmZXnBZI="; charset=UTF-8

--nLRwmZXnBZI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2381?usp=3Demail

to review the following change=2E
=


Change subject: tapctl: Fix sign conversion warnings
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

tapctl: Fix sign conversion war=
nings

- Mostly related to the annoying LSTATUS return
  value of Reg* func=
tions=2E
- Fixes one actual bug where get_reg_string could
  return ERROR_S=
UCCESS when ExpandEnvironmentStrings
  failed=2E But not sure how to trigge=
r that=2E

Change-Id: I473c876cecffb4d057f6ffb23e50c3274de95989
Signed-off-=
by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M src/tapctl/tap=2Ec
1 =
file changed, 28 insertions(+), 37 deletions(-)



  git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/81/2381/1

diff --git a/src/tap=
ctl/tap=2Ec b/src/tapctl/tap=2Ec
index 76ec569=2E=2Eab0bfbb 100644
--- a/sr=
c/tapctl/tap=2Ec
+++ b/src/tapctl/tap=2Ec
@@ -102,11 +102,6 @@
 }
 #endif
 =

-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
=
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 /**
  * Retu=
rns length of string of strings
  *
@@ -121,7 +116,7 @@
     for (s =3D szz=
; s[0]; s +=3D wcslen(s) + 1)
     {
     }
-    return s - szz;
+    retur=
n (size_t)(s - szz);
 }
 
 
@@ -382,7 +377,7 @@
  *
  * @return ERROR_SUCCE=
SS on success; Win32 error code otherwise
  */
-static DWORD
+static LSTATU=
S
 get_reg_string(_In_ HKEY hKey, _In_ LPCWSTR szName, _Out_ LPWSTR *pszVal=
ue)
 {
     if (pszValue =3D=3D NULL)
@@ -391,15 +386,15 @@
     }
 
     D=
WORD dwValueType =3D REG_NONE, dwSize =3D 0;
-    DWORD dwResult =3D RegQue=
ryValueEx(hKey, szName, NULL, &dwValueType, NULL, &dwSize);
-    if (dwResu=
lt !=3D ERROR_SUCCESS)
+    LSTATUS lResult =3D RegQueryValueEx(hKey, szNam=
e, NULL, &dwValueType, NULL, &dwSize);
+    if (lResult !=3D ERROR_SUCCESS)=

     {
         /* MSDN does not mention RegQueryValueEx() to set GetLastE=
rror()=2E But
            we do have an error code=2E Set last error manual=
ly=2E */
-        SetLastError(dwResult);
+        SetLastError((DWORD)lRes=
ult);
         msg(M_NONFATAL | M_ERRNO, "%s: enumerating \"%ls\" registry =
value failed", __FUNCTION__,
             szName);
-        return dwResult=
;
+        return lResult;
     }
 
     switch (dwValueType)
@@ -415,14 +4=
10,14 @@
                 return ERROR_OUTOFMEMORY;
             }
 
-     =
       dwResult =3D RegQueryValueEx(hKey, szName, NULL, NULL, (LPBYTE)szVal=
ue, &dwSize);
-            if (dwResult !=3D ERROR_SUCCESS)
+            lR=
esult =3D RegQueryValueEx(hKey, szName, NULL, NULL, (LPBYTE)szValue, &dwSiz=
e);
+            if (lResult !=3D ERROR_SUCCESS)
             {
-          =
      SetLastError(dwResult);
+                SetLastError((DWORD)lResult)=
;
                 msg(M_NONFATAL | M_ERRNO, "%s: reading \"%ls\" registry =
value failed", __FUNCTION__,
                     szName);
                =
 free(szValue);
-                return dwResult;
+                return l=
Result;
             }
 
             if (dwValueType =3D=3D REG_EXPAND_SZ)=

@@ -441,11 +436,12 @@
                 DWORD dwCountExpResult =3D ExpandEn=
vironmentStrings(szValue, szValueExp, dwCountExp);
                 if (dwC=
ountExpResult =3D=3D 0)
                 {
+                    DWORD dwErr=
or =3D GetLastError();
                     msg(M_NONFATAL | M_ERRNO, "%s: =
expanding \"%ls\" registry value failed",
                         __FUNCTI=
ON__, szName);
                     free(szValueExp);
                     =
free(szValue);
-                    return dwResult;
+                    r=
eturn (LSTATUS)dwError;
                 }
                 else if (dwCoun=
tExpResult <=3D dwCountExp)
                 {
@@ -511,8 +507,6 @@
 get_net=
_adapter_guid(_In_ HDEVINFO hDeviceInfoSet, _In_ PSP_DEVINFO_DATA pDeviceIn=
foData,
                      _In_ int iNumAttempts, _Out_ LPGUID pguidAdap=
ter)
 {
-    DWORD dwResult =3D ERROR_BAD_ARGUMENTS;
-
     if (pguidAdapte=
r =3D=3D NULL || iNumAttempts < 1)
     {
         return ERROR_BAD_ARGUMEN=
TS;
@@ -523,48 +517,49 @@
                                      DIREG_DRV, =
KEY_READ);
     if (hKey =3D=3D INVALID_HANDLE_VALUE)
     {
-        dwRes=
ult =3D GetLastError();
+        DWORD dwResult =3D GetLastError();
       =
  msg(M_NONFATAL | M_ERRNO, "%s: SetupDiOpenDevRegKey failed", __FUNCTION__=
);
         return dwResult;
     }
 
+    LSTATUS lResult =3D ERROR_BAD_AR=
GUMENTS;
     while (iNumAttempts > 0)
     {
         /* Query the NetCfgI=
nstanceId value=2E Using get_reg_string() right on might clutter the
      =
    * output with error messages while the registry is still being populate=
d=2E */
         LPWSTR szCfgGuidString =3D NULL;
-        dwResult =3D Reg=
QueryValueEx(hKey, L"NetCfgInstanceId", NULL, NULL, NULL, NULL);
-        i=
f (dwResult !=3D ERROR_SUCCESS)
+        lResult =3D RegQueryValueEx(hKey, =
L"NetCfgInstanceId", NULL, NULL, NULL, NULL);
+        if (lResult !=3D ERR=
OR_SUCCESS)
         {
-            if (dwResult =3D=3D ERROR_FILE_NOT_FOUN=
D && --iNumAttempts > 0)
+            if (lResult =3D=3D ERROR_FILE_NOT_FOU=
ND && --iNumAttempts > 0)
             {
                 /* Wait and retry=
=2E */
                 Sleep(1000);
                 continue;
           =
  }
 
-            SetLastError(dwResult);
+            SetLastError((DWORD=
)lResult);
             msg(M_NONFATAL | M_ERRNO, "%s: querying \"NetCfgIns=
tanceId\" registry value failed",
                 __FUNCTION__);
         =
    break;
         }
 
         /* Read the NetCfgInstanceId value now=2E =
*/
-        dwResult =3D get_reg_string(hKey, L"NetCfgInstanceId", &szCfgGu=
idString);
-        if (dwResult !=3D ERROR_SUCCESS)
+        lResult =3D g=
et_reg_string(hKey, L"NetCfgInstanceId", &szCfgGuidString);
+        if (lR=
esult !=3D ERROR_SUCCESS)
         {
             break;
         }
 
-    =
    dwResult =3D SUCCEEDED(CLSIDFromString(szCfgGuidString, (LPCLSID)pguidA=
dapter))
-                       ? ERROR_SUCCESS
-                       : =
ERROR_INVALID_DATA;
+        lResult =3D SUCCEEDED(CLSIDFromString(szCfgGui=
dString, (LPCLSID)pguidAdapter))
+                      ? ERROR_SUCCESS
+  =
                    : ERROR_INVALID_DATA;
         free(szCfgGuidString);
 =
        break;
     }
 
     RegCloseKey(hKey);
-    return dwResult;
+    =
return (DWORD)lResult;
 }
 
 
@@ -982,7 +977,7 @@
 
     /* Open network ad=
apter registry key=2E */
     HKEY hKey =3D NULL;
-    dwResult =3D RegOpen=
KeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE, &hKey);
+    dwResu=
lt =3D (DWORD)RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE=
, &hKey);
     if (dwResult !=3D ERROR_SUCCESS)
     {
         SetLastErro=
r(dwResult);
@@ -991,7 +986,7 @@
     }
 
     LPWSTR szOldName =3D NULL;
-=
    dwResult =3D get_reg_string(hKey, L"Name", &szOldName);
+    dwResult =
=3D (DWORD)get_reg_string(hKey, L"Name", &szOldName);
     if (dwResult !=
=3D ERROR_SUCCESS)
     {
         SetLastError(dwResult);
@@ -1149,7 +1144=
,7 @@
 
         /* Open network adapter registry key=2E */
         HKEY h=
Key =3D NULL;
-        dwResult =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegK=
ey, 0, KEY_READ, &hKey);
+        dwResult =3D (DWORD)RegOpenKeyEx(HKEY_LOC=
AL_MACHINE, szRegKey, 0, KEY_READ, &hKey);
         if (dwResult !=3D ERROR=
_SUCCESS)
         {
             SetLastError(dwResult);
@@ -1159,7 +1154,=
7 @@
 
         /* Read adapter name=2E */
         LPWSTR szName =3D NULL;=

-        dwResult =3D get_reg_string(hKey, L"Name", &szName);
+        dwR=
esult =3D (DWORD)get_reg_string(hKey, L"Name", &szName);
         if (dwRes=
ult !=3D ERROR_SUCCESS)
         {
             SetLastError(dwResult);
@@ =
-1214,10 +1209,6 @@
     return dwResult;
 }
 
-#if defined(__GNUC__) || de=
fined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 void
 tap_free_adap=
ter_list(_In_ struct tap_adapter_node *pAdapterList)
 {

-- 
To view, visit=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail
To unsubscribe=
, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
G=
errit-Branch: master
Gerrit-Change-Id: I473c876cecffb4d057f6ffb23e50c3274de=
95989
Gerrit-Change-Number: 2381
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lic=
htenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefo=
rge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--nLRwmZXnBZI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">tapctl: Fix sign conversion warnings<br><br>- Mostly relat=
ed to the annoying LSTATUS return<br>  value of Reg* functions=2E<br>- Fixe=
s one actual bug where get_reg_string could<br>  return ERROR_SUCCESS when =
ExpandEnvironmentStrings<br>  failed=2E But not sure how to trigger that=2E=
<br><br>Change-Id: I473c876cecffb4d057f6ffb23e50c3274de95989<br>Signed-off-=
by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M src/tapct=
l/tap=2Ec<br>1 file changed, 28 insertions(+), 37 deletions(-)<br><br></pre=
><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spa=
ce: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/cha=
nges/81/2381/1</pre><pre style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;"><span>diff --git a/src/tapctl/tap=2Ec b/src/tapctl/tap=2Ec=
</span><br><span>index 76ec569=2E=2Eab0bfbb 100644</span><br><span>--- a/sr=
c/tapctl/tap=2Ec</span><br><span>+++ b/src/tapctl/tap=2Ec</span><br><span>@=
@ -102,11 +102,6 @@</span><br><span> }</span><br><span> #endif</span><br><s=
pan> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GN=
UC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-#pragma GCC diagnostic push</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /**</span><br><span> =
 * Returns length of string of strings</span><br><span>  *</span><br><span>=
@@ -121,7 +116,7 @@</span><br><span>     for (s =3D szz; s[0]; s +=3D wcsle=
n(s) + 1)</span><br><span>     {</span><br><span>     }</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    return s - szz;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return (size_t)(s - szz);</span><br><=
span> }</span><br><span> </span><br><span> </span><br><span>@@ -382,7 +377,=
7 @@</span><br><span>  *</span><br><span>  * @return ERROR_SUCCESS on succe=
ss; Win32 error code otherwise</span><br><span>  */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-static DWORD</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+static LSTATUS</span><br><span> get_reg_string(_In=
_ HKEY hKey, _In_ LPCWSTR szName, _Out_ LPWSTR *pszValue)</span><br><span> =
{</span><br><span>     if (pszValue =3D=3D NULL)</span><br><span>@@ -391,15=
 +386,15 @@</span><br><span>     }</span><br><span> </span><br><span>     D=
WORD dwValueType =3D REG_NONE, dwSize =3D 0;</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    DWORD dwResult =3D RegQueryValueEx(hKey, szName,=
 NULL, &amp;dwValueType, NULL, &amp;dwSize);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    if (dwResult !=3D ERROR_SUCCESS)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    LSTATUS lResult =3D RegQueryVal=
ueEx(hKey, szName, NULL, &amp;dwValueType, NULL, &amp;dwSize);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    if (lResult !=3D ERROR_SUCCE=
SS)</span><br><span>     {</span><br><span>         /* MSDN does not mentio=
n RegQueryValueEx() to set GetLastError()=2E But</span><br><span>          =
  we do have an error code=2E Set last error manually=2E */</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        SetLastError(dwResult);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        SetLastError((DWO=
RD)lResult);</span><br><span>         msg(M_NONFATAL | M_ERRNO, &quot;%s: e=
numerating \&quot;%ls\&quot; registry value failed&quot;, __FUNCTION__,</sp=
an><br><span>             szName);</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        return dwResult;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        return lResult;</span><br><span>     }</span><br>=
<span> </span><br><span>     switch (dwValueType)</span><br><span>@@ -415,1=
4 +410,14 @@</span><br><span>                 return ERROR_OUTOFMEMORY;</sp=
an><br><span>             }</span><br><span> </span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            dwResult =3D RegQueryValueEx(hKey, szNa=
me, NULL, NULL, (LPBYTE)szValue, &amp;dwSize);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            if (dwResult !=3D ERROR_SUCCESS)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            lResult =3D R=
egQueryValueEx(hKey, szName, NULL, NULL, (LPBYTE)szValue, &amp;dwSize);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (lResult=
 !=3D ERROR_SUCCESS)</span><br><span>             {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                SetLastError(dwResult);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                SetLast=
Error((DWORD)lResult);</span><br><span>                 msg(M_NONFATAL | M_=
ERRNO, &quot;%s: reading \&quot;%ls\&quot; registry value failed&quot;, __F=
UNCTION__,</span><br><span>                     szName);</span><br><span>  =
               free(szValue);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                return dwResult;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                return lResult;</span><br><span>      =
       }</span><br><span> </span><br><span>             if (dwValueType =3D=
=3D REG_EXPAND_SZ)</span><br><span>@@ -441,11 +436,12 @@</span><br><span>  =
               DWORD dwCountExpResult =3D ExpandEnvironmentStrings(szValue,=
 szValueExp, dwCountExp);</span><br><span>                 if (dwCountExpRe=
sult =3D=3D 0)</span><br><span>                 {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                    DWORD dwError =3D GetLast=
Error();</span><br><span>                     msg(M_NONFATAL | M_ERRNO, &qu=
ot;%s: expanding \&quot;%ls\&quot; registry value failed&quot;,</span><br><=
span>                         __FUNCTION__, szName);</span><br><span>      =
               free(szValueExp);</span><br><span>                     free(=
szValue);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
        return dwResult;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                    return (LSTATUS)dwError;</span><br><span>         =
        }</span><br><span>                 else if (dwCountExpResult &lt;=
=3D dwCountExp)</span><br><span>                 {</span><br><span>@@ -511,=
8 +507,6 @@</span><br><span> get_net_adapter_guid(_In_ HDEVINFO hDeviceInfo=
Set, _In_ PSP_DEVINFO_DATA pDeviceInfoData,</span><br><span>               =
       _In_ int iNumAttempts, _Out_ LPGUID pguidAdapter)</span><br><span> {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    DWORD dwResult =
=3D ERROR_BAD_ARGUMENTS;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-</span><br><span>     if (pguidAdapter =3D=3D NULL || iNumAttempts &lt; =
1)</span><br><span>     {</span><br><span>         return ERROR_BAD_ARGUMEN=
TS;</span><br><span>@@ -523,48 +517,49 @@</span><br><span>                 =
                     DIREG_DRV, KEY_READ);</span><br><span>     if (hKey =
=3D=3D INVALID_HANDLE_VALUE)</span><br><span>     {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        dwResult =3D GetLastError();</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        DWORD dwResult =3D=
 GetLastError();</span><br><span>         msg(M_NONFATAL | M_ERRNO, &quot;%=
s: SetupDiOpenDevRegKey failed&quot;, __FUNCTION__);</span><br><span>      =
   return dwResult;</span><br><span>     }</span><br><span> </span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    LSTATUS lResult =3D ERROR_BAD_=
ARGUMENTS;</span><br><span>     while (iNumAttempts &gt; 0)</span><br><span=
>     {</span><br><span>         /* Query the NetCfgInstanceId value=2E Usi=
ng get_reg_string() right on might clutter the</span><br><span>          * =
output with error messages while the registry is still being populated=2E *=
/</span><br><span>         LPWSTR szCfgGuidString =3D NULL;</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        dwResult =3D RegQueryValueEx(=
hKey, L&quot;NetCfgInstanceId&quot;, NULL, NULL, NULL, NULL);</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        if (dwResult !=3D ERROR_SUC=
CESS)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        lResul=
t =3D RegQueryValueEx(hKey, L&quot;NetCfgInstanceId&quot;, NULL, NULL, NULL=
, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if =
(lResult !=3D ERROR_SUCCESS)</span><br><span>         {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            if (dwResult =3D=3D ERROR_FIL=
E_NOT_FOUND &amp;&amp; --iNumAttempts &gt; 0)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            if (lResult =3D=3D ERROR_FILE_NOT_FOU=
ND &amp;&amp; --iNumAttempts &gt; 0)</span><br><span>             {</span><=
br><span>                 /* Wait and retry=2E */</span><br><span>         =
        Sleep(1000);</span><br><span>                 continue;</span><br><=
span>             }</span><br><span> </span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-            SetLastError(dwResult);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            SetLastError((DWORD)lResult);=
</span><br><span>             msg(M_NONFATAL | M_ERRNO, &quot;%s: querying =
\&quot;NetCfgInstanceId\&quot; registry value failed&quot;,</span><br><span=
>                 __FUNCTION__);</span><br><span>             break;</span>=
<br><span>         }</span><br><span> </span><br><span>         /* Read the=
 NetCfgInstanceId value now=2E */</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        dwResult =3D get_reg_string(hKey, L&quot;NetCfgInstance=
Id&quot;, &amp;szCfgGuidString);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        if (dwResult !=3D ERROR_SUCCESS)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        lResult =3D get_reg_string(hKey, =
L&quot;NetCfgInstanceId&quot;, &amp;szCfgGuidString);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (lResult !=3D ERROR_SUCCESS)</=
span><br><span>         {</span><br><span>             break;</span><br><sp=
an>         }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        dwResult =3D SUCCEEDED(CLSIDFromString(szCfgGuidString, (=
LPCLSID)pguidAdapter))</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-                       ? ERROR_SUCCESS</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-                       : ERROR_INVALID_DATA;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        lResult =3D SUCCEEDED(CL=
SIDFromString(szCfgGuidString, (LPCLSID)pguidAdapter))</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                      ? ERROR_SUCCESS</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                      =
: ERROR_INVALID_DATA;</span><br><span>         free(szCfgGuidString);</span=
><br><span>         break;</span><br><span>     }</span><br><span> </span><=
br><span>     RegCloseKey(hKey);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    return dwResult;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    return (DWORD)lResult;</span><br><span> }</span><br><span> =
</span><br><span> </span><br><span>@@ -982,7 +977,7 @@</span><br><span> </s=
pan><br><span>     /* Open network adapter registry key=2E */</span><br><sp=
an>     HKEY hKey =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    dwResult =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QU=
ERY_VALUE, &amp;hKey);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    dwResult =3D (DWORD)RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KE=
Y_QUERY_VALUE, &amp;hKey);</span><br><span>     if (dwResult !=3D ERROR_SUC=
CESS)</span><br><span>     {</span><br><span>         SetLastError(dwResult=
);</span><br><span>@@ -991,7 +986,7 @@</span><br><span>     }</span><br><sp=
an> </span><br><span>     LPWSTR szOldName =3D NULL;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    dwResult =3D get_reg_string(hKey, L&quo=
t;Name&quot;, &amp;szOldName);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    dwResult =3D (DWORD)get_reg_string(hKey, L&quot;Name&quot;, =
&amp;szOldName);</span><br><span>     if (dwResult !=3D ERROR_SUCCESS)</spa=
n><br><span>     {</span><br><span>         SetLastError(dwResult);</span><=
br><span>@@ -1149,7 +1144,7 @@</span><br><span> </span><br><span>         /=
* Open network adapter registry key=2E */</span><br><span>         HKEY hKe=
y =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        dw=
Result =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &amp;hKe=
y);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        dwResult=
 =3D (DWORD)RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &amp;hK=
ey);</span><br><span>         if (dwResult !=3D ERROR_SUCCESS)</span><br><s=
pan>         {</span><br><span>             SetLastError(dwResult);</span><=
br><span>@@ -1159,7 +1154,7 @@</span><br><span> </span><br><span>         /=
* Read adapter name=2E */</span><br><span>         LPWSTR szName =3D NULL;<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        dwResult =3D g=
et_reg_string(hKey, L&quot;Name&quot;, &amp;szName);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        dwResult =3D (DWORD)get_reg_strin=
g(hKey, L&quot;Name&quot;, &amp;szName);</span><br><span>         if (dwRes=
ult !=3D ERROR_SUCCESS)</span><br><span>         {</span><br><span>        =
     SetLastError(dwResult);</span><br><span>@@ -1214,10 +1209,6 @@</span><=
br><span>     return dwResult;</span><br><span> }</span><br><span> </span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defi=
ned(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma=
 GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#e=
ndif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>=
 void</span><br><span> tap_free_adapter_list(_In_ struct tap_adapter_node *=
pAdapterList)</span><br><span> {</span><br></pre><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail">change 238=
1</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"d=
isplay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> G=
errit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: =
I473c876cecffb4d057f6ffb23e50c3274de95989 </div>
<div style=3D"display:none=
"> Gerrit-Change-Number: 2381 </div>
<div style=3D"display:none"> Gerrit-Pa=
tchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenhe=
ld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Eso=
urceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--nLRwmZXnBZI=--


--===============2094007275845320437==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2094007275845320437==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2094007275845320437==--

