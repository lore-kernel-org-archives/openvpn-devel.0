Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE12606A6BE
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iV5ar/WW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=M8YfBnRi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Tku4lGRv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QDmi1p/b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mnfz+FkbSnZLEosZKzK7FXE9sIAVNIA4ISyKDOok2m8=; b=iV5ar/WWeDe8rCReDOaUwiqC3Z
	wo2EfV9o1lgvMHyzzPUPnMWPN54+ORhfGzvzqGyvWogWZWcvIgA89NWSbeDcu4JAwyTy0doNooe4N
	3Qq/qX7Z5KSL+L0WM/lQCabK7SGNez2vTN7JiAg8449jLUGhkJ9jNvFSzKQC3Pg7Z6dA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYg0G-000000001pY-1yV2;
	Wed, 02 Dec 2026 08:47:52 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYg0E-000000001pK-3nm2
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:47:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ybG3sEWXmzkNzG3Y6z3k6eQcVdT6Xvb0ozvb93+V6vU=; b=M8YfBnRiKJvU9cMrqUi73l5Rhm
 R4+4v6JAHQPk684L8i0YzInWQpO8QubEsUIvG1ZjsQ3kVJxDHN2Hj5vOJ76UGhV7a1XVwCf5kkcWy
 MWPtwc1V5pF6jQ8LiBZ8yansTM+/ATSIY+uQpMZ39ytoLUt1S2W4bJm4sVk8pxh55NZA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ybG3sEWXmzkNzG3Y6z3k6eQcVdT6Xvb0ozvb93+V6vU=; b=Tku4lGRvvio6USwnxkxN4iic0C
 n73VSAquot2LcScwFd4/UzvI5H91ZXUKEvx/XX4hBjXO8JbeGXOkpP+rm5fFexwd7Nsq0v+6+01u/
 tcKL60TAMIBlybfAzKwfu8v//0zMqPbwXSvo/e+bSCobjex63dKEOBX2XFhOS05xFdic=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYg0D-000000001RH-18LD for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:47:50 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso121733575e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 00:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796201263; x=1796806063; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ybG3sEWXmzkNzG3Y6z3k6eQcVdT6Xvb0ozvb93+V6vU=;
 b=QDmi1p/bTNqb/VDF9+s7IRramwCZ//8fs5yzBgfo6zCk5v+Nbtdo4wOVlpixkjobL4
 DJ33ibU4TBpT2gbjehKHXkoHY/AbV+Ko/K1CtxtcQfvaV/HKQQOd00yxPhO8OFWsf29T
 ljDJKTMKrOAEnDZLDqxB8ylxwnRjTGMYwI3JnPCWipWO5lPqWDspgTTcSB17UddgJHb/
 wb1KDTN7t+wHpGDJ2M4D9+3hj+wU0SQr9oHaaZJVdYtVRBRNiDIIULk/viNEYOksrjdq
 IVc5U1R2Qo6jzhUDPhKrNLeA61tzPIV7zL0wrbTOEzxSP4M8GVvwfcDIFgzTfDr5DiNc
 GzxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796201263; x=1796806063;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ybG3sEWXmzkNzG3Y6z3k6eQcVdT6Xvb0ozvb93+V6vU=;
 b=vArwqkhTscGwocy/zA1k+ajZrp+BfRM7CXM0NEg+MedgzCphw+mQ65QwPOdMQREfih
 h2lhKn7w5CeWm8o0hWQtxHHidr2EjGJBLK2xZv78FTkzHP1qPlI+Zvuih/UngiNud4sW
 lvXgNyUVVQ1M9gf36wQ5TMuW51SQWbFb+5o6cgfKm+UZoMUvgVdj5FSPyrLrA3cfNfWR
 mKsclCjW2CQjNTKLGDkaIuYg32Jt8kHSWgSLG63dSZM8kKwE+shlWZWv0DcL2Hl1WlX6
 R2kT751SoDLm46FTXBX29UZ/GG85pKWQscV2sfvLAqS1T0gj1JFw3cVYz6gzPM8tesF1
 AEuA==
X-Forwarded-Encrypted: i=1;
 AL+hErFb3PTyhxwMAyTV6Lk9lJpuxthwi9NUKzia7NZLb5mANdhc3J6rtWu+RGjiEJQMRUtRvBnxOa6UUi9CcOI5@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/9d1ycL1vulrg8FjQBP2F36V4yWRrU7ZextgmpAGI1x9QBClej
 EbBpmaZLTEwDizsgkvYowvT/tomCB3kA0k6OWLu4SJnHHqDIVX+o0s1JdVFsDWCLk2RiRsk592d
 pDsoWkAby/Ptc9p2F0XAnIqOZjSFATjQpXaInl+V8mbQOHpCIU2GfXQs0/GCPeb3URm25
X-Gm-Gg: AZFdTZcW2cwjzIXmptkyz+0pJI+Y8DpLZmSfx0yjehP1XGVxnA72URGzoaQx/PJZG+j
 aRILCi7kc4j+j3hhfF/vqvA/WfAVIiSwt1YEiZrRrnMovbTj3ufAk6QuK/X2NxXPnkAsK1XfTQJ
 yBDaN7mQ9AldrqHjQ4DPa0D4Iaw0pdmGjJmYdmYkl4n6bgt+JByhNB8dbSUmQQOfZw9sOjBRAMM
 dO8nibr9gekkbtL4RulIf4qhZRRo1vx1+TbdeWeMQ0dkgg2ibV2JXR+o4rIK5NnQ8WKcd32AOuu
 /EoKlAS5RF6zTw58ll8iLq1Fe/hhhPKRRbSfDohM8d7Gh7WdQJVtXF1Li2SW4v9s655mdZASbpC
 utc94bxilwfJpDR4/RrgtIPTLU8p81HZRpkHvaK9n/YKkmddsANvYe22nihxBzqFihMFw/VJeGx
 4T/yDz4IgITq8mZsVimjnqMlg258qg05Lp+rWSpT1C6aHgv6FdpH7bxZU4W7tqH2qPA/napyptr
 l3Pu85GHPhm3Q9Y7GOK0yeaUHoGKLSdjj6oBcqU1bXg+aN+mSUPeq/pmbCJ/y4ks3ClXMLU3ooj
 4+UF3kRfoQIP312Ce29udZoVQAQf+51OTXySdrylVT/05ioAqU4x1zJwicQAbuea4xBadXtIGHQ
 gciVOhIMkQ8Vl2gztQGWZbFpdEaEccsrSND5h7Lah/VLnxVpVpbbfyqdUcmuVuMuVQPEXOSEFQa
 ofKmto+Era9iE0zA==
X-Received: by 2002:a05:600c:870b:b0:4bb:c3b3:13c3 with SMTP id
 5b1f17b1804b1-4bbc3b31449mr176208815e9.32.1796201262482; 
 Wed, 02 Dec 2026 00:47:42 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88442693sm993843715e9.1.2026.12.02.00.47.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:47:42 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 08:47:41 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I473c876cecffb4d057f6ffb23e50c3274de95989
X-Gerrit-Change-Number: 2381
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2381?usp=email>
X-Gerrit-Commit: 44330a0090423260695fac444b35fc7791a8d210
In-Reply-To: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
References: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkk0NzNjODc2Y2VjZmZiNGQwNTdmNmZmYjIzZTUwYzMyNzRkZTk1OTg5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2724671dfd508cd30360c4d65956dd3dda61d9a1-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYg0D-000000001RH-18LD
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tapctl: Fix sign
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============9113299118291983673=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9113299118291983673==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="sd5KEmpNjfs="; charset=UTF-8

--sd5KEmpNjfs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2381?usp=3Demail )

Change subject: tapctl: Fix sign conversion=
 warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

t=
apctl: Fix sign conversion warnings

- Mostly related to the annoying LSTAT=
US return
  value of Reg* functions=2E
- Fixes one actual bug where get_reg=
_string could
  return ERROR_SUCCESS when ExpandEnvironmentStrings
  failed=
=2E But not sure how to trigger that=2E

Change-Id: I473c876cecffb4d057f6ff=
b23e50c3274de95989
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Eco=
m>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2381
Message-Id: <20261201203811=2E4743-1-=
gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-deve=
l@lists=2Esourceforge=2Enet/msg42324=2Ehtml
Signed-off-by: Gert Doering <ge=
rt@greenie=2Emuc=2Ede>
---
M src/tapctl/tap=2Ec
1 file changed, 7 insertion=
s(+), 15 deletions(-)




diff --git a/src/tapctl/tap=2Ec b/src/tapctl/tap=
=2Ec
index 672bd2d=2E=2E5aac7ff 100644
--- a/src/tapctl/tap=2Ec
+++ b/src/t=
apctl/tap=2Ec
@@ -102,11 +102,6 @@
 }
 #endif
 
-#if defined(__GNUC__) || d=
efined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic igno=
red "-Wsign-conversion"
-#endif
-
 /**
  * Returns length of string of stri=
ngs
  *
@@ -121,7 +116,7 @@
     for (s =3D szz; s[0]; s +=3D wcslen(s) + 1=
)
     {
     }
-    return s - szz;
+    return (size_t)(s - szz);
 }
 
 
=
@@ -391,7 +386,7 @@
     }
 
     DWORD dwValueType =3D REG_NONE, dwSize =
=3D 0;
-    DWORD dwResult =3D RegQueryValueEx(hKey, szName, NULL, &dwValue=
Type, NULL, &dwSize);
+    DWORD dwResult =3D (DWORD)RegQueryValueEx(hKey, =
szName, NULL, &dwValueType, NULL, &dwSize);
     if (dwResult !=3D ERROR_SU=
CCESS)
     {
         /* MSDN does not mention RegQueryValueEx() to set Ge=
tLastError()=2E But
@@ -415,7 +410,7 @@
                 return ERROR_OUTOF=
MEMORY;
             }
 
-            dwResult =3D RegQueryValueEx(hKey, sz=
Name, NULL, NULL, (LPBYTE)szValue, &dwSize);
+            dwResult =3D (DWO=
RD)RegQueryValueEx(hKey, szName, NULL, NULL, (LPBYTE)szValue, &dwSize);
   =
          if (dwResult !=3D ERROR_SUCCESS)
             {
                 =
SetLastError(dwResult);
@@ -441,6 +436,7 @@
                 DWORD dwCountE=
xpResult =3D ExpandEnvironmentStrings(szValue, szValueExp, dwCountExp);
   =
              if (dwCountExpResult =3D=3D 0)
                 {
+          =
          dwResult =3D GetLastError();
                     msg(M_NONFATAL =
| M_ERRNO, "%s: expanding \"%ls\" registry value failed",
                 =
        __FUNCTION__, szName);
                     free(szValueExp);
@@ -5=
33,7 +529,7 @@
         /* Query the NetCfgInstanceId value=2E Using get_re=
g_string() right on might clutter the
          * output with error message=
s while the registry is still being populated=2E */
         LPWSTR szCfgGu=
idString =3D NULL;
-        dwResult =3D RegQueryValueEx(hKey, L"NetCfgInst=
anceId", NULL, NULL, NULL, NULL);
+        dwResult =3D (DWORD)RegQueryValu=
eEx(hKey, L"NetCfgInstanceId", NULL, NULL, NULL, NULL);
         if (dwResu=
lt !=3D ERROR_SUCCESS)
         {
             if (dwResult =3D=3D ERROR_FI=
LE_NOT_FOUND && --iNumAttempts > 0)
@@ -953,7 +949,7 @@
 
     /* Open netw=
ork adapter registry key=2E */
     HKEY hKey =3D NULL;
-    dwResult =3D R=
egOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE, &hKey);
+    =
dwResult =3D (DWORD)RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY=
_VALUE, &hKey);
     if (dwResult !=3D ERROR_SUCCESS)
     {
         SetLa=
stError(dwResult);
@@ -1120,7 +1116,7 @@
 
         /* Open network adapter=
 registry key=2E */
         HKEY hKey =3D NULL;
-        dwResult =3D RegO=
penKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &hKey);
+        dwResu=
lt =3D (DWORD)RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &hKey=
);
         if (dwResult !=3D ERROR_SUCCESS)
         {
             SetLas=
tError(dwResult);
@@ -1185,10 +1181,6 @@
     return dwResult;
 }
 
-#if de=
fined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-=

 void
 tap_free_adapter_list(_In_ struct tap_adapter_node *pAdapterList)
 =
{

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerri=
t-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I473c876cecffb4d=
057f6ffb23e50c3274de95989
Gerrit-Change-Number: 2381
Gerrit-PatchSet: 3
Ger=
rit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocar=
u <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Es=
ourceforge=2Enet>

--sd5KEmpNjfs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2381?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">tapctl: Fix sign conversion warnin=
gs<br><br>- Mostly related to the annoying LSTATUS return<br>  value of Reg=
* functions=2E<br>- Fixes one actual bug where get_reg_string could<br>  re=
turn ERROR_SUCCESS when ExpandEnvironmentStrings<br>  failed=2E But not sur=
e how to trigger that=2E<br><br>Change-Id: I473c876cecffb4d057f6ffb23e50c32=
74de95989<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&g=
t;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL=
: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381<br>Message-Id: &lt;202612=
01203811=2E4743-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-ar=
chive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42324=2Ehtml<br>Sign=
ed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/tap=
ctl/tap=2Ec<br>1 file changed, 7 insertions(+), 15 deletions(-)<br><br></pr=
e>
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
<span>diff --git a/src/tapctl/tap=2Ec b/src/tapctl/tap=2Ec</span><br><span>=
index 672bd2d=2E=2E5aac7ff 100644</span><br><span>--- a/src/tapctl/tap=2Ec<=
/span><br><span>+++ b/src/tapctl/tap=2Ec</span><br><span>@@ -102,11 +102,6 =
@@</span><br><span> }</span><br><span> #endif</span><br><span> </span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(=
__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC=
 diagnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#prag=
ma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-</span><br><span> /**</span><br><span>  * Returns length=
 of string of strings</span><br><span>  *</span><br><span>@@ -121,7 +116,7 =
@@</span><br><span>     for (s =3D szz; s[0]; s +=3D wcslen(s) + 1)</span><=
br><span>     {</span><br><span>     }</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    return s - szz;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    return (size_t)(s - szz);</span><br><span> }</span><br=
><span> </span><br><span> </span><br><span>@@ -391,7 +386,7 @@</span><br><s=
pan>     }</span><br><span> </span><br><span>     DWORD dwValueType =3D REG=
_NONE, dwSize =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   DWORD dwResult =3D RegQueryValueEx(hKey, szName, NULL, &amp;dwValueType,=
 NULL, &amp;dwSize);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    DWORD dwResult =3D (DWORD)RegQueryValueEx(hKey, szName, NULL, &amp;dwV=
alueType, NULL, &amp;dwSize);</span><br><span>     if (dwResult !=3D ERROR_=
SUCCESS)</span><br><span>     {</span><br><span>         /* MSDN does not m=
ention RegQueryValueEx() to set GetLastError()=2E But</span><br><span>@@ -4=
15,7 +410,7 @@</span><br><span>                 return ERROR_OUTOFMEMORY;</=
span><br><span>             }</span><br><span> </span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-            dwResult =3D RegQueryValueEx(hKey, sz=
Name, NULL, NULL, (LPBYTE)szValue, &amp;dwSize);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            dwResult =3D (DWORD)RegQueryValueE=
x(hKey, szName, NULL, NULL, (LPBYTE)szValue, &amp;dwSize);</span><br><span>=
             if (dwResult !=3D ERROR_SUCCESS)</span><br><span>             =
{</span><br><span>                 SetLastError(dwResult);</span><br><span>=
@@ -441,6 +436,7 @@</span><br><span>                 DWORD dwCountExpResult=
 =3D ExpandEnvironmentStrings(szValue, szValueExp, dwCountExp);</span><br><=
span>                 if (dwCountExpResult =3D=3D 0)</span><br><span>      =
           {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
             dwResult =3D GetLastError();</span><br><span>                 =
    msg(M_NONFATAL | M_ERRNO, &quot;%s: expanding \&quot;%ls\&quot; registr=
y value failed&quot;,</span><br><span>                         __FUNCTION__=
, szName);</span><br><span>                     free(szValueExp);</span><br=
><span>@@ -533,7 +529,7 @@</span><br><span>         /* Query the NetCfgInst=
anceId value=2E Using get_reg_string() right on might clutter the</span><br=
><span>          * output with error messages while the registry is still b=
eing populated=2E */</span><br><span>         LPWSTR szCfgGuidString =3D NU=
LL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        dwResult =
=3D RegQueryValueEx(hKey, L&quot;NetCfgInstanceId&quot;, NULL, NULL, NULL, =
NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        dwRes=
ult =3D (DWORD)RegQueryValueEx(hKey, L&quot;NetCfgInstanceId&quot;, NULL, N=
ULL, NULL, NULL);</span><br><span>         if (dwResult !=3D ERROR_SUCCESS)=
</span><br><span>         {</span><br><span>             if (dwResult =3D=
=3D ERROR_FILE_NOT_FOUND &amp;&amp; --iNumAttempts &gt; 0)</span><br><span>=
@@ -953,7 +949,7 @@</span><br><span> </span><br><span>     /* Open network =
adapter registry key=2E */</span><br><span>     HKEY hKey =3D NULL;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    dwResult =3D RegOpenKeyEx=
(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE, &amp;hKey);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    dwResult =3D (DWORD)RegOpenK=
eyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE, &amp;hKey);</span><b=
r><span>     if (dwResult !=3D ERROR_SUCCESS)</span><br><span>     {</span>=
<br><span>         SetLastError(dwResult);</span><br><span>@@ -1120,7 +1116=
,7 @@</span><br><span> </span><br><span>         /* Open network adapter re=
gistry key=2E */</span><br><span>         HKEY hKey =3D NULL;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        dwResult =3D RegOpenKeyEx(H=
KEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &amp;hKey);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        dwResult =3D (DWORD)RegOpenKeyEx(=
HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &amp;hKey);</span><br><span>    =
     if (dwResult !=3D ERROR_SUCCESS)</span><br><span>         {</span><br>=
<span>             SetLastError(dwResult);</span><br><span>@@ -1185,10 +118=
1,6 @@</span><br><span>     return dwResult;</span><br><span> }</span><br><=
span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__G=
NUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</s=
pan><br><span> void</span><br><span> tap_free_adapter_list(_In_ struct tap_=
adapter_node *pAdapterList)</span><br><span> {</span><br></pre><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demai=
l">change 2381</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2381?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div =
style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displa=
y:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-C=
hange-Id: I473c876cecffb4d057f6ffb23e50c3274de95989 </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Number: 2381 </div>
<div style=3D"display:none">=
 Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;r=
azvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: ope=
nvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body><=
/html>
--sd5KEmpNjfs=--


--===============9113299118291983673==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9113299118291983673==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9113299118291983673==--

