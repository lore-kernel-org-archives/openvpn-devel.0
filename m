Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1D6606A680
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Q5wS2Gvt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=az0akkFs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=G67hmwrF;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=P8XmR95D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XfDhHxjCaAy8XMKEj9nEerJAEq8mUloCvfQYxYe/eTQ=; b=Q5wS2Gvtrvzm0e27kphXt7urla
	BxHHSXGSJyWnqudXqYhtyYGlGI/sfIlgnoOswUu1VieHPZH+u9XDF2ZkWzT+3gq7hrD+m0KG3UA5r
	njJPbGCMnhkwql92svYNqpUhMijo6VhVaZCnZX/TBT2cjQ0qH3BOv6ar/29jayPMe8hk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeYLk-000000006vf-07Ee;
	Fri, 18 Dec 2026 13:50:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeYLe-000000006v6-2LIQ
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:50:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=x804qe3PHzUDIs3rXxX6zx4mj4nelwPhKN+p4QuJgrk=; b=az0akkFsuZaYRh/yzjVE+B9HIX
 6Pkip5uw3Qsdn1CDJjOqQJD+bHBXXU3IATNp1zQHc9nSIqHFqlwx0U1KFki2ZBWhR5rFuPcM8jq5y
 mG+OzYqABS0wCH0rJNAHxy5BIUXNY+CI9N2iqYkRihnLBbHrCdn8HfqjtgxvrhCaNvZM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=x804qe3PHzUDIs3rXxX6zx4mj4nelwPhKN+p4QuJgrk=; b=G67hmwrFOv7V6xv+IHKEpYJ3li
 L5OoA9TkM1hxa+NLpVw3m6dh58JaeNSpHVgUTewkE5ZGRACHBJg6kHN70sQmvKtTytjW7N14PD2GQ
 QyI/mIEB2lXjaa1jCyhlSSczWCD+zbYB042S4Ng8uSZl8VaAB70Z/AfT8JyezVqDi3js=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeYLb-000000007NC-3SSh for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:50:14 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ec2361c706so1191518f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 05:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797601805; x=1798206605; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=x804qe3PHzUDIs3rXxX6zx4mj4nelwPhKN+p4QuJgrk=;
 b=P8XmR95DbhEhFL41KX+tCUHFTK80cMP1nhzGmdvewxJOrbdjGXGLKL49yZEDjxkANs
 8bgfqqHUDo5sz3kCzQgQCRBbsYy47M+DJU/a4SbUkUFDo3P2XP4QMHABfr+POoFFfDPl
 yRI7PtKK0790jpGagSAjn3c6RcnHVf0wxNVsLp7/omKCcx1JWyUFuCCtPkyW81U+Yi3B
 fQKabL8UuNN+cUWPTnGxWCQdh8FM3hI2CLeJoccWysYxhADwD7nelTZrgcDcpa4f9q9j
 FpgBCotBBqQ/5fPw4rVzQ5OB0cHHL2uaFepc01zAIaWhoJc28q0Uboo3G1/vz8dN346b
 ljBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797601805; x=1798206605;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=x804qe3PHzUDIs3rXxX6zx4mj4nelwPhKN+p4QuJgrk=;
 b=xhBx9TVKskh5MX4WLiALmnb0uRXLpJzMEfB7u20Hu7bl7awCSvI9c8G5tbQWWIqWMH
 Gqb5VejqbV4OIz1fzZSlox6GQU0rMU1ihkjAFBUuYE2z3WJjH0kF7udUWUNj6jmhlY1a
 DZ6Xn6xoZ+NJ/xPATphdvreqexW74Ojp6XfRhEr0F8k7sRbclNMAm4wApt0U+0kUDtau
 qPBZl/HycpLXIbnhgk1rqCGJfuChWvyGmwf7JLKL4BU9VPXkk9+Z2rRMSbrc+hhN+ppn
 qyZs+AxgCzVe+KYILOWhUGXKYd1oN+WcRtTOVhzMHFj0XtfRoJiJdNSSzDD1PgbM7sNo
 WzAA==
X-Gm-Message-State: AB4q+uHHp+Px7dGBSBrw/fJiAJVZr7ty3ajcI/wKO9fXXWcHZJ7/lsja
 cdgSDsm9Y0F2qT4IC6oXflAK5nFa9gLGcsJq79pN/8w12vriFErYadWqjsQpczs0Ozvy4Gwa3iQ
 GBcXIoe1YSTQk0b36XtNn8kaOMDQ8QViGWypQDMntZqz6VrU7qwyQLxXVPedXE1QGXask
X-Gm-Gg: AZFdTZfR1nSHkHZBwhww4XFQMffeo11NVivZIRXGjPlN0yyuZz1DJ6iDHPPAoQmMBRq
 y5d5gVYkNiU4wKEj+XPQUuW6b1O9CiVVTAMVnB99FPIKa+LuKg7lvXLAKaLKNDkazhSzSmKlkln
 gci58SQN/Jl8zGttRUQ9gXdKaJ/ymD5feGqUjVRf4LZvp/eLhhQIr3oDrkG5zyGQBMXADCUpA+L
 lPf33h6ppdnlesOlKUmA7fQFY6UnKMMNRtf1Kl/ZauZiINYqLIK4OPvZVQQkW6aaVxv21U8U4jS
 lt+KjTagQAoTcTo+C+yiMZUW8zZcG1JCZXR5urjQ3nkOCMWCtHdOsaJ4Hpa5+BYx0kTWbbGONtj
 g/gDMJ2eDwCQZK4siBMfZ+FCYoDf0eWUnaOpLOyyaxxE2PYBFruXFdO9wVb8XTh7zpYnei+bcwz
 z+vDGcssbNyRbCh5bx+5/YtYOTOmhfy3ee84jPTVml36EVtyMNBXstFRxbpk51NpR36VpOyQ7+Q
 8UO6ERO/BqIBfzCPlFuBnwnzcjPdiRYSsnO1363RBckhNh3/UQlJF2SGJXqIElhmGPcw0P1CWEK
 /slknphEPHExDNbJNn67a5A/GdO0GUQsXkKFU6j9fsgXmhxC2VvLxhJ2CeXfj4UCO5uFJ4mNDis
 5FOC3D2if7OhgB9TOTDKytrOYeg1Sl2lVo8v3Qz0QgOuYJbP/hpdDoRkWHM06r05Kc5GFomy9Vh
 f+4p8BzW2b87eCamt+sIlUlQ9wdzcQW4EXbR82YA==
X-Received: by 2002:a05:6000:2990:10b0:4a6:d298:832c with SMTP id
 ffacd0b85a97d-4ec1d0dca23mr7947959f8f.31.1797601804985; 
 Fri, 18 Dec 2026 05:50:04 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec0ebf1e36sm9228511f8f.59.2026.12.18.05.50.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:50:04 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 13:50:03 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43
X-Gerrit-Change-Number: 2373
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2373?usp=email>
X-Gerrit-Commit: 6b35b7267a563bff103776c45e4947c1db18fc52
In-Reply-To: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
References: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDM5NTA3MDAwLkk3M2RjNTJkY2MxMTk2YjU3ZDY3MmZmMjMwMzM4MGY1ZWM5MjE1YTQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a699ca0a58352a667a2e53f12bd26b51c706f997-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeYLb-000000007NC-3SSh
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 heiko@ist.eigentlich.net, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1517210344665375632=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1517210344665375632==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/TH9QvehEcQ="; charset=UTF-8

--/TH9QvehEcQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Heiko Hund, R=C4=83zvan=
 Cojocaru=2E

Hello Arne Schwabe, Frank Lichtenheld, Heiko Hund, 

I'd like=
 you to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2373?usp=3Demail

to look at the new patch set (#4)=2E


Ch=
ange subject: openvpnserv: read the whole SearchList in HasValidSearchList(=
)
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

openvpnser=
v: read the whole SearchList in HasValidSearchList()

HasValidSearchList() =
reads SearchList into a 64 byte buffer=2E If the
value is longer, RegGetVal=
ueA() returns ERROR_MORE_DATA and the buffer
contents are undefined, yet th=
e function scans them anyway, so its
result depends on leftover stack data=
=2E

When it wrongly returns FALSE for a group policy or system-wide
Search=
List, GetDnsSearchListKey() falls back to the interface key=2E The
VPN doma=
ins are then added to the interface list, which the existing
SearchList ove=
rrides, so they are ignored=2E

Query the size first and read the value int=
o a buffer that fits it=2E
Also cast to unsigned char for isalnum()=2E

Bro=
ken since ae90cbad ("dns: support multiple domains without DHCP")=2E

Chang=
e-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43
Signed-off-by: Razvan Cojoc=
aru <razvanc@mailbox=2Eorg>
---
M src/openvpnserv/interactive=2Ec
1 file ch=
anged, 23 insertions(+), 9 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/73/2373/4

diff --git a/src/openvpnserv/i=
nteractive=2Ec b/src/openvpnserv/interactive=2Ec
index 688432e=2E=2E850f6e9=
 100644
--- a/src/openvpnserv/interactive=2Ec
+++ b/src/openvpnserv/interac=
tive=2Ec
@@ -1284,21 +1284,35 @@
 static BOOL
 HasValidSearchList(HKEY key)=

 {
-    char data[64];
-    DWORD size =3D sizeof(data);
-    LSTATUS err =
=3D RegGetValueA(key, NULL, "SearchList", RRF_RT_REG_SZ, NULL, (PBYTE)data,=
 &size);
-    if (!err || err =3D=3D ERROR_MORE_DATA)
+    DWORD size =3D 0=
;
+    LSTATUS err =3D RegGetValueA(key, NULL, "SearchList", RRF_RT_REG_SZ,=
 NULL, NULL, &size);
+    if (err || size =3D=3D 0)
     {
-        data[si=
zeof(data) - 1] =3D '\0';
-        for (size_t i =3D 0; i < strlen(data); +=
+i)
+        return FALSE;
+    }
+
+    char *data =3D malloc(size);
+    =
if (!data)
+    {
+        return FALSE;
+    }
+
+    BOOL ret =3D FALSE;
=
+    err =3D RegGetValueA(key, NULL, "SearchList", RRF_RT_REG_SZ, NULL, (PB=
YTE)data, &size);
+    if (!err)
+    {
+        for (size_t i =3D 0; data[=
i]; ++i)
         {
-            if (isalnum(data[i]) || data[i] =3D=3D '-'=
 || data[i] =3D=3D '=2E')
+            if (isalnum((unsigned char)data[i]) =
|| data[i] =3D=3D '-' || data[i] =3D=3D '=2E')
             {
-            =
    return TRUE;
+                ret =3D TRUE;
+                break;
   =
          }
         }
     }
-    return FALSE;
+
+    free(data);
+    re=
turn ret;
 }
 
 /**

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2373?usp=3Demail
To unsubscribe, or for help writing mail filters, =
visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTy=
pe: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change=
-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43
Gerrit-Change-Number: 2373
G=
errit-PatchSet: 4
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg=
>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewe=
r: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Heiko Hund =
<heiko@ist=2Eeigentlich=2Enet>
Gerrit-CC: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
G=
errit-Attention: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Attention=
: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>

--/TH9QvehEcQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Heiko Hund, R=C4=83zvan Cojocaru=2E </p=
>
<p>R=C4=83zvan Cojocaru <strong>uploaded patch set #4</strong> to this ch=
ange=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?us=
p=3Demail">View Change</a></p><pre class=3D"blocks" style=3D"font-family: m=
onospace,monospace; white-space: pre-wrap;">openvpnserv: read the whole Sea=
rchList in HasValidSearchList()<br><br>HasValidSearchList() reads SearchLis=
t into a 64 byte buffer=2E If the<br>value is longer, RegGetValueA() return=
s ERROR_MORE_DATA and the buffer<br>contents are undefined, yet the functio=
n scans them anyway, so its<br>result depends on leftover stack data=2E<br>=
<br>When it wrongly returns FALSE for a group policy or system-wide<br>Sear=
chList, GetDnsSearchListKey() falls back to the interface key=2E The<br>VPN=
 domains are then added to the interface list, which the existing<br>Search=
List overrides, so they are ignored=2E<br><br>Query the size first and read=
 the value into a buffer that fits it=2E<br>Also cast to unsigned char for =
isalnum()=2E<br><br>Broken since ae90cbad (&quot;dns: support multiple doma=
ins without DHCP&quot;)=2E<br><br>Change-Id: I73dc52dcc1196b57d672ff2303380=
f5ec9215a43<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
<br>---<br>M src/openvpnserv/interactive=2Ec<br>1 file changed, 23 insertio=
ns(+), 9 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eop=
envpn=2Enet:29418/openvpn refs/changes/73/2373/4</pre><pre style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/o=
penvpnserv/interactive=2Ec b/src/openvpnserv/interactive=2Ec</span><br><spa=
n>index 688432e=2E=2E850f6e9 100644</span><br><span>--- a/src/openvpnserv/i=
nteractive=2Ec</span><br><span>+++ b/src/openvpnserv/interactive=2Ec</span>=
<br><span>@@ -1284,21 +1284,35 @@</span><br><span> static BOOL</span><br><s=
pan> HasValidSearchList(HKEY key)</span><br><span> {</span><br><span style=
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

<div style=3D"display:none"> Gerrit-MessageType: newpa=
tchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<=
div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43 </di=
v>
<div style=3D"display:none"> Gerrit-Change-Number: 2373 </div>
<div styl=
e=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> =
Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank =
Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div=
>
<div style=3D"display:none"> Gerrit-CC: Gert Doering &lt;gert@greenie=2Em=
uc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></htm=
l>
--/TH9QvehEcQ=--


--===============1517210344665375632==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1517210344665375632==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1517210344665375632==--

