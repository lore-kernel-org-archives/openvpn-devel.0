Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE37606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PyozbNUy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AjX3cI8o;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FgVA4ogk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=hER41vd8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c98o69khkBX7Iqo/26CH6E8VJuN0emle4uE0Z7cZnNA=; b=PyozbNUy1xbSAnsM7mvA//lJSa
	l1TWfgvByaWLF1IaiTt/P4ydnwnXA6jTyIp18J5zqt1ZV3JGd68ssfsc/E36Z20/ebxM3zLoxfYRd
	j9htebez+0ZqU7+3XzieO2x7ajUWmFgmCivYkGLx9EtIwHWsdtOJpL2vj9GpKwq4ZlxE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY5gD-000000000MD-0IIX;
	Mon, 30 Nov 2026 18:00:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY5gB-000000000M6-3vSr
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:00:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2GiWa6owuX5H/0UKFF5NkiIIYyvdTXUswRdm3ejYE0g=; b=AjX3cI8oIVT0w5i4ehBzqST2aP
 dMQowvisxOIIw/SG33DbM7PTQ/unXe6WZS0sQKowk2Qy/is1jIp/hxqpBOuVg6+eaDyL/s026xSqm
 vwdJ6723N4taZZ1y7Rhg93vQHpkAYiO2mryshEu8MZN4paTew9QOyiMdgnhwzhGkOWYc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2GiWa6owuX5H/0UKFF5NkiIIYyvdTXUswRdm3ejYE0g=; b=FgVA4ogkGZEq2JUzJLGSg7vRle
 KaroUujfpFTtJg28gPT4OAikKPWLrC1ZcwlUKnMppo8+pxgMxVu//ewNferNxegiH/BGn+PlZUhnP
 u3joDPNeRqLvc8IkuLnniHY2aj0ucO4BS6QOunF5Njj8i1/w8zPRRhNl0tBmjF+6DsUg=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY5g8-000000006WK-1613 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:00:43 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4a358881793so5747629f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 10:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796061634; x=1796666434; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2GiWa6owuX5H/0UKFF5NkiIIYyvdTXUswRdm3ejYE0g=;
 b=hER41vd8jznIfKjQ1B56QVJwTNknEw+ZAuR+yc2l0B4cP/8jN9wQhrFDEZyHkCEf0R
 jm+cbWR4//nDUrWOBfM71O0fO1vTc4Jz4n4S0/cjww/uMM0z5P5VVEcjFHeY9RAskrow
 3UptVlLk7QbN2tFKqEr7+VJVhEEAZ8ZsmAmCOWfFml8rzjTkMeDfXd4UKN2Gb/K/jj6d
 HLeVygkptuS6HQRWe81TtNGJZoXJvd3khUSLaFSm0WdHVePeXjH0j3wppNcJhvzTk82n
 eJuF0ChbMSA8o6hmGDyiRte1LWMgbH3z2cq8Xg87YKAIAbH2313RsxB42QJ2TNroRSVU
 luzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796061634; x=1796666434;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=2GiWa6owuX5H/0UKFF5NkiIIYyvdTXUswRdm3ejYE0g=;
 b=Bi8crfi/9VYCoG3dM09LBjadlCsx7tYNAHMTLvkZTIZDDa6QU+0p6PniThgyJ267J3
 l2+kIKbgOUQjLS5ktEAXLJAjH6Cn18GAKvkYMQdleastfMZzf8RRnGIJnMA/y+9YFgnw
 in5TfgzwH8763hm536GS9vYzgaNFgEtRUXucLSWJf0Ritkt58CzdbGjxul2d3PaVmkO5
 z+ACClEkK6CcFmLdjJKxfhVgFGme1BKe7lXQZTaseZOri9a9zElOIrQ5rS9j5O+H69XY
 acYcI9e1jAN0m60NlnXGxA6Zz7V85RH3bRlZTy2Nydmj9jHXy6tpY1Pg8xHK0L+SGBkv
 A5Sg==
X-Gm-Message-State: APuU4Z/5Np6ZOG15q02D+cbA7unqUW66q8IACpx/1mW+DDPPJgIhVY+l
 TJ7NFWVsZsat7S/orbpUMBwV64FTkTQ1FAHIjIvx6wMYfqPw49BQdGRA44hzqya9/DJKJ17WLDI
 doFWx1Ke+cFsr95tPHQz570txyjKTXzoT0U5SZfSeNWveUhHUmgB6fBWVCkw00O8TtRNA
X-Gm-Gg: AZFdTZc0pxBBgSINBMOhgQw5puxiIFu8ykHmlang5Bbr8SnmyEL46fHIntk736KpnNt
 lEhrFWQAeR2gmQCLyW2+feavLLFdoXlCt9ugPS0kVVu6+4MAteh7Lh8BXSb2YPjs8fdH6FUrQg6
 GqsPXO4RjtWSDjhq8tkG0eUfkUtkrH1GuulNoUvyRqkKmftR6kbetpi8Zxyf5h6mvOQlxZfpWN9
 tx+3zbHjQapVLy8ITCcdzR6DvRBbkna0RSSXilD4mialYl3PQdlPwpc3qg7kPd3yQ6NxiQMFbjw
 4+Z1KnbFb07j4N5mcXotAGNqfMhKFkDnWBZQ+THuNUPXxlm5Mf4xtOZXoU6BOAnWQgqFfB03nOG
 oxDKHIAXo4ZFz9mCvw/6Z1DdAYJY14W0VAPvhMIFkrs2Q42k7xQ/RLf2nurslGDhPzXT9pezDq3
 Qkmxc44rXqEsMLdIW63A77j4LLjLMgLn8AW9IRV1Y3tkPCgaEDNlWXIBMzoS8wD7YleOI5EauJ0
 jbQNIY4b0DOPW4eBtokM7EI4wZHbywD2K6p94l2MJd3Mgnb9kBFKeSmu5CfBl3spwQFgLS7UE4K
 00CWm6UNjGDso4812lZ8s5omuA8XBCUVQ2t6kYAYF3DnpWuPl4qRncNHiY2TFAIsLCVQrnOeCVN
 uQfmkFMyvYsb9vR/6BjUsFxI99GyU1WBZ+2yZYwBWAqMRBWz/MuMC4CiePDmvglKyyf6RaZd3fr
 dqfhVtlGpFLZrIMMo=
X-Received: by 2002:a5d:5f91:0:b0:48d:f4ea:49c9 with SMTP id
 ffacd0b85a97d-4abb84071c2mr65395582f8f.54.1796061632951; 
 Mon, 30 Nov 2026 10:00:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c4353d6sm63451256f8f.56.2026.11.30.10.00.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:00:32 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 18:00:30 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I1f775940c13cf989cf804bf637d4a63c3fe5aaaf
X-Gerrit-Change-Number: 2355
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2355?usp=email>
X-Gerrit-Commit: 3f5d230af07f04f5a85b5c0dc0a8eb33ec87d1ae
In-Reply-To: <gerrit.1795699206000.I1f775940c13cf989cf804bf637d4a63c3fe5aaaf@gerrit.openvpn.net>
References: <gerrit.1795699206000.I1f775940c13cf989cf804bf637d4a63c3fe5aaaf@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Njk5MjA2MDAwLkkxZjc3NTk0MGMxM2NmOTg5Y2Y4MDRiZjYzN2Q0YTYzYzNmZTVhYWFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7d9c1a56541b3a2db9911093046e6b1112891bf0-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY5g8-000000006WK-1613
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8914530672034430741=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8914530672034430741==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="xFVeF7K1mjQ="; charset=UTF-8

--xFVeF7K1mjQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#4) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
355?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: Cleaning up Windows =
error handling for sign conversion
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

Cleaning up Windows error handling for sign conversi=
on

This is a mess, generally=2E Most functions return errors
as DWORD, but=
 the Reg* ones use LSTATUS which is signed=2E

Trying to untangle this a bi=
t, but still requires copious
casting=2E

Change-Id: I1f775940c13cf989cf804=
bf637d4a63c3fe5aaaf
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ec=
om>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2355
Message-Id: <20261130152813=2E17724-=
1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/2=
0261130152813=2E17724-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering=
 <gert@greenie=2Emuc=2Ede>
---
M include/openvpn-msg=2Eh
M src/openvpn/erro=
r=2Ec
M src/openvpn/error=2Eh
M src/openvpn/route=2Ec
M src/openvpn/tun=2Ec=

M src/openvpn/win32=2Ec
M src/openvpnserv/common=2Ec
M src/openvpnserv/int=
eractive=2Ec
8 files changed, 72 insertions(+), 94 deletions(-)


  git pul=
l ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/55/2355/4

diff -=
-git a/include/openvpn-msg=2Eh b/include/openvpn-msg=2Eh
index dd20f7b=2E=
=2E9f0c9ce 100644
--- a/include/openvpn-msg=2Eh
+++ b/include/openvpn-msg=
=2Eh
@@ -157,7 +157,7 @@
 typedef struct
 {
     message_header_t header;
-=
    int error_number;
+    DWORD error_number;
 } ack_message_t;
 
 typedef=
 struct
diff --git a/src/openvpn/error=2Ec b/src/openvpn/error=2Ec
index a3=
f7990=2E=2E18d0b57 100644
--- a/src/openvpn/error=2Ec
+++ b/src/openvpn/err=
or=2Ec
@@ -219,18 +219,13 @@
     va_end(arglist);
 }
 
-#if defined(_WIN32=
) && (defined(__GNUC__) || defined(__clang__))
-#pragma GCC diagnostic push=

-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 static cons=
t char *
 openvpn_strerror(int err, bool crt_error, struct gc_arena *gc)
 {=

 #ifdef _WIN32
     if (!crt_error)
     {
-        return strerror_win32(=
err, gc);
+        return strerror_win32((DWORD)err, gc);
     }
 #endif
  =
   return strerror(err);
@@ -694,10 +689,6 @@
     }
 }
 
-#if defined(_WIN=
32) && (defined(__GNUC__) || defined(__clang__))
-#pragma GCC diagnostic po=
p
-#endif
-
 /*
  * In multiclient mode, put a client-specific prefix
  * b=
efore each message=2E
diff --git a/src/openvpn/error=2Eh b/src/openvpn/erro=
r=2Eh
index 0056d05=2E=2E91d4ffe 100644
--- a/src/openvpn/error=2Eh
+++ b/s=
rc/openvpn/error=2Eh
@@ -406,18 +406,13 @@
 }
 #endif
 
-#if defined(_WIN32=
) && (defined(__GNUC__) || defined(__clang__))
-#pragma GCC diagnostic push=

-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 static inli=
ne int
 openvpn_errno_maybe_crt(bool *crt_error)
 {
     int err =3D 0;
 #i=
fdef _WIN32
     *crt_error =3D false;
-    err =3D GetLastError();
+    er=
r =3D (int)GetLastError();
     if (err =3D=3D ERROR_SUCCESS)
     {
      =
   /* error is likely C runtime */
@@ -431,10 +426,6 @@
     return err;
 }=

 
-#if defined(_WIN32) && (defined(__GNUC__) || defined(__clang__))
-#prag=
ma GCC diagnostic pop
-#endif
-
 #include "errlevel=2Eh"
 
 #endif /* ifnde=
f ERROR_H */
diff --git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec
ind=
ex 82cb7f0=2E=2E0a1e65f 100644
--- a/src/openvpn/route=2Ec
+++ b/src/openvp=
n/route=2Ec
@@ -2805,7 +2805,7 @@
         ret =3D (ack=2Eerror_number =3D=
=3D ERROR_OBJECT_ALREADY_EXISTS) ? RTA_EEXIST : RTA_ERROR;
         if (ret=
 =3D=3D RTA_ERROR)
         {
-            msg(M_WARN, "ERROR: route %s fai=
led using service: %s [status=3D%d if_index=3D%lu]",
+            msg(M_WAR=
N, "ERROR: route %s failed using service: %s [status=3D%lu if_index=3D%lu]"=
,
                 (add ? "addition" : "deletion"), strerror_win32(ack=2Eer=
ror_number, &gc),
                 ack=2Eerror_number, rt->iface=2Eindex);
=
         }
diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec
index 65e=
df73=2E=2E074fe20 100644
--- a/src/openvpn/tun=2Ec
+++ b/src/openvpn/tun=2E=
c
@@ -157,7 +157,7 @@
 
     if (ack=2Eerror_number !=3D NO_ERROR)
     {
-=
        msg(M_WARN, "TUN: %s address failed using service: %s [status=3D%d =
if_index=3D%lu]",
+        msg(M_WARN, "TUN: %s address failed using servic=
e: %s [status=3D%lu if_index=3D%lu]",
             (add ? "adding" : "delet=
ing"), strerror_win32(ack=2Eerror_number, &gc), ack=2Eerror_number,
       =
      addr=2Eiface=2Eindex);
         goto out;
@@ -228,7 +228,7 @@
 
     =
if (ack=2Eerror_number !=3D NO_ERROR)
     {
-        msg(M_WARN, "TUN: %s =
DNS domains failed using service: %s [status=3D%d if_name=3D%s]",
+        =
msg(M_WARN, "TUN: %s DNS domains failed using service: %s [status=3D%lu if_=
name=3D%s]",
             (add ? "adding" : "deleting"), strerror_win32(ack=
=2Eerror_number, &gc), ack=2Eerror_number,
             dns=2Eiface=2Ename)=
;
         goto out;
@@ -297,7 +297,7 @@
 
     if (ack=2Eerror_number !=3D=
 NO_ERROR)
     {
-        msg(M_WARN, "TUN: %s %s dns failed using service=
: %s [status=3D%d if_name=3D%s]",
+        msg(M_WARN, "TUN: %s %s dns fail=
ed using service: %s [status=3D%lu if_name=3D%s]",
             (add ? "add=
ing" : "deleting"), ip_proto_name, strerror_win32(ack=2Eerror_number, &gc),=

             ack=2Eerror_number, dns=2Eiface=2Ename);
         goto out;
@=
@ -353,7 +353,7 @@
 
     if (ack=2Eerror_number !=3D NO_ERROR)
     {
-   =
     msg(M_WARN, "TUN: %s WINS failed using service: %s [status=3D%d if_nam=
e=3D%s]",
+        msg(M_WARN, "TUN: %s WINS failed using service: %s [stat=
us=3D%lu if_name=3D%s]",
             (add ? "adding" : "deleting"), strerr=
or_win32(ack=2Eerror_number, &gc),
             ack=2Eerror_number, wins=2E=
iface=2Ename);
         goto out;
@@ -391,7 +391,7 @@
 
     if (ack=2Eerro=
r_number !=3D NO_ERROR)
     {
-        msg(M_NONFATAL, "TUN: setting %s mt=
u using service failed: %s [status=3D%d if_index=3D%lu]",
+        msg(M_NO=
NFATAL, "TUN: setting %s mtu using service failed: %s [status=3D%lu if_inde=
x=3D%lu]",
             family_name, strerror_win32(ack=2Eerror_number, &gc=
), ack=2Eerror_number,
             mtu_msg=2Eiface=2Eindex);
     }
@@ -46=
9,7 +469,7 @@
 
     if (ack=2Eerror_number !=3D NO_ERROR)
     {
-        =
msg(M_NONFATAL, "TUN: creating %s adapter using service failed: %s [status=
=3D%d]",
+        msg(M_NONFATAL, "TUN: creating %s adapter using service f=
ailed: %s [status=3D%lu]",
             print_tun_backend_driver(driver_typ=
e), strerror_win32(ack=2Eerror_number, &gc),
             ack=2Eerror_numbe=
r);
     }
@@ -5305,7 +5305,7 @@
 
     if (ack=2Eerror_number !=3D NO_ERRO=
R)
     {
-        msg(M_NONFATAL, "TUN: enabling dhcp using service failed=
: %s [status=3D%d if_index=3D%lu]",
+        msg(M_NONFATAL, "TUN: enabling=
 dhcp using service failed: %s [status=3D%lu if_index=3D%lu]",
            =
 strerror_win32(ack=2Eerror_number, &gc), ack=2Eerror_number, dhcp=2Eiface=
=2Eindex);
     }
     else
@@ -5477,7 +5477,7 @@
 
     else if (ack=2Eerr=
or_number !=3D NO_ERROR)
     {
-        msg(M_WARN, "Register_dns failed u=
sing service: %s [status=3D0x%x]",
+        msg(M_WARN, "Register_dns faile=
d using service: %s [status=3D0x%lx]",
             strerror_win32(ack=2Eer=
ror_number, &gc), ack=2Eerror_number);
     }
 
diff --git a/src/openvpn/wi=
n32=2Ec b/src/openvpn/win32=2Ec
index 2415847=2E=2Ea4ed152 100644
--- a/src=
/openvpn/win32=2Ec
+++ b/src/openvpn/win32=2Ec
@@ -1239,7 +1239,7 @@
     i=
f (ack=2Eerror_number !=3D NO_ERROR)
     {
         msg(M_WARN,
-         =
   "WFP block: %s block filters using service failed: %s [status=3D0x%x if_=
index=3D%lu]",
+            "WFP block: %s block filters using service fail=
ed: %s [status=3D0x%lx if_index=3D%lu]",
             (add ? "adding" : "de=
leting"), strerror_win32(ack=2Eerror_number, &gc), ack=2Eerror_number,
    =
         data=2Eiface=2Eindex);
         goto out;
diff --git a/src/openvpn=
serv/common=2Ec b/src/openvpnserv/common=2Ec
index ca4fc15=2E=2E6c1250b 100=
644
--- a/src/openvpnserv/common=2Ec
+++ b/src/openvpnserv/common=2Ec
@@ -3=
3,7 +33,7 @@
 static DWORD
 GetRegString(HKEY key, LPCWSTR value, LPWSTR da=
ta, DWORD size, LPCWSTR default_value)
 {
-    LONG status =3D RegGetValue(=
key, NULL, value, RRF_RT_REG_SZ, NULL, (LPBYTE)data, &size);
+    LSTATUS s=
tatus =3D RegGetValue(key, NULL, value, RRF_RT_REG_SZ, NULL, (LPBYTE)data, =
&size);
 
     if (status =3D=3D ERROR_FILE_NOT_FOUND && default_value)
   =
  {
@@ -46,7 +46,7 @@
 
     if (status !=3D ERROR_SUCCESS)
     {
-       =
 SetLastError(status);
+        SetLastError((DWORD)status);
         retur=
n MsgToEventLog(
             M_SYSERR,
             L"Error querying regis=
try value: HKLM\\SOFTWARE\\" _L(PACKAGE_NAME) L"%ls\\%ls",
@@ -86,19 +86,18=
 @@
 
     swprintf(reg_path, _countof(reg_path), L"SOFTWARE\\" _L(PACKAGE_=
NAME) L"%ls", service_instance);
 
-    LONG status =3D RegOpenKeyEx(HKEY_L=
OCAL_MACHINE, reg_path, 0, KEY_READ, &key);
+    LSTATUS status =3D RegOpen=
KeyEx(HKEY_LOCAL_MACHINE, reg_path, 0, KEY_READ, &key);
     if (status !=
=3D ERROR_SUCCESS)
     {
-        SetLastError(status);
+        SetLastEr=
ror((DWORD)status);
         return MsgToEventLog(M_SYSERR, L"Could not ope=
n Registry key HKLM\\%ls not found",
                              reg_path=
);
     }
 
     /* The default value of REG_KEY is the install path */
-  =
  status =3D GetRegString(key, NULL, install_path, sizeof(install_path), NU=
LL);
-    if (status !=3D ERROR_SUCCESS)
+    error =3D GetRegString(key, N=
ULL, install_path, sizeof(install_path), NULL);
+    if (error !=3D ERROR_S=
UCCESS)
     {
-        error =3D status;
         goto out;
     }
 
diff =
--git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/interactive=2Ec
i=
ndex 240aeaf=2E=2E4ef4e8b 100644
--- a/src/openvpnserv/interactive=2Ec
+++ =
b/src/openvpnserv/interactive=2Ec
@@ -545,7 +545,7 @@
     return sa_inet;
=
 }
 
-static DWORD
+static NETIO_STATUS
 InterfaceLuid(const char *iface_na=
me, PNET_LUID luid)
 {
     NETIO_STATUS convert_status;
@@ -569,16 +569,10=
 @@
     return memcmp(item, address, sizeof(MIB_UNICASTIPADDRESS_ROW)) =3D=
=3D 0 ? TRUE : FALSE;
 }
 
-static DWORD
-DeleteAddress(PMIB_UNICASTIPADDRE=
SS_ROW addr_row)
-{
-    return DeleteUnicastIpAddressEntry(addr_row);
-}
-=

-static DWORD
+static NETIO_STATUS
 HandleAddressMessage(address_message_t=
 *msg, undo_lists_t *lists)
 {
-    DWORD err;
+    NETIO_STATUS err;
     =
PMIB_UNICASTIPADDRESS_ROW addr_row;
     BOOL add =3D msg->header=2Etype =
=3D=3D msg_add_address;
 
@@ -621,12 +615,12 @@
         err =3D AddListIte=
m(&(*lists)[address], addr_row);
         if (err)
         {
-            =
DeleteAddress(addr_row);
+            DeleteUnicastIpAddressEntry(addr_row)=
;
         }
     }
     else
     {
-        err =3D DeleteAddress(addr_ro=
w);
+        err =3D DeleteUnicastIpAddressEntry(addr_row);
         if (er=
r)
         {
             goto out;
@@ -1225,10 +1219,10 @@
  *
  * @retur=
n NO_ERROR on success, or the Windows error code for the failure
  */
-stat=
ic DWORD
+static NETIO_STATUS
 InterfaceIdString(PCSTR itf_name, PWSTR str,=
 size_t len)
 {
-    DWORD err;
+    NETIO_STATUS err;
     GUID guid;
    =
 NET_LUID luid;
     PWSTR iid_str =3D NULL;
@@ -1784,10 +1778,10 @@
  * Th=
e gpol value is only valid if the function returns no error=2E In the error=

  * case nothing is changed=2E
  */
-static DWORD
+static LSTATUS
 SetDnsS=
earchDomains(PCSTR itf_name, PCSTR domains, PBOOL gpol, undo_lists_t *lists=
)
 {
-    DWORD err =3D ERROR_OUTOFMEMORY;
+    LSTATUS err =3D ERROR_OUTOF=
MEMORY;
 
     HKEY list_key;
     BOOL have_list =3D GetDnsSearchListKey(i=
tf_name, gpol, &list_key);
@@ -1882,12 +1876,12 @@
  * @param family    int=
ernet address family to set the servers for
  * @param value     the value =
to set the name servers to
  *
- * @return DWORD NO_ERROR on success, a Win=
dows error code otherwise
+ * @return NO_ERROR on success, a Windows error =
code otherwise
  */
-static DWORD
+static LSTATUS
 SetNameServersValue(PCWS=
TR itf_id, ADDRESS_FAMILY family, PCSTR value)
 {
-    DWORD err;
+    LSTA=
TUS err;
 
     HKEY itfs;
     if (!GetInterfacesKey(family, &itfs))
@@ -1=
929,9 +1923,9 @@
  * @param itf_id    the interface id to clear the servers=
 for
  * @param family    internet address family to clear the servers for
=
  *
- * @return DWORD NO_ERROR on success, a Windows error code otherwise
+=
 * @return NO_ERROR on success, a Windows error code otherwise
  */
-static=
 DWORD
+static LSTATUS
 ResetNameServers(PCWSTR itf_id, ADDRESS_FAMILY fami=
ly)
 {
     return SetNameServersValue(itf_id, family, "");
@@ -1940,7 +193=
4,6 @@
 static DWORD
 HandleDNSConfigMessage(const dns_cfg_message_t *msg, =
undo_lists_t *lists)
 {
-    DWORD err =3D 0;
     undo_type_t undo_type =
=3D (msg->family =3D=3D AF_INET6) ? undo_dns6 : undo_dns4;
     unsigned in=
t addr_len =3D msg->addr_len;
 
@@ -1965,10 +1958,10 @@
     }
 
     WCHAR=
 iid[64];
-    err =3D InterfaceIdString(msg->iface=2Ename, iid, _countof(i=
id));
-    if (err)
+    DWORD iid_err =3D InterfaceIdString(msg->iface=2En=
ame, iid, _countof(iid));
+    if (iid_err)
     {
-        return err;
+  =
      return iid_err;
     }
 
     /* We delete all current addresses befo=
re adding any
@@ -1976,10 +1969,10 @@
      */
     if (addr_len > 0 || msg=
->header=2Etype =3D=3D msg_del_dns_cfg)
     {
-        err =3D ResetNameSe=
rvers(iid, msg->family);
+        LSTATUS err =3D ResetNameServers(iid, msg=
->family);
         if (err)
         {
-            return err;
+         =
   return (DWORD)err;
         }
         free(RemoveListItem(&(*lists)[und=
o_type], CmpAny, iid));
     }
@@ -1987,13 +1980,14 @@
     if (msg->header=
=2Etype =3D=3D msg_del_dns_cfg)
     {
         BOOL gpol =3D FALSE;
+     =
   LSTATUS err =3D 0;
         if (msg->domains[0])
         {
            =
 /* setting an empty domain list removes any previous value */
            =
 err =3D SetDnsSearchDomains(msg->iface=2Ename, NULL, &gpol, lists);
      =
   }
         ApplyDnsSettings(gpol);
-        return err; /* job done */
+=
        return (DWORD)err; /* job done */
     }
 
     if (addr_len > 0)
@=
@ -2020,10 +2014,10 @@
             offset =3D strlen(addrs);
         }
 
=
-        err =3D SetNameServersValue(iid, msg->family, addrs);
+        LST=
ATUS err =3D SetNameServersValue(iid, msg->family, addrs);
         if (err=
)
         {
-            return err;
+            return (DWORD)err;
     =
    }
 
         wchar_t *tmp_iid =3D _wcsdup(iid);
@@ -2036,13 +2030,14 @@=

     }
 
     BOOL gpol =3D FALSE;
+    LSTATUS domain_err =3D 0;
     if =
(msg->domains[0])
     {
-        err =3D SetDnsSearchDomains(msg->iface=2E=
name, msg->domains, &gpol, lists);
+        domain_err =3D SetDnsSearchDoma=
ins(msg->iface=2Ename, msg->domains, &gpol, lists);
     }
     ApplyDnsSet=
tings(gpol);
 
-    return err;
+    return (DWORD)domain_err;
 }
 
 /**
@@=
 -2076,7 +2071,7 @@
  * @param itf_id        the VPN interface ID to set th=
e name servers for
  * @param addresses     the list of NRPT addresses
  *
=
- * @return LSTATUS NO_ERROR in case of success, a Windows error code other=
wise
+ * @return NO_ERROR in case of success, a Windows error code otherwis=
e
  */
 static LSTATUS
 SetNameServerAddresses(PWSTR itf_id, const nrpt_add=
ress_t *addresses)
@@ -2147,7 +2142,7 @@
  * @param  size       pointer to =
the size of the buffer, contains the
  *                    size of the add=
resses on return
  *
- * @return LSTATUS NO_ERROR on success, a Windows err=
or code otherwise
+ * @return NO_ERROR on success, a Windows error code oth=
erwise
  */
 static LSTATUS
 GetItfDnsServersV4(HKEY itf_key, PSTR addrs, P=
DWORD size)
@@ -2193,7 +2188,7 @@
  * @param  size       pointer to the siz=
e of the buffer, contains the
  *                    size of the addresses =
on return
  *
- * @return LSTATUS NO_ERROR on success, a Windows error code=
 otherwise
+ * @return NO_ERROR on success, a Windows error code otherwise
=
  */
 static LSTATUS
 GetItfDnsServersV6(HKEY itf_key, PSTR addrs, PDWORD s=
ize)
@@ -2309,7 +2304,7 @@
  *                                the terminati=
ng zeros or 0=2E
  * @param[in]     capacity        capacity of the \p doma=
ins buffer in bytes
  *
- * @return LSTATUS NO_ERROR if all domain suffix(e=
s) were converted successfully,
+ * @return NO_ERROR if all domain suffix(e=
s) were converted successfully,
  *         ERROR_FILE_NOT_FOUND if no doma=
in was left after the conversion,
  *         ERROR_MORE_DATA if not all co=
nverted domains did fit into the buffer=2E
  *         ERROR_OUTOFMEMORY if=
 the temporary buffer could not be allocated=2E
@@ -2407,7 +2402,7 @@
  *  =
                       set to the size of the string returned, including
  =
*                         the terminating zeros or 0=2E
  *
- * @return LST=
ATUS NO_ERROR if the domain suffix(es) were read successfully,
+ * @return =
NO_ERROR if the domain suffix(es) were read successfully,
  *         ERROR=
_FILE_NOT_FOUND if no domain was found for the interface,
  *         ERROR=
_MORE_DATA if the list did not fit into the buffer,
  *         any other e=
rror indicates an error while reading from the registry=2E
@@ -2632,12 +262=
7,12 @@
  *
  * @return NO_ERROR on success, or Windows error code
  */
-st=
atic DWORD
+static LSTATUS
 SetNrptRule(HKEY nrpt_key, PCWSTR subkey, PCSTR=
 address, PCWSTR domains, DWORD dom_size,
             BOOL dnssec)
 {
    =
 /* Create rule subkey */
-    DWORD err =3D NO_ERROR;
+    LSTATUS err =3D=
 NO_ERROR;
     HKEY rule_key;
     err =3D RegCreateKeyExW(nrpt_key, subke=
y, 0, NULL, 0, KEY_ALL_ACCESS, NULL, &rule_key, NULL);
     if (err)
@@ -27=
40,13 +2735,12 @@
             break;
         }
 
-        DWORD err;
    =
     WCHAR subkey[48];
         swprintf(subkey, _countof(subkey), L"OpenVP=
NDNSRoutingX-%02x-%lu", ++n, ovpn_pid);
-        err =3D SetNrptRule(nrpt_k=
ey, subkey, d->addresses, d->domains, d->domains_size, FALSE);
+        LST=
ATUS err =3D SetNrptRule(nrpt_key, subkey, d->addresses, d->domains, d->dom=
ains_size, FALSE);
         if (err)
         {
-            MsgToEventLog(=
M_ERR, L"%S: failed to set rule %s (%lu)", __func__, subkey, err);
+       =
     MsgToEventLog(M_ERR, L"%S: failed to set rule %s (%ld)", __func__, sub=
key, err);
         }
     }
 }
@@ -2763,11 +2757,11 @@
  *
  * @return NO_=
ERROR on success, or a Windows error code
  */
-static DWORD
+static LSTATU=
S
 SetNrptRules(HKEY nrpt_key, const nrpt_address_t *addresses, const char =
*domains,
              const char *search_domains, BOOL dnssec, DWORD ovpn=
_pid)
 {
-    DWORD err =3D NO_ERROR;
+    LSTATUS err =3D NO_ERROR;
     P=
WSTR wide_domains =3D L"=2E\0"; /* DNS route everything by default */
     =
DWORD dom_size =3D 6;
 
@@ -2826,7 +2820,7 @@
         err =3D SetNrptRule(=
nrpt_key, subkey, addr_list, wide_domains, dom_size, dnssec);
         if (=
err)
         {
-            MsgToEventLog(M_ERR, L"%S: failed to set rule =
%s (%lu)", __func__, subkey, err);
+            MsgToEventLog(M_ERR, L"%S: =
failed to set rule %s (%ld)", __func__, subkey, err);
         }
     }
 
@=
@ -3044,14 +3038,15 @@
     }
 
     HKEY key;
-    LSTATUS err =3D OpenNrp=
tBaseKey(&key, &gpol_nrpt);
-    if (err)
+    LSTATUS reg_err =3D OpenNrpt=
BaseKey(&key, &gpol_nrpt);
+    if (reg_err)
     {
-        return err;
+ =
       return (DWORD)reg_err;
     }
 
     /* Add undo information first i=
n case there's no heap left */
     PDWORD pid =3D malloc(sizeof(ovpn_pid))=
;
+    DWORD err =3D 0;
     if (!pid)
     {
         err =3D ERROR_OUTOFM=
EMORY;
@@ -3067,10 +3062,11 @@
 
     /* Set NRPT rules */
     BOOL dnssec=
 =3D (msg->flags & nrpt_dnssec) !=3D 0;
-    err =3D SetNrptRules(key, msg-=
>addresses, msg->resolve_domains, msg->search_domains, dnssec,
-           =
            ovpn_pid);
-    if (err)
+    reg_err =3D SetNrptRules(key, msg=
->addresses, msg->resolve_domains, msg->search_domains, dnssec,
+          =
                 ovpn_pid);
+    if (reg_err)
     {
+        err =3D (DWOR=
D)reg_err;
         goto out;
     }
 
@@ -3082,9 +3078,10 @@
      */
    =
 if (msg->search_domains[0] || !msg->resolve_domains[0])
     {
-        er=
r =3D SetNameServerAddresses(iid, msg->addresses);
-        if (err)
+     =
   reg_err =3D SetNameServerAddresses(iid, msg->addresses);
+        if (re=
g_err)
         {
+            err =3D (DWORD)reg_err;
             goto ou=
t;
         }
     }
@@ -3092,7 +3089,7 @@
     /* Set search domains, if a=
ny */
     if (msg->search_domains[0])
     {
-        err =3D SetDnsSearch=
Domains(msg->iface=2Ename, msg->search_domains, &gpol_list, lists);
+      =
  err =3D (DWORD)SetDnsSearchDomains(msg->iface=2Ename, msg->search_domains=
, &gpol_list, lists);
     }
 
     ApplyDnsSettings(gpol_nrpt || gpol_list=
);
@@ -3400,7 +3397,7 @@
             switch (type)
             {
        =
         case address:
-                    DeleteAddress(item->data);
+   =
                 DeleteUnicastIpAddressEntry(item->data);
                 =
    break;
 
                 case route:
@@ -3810,7 +3807,7 @@
     RPC_ST=
ATUS rpc_stat =3D UuidCreate(&pipe_uuid);
     if (rpc_stat !=3D RPC_S_OK)
=
     {
-        ReturnError(pipe, rpc_stat, L"UuidCreate", 1, &exit_event);=

+        ReturnError(pipe, (DWORD)rpc_stat, L"UuidCreate", 1, &exit_event)=
;
         goto out;
     }
 
@@ -3818,7 +3815,7 @@
     rpc_stat =3D UuidT=
oStringW(&pipe_uuid, &pipe_uuid_str);
     if (rpc_stat !=3D RPC_S_OK)
    =
 {
-        ReturnError(pipe, rpc_stat, L"UuidToString", 1, &exit_event);
+=
        ReturnError(pipe, (DWORD)rpc_stat, L"UuidToString", 1, &exit_event)=
;
         goto out;
     }
     swprintf(ovpn_pipe_name, _countof(ovpn_pip=
e_name),

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/235=
5?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatc=
hset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I1f775=
940c13cf989cf804bf637d4a63c3fe5aaaf
Gerrit-Change-Number: 2355
Gerrit-Patch=
Set: 4
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Rev=
iewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lic=
htenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@gree=
nie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eor=
g>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--xFVeF7K1mjQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #4</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2355?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">Cleaning up Windows error handling for sign conversion<br><br>This is a=
 mess, generally=2E Most functions return errors<br>as DWORD, but the Reg* =
ones use LSTATUS which is signed=2E<br><br>Trying to untangle this a bit, b=
ut still requires copious<br>casting=2E<br><br>Change-Id: I1f775940c13cf989=
cf804bf637d4a63c3fe5aaaf<br>Signed-off-by: Frank Lichtenheld &lt;frank@lich=
tenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt=
;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2355<br>Message=
-Id: &lt;20261130152813=2E17724-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https=
://lore=2Ekernel=2Eorg/openvpn-devel/20261130152813=2E17724-1-gert@greenie=
=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<=
br>---<br>M include/openvpn-msg=2Eh<br>M src/openvpn/error=2Ec<br>M src/ope=
nvpn/error=2Eh<br>M src/openvpn/route=2Ec<br>M src/openvpn/tun=2Ec<br>M src=
/openvpn/win32=2Ec<br>M src/openvpnserv/common=2Ec<br>M src/openvpnserv/int=
eractive=2Ec<br>8 files changed, 72 insertions(+), 94 deletions(-)<br><br><=
/pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white=
-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs=
/changes/55/2355/4</pre><pre style=3D"font-family: monospace,monospace; whi=
te-space: pre-wrap;"><span>diff --git a/include/openvpn-msg=2Eh b/include/o=
penvpn-msg=2Eh</span><br><span>index dd20f7b=2E=2E9f0c9ce 100644</span><br>=
<span>--- a/include/openvpn-msg=2Eh</span><br><span>+++ b/include/openvpn-m=
sg=2Eh</span><br><span>@@ -157,7 +157,7 @@</span><br><span> typedef struct<=
/span><br><span> {</span><br><span>     message_header_t header;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    int error_number;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    DWORD error_number;</span>=
<br><span> } ack_message_t;</span><br><span> </span><br><span> typedef stru=
ct</span><br><span>diff --git a/src/openvpn/error=2Ec b/src/openvpn/error=
=2Ec</span><br><span>index a3f7990=2E=2E18d0b57 100644</span><br><span>--- =
a/src/openvpn/error=2Ec</span><br><span>+++ b/src/openvpn/error=2Ec</span><=
br><span>@@ -219,18 +219,13 @@</span><br><span>     va_end(arglist);</span>=
<br><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#if defined(_WIN32) &amp;&amp; (defined(__GNUC__) || defined(__cla=
ng__))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC dia=
gnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma G=
CC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span> static const char *</span><br><span> ope=
nvpn_strerror(int err, bool crt_error, struct gc_arena *gc)</span><br><span=
> {</span><br><span> #ifdef _WIN32</span><br><span>     if (!crt_error)</sp=
an><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      return strerror_win32(err, gc);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        return strerror_win32((DWORD)err, gc);</span><br>=
<span>     }</span><br><span> #endif</span><br><span>     return strerror(e=
rr);</span><br><span>@@ -694,10 +689,6 @@</span><br><span>     }</span><br>=
<span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#if defined(_WIN32) &amp;&amp; (defined(__GNUC__) || defined(__clang__=
))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnos=
tic pop</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /*</span><b=
r><span>  * In multiclient mode, put a client-specific prefix</span><br><sp=
an>  * before each message=2E</span><br><span>diff --git a/src/openvpn/erro=
r=2Eh b/src/openvpn/error=2Eh</span><br><span>index 0056d05=2E=2E91d4ffe 10=
0644</span><br><span>--- a/src/openvpn/error=2Eh</span><br><span>+++ b/src/=
openvpn/error=2Eh</span><br><span>@@ -406,18 +406,13 @@</span><br><span> }<=
/span><br><span> #endif</span><br><span> </span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-#if defined(_WIN32) &amp;&amp; (defined(__GNUC__) || de=
fined(__clang__))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pra=
gma GCC diagnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-</span><br><span> static inline int</span><br><sp=
an> openvpn_errno_maybe_crt(bool *crt_error)</span><br><span> {</span><br><=
span>     int err =3D 0;</span><br><span> #ifdef _WIN32</span><br><span>   =
  *crt_error =3D false;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    err =3D GetLastError();</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    err =3D (int)GetLastError();</span><br><span>     if (err =3D=
=3D ERROR_SUCCESS)</span><br><span>     {</span><br><span>         /* error=
 is likely C runtime */</span><br><span>@@ -431,10 +426,6 @@</span><br><spa=
n>     return err;</span><br><span> }</span><br><span> </span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-#if defined(_WIN32) &amp;&amp; (defined(_=
_GNUC__) || defined(__clang__))</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
</span><br><span> #include &quot;errlevel=2Eh&quot;</span><br><span> </span=
><br><span> #endif /* ifndef ERROR_H */</span><br><span>diff --git a/src/op=
envpn/route=2Ec b/src/openvpn/route=2Ec</span><br><span>index 82cb7f0=2E=2E=
0a1e65f 100644</span><br><span>--- a/src/openvpn/route=2Ec</span><br><span>=
+++ b/src/openvpn/route=2Ec</span><br><span>@@ -2805,7 +2805,7 @@</span><br=
><span>         ret =3D (ack=2Eerror_number =3D=3D ERROR_OBJECT_ALREADY_EXI=
STS) ? RTA_EEXIST : RTA_ERROR;</span><br><span>         if (ret =3D=3D RTA_=
ERROR)</span><br><span>         {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-            msg(M_WARN, &quot;ERROR: route %s failed using serv=
ice: %s [status=3D%d if_index=3D%lu]&quot;,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            msg(M_WARN, &quot;ERROR: route %s faile=
d using service: %s [status=3D%lu if_index=3D%lu]&quot;,</span><br><span>  =
               (add ? &quot;addition&quot; : &quot;deletion&quot;), strerro=
r_win32(ack=2Eerror_number, &amp;gc),</span><br><span>                 ack=
=2Eerror_number, rt-&gt;iface=2Eindex);</span><br><span>         }</span><b=
r><span>diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec</span><br><s=
pan>index 65edf73=2E=2E074fe20 100644</span><br><span>--- a/src/openvpn/tun=
=2Ec</span><br><span>+++ b/src/openvpn/tun=2Ec</span><br><span>@@ -157,7 +1=
57,7 @@</span><br><span> </span><br><span>     if (ack=2Eerror_number !=3D =
NO_ERROR)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        msg(M_WARN, &quot;TUN: %s address failed using service: =
%s [status=3D%d if_index=3D%lu]&quot;,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        msg(M_WARN, &quot;TUN: %s address failed using s=
ervice: %s [status=3D%lu if_index=3D%lu]&quot;,</span><br><span>           =
  (add ? &quot;adding&quot; : &quot;deleting&quot;), strerror_win32(ack=2Ee=
rror_number, &amp;gc), ack=2Eerror_number,</span><br><span>             add=
r=2Eiface=2Eindex);</span><br><span>         goto out;</span><br><span>@@ -=
228,7 +228,7 @@</span><br><span> </span><br><span>     if (ack=2Eerror_numb=
er !=3D NO_ERROR)</span><br><span>     {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        msg(M_WARN, &quot;TUN: %s DNS domains failed usi=
ng service: %s [status=3D%d if_name=3D%s]&quot;,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        msg(M_WARN, &quot;TUN: %s DNS domains =
failed using service: %s [status=3D%lu if_name=3D%s]&quot;,</span><br><span=
>             (add ? &quot;adding&quot; : &quot;deleting&quot;), strerror_w=
in32(ack=2Eerror_number, &amp;gc), ack=2Eerror_number,</span><br><span>    =
         dns=2Eiface=2Ename);</span><br><span>         goto out;</span><br>=
<span>@@ -297,7 +297,7 @@</span><br><span> </span><br><span>     if (ack=2E=
error_number !=3D NO_ERROR)</span><br><span>     {</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;TUN: %s %s dns faile=
d using service: %s [status=3D%d if_name=3D%s]&quot;,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN, &quot;TUN: %s %s dns =
failed using service: %s [status=3D%lu if_name=3D%s]&quot;,</span><br><span=
>             (add ? &quot;adding&quot; : &quot;deleting&quot;), ip_proto_n=
ame, strerror_win32(ack=2Eerror_number, &amp;gc),</span><br><span>         =
    ack=2Eerror_number, dns=2Eiface=2Ename);</span><br><span>         goto =
out;</span><br><span>@@ -353,7 +353,7 @@</span><br><span> </span><br><span>=
     if (ack=2Eerror_number !=3D NO_ERROR)</span><br><span>     {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;TUN: =
%s WINS failed using service: %s [status=3D%d if_name=3D%s]&quot;,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN, &quot;TU=
N: %s WINS failed using service: %s [status=3D%lu if_name=3D%s]&quot;,</spa=
n><br><span>             (add ? &quot;adding&quot; : &quot;deleting&quot;),=
 strerror_win32(ack=2Eerror_number, &amp;gc),</span><br><span>             =
ack=2Eerror_number, wins=2Eiface=2Ename);</span><br><span>         goto out=
;</span><br><span>@@ -391,7 +391,7 @@</span><br><span> </span><br><span>   =
  if (ack=2Eerror_number !=3D NO_ERROR)</span><br><span>     {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        msg(M_NONFATAL, &quot;TUN:=
 setting %s mtu using service failed: %s [status=3D%d if_index=3D%lu]&quot;=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_NONF=
ATAL, &quot;TUN: setting %s mtu using service failed: %s [status=3D%lu if_i=
ndex=3D%lu]&quot;,</span><br><span>             family_name, strerror_win32=
(ack=2Eerror_number, &amp;gc), ack=2Eerror_number,</span><br><span>        =
     mtu_msg=2Eiface=2Eindex);</span><br><span>     }</span><br><span>@@ -4=
69,7 +469,7 @@</span><br><span> </span><br><span>     if (ack=2Eerror_numbe=
r !=3D NO_ERROR)</span><br><span>     {</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        msg(M_NONFATAL, &quot;TUN: creating %s adapter us=
ing service failed: %s [status=3D%d]&quot;,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        msg(M_NONFATAL, &quot;TUN: creating %s adap=
ter using service failed: %s [status=3D%lu]&quot;,</span><br><span>        =
     print_tun_backend_driver(driver_type), strerror_win32(ack=2Eerror_numb=
er, &amp;gc),</span><br><span>             ack=2Eerror_number);</span><br><=
span>     }</span><br><span>@@ -5305,7 +5305,7 @@</span><br><span> </span><=
br><span>     if (ack=2Eerror_number !=3D NO_ERROR)</span><br><span>     {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_NONFATAL=
, &quot;TUN: enabling dhcp using service failed: %s [status=3D%d if_index=
=3D%lu]&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   msg(M_NONFATAL, &quot;TUN: enabling dhcp using service failed: %s [statu=
s=3D%lu if_index=3D%lu]&quot;,</span><br><span>             strerror_win32(=
ack=2Eerror_number, &amp;gc), ack=2Eerror_number, dhcp=2Eiface=2Eindex);</s=
pan><br><span>     }</span><br><span>     else</span><br><span>@@ -5477,7 +=
5477,7 @@</span><br><span> </span><br><span>     else if (ack=2Eerror_numbe=
r !=3D NO_ERROR)</span><br><span>     {</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        msg(M_WARN, &quot;Register_dns failed using servi=
ce: %s [status=3D0x%x]&quot;,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        msg(M_WARN, &quot;Register_dns failed using service: %s [=
status=3D0x%lx]&quot;,</span><br><span>             strerror_win32(ack=2Eer=
ror_number, &amp;gc), ack=2Eerror_number);</span><br><span>     }</span><br=
><span> </span><br><span>diff --git a/src/openvpn/win32=2Ec b/src/openvpn/w=
in32=2Ec</span><br><span>index 2415847=2E=2Ea4ed152 100644</span><br><span>=
--- a/src/openvpn/win32=2Ec</span><br><span>+++ b/src/openvpn/win32=2Ec</sp=
an><br><span>@@ -1239,7 +1239,7 @@</span><br><span>     if (ack=2Eerror_num=
ber !=3D NO_ERROR)</span><br><span>     {</span><br><span>         msg(M_WA=
RN,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            &quot;=
WFP block: %s block filters using service failed: %s [status=3D0x%x if_inde=
x=3D%lu]&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        &quot;WFP block: %s block filters using service failed: %s [status=
=3D0x%lx if_index=3D%lu]&quot;,</span><br><span>             (add ? &quot;a=
dding&quot; : &quot;deleting&quot;), strerror_win32(ack=2Eerror_number, &am=
p;gc), ack=2Eerror_number,</span><br><span>             data=2Eiface=2Einde=
x);</span><br><span>         goto out;</span><br><span>diff --git a/src/ope=
nvpnserv/common=2Ec b/src/openvpnserv/common=2Ec</span><br><span>index ca4f=
c15=2E=2E6c1250b 100644</span><br><span>--- a/src/openvpnserv/common=2Ec</s=
pan><br><span>+++ b/src/openvpnserv/common=2Ec</span><br><span>@@ -33,7 +33=
,7 @@</span><br><span> static DWORD</span><br><span> GetRegString(HKEY key,=
 LPCWSTR value, LPWSTR data, DWORD size, LPCWSTR default_value)</span><br><=
span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    LONG statu=
s =3D RegGetValue(key, NULL, value, RRF_RT_REG_SZ, NULL, (LPBYTE)data, &amp=
;size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    LSTATUS =
status =3D RegGetValue(key, NULL, value, RRF_RT_REG_SZ, NULL, (LPBYTE)data,=
 &amp;size);</span><br><span> </span><br><span>     if (status =3D=3D ERROR=
_FILE_NOT_FOUND &amp;&amp; default_value)</span><br><span>     {</span><br>=
<span>@@ -46,7 +46,7 @@</span><br><span> </span><br><span>     if (status !=
=3D ERROR_SUCCESS)</span><br><span>     {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        SetLastError(status);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        SetLastError((DWORD)status);</span><b=
r><span>         return MsgToEventLog(</span><br><span>             M_SYSER=
R,</span><br><span>             L&quot;Error querying registry value: HKLM\=
\SOFTWARE\\&quot; _L(PACKAGE_NAME) L&quot;%ls\\%ls&quot;,</span><br><span>@=
@ -86,19 +86,18 @@</span><br><span> </span><br><span>     swprintf(reg_path=
, _countof(reg_path), L&quot;SOFTWARE\\&quot; _L(PACKAGE_NAME) L&quot;%ls&q=
uot;, service_instance);</span><br><span> </span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    LONG status =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, r=
eg_path, 0, KEY_READ, &amp;key);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    LSTATUS status =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, reg_pa=
th, 0, KEY_READ, &amp;key);</span><br><span>     if (status !=3D ERROR_SUCC=
ESS)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        SetLastError(status);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        SetLastError((DWORD)status);</span><br><span>      =
   return MsgToEventLog(M_SYSERR, L&quot;Could not open Registry key HKLM\\=
%ls not found&quot;,</span><br><span>                              reg_path=
);</span><br><span>     }</span><br><span> </span><br><span>     /* The def=
ault value of REG_KEY is the install path */</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    status =3D GetRegString(key, NULL, install_path,=
 sizeof(install_path), NULL);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    if (status !=3D ERROR_SUCCESS)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    error =3D GetRegString(key, NULL, install_path, =
sizeof(install_path), NULL);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    if (error !=3D ERROR_SUCCESS)</span><br><span>     {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        error =3D status;</span=
><br><span>         goto out;</span><br><span>     }</span><br><span> </spa=
n><br><span>diff --git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/=
interactive=2Ec</span><br><span>index 240aeaf=2E=2E4ef4e8b 100644</span><br=
><span>--- a/src/openvpnserv/interactive=2Ec</span><br><span>+++ b/src/open=
vpnserv/interactive=2Ec</span><br><span>@@ -545,7 +545,7 @@</span><br><span=
>     return sa_inet;</span><br><span> }</span><br><span> </span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-static DWORD</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+static NETIO_STATUS</span><br><span> Interfac=
eLuid(const char *iface_name, PNET_LUID luid)</span><br><span> {</span><br>=
<span>     NETIO_STATUS convert_status;</span><br><span>@@ -569,16 +569,10 =
@@</span><br><span>     return memcmp(item, address, sizeof(MIB_UNICASTIPAD=
DRESS_ROW)) =3D=3D 0 ? TRUE : FALSE;</span><br><span> }</span><br><span> </=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-static DWORD</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-DeleteAddress(PMIB_UNICASTIPADDR=
ESS_ROW addr_row)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    return DeleteUnicast=
IpAddressEntry(addr_row);</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-static DWORD</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+static NETIO_STATUS</span><br><span> HandleA=
ddressMessage(address_message_t *msg, undo_lists_t *lists)</span><br><span>=
 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    DWORD err;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    NETIO_STATUS err;</s=
pan><br><span>     PMIB_UNICASTIPADDRESS_ROW addr_row;</span><br><span>    =
 BOOL add =3D msg-&gt;header=2Etype =3D=3D msg_add_address;</span><br><span=
> </span><br><span>@@ -621,12 +615,12 @@</span><br><span>         err =3D A=
ddListItem(&amp;(*lists)[address], addr_row);</span><br><span>         if (=
err)</span><br><span>         {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            DeleteAddress(addr_row);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            DeleteUnicastIpAddressEntry(addr_row=
);</span><br><span>         }</span><br><span>     }</span><br><span>     e=
lse</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        err =3D DeleteAddress(addr_row);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        err =3D DeleteUnicastIpAddressEntry(addr_=
row);</span><br><span>         if (err)</span><br><span>         {</span><b=
r><span>             goto out;</span><br><span>@@ -1225,10 +1219,10 @@</spa=
n><br><span>  *</span><br><span>  * @return NO_ERROR on success, or the Win=
dows error code for the failure</span><br><span>  */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-static DWORD</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+static NETIO_STATUS</span><br><span> InterfaceIdSt=
ring(PCSTR itf_name, PWSTR str, size_t len)</span><br><span> {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    DWORD err;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    NETIO_STATUS err;</span><br><span> =
    GUID guid;</span><br><span>     NET_LUID luid;</span><br><span>     PWS=
TR iid_str =3D NULL;</span><br><span>@@ -1784,10 +1778,10 @@</span><br><spa=
n>  * The gpol value is only valid if the function returns no error=2E In t=
he error</span><br><span>  * case nothing is changed=2E</span><br><span>  *=
/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static DWORD</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static LSTATUS</span><br><s=
pan> SetDnsSearchDomains(PCSTR itf_name, PCSTR domains, PBOOL gpol, undo_li=
sts_t *lists)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    DWORD err =3D ERROR_OUTOFMEMORY;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    LSTATUS err =3D ERROR_OUTOFMEMORY;</span><b=
r><span> </span><br><span>     HKEY list_key;</span><br><span>     BOOL hav=
e_list =3D GetDnsSearchListKey(itf_name, gpol, &amp;list_key);</span><br><s=
pan>@@ -1882,12 +1876,12 @@</span><br><span>  * @param family    internet a=
ddress family to set the servers for</span><br><span>  * @param value     t=
he value to set the name servers to</span><br><span>  *</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">- * @return DWORD NO_ERROR on success, a W=
indows error code otherwise</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * @return NO_ERROR on success, a Windows error code otherwise</spa=
n><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-stati=
c DWORD</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static LSTAT=
US</span><br><span> SetNameServersValue(PCWSTR itf_id, ADDRESS_FAMILY famil=
y, PCSTR value)</span><br><span> {</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    DWORD err;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    LSTATUS err;</span><br><span> </span><br><span>     HKEY itfs;<=
/span><br><span>     if (!GetInterfacesKey(family, &amp;itfs))</span><br><s=
pan>@@ -1929,9 +1923,9 @@</span><br><span>  * @param itf_id    the interfac=
e id to clear the servers for</span><br><span>  * @param family    internet=
 address family to clear the servers for</span><br><span>  *</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">- * @return DWORD NO_ERROR on success=
, a Windows error code otherwise</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * @return NO_ERROR on success, a Windows error code otherwise=
</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
static DWORD</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
LSTATUS</span><br><span> ResetNameServers(PCWSTR itf_id, ADDRESS_FAMILY fam=
ily)</span><br><span> {</span><br><span>     return SetNameServersValue(itf=
_id, family, &quot;&quot;);</span><br><span>@@ -1940,7 +1934,6 @@</span><br=
><span> static DWORD</span><br><span> HandleDNSConfigMessage(const dns_cfg_=
message_t *msg, undo_lists_t *lists)</span><br><span> {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    DWORD err =3D 0;</span><br><span>    =
 undo_type_t undo_type =3D (msg-&gt;family =3D=3D AF_INET6) ? undo_dns6 : u=
ndo_dns4;</span><br><span>     unsigned int addr_len =3D msg-&gt;addr_len;<=
/span><br><span> </span><br><span>@@ -1965,10 +1958,10 @@</span><br><span> =
    }</span><br><span> </span><br><span>     WCHAR iid[64];</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    err =3D InterfaceIdString(msg-&gt=
;iface=2Ename, iid, _countof(iid));</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    if (err)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    DWORD iid_err =3D InterfaceIdString(msg-&gt;iface=2Ename, iid, _=
countof(iid));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
f (iid_err)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        return err;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        return iid_err;</span><br><span>     }</span><br><span=
> </span><br><span>     /* We delete all current addresses before adding an=
y</span><br><span>@@ -1976,10 +1969,10 @@</span><br><span>      */</span><b=
r><span>     if (addr_len &gt; 0 || msg-&gt;header=2Etype =3D=3D msg_del_dn=
s_cfg)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        err =3D ResetNameServers(iid, msg-&gt;family);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        LSTATUS err =3D ResetNam=
eServers(iid, msg-&gt;family);</span><br><span>         if (err)</span><br>=
<span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
       return err;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           return (DWORD)err;</span><br><span>         }</span><br><span>  =
       free(RemoveListItem(&amp;(*lists)[undo_type], CmpAny, iid));</span><=
br><span>     }</span><br><span>@@ -1987,13 +1980,14 @@</span><br><span>   =
  if (msg-&gt;header=2Etype =3D=3D msg_del_dns_cfg)</span><br><span>     {<=
/span><br><span>         BOOL gpol =3D FALSE;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        LSTATUS err =3D 0;</span><br><span>      =
   if (msg-&gt;domains[0])</span><br><span>         {</span><br><span>     =
        /* setting an empty domain list removes any previous value */</span=
><br><span>             err =3D SetDnsSearchDomains(msg-&gt;iface=2Ename, N=
ULL, &amp;gpol, lists);</span><br><span>         }</span><br><span>        =
 ApplyDnsSettings(gpol);</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        return err; /* job done */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        return (DWORD)err; /* job done */</span><br><span=
>     }</span><br><span> </span><br><span>     if (addr_len &gt; 0)</span><=
br><span>@@ -2020,10 +2014,10 @@</span><br><span>             offset =3D st=
rlen(addrs);</span><br><span>         }</span><br><span> </span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        err =3D SetNameServersValue(iid=
, msg-&gt;family, addrs);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        LSTATUS err =3D SetNameServersValue(iid, msg-&gt;family, addr=
s);</span><br><span>         if (err)</span><br><span>         {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-            return err;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            return (DWORD)er=
r;</span><br><span>         }</span><br><span> </span><br><span>         wc=
har_t *tmp_iid =3D _wcsdup(iid);</span><br><span>@@ -2036,13 +2030,14 @@</s=
pan><br><span>     }</span><br><span> </span><br><span>     BOOL gpol =3D F=
ALSE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    LSTATUS do=
main_err =3D 0;</span><br><span>     if (msg-&gt;domains[0])</span><br><spa=
n>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        err =
=3D SetDnsSearchDomains(msg-&gt;iface=2Ename, msg-&gt;domains, &amp;gpol, l=
ists);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        domai=
n_err =3D SetDnsSearchDomains(msg-&gt;iface=2Ename, msg-&gt;domains, &amp;g=
pol, lists);</span><br><span>     }</span><br><span>     ApplyDnsSettings(g=
pol);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    return err;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  return (DWORD)domain_err;</span><br><span> }</span><br><span> </span><br>=
<span> /**</span><br><span>@@ -2076,7 +2071,7 @@</span><br><span>  * @param=
 itf_id        the VPN interface ID to set the name servers for</span><br><=
span>  * @param addresses     the list of NRPT addresses</span><br><span>  =
*</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @return LSTATUS N=
O_ERROR in case of success, a Windows error code otherwise</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * @return NO_ERROR in case of succe=
ss, a Windows error code otherwise</span><br><span>  */</span><br><span> st=
atic LSTATUS</span><br><span> SetNameServerAddresses(PWSTR itf_id, const nr=
pt_address_t *addresses)</span><br><span>@@ -2147,7 +2142,7 @@</span><br><s=
pan>  * @param  size       pointer to the size of the buffer, contains the<=
/span><br><span>  *                    size of the addresses on return</spa=
n><br><span>  *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @re=
turn LSTATUS NO_ERROR on success, a Windows error code otherwise</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * @return NO_ERROR on success=
, a Windows error code otherwise</span><br><span>  */</span><br><span> stat=
ic LSTATUS</span><br><span> GetItfDnsServersV4(HKEY itf_key, PSTR addrs, PD=
WORD size)</span><br><span>@@ -2193,7 +2188,7 @@</span><br><span>  * @param=
  size       pointer to the size of the buffer, contains the</span><br><spa=
n>  *                    size of the addresses on return</span><br><span>  =
*</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @return LSTATUS N=
O_ERROR on success, a Windows error code otherwise</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * @return NO_ERROR on success, a Windows er=
ror code otherwise</span><br><span>  */</span><br><span> static LSTATUS</sp=
an><br><span> GetItfDnsServersV6(HKEY itf_key, PSTR addrs, PDWORD size)</sp=
an><br><span>@@ -2309,7 +2304,7 @@</span><br><span>  *                     =
           the terminating zeros or 0=2E</span><br><span>  * @param[in]    =
 capacity        capacity of the \p domains buffer in bytes</span><br><span=
>  *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @return LSTATU=
S NO_ERROR if all domain suffix(es) were converted successfully,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * @return NO_ERROR if all dom=
ain suffix(es) were converted successfully,</span><br><span>  *         ERR=
OR_FILE_NOT_FOUND if no domain was left after the conversion,</span><br><sp=
an>  *         ERROR_MORE_DATA if not all converted domains did fit into th=
e buffer=2E</span><br><span>  *         ERROR_OUTOFMEMORY if the temporary =
buffer could not be allocated=2E</span><br><span>@@ -2407,7 +2402,7 @@</spa=
n><br><span>  *                         set to the size of the string retur=
ned, including</span><br><span>  *                         the terminating =
zeros or 0=2E</span><br><span>  *</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">- * @return LSTATUS NO_ERROR if the domain suffix(es) were read =
successfully,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @re=
turn NO_ERROR if the domain suffix(es) were read successfully,</span><br><s=
pan>  *         ERROR_FILE_NOT_FOUND if no domain was found for the interfa=
ce,</span><br><span>  *         ERROR_MORE_DATA if the list did not fit int=
o the buffer,</span><br><span>  *         any other error indicates an erro=
r while reading from the registry=2E</span><br><span>@@ -2632,12 +2627,12 @=
@</span><br><span>  *</span><br><span>  * @return NO_ERROR on success, or W=
indows error code</span><br><span>  */</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-static DWORD</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+static LSTATUS</span><br><span> SetNrptRule(HKEY nrpt_key, PCWSTR=
 subkey, PCSTR address, PCWSTR domains, DWORD dom_size,</span><br><span>   =
          BOOL dnssec)</span><br><span> {</span><br><span>     /* Create ru=
le subkey */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    DWORD=
 err =3D NO_ERROR;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   LSTATUS err =3D NO_ERROR;</span><br><span>     HKEY rule_key;</span><br>=
<span>     err =3D RegCreateKeyExW(nrpt_key, subkey, 0, NULL, 0, KEY_ALL_AC=
CESS, NULL, &amp;rule_key, NULL);</span><br><span>     if (err)</span><br><=
span>@@ -2740,13 +2735,12 @@</span><br><span>             break;</span><br>=
<span>         }</span><br><span> </span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        DWORD err;</span><br><span>         WCHAR subkey[48];<=
/span><br><span>         swprintf(subkey, _countof(subkey), L&quot;OpenVPND=
NSRoutingX-%02x-%lu&quot;, ++n, ovpn_pid);</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        err =3D SetNrptRule(nrpt_key, subkey, d-&gt;ad=
dresses, d-&gt;domains, d-&gt;domains_size, FALSE);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        LSTATUS err =3D SetNrptRule(nrpt_=
key, subkey, d-&gt;addresses, d-&gt;domains, d-&gt;domains_size, FALSE);</s=
pan><br><span>         if (err)</span><br><span>         {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-            MsgToEventLog(M_ERR, L&quo=
t;%S: failed to set rule %s (%lu)&quot;, __func__, subkey, err);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            MsgToEventLog(M_ER=
R, L&quot;%S: failed to set rule %s (%ld)&quot;, __func__, subkey, err);</s=
pan><br><span>         }</span><br><span>     }</span><br><span> }</span><b=
r><span>@@ -2763,11 +2757,11 @@</span><br><span>  *</span><br><span>  * @re=
turn NO_ERROR on success, or a Windows error code</span><br><span>  */</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-static DWORD</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+static LSTATUS</span><br><span> S=
etNrptRules(HKEY nrpt_key, const nrpt_address_t *addresses, const char *dom=
ains,</span><br><span>              const char *search_domains, BOOL dnssec=
, DWORD ovpn_pid)</span><br><span> {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    DWORD err =3D NO_ERROR;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    LSTATUS err =3D NO_ERROR;</span><br><span>     P=
WSTR wide_domains =3D L&quot;=2E\0&quot;; /* DNS route everything by defaul=
t */</span><br><span>     DWORD dom_size =3D 6;</span><br><span> </span><br=
><span>@@ -2826,7 +2820,7 @@</span><br><span>         err =3D SetNrptRule(n=
rpt_key, subkey, addr_list, wide_domains, dom_size, dnssec);</span><br><spa=
n>         if (err)</span><br><span>         {</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            MsgToEventLog(M_ERR, L&quot;%S: failed=
 to set rule %s (%lu)&quot;, __func__, subkey, err);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            MsgToEventLog(M_ERR, L&quot;%=
S: failed to set rule %s (%ld)&quot;, __func__, subkey, err);</span><br><sp=
an>         }</span><br><span>     }</span><br><span> </span><br><span>@@ -=
3044,14 +3038,15 @@</span><br><span>     }</span><br><span> </span><br><spa=
n>     HKEY key;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    L=
STATUS err =3D OpenNrptBaseKey(&amp;key, &amp;gpol_nrpt);</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    if (err)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    LSTATUS reg_err =3D OpenNrptBaseKey(&amp;k=
ey, &amp;gpol_nrpt);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    if (reg_err)</span><br><span>     {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        return err;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        return (DWORD)reg_err;</span><br><span>     }</s=
pan><br><span> </span><br><span>     /* Add undo information first in case =
there&#39;s no heap left */</span><br><span>     PDWORD pid =3D malloc(size=
of(ovpn_pid));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    D=
WORD err =3D 0;</span><br><span>     if (!pid)</span><br><span>     {</span=
><br><span>         err =3D ERROR_OUTOFMEMORY;</span><br><span>@@ -3067,10 =
+3062,11 @@</span><br><span> </span><br><span>     /* Set NRPT rules */</sp=
an><br><span>     BOOL dnssec =3D (msg-&gt;flags &amp; nrpt_dnssec) !=3D 0;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    err =3D SetNrptRu=
les(key, msg-&gt;addresses, msg-&gt;resolve_domains, msg-&gt;search_domains=
, dnssec,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
           ovpn_pid);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    if (err)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    reg=
_err =3D SetNrptRules(key, msg-&gt;addresses, msg-&gt;resolve_domains, msg-=
&gt;search_domains, dnssec,</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                           ovpn_pid);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    if (reg_err)</span><br><span>     {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        err =3D (DWORD)reg_er=
r;</span><br><span>         goto out;</span><br><span>     }</span><br><spa=
n> </span><br><span>@@ -3082,9 +3078,10 @@</span><br><span>      */</span><=
br><span>     if (msg-&gt;search_domains[0] || !msg-&gt;resolve_domains[0])=
</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        err =3D SetNameServerAddresses(iid, msg-&gt;addresses);</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        if (err)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        reg_err =3D SetNameServerA=
ddresses(iid, msg-&gt;addresses);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        if (reg_err)</span><br><span>         {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            err =3D (DWORD)reg_er=
r;</span><br><span>             goto out;</span><br><span>         }</span>=
<br><span>     }</span><br><span>@@ -3092,7 +3089,7 @@</span><br><span>    =
 /* Set search domains, if any */</span><br><span>     if (msg-&gt;search_d=
omains[0])</span><br><span>     {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        err =3D SetDnsSearchDomains(msg-&gt;iface=2Ename, msg-&=
gt;search_domains, &amp;gpol_list, lists);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        err =3D (DWORD)SetDnsSearchDomains(msg-&gt;i=
face=2Ename, msg-&gt;search_domains, &amp;gpol_list, lists);</span><br><spa=
n>     }</span><br><span> </span><br><span>     ApplyDnsSettings(gpol_nrpt =
|| gpol_list);</span><br><span>@@ -3400,7 +3397,7 @@</span><br><span>      =
       switch (type)</span><br><span>             {</span><br><span>       =
          case address:</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-                    DeleteAddress(item-&gt;data);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                    DeleteUnicastIpAddres=
sEntry(item-&gt;data);</span><br><span>                     break;</span><b=
r><span> </span><br><span>                 case route:</span><br><span>@@ -=
3810,7 +3807,7 @@</span><br><span>     RPC_STATUS rpc_stat =3D UuidCreate(&=
amp;pipe_uuid);</span><br><span>     if (rpc_stat !=3D RPC_S_OK)</span><br>=
<span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        R=
eturnError(pipe, rpc_stat, L&quot;UuidCreate&quot;, 1, &amp;exit_event);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        ReturnError(pi=
pe, (DWORD)rpc_stat, L&quot;UuidCreate&quot;, 1, &amp;exit_event);</span><b=
r><span>         goto out;</span><br><span>     }</span><br><span> </span><=
br><span>@@ -3818,7 +3815,7 @@</span><br><span>     rpc_stat =3D UuidToStri=
ngW(&amp;pipe_uuid, &amp;pipe_uuid_str);</span><br><span>     if (rpc_stat =
!=3D RPC_S_OK)</span><br><span>     {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        ReturnError(pipe, rpc_stat, L&quot;UuidToString&quo=
t;, 1, &amp;exit_event);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        ReturnError(pipe, (DWORD)rpc_stat, L&quot;UuidToString&quot;, =
1, &amp;exit_event);</span><br><span>         goto out;</span><br><span>   =
  }</span><br><span>     swprintf(ovpn_pipe_name, _countof(ovpn_pipe_name),=
</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2355?usp=3Demail">change 2355</a>=2E To unsubscribe, or for h=
elp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://s=
chema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"ht=
tp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2355?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: o=
penvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<di=
v style=3D"display:none"> Gerrit-Change-Id: I1f775940c13cf989cf804bf637d4a6=
3c3fe5aaaf </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2355 <=
/div>
<div style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"=
display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ed=
e&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=


</body></html>
--xFVeF7K1mjQ=--


--===============8914530672034430741==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8914530672034430741==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8914530672034430741==--

