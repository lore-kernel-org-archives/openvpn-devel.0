Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57620606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KOjM9Mne;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YOYXcW9n;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TjUb7I9A;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=E1YoEaFa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U009BglkYnZJSgsDSBt5ZUBiryH8Be3CQqz6WGeiWdU=; b=KOjM9MneUM98PaO/kxQ/E1sn6O
	y9RU+s7wqhXwhQ4DXWLHZHXxAnXB65njXILMX7ZHtF3gvBWvlgJn/6BhUxl1riCrqQ4d+XqpCfSl9
	agMSFwe/P45u+/4dYA5sy9Mq64o1dCbK/ytHgcEbQLtTUfI7rfguLDamkOUjDDC6UHIM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfdn9-000000005hL-2six;
	Mon, 21 Dec 2026 13:51:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfdn8-000000005hF-1oDh
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 13:51:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xtuXGb6oVj8qw7V0QiyGfgFBtv7tVS2K4qpIlJv7Z0g=; b=YOYXcW9nUhvBQkjfV2aR/cgEzX
 Ik+U9nrKsWkmyTm9DTtIEAFU2GSUE2F7uUFHJ2gJAmhm9UQ0Hgpt9ODhD3trzlRH8fCFrg6zYmfSF
 jnfcoDHuhGKcPNgDPzj25erM5j4OVpw0Db9/4p8oSpU1Z7VrVQMPnVA8lAELatKV+CJI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xtuXGb6oVj8qw7V0QiyGfgFBtv7tVS2K4qpIlJv7Z0g=; b=TjUb7I9At0OXsOP+IF7q9OU4sC
 XzzNKJ8RpPJHi84aJghRzsNT3mlDw53fRBd/U6WfiW7YdPqb8acQ6l9NN0gnEPxGCKelegQmQcpjB
 4W88cGNnpCVOIyMGT2sv84zyX/TS7NgXra1sNYc4M4hOx2rYmRoK//Pz+ClW+JAvZc+Y=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfdn4-000000003md-05kj for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 13:51:06 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4efce145bd7so642363f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 05:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797861055; x=1798465855; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xtuXGb6oVj8qw7V0QiyGfgFBtv7tVS2K4qpIlJv7Z0g=;
 b=E1YoEaFaCLnF5v9GZU+zEikZApIh+OE4hNBeCbUYnS6P38xPFqN03RZ7ufpahHCPIv
 +EOnOo9WoS3Mn5d5a40O34q/O941n3KIJfcd2xTbGAEgFGBsdWrhY8TIacV7DJYeWEzQ
 YRZFAurY/W0L+dpIh1p9DEhmrUh8G3qRQQ1npay/B60WqQenjTveUg5vnUKLZjVHlKK1
 7LbS+xQ2e69E/Mjhr3qCw20AlL0jO+Y7Vs1jPKI5gC+KfmpzkIm2SvHj5MIjJi3Fea+H
 m0tWMV/rR/TpmVYSAEmrYyvHMaHmEgE55CabeU+3T2nKuTjD4xhY8FDhYqUEjd4FdQ/8
 vZfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861055; x=1798465855;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=xtuXGb6oVj8qw7V0QiyGfgFBtv7tVS2K4qpIlJv7Z0g=;
 b=L0YTTC+BkAGXRwHrfqTRFIr95uKjwRwxzksgaNxaADAy7CTjLiZdRUBQoME+iPjqKZ
 XZTomOhAoElo461S0SqB8oueH91XMLwDTX/g4vHLd13ggSaQMjQ09BjlRg2UYhETh0FL
 UlEN553Sdz2UBPfnz3M2ajJvGVTeanptwqhThYqfBwHR6ji8vzXQSwzx4+GmQXmPH8PV
 5wan88C35iok6yhgsRub/F1VI6McNsP/wgwPOgflVn3fx5iOEtoJXq2LS3n4URlJtE/c
 kGeeSQd0EITX/I5wr+RlSTg7FaB6FRW3cbRN/YiLwO141kVNMQdf4vvyz1zpyb72Ckx2
 IliQ==
X-Gm-Message-State: AB4q+uHr78lbo2WAcrZtekr2USwVVyyHemxeiylF8LDuwot5L42CQgKm
 QEeaz2xWvawUoOwckj8TIwVepqZvf7xpbWsnmXM5LWsNjVXehPTcarnBsuy126FQggHcCULX+HE
 NCb0HjmJgJ/U0AYxVmjyKS8TTtIbxv7pnwPVLYGwVKOh9a64BeKtiD/3TRXuUC+DvEdJpubeQec
 GCLFi9TQ==
X-Gm-Gg: AZFdTZdpkE1o4rXa3LNUqCDBDfAPeG1IKvGUnRB7Qcvk4OOXUIT6WMRg+R43JWOaJ8h
 dcaOsSAIQOpKdJebcg6f6LechxL8I9+AZxOTXjo1l/V+xL5ezxYdRyURB2V9cnmaUfmOr92IVrc
 M1KmZMFR4LrRukYdzdEXnZzzEKkvkvXvtcZ5lk5R2jh4JwLhMey23bRJnbVFGJvKld+aS2LOued
 vZBlh7bkr4JPtrXTSBbn2Kz+DPK1beRA78UwhjzTmQH8SRTAYrcLtt9ISbMREvXT8+/zCDEwc2c
 /G0Z4LgUe+MrMC06mWstsp8VCgiKT868AlzTLI9c4J5v9xNgpXR5m423OIG4koaEB408ROLNjv0
 smuCERq0ElsqTSQbdFqogxja3RHeK+o3oFl53+VJpajJVmVr/O0PT5Hk6OaljvjfnY1I2c7KPzu
 0phuNArNC/CnMLSHmvbQzySUpbkNTfokA8vrBRu/0yddK2xOqKR651iyl4bbrmaNZmHZTqG+KC8
 mNeiSt+xLi6nrFedxcYkzqQj0VoQkUlTampw9olwAipU1yOHFYbEUup+tpQlVlLeGCiYowscqs2
 Njaq17mfxY10Lptmkc45cMxHm2EvUELLs04FYX/bPpSWyG7W1QrhpXcHbvsm/L5zUNGgcXUCJ0y
 tPPVZQ/LkCeiqiZhrWq4S2Y/2JUwnQ6pLMFsRlq1NRHE8H7abxNykt7nHVj6UGorYzGzP0MhCaR
 07Y7U/GWlH4l5fdmDIOYT1kw1P25f1YFFDfCr6azO4jLy2Id9T4x5wCKXSiKo=
X-Received: by 2002:a05:6000:2285:b0:4ef:df90:e893 with SMTP id
 ffacd0b85a97d-4efdf90eac1mr3978700f8f.36.1797861055087; 
 Mon, 21 Dec 2026 05:50:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef44748f1dsm15797263f8f.21.2026.12.21.05.50.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 05:50:54 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 13:50:53 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ief49103daf279f81812be7cbb9ef1f88db8457d2
X-Gerrit-Change-Number: 2423
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2423?usp=email>
X-Gerrit-Commit: a55399721dc603ad050f3ca9434038dcf1991996
In-Reply-To: <gerrit.1797004363000.Ief49103daf279f81812be7cbb9ef1f88db8457d2@gerrit.openvpn.net>
References: <gerrit.1797004363000.Ief49103daf279f81812be7cbb9ef1f88db8457d2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkllZjQ5MTAzZGFmMjc5ZjgxODEyYmU3Y2JiOWVmMWY4OGRiODQ1N2QyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6a74128d53ef156cbe567c085e717a7ed31a97fd-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfdn4-000000003md-05kj
Subject: [Openvpn-devel] [M] Change in openvpn[master]: plugin: Document
 actual syntax for --plugin and cleanup related code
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2623099190355869461=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2623099190355869461==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="yucamWxsXnw="; charset=UTF-8

--yucamWxsXnw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like y=
ou to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2423?usp=3Demail

to look at the new patch set (#4)=2E

The f=
ollowing approvals got outdated and were removed:
Code-Review-1 by R=C4=83z=
van Cojocaru


Change subject: plugin: Document actual syntax for --plugin =
and cleanup related code
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

plugin: Document actual syntax for --plugin and cleanup relat=
ed code

- Document that multiple args are supported as an alternative
  to=
 a string of args=2E This is definitely intentional, see
  commit 3f181eaa3=
24892845e0857d80c154512d9e8c59c=2E
- Make make_arg_array static, only used =
by make_extended_arg_array
- Remove inline support in make_extended_arg_arr=
ay, unused=2E
- Add doxygen documentation for make_extended_arg_array=2E
- =
Simplify make_extended_arg_array, most of these cases lead
  to the same re=
sult=2E
- Simplify make_arg_array since it now called in less variants=2E
-=
 Change make_arg_copy to create an actual copy to make result
  of make_ext=
ended_arg_array consistent=2E
- Fix sign conversion warnings in misc=2Ec=2E=


Change-Id: Ief49103daf279f81812be7cbb9ef1f88db8457d2
Signed-off-by: Frank=
 Lichtenheld <frank@lichtenheld=2Ecom>
---
M doc/README=2Eplugins
M doc/man=
-sections/plugin-options=2Erst
M src/openvpn/misc=2Ec
M src/openvpn/misc=2E=
h
M src/openvpn/plugin=2Ec
5 files changed, 46 insertions(+), 89 deletions(=
-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/23/=
2423/4

diff --git a/doc/README=2Eplugins b/doc/README=2Eplugins
index 6e49=
0c5=2E=2E2b6b7f0 100644
--- a/doc/README=2Eplugins
+++ b/doc/README=2Eplugi=
ns
@@ -1,7 +1,7 @@
 OpenVPN Plugins
 ---------------
 
-Starting with OpenV=
PN 2=2E0-beta17, compiled plugin modules are
+In OpenVPN 2, compiled plugin=
 modules are
 supported on any *nix OS which includes libdl or on Windows=
=2E
 One or more modules may be loaded into OpenVPN using
 the --plugin dir=
ective, and each plugin module is capable of
diff --git a/doc/man-sections/=
plugin-options=2Erst b/doc/man-sections/plugin-options=2Erst
index 9266429=
=2E=2E8975992 100644
--- a/doc/man-sections/plugin-options=2Erst
+++ b/doc/=
man-sections/plugin-options=2Erst
@@ -11,14 +11,19 @@
   ::
 
      plugin =
module-name
-     plugin module-name "arguments"
+     plugin module-name "=
arg1 arg2"
+     plugin module-name arg1 arg2
 
   The ``module-name`` need=
s to be the first
-  argument, indicating the plug-in to load=2E  The secon=
d argument is an
-  optional init string which will be passed directly to t=
he plug-in=2E
-  If the init consists of multiple arguments it must be encl=
osed in
-  double-quotes (\")=2E  Multiple plugin modules may be loaded int=
o one
-  OpenVPN process=2E
+  argument, indicating the plug-in to load=2E =
All further arguments
+  are passed to the plugin's init function=2E You ca=
n either specify
+  them as one string enclosed in double-quotes (\") which=
 will be
+  parsed and splitted on whitespace or as individual arguments
+ =
 which will be copied verbatim=2E If any argument needs to contain
+  white=
space then you need to use the second form=2E
+
+  Multiple plugin modules =
may be loaded into one OpenVPN process by
+  specifying ``--plugin`` multip=
le times=2E
 
   The ``module-name`` argument can be just a filename or a f=
ilename
   with a relative or absolute path=2E The format of the filename a=
nd path
diff --git a/src/openvpn/misc=2Ec b/src/openvpn/misc=2Ec
index 3986=
a31=2E=2E6e981ae 100644
--- a/src/openvpn/misc=2Ec
+++ b/src/openvpn/misc=
=2Ec
@@ -72,11 +72,6 @@
 #endif
 }
 
-#if defined(__GNUC__) || defined(__cl=
ang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign=
-conversion"
-#endif
-
 #ifdef ENABLE_MANAGEMENT
 /* Get username/password =
from the management interface */
 static bool
@@ -562,61 +557,27 @@
     re=
turn string_mod_const(str, CC_PRINT, CC_CRLF, '=2E', gc);
 }
 
-const char =
**
+/** create a new array of arguments from @p first and parsing @p parms
=
+ *  according to parse_line()=2E The array itself and all strings will
+ *=
  be allocated in @p gc=2E
+ */
+static const char **
 make_arg_array(const=
 char *first, const char *parms, struct gc_arena *gc)
 {
     char **ret =
=3D NULL;
-    int base =3D 0;
-    const int max_parms =3D MAX_PARMS + 2;
=
+    const size_t array_size =3D MAX_PARMS + 2; /* first plus 0 termination=
 */
     int n =3D 0;
 
-    /* alloc return array */
-    ALLOC_ARRAY_CLEA=
R_GC(ret, char *, max_parms, gc);
-
-    /* process first parameter, if pro=
vided */
-    if (first)
-    {
-        ret[base++] =3D string_alloc(first=
, gc);
-    }
-
-    if (parms)
-    {
-        n =3D parse_line(parms, &re=
t[base], max_parms - base - 1, "make_arg_array", 0, M_WARN, gc);
-        A=
SSERT(n >=3D 0 && n + base + 1 <=3D max_parms);
-    }
-    ret[base + n] =
=3D NULL;
-
-    return (const char **)ret;
-}
-
-static const char **
-mak=
e_inline_array(const char *str, struct gc_arena *gc)
-{
-    char line[OPTI=
ON_LINE_SIZE];
-    struct buffer buf;
-    int len =3D 0;
-    char **ret =
=3D NULL;
-    int i =3D 0;
-
-    buf_set_read(&buf, (const uint8_t *)str,=
 strlen(str));
-    while (buf_parse(&buf, '\n', line, sizeof(line)))
-    =
{
-        ++len;
-    }
+    ASSERT(first);
+    ASSERT(parms);
 
     /* =
alloc return array */
-    ALLOC_ARRAY_CLEAR_GC(ret, char *, len + 1, gc);
=
+    ALLOC_ARRAY_CLEAR_GC(ret, char *, array_size, gc);
 
-    buf_set_read=
(&buf, (const uint8_t *)str, strlen(str));
-    while (buf_parse(&buf, '\n'=
, line, sizeof(line)))
-    {
-        chomp(line);
-        ASSERT(i < len=
);
-        ret[i] =3D string_alloc(skip_leading_whitespace(line), gc);
-  =
      ++i;
-    }
-    ASSERT(i <=3D len);
-    ret[i] =3D NULL;
+    ret[0=
] =3D string_alloc(first, gc);
+    n =3D parse_line(parms, &ret[1], MAX_PA=
RMS, "make_arg_array", 0, M_WARN, gc);
+    ASSERT(n >=3D 0 && n <=3D MAX_P=
ARMS);
+
     return (const char **)ret;
 }
 
@@ -625,42 +586,30 @@
 {
    =
 char **ret =3D NULL;
     const int len =3D string_array_len((const char *=
*)p);
-    const int max_parms =3D len + 1;
-    int i;
 
     /* alloc ret=
urn array */
-    ALLOC_ARRAY_CLEAR_GC(ret, char *, max_parms, gc);
+    AL=
LOC_ARRAY_CLEAR_GC(ret, char *, (size_t)len + 1, gc);
 
-    for (i =3D 0; =
i < len; ++i)
+    for (int i =3D 0; i < len; ++i)
     {
-        ret[i] =
=3D p[i];
+        ret[i] =3D string_alloc(p[i], gc);
     }
 
     return =
(const char **)ret;
 }
 
 const char **
-make_extended_arg_array(char **p, =
bool is_inline, struct gc_arena *gc)
+make_extended_arg_array(char **p, str=
uct gc_arena *gc)
 {
     const int argc =3D string_array_len((const char *=
*)p);
-    if (is_inline)
+    if (argc =3D=3D 2)
     {
-        return ma=
ke_inline_array(p[0], gc);
-    }
-    else if (argc =3D=3D 0)
-    {
-    =
    return make_arg_array(NULL, NULL, gc);
-    }
-    else if (argc =3D=3D=
 1)
-    {
-        return make_arg_array(p[0], NULL, gc);
-    }
-    else=
 if (argc =3D=3D 2)
-    {
+        /* parse second argument with parse_lin=
e() */
         return make_arg_array(p[0], p[1], gc);
     }
     else
   =
  {
+        /* just copy the array */
         return make_arg_copy(p, gc)=
;
     }
 }
@@ -737,7 +686,8 @@
     int state =3D 0;
     while (*line)
  =
   {
-        const uint8_t c =3D *line;
+        /* cast for is* */
+     =
   const unsigned char c =3D (unsigned char)*line;
         switch (state)
=
         {
             case 0:
@@ -767,10 +717,6 @@
     return (state =3D=
=3D 2);
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diag=
nostic pop
-#endif
-
 void
 output_peer_info_env(struct env_set *es, const =
char *peer_info)
 {
diff --git a/src/openvpn/misc=2Eh b/src/openvpn/misc=2E=
h
index 76bcac3=2E=2Edb9c97af 100644
--- a/src/openvpn/misc=2Eh
+++ b/src/o=
penvpn/misc=2Eh
@@ -38,11 +38,17 @@
 /* Set standard file descriptors to /d=
ev/null */
 void set_std_files_to_null(bool stdin_only);
 
-/* Make arrays =
of strings */
-
-const char **make_arg_array(const char *first, const char =
*parms, struct gc_arena *gc);
-
-const char **make_extended_arg_array(char =
**p, bool is_inline, struct gc_arena *gc);
+/** Convert
+ *  <tt>[ "first",=
 "some options for first" ]</tt>
+ *  into
+ *  <tt>[ "first", "some", "opt=
ions", "for", "first" ]</tt>
+ *  by parsing the option string with parse_l=
ine()=2E
+ *  But if the input is already
+ *  <tt>[ "first", "some", "opti=
ons" ]</tt>
+ *   then the array is copied=2E
+ *   @return array allocated=
 in @p gc
+ */
+const char **make_extended_arg_array(char **p, struct gc_ar=
ena *gc);
 
 /*
  * Get and store a username/password
diff --git a/src/open=
vpn/plugin=2Ec b/src/openvpn/plugin=2Ec
index 2872265=2E=2E6d401f3 100644
-=
-- a/src/openvpn/plugin=2Ec
+++ b/src/openvpn/plugin=2Ec
@@ -169,7 +169,7 @=
@
     if (list->n < MAX_PLUGINS)
     {
         struct plugin_option *o =
=3D &list->plugins[list->n++];
-        o->argv =3D make_extended_arg_array=
(p, false, gc);
+        o->argv =3D make_extended_arg_array(p, gc);
      =
   if (o->argv[0])
         {
             o->so_pathname =3D o->argv[0];

=
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Dem=
ail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ief49103daf279f=
81812be7cbb9ef1f88db8457d2
Gerrit-Change-Number: 2423
Gerrit-PatchSet: 4
Ge=
rrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojoca=
ru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--yucamWxsXnw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>Frank Lichtenheld <strong>uploaded patch set #4</strong> to thi=
s change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/242=
3?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review-1 by R=C4=83zvan Cojocaru</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">plu=
gin: Document actual syntax for --plugin and cleanup related code<br><br>- =
Document that multiple args are supported as an alternative<br>  to a strin=
g of args=2E This is definitely intentional, see<br>  commit 3f181eaa324892=
845e0857d80c154512d9e8c59c=2E<br>- Make make_arg_array static, only used by=
 make_extended_arg_array<br>- Remove inline support in make_extended_arg_ar=
ray, unused=2E<br>- Add doxygen documentation for make_extended_arg_array=
=2E<br>- Simplify make_extended_arg_array, most of these cases lead<br>  to=
 the same result=2E<br>- Simplify make_arg_array since it now called in les=
s variants=2E<br>- Change make_arg_copy to create an actual copy to make re=
sult<br>  of make_extended_arg_array consistent=2E<br>- Fix sign conversion=
 warnings in misc=2Ec=2E<br><br>Change-Id: Ief49103daf279f81812be7cbb9ef1f8=
8db8457d2<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&g=
t;<br>---<br>M doc/README=2Eplugins<br>M doc/man-sections/plugin-options=2E=
rst<br>M src/openvpn/misc=2Ec<br>M src/openvpn/misc=2Eh<br>M src/openvpn/pl=
ugin=2Ec<br>5 files changed, 46 insertions(+), 89 deletions(-)<br><br></pre=
><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spa=
ce: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/cha=
nges/23/2423/4</pre><pre style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;"><span>diff --git a/doc/README=2Eplugins b/doc/README=2Eplu=
gins</span><br><span>index 6e490c5=2E=2E2b6b7f0 100644</span><br><span>--- =
a/doc/README=2Eplugins</span><br><span>+++ b/doc/README=2Eplugins</span><br=
><span>@@ -1,7 +1,7 @@</span><br><span> OpenVPN Plugins</span><br><span> --=
-------------</span><br><span> </span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-Starting with OpenVPN 2=2E0-beta17, compiled plugin modules are</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+In OpenVPN 2, compile=
d plugin modules are</span><br><span> supported on any *nix OS which includ=
es libdl or on Windows=2E</span><br><span> One or more modules may be loade=
d into OpenVPN using</span><br><span> the --plugin directive, and each plug=
in module is capable of</span><br><span>diff --git a/doc/man-sections/plugi=
n-options=2Erst b/doc/man-sections/plugin-options=2Erst</span><br><span>ind=
ex 9266429=2E=2E8975992 100644</span><br><span>--- a/doc/man-sections/plugi=
n-options=2Erst</span><br><span>+++ b/doc/man-sections/plugin-options=2Erst=
</span><br><span>@@ -11,14 +11,19 @@</span><br><span>   ::</span><br><span>=
 </span><br><span>      plugin module-name</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-     plugin module-name &quot;arguments&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+     plugin module-name &quo=
t;arg1 arg2&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
   plugin module-name arg1 arg2</span><br><span> </span><br><span>   The ``=
module-name`` needs to be the first</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-  argument, indicating the plug-in to load=2E  The second arg=
ument is an</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  optional=
 init string which will be passed directly to the plug-in=2E</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-  If the init consists of multiple a=
rguments it must be enclosed in</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-  double-quotes (\&quot;)=2E  Multiple plugin modules may be load=
ed into one</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  OpenVPN =
process=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  argumen=
t, indicating the plug-in to load=2E All further arguments</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+  are passed to the plugin&#39;s ini=
t function=2E You can either specify</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+  them as one string enclosed in double-quotes (\&quot;) w=
hich will be</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  parse=
d and splitted on whitespace or as individual arguments</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  which will be copied verbatim=2E If a=
ny argument needs to contain</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+  whitespace then you need to use the second form=2E</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+  Multiple plugin modules may be loaded into one Ope=
nVPN process by</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  sp=
ecifying ``--plugin`` multiple times=2E</span><br><span> </span><br><span> =
  The ``module-name`` argument can be just a filename or a filename</span><=
br><span>   with a relative or absolute path=2E The format of the filename =
and path</span><br><span>diff --git a/src/openvpn/misc=2Ec b/src/openvpn/mi=
sc=2Ec</span><br><span>index 3986a31=2E=2E6e981ae 100644</span><br><span>--=
- a/src/openvpn/misc=2Ec</span><br><span>+++ b/src/openvpn/misc=2Ec</span><=
br><span>@@ -72,11 +72,6 @@</span><br><span> #endif</span><br><span> }</spa=
n><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defi=
ned(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-#pragma GCC diagnostic push</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&=
quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #ifdef ENABLE=
_MANAGEMENT</span><br><span> /* Get username/password from the management i=
nterface */</span><br><span> static bool</span><br><span>@@ -562,61 +557,27=
 @@</span><br><span>     return string_mod_const(str, CC_PRINT, CC_CRLF, &#=
39;=2E&#39;, gc);</span><br><span> }</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-const char **</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/** create a new array of arguments from @p firs=
t and parsing @p parms</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *  according to parse_line()=2E The array itself and all strings will</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  be allocated in @=
p gc=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+static const char **</span><=
br><span> make_arg_array(const char *first, const char *parms, struct gc_ar=
ena *gc)</span><br><span> {</span><br><span>     char **ret =3D NULL;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    int base =3D 0;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    const int max_parms =3D M=
AX_PARMS + 2;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    co=
nst size_t array_size =3D MAX_PARMS + 2; /* first plus 0 termination */</sp=
an><br><span>     int n =3D 0;</span><br><span> </span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    /* alloc return array */</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR_GC(ret, char *, max=
_parms, gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    /* process first parameter=
, if provided */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    i=
f (first)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        ret[base++] =3D stri=
ng_alloc(first, gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    if (parms)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        n =3D parse_line(parms, &amp;ret[base], max_parms -=
 base - 1, &quot;make_arg_array&quot;, 0, M_WARN, gc);</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        ASSERT(n &gt;=3D 0 &amp;&amp; n + =
base + 1 &lt;=3D max_parms);</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ret[b=
ase + n] =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    return (const char *=
*)ret;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-static const char **</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-make_inline_array(const char *str, struct gc_arena *gc)</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    char line[OPTION_LINE_SIZE];</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    struct buffer buf;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    int len =3D 0;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    char **ret =3D NULL;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    int i =3D 0;</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    buf_set_read(&amp;buf, (const uint8_t *)str, strlen(s=
tr));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    while (buf_p=
arse(&amp;buf, &#39;\n&#39;, line, sizeof(line)))</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        ++len;</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSER=
T(first);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT=
(parms);</span><br><span> </span><br><span>     /* alloc return array */</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR_GC=
(ret, char *, len + 1, gc);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    ALLOC_ARRAY_CLEAR_GC(ret, char *, array_size, gc);</span><br><s=
pan> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    buf_set_read=
(&amp;buf, (const uint8_t *)str, strlen(str));</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    while (buf_parse(&amp;buf, &#39;\n&#39;, line,=
 sizeof(line)))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        chomp(line);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        ASSERT(i &lt; l=
en);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        ret[i] =
=3D string_alloc(skip_leading_whitespace(line), gc);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        ++i;</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    ASSERT(i &lt;=3D len);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    ret[i] =3D NULL;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    ret[0] =3D string_alloc(first, gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    n =3D parse_line(parms, &amp;ret[1], =
MAX_PARMS, &quot;make_arg_array&quot;, 0, M_WARN, gc);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    ASSERT(n &gt;=3D 0 &amp;&amp; n &lt;=
=3D MAX_PARMS);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span>     return (const char **)ret;</span><br><span> }</span><br><=
span> </span><br><span>@@ -625,42 +586,30 @@</span><br><span> {</span><br><=
span>     char **ret =3D NULL;</span><br><span>     const int len =3D strin=
g_array_len((const char **)p);</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    const int max_parms =3D len + 1;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    int i;</span><br><span> </span><br><span>     /=
* alloc return array */</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    ALLOC_ARRAY_CLEAR_GC(ret, char *, max_parms, gc);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR_GC(ret, char *, (=
size_t)len + 1, gc);</span><br><span> </span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    for (i =3D 0; i &lt; len; ++i)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; len; ++i)</s=
pan><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       ret[i] =3D p[i];</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        ret[i] =3D string_alloc(p[i], gc);</span><br><span>     }</span=
><br><span> </span><br><span>     return (const char **)ret;</span><br><spa=
n> }</span><br><span> </span><br><span> const char **</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-make_extended_arg_array(char **p, bool is_i=
nline, struct gc_arena *gc)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+make_extended_arg_array(char **p, struct gc_arena *gc)</span><br><s=
pan> {</span><br><span>     const int argc =3D string_array_len((const char=
 **)p);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (is_inl=
ine)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (argc =
=3D=3D 2)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        return make_inline_array(p[0], gc);</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    else if (argc =3D=3D 0)</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        return make_arg_array(NULL, NULL, gc);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    else if (argc =3D=3D 1)</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        return make_arg_array(p[0], NULL, gc);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    else if (argc =3D=3D 2)</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        /* parse second argument with parse_line() */</span><br><sp=
an>         return make_arg_array(p[0], p[1], gc);</span><br><span>     }</=
span><br><span>     else</span><br><span>     {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        /* just copy the array */</span><br><sp=
an>         return make_arg_copy(p, gc);</span><br><span>     }</span><br><=
span> }</span><br><span>@@ -737,7 +686,8 @@</span><br><span>     int state =
=3D 0;</span><br><span>     while (*line)</span><br><span>     {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        const uint8_t c =3D *lin=
e;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* cast f=
or is* */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        co=
nst unsigned char c =3D (unsigned char)*line;</span><br><span>         swit=
ch (state)</span><br><span>         {</span><br><span>             case 0:<=
/span><br><span>@@ -767,10 +717,6 @@</span><br><span>     return (state =3D=
=3D 2);</span><br><span> }</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-</span><br><span> void</span><br><span> =
output_peer_info_env(struct env_set *es, const char *peer_info)</span><br><=
span> {</span><br><span>diff --git a/src/openvpn/misc=2Eh b/src/openvpn/mis=
c=2Eh</span><br><span>index 76bcac3=2E=2Edb9c97af 100644</span><br><span>--=
- a/src/openvpn/misc=2Eh</span><br><span>+++ b/src/openvpn/misc=2Eh</span><=
br><span>@@ -38,11 +38,17 @@</span><br><span> /* Set standard file descript=
ors to /dev/null */</span><br><span> void set_std_files_to_null(bool stdin_=
only);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-/* Make arrays of strings */</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-const char =
**make_arg_array(const char *first, const char *parms, struct gc_arena *gc)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-const char **make_extended_arg_array(char=
 **p, bool is_inline, struct gc_arena *gc);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+/** Convert</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ *  &lt;tt&gt;[ &quot;first&quot;, &quot;some options for f=
irst&quot; ]&lt;/tt&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ *  into</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  &lt=
;tt&gt;[ &quot;first&quot;, &quot;some&quot;, &quot;options&quot;, &quot;fo=
r&quot;, &quot;first&quot; ]&lt;/tt&gt;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *  by parsing the option string with parse_line()=2E</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  But if the input =
is already</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  &lt;t=
t&gt;[ &quot;first&quot;, &quot;some&quot;, &quot;options&quot; ]&lt;/tt&gt=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   then the arra=
y is copied=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   =
@return array allocated in @p gc</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+con=
st char **make_extended_arg_array(char **p, struct gc_arena *gc);</span><br=
><span> </span><br><span> /*</span><br><span>  * Get and store a username/p=
assword</span><br><span>diff --git a/src/openvpn/plugin=2Ec b/src/openvpn/p=
lugin=2Ec</span><br><span>index 2872265=2E=2E6d401f3 100644</span><br><span=
>--- a/src/openvpn/plugin=2Ec</span><br><span>+++ b/src/openvpn/plugin=2Ec<=
/span><br><span>@@ -169,7 +169,7 @@</span><br><span>     if (list-&gt;n &lt=
; MAX_PLUGINS)</span><br><span>     {</span><br><span>         struct plugi=
n_option *o =3D &amp;list-&gt;plugins[list-&gt;n++];</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        o-&gt;argv =3D make_extended_arg_ar=
ray(p, false, gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       o-&gt;argv =3D make_extended_arg_array(p, gc);</span><br><span>     =
    if (o-&gt;argv[0])</span><br><span>         {</span><br><span>         =
    o-&gt;so_pathname =3D o-&gt;argv[0];</span><br></pre><p>To view, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Demail">cha=
nge 2423</a>=2E To unsubscribe, or for help writing mail filters, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: Ief49103daf279f81812be7cbb9ef1f88db8457d2 </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 2423 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Fran=
k Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mai=
lbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </di=
v>

</body></html>
--yucamWxsXnw=--


--===============2623099190355869461==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2623099190355869461==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2623099190355869461==--

