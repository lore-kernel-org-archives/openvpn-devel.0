Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72FD606A6B2
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hvKOXOKA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IAzArkV6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XC7s+b2h;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GxKzSwWC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nng9k8j7aN/8M7Opu/+zPg2PjO6TWOmBrGF5VL1H9Vs=; b=hvKOXOKAE6aI8Z/opMpGZ4Gw1B
	dpAwQ0I/YFZJyLIpbkdiEfHHaKfq7GZ7Ib53f3JJUCQpxxlCvphYa7lwSiAdaF11Im+WhQmMTM0Lz
	2MGNG3gukuP37w/LJ07UrhyEoNI6MIFo1KFzJ60WGWzauVfVziapp97/hgiXlXd7+bGk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYg0F-0000000074S-1sj7;
	Wed, 02 Dec 2026 08:47:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYg0E-0000000074M-2W86
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:47:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vr69ATj6GKmk5MSBXRRgy+2YTiXXaoPj/U8LNrrE3AE=; b=IAzArkV67vux5WykWEfa+SHGQi
 CoR5kTr+ubT5gP53ZJT8K/0AsKd1XHfJJDclMU1wcv4t0dZnBRPmNy+QOcgdEcsmj9VbFh1+LMMo7
 ZHRJgkgeNdFDh3onuLPy3nsNPDHpP7lmQd4R5SPEdl26LXWwY1FF3Oa+++uxn0cYnE0I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vr69ATj6GKmk5MSBXRRgy+2YTiXXaoPj/U8LNrrE3AE=; b=XC7s+b2hgLXqnv2wK8GkUYOaok
 L24orELOPqhWn/ByNRZ6l9BG7DP/asS5sMEKT32CA9AJKK+5f+ibD0Z9DJFFf1ttJ9QbWMTCzZ9gD
 6aTDaoAVO85T89k9guQAjF7c8OgK5hbyyNUWupC0R+tx3UxwgKoT4v4hMZ7EuzE+NCCk=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYg0C-000000001RC-2EkW for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:47:50 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb55cda775so77089795e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 00:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796201262; x=1796806062; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vr69ATj6GKmk5MSBXRRgy+2YTiXXaoPj/U8LNrrE3AE=;
 b=GxKzSwWCQ5XJunhDI8KwJ7PD66GCHP4QWXnD+OS27+QvOquja1LDnETHyyV5FoF0ZK
 EX1dJOFJCrE9rC3CYUHWS4hg+nt0n29Y4oJieP8alp69CiM42vq79J+CW3xVHk7NjnzV
 aMw+0Zel0vy/V4hPtEavAl7z4Bh+r0kt1fH3DFpm6sVkJvrWrYf9KI9HpA+NFhspN53Y
 SrJ8L6oSQaKSdLHbXfNHerMVKhJiomOi0UvBS1Cl+PHu7OMjpxet4BysoRS+6ofh6x1b
 sz3SMTWQ718JttktGW666RVnvYyBDvyuk7oS6oihMjkOKsPw/rIzBx79JHF3IdvlKP5U
 eVtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796201262; x=1796806062;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=vr69ATj6GKmk5MSBXRRgy+2YTiXXaoPj/U8LNrrE3AE=;
 b=MSfqrE00m5QqMI26SufS2+PG5kihuFYw5Z+WP22WWCcJTYIRgJ1xX6/CMQc5CoH/1i
 s+I4+AjWvxv4ITYqE+n55vwQBbRB503XMRpenImmMxcf0mMRiQMgLwRqLOnM3jCx0//G
 nUi9/05Ww8mUNMnn4rM9oh6p+YWyffrRhGTA7J+5XVgEWb5PguYTmuYMX9NljpJtufkP
 owJCd6iiQSSCM6WAzt7/u1lbgQgxE882oSB4/xtZ7UdKuSEo9uLLwiZGFwbjJ4ijEu3E
 u3ITbgZE2A610sxo5odcxSx2+cju9zQq43/D47L+hxC7WYOxtqf82/Rna1rOnBhKuig4
 jG8g==
X-Gm-Message-State: APuU4Z/I/3gRq5zCQ4zfAgKQqR9blOhOUqRx/HlygZrmTLwUQQf+W5xL
 MuxwYDaqphRYCVghgKHbq2vEkzfKv/Tdv+D54uVqNCqAzvIQKiY71KFJNgNjozJk8RyM6kB03x+
 GOBIrnHFhumjTcoDcPY2b/BUUCx58gAVKNgqXzcA03S8h2S6OvXFoS1a8O2Or0lYzhnXd
X-Gm-Gg: AZFdTZcNHsVce/Oi23tDn9PPspaz/0kRM5axYTc9kbBS81GhdVXMGmcj1SJaE3WZXcl
 dE91vXxd9OQuZrAhwLsRyXajY6LEvvk+Y/Te3JFvzBaImQGLoJc0kPnwjYjDgnfbYeRHyyoHiHx
 mKaGG8R3R1xtLVNsst7Fs0o9oK4Eexf6+zZh+oTExlPCU4FIhouoJPvU9wOVHhNba066qoKeIKJ
 2wAsvlcCvVhI2S2w46zR9MjLhN+eDkWRDqctNDatlDYj3gSExHFvtEKAe2C7pvraXHkgo0yURQ3
 s6e5hhSMv9nPCDadQnZLfs5MF4EgREJ3VPZwMu+kpiczVIoQBcXx8n0MMuAbiiU/7l6789UZj88
 aez5gtcbmIZrtle2xdvExZAqiD9m9u4dxq2dvFmJxLT4s/cUo3NitnacO45Cb0qgWs8D+yAlgf0
 cCJLm+NBzXE3OVUARqSYiRAeBaTtC0b7BjE+Hxb/vzY+LcJrI4YcAW9Tu3Rx4Uh5k7EIUneBmFk
 ay92O/la1Vq7TV5uNPPYb4itV2xSoPwdnzaTpV3NrzXcrIpEcdP3GuwSYYxsUitg+NaU2copORb
 I8QtYJ5V07qpdGn3rDSTNRt8cy+3Csb8AE2MM2DraFCMzIuzCcUyZ4FtJmYwxwL10ZX/h6fOLib
 HdH3ErQ7NYS3pbYK2NKJBwgdj+pmvI7UbDWqWu4bVcO2bmhd59cLeTcZLRAZ583kxRa/THSaUcZ
 Q0Z4Y6AEH6GlhTdQ==
X-Received: by 2002:a05:600c:8b6b:b0:4bb:5e8c:13bc with SMTP id
 5b1f17b1804b1-4bbba61a187mr278282145e9.7.1796201261747; 
 Wed, 02 Dec 2026 00:47:41 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm894238995e9.0.2026.12.02.00.47.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:47:41 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 08:47:40 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I473c876cecffb4d057f6ffb23e50c3274de95989
X-Gerrit-Change-Number: 2381
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2381?usp=email>
X-Gerrit-Commit: 44330a0090423260695fac444b35fc7791a8d210
In-Reply-To: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
References: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkk0NzNjODc2Y2VjZmZiNGQwNTdmNmZmYjIzZTUwYzMyNzRkZTk1OTg5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2724671dfd508cd30360c4d65956dd3dda61d9a1-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYg0C-000000001RC-2EkW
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1051241855619916811=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1051241855619916811==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="gOf8QM1essw="; charset=UTF-8

--gOf8QM1essw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
381?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: tapctl: Fix sign con=
version warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

tapctl: Fix sign conversion warnings

- Mostly related to the annoying=
 LSTATUS return
  value of Reg* functions=2E
- Fixes one actual bug where g=
et_reg_string could
  return ERROR_SUCCESS when ExpandEnvironmentStrings
  =
failed=2E But not sure how to trigger that=2E

Change-Id: I473c876cecffb4d0=
57f6ffb23e50c3274de95989
Signed-off-by: Frank Lichtenheld <frank@lichtenhel=
d=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381
Message-Id: <20261201203811=2E4=
743-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvp=
n-devel@lists=2Esourceforge=2Enet/msg42324=2Ehtml
Signed-off-by: Gert Doeri=
ng <gert@greenie=2Emuc=2Ede>
---
M src/tapctl/tap=2Ec
1 file changed, 7 ins=
ertions(+), 15 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418=
/openvpn refs/changes/81/2381/3

diff --git a/src/tapctl/tap=2Ec b/src/tapc=
tl/tap=2Ec
index 672bd2d=2E=2E5aac7ff 100644
--- a/src/tapctl/tap=2Ec
+++ b=
/src/tapctl/tap=2Ec
@@ -102,11 +102,6 @@
 }
 #endif
 
-#if defined(__GNUC__=
) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnosti=
c ignored "-Wsign-conversion"
-#endif
-
 /**
  * Returns length of string o=
f strings
  *
@@ -121,7 +116,7 @@
     for (s =3D szz; s[0]; s +=3D wcslen(=
s) + 1)
     {
     }
-    return s - szz;
+    return (size_t)(s - szz);
 =
}
 
 
@@ -391,7 +386,7 @@
     }
 
     DWORD dwValueType =3D REG_NONE, dwS=
ize =3D 0;
-    DWORD dwResult =3D RegQueryValueEx(hKey, szName, NULL, &dwV=
alueType, NULL, &dwSize);
+    DWORD dwResult =3D (DWORD)RegQueryValueEx(hK=
ey, szName, NULL, &dwValueType, NULL, &dwSize);
     if (dwResult !=3D ERRO=
R_SUCCESS)
     {
         /* MSDN does not mention RegQueryValueEx() to se=
t GetLastError()=2E But
@@ -415,7 +410,7 @@
                 return ERROR_O=
UTOFMEMORY;
             }
 
-            dwResult =3D RegQueryValueEx(hKey=
, szName, NULL, NULL, (LPBYTE)szValue, &dwSize);
+            dwResult =3D =
(DWORD)RegQueryValueEx(hKey, szName, NULL, NULL, (LPBYTE)szValue, &dwSize);=

             if (dwResult !=3D ERROR_SUCCESS)
             {
             =
    SetLastError(dwResult);
@@ -441,6 +436,7 @@
                 DWORD dwCo=
untExpResult =3D ExpandEnvironmentStrings(szValue, szValueExp, dwCountExp);=

                 if (dwCountExpResult =3D=3D 0)
                 {
+      =
              dwResult =3D GetLastError();
                     msg(M_NONFA=
TAL | M_ERRNO, "%s: expanding \"%ls\" registry value failed",
             =
            __FUNCTION__, szName);
                     free(szValueExp);
@=
@ -533,7 +529,7 @@
         /* Query the NetCfgInstanceId value=2E Using ge=
t_reg_string() right on might clutter the
          * output with error mes=
sages while the registry is still being populated=2E */
         LPWSTR szC=
fgGuidString =3D NULL;
-        dwResult =3D RegQueryValueEx(hKey, L"NetCfg=
InstanceId", NULL, NULL, NULL, NULL);
+        dwResult =3D (DWORD)RegQuery=
ValueEx(hKey, L"NetCfgInstanceId", NULL, NULL, NULL, NULL);
         if (dw=
Result !=3D ERROR_SUCCESS)
         {
             if (dwResult =3D=3D ERRO=
R_FILE_NOT_FOUND && --iNumAttempts > 0)
@@ -953,7 +949,7 @@
 
     /* Open =
network adapter registry key=2E */
     HKEY hKey =3D NULL;
-    dwResult =
=3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE, &hKey);
=
+    dwResult =3D (DWORD)RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_=
QUERY_VALUE, &hKey);
     if (dwResult !=3D ERROR_SUCCESS)
     {
         =
SetLastError(dwResult);
@@ -1120,7 +1116,7 @@
 
         /* Open network ad=
apter registry key=2E */
         HKEY hKey =3D NULL;
-        dwResult =3D=
 RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &hKey);
+        d=
wResult =3D (DWORD)RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, =
&hKey);
         if (dwResult !=3D ERROR_SUCCESS)
         {
             S=
etLastError(dwResult);
@@ -1185,10 +1181,6 @@
     return dwResult;
 }
 
-#=
if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#en=
dif
-
 void
 tap_free_adapter_list(_In_ struct tap_adapter_node *pAdapterLi=
st)
 {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchs=
et
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I473c876=
cecffb4d057f6ffb23e50c3274de95989
Gerrit-Change-Number: 2381
Gerrit-PatchSe=
t: 3
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Revie=
wer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@l=
ists=2Esourceforge=2Enet>

--gOf8QM1essw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2381?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">tapctl: Fix sign conversion warnings<br><br>- Mostly related to the ann=
oying LSTATUS return<br>  value of Reg* functions=2E<br>- Fixes one actual =
bug where get_reg_string could<br>  return ERROR_SUCCESS when ExpandEnviron=
mentStrings<br>  failed=2E But not sure how to trigger that=2E<br><br>Chang=
e-Id: I473c876cecffb4d057f6ffb23e50c3274de95989<br>Signed-off-by: Frank Lic=
htenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;r=
azvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2381<br>Message-Id: &lt;20261201203811=2E4743-1-gert@greenie=2Emuc=
=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Eso=
urceforge=2Enet/msg42324=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@gre=
enie=2Emuc=2Ede&gt;<br>---<br>M src/tapctl/tap=2Ec<br>1 file changed, 7 ins=
ertions(+), 15 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"fon=
t-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerri=
t=2Eopenvpn=2Enet:29418/openvpn refs/changes/81/2381/3</pre><pre style=3D"f=
ont-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a=
/src/tapctl/tap=2Ec b/src/tapctl/tap=2Ec</span><br><span>index 672bd2d=2E=
=2E5aac7ff 100644</span><br><span>--- a/src/tapctl/tap=2Ec</span><br><span>=
+++ b/src/tapctl/tap=2Ec</span><br><span>@@ -102,11 +102,6 @@</span><br><sp=
an> }</span><br><span> #endif</span><br><span> </span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnosti=
c ignored &quot;-Wsign-conversion&quot;</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-</span><br><span> /**</span><br><span>  * Returns length of string of st=
rings</span><br><span>  *</span><br><span>@@ -121,7 +116,7 @@</span><br><sp=
an>     for (s =3D szz; s[0]; s +=3D wcslen(s) + 1)</span><br><span>     {<=
/span><br><span>     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    return s - szz;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    return (size_t)(s - szz);</span><br><span> }</span><br><span> </span><=
br><span> </span><br><span>@@ -391,7 +386,7 @@</span><br><span>     }</span=
><br><span> </span><br><span>     DWORD dwValueType =3D REG_NONE, dwSize =
=3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    DWORD dwRes=
ult =3D RegQueryValueEx(hKey, szName, NULL, &amp;dwValueType, NULL, &amp;dw=
Size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    DWORD dwR=
esult =3D (DWORD)RegQueryValueEx(hKey, szName, NULL, &amp;dwValueType, NULL=
, &amp;dwSize);</span><br><span>     if (dwResult !=3D ERROR_SUCCESS)</span=
><br><span>     {</span><br><span>         /* MSDN does not mention RegQuer=
yValueEx() to set GetLastError()=2E But</span><br><span>@@ -415,7 +410,7 @@=
</span><br><span>                 return ERROR_OUTOFMEMORY;</span><br><span=
>             }</span><br><span> </span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-            dwResult =3D RegQueryValueEx(hKey, szName, NULL, NU=
LL, (LPBYTE)szValue, &amp;dwSize);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            dwResult =3D (DWORD)RegQueryValueEx(hKey, szName=
, NULL, NULL, (LPBYTE)szValue, &amp;dwSize);</span><br><span>             i=
f (dwResult !=3D ERROR_SUCCESS)</span><br><span>             {</span><br><s=
pan>                 SetLastError(dwResult);</span><br><span>@@ -441,6 +436=
,7 @@</span><br><span>                 DWORD dwCountExpResult =3D ExpandEnv=
ironmentStrings(szValue, szValueExp, dwCountExp);</span><br><span>         =
        if (dwCountExpResult =3D=3D 0)</span><br><span>                 {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    d=
wResult =3D GetLastError();</span><br><span>                     msg(M_NONF=
ATAL | M_ERRNO, &quot;%s: expanding \&quot;%ls\&quot; registry value failed=
&quot;,</span><br><span>                         __FUNCTION__, szName);</sp=
an><br><span>                     free(szValueExp);</span><br><span>@@ -533=
,7 +529,7 @@</span><br><span>         /* Query the NetCfgInstanceId value=
=2E Using get_reg_string() right on might clutter the</span><br><span>     =
     * output with error messages while the registry is still being populat=
ed=2E */</span><br><span>         LPWSTR szCfgGuidString =3D NULL;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        dwResult =3D RegQueryV=
alueEx(hKey, L&quot;NetCfgInstanceId&quot;, NULL, NULL, NULL, NULL);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        dwResult =3D (DWOR=
D)RegQueryValueEx(hKey, L&quot;NetCfgInstanceId&quot;, NULL, NULL, NULL, NU=
LL);</span><br><span>         if (dwResult !=3D ERROR_SUCCESS)</span><br><s=
pan>         {</span><br><span>             if (dwResult =3D=3D ERROR_FILE_=
NOT_FOUND &amp;&amp; --iNumAttempts &gt; 0)</span><br><span>@@ -953,7 +949,=
7 @@</span><br><span> </span><br><span>     /* Open network adapter registr=
y key=2E */</span><br><span>     HKEY hKey =3D NULL;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    dwResult =3D RegOpenKeyEx(HKEY_LOCAL_MA=
CHINE, szRegKey, 0, KEY_QUERY_VALUE, &amp;hKey);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    dwResult =3D (DWORD)RegOpenKeyEx(HKEY_LOCA=
L_MACHINE, szRegKey, 0, KEY_QUERY_VALUE, &amp;hKey);</span><br><span>     i=
f (dwResult !=3D ERROR_SUCCESS)</span><br><span>     {</span><br><span>    =
     SetLastError(dwResult);</span><br><span>@@ -1120,7 +1116,7 @@</span><b=
r><span> </span><br><span>         /* Open network adapter registry key=2E =
*/</span><br><span>         HKEY hKey =3D NULL;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        dwResult =3D RegOpenKeyEx(HKEY_LOCAL_MACH=
INE, szRegKey, 0, KEY_READ, &amp;hKey);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        dwResult =3D (DWORD)RegOpenKeyEx(HKEY_LOCAL_MAC=
HINE, szRegKey, 0, KEY_READ, &amp;hKey);</span><br><span>         if (dwRes=
ult !=3D ERROR_SUCCESS)</span><br><span>         {</span><br><span>        =
     SetLastError(dwResult);</span><br><span>@@ -1185,10 +1181,6 @@</span><=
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
tyle=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D=
"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none">=
 Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id=
: I473c876cecffb4d057f6ffb23e50c3274de95989 </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Number: 2381 </div>
<div style=3D"display:none"> Gerrit-=
PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichten=
held &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@m=
ailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-dev=
el &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--gOf8QM1essw=--


--===============1051241855619916811==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1051241855619916811==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1051241855619916811==--

