Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0AF606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dNozlLPH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bGqcxP1+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kCf8CPBQ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XizRRwgh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=ihNvY5+fpbfjnviqebAH17uR2e3j9lf1VDYEYE43MsA=; b=dNozlLPH4l0ieFJZ2wWyWcstJk
	8VjwM4Qw6ihnXGoEhoqnATa7kEzTgH/JmmNm9k2p2m58VTI5J9LUTY5PxyonolJd8QmighC6o3yMo
	stZiIlvcg5Vgleczdwa3svXR1ArM76YmjJHWjMAMN1J7jjakb9rSr/IHKEX4CO+VzR/E=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXzvW-000000007LP-3CwP;
	Mon, 30 Nov 2026 11:52:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXzvL-000000007Kv-2uhe
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:51:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=D3DfTNJBba4r3rh6TUwO0779c46RGPunrpAtmZHxkn8=; b=bGqcxP1+irLIuUsDgqxtRf1oiY
 e4zg0oj5c6pyjPO2+7UQWzAGchegosi50OQyOJg13ItaL1/+SKL3HcBojjTyRmdFx/lqaAl/pDTWq
 361cmux1GV58tvv6cB3G7xlBIDyapsl2Y/Gd/8TiZr4Emf6rQcX0KXczy9Pm3NKIyw+s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=D3DfTNJBba4r3rh6TUwO0779c46RGPunrpAtmZHxkn8=; b=kCf8CPBQ5OUPXNbLNCRXh7n50W
 p7PkSl0vYTIYP1VNtDUSYrm3L7lRgqjnnLEdTzUF7QBXuSlS1dzDpZsT2e1pntB6bxbSSrG8oIpId
 1hc/e57/4iFIy4DS/EaARxJSpODtXBI3R9wfPKzeSsgPKpJnGNjEpGSpjgXUraJPqQNs=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXzvI-000000004Ja-1Jh6 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:51:59 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4a2d6d01ecbso54665085e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 03:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796039510; x=1796644310; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=D3DfTNJBba4r3rh6TUwO0779c46RGPunrpAtmZHxkn8=;
 b=XizRRwgha4lZMfw02yu4ikfn0SB25+trV2N96M8cXJrbzSnBNn9ztE2m4318FK3fr0
 UT7DZm8+M00gLheQ1+UYi/EBa0q498/DztzRsU2DNa/ubIM9JxWe7NaZFc3Vb42ZuQ2y
 wVlOLcswzTIuNOXgXtPBeMdf4Q/N3ClALDL7/AezpLjcbdSSfnMMdw1utdjX5EQcnIqP
 1byF9+pqK4+QRS0GKlnDS+uiSEOZ6P9uG7jj92g7qtc/7JDipRK1aHORfYSKSUseXbXI
 +PNIwSPt5KN6/eMeV+8w1RXEhAByLjZ6wVJ+Ua+Q3SaH+fhqJRevTQ9M5Bf+FVh5iUd+
 oJyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796039510; x=1796644310;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D3DfTNJBba4r3rh6TUwO0779c46RGPunrpAtmZHxkn8=;
 b=VNA3sh56QeWXkCkxs/CGS8NzHSeAmcfYAza19xEkQDpmP5z7mF8FBkk1/AhMuo4UR8
 hDHbteL5R6Gd1QsWs8RPfjhbsg26w9Tr2C/REjZVSyrLFXFufWlOFFob3zCn6JBlSoOU
 S0Up0/x1LPPWfftVTvPLfuN/+rXmyXy5emu+Xss8ITWljAdTx4Kc/rVYOOoO/Q/SsglW
 TOLEs/1A2W17MohDmKT25jISAD3nMNCzps897B5/45h7gafG1vjVXsOXcOrDPHPpTukD
 /i/jfiaFPtWpTtzNOgS0a4bNcJPRMIpZj9d2RIwrpIB7KdmLqz1Z/FgQsrSFSUQ+DLoZ
 H/jA==
X-Gm-Message-State: APuU4Z8WrjWbCS/5G+znoID3pB3hInwwwT7JqttqR1BgqCV8Ix/1ILCw
 h5cQbLd53b7d66cHMmpRc2lEga+AvZRwkUEz5GJDqM9PsaXCOZAO+MLGUGhG6rKSrpXT+sUaBD6
 4uL65SZTtUBcX3ecgTsoXUGJ8i0w5az4U9+KyN4x7aWgVvgSVw0iUkOqegtaen5UkvRAhuWhxRG
 nKgnS2EA==
X-Gm-Gg: AZFdTZfhZgWVZN1LpMRKv9a+u8r3/mmzhN0UuKWVlaEDXDE0O1Z9Sbha1BIItq3WAZ9
 ozGOBxjSmGGcpixysVPWSKRE1R5KAjtN07Hz3xvLIgmUVrOw0EZSoTW9FKgfYnuqhSG3xSMhYb6
 6X6XCpY2hEIkIugFblKaFzOA6fwm5BdtG8191z3GpipvjkBKs0gEHKRoYViy+wgetoXEd+PbmEX
 5H9Vu0KSh96Bd0brq3DAEpw9I1tH4tFvyHl926a+A6CA48e81Vl1wOTUQYqVia/WNehqwMAt7AE
 LeWQUGdKUdDR+aTnHYT3Eyugmt/vaeAt7WRAV3ITOTSz1FSMY0cowMOwmbHXYnQ3Fp7rMW4zWSz
 QF0gQ46UOaDsX40Uj0+pdzegjArQlklAaM0I9KyrynffMDX8k10mY2WCNrgMwkW7u5E/gitr/jB
 CYy/cba37k+ZUztgb9KrQr/uaJxAuB4sbK3VDDKF4ezgRuqhKKpUja/2aGf/KNT2ynwszHt31Iz
 GcEzqmAZh5qfimiNtciNcuhsGvCd1fROpQblfyanbq/9ZzuII76ecI07gNB9IELtGiYgLenRIx6
 O410QEa4Vbg7cDJDZX9pKvTwcQTeQzdHYBz/W4Sufy0Qat3jpXeiix7R2AmhVOmpv8R7MEAZEAL
 Xlzfc6Ds9AvEomxDg9tocNbgax35uh4f+crsbW/M2GRpMKGVz2sLUnKSvSgxlfaNP2tAeX+di/x
 JhB+sm1dsSwISq8QM=
X-Received: by 2002:a05:600c:3f0a:b0:4a5:75d2:c104 with SMTP id
 5b1f17b1804b1-4bb8880cde7mr657478885e9.22.1796039509576; 
 Mon, 30 Nov 2026 03:51:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a680355sm52887585f8f.27.2026.11.30.03.51.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:51:49 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 11:51:49 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43
X-Gerrit-Change-Number: 2373
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2373?usp=email>
X-Gerrit-Commit: 33c4153ef856c2c01d5de5b88eb858f4e221c5d8
References: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDM5NTA3MDAwLkk3M2RjNTJkY2MxMTk2YjU3ZDY3MmZmMjMwMzM4MGY1ZWM5MjE1YTQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1439744a383ee9a36a5f4ee2ec3d5da11041dd19-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXzvI-000000004Ja-1Jh6
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: read
 the whole SearchList in HasValidSearchList()
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6700564823502153198=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6700564823502153198==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="E9brOFEymtc="; charset=UTF-8

--E9brOFEymtc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2373?usp=3Demail

to review the following change=2E
=


Change subject: openvpnserv: read the whole SearchList in HasValidSearchL=
ist()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

openvpn=
serv: read the whole SearchList in HasValidSearchList()

SearchList was rea=
d into a 64 byte buffer, and on ERROR_MORE_DATA the
buffer, whose contents =
are undefined then, was scanned anyway=2E A search
list longer than 63 char=
acters was therefore found valid or not at
random, and the VPN domains coul=
d be added to the interface list, which
the system list overrides=2E

Query=
 the size first and read the value into a buffer that fits it=2E
Also cast =
to unsigned char for isalnum()=2E

Broken since ae90cbad ("dns: support mul=
tiple domains without DHCP")=2E

Change-Id: I73dc52dcc1196b57d672ff2303380f=
5ec9215a43
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
---
M src=
/openvpnserv/interactive=2Ec
1 file changed, 23 insertions(+), 9 deletions(=
-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/73=
/2373/1

diff --git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/int=
eractive=2Ec
index 240aeaf=2E=2E2d18f11 100644
--- a/src/openvpnserv/intera=
ctive=2Ec
+++ b/src/openvpnserv/interactive=2Ec
@@ -1290,21 +1290,35 @@
 st=
atic BOOL
 HasValidSearchList(HKEY key)
 {
-    char data[64];
-    DWORD s=
ize =3D sizeof(data);
-    LSTATUS err =3D RegGetValueA(key, NULL, "SearchL=
ist", RRF_RT_REG_SZ, NULL, (PBYTE)data, &size);
-    if (!err || err =3D=3D=
 ERROR_MORE_DATA)
+    DWORD size =3D 0;
+    LSTATUS err =3D RegGetValueA(=
key, NULL, "SearchList", RRF_RT_REG_SZ, NULL, NULL, &size);
+    if (err ||=
 size =3D=3D 0)
     {
-        data[sizeof(data) - 1] =3D '\0';
-        f=
or (size_t i =3D 0; i < strlen(data); ++i)
+        return FALSE;
+    }
+
=
+    char *data =3D malloc(size);
+    if (!data)
+    {
+        return FA=
LSE;
+    }
+
+    BOOL ret =3D FALSE;
+    err =3D RegGetValueA(key, NULL,=
 "SearchList", RRF_RT_REG_SZ, NULL, (PBYTE)data, &size);
+    if (!err)
+  =
  {
+        for (size_t i =3D 0; data[i]; ++i)
         {
-            if =
(isalnum(data[i]) || data[i] =3D=3D '-' || data[i] =3D=3D '=2E')
+         =
   if (isalnum((unsigned char)data[i]) || data[i] =3D=3D '-' || data[i] =3D=
=3D '=2E')
             {
-                return TRUE;
+                re=
t =3D TRUE;
+                break;
             }
         }
     }
-    r=
eturn FALSE;
+
+    free(data);
+    return ret;
 }
 
 /**

-- 
To view, vi=
sit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Demail
To unsubscr=
ibe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5e=
c9215a43
Gerrit-Change-Number: 2373
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>

--E9brOFEymtc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">openvpnserv: read the whole SearchList in HasValidSearc=
hList()<br><br>SearchList was read into a 64 byte buffer, and on ERROR_MORE=
_DATA the<br>buffer, whose contents are undefined then, was scanned anyway=
=2E A search<br>list longer than 63 characters was therefore found valid or=
 not at<br>random, and the VPN domains could be added to the interface list=
, which<br>the system list overrides=2E<br><br>Query the size first and rea=
d the value into a buffer that fits it=2E<br>Also cast to unsigned char for=
 isalnum()=2E<br><br>Broken since ae90cbad (&quot;dns: support multiple dom=
ains without DHCP&quot;)=2E<br><br>Change-Id: I73dc52dcc1196b57d672ff230338=
0f5ec9215a43<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt=
;<br>---<br>M src/openvpnserv/interactive=2Ec<br>1 file changed, 23 inserti=
ons(+), 9 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fam=
ily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eo=
penvpn=2Enet:29418/openvpn refs/changes/73/2373/1</pre><pre style=3D"font-f=
amily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/=
openvpnserv/interactive=2Ec b/src/openvpnserv/interactive=2Ec</span><br><sp=
an>index 240aeaf=2E=2E2d18f11 100644</span><br><span>--- a/src/openvpnserv/=
interactive=2Ec</span><br><span>+++ b/src/openvpnserv/interactive=2Ec</span=
><br><span>@@ -1290,21 +1290,35 @@</span><br><span> static BOOL</span><br><=
span> HasValidSearchList(HKEY key)</span><br><span> {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    char data[64];</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    DWORD size =3D sizeof(data);</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    LSTATUS err =3D RegGetValueA(ke=
y, NULL, &quot;SearchList&quot;, RRF_RT_REG_SZ, NULL, (PBYTE)data, &amp;siz=
e);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (!err || er=
r =3D=3D ERROR_MORE_DATA)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    DWORD size =3D 0;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    LSTATUS err =3D RegGetValueA(key, NULL, &quot;SearchList&quot;,=
 RRF_RT_REG_SZ, NULL, NULL, &amp;size);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (err || size =3D=3D 0)</span><br><span>     {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        data[sizeof(data=
) - 1] =3D &#39;\0&#39;;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        for (size_t i =3D 0; i &lt; strlen(data); ++i)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        return FALSE;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    char *data =3D malloc(size);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (!data)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        return FALSE;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    BOOL ret =3D FALSE;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    err =3D RegGetValueA(k=
ey, NULL, &quot;SearchList&quot;, RRF_RT_REG_SZ, NULL, (PBYTE)data, &amp;si=
ze);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!err)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        for (size_t i =3D 0; data[i=
]; ++i)</span><br><span>         {</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-            if (isalnum(data[i]) || data[i] =3D=3D &#39;-&#39;=
 || data[i] =3D=3D &#39;=2E&#39;)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            if (isalnum((unsigned char)data[i]) || data[i] =
=3D=3D &#39;-&#39; || data[i] =3D=3D &#39;=2E&#39;)</span><br><span>       =
      {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-              =
  return TRUE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
           ret =3D TRUE;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                break;</span><br><span>             }</span><br><span>=
         }</span><br><span>     }</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    return FALSE;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(=
data);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return re=
t;</span><br><span> }</span><br><span> </span><br><span> /**</span><br></pr=
e><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
373?usp=3Demail">change 2373</a>=2E To unsubscribe, or for help writing mai=
l filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Ema=
ilMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eo=
rg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2373?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Ch=
ange"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newch=
ange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<di=
v style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"displa=
y:none"> Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43 </div>=

<div style=3D"display:none"> Gerrit-Change-Number: 2373 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> G=
errit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>

</body></html>
--E9brOFEymtc=--


--===============6700564823502153198==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6700564823502153198==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6700564823502153198==--

