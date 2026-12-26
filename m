Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29656606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Mtv7ytzp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GOh9Sz1N;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=czQ84iQq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EfmsPS7G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=vZzRZgTbgtgU8vbxtR7KGHXg51MkaYWkcqV3EFBT7WQ=; b=Mtv7ytzp4MOcNB8E0HT4BJSeRz
	jpq42FBW5HJtiZ8wtVKQnwn57VWiWtbLCm4+5DCcGowXfv8Sd7KfplW9/mtXKKFKMdj2GsBy00moL
	noug/60Bwn/NG0tZjuftfo9haXipDKqKVXPNkVhEe9thpjArTDFaFy6dHRedfpqMvm14=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhQtA-000000006hL-3bFv;
	Sat, 26 Dec 2026 12:28:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhQt9-000000006hE-1VYR
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:28:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tXlUwwyWj9o8ZWol3AOLwGbBjbPAgxuszwspx/tNAmA=; b=GOh9Sz1NY0LFoBopuAbvB0wL95
 Ql9eKUkTC49hjudJBpvmfitwpj5NjX03C+gi2q6E/FencAYa4umbn5V8gK/L747JaMYvjSWeEPoPu
 K69XYqfXM0ZBOyWrev7y2/YWBBoKhLcHCoxf/eOg9t8k7+kQaquEbLnL91utszJkA9B0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tXlUwwyWj9o8ZWol3AOLwGbBjbPAgxuszwspx/tNAmA=; b=czQ84iQq/aCXnECiY/o0Ieyv17
 /4WU8mimn8gsS3eaMSOq8JfqpEGfqnC1FjhyIN7j2oMCPFJYTVnqWlMKzi+6HtFJ1oFEUkUdiN1BO
 Z51kda32O5/wfs5m1g7wn2hxIRsEA4U/1hOFvPudO5P8vVKsDBOpPoQZpDnpqutC9mzk=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhQt7-000000006bs-3mK8 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:28:43 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso32232755e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 04:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798288115; x=1798892915; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=tXlUwwyWj9o8ZWol3AOLwGbBjbPAgxuszwspx/tNAmA=;
 b=EfmsPS7GNh9NLUvGmcNqUBsr4gijl+DPpTRKcecj5lkxhxtE392uuQr13Si0F2UbAd
 VEb/GclCQKBPBpP4zwDZvuEsb4Asm1MpqtAPHi+aqnZ88kVte3eTSRHDP2M7wg6OTrMK
 bJX1h6Sa/oa7uacwXwFvYgKF9Xx+uaQUw9VpHaRBY7hm5edLB/SKioZn81l7d571Jx1S
 itEE+fxeeeWzcxie41wrxAEBrxrvUtQnLIZlTApjMsAhFo5L0ktjnd9ymcVtINITCrEY
 deNyPBrFwoNYfVZq4xNWvhDs12fOhoZGgmSv/TnTskgIaJlUsTb6FrJwubfM92A/o3Lh
 d4oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798288115; x=1798892915;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tXlUwwyWj9o8ZWol3AOLwGbBjbPAgxuszwspx/tNAmA=;
 b=Tj2M9nEuTzArlhvpwNBmav5B2djnbb9XyZLhnoegpp9NxZqWST+IQ5tq60NUUUnMwJ
 noPXbhze3IPiDR6Ecw6t8lGmhgNrLTZR5sT7Ql6XSZ9HtlyodwnTw+7Pc38ECCAU+1mi
 CUuZT60WcDHtRNZ/qhVk2xHRsx6Vu7RNzgM3gFX/GJAZUrUKmpdEM6eGDbmy532mMFjV
 ivLCHRz0lZUyzTVFeL5CRM5PrW3XEb9LCyJi23qjToSYk61qgY+hZH7dg8YnSVHPKJXK
 jjKDTEh7KCdGaRKGfQzPOq5F26HyznMFtjY2ZdMLUXfHfPZraP+UZB2bThRawcgCBrue
 0EZA==
X-Gm-Message-State: AB4q+uFTjbIQvx96LCszhFKPkpUaTwm8k+aGIqnCCWsrj0Qa9sL+ziag
 ik+jtdIqYVME8SR4KynPsQzn049cCiqsQndDLHFJuos+vPV06BdJW+ceTnoguoB1nof3XvO5Amw
 GH4f2VHxY4Zun93yv0jkNVG6cYz7bWmlXjTsaj2EiD7wUikAACBTCPCaTFEGCe7y/XbINULCTrW
 Dq2LZ29w==
X-Gm-Gg: AZFdTZdsVPGPmF/iHuHBpGiRpDrhb8e+GxBnwqXICmcXuFu7Bc15Qh/uRq5cXZ8dF6i
 8V49LeQytxHn9paHEcYsk06fF/9j9hOW6cl7vsrNRoBu6/j9vD6gMvAHxERaL6cPWpv4Rmj3gZd
 a34kLVr7XE+35h6FcIg9Fx9g7irftG5zkEwsoh6xwaJfjjgNyF18PJ34/2Vgf2WSPl0Ld/pSnv0
 +Vqab6Ca4cs8zEVONbU0XBSG2wQP1kX4kOyEMBTA2pEvr5pRTSvhqjhIi2ffRQviEU61cvSYVAx
 mTr9bxB1zgcMa8Aq7ufNAKSabvoGCD8hCHFcZch0Wj0iXQ/Zepp4y9KB/AxOAX7h6kRibpYNoWw
 VRylTZDQKc7gboEGqH8FDxOaU8C0/fqQHHOzN9Wfn+3BtZKEZZ3559Wr70xsQSW38PkciAz1n9i
 rg8T5d6Vkivw0PfRG4eZNLd9fPe7LIB+sF604LptotGjI6kBcojP9bQl+bWp2Pw9OwGiktZ18YK
 FwHpmiCLbUa5uzT+tP8118+Zlx584IXqxDYC4Pz3k5fMWq0dsim02h5CJJ8ys8WsN+gcvHryYym
 FgR/UKvDz9MUPgMnhAXlO2ZNxvrL+gu34D/VOP8VAY5+ECmLIO1mNO5+TIOEmfEnPWgzZ2pnlMg
 bvxfEFI19pRYcqo/uCjyS8iY4NGWCKCIKeaxgZkmEsEpTBrWnbUbQaNf5U0clmju7iwKQZj3iOQ
 C9aPQATKH39fBsQ+XCQ7Bt/pCrXy1UZ8GU1CxBUGIZ4Z4M9bQARTupyrzY80k=
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bdcf8bd431mr220118715e9.9.1798288115181; 
 Sat, 26 Dec 2026 04:28:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm25748688f8f.55.2026.12.26.04.28.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:28:34 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 12:28:34 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I6767e771028809635f98de38912610ac83dfb1e7
X-Gerrit-Change-Number: 2487
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2487?usp=email>
X-Gerrit-Commit: fd6fa293e3529dc05e00336a2a1faf1425a92650
References: <gerrit.1798288113000.I6767e771028809635f98de38912610ac83dfb1e7@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTEzMDAwLkk2NzY3ZTc3MTAyODgwOTYzNWY5OGRlMzg5MTI2MTBhYzgzZGZiMWU3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a35e8144514661bdb283539456cdc4a28e800d1a-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhQt7-000000006bs-3mK8
Subject: [Openvpn-devel] [M] Change in openvpn[master]: manage: refuse
 management command parameters that are not integers
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?= via
 Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: camilomendoza.dev@outlook.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5046385846165907198=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5046385846165907198==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="w8GN8OTx9Sw="; charset=UTF-8

--w8GN8OTx9Sw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2487?usp=3Demail

to review the following change=2E
=


Change subject: manage: refuse management command parameters that are not=
 integers
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

m=
anage: refuse management command parameters that are not integers

The comm=
ands version, env-filter, status, verb, mute, bytecount, log,
state, echo, =
kill, pkcs11-id-get, remote-entry-get and test read their
numbers with atoi=
(), which returns 0 if there is no number, stops at
the first character tha=
t does not fit and does not report numbers that
are too large=2E "verb abc"=
 set the verbosity to 0 and "bytecount x"
turned the notifications off=2E "=
kill tcp:192=2E0=2E2=2E1:1194x" was applied
to port 1194=2E

Answer with an=
 error instead and do not change anything=2E Integers that
fit into an int =
get the same answer as before, including negative
ones=2E

log, state, echo=
 and kill already had an error message for a number
that is out of range=2E=
 Use it for these too=2E

"version" with an invalid number now gets an erro=
r, also from clients
that do not expect an answer to a valid version below =
4=2E

Tested with 50 correct and malformed commands to a server and a clien=
t:
19 did not have the expected answer before, all have it with the change=
=2E

Assisted-by: Claude Code:claude-opus-5-6
Change-Id: I6767e771028809635=
f98de38912610ac83dfb1e7
Signed-off-by: Camilo Andr=C3=A9s Mendoza Pava <cam=
ilomendoza=2Edev@outlook=2Ecom>
Co-Authored-By: Claude Opus 5=2E6 <noreply@=
anthropic=2Ecom>
Claude-Session: https://claude=2Eai/code/session_0194Lx4Qj=
2w4EgeFxwakRVsr
---
M src/openvpn/manage=2Ec
1 file changed, 87 insertions(=
+), 26 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/87/2487/1

diff --git a/src/openvpn/manage=2Ec b/src/openvpn=
/manage=2Ec
index 36c2172=2E=2E6ac4233 100644
--- a/src/openvpn/manage=2Ec
=
+++ b/src/openvpn/manage=2Ec
@@ -31,6 +31,7 @@
 #include "error=2Eh"
 #incl=
ude "fdmisc=2Eh"
 #include "options=2Eh"
+#include "options_util=2Eh"
 #inc=
lude "base64=2Eh"
 #include "sig=2Eh"
 #include "event=2Eh"
@@ -519,6 +520,=
29 @@
         command_name);
 }
 
+/**
+ * Parses the integer parameter of=
 a management command=2E If the parameter is
+ * not an integer, reports th=
is to the management client=2E
+ *
+ * @param str       the parameter
+ * @=
param what      name of the parameter for the error message
+ * @param valu=
e     set to the integer, not changed on error
+ * @return          Return =
whether str is an integer
+ */
+static bool
+parse_int(const char *str, con=
st char *what, int *value)
+{
+    if (atoi_constrained(str, value, what, I=
NT_MIN, INT_MAX, D_MANAGEMENT))
+    {
+        return true;
+    }
+    el=
se
+    {
+        msg(M_CLIENT, "ERROR: cannot parse %s", what);
+        =
return false;
+    }
+}
+
 static void
 man_status(struct management *man, =
const int version, struct status_output *so)
 {
@@ -627,7 +651,7 @@
       =
          getaddr(GETADDR_HOST_ORDER | GETADDR_MSG_VIRT_OUT, p2, 0, &status=
, NULL);
             if (status)
             {
-                const int=
 port =3D atoi(p3);
+                const int port =3D positive_atoi(p3, D=
_MANAGEMENT);
                 const uint8_t proto =3D (streq(p1, "tcp"))  =
 ? PROTO_TCP_SERVER
                                       : (streq(p1, "ud=
p")) ? PROTO_UDP
                                                          =
  : PROTO_NONE;
@@ -706,7 +730,7 @@
         *realtime =3D false;
         =
msg(M_CLIENT, "SUCCESS: real-time %s notification set to OFF", type);
     =
}
-    else if (streq(parm, "all") || (n =3D atoi(parm)) > 0)
+    else if =
(streq(parm, "all") || (n =3D positive_atoi(parm, D_MANAGEMENT)) > 0)
     =
{
         const int size =3D log_history_size(log);
         const int sta=
rt =3D (n ? n : size) - 1;
@@ -929,13 +953,23 @@
     if (man->connection=
=2Eclient_version >=3D MCV_MULTILINE_PKCS11_RESPONSE)
     {
         int c=
ount =3D pkcs11_management_id_count();
-        int from =3D atoi(p1);
-   =
     int to =3D p2 ? atoi(p2) : from + 1;
+        int from =3D 0;
+       =
 int to =3D count;
 
-        if (streq(p1, "all"))
+        if (!streq(p1,=
 "all"))
         {
-            from =3D 0;
-            to =3D count;
+  =
          if (!parse_int(p1, "index", &from))
+            {
+             =
   return;
+            }
+            if (!p2)
+            {
+           =
     to =3D from + 1;
+            }
+            else if (!parse_int(p2, "=
index", &to))
+            {
+                return;
+            }
      =
   }
 
         bool error =3D false;
@@ -963,7 +997,11 @@
     }
     else=

     {
-        int index =3D atoi(p1);
+        int index =3D 0;
+       =
 if (!parse_int(p1, "index", &index))
+        {
+            return;
+    =
    }
 
         char *id =3D NULL;
         char *base64 =3D NULL;
@@ -100=
7,13 +1045,26 @@
     {
         unsigned int count =3D (*man->persist=2Eca=
llback=2Eremote_entry_count)(man->persist=2Ecallback=2Earg);
 
-        uns=
igned int from =3D (unsigned int)atoi(p1);
-        unsigned int to =3D p2 =
? (unsigned int)atoi(p2) : from + 1;
+        unsigned int from =3D 0;
+   =
     unsigned int to =3D count;
 
-        if (!strcmp(p1, "all"))
+       =
 if (strcmp(p1, "all") !=3D 0)
         {
-            from =3D 0;
-       =
     to =3D count;
+            int index =3D 0;
+            if (!parse_in=
t(p1, "index", &index))
+            {
+                return;
+          =
  }
+            from =3D (unsigned int)index;
+            to =3D from + 1=
;
+            if (p2)
+            {
+                if (!parse_int(p2, "=
index", &index))
+                {
+                    return;
+         =
       }
+                to =3D (unsigned int)index;
+            }
      =
   }
 
         for (unsigned int i =3D from; i < min_uint(to, count); i++)=

@@ -1527,7 +1578,10 @@
 {
     if (version)
     {
-        man->connectio=
n=2Eclient_version =3D atoi(version);
+        if (!parse_int(version, "ver=
sion", &man->connection=2Eclient_version))
+        {
+            return;
=
+        }
         /* Until MCV_PKSIGN_ALG, we missed to respond to this c=
ommand=2E Acknowledge only if version is newer */
         if (man->connect=
ion=2Eclient_version > MCV_PKSIGN_ALG)
         {
@@ -1610,11 +1664,10 @@
 =
    else if (streq(p[0], "env-filter"))
     {
         int level =3D 0;
- =
       if (p[1])
+        if (!p[1] || parse_int(p[1], "env-filter level", =
&level))
         {
-            level =3D atoi(p[1]);
+            man_env=
_filter(man, level);
         }
-        man_env_filter(man, level);
     }=

     else if (streq(p[0], "signal"))
     {
@@ -1642,11 +1695,10 @@
     e=
lse if (streq(p[0], "status"))
     {
         int version =3D 0;
-        =
if (p[1])
+        if (!p[1] || parse_int(p[1], "status version", &version)=
)
         {
-            version =3D atoi(p[1]);
+            man_status(m=
an, version, so);
         }
-        man_status(man, version, so);
     }
=
     else if (streq(p[0], "kill"))
     {
@@ -1659,7 +1711,11 @@
     {
   =
      if (p[1])
         {
-            const int level =3D atoi(p[1]);
+  =
          int level =3D 0;
+            if (!parse_int(p[1], "verb level", =
&level))
+            {
+                return;
+            }
           =
  if (set_debug_level(level, 0))
             {
                 msg(M_CLIE=
NT, "SUCCESS: verb level changed");
@@ -1678,7 +1734,11 @@
     {
         =
if (p[1])
         {
-            const int level =3D atoi(p[1]);
+        =
    int level =3D 0;
+            if (!parse_int(p[1], "mute level", &level=
))
+            {
+                return;
+            }
             if (=
set_mute_cutoff(level))
             {
                 msg(M_CLIENT, "SUCC=
ESS: mute level changed");
@@ -1808,9 +1868,10 @@
     }
     else if (stre=
q(p[0], "bytecount"))
     {
-        if (man_need(p, 1, 0))
+        int i=
nterval =3D 0;
+        if (man_need(p, 1, 0) && parse_int(p[1], "bytecount=
 interval", &interval))
         {
-            man_bytecount(man, atoi(p[1=
]));
+            man_bytecount(man, interval);
         }
     }
     else=
 if (streq(p[0], "client-kill"))
@@ -1926,10 +1987,10 @@
 #if 1
     else i=
f (streq(p[0], "test"))
     {
-        if (man_need(p, 1, 0))
+        int=
 n =3D 0;
+        if (man_need(p, 1, 0) && parse_int(p[1], "number of line=
s", &n))
         {
             int i;
-            const int n =3D atoi(p=
[1]);
             for (i =3D 0; i < n; ++i)
             {
               =
  msg(M_CLIENT,

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2487?usp=3Demail
To unsubscribe, or for help writing mail filters, visi=
t https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: =
newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
6767e771028809635f98de38912610ac83dfb1e7
Gerrit-Change-Number: 2487
Gerrit-=
PatchSet: 1
Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=2E=
dev@outlook=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerri=
t-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--w8GN8OTx9Sw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Camilo Andr=C3=A9s Mendoza Pa=
va would like Arne Schwabe to <strong>review</strong> this change=2E
</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2487?usp=3Demail">Vi=
ew Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">manage: refuse management command parameters=
 that are not integers<br><br>The commands version, env-filter, status, ver=
b, mute, bytecount, log,<br>state, echo, kill, pkcs11-id-get, remote-entry-=
get and test read their<br>numbers with atoi(), which returns 0 if there is=
 no number, stops at<br>the first character that does not fit and does not =
report numbers that<br>are too large=2E &quot;verb abc&quot; set the verbos=
ity to 0 and &quot;bytecount x&quot;<br>turned the notifications off=2E &qu=
ot;kill tcp:192=2E0=2E2=2E1:1194x&quot; was applied<br>to port 1194=2E<br><=
br>Answer with an error instead and do not change anything=2E Integers that=
<br>fit into an int get the same answer as before, including negative<br>on=
es=2E<br><br>log, state, echo and kill already had an error message for a n=
umber<br>that is out of range=2E Use it for these too=2E<br><br>&quot;versi=
on&quot; with an invalid number now gets an error, also from clients<br>tha=
t do not expect an answer to a valid version below 4=2E<br><br>Tested with =
50 correct and malformed commands to a server and a client:<br>19 did not h=
ave the expected answer before, all have it with the change=2E<br><br>Assis=
ted-by: Claude Code:claude-opus-5-6<br>Change-Id: I6767e771028809635f98de38=
912610ac83dfb1e7<br>Signed-off-by: Camilo Andr=C3=A9s Mendoza Pava &lt;cami=
lomendoza=2Edev@outlook=2Ecom&gt;<br>Co-Authored-By: Claude Opus 5=2E6 &lt;=
noreply@anthropic=2Ecom&gt;<br>Claude-Session: https://claude=2Eai/code/ses=
sion_0194Lx4Qj2w4EgeFxwakRVsr<br>---<br>M src/openvpn/manage=2Ec<br>1 file =
changed, 87 insertions(+), 26 deletions(-)<br><br></pre><pre class=3D"block=
s" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git p=
ull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/87/2487/1</pre>=
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><sp=
an>diff --git a/src/openvpn/manage=2Ec b/src/openvpn/manage=2Ec</span><br><=
span>index 36c2172=2E=2E6ac4233 100644</span><br><span>--- a/src/openvpn/ma=
nage=2Ec</span><br><span>+++ b/src/openvpn/manage=2Ec</span><br><span>@@ -3=
1,6 +31,7 @@</span><br><span> #include &quot;error=2Eh&quot;</span><br><spa=
n> #include &quot;fdmisc=2Eh&quot;</span><br><span> #include &quot;options=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;options_util=2Eh&quot;</span><br><span> #include &quot;base64=2Eh&quo=
t;</span><br><span> #include &quot;sig=2Eh&quot;</span><br><span> #include =
&quot;event=2Eh&quot;</span><br><span>@@ -519,6 +520,29 @@</span><br><span>=
         command_name);</span><br><span> }</span><br><span> </span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * Parses the integer parameter of a management co=
mmand=2E If the parameter is</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * not an integer, reports this to the management client=2E</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @param str       the parameter</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param what      name of=
 the parameter for the error message</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * @param value     set to the integer, not changed on err=
or</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return       =
   Return whether str is an integer</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
static bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+parse_in=
t(const char *str, const char *what, int *value)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    if (atoi_constrained(str, value, what, INT_MIN, INT_MAX, D_M=
ANAGEMENT))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        return true;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    else</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        msg(M_CLIENT, &quot;ERROR: cannot parse %s&quot;, wh=
at);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return =
false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span> static void</span><br><span=
> man_status(struct management *man, const int version, struct status_outpu=
t *so)</span><br><span> {</span><br><span>@@ -627,7 +651,7 @@</span><br><sp=
an>                 getaddr(GETADDR_HOST_ORDER | GETADDR_MSG_VIRT_OUT, p2, =
0, &amp;status, NULL);</span><br><span>             if (status)</span><br><=
span>             {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
              const int port =3D atoi(p3);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                const int port =3D positive_atoi(p3,=
 D_MANAGEMENT);</span><br><span>                 const uint8_t proto =3D (s=
treq(p1, &quot;tcp&quot;))   ? PROTO_TCP_SERVER</span><br><span>           =
                            : (streq(p1, &quot;udp&quot;)) ? PROTO_UDP</spa=
n><br><span>                                                            : P=
ROTO_NONE;</span><br><span>@@ -706,7 +730,7 @@</span><br><span>         *re=
altime =3D false;</span><br><span>         msg(M_CLIENT, &quot;SUCCESS: rea=
l-time %s notification set to OFF&quot;, type);</span><br><span>     }</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    else if (streq(parm, &=
quot;all&quot;) || (n =3D atoi(parm)) &gt; 0)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    else if (streq(parm, &quot;all&quot;) || (n =
=3D positive_atoi(parm, D_MANAGEMENT)) &gt; 0)</span><br><span>     {</span=
><br><span>         const int size =3D log_history_size(log);</span><br><sp=
an>         const int start =3D (n ? n : size) - 1;</span><br><span>@@ -929=
,13 +953,23 @@</span><br><span>     if (man-&gt;connection=2Eclient_version=
 &gt;=3D MCV_MULTILINE_PKCS11_RESPONSE)</span><br><span>     {</span><br><s=
pan>         int count =3D pkcs11_management_id_count();</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        int from =3D atoi(p1);</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        int to =3D p2 ? atoi(p2=
) : from + 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  int from =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      int to =3D count;</span><br><span> </span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        if (streq(p1, &quot;all&quot;))</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        if (!streq(p1, &quot;all&qu=
ot;))</span><br><span>         {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-            from =3D 0;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-            to =3D count;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            if (!parse_int(p1, &quot;index&quot;, &amp;f=
rom))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                retu=
rn;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (!p2)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                to =3D from=
 + 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            else if =
(!parse_int(p2, &quot;index&quot;, &amp;to))</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                return;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            }</span><br><span>         }</span><br><=
span> </span><br><span>         bool error =3D false;</span><br><span>@@ -9=
63,7 +997,11 @@</span><br><span>     }</span><br><span>     else</span><br>=
<span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        i=
nt index =3D atoi(p1);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        int index =3D 0;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        if (!parse_int(p1, &quot;index&quot;, &amp;index))</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            return;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span> </span><br>=
<span>         char *id =3D NULL;</span><br><span>         char *base64 =3D=
 NULL;</span><br><span>@@ -1007,13 +1045,26 @@</span><br><span>     {</span=
><br><span>         unsigned int count =3D (*man-&gt;persist=2Ecallback=2Er=
emote_entry_count)(man-&gt;persist=2Ecallback=2Earg);</span><br><span> </sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        unsigned int from=
 =3D (unsigned int)atoi(p1);</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        unsigned int to =3D p2 ? (unsigned int)atoi(p2) : from + 1;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        unsigned int=
 from =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 unsigned int to =3D count;</span><br><span> </span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        if (!strcmp(p1, &quot;all&quot;))</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        if (strcmp(p1, &quot;=
all&quot;) !=3D 0)</span><br><span>         {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            from =3D 0;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-            to =3D count;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            int index =3D 0;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            if (!parse_int(p1, &=
quot;index&quot;, &amp;index))</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                return;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            from =3D (unsigned int)index;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            to =3D from + 1;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            if (p2)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                if (!parse_int(p2, &quot;index&=
quot;, &amp;index))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                  return;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                to =3D (unsigned int)index;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            }</span><br><span>         }</span>=
<br><span> </span><br><span>         for (unsigned int i =3D from; i &lt; m=
in_uint(to, count); i++)</span><br><span>@@ -1527,7 +1578,10 @@</span><br><=
span> {</span><br><span>     if (version)</span><br><span>     {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        man-&gt;connection=2Ecli=
ent_version =3D atoi(version);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        if (!parse_int(version, &quot;version&quot;, &amp;man-&g=
t;connection=2Eclient_version))</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            return;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        }</span><br><span>         /* Until MCV_PKSIGN_ALG, we missed to =
respond to this command=2E Acknowledge only if version is newer */</span><b=
r><span>         if (man-&gt;connection=2Eclient_version &gt; MCV_PKSIGN_AL=
G)</span><br><span>         {</span><br><span>@@ -1610,11 +1664,10 @@</span=
><br><span>     else if (streq(p[0], &quot;env-filter&quot;))</span><br><sp=
an>     {</span><br><span>         int level =3D 0;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        if (p[1])</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        if (!p[1] || parse_int(p[1], &quot;en=
v-filter level&quot;, &amp;level))</span><br><span>         {</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-            level =3D atoi(p[1]);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            man_env_f=
ilter(man, level);</span><br><span>         }</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        man_env_filter(man, level);</span><br><span=
>     }</span><br><span>     else if (streq(p[0], &quot;signal&quot;))</spa=
n><br><span>     {</span><br><span>@@ -1642,11 +1695,10 @@</span><br><span>=
     else if (streq(p[0], &quot;status&quot;))</span><br><span>     {</span=
><br><span>         int version =3D 0;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        if (p[1])</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        if (!p[1] || parse_int(p[1], &quot;status version&qu=
ot;, &amp;version))</span><br><span>         {</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            version =3D atoi(p[1]);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            man_status(man, versio=
n, so);</span><br><span>         }</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        man_status(man, version, so);</span><br><span>     }</=
span><br><span>     else if (streq(p[0], &quot;kill&quot;))</span><br><span=
>     {</span><br><span>@@ -1659,7 +1711,11 @@</span><br><span>     {</span=
><br><span>         if (p[1])</span><br><span>         {</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-            const int level =3D atoi(p[1=
]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            int =
level =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     if (!parse_int(p[1], &quot;verb level&quot;, &amp;level))</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                return;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span>    =
         if (set_debug_level(level, 0))</span><br><span>             {</spa=
n><br><span>                 msg(M_CLIENT, &quot;SUCCESS: verb level change=
d&quot;);</span><br><span>@@ -1678,7 +1734,11 @@</span><br><span>     {</sp=
an><br><span>         if (p[1])</span><br><span>         {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-            const int level =3D atoi(p=
[1]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            in=
t level =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       if (!parse_int(p[1], &quot;mute level&quot;, &amp;level))</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                return;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span>  =
           if (set_mute_cutoff(level))</span><br><span>             {</span=
><br><span>                 msg(M_CLIENT, &quot;SUCCESS: mute level changed=
&quot;);</span><br><span>@@ -1808,9 +1868,10 @@</span><br><span>     }</spa=
n><br><span>     else if (streq(p[0], &quot;bytecount&quot;))</span><br><sp=
an>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (=
man_need(p, 1, 0))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       int interval =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (man_need(p, 1, 0) &amp;&amp; parse_int(p[1], &quot;bytec=
ount interval&quot;, &amp;interval))</span><br><span>         {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-            man_bytecount(man, at=
oi(p[1]));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   man_bytecount(man, interval);</span><br><span>         }</span><br><span=
>     }</span><br><span>     else if (streq(p[0], &quot;client-kill&quot;))=
</span><br><span>@@ -1926,10 +1987,10 @@</span><br><span> #if 1</span><br><=
span>     else if (streq(p[0], &quot;test&quot;))</span><br><span>     {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (man_need(p, =
1, 0))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        int n=
 =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (=
man_need(p, 1, 0) &amp;&amp; parse_int(p[1], &quot;number of lines&quot;, &=
amp;n))</span><br><span>         {</span><br><span>             int i;</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-            const int n =
=3D atoi(p[1]);</span><br><span>             for (i =3D 0; i &lt; n; ++i)</=
span><br><span>             {</span><br><span>                 msg(M_CLIENT=
,</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2487?usp=3Demail">change 2487</a>=2E To unsubscribe, or for =
help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://=
schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"h=
ttp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2487?usp=3Demail"/><meta itemprop=3D"name" co=
ntent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Me=
ssageType: newchange </div>
<div style=3D"display:none"> Gerrit-Project: op=
envpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div=
 style=3D"display:none"> Gerrit-Change-Id: I6767e771028809635f98de38912610a=
c83dfb1e7 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2487 </=
div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"d=
isplay:none"> Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendo=
za=2Edev@outlook=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--w8GN8OTx9Sw=--


--===============5046385846165907198==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5046385846165907198==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5046385846165907198==--

