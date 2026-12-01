Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD8F606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Is+oSkRr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iORDd7Ek;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RFlJ5sxi;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dBVd/Ate
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O6i4ATvuIiT2OSpeM1dwr1Y+XvDH+ILffCFOrofnw1M=; b=Is+oSkRrl18EwUHnK7+ck91GKu
	O/gxI4EZSaTHeqdFS31+g+Ggw1rr77rVmUbbRU38pBeQAg/5VgQwltjTtETWCCm110kw/l3uxJ9CS
	wA35BMKdNGabnOpT7BDmOT+md8eEbmPyioCcHlbbbVy7CRpfM0K57rICBNojMsQNaSs4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYR3t-000000007JL-3vkM;
	Tue, 01 Dec 2026 16:50:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYR3P-000000007Iv-2fCD
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 16:50:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kVYZtD4TNUEqUSLKa5RVL+XLi6yFNJDIV9psOg0ItH8=; b=iORDd7Ekc73flv8VuLto+3xwuy
 oO0Q4SZeU4/Tv5vS2Oz98hqg/AuwR0pEYyBFQWO1XSWxw1pPW+OCV1p1BsCE0rUu0qxUUjtPTdt2D
 IRlqlHI3tnCKmkf9yABBB8ZDTKkJJarI1Mnm1iktap8f1/jPVOKDlPdVZN2kI+f0Mdsg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kVYZtD4TNUEqUSLKa5RVL+XLi6yFNJDIV9psOg0ItH8=; b=RFlJ5sxiG+CyVuR1yxgoamAUnd
 rRsHDYePmS81lXeWZ9p0kQA2sK828u4ERGsXQtgk0pu1ruXCbusuLKcLJhS2lZPU4+tMDhZDNONnN
 PoB9Hq/sPGL0EdZ/PcNFPKu64F0ZI9I8lpXthxeKY11+MZ9uB+oMFG2kAKF2+M9ngwPk=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYR3N-0000000035U-3K5N for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 16:50:07 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso121468065e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 08:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796143799; x=1796748599; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kVYZtD4TNUEqUSLKa5RVL+XLi6yFNJDIV9psOg0ItH8=;
 b=dBVd/Ate+DbTzxpd+ShttKbBGv9/o6wsJ+jGD0WtHpVjRDkm/Lo259Ln3yjiLuMcbM
 eTjZqIHgEGSjHWe1vNVKz7W7BxqsMHdcTY+17IBIFXmeg2SZMJXzzsylRBJ+Y1G5kqg8
 pjBCwdHWcY8Ss/a8jaZhgseyV46dtiw7i6l4VGaPv4DJRzPek+GKrNjA/FL0FHooMRJM
 i7/29Fdq2k+P0dnQ0aRuBjNoBAJJn6dR2Ufij6Z7//5nxw5qCSHrhMJB6F9rpbtVePxX
 mvVpH2Kk7mCvu/ybazseja+nJuNA7mYvie0lKQSY2sat15SAecE0eSl2rBizNg8ATGnq
 Xd8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796143799; x=1796748599;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=kVYZtD4TNUEqUSLKa5RVL+XLi6yFNJDIV9psOg0ItH8=;
 b=mJtaNOhVQ9KcID//c0UzfERkPVbB4J5OwwRVK2oKCydW0pLOH10kp7adEeAq/+Q4Pq
 +C1vy+Rj7UPU1iwZ0bwHkogG5/ZVB4iD9dS+noWI8hJlVGihBues7Qm5xBmhWv/2aVBt
 +79A9iIbGs3bnl0vkYMmAprRDVhnXTdLy12+pakXBsYCxlcYxCNe9FNPUsDqM03/ZR8q
 2fsqt8swkI2Bkijop6LlpGMBgJ4/ebjQTkHpIhOqDGYwD7XoM5FBn0NL2XsmoEPAHJC/
 3+V50rBm4cR7YMHxLiH4YvHTq0WIYDRPiHzhPoUsrLm84oCgBefioG8ezt2pzS7sDzbi
 SsbA==
X-Gm-Message-State: APuU4Z8PKc0N9x51fEulBK6nH2RxX3N+J2fSJVlEcELTjWI5p0tIrJi4
 Dw/xK47WFY/2u9mWkv73eInID/LXg2Dob7i8HM4GYD3aC7iGYdB6itiMq6kjdJwAtKTKEiw9vbo
 mkUqGJc6JpsPBRXr/vAFEUANl1jjrE1/3gDcaZe3OwWClRnn8kVtK3ZKIvu1dgThwD7We
X-Gm-Gg: AZFdTZdyr3EBRiszkfD8YDMwJ/HUpXTiDsEiJocmTPvutKF70RJcu1vnF5rM+e9zkf1
 Ijeu5NrZJ6ovRBx1m6l3E8T+af1H7pz7rvGFpI7QlfHuzQhDEeZqA0kJJ3qBGRzr0Y49z0RpDiZ
 u74Bxk+t/UsvAesSDTXb19ZuztHRwCRFbiBQJ04mI6kU1EMTUnn1URw1Okya90n01VmtpQ5kJqa
 F/PBBYcHw7a8ndQz7yoiUWm3201ffWpKGb0C88RI/H3o10Bl6skMGAtnjpSAOG+b8P26jH+NSGs
 jYfCQpR12zATEFbjECjPy8SR4YgCqygYAtgiaFoEtZJc4jRgbGnD0hslWX5zxTtd/q+yYbmfRZB
 szwEda51ridcKhzQK+Q6CrdHrkffqTSu+BfVMNqlEjsR+x5N0I+Jrzk0b0uSeMHFAYfWQY+dzDV
 2eCLWBePFc0fi02kWR8Ng45p3TPSFvLSEmRVt8BESn4lMYlXKfQhF8YJszuziCSxI3GNHwmccov
 BoSuIg8oLu2HN/z2/5bVVxjhS3GrJWK2JLGQ7kEKjAKqRccZYeuSCiFtkuND6X712JcEj2PqIaD
 R8HG/8TtEvOLUnQw9X+p7e9RlwscdLR1IAEFfKrlUyn4Ky8EUTnOtdVYk4EMCSl73yc0I0L0WTX
 gf8//+20geRog2z6Zv0wic+wYv8vb1dkj6kNjmIytew7yyQm6fg9F5yMAyK0gYn1WdRwhXEWqkg
 Ob8wcUk+gQmVRptQ==
X-Received: by 2002:a05:600c:3ba4:b0:4ba:493b:3401 with SMTP id
 5b1f17b1804b1-4bb8880abafmr901489845e9.9.1796143798959; 
 Tue, 01 Dec 2026 08:49:58 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884c3063sm974019265e9.15.2026.12.01.08.49.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:49:58 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 16:49:56 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I473c876cecffb4d057f6ffb23e50c3274de95989
X-Gerrit-Change-Number: 2381
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2381?usp=email>
X-Gerrit-Commit: cee47b0a2255336e6cb6f938ce093fe4f060c810
In-Reply-To: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
References: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkk0NzNjODc2Y2VjZmZiNGQwNTdmNmZmYjIzZTUwYzMyNzRkZTk1OTg5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1ca1c7bf6a65f20aab5eaae8d50f55d9d96e6313-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYR3N-0000000035U-3K5N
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
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, razvanc@mailbox.org
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6123220298228884730=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6123220298228884730==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2nSdb1CnZ5I="; charset=UTF-8

--2nSdb1CnZ5I=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

H=
ello Arne Schwabe, 

I'd like you to reexamine a change=2E Please visit

  =
  https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail

to look at t=
he new patch set (#2)=2E


Change subject: tapctl: Fix sign conversion warn=
ings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

tapctl:=
 Fix sign conversion warnings

- Mostly related to the annoying LSTATUS ret=
urn
  value of Reg* functions=2E
- Fixes one actual bug where get_reg_strin=
g could
  return ERROR_SUCCESS when ExpandEnvironmentStrings
  failed=2E Bu=
t not sure how to trigger that=2E

Change-Id: I473c876cecffb4d057f6ffb23e50=
c3274de95989
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---=

M src/tapctl/tap=2Ec
1 file changed, 7 insertions(+), 15 deletions(-)


  =
git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/81/2381/2
=

diff --git a/src/tapctl/tap=2Ec b/src/tapctl/tap=2Ec
index 672bd2d=2E=2E5a=
ac7ff 100644
--- a/src/tapctl/tap=2Ec
+++ b/src/tapctl/tap=2Ec
@@ -102,11 +=
102,6 @@
 }
 #endif
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma=
 GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#=
endif
-
 /**
  * Returns length of string of strings
  *
@@ -121,7 +116,7 @=
@
     for (s =3D szz; s[0]; s +=3D wcslen(s) + 1)
     {
     }
-    retur=
n s - szz;
+    return (size_t)(s - szz);
 }
 
 
@@ -391,7 +386,7 @@
     }=

 
     DWORD dwValueType =3D REG_NONE, dwSize =3D 0;
-    DWORD dwResult =
=3D RegQueryValueEx(hKey, szName, NULL, &dwValueType, NULL, &dwSize);
+    =
DWORD dwResult =3D (DWORD)RegQueryValueEx(hKey, szName, NULL, &dwValueType,=
 NULL, &dwSize);
     if (dwResult !=3D ERROR_SUCCESS)
     {
         /* M=
SDN does not mention RegQueryValueEx() to set GetLastError()=2E But
@@ -415=
,7 +410,7 @@
                 return ERROR_OUTOFMEMORY;
             }
 
- =
           dwResult =3D RegQueryValueEx(hKey, szName, NULL, NULL, (LPBYTE)s=
zValue, &dwSize);
+            dwResult =3D (DWORD)RegQueryValueEx(hKey, sz=
Name, NULL, NULL, (LPBYTE)szValue, &dwSize);
             if (dwResult !=3D=
 ERROR_SUCCESS)
             {
                 SetLastError(dwResult);
@@ =
-441,6 +436,7 @@
                 DWORD dwCountExpResult =3D ExpandEnvironm=
entStrings(szValue, szValueExp, dwCountExp);
                 if (dwCountEx=
pResult =3D=3D 0)
                 {
+                    dwResult =3D GetL=
astError();
                     msg(M_NONFATAL | M_ERRNO, "%s: expanding \=
"%ls\" registry value failed",
                         __FUNCTION__, szNam=
e);
                     free(szValueExp);
@@ -533,7 +529,7 @@
         /* =
Query the NetCfgInstanceId value=2E Using get_reg_string() right on might c=
lutter the
          * output with error messages while the registry is sti=
ll being populated=2E */
         LPWSTR szCfgGuidString =3D NULL;
-       =
 dwResult =3D RegQueryValueEx(hKey, L"NetCfgInstanceId", NULL, NULL, NULL, =
NULL);
+        dwResult =3D (DWORD)RegQueryValueEx(hKey, L"NetCfgInstanceI=
d", NULL, NULL, NULL, NULL);
         if (dwResult !=3D ERROR_SUCCESS)
    =
     {
             if (dwResult =3D=3D ERROR_FILE_NOT_FOUND && --iNumAttem=
pts > 0)
@@ -953,7 +949,7 @@
 
     /* Open network adapter registry key=2E=
 */
     HKEY hKey =3D NULL;
-    dwResult =3D RegOpenKeyEx(HKEY_LOCAL_MACH=
INE, szRegKey, 0, KEY_QUERY_VALUE, &hKey);
+    dwResult =3D (DWORD)RegOpen=
KeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE, &hKey);
     if (dw=
Result !=3D ERROR_SUCCESS)
     {
         SetLastError(dwResult);
@@ -1120=
,7 +1116,7 @@
 
         /* Open network adapter registry key=2E */
       =
  HKEY hKey =3D NULL;
-        dwResult =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE=
, szRegKey, 0, KEY_READ, &hKey);
+        dwResult =3D (DWORD)RegOpenKeyEx(=
HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &hKey);
         if (dwResult !=
=3D ERROR_SUCCESS)
         {
             SetLastError(dwResult);
@@ -1185=
,10 +1181,6 @@
     return dwResult;
 }
 
-#if defined(__GNUC__) || defined=
(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 void
 tap_free_adapter_l=
ist(_In_ struct tap_adapter_node *pAdapterList)
 {

-- 
To view, visit http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail
To unsubscribe, or =
for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerr=
it-Branch: master
Gerrit-Change-Id: I473c876cecffb4d057f6ffb23e50c3274de959=
89
Gerrit-Change-Number: 2381
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichte=
nheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>
Gerrit-CC: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ger=
rit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atte=
ntion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Li=
chtenheld <frank@lichtenheld=2Ecom>

--2nSdb1CnZ5I=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Frank Lich=
tenheld <strong>uploaded patch set #2</strong> to this change=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail">View Ch=
ange</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;">tapctl: Fix sign conversion warnings<br><br>- Mos=
tly related to the annoying LSTATUS return<br>  value of Reg* functions=2E<=
br>- Fixes one actual bug where get_reg_string could<br>  return ERROR_SUCC=
ESS when ExpandEnvironmentStrings<br>  failed=2E But not sure how to trigge=
r that=2E<br><br>Change-Id: I473c876cecffb4d057f6ffb23e50c3274de95989<br>Si=
gned-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M =
src/tapctl/tap=2Ec<br>1 file changed, 7 insertions(+), 15 deletions(-)<br><=
br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; w=
hite-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn =
refs/changes/81/2381/2</pre><pre style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;"><span>diff --git a/src/tapctl/tap=2Ec b/src/tapctl=
/tap=2Ec</span><br><span>index 672bd2d=2E=2E5aac7ff 100644</span><br><span>=
--- a/src/tapctl/tap=2Ec</span><br><span>+++ b/src/tapctl/tap=2Ec</span><br=
><span>@@ -102,11 +102,6 @@</span><br><span> }</span><br><span> #endif</spa=
n><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defi=
ned(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-#pragma GCC diagnostic push</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&=
quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /**</span><br=
><span>  * Returns length of string of strings</span><br><span>  *</span><b=
r><span>@@ -121,7 +116,7 @@</span><br><span>     for (s =3D szz; s[0]; s +=
=3D wcslen(s) + 1)</span><br><span>     {</span><br><span>     }</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    return s - szz;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    return (size_t)(s - szz);</s=
pan><br><span> }</span><br><span> </span><br><span> </span><br><span>@@ -39=
1,7 +386,7 @@</span><br><span>     }</span><br><span> </span><br><span>    =
 DWORD dwValueType =3D REG_NONE, dwSize =3D 0;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    DWORD dwResult =3D RegQueryValueEx(hKey, szNam=
e, NULL, &amp;dwValueType, NULL, &amp;dwSize);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    DWORD dwResult =3D (DWORD)RegQueryValueEx(hK=
ey, szName, NULL, &amp;dwValueType, NULL, &amp;dwSize);</span><br><span>   =
  if (dwResult !=3D ERROR_SUCCESS)</span><br><span>     {</span><br><span> =
        /* MSDN does not mention RegQueryValueEx() to set GetLastError()=2E=
 But</span><br><span>@@ -415,7 +410,7 @@</span><br><span>                 r=
eturn ERROR_OUTOFMEMORY;</span><br><span>             }</span><br><span> </=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-            dwResult =
=3D RegQueryValueEx(hKey, szName, NULL, NULL, (LPBYTE)szValue, &amp;dwSize)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            dwResu=
lt =3D (DWORD)RegQueryValueEx(hKey, szName, NULL, NULL, (LPBYTE)szValue, &a=
mp;dwSize);</span><br><span>             if (dwResult !=3D ERROR_SUCCESS)</=
span><br><span>             {</span><br><span>                 SetLastError=
(dwResult);</span><br><span>@@ -441,6 +436,7 @@</span><br><span>           =
      DWORD dwCountExpResult =3D ExpandEnvironmentStrings(szValue, szValueE=
xp, dwCountExp);</span><br><span>                 if (dwCountExpResult =3D=
=3D 0)</span><br><span>                 {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                    dwResult =3D GetLastError();</spa=
n><br><span>                     msg(M_NONFATAL | M_ERRNO, &quot;%s: expand=
ing \&quot;%ls\&quot; registry value failed&quot;,</span><br><span>        =
                 __FUNCTION__, szName);</span><br><span>                   =
  free(szValueExp);</span><br><span>@@ -533,7 +529,7 @@</span><br><span>   =
      /* Query the NetCfgInstanceId value=2E Using get_reg_string() right o=
n might clutter the</span><br><span>          * output with error messages =
while the registry is still being populated=2E */</span><br><span>         =
LPWSTR szCfgGuidString =3D NULL;</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        dwResult =3D RegQueryValueEx(hKey, L&quot;NetCfgInstance=
Id&quot;, NULL, NULL, NULL, NULL);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        dwResult =3D (DWORD)RegQueryValueEx(hKey, L&quot;Net=
CfgInstanceId&quot;, NULL, NULL, NULL, NULL);</span><br><span>         if (=
dwResult !=3D ERROR_SUCCESS)</span><br><span>         {</span><br><span>   =
          if (dwResult =3D=3D ERROR_FILE_NOT_FOUND &amp;&amp; --iNumAttempt=
s &gt; 0)</span><br><span>@@ -953,7 +949,7 @@</span><br><span> </span><br><=
span>     /* Open network adapter registry key=2E */</span><br><span>     H=
KEY hKey =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 dwResult =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE=
, &amp;hKey);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    dw=
Result =3D (DWORD)RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_V=
ALUE, &amp;hKey);</span><br><span>     if (dwResult !=3D ERROR_SUCCESS)</sp=
an><br><span>     {</span><br><span>         SetLastError(dwResult);</span>=
<br><span>@@ -1120,7 +1116,7 @@</span><br><span> </span><br><span>         =
/* Open network adapter registry key=2E */</span><br><span>         HKEY hK=
ey =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        d=
wResult =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &amp;hK=
ey);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        dwResul=
t =3D (DWORD)RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &amp;h=
Key);</span><br><span>         if (dwResult !=3D ERROR_SUCCESS)</span><br><=
span>         {</span><br><span>             SetLastError(dwResult);</span>=
<br><span>@@ -1185,10 +1181,6 @@</span><br><span>     return dwResult;</spa=
n><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-</span><br><span> void</span><br><span> tap_free_ada=
pter_list(_In_ struct tap_adapter_node *pAdapterList)</span><br><span> {</s=
pan><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2381?usp=3Demail">change 2381</a>=2E To unsubscribe, or for help=
 writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sche=
ma=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:=
//schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2381?usp=3Demail"/><meta itemprop=3D"name" conten=
t=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Messag=
eType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: open=
vpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Id: I473c876cecffb4d057f6ffb23e50c3274=
de95989 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2381 </di=
v>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

=
</body></html>
--2nSdb1CnZ5I=--


--===============6123220298228884730==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6123220298228884730==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6123220298228884730==--

