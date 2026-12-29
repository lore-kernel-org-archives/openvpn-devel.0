Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC26606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 29 Dec 2026 04:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YTHJbbqx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XNlP3BEM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Cn6uCTw1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=CCbdrr2L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=xfjxIpaWaCfDla+q7stRevKJnGmTJyFRUsAmRAXX/Og=; b=YTHJbbqxEOMOjkymbZzE08G7ZW
	3DYMT7ws/+w1YK4OYk5Zmnp/5Opk4ufrYqSajU1pwFXAP6sdA0gNpWiVfD1MRxS3GAMawxPw0M7+q
	3xW3m8Q5M7xPq0Bi+rme7XsQDQluM65qkEodcOVjyOwHfnfwjCdpiRb7iiPAiwdEFW8Q=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiOXE-000000005gY-1qBn;
	Tue, 29 Dec 2026 04:10:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiOXB-000000005gF-4255
 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 04:10:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FrouKqztNuQh4UX93oEVQQ43jZKIIfyBJv7GHNNSrQc=; b=XNlP3BEMgQadlfj97J0+AT90rS
 eOZLqBmee39CptBSAlGQEzCn9hsTlzwLmg7gRxdRY/ptff8D2qXwwxR7QOCoz+qVUGcUg2oXoQj6R
 pXbwjyqVz/lmvokVdGzH/sBfRxsKs+w2pVBwpYoF2vKWNaY3lh2KJsRnPIgoQrmQbpW4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FrouKqztNuQh4UX93oEVQQ43jZKIIfyBJv7GHNNSrQc=; b=Cn6uCTw1EhC43mzYrodjf5pQ5q
 uGASUKCk6nlTf76A9titznrKv2llK0HN7W7AjZbmBuAJ+z8XRDUVtoqruK3SibNNa01pWxp5Cl4VL
 A7LDJcb8NeYSwKqfPBhPaw6PNHHcxvJSWw0MV4+uGBNUtIJoZ6qHXu+ltczQLXXHcsos=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiOX9-0000000052e-3ip7 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 04:10:01 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso41653515e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 20:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798517393; x=1799122193; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FrouKqztNuQh4UX93oEVQQ43jZKIIfyBJv7GHNNSrQc=;
 b=CCbdrr2LcSZVBTRpxX65/EVvA85E1LrOj/kz72jQbywIdp5DgWvsMMK4GiRY8v98Pl
 124FqhBK71oVp4z7SjFIcVtI8R4/TxFlzCutyl9yAgG2WFF0eMRm8WuunU9o9AIZxLws
 0CRtw1gP21eZA8Zu/JDrTsoGSm0N9aq6k1W4zFHumbcn9x8yw29HliaZA1SS8OASLNyo
 MIJzEPzJ7+xvDkgapewBULGVElJwfUZvB+WFoIoT60y+Oh/deTXX23dZIh8O9jRDUlLd
 H4Ywspf8UedZB0qn6ubq60tltU5lkiOPhfkYJGqPYa1Wmpzh7sJS4h7A0kkjHCGyk8Oj
 sEsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798517393; x=1799122193;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FrouKqztNuQh4UX93oEVQQ43jZKIIfyBJv7GHNNSrQc=;
 b=xin4OVoRsviCSMT1bQqYxUDHrZdxj6VN7SZ9jyMcGQbuX/0wlUqEwOsb4wbp+oD3jy
 /qzJ3/RDutiITf7desL6fAcw7JVlLHILXVvO9npd67rma6Vd4JMWJmhBXfl+CcIEu6Db
 mx6hMxgCmNKe0YXMMBeVX7YoQ6IFlUjtMb1mtARlXjprfYP72ldOnbAC6gVwYW/ovp6U
 a6IJFu59FgpVi3FT4MEZiMMrDn2FM7VoXC+yF/D/5k/cydPxydNCdMSUcwWKUwrJLbsR
 ytDBMWKgih1MAoVy706rN8WnDtiDR+muzYmZhUA816tOam2nyljJH8PULpUBt4iO5NNP
 EHQA==
X-Gm-Message-State: AB4q+uE4uObPES0NtMbH88Q1cdT+iodobVqznTo7EXhySgQK22z5fwCh
 6vL7NTI2YIzxnz0CyOBPoy4DKtoAxblcX0wEwEHNmviA7ZuRfs3RMip4Q5fn/f/UkAm05tB6ERB
 kXkJyi2xLGG2Q15q+6XWd5WHu1RNL4W7/vsAk3/MjW/Xy/Mkq9cYaaMoSixbEmwYsUOYN+QN8aO
 7fxDZ/Ag==
X-Gm-Gg: AZFdTZf69gmUHfUXACLM/CQstnnw4mCGNTMYBWnBcUb1UcJ9ZmyJeL46xNnkXxFuM0T
 evtJeObPRleDIY5zijssA68DGckyOl6EMilc+cTdI0YF2In5AH7+nq5t+B0SFulpnKn6S/8EISo
 yWxG8mTI01JaUrjmXaUVxMY//RHt8IgcSdkIrLH3FBmioGY50lggmuT8mO8sZlI8UpZ+cJk50QP
 KfVGRzv875K5Ylsw28f5Ur9T+qQlFhBirMLUnN9J+bD+avnEr8XfZ0crTzZI6t74MuflWkQoCpH
 cuXYh/YyfLA+2j9sXRqewONGGLgojqDu9BJUTnxq963JwY/+uDkbMQ+rt1jPNxAp8ShUVUTgvz+
 I26vp9cwQk3/GXRNrnJ5MsX6zIfk7fLPE288q76whgJjH4dM60owjyurqdeXF6944OOtCmMh2ia
 s63/tYjmmlByBfkXUGO6VFZ/wF/wdlUr8VRr6aTJbyq3JrEQcRfpRZWKOrHQbl1Qf77vJli9N41
 ctjhrNrIDihJe7BHzuKb/n8rY2HXN7x1suMej4ZwAvzcUOVDA4omxOxbYQoNZ1qPhCdLt+a7iTq
 cYk/WrVURauqrWsMeNobsd+oWRKFVfEupVi3GZ0kqRykfJ0zCZRMwVwk24lIuc5Jz3bWqJy86lI
 086y81Hn2IaeYwv8H2R9XX07ftdl8ELHvmr5PJ9C+itttbi67mULoLzhxBvMVEGqTE7kqXUSxxS
 YJgSMx5bEVl47JX2u5YNH3KzmNI6BYLeTAWG7b/Rycc21GtYE/4YFCTcOfs3k=
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id
 5b1f17b1804b1-4bdcf8cc990mr358610625e9.20.1798517392979; 
 Mon, 28 Dec 2026 20:09:52 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d788e9sm550700025e9.5.2026.12.28.20.09.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 20:09:52 -0800 (PST)
X-Google-Original-From: "Name of user not set (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 29 Dec 2026 04:09:52 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I2d7ae4e21cf8d99893a50a0cc7783f0d36f9beda
X-Gerrit-Change-Number: 2503
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2503?usp=email>
X-Gerrit-Commit: 5a4b92d1b7ff1b70132ce56205b9c291d302fc77
References: <gerrit.1798517389000.I2d7ae4e21cf8d99893a50a0cc7783f0d36f9beda@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTE3Mzg5MDAwLkkyZDdhZTRlMjFjZjhkOTk4OTNhNTBhMGNjNzc4M2YwZDM2ZjliZWRhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <016ba5971c62ba686e36ebec06570251a672a139-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiOX9-0000000052e-3ip7
Subject: [Openvpn-devel] [M] Change in openvpn[master]: socket_util: require
 six non-empty octets in mac_addr_safe()
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Name of user not set \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: mike.heavenearth@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Name of user not set \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2781500447724317798=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2781500447724317798==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="+kxbnYtaxc0="; charset=UTF-8

--+kxbnYtaxc0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2503?usp=3Demail

to review the following change=2E
=


Change subject: socket_util: require six non-empty octets in mac_addr_saf=
e()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

socket_=
util: require six non-empty octets in mac_addr_safe()

The --lladdr validat=
or checks the character set and the maximum
length of each run of hex digit=
s, but accepts missing or empty
octets and extra separators=2E On Linux, th=
e string is then parsed
with sscanf() in set_lladdr_linux() rather than val=
idated by an
external script=2E

Require six fields of one or two ASCII hex=
 digits separated by
five colons, remove the outdated comment about script-=
side
validation, and add table-driven unit tests in test_socket=2Ec=2E

Mal=
formed --lladdr values are now rejected during option parsing
for both loca=
l configurations and pulled options=2E Single-digit
octets (e=2Eg=2E "0:1:2=
:3:4:5") remain accepted, and no address
semantics restrictions are added=
=2E

Assisted-by: Google Antigravity
Change-Id: I2d7ae4e21cf8d99893a50a0cc7=
783f0d36f9beda
Signed-off-by: Mike Zhang <mike=2Eheavenearth@gmail=2Ecom>
-=
--
M src/openvpn/socket_util=2Ec
M tests/unit_tests/openvpn/test_socket=2Ec=

2 files changed, 106 insertions(+), 25 deletions(-)



  git pull ssh://ge=
rrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/03/2503/1

diff --git a/src=
/openvpn/socket_util=2Ec b/src/openvpn/socket_util=2Ec
index a049f33=2E=2E6=
fa0583 100644
--- a/src/openvpn/socket_util=2Ec
+++ b/src/openvpn/socket_ut=
il=2Ec
@@ -639,40 +639,42 @@
         return false;
     }
 
-    /* verify=
 length is within limits */
-    if (strlen(mac_addr) > 17)
+    /* verify =
length is within limits (min "0:0:0:0:0:0" =3D 11, max 17) */
+    const si=
ze_t len =3D strlen(mac_addr);
+    if (len < 11 || len > 17)
     {
      =
   return false;
     }
 
-    /* verify that all chars are either alphanum=
eric or ':' and that no
-     * alphanumeric substring is greater than 2 ch=
ars */
+    /* verify that the string consists of exactly 6 non-empty ASCII=
 hex
+     * octets (1 or 2 hex digits each) separated by 5 ':' characters =
*/
+    int nnum =3D 0;
+    int colons =3D 0;
+    for (const char *p =3D =
mac_addr; *p !=3D '\0'; ++p)
     {
-        int nnum =3D 0;
-        const=
 char *p =3D mac_addr;
-        int c;
-
-        while ((c =3D *p++))
+   =
     const char c =3D *p;
+        if ((c >=3D '0' && c <=3D '9') || (c >=
=3D 'a' && c <=3D 'f') || (c >=3D 'A' && c <=3D 'F'))
         {
-         =
   if ((c >=3D '0' && c <=3D '9') || (c >=3D 'a' && c <=3D 'f') || (c >=3D =
'A' && c <=3D 'F'))
-            {
-                ++nnum;
-              =
  if (nnum > 2)
-                {
-                    return false;
-    =
            }
-            }
-            else if (c =3D=3D ':')
-         =
   {
-                nnum =3D 0;
-            }
-            else
+       =
     ++nnum;
+            if (nnum > 2)
             {
                 ret=
urn false;
             }
         }
+        else if (c =3D=3D ':')
+     =
   {
+            if (nnum =3D=3D 0 || colons >=3D 5)
+            {
+     =
           return false;
+            }
+            ++colons;
+           =
 nnum =3D 0;
+        }
+        else
+        {
+            return false;=

+        }
     }
 
-    /* error-checking is left to script invoked in ll=
addr=2Ec */
-    return true;
+    return colons =3D=3D 5 && nnum > 0;
 }
d=
iff --git a/tests/unit_tests/openvpn/test_socket=2Ec b/tests/unit_tests/ope=
nvpn/test_socket=2Ec
index 0fc9c8b=2E=2E974737e 100644
--- a/tests/unit_tes=
ts/openvpn/test_socket=2Ec
+++ b/tests/unit_tests/openvpn/test_socket=2Ec
@=
@ -115,8 +115,87 @@
                          mapped_ipv4 ? "::255=2E255=2E=
255=2E254" : "::ffff:fffe");
 }
 
+static void
+test_mac_addr_safe(void **s=
tate)
+{
+    const struct
+    {
+        const char *mac;
+        bool e=
xpected;
+    } cases[] =3D {
+        /* valid MAC addresses (1-2 ASCII he=
x digits per octet, 6 octets, 5 colons) */
+        { "00:11:22:33:44:55", =
true }, /* digits only, max length 17 */
+        { "AA:BB:CC:DD:EE:FF", tr=
ue }, /* standard uppercase, max length 17 */
+        { "0a:1B:2c:3D:4e:5F=
", true }, /* mixed case, length 17 */
+        { "0:1:2:3:4:5", true },   =
    /* single-digit octets, min length 11 */
+        { "a:bb:c:dd:e:ff", t=
rue },    /* mixed 1- and 2-digit octets */
+        { "00:00:00:00:00:00",=
 true }, /* all-zero MAC allowed */
+        { "ff:ff:ff:ff:ff:ff", true },=
 /* broadcast MAC allowed */
+        { "01:00:5e:00:00:01", true }, /* mul=
ticast bit allowed */
+        { "02:00:00:00:00:01", true }, /* locally ad=
ministered bit allowed */
+
+        /* NULL and empty / too-short / too-lo=
ng inputs */
+        { NULL, false },
+        { "", false },
+        { "=
aa", false },
+        { "0:0:0:0:00", false },           /* length 10 (< 1=
1), 5 octets */
+        { "00:11:22:33:44:55:66", false }, /* 7 octets, le=
ngth 20 (> 17) */
+
+        /* wrong segment / colon count within [11, 17]=
 length bounds */
+        { "00:11:22:33:44", false }, /* 5 octets, length=
 14 */
+        { "0:0:0:00:00", false },    /* 5 octets at exact min lengt=
h 11 */
+        { "0:1:2:3:4:5:6", false },  /* 7 octets, 6 colons, length=
 13 */
+
+        /* leading, trailing, or consecutive colons (empty segmen=
ts) */
+        { ":00:11:22:33:44:5", false },  /* leading colon, length 1=
7 */
+        { ":1:2:3:4:5:6", false },       /* leading colon, 6 colons, =
length 12 */
+        { "aa:bb:cc:dd:ee:ff:", false }, /* trailing colon, l=
ength 18 */
+        { "0:1:2:3:4:5:", false },       /* trailing 6th colon=
, length 12 */
+        { "0:1:2:3:44:", false },        /* trailing 5th co=
lon at length 11 */
+        { "00::11:22:33:44", false },    /* consecutiv=
e colons, length 15 */
+        { "0:1::2:3:4", false },         /* consecu=
tive colons with 5 colons, length 10 */
+        { "00::1:2:3:4", false }, =
       /* consecutive colons with 5 colons, length 11 */
+        { ":::::"=
, false },              /* colons only */
+        { ":::::::::::", false }=
,        /* 11 colons, length 11 */
+
+        /* 3-digit segments */
+    =
    { "000:1:2:3:4:5", false },      /* 3-digit first octet, length 13 */
+=
        { "0:1:222:3:4:5", false },      /* 3-digit middle octet, length 13=
 */
+        { "0:1:2:3:4:555", false },      /* 3-digit last octet, length=
 13 */
+        { "00:11:22:33:44:555", false }, /* 3-digit last octet, len=
gth 18 */
+
+        /* non-hex, sign, prefix, wrong separator, whitespace,=
 control, trailing chars */
+        { "gg:11:22:33:44:55", false },    /* =
non-hex lowercase */
+        { "00:11:22:33:44:5G", false },    /* non-hex=
 uppercase */
+        { "0x:11:22:33:44:55", false },    /* 0x prefix */
+=
        { "-1:11:22:33:44:55", false },    /* minus sign */
+        { "+1:=
11:22:33:44:55", false },    /* plus sign */
+        { "00-11-22-33-44-55"=
, false },    /* hyphen separator */
+        { "00=2E11=2E22=2E33=2E44=2E5=
5", false },    /* dot separator */
+        { " 0:11:22:33:44:55", false }=
,    /* leading space */
+        { "00:11:22:33:44:5 ", false },    /* tra=
iling space */
+        { "00: 1:22:33:44:55", false },    /* embedded spac=
e inside octet */
+        { "00:11:22:33:44:5\n", false },   /* trailing n=
ewline */
+        { "00:11:22:33:44:5\t", false },   /* trailing tab */
+ =
       { "00:11:22:33:44:5\x7f", false }, /* ASCII DEL control character */=

+        { "00:11:22:33:44:5\xff", false }, /* non-ASCII byte */
+        =
{ "0:1:2:3:4:5x", false },         /* trailing extra character */
+    };
+=

+    for (size_t i =3D 0; i < SIZE(cases); ++i)
+    {
+        bool actua=
l =3D mac_addr_safe(cases[i]=2Emac);
+        if (actual !=3D cases[i]=2Eex=
pected)
+        {
+            fail_msg("mac_addr_safe(\"%s\") returned %d=
, expected %d",
+                     cases[i]=2Emac ? cases[i]=2Emac : "(n=
ull)", actual, cases[i]=2Eexpected);
+        }
+    }
+}
+
 const struct C=
MUnitTest socket_tests[] =3D {
-    cmocka_unit_test(test_add_in6_addr)
+  =
  cmocka_unit_test(test_add_in6_addr),
+    cmocka_unit_test(test_mac_addr_=
safe),
 };
 
 int

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2503?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id:=
 I2d7ae4e21cf8d99893a50a0cc7783f0d36f9beda
Gerrit-Change-Number: 2503
Gerri=
t-PatchSet: 1
Gerrit-Owner: mike=2Eheavenearth@gmail=2Ecom
Gerrit-Reviewer:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvp=
n-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>

--+kxbnYtaxc0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>mike=2Eheavenearth@gmail=2Eco=
m would like Arne Schwabe to <strong>review</strong> this change=2E
</p><p>=
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2503?usp=3Demail">Vie=
w Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">socket_util: require six non-empty octets in =
mac_addr_safe()<br><br>The --lladdr validator checks the character set and =
the maximum<br>length of each run of hex digits, but accepts missing or emp=
ty<br>octets and extra separators=2E On Linux, the string is then parsed<br=
>with sscanf() in set_lladdr_linux() rather than validated by an<br>externa=
l script=2E<br><br>Require six fields of one or two ASCII hex digits separa=
ted by<br>five colons, remove the outdated comment about script-side<br>val=
idation, and add table-driven unit tests in test_socket=2Ec=2E<br><br>Malfo=
rmed --lladdr values are now rejected during option parsing<br>for both loc=
al configurations and pulled options=2E Single-digit<br>octets (e=2Eg=2E &q=
uot;0:1:2:3:4:5&quot;) remain accepted, and no address<br>semantics restric=
tions are added=2E<br><br>Assisted-by: Google Antigravity<br>Change-Id: I2d=
7ae4e21cf8d99893a50a0cc7783f0d36f9beda<br>Signed-off-by: Mike Zhang &lt;mik=
e=2Eheavenearth@gmail=2Ecom&gt;<br>---<br>M src/openvpn/socket_util=2Ec<br>=
M tests/unit_tests/openvpn/test_socket=2Ec<br>2 files changed, 106 insertio=
ns(+), 25 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fam=
ily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eo=
penvpn=2Enet:29418/openvpn refs/changes/03/2503/1</pre><pre style=3D"font-f=
amily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/=
openvpn/socket_util=2Ec b/src/openvpn/socket_util=2Ec</span><br><span>index=
 a049f33=2E=2E6fa0583 100644</span><br><span>--- a/src/openvpn/socket_util=
=2Ec</span><br><span>+++ b/src/openvpn/socket_util=2Ec</span><br><span>@@ -=
639,40 +639,42 @@</span><br><span>         return false;</span><br><span>  =
   }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    /* verify length is within limits */</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    if (strlen(mac_addr) &gt; 17)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* verify length is within limits (mi=
n &quot;0:0:0:0:0:0&quot; =3D 11, max 17) */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    const size_t len =3D strlen(mac_addr);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (len &lt; 11 || len =
&gt; 17)</span><br><span>     {</span><br><span>         return false;</spa=
n><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    /* verify that all chars are either alphanumeric or &#39=
;:&#39; and that no</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
   * alphanumeric substring is greater than 2 chars */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    /* verify that the string consists o=
f exactly 6 non-empty ASCII hex</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+     * octets (1 or 2 hex digits each) separated by 5 &#39;:&#3=
9; characters */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 int nnum =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 int colons =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   for (const char *p =3D mac_addr; *p !=3D &#39;\0&#39;; ++p)</span><br><s=
pan>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        int=
 nnum =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        c=
onst char *p =3D mac_addr;</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        int c;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        while ((c =3D *=
p++))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const =
char c =3D *p;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   if ((c &gt;=3D &#39;0&#39; &amp;&amp; c &lt;=3D &#39;9&#39;) || (c &gt;=
=3D &#39;a&#39; &amp;&amp; c &lt;=3D &#39;f&#39;) || (c &gt;=3D &#39;A&#39;=
 &amp;&amp; c &lt;=3D &#39;F&#39;))</span><br><span>         {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-            if ((c &gt;=3D &#39;0&=
#39; &amp;&amp; c &lt;=3D &#39;9&#39;) || (c &gt;=3D &#39;a&#39; &amp;&amp;=
 c &lt;=3D &#39;f&#39;) || (c &gt;=3D &#39;A&#39; &amp;&amp; c &lt;=3D &#39=
;F&#39;))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                ++nn=
um;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                if=
 (nnum &gt; 2)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
         return false;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-                }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
         }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
 else if (c =3D=3D &#39;:&#39;)</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-                nnum =3D 0;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
            else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         ++nnum;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         if (nnum &gt; 2)</span><br><span>             {</span><br><span>  =
               return false;</span><br><span>             }</span><br><span=
>         }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
else if (c =3D=3D &#39;:&#39;)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            if (nnum =3D=3D 0 || colons &gt;=3D 5)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                return false;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            ++colons;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            nnum =3D 0;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        else</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            return false;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        }</span><br><span>     }</span><br><span> </span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* error-checking is le=
ft to script invoked in lladdr=2Ec */</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    return true;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    return colons =3D=3D 5 &amp;&amp; nnum &gt; 0;</span><br><=
span> }</span><br><span>diff --git a/tests/unit_tests/openvpn/test_socket=
=2Ec b/tests/unit_tests/openvpn/test_socket=2Ec</span><br><span>index 0fc9c=
8b=2E=2E974737e 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_=
socket=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_socket=2Ec</=
span><br><span>@@ -115,8 +115,87 @@</span><br><span>                       =
   mapped_ipv4 ? &quot;::255=2E255=2E255=2E254&quot; : &quot;::ffff:fffe&qu=
ot;);</span><br><span> }</span><br><span> </span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+test_mac_addr_safe(void **state)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    const struct</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 const char *mac;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      bool expected;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    } cases[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        /* valid MAC addresses (1-2 ASCII hex digits per octet, 6 octets, =
5 colons) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 { &quot;00:11:22:33:44:55&quot;, true }, /* digits only, max length 17 */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { &quot;AA:B=
B:CC:DD:EE:FF&quot;, true }, /* standard uppercase, max length 17 */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        { &quot;0a:1B:2c:3=
D:4e:5F&quot;, true }, /* mixed case, length 17 */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        { &quot;0:1:2:3:4:5&quot;, true },  =
     /* single-digit octets, min length 11 */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        { &quot;a:bb:c:dd:e:ff&quot;, true },    =
/* mixed 1- and 2-digit octets */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        { &quot;00:00:00:00:00:00&quot;, true }, /* all-zero =
MAC allowed */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   { &quot;ff:ff:ff:ff:ff:ff&quot;, true }, /* broadcast MAC allowed */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        { &quot;01:00:5=
e:00:00:01&quot;, true }, /* multicast bit allowed */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        { &quot;02:00:00:00:00:01&quot;, =
true }, /* locally administered bit allowed */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        /* NULL and empty / too-short / too-long inputs */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        { NULL, false },</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        { &quot;&quot;,=
 false },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =
&quot;aa&quot;, false },</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        { &quot;0:0:0:0:00&quot;, false },           /* length 10 (&lt=
; 11), 5 octets */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       { &quot;00:11:22:33:44:55:66&quot;, false }, /* 7 octets, length 20 =
(&gt; 17) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        /* wrong segment /=
 colon count within [11, 17] length bounds */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        { &quot;00:11:22:33:44&quot;, false }, /*=
 5 octets, length 14 */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        { &quot;0:0:0:00:00&quot;, false },    /* 5 octets at exact min=
 length 11 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  { &quot;0:1:2:3:4:5:6&quot;, false },  /* 7 octets, 6 colons, length 13 *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        /* leading, trailing, or cons=
ecutive colons (empty segments) */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        { &quot;:00:11:22:33:44:5&quot;, false },  /* leadin=
g colon, length 17 */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        { &quot;:1:2:3:4:5:6&quot;, false },       /* leading colon, 6 co=
lons, length 12 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       { &quot;aa:bb:cc:dd:ee:ff:&quot;, false }, /* trailing colon, length=
 18 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { &qu=
ot;0:1:2:3:4:5:&quot;, false },       /* trailing 6th colon, length 12 */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { &quot;0:1:2=
:3:44:&quot;, false },        /* trailing 5th colon at length 11 */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        { &quot;00::11:22:3=
3:44&quot;, false },    /* consecutive colons, length 15 */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        { &quot;0:1::2:3:4&quot;, f=
alse },         /* consecutive colons with 5 colons, length 10 */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        { &quot;00::1:2:3:4&q=
uot;, false },        /* consecutive colons with 5 colons, length 11 */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        { &quot;:::::&q=
uot;, false },              /* colons only */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        { &quot;:::::::::::&quot;, false },      =
  /* 11 colons, length 11 */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /*=
 3-digit segments */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        { &quot;000:1:2:3:4:5&quot;, false },      /* 3-digit first octet,=
 length 13 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  { &quot;0:1:222:3:4:5&quot;, false },      /* 3-digit middle octet, lengt=
h 13 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { &q=
uot;0:1:2:3:4:555&quot;, false },      /* 3-digit last octet, length 13 */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { &quot;00:1=
1:22:33:44:555&quot;, false }, /* 3-digit last octet, length 18 */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        /* non-hex, sign, prefix, wrong separat=
or, whitespace, control, trailing chars */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        { &quot;gg:11:22:33:44:55&quot;, false },   =
 /* non-hex lowercase */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        { &quot;00:11:22:33:44:5G&quot;, false },    /* non-hex upperc=
ase */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { &qu=
ot;0x:11:22:33:44:55&quot;, false },    /* 0x prefix */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        { &quot;-1:11:22:33:44:55&quot;=
, false },    /* minus sign */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        { &quot;+1:11:22:33:44:55&quot;, false },    /* plus sig=
n */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { &quot=
;00-11-22-33-44-55&quot;, false },    /* hyphen separator */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        { &quot;00=2E11=2E22=2E33=
=2E44=2E55&quot;, false },    /* dot separator */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        { &quot; 0:11:22:33:44:55&quot;, fals=
e },    /* leading space */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        { &quot;00:11:22:33:44:5 &quot;, false },    /* trailing sp=
ace */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { &qu=
ot;00: 1:22:33:44:55&quot;, false },    /* embedded space inside octet */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { &quot;00:11=
:22:33:44:5\n&quot;, false },   /* trailing newline */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        { &quot;00:11:22:33:44:5\t&quot;=
, false },   /* trailing tab */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        { &quot;00:11:22:33:44:5\x7f&quot;, false }, /* ASCII D=
EL control character */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        { &quot;00:11:22:33:44:5\xff&quot;, false }, /* non-ASCII byte =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { &quot;0=
:1:2:3:4:5x&quot;, false },         /* trailing extra character */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    for (size_t i =3D 0; i &lt; SIZE(cases); ++i)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        bool actual =3D mac_addr_safe(cases[=
i]=2Emac);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        i=
f (actual !=3D cases[i]=2Eexpected)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            fail_msg(&quot;mac_addr_safe(\&quot;%s\&quot;) returned %=
d, expected %d&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                     cases[i]=2Emac ? cases[i]=2Emac : &quot;(null)&quot;=
, actual, cases[i]=2Eexpected);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> const struct=
 CMUnitTest socket_tests[] =3D {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    cmocka_unit_test(test_add_in6_addr)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    cmocka_unit_test(test_add_in6_addr),</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    cmocka_unit_test(te=
st_mac_addr_safe),</span><br><span> };</span><br><span> </span><br><span> i=
nt</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2503?usp=3Demail">change 2503</a>=2E To unsubscribe, or for=
 help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http:/=
/schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"=
http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2503?usp=3Demail"/><meta itemprop=3D"name" c=
ontent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-M=
essageType: newchange </div>
<div style=3D"display:none"> Gerrit-Project: o=
penvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<di=
v style=3D"display:none"> Gerrit-Change-Id: I2d7ae4e21cf8d99893a50a0cc7783f=
0d36f9beda </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2503 <=
/div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"=
display:none"> Gerrit-Owner: mike=2Eheavenearth@gmail=2Ecom </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--+kxbnYtaxc0=--


--===============2781500447724317798==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2781500447724317798==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2781500447724317798==--

