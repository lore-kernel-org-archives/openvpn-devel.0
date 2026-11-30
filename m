Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B23606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XivEbCdn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=J52XiOrT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MXy9cOab;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KoA/hB9S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OE/7D8KnAJKlpOvVqWG0phDiuYaJC/25X/ZEksttJ5Q=; b=XivEbCdnjyjcQkZPbPastwHqVm
	4Js5iLkdp4lFbfyphFQ7U+nTiXpWJy78OYLa6QjdbNE3SIZB7Ie2N4Yiypp9jDVh9pN1VR7yXUzmk
	cxCv6CKPxYyE8IaRFX5CGUjq6qIhT0BRa5c9PSShEgKckRtafF89Q/+/RiHHXIRFgIj8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY1YB-000000007Ae-49T1;
	Mon, 30 Nov 2026 13:36:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY1YA-000000007A3-21CH
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:36:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gy4CxUeVvgMlQmjjyIAe1TlvzLwLhFAnqBfUOUj3ZgA=; b=J52XiOrTuSBNqJBmra0Y3qksSb
 3yqBIn6jjILzIDcjU8l2FhZsr1YYRLTKHACTX+G6OAFYYyprObQY78knmCAh1K4vcTB6ZG6r+iSdY
 t03WVqZcSvbZ1ANZBDg/Go/1RTNxrd5UgFsQ+X+/A/T8RWIH3u78NdKtMsqQixMJHpII=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gy4CxUeVvgMlQmjjyIAe1TlvzLwLhFAnqBfUOUj3ZgA=; b=MXy9cOabO6jSrIhljNXES4l+6r
 MswRLTYLEe8HYprCYqXbq3yok3MLnpXShAP4b+kjivDeZ77pZISATRCFMnIAH5kg8K1/sXXQUbDYu
 pblD7TYRVIBAMLpE/VEXER2o8TIZ811NpTFdC0A+K57bHGXt5DGZlmKfJ9tUeot7dKjQ=;
Received: from mail-ed1-f47.google.com ([209.85.208.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY1Y2-000000004Ji-1IpJ for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:36:05 +0000
Received: by mail-ed1-f47.google.com with SMTP id
 4fb4d7f45d1cf-6b887ca9f5cso15022149a12.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 05:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796045756; x=1796650556; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gy4CxUeVvgMlQmjjyIAe1TlvzLwLhFAnqBfUOUj3ZgA=;
 b=KoA/hB9SWEc6DAh/ve2R+0F4zKehhfrujsBGS+9ymhGLB+zeplh+zC98BazjVRQQeT
 w14wY4QP2nzvGKLJJSNtEUEoy7SnumU6bMfpv0VnVIyqH0nzOpIzcpSq06IwB5L68a/O
 6u5jeexvRHBg54/FUU+1Wdos7eIK1QZ6BSlH03Jl77EIio0EJ1vA8hw2AiLtQ5f92f0V
 0kcbRhzBg0AICHmshOf+QR6cfJ/0jdhSkewFyGrPBneWOns5v+4BVQ9D1hDi2PmDKwuc
 p1CsgK9/B8TWKl6NxZ4njyohAaFOp4u/8ResnPu078czNUCM6PKm2LZMXvoETkC6/cXD
 mDNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796045756; x=1796650556;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=gy4CxUeVvgMlQmjjyIAe1TlvzLwLhFAnqBfUOUj3ZgA=;
 b=iMmWjCsvGGcsyEHc33d44K/7/txLWrh9ag+KWucEMkQjHyC42PC1XQFW8dlM8dQysT
 ZL2uoReHqtTrsBh4Q4DNVNow4MBMeO0VMqEtd4bL3fcIKdd0YTqE0PApK3xZ9GJmZOo4
 kbpeTHc0I+X4n3461AvKBa+MrPP+keuQ6NdfW9mCUMl/jJZKIYNZ+VeFVMDeRHNtEkLk
 mRQINQ8NyrgR3nFu8bDMPuUp+B2JlBqK5P+dtMTxM12YDhH/kqWJX0JskmXhJwJYneEX
 8yuQcDDZ5ieOIVTsBBetvk5egCGY2eB+yKaDQn5Yfr94/SlKA9j6gsjO8lYVDjfcQGqP
 4viQ==
X-Gm-Message-State: APuU4Z9iMKiIROf59tS9zJEmshNwgZcyxDqdV5+69fgme7+3DA5iBiKM
 TAak77Dra1ubZiHv0hUBb7XyVwMZK0lDs/MwQ8zyj1OyukGcWQQvfuFJrMydrTFDh1xd940RHnb
 8DWJo12lCFd2JXBFxXhIuTw7nTotbXeIvyRLhzFgPaIdVSGGIMzIQWHhcOLU71tgkN2Ten1aBrc
 COmzkdqw==
X-Gm-Gg: AZFdTZcj1nO9uGFiFsg1JmjOyJjLHe4hvJsR9M2+LdejLfmnsW0GGgdikvqyp4nExlx
 3urU1YvjnZKpOhFW/Zbp1NznZAEFrBFiZEmRkQ0pMlLf3zyLhT8UcJ7UdwyhYY4TprCLtHExy3j
 IcIHAlyNO+Y46b8tJXEQQxDQqZwWE+3DlhsPhXWWfmqmvAl9VudspoVBmEkYJMZ1Iam80aP1YHc
 oALOAnakZVXRj3ixqsnlimCI15cjoWvremnl1tL1ouWrIx303C6gfgnlJifB8wMVfbK/IpsGT1G
 qnF2uYW445y5AAN0F6i7pgG7jAnaIhHGaO895xV1jAo2pr1BlaIq1W2Sm8/ia8+w9Ec10sgKY4e
 U0kszq7t+IqzA+dahb3y3RQc3vp6+5Os+yvsvLiYcHjVPbUiZKTkHzG3Hb8bgnpZ084UE0Rx1Tg
 18lv3juf5GWFWIO/Yw0nykgkwWP1Q1boHqJJ8KXnQEjvYtOI50JoYYGpIAcEYi5CdQPObX+5vdy
 QSu/5qx3fKT1/R0cbsDXmrRYX/vVzyzRNhOMFSZ/0B67SmihUS3xWadTKL4kDdfIXRe6bxRFAhW
 LDQEClkjko0c1NBcWNk79r88sYwtWplyGqNzDhYc2ue8+MV4uNqp8ZuWkKcQsdioOH1D77v68iD
 bee+TJHtSnIbcfpZZdEmJLeGAboqiJlN9C+W97/ujLuwl3Numn/Lk2DL6q9EZfcAYQXloUtFvz8
 EbGc1XfUDQUT2rrgo=
X-Received: by 2002:a05:600c:4e0b:b0:4bb:68f1:5bc0 with SMTP id
 5b1f17b1804b1-4bb88920967mr674685485e9.33.1796045744618; 
 Mon, 30 Nov 2026 05:35:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884865a2sm973258485e9.3.2026.11.30.05.35.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:35:44 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 13:35:42 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I1f775940c13cf989cf804bf637d4a63c3fe5aaaf
X-Gerrit-Change-Number: 2355
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2355?usp=email>
X-Gerrit-Commit: deaaceb209d5853458dd5c5eedb93fe359243a5e
In-Reply-To: <gerrit.1795699206000.I1f775940c13cf989cf804bf637d4a63c3fe5aaaf@gerrit.openvpn.net>
References: <gerrit.1795699206000.I1f775940c13cf989cf804bf637d4a63c3fe5aaaf@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Njk5MjA2MDAwLkkxZjc3NTk0MGMxM2NmOTg5Y2Y4MDRiZjYzN2Q0YTYzYzNmZTVhYWFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e79659bc8292bb8cd4afe1c0a6c702cc15ff7443-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY1Y2-000000004Ji-1IpJ
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Cleaning up Windows
 error handling for sign conversion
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
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7027121898527741196=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7027121898527741196==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="mL3vb2FKKIk="; charset=UTF-8

--mL3vb2FKKIk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Gert=
 Doering, R=C4=83zvan Cojocaru=2E

Hello Arne Schwabe, Gert Doering, R=C4=
=83zvan Cojocaru, 

I'd like you to reexamine a change=2E Please visit

   =
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2355?usp=3Demail

to look at th=
e new patch set (#3)=2E

The following approvals got outdated and were remo=
ved:
Code-Review+2 by R=C4=83zvan Cojocaru, Code-Review-1 by Gert Doering

=
The change is no longer submittable: Code-Review and checks~ChecksSubmitRul=
e are unsatisfied now=2E


Change subject: Cleaning up Windows error handli=
ng for sign conversion
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

Cleaning up Windows error handling for sign conversion

This is =
a mess, generally=2E Most functions return errors
as DWORD, but the Reg* on=
es use LSTATUS which is signed=2E

Trying to untangle this a bit, but still=
 requires copious
casting=2E

Change-Id: I1f775940c13cf989cf804bf637d4a63c3=
fe5aaaf
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M in=
clude/openvpn-msg=2Eh
M src/openvpn/error=2Ec
M src/openvpn/error=2Eh
M src=
/openvpn/route=2Ec
M src/openvpn/tun=2Ec
M src/openvpn/win32=2Ec
M src/open=
vpnserv/common=2Ec
M src/openvpnserv/interactive=2Ec
8 files changed, 72 in=
sertions(+), 94 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:2941=
8/openvpn refs/changes/55/2355/3

diff --git a/include/openvpn-msg=2Eh b/in=
clude/openvpn-msg=2Eh
index dd20f7b=2E=2E9f0c9ce 100644
--- a/include/openv=
pn-msg=2Eh
+++ b/include/openvpn-msg=2Eh
@@ -157,7 +157,7 @@
 typedef struc=
t
 {
     message_header_t header;
-    int error_number;
+    DWORD error_=
number;
 } ack_message_t;
 
 typedef struct
diff --git a/src/openvpn/error=
=2Ec b/src/openvpn/error=2Ec
index a3f7990=2E=2E18d0b57 100644
--- a/src/op=
envpn/error=2Ec
+++ b/src/openvpn/error=2Ec
@@ -219,18 +219,13 @@
     va_e=
nd(arglist);
 }
 
-#if defined(_WIN32) && (defined(__GNUC__) || defined(__c=
lang__))
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsi=
gn-conversion"
-#endif
-
 static const char *
 openvpn_strerror(int err, bo=
ol crt_error, struct gc_arena *gc)
 {
 #ifdef _WIN32
     if (!crt_error)
 =
    {
-        return strerror_win32(err, gc);
+        return strerror_win=
32((DWORD)err, gc);
     }
 #endif
     return strerror(err);
@@ -694,10 +6=
89,6 @@
     }
 }
 
-#if defined(_WIN32) && (defined(__GNUC__) || defined(_=
_clang__))
-#pragma GCC diagnostic pop
-#endif
-
 /*
  * In multiclient mod=
e, put a client-specific prefix
  * before each message=2E
diff --git a/src=
/openvpn/error=2Eh b/src/openvpn/error=2Eh
index 0056d05=2E=2E91d4ffe 10064=
4
--- a/src/openvpn/error=2Eh
+++ b/src/openvpn/error=2Eh
@@ -406,18 +406,1=
3 @@
 }
 #endif
 
-#if defined(_WIN32) && (defined(__GNUC__) || defined(__c=
lang__))
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsi=
gn-conversion"
-#endif
-
 static inline int
 openvpn_errno_maybe_crt(bool *=
crt_error)
 {
     int err =3D 0;
 #ifdef _WIN32
     *crt_error =3D false;=

-    err =3D GetLastError();
+    err =3D (int)GetLastError();
     if (er=
r =3D=3D ERROR_SUCCESS)
     {
         /* error is likely C runtime */
@@ =
-431,10 +426,6 @@
     return err;
 }
 
-#if defined(_WIN32) && (defined(__=
GNUC__) || defined(__clang__))
-#pragma GCC diagnostic pop
-#endif
-
 #incl=
ude "errlevel=2Eh"
 
 #endif /* ifndef ERROR_H */
diff --git a/src/openvpn/=
route=2Ec b/src/openvpn/route=2Ec
index 82cb7f0=2E=2E0a1e65f 100644
--- a/s=
rc/openvpn/route=2Ec
+++ b/src/openvpn/route=2Ec
@@ -2805,7 +2805,7 @@
    =
     ret =3D (ack=2Eerror_number =3D=3D ERROR_OBJECT_ALREADY_EXISTS) ? RTA_=
EEXIST : RTA_ERROR;
         if (ret =3D=3D RTA_ERROR)
         {
-        =
    msg(M_WARN, "ERROR: route %s failed using service: %s [status=3D%d if_i=
ndex=3D%lu]",
+            msg(M_WARN, "ERROR: route %s failed using servic=
e: %s [status=3D%lu if_index=3D%lu]",
                 (add ? "addition" : =
"deletion"), strerror_win32(ack=2Eerror_number, &gc),
                 ack=
=2Eerror_number, rt->iface=2Eindex);
         }
diff --git a/src/openvpn/tu=
n=2Ec b/src/openvpn/tun=2Ec
index 65edf73=2E=2E074fe20 100644
--- a/src/ope=
nvpn/tun=2Ec
+++ b/src/openvpn/tun=2Ec
@@ -157,7 +157,7 @@
 
     if (ack=
=2Eerror_number !=3D NO_ERROR)
     {
-        msg(M_WARN, "TUN: %s address=
 failed using service: %s [status=3D%d if_index=3D%lu]",
+        msg(M_WAR=
N, "TUN: %s address failed using service: %s [status=3D%lu if_index=3D%lu]"=
,
             (add ? "adding" : "deleting"), strerror_win32(ack=2Eerror_nu=
mber, &gc), ack=2Eerror_number,
             addr=2Eiface=2Eindex);
       =
  goto out;
@@ -228,7 +228,7 @@
 
     if (ack=2Eerror_number !=3D NO_ERROR=
)
     {
-        msg(M_WARN, "TUN: %s DNS domains failed using service: %s=
 [status=3D%d if_name=3D%s]",
+        msg(M_WARN, "TUN: %s DNS domains fai=
led using service: %s [status=3D%lu if_name=3D%s]",
             (add ? "ad=
ding" : "deleting"), strerror_win32(ack=2Eerror_number, &gc), ack=2Eerror_n=
umber,
             dns=2Eiface=2Ename);
         goto out;
@@ -297,7 +297,=
7 @@
 
     if (ack=2Eerror_number !=3D NO_ERROR)
     {
-        msg(M_WAR=
N, "TUN: %s %s dns failed using service: %s [status=3D%d if_name=3D%s]",
+ =
       msg(M_WARN, "TUN: %s %s dns failed using service: %s [status=3D%lu i=
f_name=3D%s]",
             (add ? "adding" : "deleting"), ip_proto_name, s=
trerror_win32(ack=2Eerror_number, &gc),
             ack=2Eerror_number, dn=
s=2Eiface=2Ename);
         goto out;
@@ -353,7 +353,7 @@
 
     if (ack=2E=
error_number !=3D NO_ERROR)
     {
-        msg(M_WARN, "TUN: %s WINS faile=
d using service: %s [status=3D%d if_name=3D%s]",
+        msg(M_WARN, "TUN:=
 %s WINS failed using service: %s [status=3D%lu if_name=3D%s]",
           =
  (add ? "adding" : "deleting"), strerror_win32(ack=2Eerror_number, &gc),
 =
            ack=2Eerror_number, wins=2Eiface=2Ename);
         goto out;
@@=
 -391,7 +391,7 @@
 
     if (ack=2Eerror_number !=3D NO_ERROR)
     {
-    =
    msg(M_NONFATAL, "TUN: setting %s mtu using service failed: %s [status=
=3D%d if_index=3D%lu]",
+        msg(M_NONFATAL, "TUN: setting %s mtu using=
 service failed: %s [status=3D%lu if_index=3D%lu]",
             family_nam=
e, strerror_win32(ack=2Eerror_number, &gc), ack=2Eerror_number,
           =
  mtu_msg=2Eiface=2Eindex);
     }
@@ -469,7 +469,7 @@
 
     if (ack=2Eerr=
or_number !=3D NO_ERROR)
     {
-        msg(M_NONFATAL, "TUN: creating %s =
adapter using service failed: %s [status=3D%d]",
+        msg(M_NONFATAL, "=
TUN: creating %s adapter using service failed: %s [status=3D%lu]",
        =
     print_tun_backend_driver(driver_type), strerror_win32(ack=2Eerror_numb=
er, &gc),
             ack=2Eerror_number);
     }
@@ -5305,7 +5305,7 @@
 
=
     if (ack=2Eerror_number !=3D NO_ERROR)
     {
-        msg(M_NONFATAL, =
"TUN: enabling dhcp using service failed: %s [status=3D%d if_index=3D%lu]",=

+        msg(M_NONFATAL, "TUN: enabling dhcp using service failed: %s [sta=
tus=3D%lu if_index=3D%lu]",
             strerror_win32(ack=2Eerror_number,=
 &gc), ack=2Eerror_number, dhcp=2Eiface=2Eindex);
     }
     else
@@ -5477=
,7 +5477,7 @@
 
     else if (ack=2Eerror_number !=3D NO_ERROR)
     {
-   =
     msg(M_WARN, "Register_dns failed using service: %s [status=3D0x%x]",
+=
        msg(M_WARN, "Register_dns failed using service: %s [status=3D0x%lx]=
",
             strerror_win32(ack=2Eerror_number, &gc), ack=2Eerror_number=
);
     }
 
diff --git a/src/openvpn/win32=2Ec b/src/openvpn/win32=2Ec
inde=
x 2415847=2E=2Ea4ed152 100644
--- a/src/openvpn/win32=2Ec
+++ b/src/openvpn=
/win32=2Ec
@@ -1239,7 +1239,7 @@
     if (ack=2Eerror_number !=3D NO_ERROR)=

     {
         msg(M_WARN,
-            "WFP block: %s block filters usin=
g service failed: %s [status=3D0x%x if_index=3D%lu]",
+            "WFP blo=
ck: %s block filters using service failed: %s [status=3D0x%lx if_index=3D%l=
u]",
             (add ? "adding" : "deleting"), strerror_win32(ack=2Eerror=
_number, &gc), ack=2Eerror_number,
             data=2Eiface=2Eindex);
    =
     goto out;
diff --git a/src/openvpnserv/common=2Ec b/src/openvpnserv/co=
mmon=2Ec
index ca4fc15=2E=2E6c1250b 100644
--- a/src/openvpnserv/common=2Ec=

+++ b/src/openvpnserv/common=2Ec
@@ -33,7 +33,7 @@
 static DWORD
 GetRegSt=
ring(HKEY key, LPCWSTR value, LPWSTR data, DWORD size, LPCWSTR default_valu=
e)
 {
-    LONG status =3D RegGetValue(key, NULL, value, RRF_RT_REG_SZ, NUL=
L, (LPBYTE)data, &size);
+    LSTATUS status =3D RegGetValue(key, NULL, val=
ue, RRF_RT_REG_SZ, NULL, (LPBYTE)data, &size);
 
     if (status =3D=3D ERR=
OR_FILE_NOT_FOUND && default_value)
     {
@@ -46,7 +46,7 @@
 
     if (sta=
tus !=3D ERROR_SUCCESS)
     {
-        SetLastError(status);
+        SetL=
astError((DWORD)status);
         return MsgToEventLog(
             M_SYSE=
RR,
             L"Error querying registry value: HKLM\\SOFTWARE\\" _L(PACK=
AGE_NAME) L"%ls\\%ls",
@@ -86,19 +86,18 @@
 
     swprintf(reg_path, _count=
of(reg_path), L"SOFTWARE\\" _L(PACKAGE_NAME) L"%ls", service_instance);
 
-=
    LONG status =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, reg_path, 0, KEY_READ,=
 &key);
+    LSTATUS status =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, reg_path, =
0, KEY_READ, &key);
     if (status !=3D ERROR_SUCCESS)
     {
-        Set=
LastError(status);
+        SetLastError((DWORD)status);
         return Ms=
gToEventLog(M_SYSERR, L"Could not open Registry key HKLM\\%ls not found",
 =
                             reg_path);
     }
 
     /* The default value =
of REG_KEY is the install path */
-    status =3D GetRegString(key, NULL, i=
nstall_path, sizeof(install_path), NULL);
-    if (status !=3D ERROR_SUCCES=
S)
+    error =3D GetRegString(key, NULL, install_path, sizeof(install_path=
), NULL);
+    if (error !=3D ERROR_SUCCESS)
     {
-        error =3D stat=
us;
         goto out;
     }
 
diff --git a/src/openvpnserv/interactive=2E=
c b/src/openvpnserv/interactive=2Ec
index 240aeaf=2E=2E4ef4e8b 100644
--- a=
/src/openvpnserv/interactive=2Ec
+++ b/src/openvpnserv/interactive=2Ec
@@ -=
545,7 +545,7 @@
     return sa_inet;
 }
 
-static DWORD
+static NETIO_STATU=
S
 InterfaceLuid(const char *iface_name, PNET_LUID luid)
 {
     NETIO_STAT=
US convert_status;
@@ -569,16 +569,10 @@
     return memcmp(item, address, =
sizeof(MIB_UNICASTIPADDRESS_ROW)) =3D=3D 0 ? TRUE : FALSE;
 }
 
-static DWO=
RD
-DeleteAddress(PMIB_UNICASTIPADDRESS_ROW addr_row)
-{
-    return Delete=
UnicastIpAddressEntry(addr_row);
-}
-
-static DWORD
+static NETIO_STATUS
 H=
andleAddressMessage(address_message_t *msg, undo_lists_t *lists)
 {
-    DW=
ORD err;
+    NETIO_STATUS err;
     PMIB_UNICASTIPADDRESS_ROW addr_row;
  =
   BOOL add =3D msg->header=2Etype =3D=3D msg_add_address;
 
@@ -621,12 +61=
5,12 @@
         err =3D AddListItem(&(*lists)[address], addr_row);
       =
  if (err)
         {
-            DeleteAddress(addr_row);
+            De=
leteUnicastIpAddressEntry(addr_row);
         }
     }
     else
     {
-  =
      err =3D DeleteAddress(addr_row);
+        err =3D DeleteUnicastIpAddr=
essEntry(addr_row);
         if (err)
         {
             goto out;
@@ =
-1225,10 +1219,10 @@
  *
  * @return NO_ERROR on success, or the Windows er=
ror code for the failure
  */
-static DWORD
+static NETIO_STATUS
 Interface=
IdString(PCSTR itf_name, PWSTR str, size_t len)
 {
-    DWORD err;
+    NET=
IO_STATUS err;
     GUID guid;
     NET_LUID luid;
     PWSTR iid_str =3D N=
ULL;
@@ -1784,10 +1778,10 @@
  * The gpol value is only valid if the functi=
on returns no error=2E In the error
  * case nothing is changed=2E
  */
-st=
atic DWORD
+static LSTATUS
 SetDnsSearchDomains(PCSTR itf_name, PCSTR domai=
ns, PBOOL gpol, undo_lists_t *lists)
 {
-    DWORD err =3D ERROR_OUTOFMEMOR=
Y;
+    LSTATUS err =3D ERROR_OUTOFMEMORY;
 
     HKEY list_key;
     BOOL =
have_list =3D GetDnsSearchListKey(itf_name, gpol, &list_key);
@@ -1882,12 +=
1876,12 @@
  * @param family    internet address family to set the servers =
for
  * @param value     the value to set the name servers to
  *
- * @retu=
rn DWORD NO_ERROR on success, a Windows error code otherwise
+ * @return NO=
_ERROR on success, a Windows error code otherwise
  */
-static DWORD
+stati=
c LSTATUS
 SetNameServersValue(PCWSTR itf_id, ADDRESS_FAMILY family, PCSTR =
value)
 {
-    DWORD err;
+    LSTATUS err;
 
     HKEY itfs;
     if (!Get=
InterfacesKey(family, &itfs))
@@ -1929,9 +1923,9 @@
  * @param itf_id    th=
e interface id to clear the servers for
  * @param family    internet addre=
ss family to clear the servers for
  *
- * @return DWORD NO_ERROR on succes=
s, a Windows error code otherwise
+ * @return NO_ERROR on success, a Window=
s error code otherwise
  */
-static DWORD
+static LSTATUS
 ResetNameServers=
(PCWSTR itf_id, ADDRESS_FAMILY family)
 {
     return SetNameServersValue(i=
tf_id, family, "");
@@ -1940,7 +1934,6 @@
 static DWORD
 HandleDNSConfigMes=
sage(const dns_cfg_message_t *msg, undo_lists_t *lists)
 {
-    DWORD err =
=3D 0;
     undo_type_t undo_type =3D (msg->family =3D=3D AF_INET6) ? undo_=
dns6 : undo_dns4;
     unsigned int addr_len =3D msg->addr_len;
 
@@ -1965,=
10 +1958,10 @@
     }
 
     WCHAR iid[64];
-    err =3D InterfaceIdString(=
msg->iface=2Ename, iid, _countof(iid));
-    if (err)
+    DWORD iid_err =
=3D InterfaceIdString(msg->iface=2Ename, iid, _countof(iid));
+    if (iid_=
err)
     {
-        return err;
+        return iid_err;
     }
 
     /* =
We delete all current addresses before adding any
@@ -1976,10 +1969,10 @@
 =
     */
     if (addr_len > 0 || msg->header=2Etype =3D=3D msg_del_dns_cfg)=

     {
-        err =3D ResetNameServers(iid, msg->family);
+        LSTAT=
US err =3D ResetNameServers(iid, msg->family);
         if (err)
         {=

-            return err;
+            return (DWORD)err;
         }
      =
   free(RemoveListItem(&(*lists)[undo_type], CmpAny, iid));
     }
@@ -1987=
,13 +1980,14 @@
     if (msg->header=2Etype =3D=3D msg_del_dns_cfg)
     {
=
         BOOL gpol =3D FALSE;
+        LSTATUS err =3D 0;
         if (msg-=
>domains[0])
         {
             /* setting an empty domain list remove=
s any previous value */
             err =3D SetDnsSearchDomains(msg->iface=
=2Ename, NULL, &gpol, lists);
         }
         ApplyDnsSettings(gpol);
-=
        return err; /* job done */
+        return (DWORD)err; /* job done =
*/
     }
 
     if (addr_len > 0)
@@ -2020,10 +2014,10 @@
             off=
set =3D strlen(addrs);
         }
 
-        err =3D SetNameServersValue(ii=
d, msg->family, addrs);
+        LSTATUS err =3D SetNameServersValue(iid, m=
sg->family, addrs);
         if (err)
         {
-            return err;
+=
            return (DWORD)err;
         }
 
         wchar_t *tmp_iid =3D _=
wcsdup(iid);
@@ -2036,13 +2030,14 @@
     }
 
     BOOL gpol =3D FALSE;
+  =
  LSTATUS domain_err =3D 0;
     if (msg->domains[0])
     {
-        err =
=3D SetDnsSearchDomains(msg->iface=2Ename, msg->domains, &gpol, lists);
+  =
      domain_err =3D SetDnsSearchDomains(msg->iface=2Ename, msg->domains, &=
gpol, lists);
     }
     ApplyDnsSettings(gpol);
 
-    return err;
+    r=
eturn (DWORD)domain_err;
 }
 
 /**
@@ -2076,7 +2071,7 @@
  * @param itf_id =
       the VPN interface ID to set the name servers for
  * @param addresse=
s     the list of NRPT addresses
  *
- * @return LSTATUS NO_ERROR in case o=
f success, a Windows error code otherwise
+ * @return NO_ERROR in case of s=
uccess, a Windows error code otherwise
  */
 static LSTATUS
 SetNameServerA=
ddresses(PWSTR itf_id, const nrpt_address_t *addresses)
@@ -2147,7 +2142,7 =
@@
  * @param  size       pointer to the size of the buffer, contains the
 =
 *                    size of the addresses on return
  *
- * @return LSTAT=
US NO_ERROR on success, a Windows error code otherwise
+ * @return NO_ERROR=
 on success, a Windows error code otherwise
  */
 static LSTATUS
 GetItfDns=
ServersV4(HKEY itf_key, PSTR addrs, PDWORD size)
@@ -2193,7 +2188,7 @@
  * =
@param  size       pointer to the size of the buffer, contains the
  *     =
               size of the addresses on return
  *
- * @return LSTATUS NO_E=
RROR on success, a Windows error code otherwise
+ * @return NO_ERROR on suc=
cess, a Windows error code otherwise
  */
 static LSTATUS
 GetItfDnsServers=
V6(HKEY itf_key, PSTR addrs, PDWORD size)
@@ -2309,7 +2304,7 @@
  *        =
                        the terminating zeros or 0=2E
  * @param[in]     ca=
pacity        capacity of the \p domains buffer in bytes
  *
- * @return LS=
TATUS NO_ERROR if all domain suffix(es) were converted successfully,
+ * @r=
eturn NO_ERROR if all domain suffix(es) were converted successfully,
  *   =
      ERROR_FILE_NOT_FOUND if no domain was left after the conversion,
  * =
        ERROR_MORE_DATA if not all converted domains did fit into the buffe=
r=2E
  *         ERROR_OUTOFMEMORY if the temporary buffer could not be all=
ocated=2E
@@ -2407,7 +2402,7 @@
  *                         set to the size=
 of the string returned, including
  *                         the terminat=
ing zeros or 0=2E
  *
- * @return LSTATUS NO_ERROR if the domain suffix(es)=
 were read successfully,
+ * @return NO_ERROR if the domain suffix(es) were=
 read successfully,
  *         ERROR_FILE_NOT_FOUND if no domain was found=
 for the interface,
  *         ERROR_MORE_DATA if the list did not fit int=
o the buffer,
  *         any other error indicates an error while reading =
from the registry=2E
@@ -2632,12 +2627,12 @@
  *
  * @return NO_ERROR on su=
ccess, or Windows error code
  */
-static DWORD
+static LSTATUS
 SetNrptRul=
e(HKEY nrpt_key, PCWSTR subkey, PCSTR address, PCWSTR domains, DWORD dom_si=
ze,
             BOOL dnssec)
 {
     /* Create rule subkey */
-    DWORD e=
rr =3D NO_ERROR;
+    LSTATUS err =3D NO_ERROR;
     HKEY rule_key;
     er=
r =3D RegCreateKeyExW(nrpt_key, subkey, 0, NULL, 0, KEY_ALL_ACCESS, NULL, &=
rule_key, NULL);
     if (err)
@@ -2740,13 +2735,12 @@
             break;
=
         }
 
-        DWORD err;
         WCHAR subkey[48];
         swprin=
tf(subkey, _countof(subkey), L"OpenVPNDNSRoutingX-%02x-%lu", ++n, ovpn_pid)=
;
-        err =3D SetNrptRule(nrpt_key, subkey, d->addresses, d->domains, =
d->domains_size, FALSE);
+        LSTATUS err =3D SetNrptRule(nrpt_key, sub=
key, d->addresses, d->domains, d->domains_size, FALSE);
         if (err)
 =
        {
-            MsgToEventLog(M_ERR, L"%S: failed to set rule %s (%l=
u)", __func__, subkey, err);
+            MsgToEventLog(M_ERR, L"%S: failed=
 to set rule %s (%ld)", __func__, subkey, err);
         }
     }
 }
@@ -27=
63,11 +2757,11 @@
  *
  * @return NO_ERROR on success, or a Windows error c=
ode
  */
-static DWORD
+static LSTATUS
 SetNrptRules(HKEY nrpt_key, const n=
rpt_address_t *addresses, const char *domains,
              const char *se=
arch_domains, BOOL dnssec, DWORD ovpn_pid)
 {
-    DWORD err =3D NO_ERROR;
=
+    LSTATUS err =3D NO_ERROR;
     PWSTR wide_domains =3D L"=2E\0"; /* DNS=
 route everything by default */
     DWORD dom_size =3D 6;
 
@@ -2826,7 +28=
20,7 @@
         err =3D SetNrptRule(nrpt_key, subkey, addr_list, wide_doma=
ins, dom_size, dnssec);
         if (err)
         {
-            MsgToEven=
tLog(M_ERR, L"%S: failed to set rule %s (%lu)", __func__, subkey, err);
+  =
          MsgToEventLog(M_ERR, L"%S: failed to set rule %s (%ld)", __func__=
, subkey, err);
         }
     }
 
@@ -3044,14 +3038,15 @@
     }
 
     H=
KEY key;
-    LSTATUS err =3D OpenNrptBaseKey(&key, &gpol_nrpt);
-    if (e=
rr)
+    LSTATUS reg_err =3D OpenNrptBaseKey(&key, &gpol_nrpt);
+    if (re=
g_err)
     {
-        return err;
+        return (DWORD)reg_err;
     }
 =

     /* Add undo information first in case there's no heap left */
     PD=
WORD pid =3D malloc(sizeof(ovpn_pid));
+    DWORD err =3D 0;
     if (!pid)=

     {
         err =3D ERROR_OUTOFMEMORY;
@@ -3067,10 +3062,11 @@
 
     =
/* Set NRPT rules */
     BOOL dnssec =3D (msg->flags & nrpt_dnssec) !=3D 0=
;
-    err =3D SetNrptRules(key, msg->addresses, msg->resolve_domains, msg-=
>search_domains, dnssec,
-                       ovpn_pid);
-    if (err)
+=
    reg_err =3D SetNrptRules(key, msg->addresses, msg->resolve_domains, msg=
->search_domains, dnssec,
+                           ovpn_pid);
+    if (r=
eg_err)
     {
+        err =3D (DWORD)reg_err;
         goto out;
     }
 =

@@ -3082,9 +3078,10 @@
      */
     if (msg->search_domains[0] || !msg->r=
esolve_domains[0])
     {
-        err =3D SetNameServerAddresses(iid, msg-=
>addresses);
-        if (err)
+        reg_err =3D SetNameServerAddresses(=
iid, msg->addresses);
+        if (reg_err)
         {
+            err =3D=
 (DWORD)reg_err;
             goto out;
         }
     }
@@ -3092,7 +3089,=
7 @@
     /* Set search domains, if any */
     if (msg->search_domains[0])=

     {
-        err =3D SetDnsSearchDomains(msg->iface=2Ename, msg->search=
_domains, &gpol_list, lists);
+        err =3D (DWORD)SetDnsSearchDomains(m=
sg->iface=2Ename, msg->search_domains, &gpol_list, lists);
     }
 
     Ap=
plyDnsSettings(gpol_nrpt || gpol_list);
@@ -3400,7 +3397,7 @@
             =
switch (type)
             {
                 case address:
-              =
      DeleteAddress(item->data);
+                    DeleteUnicastIpAddres=
sEntry(item->data);
                     break;
 
                 case rou=
te:
@@ -3810,7 +3807,7 @@
     RPC_STATUS rpc_stat =3D UuidCreate(&pipe_uui=
d);
     if (rpc_stat !=3D RPC_S_OK)
     {
-        ReturnError(pipe, rpc_=
stat, L"UuidCreate", 1, &exit_event);
+        ReturnError(pipe, (DWORD)rpc=
_stat, L"UuidCreate", 1, &exit_event);
         goto out;
     }
 
@@ -3818=
,7 +3815,7 @@
     rpc_stat =3D UuidToStringW(&pipe_uuid, &pipe_uuid_str);
=
     if (rpc_stat !=3D RPC_S_OK)
     {
-        ReturnError(pipe, rpc_stat=
, L"UuidToString", 1, &exit_event);
+        ReturnError(pipe, (DWORD)rpc_s=
tat, L"UuidToString", 1, &exit_event);
         goto out;
     }
     swpri=
ntf(ovpn_pipe_name, _countof(ovpn_pipe_name),

-- 
To view, visit https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2355?usp=3Demail
To unsubscribe, or for h=
elp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: I1f775940c13cf989cf804bf637d4a63c3fe5aaaf
Ge=
rrit-Change-Number: 2355
Gerrit-PatchSet: 3
Gerrit-Owner: Frank Lichtenheld=
 <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Ger=
rit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-=
devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <ra=
zvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Att=
ention: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--mL3vb2FKKIk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Gert Doering, R=C4=
=83zvan Cojocaru=2E </p>
<p>Frank Lichtenheld <strong>uploaded patch set #3=
</strong> to this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2355?usp=3Demail">View Change</a></p><p>The following approval=
s got outdated and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru, Cod=
e-Review-1 by Gert Doering</p><p>The change is no longer submittable: Code-=
Review and checks~ChecksSubmitRule are unsatisfied now=2E</p><pre class=3D"=
blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
Cleaning up Windows error handling for sign conversion<br><br>This is a mes=
s, generally=2E Most functions return errors<br>as DWORD, but the Reg* ones=
 use LSTATUS which is signed=2E<br><br>Trying to untangle this a bit, but s=
till requires copious<br>casting=2E<br><br>Change-Id: I1f775940c13cf989cf80=
4bf637d4a63c3fe5aaaf<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenh=
eld=2Ecom&gt;<br>---<br>M include/openvpn-msg=2Eh<br>M src/openvpn/error=2E=
c<br>M src/openvpn/error=2Eh<br>M src/openvpn/route=2Ec<br>M src/openvpn/tu=
n=2Ec<br>M src/openvpn/win32=2Ec<br>M src/openvpnserv/common=2Ec<br>M src/o=
penvpnserv/interactive=2Ec<br>8 files changed, 72 insertions(+), 94 deletio=
ns(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:2941=
8/openvpn refs/changes/55/2355/3</pre><pre style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;"><span>diff --git a/include/openvpn-msg=
=2Eh b/include/openvpn-msg=2Eh</span><br><span>index dd20f7b=2E=2E9f0c9ce 1=
00644</span><br><span>--- a/include/openvpn-msg=2Eh</span><br><span>+++ b/i=
nclude/openvpn-msg=2Eh</span><br><span>@@ -157,7 +157,7 @@</span><br><span>=
 typedef struct</span><br><span> {</span><br><span>     message_header_t he=
ader;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int error_nu=
mber;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    DWORD erro=
r_number;</span><br><span> } ack_message_t;</span><br><span> </span><br><sp=
an> typedef struct</span><br><span>diff --git a/src/openvpn/error=2Ec b/src=
/openvpn/error=2Ec</span><br><span>index a3f7990=2E=2E18d0b57 100644</span>=
<br><span>--- a/src/openvpn/error=2Ec</span><br><span>+++ b/src/openvpn/err=
or=2Ec</span><br><span>@@ -219,18 +219,13 @@</span><br><span>     va_end(ar=
glist);</span><br><span> }</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-#if defined(_WIN32) &amp;&amp; (defined(__GNUC__) ||=
 defined(__clang__))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#=
pragma GCC diagnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-</span><br><span> static const char *</span><b=
r><span> openvpn_strerror(int err, bool crt_error, struct gc_arena *gc)</sp=
an><br><span> {</span><br><span> #ifdef _WIN32</span><br><span>     if (!cr=
t_error)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        return strerror_win32(err, gc);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        return strerror_win32((DWORD)err, gc)=
;</span><br><span>     }</span><br><span> #endif</span><br><span>     retur=
n strerror(err);</span><br><span>@@ -694,10 +689,6 @@</span><br><span>     =
}</span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-#if defined(_WIN32) &amp;&amp; (defined(__GNUC__) || defin=
ed(__clang__))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma=
 GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#e=
ndif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>=
 /*</span><br><span>  * In multiclient mode, put a client-specific prefix</=
span><br><span>  * before each message=2E</span><br><span>diff --git a/src/=
openvpn/error=2Eh b/src/openvpn/error=2Eh</span><br><span>index 0056d05=2E=
=2E91d4ffe 100644</span><br><span>--- a/src/openvpn/error=2Eh</span><br><sp=
an>+++ b/src/openvpn/error=2Eh</span><br><span>@@ -406,18 +406,13 @@</span>=
<br><span> }</span><br><span> #endif</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-#if defined(_WIN32) &amp;&amp; (defined(__=
GNUC__) || defined(__clang__))</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#pragma GCC diagnostic push</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> static inline int<=
/span><br><span> openvpn_errno_maybe_crt(bool *crt_error)</span><br><span> =
{</span><br><span>     int err =3D 0;</span><br><span> #ifdef _WIN32</span>=
<br><span>     *crt_error =3D false;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    err =3D GetLastError();</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    err =3D (int)GetLastError();</span><br><span>   =
  if (err =3D=3D ERROR_SUCCESS)</span><br><span>     {</span><br><span>    =
     /* error is likely C runtime */</span><br><span>@@ -431,10 +426,6 @@</=
span><br><span>     return err;</span><br><span> }</span><br><span> </span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(_WIN32) &amp;&am=
p; (defined(__GNUC__) || defined(__clang__))</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-</span><br><span> #include &quot;errlevel=2Eh&quot;</span><br>=
<span> </span><br><span> #endif /* ifndef ERROR_H */</span><br><span>diff -=
-git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec</span><br><span>index =
82cb7f0=2E=2E0a1e65f 100644</span><br><span>--- a/src/openvpn/route=2Ec</sp=
an><br><span>+++ b/src/openvpn/route=2Ec</span><br><span>@@ -2805,7 +2805,7=
 @@</span><br><span>         ret =3D (ack=2Eerror_number =3D=3D ERROR_OBJEC=
T_ALREADY_EXISTS) ? RTA_EEXIST : RTA_ERROR;</span><br><span>         if (re=
t =3D=3D RTA_ERROR)</span><br><span>         {</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            msg(M_WARN, &quot;ERROR: route %s fail=
ed using service: %s [status=3D%d if_index=3D%lu]&quot;,</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            msg(M_WARN, &quot;ERROR: r=
oute %s failed using service: %s [status=3D%lu if_index=3D%lu]&quot;,</span=
><br><span>                 (add ? &quot;addition&quot; : &quot;deletion&qu=
ot;), strerror_win32(ack=2Eerror_number, &amp;gc),</span><br><span>        =
         ack=2Eerror_number, rt-&gt;iface=2Eindex);</span><br><span>       =
  }</span><br><span>diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec<=
/span><br><span>index 65edf73=2E=2E074fe20 100644</span><br><span>--- a/src=
/openvpn/tun=2Ec</span><br><span>+++ b/src/openvpn/tun=2Ec</span><br><span>=
@@ -157,7 +157,7 @@</span><br><span> </span><br><span>     if (ack=2Eerror_=
number !=3D NO_ERROR)</span><br><span>     {</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;TUN: %s address failed usi=
ng service: %s [status=3D%d if_index=3D%lu]&quot;,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        msg(M_WARN, &quot;TUN: %s address fa=
iled using service: %s [status=3D%lu if_index=3D%lu]&quot;,</span><br><span=
>             (add ? &quot;adding&quot; : &quot;deleting&quot;), strerror_w=
in32(ack=2Eerror_number, &amp;gc), ack=2Eerror_number,</span><br><span>    =
         addr=2Eiface=2Eindex);</span><br><span>         goto out;</span><b=
r><span>@@ -228,7 +228,7 @@</span><br><span> </span><br><span>     if (ack=
=2Eerror_number !=3D NO_ERROR)</span><br><span>     {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;TUN: %s DNS domai=
ns failed using service: %s [status=3D%d if_name=3D%s]&quot;,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN, &quot;TUN: %s=
 DNS domains failed using service: %s [status=3D%lu if_name=3D%s]&quot;,</s=
pan><br><span>             (add ? &quot;adding&quot; : &quot;deleting&quot;=
), strerror_win32(ack=2Eerror_number, &amp;gc), ack=2Eerror_number,</span><=
br><span>             dns=2Eiface=2Ename);</span><br><span>         goto ou=
t;</span><br><span>@@ -297,7 +297,7 @@</span><br><span> </span><br><span>  =
   if (ack=2Eerror_number !=3D NO_ERROR)</span><br><span>     {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;TUN: %s=
 %s dns failed using service: %s [status=3D%d if_name=3D%s]&quot;,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN, &quot;TU=
N: %s %s dns failed using service: %s [status=3D%lu if_name=3D%s]&quot;,</s=
pan><br><span>             (add ? &quot;adding&quot; : &quot;deleting&quot;=
), ip_proto_name, strerror_win32(ack=2Eerror_number, &amp;gc),</span><br><s=
pan>             ack=2Eerror_number, dns=2Eiface=2Ename);</span><br><span> =
        goto out;</span><br><span>@@ -353,7 +353,7 @@</span><br><span> </sp=
an><br><span>     if (ack=2Eerror_number !=3D NO_ERROR)</span><br><span>   =
  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_WARN=
, &quot;TUN: %s WINS failed using service: %s [status=3D%d if_name=3D%s]&qu=
ot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_W=
ARN, &quot;TUN: %s WINS failed using service: %s [status=3D%lu if_name=3D%s=
]&quot;,</span><br><span>             (add ? &quot;adding&quot; : &quot;del=
eting&quot;), strerror_win32(ack=2Eerror_number, &amp;gc),</span><br><span>=
             ack=2Eerror_number, wins=2Eiface=2Ename);</span><br><span>    =
     goto out;</span><br><span>@@ -391,7 +391,7 @@</span><br><span> </span>=
<br><span>     if (ack=2Eerror_number !=3D NO_ERROR)</span><br><span>     {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_NONFATA=
L, &quot;TUN: setting %s mtu using service failed: %s [status=3D%d if_index=
=3D%lu]&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   msg(M_NONFATAL, &quot;TUN: setting %s mtu using service failed: %s [stat=
us=3D%lu if_index=3D%lu]&quot;,</span><br><span>             family_name, s=
trerror_win32(ack=2Eerror_number, &amp;gc), ack=2Eerror_number,</span><br><=
span>             mtu_msg=2Eiface=2Eindex);</span><br><span>     }</span><b=
r><span>@@ -469,7 +469,7 @@</span><br><span> </span><br><span>     if (ack=
=2Eerror_number !=3D NO_ERROR)</span><br><span>     {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        msg(M_NONFATAL, &quot;TUN: creating=
 %s adapter using service failed: %s [status=3D%d]&quot;,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        msg(M_NONFATAL, &quot;TUN: cr=
eating %s adapter using service failed: %s [status=3D%lu]&quot;,</span><br>=
<span>             print_tun_backend_driver(driver_type), strerror_win32(ac=
k=2Eerror_number, &amp;gc),</span><br><span>             ack=2Eerror_number=
);</span><br><span>     }</span><br><span>@@ -5305,7 +5305,7 @@</span><br><=
span> </span><br><span>     if (ack=2Eerror_number !=3D NO_ERROR)</span><br=
><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
msg(M_NONFATAL, &quot;TUN: enabling dhcp using service failed: %s [status=
=3D%d if_index=3D%lu]&quot;,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        msg(M_NONFATAL, &quot;TUN: enabling dhcp using service fai=
led: %s [status=3D%lu if_index=3D%lu]&quot;,</span><br><span>             s=
trerror_win32(ack=2Eerror_number, &amp;gc), ack=2Eerror_number, dhcp=2Eifac=
e=2Eindex);</span><br><span>     }</span><br><span>     else</span><br><spa=
n>@@ -5477,7 +5477,7 @@</span><br><span> </span><br><span>     else if (ack=
=2Eerror_number !=3D NO_ERROR)</span><br><span>     {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;Register_dns fail=
ed using service: %s [status=3D0x%x]&quot;,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        msg(M_WARN, &quot;Register_dns failed using=
 service: %s [status=3D0x%lx]&quot;,</span><br><span>             strerror_=
win32(ack=2Eerror_number, &amp;gc), ack=2Eerror_number);</span><br><span>  =
   }</span><br><span> </span><br><span>diff --git a/src/openvpn/win32=2Ec b=
/src/openvpn/win32=2Ec</span><br><span>index 2415847=2E=2Ea4ed152 100644</s=
pan><br><span>--- a/src/openvpn/win32=2Ec</span><br><span>+++ b/src/openvpn=
/win32=2Ec</span><br><span>@@ -1239,7 +1239,7 @@</span><br><span>     if (a=
ck=2Eerror_number !=3D NO_ERROR)</span><br><span>     {</span><br><span>   =
      msg(M_WARN,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
        &quot;WFP block: %s block filters using service failed: %s [status=
=3D0x%x if_index=3D%lu]&quot;,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            &quot;WFP block: %s block filters using service fail=
ed: %s [status=3D0x%lx if_index=3D%lu]&quot;,</span><br><span>             =
(add ? &quot;adding&quot; : &quot;deleting&quot;), strerror_win32(ack=2Eerr=
or_number, &amp;gc), ack=2Eerror_number,</span><br><span>             data=
=2Eiface=2Eindex);</span><br><span>         goto out;</span><br><span>diff =
--git a/src/openvpnserv/common=2Ec b/src/openvpnserv/common=2Ec</span><br><=
span>index ca4fc15=2E=2E6c1250b 100644</span><br><span>--- a/src/openvpnser=
v/common=2Ec</span><br><span>+++ b/src/openvpnserv/common=2Ec</span><br><sp=
an>@@ -33,7 +33,7 @@</span><br><span> static DWORD</span><br><span> GetRegS=
tring(HKEY key, LPCWSTR value, LPWSTR data, DWORD size, LPCWSTR default_val=
ue)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    LONG status =3D RegGetValue(key, NULL, value, RRF_RT_REG_SZ, NULL, (LP=
BYTE)data, &amp;size);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    LSTATUS status =3D RegGetValue(key, NULL, value, RRF_RT_REG_SZ, NULL=
, (LPBYTE)data, &amp;size);</span><br><span> </span><br><span>     if (stat=
us =3D=3D ERROR_FILE_NOT_FOUND &amp;&amp; default_value)</span><br><span>  =
   {</span><br><span>@@ -46,7 +46,7 @@</span><br><span> </span><br><span>  =
   if (status !=3D ERROR_SUCCESS)</span><br><span>     {</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        SetLastError(status);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        SetLastError((DWORD)st=
atus);</span><br><span>         return MsgToEventLog(</span><br><span>     =
        M_SYSERR,</span><br><span>             L&quot;Error querying regist=
ry value: HKLM\\SOFTWARE\\&quot; _L(PACKAGE_NAME) L&quot;%ls\\%ls&quot;,</s=
pan><br><span>@@ -86,19 +86,18 @@</span><br><span> </span><br><span>     sw=
printf(reg_path, _countof(reg_path), L&quot;SOFTWARE\\&quot; _L(PACKAGE_NAM=
E) L&quot;%ls&quot;, service_instance);</span><br><span> </span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    LONG status =3D RegOpenKeyEx(HKEY_L=
OCAL_MACHINE, reg_path, 0, KEY_READ, &amp;key);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    LSTATUS status =3D RegOpenKeyEx(HKEY_LOCAL_=
MACHINE, reg_path, 0, KEY_READ, &amp;key);</span><br><span>     if (status =
!=3D ERROR_SUCCESS)</span><br><span>     {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        SetLastError(status);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        SetLastError((DWORD)status);</span><=
br><span>         return MsgToEventLog(M_SYSERR, L&quot;Could not open Regi=
stry key HKLM\\%ls not found&quot;,</span><br><span>                       =
       reg_path);</span><br><span>     }</span><br><span> </span><br><span>=
     /* The default value of REG_KEY is the install path */</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    status =3D GetRegString(key, NULL=
, install_path, sizeof(install_path), NULL);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    if (status !=3D ERROR_SUCCESS)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    error =3D GetRegString(key, NULL,=
 install_path, sizeof(install_path), NULL);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (error !=3D ERROR_SUCCESS)</span><br><span> =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        error =
=3D status;</span><br><span>         goto out;</span><br><span>     }</span=
><br><span> </span><br><span>diff --git a/src/openvpnserv/interactive=2Ec b=
/src/openvpnserv/interactive=2Ec</span><br><span>index 240aeaf=2E=2E4ef4e8b=
 100644</span><br><span>--- a/src/openvpnserv/interactive=2Ec</span><br><sp=
an>+++ b/src/openvpnserv/interactive=2Ec</span><br><span>@@ -545,7 +545,7 @=
@</span><br><span>     return sa_inet;</span><br><span> }</span><br><span> =
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static DWORD</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+static NETIO_STATUS</span><b=
r><span> InterfaceLuid(const char *iface_name, PNET_LUID luid)</span><br><s=
pan> {</span><br><span>     NETIO_STATUS convert_status;</span><br><span>@@=
 -569,16 +569,10 @@</span><br><span>     return memcmp(item, address, sizeo=
f(MIB_UNICASTIPADDRESS_ROW)) =3D=3D 0 ? TRUE : FALSE;</span><br><span> }</s=
pan><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-static=
 DWORD</span><br><span style=3D"color: hsl(0, 100%, 40%);">-DeleteAddress(P=
MIB_UNICASTIPADDRESS_ROW addr_row)</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ret=
urn DeleteUnicastIpAddressEntry(addr_row);</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static DWORD</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static NETIO_STATUS</span><=
br><span> HandleAddressMessage(address_message_t *msg, undo_lists_t *lists)=
</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  DWORD err;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    NET=
IO_STATUS err;</span><br><span>     PMIB_UNICASTIPADDRESS_ROW addr_row;</sp=
an><br><span>     BOOL add =3D msg-&gt;header=2Etype =3D=3D msg_add_address=
;</span><br><span> </span><br><span>@@ -621,12 +615,12 @@</span><br><span> =
        err =3D AddListItem(&amp;(*lists)[address], addr_row);</span><br><s=
pan>         if (err)</span><br><span>         {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-            DeleteAddress(addr_row);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            DeleteUnicastIpAddr=
essEntry(addr_row);</span><br><span>         }</span><br><span>     }</span=
><br><span>     else</span><br><span>     {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        err =3D DeleteAddress(addr_row);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        err =3D DeleteUnicastIpA=
ddressEntry(addr_row);</span><br><span>         if (err)</span><br><span>  =
       {</span><br><span>             goto out;</span><br><span>@@ -1225,10=
 +1219,10 @@</span><br><span>  *</span><br><span>  * @return NO_ERROR on su=
ccess, or the Windows error code for the failure</span><br><span>  */</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-static DWORD</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+static NETIO_STATUS</span><br><spa=
n> InterfaceIdString(PCSTR itf_name, PWSTR str, size_t len)</span><br><span=
> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    DWORD err;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    NETIO_STATUS err;</=
span><br><span>     GUID guid;</span><br><span>     NET_LUID luid;</span><b=
r><span>     PWSTR iid_str =3D NULL;</span><br><span>@@ -1784,10 +1778,10 @=
@</span><br><span>  * The gpol value is only valid if the function returns =
no error=2E In the error</span><br><span>  * case nothing is changed=2E</sp=
an><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-stat=
ic DWORD</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static LSTA=
TUS</span><br><span> SetDnsSearchDomains(PCSTR itf_name, PCSTR domains, PBO=
OL gpol, undo_lists_t *lists)</span><br><span> {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    DWORD err =3D ERROR_OUTOFMEMORY;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    LSTATUS err =3D ERROR_OUTOF=
MEMORY;</span><br><span> </span><br><span>     HKEY list_key;</span><br><sp=
an>     BOOL have_list =3D GetDnsSearchListKey(itf_name, gpol, &amp;list_ke=
y);</span><br><span>@@ -1882,12 +1876,12 @@</span><br><span>  * @param fami=
ly    internet address family to set the servers for</span><br><span>  * @p=
aram value     the value to set the name servers to</span><br><span>  *</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">- * @return DWORD NO_ERROR=
 on success, a Windows error code otherwise</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * @return NO_ERROR on success, a Windows error cod=
e otherwise</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-static DWORD</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+static LSTATUS</span><br><span> SetNameServersValue(PCWSTR itf_id, ADDR=
ESS_FAMILY family, PCSTR value)</span><br><span> {</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    DWORD err;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    LSTATUS err;</span><br><span> </span><br><span>=
     HKEY itfs;</span><br><span>     if (!GetInterfacesKey(family, &amp;itf=
s))</span><br><span>@@ -1929,9 +1923,9 @@</span><br><span>  * @param itf_id=
    the interface id to clear the servers for</span><br><span>  * @param fa=
mily    internet address family to clear the servers for</span><br><span>  =
*</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @return DWORD NO_=
ERROR on success, a Windows error code otherwise</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * @return NO_ERROR on success, a Windows erro=
r code otherwise</span><br><span>  */</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-static DWORD</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static LSTATUS</span><br><span> ResetNameServers(PCWSTR itf_id, AD=
DRESS_FAMILY family)</span><br><span> {</span><br><span>     return SetName=
ServersValue(itf_id, family, &quot;&quot;);</span><br><span>@@ -1940,7 +193=
4,6 @@</span><br><span> static DWORD</span><br><span> HandleDNSConfigMessag=
e(const dns_cfg_message_t *msg, undo_lists_t *lists)</span><br><span> {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    DWORD err =3D 0;</spa=
n><br><span>     undo_type_t undo_type =3D (msg-&gt;family =3D=3D AF_INET6)=
 ? undo_dns6 : undo_dns4;</span><br><span>     unsigned int addr_len =3D ms=
g-&gt;addr_len;</span><br><span> </span><br><span>@@ -1965,10 +1958,10 @@</=
span><br><span>     }</span><br><span> </span><br><span>     WCHAR iid[64];=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    err =3D Interface=
IdString(msg-&gt;iface=2Ename, iid, _countof(iid));</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    if (err)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    DWORD iid_err =3D InterfaceIdString(msg-&gt;if=
ace=2Ename, iid, _countof(iid));</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (iid_err)</span><br><span>     {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        return err;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return iid_err;</span><br><span> =
    }</span><br><span> </span><br><span>     /* We delete all current addre=
sses before adding any</span><br><span>@@ -1976,10 +1969,10 @@</span><br><s=
pan>      */</span><br><span>     if (addr_len &gt; 0 || msg-&gt;header=2Et=
ype =3D=3D msg_del_dns_cfg)</span><br><span>     {</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        err =3D ResetNameServers(iid, msg-&gt;=
family);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        LST=
ATUS err =3D ResetNameServers(iid, msg-&gt;family);</span><br><span>       =
  if (err)</span><br><span>         {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-            return err;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            return (DWORD)err;</span><br><span>        =
 }</span><br><span>         free(RemoveListItem(&amp;(*lists)[undo_type], C=
mpAny, iid));</span><br><span>     }</span><br><span>@@ -1987,13 +1980,14 @=
@</span><br><span>     if (msg-&gt;header=2Etype =3D=3D msg_del_dns_cfg)</s=
pan><br><span>     {</span><br><span>         BOOL gpol =3D FALSE;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        LSTATUS err =3D 0;</=
span><br><span>         if (msg-&gt;domains[0])</span><br><span>         {<=
/span><br><span>             /* setting an empty domain list removes any pr=
evious value */</span><br><span>             err =3D SetDnsSearchDomains(ms=
g-&gt;iface=2Ename, NULL, &amp;gpol, lists);</span><br><span>         }</sp=
an><br><span>         ApplyDnsSettings(gpol);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        return err; /* job done */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        return (DWORD)err; /* job do=
ne */</span><br><span>     }</span><br><span> </span><br><span>     if (add=
r_len &gt; 0)</span><br><span>@@ -2020,10 +2014,10 @@</span><br><span>     =
        offset =3D strlen(addrs);</span><br><span>         }</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-        err =3D Se=
tNameServersValue(iid, msg-&gt;family, addrs);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        LSTATUS err =3D SetNameServersValue(iid,=
 msg-&gt;family, addrs);</span><br><span>         if (err)</span><br><span>=
         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
 return err;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     return (DWORD)err;</span><br><span>         }</span><br><span> </span>=
<br><span>         wchar_t *tmp_iid =3D _wcsdup(iid);</span><br><span>@@ -2=
036,13 +2030,14 @@</span><br><span>     }</span><br><span> </span><br><span=
>     BOOL gpol =3D FALSE;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    LSTATUS domain_err =3D 0;</span><br><span>     if (msg-&gt;domai=
ns[0])</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        err =3D SetDnsSearchDomains(msg-&gt;iface=2Ename, msg-&gt;d=
omains, &amp;gpol, lists);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        domain_err =3D SetDnsSearchDomains(msg-&gt;iface=2Ename, msg=
-&gt;domains, &amp;gpol, lists);</span><br><span>     }</span><br><span>   =
  ApplyDnsSettings(gpol);</span><br><span> </span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    return err;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    return (DWORD)domain_err;</span><br><span> }</span><b=
r><span> </span><br><span> /**</span><br><span>@@ -2076,7 +2071,7 @@</span>=
<br><span>  * @param itf_id        the VPN interface ID to set the name ser=
vers for</span><br><span>  * @param addresses     the list of NRPT addresse=
s</span><br><span>  *</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
 * @return LSTATUS NO_ERROR in case of success, a Windows error code otherw=
ise</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return NO_ER=
ROR in case of success, a Windows error code otherwise</span><br><span>  */=
</span><br><span> static LSTATUS</span><br><span> SetNameServerAddresses(PW=
STR itf_id, const nrpt_address_t *addresses)</span><br><span>@@ -2147,7 +21=
42,7 @@</span><br><span>  * @param  size       pointer to the size of the b=
uffer, contains the</span><br><span>  *                    size of the addr=
esses on return</span><br><span>  *</span><br><span style=3D"color: hsl(0, =
100%, 40%);">- * @return LSTATUS NO_ERROR on success, a Windows error code =
otherwise</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return=
 NO_ERROR on success, a Windows error code otherwise</span><br><span>  */</=
span><br><span> static LSTATUS</span><br><span> GetItfDnsServersV4(HKEY itf=
_key, PSTR addrs, PDWORD size)</span><br><span>@@ -2193,7 +2188,7 @@</span>=
<br><span>  * @param  size       pointer to the size of the buffer, contain=
s the</span><br><span>  *                    size of the addresses on retur=
n</span><br><span>  *</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
 * @return LSTATUS NO_ERROR on success, a Windows error code otherwise</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return NO_ERROR on s=
uccess, a Windows error code otherwise</span><br><span>  */</span><br><span=
> static LSTATUS</span><br><span> GetItfDnsServersV6(HKEY itf_key, PSTR add=
rs, PDWORD size)</span><br><span>@@ -2309,7 +2304,7 @@</span><br><span>  * =
                               the terminating zeros or 0=2E</span><br><spa=
n>  * @param[in]     capacity        capacity of the \p domains buffer in b=
ytes</span><br><span>  *</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">- * @return LSTATUS NO_ERROR if all domain suffix(es) were converted succ=
essfully,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return=
 NO_ERROR if all domain suffix(es) were converted successfully,</span><br><=
span>  *         ERROR_FILE_NOT_FOUND if no domain was left after the conve=
rsion,</span><br><span>  *         ERROR_MORE_DATA if not all converted dom=
ains did fit into the buffer=2E</span><br><span>  *         ERROR_OUTOFMEMO=
RY if the temporary buffer could not be allocated=2E</span><br><span>@@ -24=
07,7 +2402,7 @@</span><br><span>  *                         set to the size=
 of the string returned, including</span><br><span>  *                     =
    the terminating zeros or 0=2E</span><br><span>  *</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- * @return LSTATUS NO_ERROR if the domain s=
uffix(es) were read successfully,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * @return NO_ERROR if the domain suffix(es) were read succes=
sfully,</span><br><span>  *         ERROR_FILE_NOT_FOUND if no domain was f=
ound for the interface,</span><br><span>  *         ERROR_MORE_DATA if the =
list did not fit into the buffer,</span><br><span>  *         any other err=
or indicates an error while reading from the registry=2E</span><br><span>@@=
 -2632,12 +2627,12 @@</span><br><span>  *</span><br><span>  * @return NO_ER=
ROR on success, or Windows error code</span><br><span>  */</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-static DWORD</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+static LSTATUS</span><br><span> SetNrptRule(H=
KEY nrpt_key, PCWSTR subkey, PCSTR address, PCWSTR domains, DWORD dom_size,=
</span><br><span>             BOOL dnssec)</span><br><span> {</span><br><sp=
an>     /* Create rule subkey */</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    DWORD err =3D NO_ERROR;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    LSTATUS err =3D NO_ERROR;</span><br><span>     HKEY =
rule_key;</span><br><span>     err =3D RegCreateKeyExW(nrpt_key, subkey, 0,=
 NULL, 0, KEY_ALL_ACCESS, NULL, &amp;rule_key, NULL);</span><br><span>     =
if (err)</span><br><span>@@ -2740,13 +2735,12 @@</span><br><span>          =
   break;</span><br><span>         }</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        DWORD err;</span><br><span>       =
  WCHAR subkey[48];</span><br><span>         swprintf(subkey, _countof(subk=
ey), L&quot;OpenVPNDNSRoutingX-%02x-%lu&quot;, ++n, ovpn_pid);</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        err =3D SetNrptRule(nrpt_k=
ey, subkey, d-&gt;addresses, d-&gt;domains, d-&gt;domains_size, FALSE);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        LSTATUS err =3D=
 SetNrptRule(nrpt_key, subkey, d-&gt;addresses, d-&gt;domains, d-&gt;domain=
s_size, FALSE);</span><br><span>         if (err)</span><br><span>         =
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            MsgToEve=
ntLog(M_ERR, L&quot;%S: failed to set rule %s (%lu)&quot;, __func__, subkey=
, err);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
MsgToEventLog(M_ERR, L&quot;%S: failed to set rule %s (%ld)&quot;, __func__=
, subkey, err);</span><br><span>         }</span><br><span>     }</span><br=
><span> }</span><br><span>@@ -2763,11 +2757,11 @@</span><br><span>  *</span=
><br><span>  * @return NO_ERROR on success, or a Windows error code</span><=
br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static D=
WORD</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static LSTATUS<=
/span><br><span> SetNrptRules(HKEY nrpt_key, const nrpt_address_t *addresse=
s, const char *domains,</span><br><span>              const char *search_do=
mains, BOOL dnssec, DWORD ovpn_pid)</span><br><span> {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    DWORD err =3D NO_ERROR;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    LSTATUS err =3D NO_ERROR;</spa=
n><br><span>     PWSTR wide_domains =3D L&quot;=2E\0&quot;; /* DNS route ev=
erything by default */</span><br><span>     DWORD dom_size =3D 6;</span><br=
><span> </span><br><span>@@ -2826,7 +2820,7 @@</span><br><span>         err=
 =3D SetNrptRule(nrpt_key, subkey, addr_list, wide_domains, dom_size, dnsse=
c);</span><br><span>         if (err)</span><br><span>         {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-            MsgToEventLog(M_ERR,=
 L&quot;%S: failed to set rule %s (%lu)&quot;, __func__, subkey, err);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            MsgToEventLo=
g(M_ERR, L&quot;%S: failed to set rule %s (%ld)&quot;, __func__, subkey, er=
r);</span><br><span>         }</span><br><span>     }</span><br><span> </sp=
an><br><span>@@ -3044,14 +3038,15 @@</span><br><span>     }</span><br><span=
> </span><br><span>     HKEY key;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    LSTATUS err =3D OpenNrptBaseKey(&amp;key, &amp;gpol_nrpt);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (err)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    LSTATUS reg_err =3D OpenN=
rptBaseKey(&amp;key, &amp;gpol_nrpt);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    if (reg_err)</span><br><span>     {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        return err;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        return (DWORD)reg_err;</span><b=
r><span>     }</span><br><span> </span><br><span>     /* Add undo informati=
on first in case there&#39;s no heap left */</span><br><span>     PDWORD pi=
d =3D malloc(sizeof(ovpn_pid));</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    DWORD err =3D 0;</span><br><span>     if (!pid)</span><br><=
span>     {</span><br><span>         err =3D ERROR_OUTOFMEMORY;</span><br><=
span>@@ -3067,10 +3062,11 @@</span><br><span> </span><br><span>     /* Set =
NRPT rules */</span><br><span>     BOOL dnssec =3D (msg-&gt;flags &amp; nrp=
t_dnssec) !=3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
err =3D SetNrptRules(key, msg-&gt;addresses, msg-&gt;resolve_domains, msg-&=
gt;search_domains, dnssec,</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                       ovpn_pid);</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    if (err)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    reg_err =3D SetNrptRules(key, msg-&gt;addresses, msg-&gt;reso=
lve_domains, msg-&gt;search_domains, dnssec,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                           ovpn_pid);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    if (reg_err)</span><br><span=
>     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        err =
=3D (DWORD)reg_err;</span><br><span>         goto out;</span><br><span>    =
 }</span><br><span> </span><br><span>@@ -3082,9 +3078,10 @@</span><br><span=
>      */</span><br><span>     if (msg-&gt;search_domains[0] || !msg-&gt;re=
solve_domains[0])</span><br><span>     {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        err =3D SetNameServerAddresses(iid, msg-&gt;addr=
esses);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (er=
r)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        reg_err =
=3D SetNameServerAddresses(iid, msg-&gt;addresses);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (reg_err)</span><br><span>    =
     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            e=
rr =3D (DWORD)reg_err;</span><br><span>             goto out;</span><br><sp=
an>         }</span><br><span>     }</span><br><span>@@ -3092,7 +3089,7 @@<=
/span><br><span>     /* Set search domains, if any */</span><br><span>     =
if (msg-&gt;search_domains[0])</span><br><span>     {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        err =3D SetDnsSearchDomains(msg-&gt=
;iface=2Ename, msg-&gt;search_domains, &amp;gpol_list, lists);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        err =3D (DWORD)SetDnsSea=
rchDomains(msg-&gt;iface=2Ename, msg-&gt;search_domains, &amp;gpol_list, li=
sts);</span><br><span>     }</span><br><span> </span><br><span>     ApplyDn=
sSettings(gpol_nrpt || gpol_list);</span><br><span>@@ -3400,7 +3397,7 @@</s=
pan><br><span>             switch (type)</span><br><span>             {</sp=
an><br><span>                 case address:</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-                    DeleteAddress(item-&gt;data);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                    Del=
eteUnicastIpAddressEntry(item-&gt;data);</span><br><span>                  =
   break;</span><br><span> </span><br><span>                 case route:</s=
pan><br><span>@@ -3810,7 +3807,7 @@</span><br><span>     RPC_STATUS rpc_sta=
t =3D UuidCreate(&amp;pipe_uuid);</span><br><span>     if (rpc_stat !=3D RP=
C_S_OK)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        ReturnError(pipe, rpc_stat, L&quot;UuidCreate&quot;, 1, &a=
mp;exit_event);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    ReturnError(pipe, (DWORD)rpc_stat, L&quot;UuidCreate&quot;, 1, &amp;exi=
t_event);</span><br><span>         goto out;</span><br><span>     }</span><=
br><span> </span><br><span>@@ -3818,7 +3815,7 @@</span><br><span>     rpc_s=
tat =3D UuidToStringW(&amp;pipe_uuid, &amp;pipe_uuid_str);</span><br><span>=
     if (rpc_stat !=3D RPC_S_OK)</span><br><span>     {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        ReturnError(pipe, rpc_stat, L&quo=
t;UuidToString&quot;, 1, &amp;exit_event);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        ReturnError(pipe, (DWORD)rpc_stat, L&quot;Uu=
idToString&quot;, 1, &amp;exit_event);</span><br><span>         goto out;</=
span><br><span>     }</span><br><span>     swprintf(ovpn_pipe_name, _counto=
f(ovpn_pipe_name),</span><br></pre><p>To view, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2355?usp=3Demail">change 2355</a>=2E To uns=
ubscribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2355?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I1f775940c13c=
f989cf804bf637d4a63c3fe5aaaf </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 2355 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </d=
iv>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@=
lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert=
@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zv=
an Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@green=
ie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Fra=
nk Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</body></html>
--mL3vb2FKKIk=--


--===============7027121898527741196==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7027121898527741196==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7027121898527741196==--

