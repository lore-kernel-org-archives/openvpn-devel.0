Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6184606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eNncPVFA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Pwwl9thS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AvSNQCYU;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=b1xaZrRU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n5wuruTjSZ3ol+Widsxwe5l6hQM2BQ7ttBjHel1DlaU=; b=eNncPVFAwYdWKQlgICU9slih/O
	lfgvRMeIvjEnP065rKf3zDwngU4/7kMjRxnzQjVOPVOscM852sd/1oHWtwDIILHwjqPTlpmzA2AcA
	NIlsXBsUYY6MaDFDndt6hQCJP6dcE59m/7j1G/kH8mJRFJpKlg6SN/DzzU4YZlD7+85g=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY5gC-000000004e2-2N7X;
	Mon, 30 Nov 2026 18:00:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY5gB-000000004dv-3wda
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:00:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=538PSntvw066+dfBdz3EnE8DFdxt8pUQiyWvWaZod24=; b=Pwwl9thSYJVgPfZNV9GP0gG8lA
 4hSKeuAj5WKz82tcXEv493Gq2Sr/YaonY9Bd3nBWm7kS5PIXIhDuXHAWMB1dsbApfro2XhdWCjeEp
 oG5VTZm2noDfPmNGF4cOxOs0K/RP5iuDvho39CLWPaSqhM6FH0m8L4byjTIeqbcKaQ0Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=538PSntvw066+dfBdz3EnE8DFdxt8pUQiyWvWaZod24=; b=AvSNQCYUzlik860PCC1f5fW511
 rDeW0XwLAW4U4sr23oIkPnotR+3/nziWOpCl2DDadnX+uUinTLf6fG/8gwdfhzhcy563gISFZKJ2B
 ZeIvsArlZxxUXKPO5JTgpLQ3vwGx3ItLJ8oT84nZBxvkDLGBMnCawngZAXh2ANsrkF78=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY5g8-000000003gZ-422V for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:00:43 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so63750685e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 10:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796061634; x=1796666434; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=538PSntvw066+dfBdz3EnE8DFdxt8pUQiyWvWaZod24=;
 b=b1xaZrRUsQc2SbXU0eow51jARjKy8N8B1LrAwjP1gbgIvu873YN2bFLC+bJ8CbdYXA
 d40oKE4M0nxvw8pu3JfOOZNJOJFajEQXqCFeAO73YNYs7NwClcx12AVwcnc2ox8bKXC2
 HJd1qdBJIYcBiZc7d8oa/G7nH/Ijes3Flhuribnsmm1rMtJpGOo2v90XcZuR9eMGdT4E
 SbtlBnpgsZzoNFBMYkbuQREOt/ey23f7efoKUzlgriB2TIZjY8hW9bMFberlaln+fj3S
 gGVppONYl8OL32Y0hjHXuJskm9bSOygvY8zmlSyY6P+zkdj5zpPFVDYHe1oONkbA3zou
 i2mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796061634; x=1796666434;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=538PSntvw066+dfBdz3EnE8DFdxt8pUQiyWvWaZod24=;
 b=WGxRe6+rg3s62kTc8PPw01JuB/MPRVDpKegs5DGdLOBWdY7SOrYbw1StI5zGjl3S4c
 5mlhRh0C1/vsoEB1OcD9LS+EtFtgsGcqF7VLRZ2KXEd4kBPEB5LB1iwgAyRDwaez1J+3
 4vyFCOyt5Si5sIhARRUZ1kyjFHVmjcu4p1+/3vzKzBiKhGvi/HYcnzW2eHs++Wo79nZm
 ajuPOoH8vsT/CYtJuvV4MliVzyy8FuhL4lP3YksWfEixCNkQnfyZuZ0353N+/AX1+7Ib
 3Hf0hMjHVHGtTWErgqwi76Bkzvw4xMxcbh4QpGtmqVCyYkGB6p5dLaAwbN3IotPal68+
 3orQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF85DvDJIGbmKYLhlN7RR36ZZIjqdOEa/oP4h7Zbg84P8sgRbMICDxVCZ4AZlZcJaquRkxY7B/X7idX1t9L@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8U1X7vSI6Mc/sahNY/5UAyc+1nCut4ZkM7H/oQJC3ozshsZo7A
 xIvxnIBEm0rRMxeUMhMu2pAnQqugB6MEZTiuZBjShPtiZ4dPcMp9fqyk8DIWDI1VP8hqcLg2Hi8
 4dk5gHaACxa9c5KUItqqzgSL0oBTRLbC9pa+PxjTJp4Ies5emhQv5Cxxe9FXFHONPBSgK
X-Gm-Gg: AZFdTZcysg9wyBghPUPgJ/AQtXj2/yNWL8BIRB9XjsNyXCCxvarGC4Ol3jclrxRYe59
 a2DwKAC8Xj3p82/KLPBZUulsrjZHTekFg6JwD+2dHOb+ydPmtZlAImQkGk9ipdwwVutHs5uHiYz
 IJuYB8cXvZf6LE8lwaIG441zi4TDH6EnH9RgT8pIdMB426ZlK6/cyhX7aRg+wtQNitgFNNenduJ
 SBIUN/msqAIc3zaQWXy2Z5QecBfoh9IyNDU2HfG4nPchKe7x2iKLMPwJkk9UUgF+PhOViNuGB/9
 J8n+ZIaHAHL9/cfzhI7rGh4fupOUSO5g6T5S6jgYUHTY/aqfpJY3Z7j+KQMJ92Wrnx9j5X5FFvU
 tAjd9JkLJJBGlYLmL3IFsAV7NWY6XeZJxwNZwGI5PwcpwLbtZ/cp1lXd118YtRbbNl0WEmAxKI2
 UmDzLTLeCiQW9eeUeWeV6VTeFYUCg4dIqAIWdYcbUi8UspyxiF0LH/hjI+CDGfJ6j55Jp79tjMe
 XU2V3m92S/F5a26KMZ6RZPiQfyMQwDUHoFgw48Iri4UZwSMDRGPuoF5VNFh2BNxZcNz3bZE0RD3
 DSNd6NUQ3prHE7nWcvoEnfyp/bsj1R2zQArGCpuavsBtlwtB7kgIX5zP0QPm6aLdsbEQ6jCjtN/
 bJb7aU5LSgyd2LhJ5HWFzJxupstE9XF6ywRJBdFisz5Tx1n4OVgeXkDzgZ7ZSL1rCQtErFu5qr6
 jGhKrp4tBQQuQd3f8=
X-Received: by 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id
 5b1f17b1804b1-4bb887e220emr686742365e9.2.1796061633786; 
 Mon, 30 Nov 2026 10:00:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906640a2sm574251915e9.0.2026.11.30.10.00.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:00:33 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 18:00:33 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I1f775940c13cf989cf804bf637d4a63c3fe5aaaf
X-Gerrit-Change-Number: 2355
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2355?usp=email>
X-Gerrit-Commit: 3f5d230af07f04f5a85b5c0dc0a8eb33ec87d1ae
In-Reply-To: <gerrit.1795699206000.I1f775940c13cf989cf804bf637d4a63c3fe5aaaf@gerrit.openvpn.net>
References: <gerrit.1795699206000.I1f775940c13cf989cf804bf637d4a63c3fe5aaaf@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Njk5MjA2MDAwLkkxZjc3NTk0MGMxM2NmOTg5Y2Y4MDRiZjYzN2Q0YTYzYzNmZTVhYWFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7d9c1a56541b3a2db9911093046e6b1112891bf0-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY5g8-000000003gZ-422V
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4124167243899842035=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4124167243899842035==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="t97SA3ernUk="; charset=UTF-8

--t97SA3ernUk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2355?usp=3Demail )

Change subject: Cleaning up Windows error h=
andling for sign conversion
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

Cleaning up Windows error handling for sign conversion

Th=
is is a mess, generally=2E Most functions return errors
as DWORD, but the R=
eg* ones use LSTATUS which is signed=2E

Trying to untangle this a bit, but=
 still requires copious
casting=2E

Change-Id: I1f775940c13cf989cf804bf637d=
4a63c3fe5aaaf
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Ac=
ked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2355
Message-Id: <20261130152813=2E17724-1-ger=
t@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/202611=
30152813=2E17724-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <ger=
t@greenie=2Emuc=2Ede>
---
M include/openvpn-msg=2Eh
M src/openvpn/error=2Ec=

M src/openvpn/error=2Eh
M src/openvpn/route=2Ec
M src/openvpn/tun=2Ec
M sr=
c/openvpn/win32=2Ec
M src/openvpnserv/common=2Ec
M src/openvpnserv/interact=
ive=2Ec
8 files changed, 72 insertions(+), 94 deletions(-)




diff --git a=
/include/openvpn-msg=2Eh b/include/openvpn-msg=2Eh
index dd20f7b=2E=2E9f0c9=
ce 100644
--- a/include/openvpn-msg=2Eh
+++ b/include/openvpn-msg=2Eh
@@ -1=
57,7 +157,7 @@
 typedef struct
 {
     message_header_t header;
-    int er=
ror_number;
+    DWORD error_number;
 } ack_message_t;
 
 typedef struct
di=
ff --git a/src/openvpn/error=2Ec b/src/openvpn/error=2Ec
index a3f7990=2E=
=2E18d0b57 100644
--- a/src/openvpn/error=2Ec
+++ b/src/openvpn/error=2Ec
@=
@ -219,18 +219,13 @@
     va_end(arglist);
 }
 
-#if defined(_WIN32) && (de=
fined(__GNUC__) || defined(__clang__))
-#pragma GCC diagnostic push
-#pragm=
a GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 static const char *=

 openvpn_strerror(int err, bool crt_error, struct gc_arena *gc)
 {
 #ifdef=
 _WIN32
     if (!crt_error)
     {
-        return strerror_win32(err, gc)=
;
+        return strerror_win32((DWORD)err, gc);
     }
 #endif
     retur=
n strerror(err);
@@ -694,10 +689,6 @@
     }
 }
 
-#if defined(_WIN32) && (=
defined(__GNUC__) || defined(__clang__))
-#pragma GCC diagnostic pop
-#endi=
f
-
 /*
  * In multiclient mode, put a client-specific prefix
  * before ea=
ch message=2E
diff --git a/src/openvpn/error=2Eh b/src/openvpn/error=2Eh
in=
dex 0056d05=2E=2E91d4ffe 100644
--- a/src/openvpn/error=2Eh
+++ b/src/openv=
pn/error=2Eh
@@ -406,18 +406,13 @@
 }
 #endif
 
-#if defined(_WIN32) && (de=
fined(__GNUC__) || defined(__clang__))
-#pragma GCC diagnostic push
-#pragm=
a GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 static inline int
 =
openvpn_errno_maybe_crt(bool *crt_error)
 {
     int err =3D 0;
 #ifdef _WI=
N32
     *crt_error =3D false;
-    err =3D GetLastError();
+    err =3D (i=
nt)GetLastError();
     if (err =3D=3D ERROR_SUCCESS)
     {
         /* er=
ror is likely C runtime */
@@ -431,10 +426,6 @@
     return err;
 }
 
-#if =
defined(_WIN32) && (defined(__GNUC__) || defined(__clang__))
-#pragma GCC d=
iagnostic pop
-#endif
-
 #include "errlevel=2Eh"
 
 #endif /* ifndef ERROR_=
H */
diff --git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec
index 82cb7=
f0=2E=2E0a1e65f 100644
--- a/src/openvpn/route=2Ec
+++ b/src/openvpn/route=
=2Ec
@@ -2805,7 +2805,7 @@
         ret =3D (ack=2Eerror_number =3D=3D ERRO=
R_OBJECT_ALREADY_EXISTS) ? RTA_EEXIST : RTA_ERROR;
         if (ret =3D=3D =
RTA_ERROR)
         {
-            msg(M_WARN, "ERROR: route %s failed usin=
g service: %s [status=3D%d if_index=3D%lu]",
+            msg(M_WARN, "ERRO=
R: route %s failed using service: %s [status=3D%lu if_index=3D%lu]",
      =
           (add ? "addition" : "deletion"), strerror_win32(ack=2Eerror_numb=
er, &gc),
                 ack=2Eerror_number, rt->iface=2Eindex);
        =
 }
diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec
index 65edf73=2E=
=2E074fe20 100644
--- a/src/openvpn/tun=2Ec
+++ b/src/openvpn/tun=2Ec
@@ -1=
57,7 +157,7 @@
 
     if (ack=2Eerror_number !=3D NO_ERROR)
     {
-       =
 msg(M_WARN, "TUN: %s address failed using service: %s [status=3D%d if_inde=
x=3D%lu]",
+        msg(M_WARN, "TUN: %s address failed using service: %s [=
status=3D%lu if_index=3D%lu]",
             (add ? "adding" : "deleting"), =
strerror_win32(ack=2Eerror_number, &gc), ack=2Eerror_number,
             a=
ddr=2Eiface=2Eindex);
         goto out;
@@ -228,7 +228,7 @@
 
     if (ack=
=2Eerror_number !=3D NO_ERROR)
     {
-        msg(M_WARN, "TUN: %s DNS dom=
ains failed using service: %s [status=3D%d if_name=3D%s]",
+        msg(M_W=
ARN, "TUN: %s DNS domains failed using service: %s [status=3D%lu if_name=3D=
%s]",
             (add ? "adding" : "deleting"), strerror_win32(ack=2Eerro=
r_number, &gc), ack=2Eerror_number,
             dns=2Eiface=2Ename);
     =
    goto out;
@@ -297,7 +297,7 @@
 
     if (ack=2Eerror_number !=3D NO_ERR=
OR)
     {
-        msg(M_WARN, "TUN: %s %s dns failed using service: %s [s=
tatus=3D%d if_name=3D%s]",
+        msg(M_WARN, "TUN: %s %s dns failed usin=
g service: %s [status=3D%lu if_name=3D%s]",
             (add ? "adding" : =
"deleting"), ip_proto_name, strerror_win32(ack=2Eerror_number, &gc),
      =
       ack=2Eerror_number, dns=2Eiface=2Ename);
         goto out;
@@ -353,=
7 +353,7 @@
 
     if (ack=2Eerror_number !=3D NO_ERROR)
     {
-        ms=
g(M_WARN, "TUN: %s WINS failed using service: %s [status=3D%d if_name=3D%s]=
",
+        msg(M_WARN, "TUN: %s WINS failed using service: %s [status=3D%l=
u if_name=3D%s]",
             (add ? "adding" : "deleting"), strerror_win3=
2(ack=2Eerror_number, &gc),
             ack=2Eerror_number, wins=2Eiface=
=2Ename);
         goto out;
@@ -391,7 +391,7 @@
 
     if (ack=2Eerror_num=
ber !=3D NO_ERROR)
     {
-        msg(M_NONFATAL, "TUN: setting %s mtu usi=
ng service failed: %s [status=3D%d if_index=3D%lu]",
+        msg(M_NONFATA=
L, "TUN: setting %s mtu using service failed: %s [status=3D%lu if_index=3D%=
lu]",
             family_name, strerror_win32(ack=2Eerror_number, &gc), ac=
k=2Eerror_number,
             mtu_msg=2Eiface=2Eindex);
     }
@@ -469,7 +=
469,7 @@
 
     if (ack=2Eerror_number !=3D NO_ERROR)
     {
-        msg(M=
_NONFATAL, "TUN: creating %s adapter using service failed: %s [status=3D%d]=
",
+        msg(M_NONFATAL, "TUN: creating %s adapter using service failed:=
 %s [status=3D%lu]",
             print_tun_backend_driver(driver_type), st=
rerror_win32(ack=2Eerror_number, &gc),
             ack=2Eerror_number);
  =
   }
@@ -5305,7 +5305,7 @@
 
     if (ack=2Eerror_number !=3D NO_ERROR)
   =
  {
-        msg(M_NONFATAL, "TUN: enabling dhcp using service failed: %s [=
status=3D%d if_index=3D%lu]",
+        msg(M_NONFATAL, "TUN: enabling dhcp =
using service failed: %s [status=3D%lu if_index=3D%lu]",
             strer=
ror_win32(ack=2Eerror_number, &gc), ack=2Eerror_number, dhcp=2Eiface=2Einde=
x);
     }
     else
@@ -5477,7 +5477,7 @@
 
     else if (ack=2Eerror_numb=
er !=3D NO_ERROR)
     {
-        msg(M_WARN, "Register_dns failed using se=
rvice: %s [status=3D0x%x]",
+        msg(M_WARN, "Register_dns failed using=
 service: %s [status=3D0x%lx]",
             strerror_win32(ack=2Eerror_num=
ber, &gc), ack=2Eerror_number);
     }
 
diff --git a/src/openvpn/win32=2Ec=
 b/src/openvpn/win32=2Ec
index 2415847=2E=2Ea4ed152 100644
--- a/src/openvp=
n/win32=2Ec
+++ b/src/openvpn/win32=2Ec
@@ -1239,7 +1239,7 @@
     if (ack=
=2Eerror_number !=3D NO_ERROR)
     {
         msg(M_WARN,
-            "WF=
P block: %s block filters using service failed: %s [status=3D0x%x if_index=
=3D%lu]",
+            "WFP block: %s block filters using service failed: %=
s [status=3D0x%lx if_index=3D%lu]",
             (add ? "adding" : "deletin=
g"), strerror_win32(ack=2Eerror_number, &gc), ack=2Eerror_number,
         =
    data=2Eiface=2Eindex);
         goto out;
diff --git a/src/openvpnserv/=
common=2Ec b/src/openvpnserv/common=2Ec
index ca4fc15=2E=2E6c1250b 100644
-=
-- a/src/openvpnserv/common=2Ec
+++ b/src/openvpnserv/common=2Ec
@@ -33,7 +=
33,7 @@
 static DWORD
 GetRegString(HKEY key, LPCWSTR value, LPWSTR data, D=
WORD size, LPCWSTR default_value)
 {
-    LONG status =3D RegGetValue(key, =
NULL, value, RRF_RT_REG_SZ, NULL, (LPBYTE)data, &size);
+    LSTATUS status=
 =3D RegGetValue(key, NULL, value, RRF_RT_REG_SZ, NULL, (LPBYTE)data, &size=
);
 
     if (status =3D=3D ERROR_FILE_NOT_FOUND && default_value)
     {
@=
@ -46,7 +46,7 @@
 
     if (status !=3D ERROR_SUCCESS)
     {
-        SetL=
astError(status);
+        SetLastError((DWORD)status);
         return Msg=
ToEventLog(
             M_SYSERR,
             L"Error querying registry v=
alue: HKLM\\SOFTWARE\\" _L(PACKAGE_NAME) L"%ls\\%ls",
@@ -86,19 +86,18 @@
 =

     swprintf(reg_path, _countof(reg_path), L"SOFTWARE\\" _L(PACKAGE_NAME)=
 L"%ls", service_instance);
 
-    LONG status =3D RegOpenKeyEx(HKEY_LOCAL_=
MACHINE, reg_path, 0, KEY_READ, &key);
+    LSTATUS status =3D RegOpenKeyEx=
(HKEY_LOCAL_MACHINE, reg_path, 0, KEY_READ, &key);
     if (status !=3D ERR=
OR_SUCCESS)
     {
-        SetLastError(status);
+        SetLastError((DW=
ORD)status);
         return MsgToEventLog(M_SYSERR, L"Could not open Regis=
try key HKLM\\%ls not found",
                              reg_path);
    =
 }
 
     /* The default value of REG_KEY is the install path */
-    statu=
s =3D GetRegString(key, NULL, install_path, sizeof(install_path), NULL);
- =
   if (status !=3D ERROR_SUCCESS)
+    error =3D GetRegString(key, NULL, in=
stall_path, sizeof(install_path), NULL);
+    if (error !=3D ERROR_SUCCESS)=

     {
-        error =3D status;
         goto out;
     }
 
diff --git a=
/src/openvpnserv/interactive=2Ec b/src/openvpnserv/interactive=2Ec
index 24=
0aeaf=2E=2E4ef4e8b 100644
--- a/src/openvpnserv/interactive=2Ec
+++ b/src/o=
penvpnserv/interactive=2Ec
@@ -545,7 +545,7 @@
     return sa_inet;
 }
 
-s=
tatic DWORD
+static NETIO_STATUS
 InterfaceLuid(const char *iface_name, PNE=
T_LUID luid)
 {
     NETIO_STATUS convert_status;
@@ -569,16 +569,10 @@
   =
  return memcmp(item, address, sizeof(MIB_UNICASTIPADDRESS_ROW)) =3D=3D 0 ?=
 TRUE : FALSE;
 }
 
-static DWORD
-DeleteAddress(PMIB_UNICASTIPADDRESS_ROW =
addr_row)
-{
-    return DeleteUnicastIpAddressEntry(addr_row);
-}
-
-stati=
c DWORD
+static NETIO_STATUS
 HandleAddressMessage(address_message_t *msg, =
undo_lists_t *lists)
 {
-    DWORD err;
+    NETIO_STATUS err;
     PMIB_UN=
ICASTIPADDRESS_ROW addr_row;
     BOOL add =3D msg->header=2Etype =3D=3D ms=
g_add_address;
 
@@ -621,12 +615,12 @@
         err =3D AddListItem(&(*list=
s)[address], addr_row);
         if (err)
         {
-            DeleteAdd=
ress(addr_row);
+            DeleteUnicastIpAddressEntry(addr_row);
       =
  }
     }
     else
     {
-        err =3D DeleteAddress(addr_row);
+    =
    err =3D DeleteUnicastIpAddressEntry(addr_row);
         if (err)
      =
   {
             goto out;
@@ -1225,10 +1219,10 @@
  *
  * @return NO_ERRO=
R on success, or the Windows error code for the failure
  */
-static DWORD
=
+static NETIO_STATUS
 InterfaceIdString(PCSTR itf_name, PWSTR str, size_t l=
en)
 {
-    DWORD err;
+    NETIO_STATUS err;
     GUID guid;
     NET_LUID=
 luid;
     PWSTR iid_str =3D NULL;
@@ -1784,10 +1778,10 @@
  * The gpol va=
lue is only valid if the function returns no error=2E In the error
  * case=
 nothing is changed=2E
  */
-static DWORD
+static LSTATUS
 SetDnsSearchDoma=
ins(PCSTR itf_name, PCSTR domains, PBOOL gpol, undo_lists_t *lists)
 {
-   =
 DWORD err =3D ERROR_OUTOFMEMORY;
+    LSTATUS err =3D ERROR_OUTOFMEMORY;
 =

     HKEY list_key;
     BOOL have_list =3D GetDnsSearchListKey(itf_name, =
gpol, &list_key);
@@ -1882,12 +1876,12 @@
  * @param family    internet add=
ress family to set the servers for
  * @param value     the value to set th=
e name servers to
  *
- * @return DWORD NO_ERROR on success, a Windows erro=
r code otherwise
+ * @return NO_ERROR on success, a Windows error code othe=
rwise
  */
-static DWORD
+static LSTATUS
 SetNameServersValue(PCWSTR itf_id=
, ADDRESS_FAMILY family, PCSTR value)
 {
-    DWORD err;
+    LSTATUS err;
=
 
     HKEY itfs;
     if (!GetInterfacesKey(family, &itfs))
@@ -1929,9 +19=
23,9 @@
  * @param itf_id    the interface id to clear the servers for
  * =
@param family    internet address family to clear the servers for
  *
- * @=
return DWORD NO_ERROR on success, a Windows error code otherwise
+ * @retur=
n NO_ERROR on success, a Windows error code otherwise
  */
-static DWORD
+s=
tatic LSTATUS
 ResetNameServers(PCWSTR itf_id, ADDRESS_FAMILY family)
 {
  =
   return SetNameServersValue(itf_id, family, "");
@@ -1940,7 +1934,6 @@
 s=
tatic DWORD
 HandleDNSConfigMessage(const dns_cfg_message_t *msg, undo_list=
s_t *lists)
 {
-    DWORD err =3D 0;
     undo_type_t undo_type =3D (msg->f=
amily =3D=3D AF_INET6) ? undo_dns6 : undo_dns4;
     unsigned int addr_len =
=3D msg->addr_len;
 
@@ -1965,10 +1958,10 @@
     }
 
     WCHAR iid[64];
-=
    err =3D InterfaceIdString(msg->iface=2Ename, iid, _countof(iid));
-    =
if (err)
+    DWORD iid_err =3D InterfaceIdString(msg->iface=2Ename, iid, _=
countof(iid));
+    if (iid_err)
     {
-        return err;
+        retur=
n iid_err;
     }
 
     /* We delete all current addresses before adding a=
ny
@@ -1976,10 +1969,10 @@
      */
     if (addr_len > 0 || msg->header=2E=
type =3D=3D msg_del_dns_cfg)
     {
-        err =3D ResetNameServers(iid, =
msg->family);
+        LSTATUS err =3D ResetNameServers(iid, msg->family);
=
         if (err)
         {
-            return err;
+            return (=
DWORD)err;
         }
         free(RemoveListItem(&(*lists)[undo_type], Cm=
pAny, iid));
     }
@@ -1987,13 +1980,14 @@
     if (msg->header=2Etype =3D=
=3D msg_del_dns_cfg)
     {
         BOOL gpol =3D FALSE;
+        LSTATUS =
err =3D 0;
         if (msg->domains[0])
         {
             /* setting=
 an empty domain list removes any previous value */
             err =3D Se=
tDnsSearchDomains(msg->iface=2Ename, NULL, &gpol, lists);
         }
      =
   ApplyDnsSettings(gpol);
-        return err; /* job done */
+        ret=
urn (DWORD)err; /* job done */
     }
 
     if (addr_len > 0)
@@ -2020,10 =
+2014,10 @@
             offset =3D strlen(addrs);
         }
 
-        er=
r =3D SetNameServersValue(iid, msg->family, addrs);
+        LSTATUS err =
=3D SetNameServersValue(iid, msg->family, addrs);
         if (err)
       =
  {
-            return err;
+            return (DWORD)err;
         }
 
 =
        wchar_t *tmp_iid =3D _wcsdup(iid);
@@ -2036,13 +2030,14 @@
     }
 =

     BOOL gpol =3D FALSE;
+    LSTATUS domain_err =3D 0;
     if (msg->dom=
ains[0])
     {
-        err =3D SetDnsSearchDomains(msg->iface=2Ename, msg=
->domains, &gpol, lists);
+        domain_err =3D SetDnsSearchDomains(msg->=
iface=2Ename, msg->domains, &gpol, lists);
     }
     ApplyDnsSettings(gpo=
l);
 
-    return err;
+    return (DWORD)domain_err;
 }
 
 /**
@@ -2076,7 =
+2071,7 @@
  * @param itf_id        the VPN interface ID to set the name se=
rvers for
  * @param addresses     the list of NRPT addresses
  *
- * @retu=
rn LSTATUS NO_ERROR in case of success, a Windows error code otherwise
+ * =
@return NO_ERROR in case of success, a Windows error code otherwise
  */
 s=
tatic LSTATUS
 SetNameServerAddresses(PWSTR itf_id, const nrpt_address_t *a=
ddresses)
@@ -2147,7 +2142,7 @@
  * @param  size       pointer to the size =
of the buffer, contains the
  *                    size of the addresses on=
 return
  *
- * @return LSTATUS NO_ERROR on success, a Windows error code o=
therwise
+ * @return NO_ERROR on success, a Windows error code otherwise
  =
*/
 static LSTATUS
 GetItfDnsServersV4(HKEY itf_key, PSTR addrs, PDWORD siz=
e)
@@ -2193,7 +2188,7 @@
  * @param  size       pointer to the size of the =
buffer, contains the
  *                    size of the addresses on return=

  *
- * @return LSTATUS NO_ERROR on success, a Windows error code otherwis=
e
+ * @return NO_ERROR on success, a Windows error code otherwise
  */
 sta=
tic LSTATUS
 GetItfDnsServersV6(HKEY itf_key, PSTR addrs, PDWORD size)
@@ -=
2309,7 +2304,7 @@
  *                                the terminating zeros =
or 0=2E
  * @param[in]     capacity        capacity of the \p domains buffe=
r in bytes
  *
- * @return LSTATUS NO_ERROR if all domain suffix(es) were c=
onverted successfully,
+ * @return NO_ERROR if all domain suffix(es) were c=
onverted successfully,
  *         ERROR_FILE_NOT_FOUND if no domain was le=
ft after the conversion,
  *         ERROR_MORE_DATA if not all converted d=
omains did fit into the buffer=2E
  *         ERROR_OUTOFMEMORY if the temp=
orary buffer could not be allocated=2E
@@ -2407,7 +2402,7 @@
  *           =
              set to the size of the string returned, including
  *        =
                 the terminating zeros or 0=2E
  *
- * @return LSTATUS NO_E=
RROR if the domain suffix(es) were read successfully,
+ * @return NO_ERROR =
if the domain suffix(es) were read successfully,
  *         ERROR_FILE_NOT=
_FOUND if no domain was found for the interface,
  *         ERROR_MORE_DAT=
A if the list did not fit into the buffer,
  *         any other error indi=
cates an error while reading from the registry=2E
@@ -2632,12 +2627,12 @@
 =
 *
  * @return NO_ERROR on success, or Windows error code
  */
-static DWOR=
D
+static LSTATUS
 SetNrptRule(HKEY nrpt_key, PCWSTR subkey, PCSTR address,=
 PCWSTR domains, DWORD dom_size,
             BOOL dnssec)
 {
     /* Creat=
e rule subkey */
-    DWORD err =3D NO_ERROR;
+    LSTATUS err =3D NO_ERROR=
;
     HKEY rule_key;
     err =3D RegCreateKeyExW(nrpt_key, subkey, 0, NUL=
L, 0, KEY_ALL_ACCESS, NULL, &rule_key, NULL);
     if (err)
@@ -2740,13 +27=
35,12 @@
             break;
         }
 
-        DWORD err;
         WCHA=
R subkey[48];
         swprintf(subkey, _countof(subkey), L"OpenVPNDNSRouti=
ngX-%02x-%lu", ++n, ovpn_pid);
-        err =3D SetNrptRule(nrpt_key, subke=
y, d->addresses, d->domains, d->domains_size, FALSE);
+        LSTATUS err =
=3D SetNrptRule(nrpt_key, subkey, d->addresses, d->domains, d->domains_size=
, FALSE);
         if (err)
         {
-            MsgToEventLog(M_ERR, L"=
%S: failed to set rule %s (%lu)", __func__, subkey, err);
+            MsgT=
oEventLog(M_ERR, L"%S: failed to set rule %s (%ld)", __func__, subkey, err)=
;
         }
     }
 }
@@ -2763,11 +2757,11 @@
  *
  * @return NO_ERROR on =
success, or a Windows error code
  */
-static DWORD
+static LSTATUS
 SetNrp=
tRules(HKEY nrpt_key, const nrpt_address_t *addresses, const char *domains,=

              const char *search_domains, BOOL dnssec, DWORD ovpn_pid)
 {
=
-    DWORD err =3D NO_ERROR;
+    LSTATUS err =3D NO_ERROR;
     PWSTR wide=
_domains =3D L"=2E\0"; /* DNS route everything by default */
     DWORD dom=
_size =3D 6;
 
@@ -2826,7 +2820,7 @@
         err =3D SetNrptRule(nrpt_key,=
 subkey, addr_list, wide_domains, dom_size, dnssec);
         if (err)
    =
     {
-            MsgToEventLog(M_ERR, L"%S: failed to set rule %s (%lu)"=
, __func__, subkey, err);
+            MsgToEventLog(M_ERR, L"%S: failed to=
 set rule %s (%ld)", __func__, subkey, err);
         }
     }
 
@@ -3044,1=
4 +3038,15 @@
     }
 
     HKEY key;
-    LSTATUS err =3D OpenNrptBaseKey(=
&key, &gpol_nrpt);
-    if (err)
+    LSTATUS reg_err =3D OpenNrptBaseKey(&=
key, &gpol_nrpt);
+    if (reg_err)
     {
-        return err;
+        re=
turn (DWORD)reg_err;
     }
 
     /* Add undo information first in case th=
ere's no heap left */
     PDWORD pid =3D malloc(sizeof(ovpn_pid));
+    DW=
ORD err =3D 0;
     if (!pid)
     {
         err =3D ERROR_OUTOFMEMORY;
@@=
 -3067,10 +3062,11 @@
 
     /* Set NRPT rules */
     BOOL dnssec =3D (msg=
->flags & nrpt_dnssec) !=3D 0;
-    err =3D SetNrptRules(key, msg->addresse=
s, msg->resolve_domains, msg->search_domains, dnssec,
-                    =
   ovpn_pid);
-    if (err)
+    reg_err =3D SetNrptRules(key, msg->address=
es, msg->resolve_domains, msg->search_domains, dnssec,
+                   =
        ovpn_pid);
+    if (reg_err)
     {
+        err =3D (DWORD)reg_err=
;
         goto out;
     }
 
@@ -3082,9 +3078,10 @@
      */
     if (msg-=
>search_domains[0] || !msg->resolve_domains[0])
     {
-        err =3D Set=
NameServerAddresses(iid, msg->addresses);
-        if (err)
+        reg_er=
r =3D SetNameServerAddresses(iid, msg->addresses);
+        if (reg_err)
  =
       {
+            err =3D (DWORD)reg_err;
             goto out;
      =
   }
     }
@@ -3092,7 +3089,7 @@
     /* Set search domains, if any */
   =
  if (msg->search_domains[0])
     {
-        err =3D SetDnsSearchDomains(m=
sg->iface=2Ename, msg->search_domains, &gpol_list, lists);
+        err =3D=
 (DWORD)SetDnsSearchDomains(msg->iface=2Ename, msg->search_domains, &gpol_l=
ist, lists);
     }
 
     ApplyDnsSettings(gpol_nrpt || gpol_list);
@@ -34=
00,7 +3397,7 @@
             switch (type)
             {
                 =
case address:
-                    DeleteAddress(item->data);
+            =
        DeleteUnicastIpAddressEntry(item->data);
                     break=
;
 
                 case route:
@@ -3810,7 +3807,7 @@
     RPC_STATUS rpc_=
stat =3D UuidCreate(&pipe_uuid);
     if (rpc_stat !=3D RPC_S_OK)
     {
- =
       ReturnError(pipe, rpc_stat, L"UuidCreate", 1, &exit_event);
+       =
 ReturnError(pipe, (DWORD)rpc_stat, L"UuidCreate", 1, &exit_event);
       =
  goto out;
     }
 
@@ -3818,7 +3815,7 @@
     rpc_stat =3D UuidToStringW(=
&pipe_uuid, &pipe_uuid_str);
     if (rpc_stat !=3D RPC_S_OK)
     {
-     =
   ReturnError(pipe, rpc_stat, L"UuidToString", 1, &exit_event);
+        R=
eturnError(pipe, (DWORD)rpc_stat, L"UuidToString", 1, &exit_event);
       =
  goto out;
     }
     swprintf(ovpn_pipe_name, _countof(ovpn_pipe_name),
=

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2355?usp=3De=
mail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Pr=
oject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I1f775940c13cf989cf8=
04bf637d4a63c3fe5aaaf
Gerrit-Change-Number: 2355
Gerrit-PatchSet: 4
Gerrit-=
Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <fran=
k@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede=
>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: =
openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--t97SA3ernUk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2355?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Cleaning up Windows error handling=
 for sign conversion<br><br>This is a mess, generally=2E Most functions ret=
urn errors<br>as DWORD, but the Reg* ones use LSTATUS which is signed=2E<br=
><br>Trying to untangle this a bit, but still requires copious<br>casting=
=2E<br><br>Change-Id: I1f775940c13cf989cf804bf637d4a63c3fe5aaaf<br>Signed-o=
ff-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2355<br>Message-Id: &lt;20261130152813=2E17724-1-ge=
rt@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel=
/20261130152813=2E17724-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Do=
ering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M include/openvpn-msg=2Eh<b=
r>M src/openvpn/error=2Ec<br>M src/openvpn/error=2Eh<br>M src/openvpn/route=
=2Ec<br>M src/openvpn/tun=2Ec<br>M src/openvpn/win32=2Ec<br>M src/openvpnse=
rv/common=2Ec<br>M src/openvpnserv/interactive=2Ec<br>8 files changed, 72 i=
nsertions(+), 94 deletions(-)<br><br></pre>
<pre style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;"><span>diff --git a/include/openvpn=
-msg=2Eh b/include/openvpn-msg=2Eh</span><br><span>index dd20f7b=2E=2E9f0c9=
ce 100644</span><br><span>--- a/include/openvpn-msg=2Eh</span><br><span>+++=
 b/include/openvpn-msg=2Eh</span><br><span>@@ -157,7 +157,7 @@</span><br><s=
pan> typedef struct</span><br><span> {</span><br><span>     message_header_=
t header;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int erro=
r_number;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    DWORD =
error_number;</span><br><span> } ack_message_t;</span><br><span> </span><br=
><span> typedef struct</span><br><span>diff --git a/src/openvpn/error=2Ec b=
/src/openvpn/error=2Ec</span><br><span>index a3f7990=2E=2E18d0b57 100644</s=
pan><br><span>--- a/src/openvpn/error=2Ec</span><br><span>+++ b/src/openvpn=
/error=2Ec</span><br><span>@@ -219,18 +219,13 @@</span><br><span>     va_en=
d(arglist);</span><br><span> }</span><br><span> </span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-#if defined(_WIN32) &amp;&amp; (defined(__GNUC__=
) || defined(__clang__))</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-#pragma GCC diagnostic push</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-</span><br><span> static const char *</spa=
n><br><span> openvpn_strerror(int err, bool crt_error, struct gc_arena *gc)=
</span><br><span> {</span><br><span> #ifdef _WIN32</span><br><span>     if =
(!crt_error)</span><br><span>     {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        return strerror_win32(err, gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return strerror_win32((DWORD)err,=
 gc);</span><br><span>     }</span><br><span> #endif</span><br><span>     r=
eturn strerror(err);</span><br><span>@@ -694,10 +689,6 @@</span><br><span> =
    }</span><br><span> }</span><br><span> </span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-#if defined(_WIN32) &amp;&amp; (defined(__GNUC__) || d=
efined(__clang__))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pr=
agma GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><s=
pan> /*</span><br><span>  * In multiclient mode, put a client-specific pref=
ix</span><br><span>  * before each message=2E</span><br><span>diff --git a/=
src/openvpn/error=2Eh b/src/openvpn/error=2Eh</span><br><span>index 0056d05=
=2E=2E91d4ffe 100644</span><br><span>--- a/src/openvpn/error=2Eh</span><br>=
<span>+++ b/src/openvpn/error=2Eh</span><br><span>@@ -406,18 +406,13 @@</sp=
an><br><span> }</span><br><span> #endif</span><br><span> </span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-#if defined(_WIN32) &amp;&amp; (defined=
(__GNUC__) || defined(__clang__))</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-#pragma GCC diagnostic push</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&qu=
ot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> static inline i=
nt</span><br><span> openvpn_errno_maybe_crt(bool *crt_error)</span><br><spa=
n> {</span><br><span>     int err =3D 0;</span><br><span> #ifdef _WIN32</sp=
an><br><span>     *crt_error =3D false;</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    err =3D GetLastError();</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    err =3D (int)GetLastError();</span><br><span>=
     if (err =3D=3D ERROR_SUCCESS)</span><br><span>     {</span><br><span> =
        /* error is likely C runtime */</span><br><span>@@ -431,10 +426,6 @=
@</span><br><span>     return err;</span><br><span> }</span><br><span> </sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(_WIN32) &amp;=
&amp; (defined(__GNUC__) || defined(__clang__))</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span> #include &quot;errlevel=2Eh&quot;</span>=
<br><span> </span><br><span> #endif /* ifndef ERROR_H */</span><br><span>di=
ff --git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec</span><br><span>in=
dex 82cb7f0=2E=2E0a1e65f 100644</span><br><span>--- a/src/openvpn/route=2Ec=
</span><br><span>+++ b/src/openvpn/route=2Ec</span><br><span>@@ -2805,7 +28=
05,7 @@</span><br><span>         ret =3D (ack=2Eerror_number =3D=3D ERROR_O=
BJECT_ALREADY_EXISTS) ? RTA_EEXIST : RTA_ERROR;</span><br><span>         if=
 (ret =3D=3D RTA_ERROR)</span><br><span>         {</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-            msg(M_WARN, &quot;ERROR: route %s =
failed using service: %s [status=3D%d if_index=3D%lu]&quot;,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            msg(M_WARN, &quot;ERRO=
R: route %s failed using service: %s [status=3D%lu if_index=3D%lu]&quot;,</=
span><br><span>                 (add ? &quot;addition&quot; : &quot;deletio=
n&quot;), strerror_win32(ack=2Eerror_number, &amp;gc),</span><br><span>    =
             ack=2Eerror_number, rt-&gt;iface=2Eindex);</span><br><span>   =
      }</span><br><span>diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=
=2Ec</span><br><span>index 65edf73=2E=2E074fe20 100644</span><br><span>--- =
a/src/openvpn/tun=2Ec</span><br><span>+++ b/src/openvpn/tun=2Ec</span><br><=
span>@@ -157,7 +157,7 @@</span><br><span> </span><br><span>     if (ack=2Ee=
rror_number !=3D NO_ERROR)</span><br><span>     {</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;TUN: %s address faile=
d using service: %s [status=3D%d if_index=3D%lu]&quot;,</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN, &quot;TUN: %s addre=
ss failed using service: %s [status=3D%lu if_index=3D%lu]&quot;,</span><br>=
<span>             (add ? &quot;adding&quot; : &quot;deleting&quot;), strer=
ror_win32(ack=2Eerror_number, &amp;gc), ack=2Eerror_number,</span><br><span=
>             addr=2Eiface=2Eindex);</span><br><span>         goto out;</sp=
an><br><span>@@ -228,7 +228,7 @@</span><br><span> </span><br><span>     if =
(ack=2Eerror_number !=3D NO_ERROR)</span><br><span>     {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;TUN: %s DNS d=
omains failed using service: %s [status=3D%d if_name=3D%s]&quot;,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN, &quot;TUN=
: %s DNS domains failed using service: %s [status=3D%lu if_name=3D%s]&quot;=
,</span><br><span>             (add ? &quot;adding&quot; : &quot;deleting&q=
uot;), strerror_win32(ack=2Eerror_number, &amp;gc), ack=2Eerror_number,</sp=
an><br><span>             dns=2Eiface=2Ename);</span><br><span>         got=
o out;</span><br><span>@@ -297,7 +297,7 @@</span><br><span> </span><br><spa=
n>     if (ack=2Eerror_number !=3D NO_ERROR)</span><br><span>     {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;TUN=
: %s %s dns failed using service: %s [status=3D%d if_name=3D%s]&quot;,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN, &quo=
t;TUN: %s %s dns failed using service: %s [status=3D%lu if_name=3D%s]&quot;=
,</span><br><span>             (add ? &quot;adding&quot; : &quot;deleting&q=
uot;), ip_proto_name, strerror_win32(ack=2Eerror_number, &amp;gc),</span><b=
r><span>             ack=2Eerror_number, dns=2Eiface=2Ename);</span><br><sp=
an>         goto out;</span><br><span>@@ -353,7 +353,7 @@</span><br><span> =
</span><br><span>     if (ack=2Eerror_number !=3D NO_ERROR)</span><br><span=
>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_=
WARN, &quot;TUN: %s WINS failed using service: %s [status=3D%d if_name=3D%s=
]&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg=
(M_WARN, &quot;TUN: %s WINS failed using service: %s [status=3D%lu if_name=
=3D%s]&quot;,</span><br><span>             (add ? &quot;adding&quot; : &quo=
t;deleting&quot;), strerror_win32(ack=2Eerror_number, &amp;gc),</span><br><=
span>             ack=2Eerror_number, wins=2Eiface=2Ename);</span><br><span=
>         goto out;</span><br><span>@@ -391,7 +391,7 @@</span><br><span> </=
span><br><span>     if (ack=2Eerror_number !=3D NO_ERROR)</span><br><span> =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_NO=
NFATAL, &quot;TUN: setting %s mtu using service failed: %s [status=3D%d if_=
index=3D%lu]&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        msg(M_NONFATAL, &quot;TUN: setting %s mtu using service failed: %s =
[status=3D%lu if_index=3D%lu]&quot;,</span><br><span>             family_na=
me, strerror_win32(ack=2Eerror_number, &amp;gc), ack=2Eerror_number,</span>=
<br><span>             mtu_msg=2Eiface=2Eindex);</span><br><span>     }</sp=
an><br><span>@@ -469,7 +469,7 @@</span><br><span> </span><br><span>     if =
(ack=2Eerror_number !=3D NO_ERROR)</span><br><span>     {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        msg(M_NONFATAL, &quot;TUN: crea=
ting %s adapter using service failed: %s [status=3D%d]&quot;,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        msg(M_NONFATAL, &quot;TUN=
: creating %s adapter using service failed: %s [status=3D%lu]&quot;,</span>=
<br><span>             print_tun_backend_driver(driver_type), strerror_win3=
2(ack=2Eerror_number, &amp;gc),</span><br><span>             ack=2Eerror_nu=
mber);</span><br><span>     }</span><br><span>@@ -5305,7 +5305,7 @@</span><=
br><span> </span><br><span>     if (ack=2Eerror_number !=3D NO_ERROR)</span=
><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    msg(M_NONFATAL, &quot;TUN: enabling dhcp using service failed: %s [stat=
us=3D%d if_index=3D%lu]&quot;,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        msg(M_NONFATAL, &quot;TUN: enabling dhcp using service f=
ailed: %s [status=3D%lu if_index=3D%lu]&quot;,</span><br><span>            =
 strerror_win32(ack=2Eerror_number, &amp;gc), ack=2Eerror_number, dhcp=2Eif=
ace=2Eindex);</span><br><span>     }</span><br><span>     else</span><br><s=
pan>@@ -5477,7 +5477,7 @@</span><br><span> </span><br><span>     else if (a=
ck=2Eerror_number !=3D NO_ERROR)</span><br><span>     {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        msg(M_WARN, &quot;Register_dns fa=
iled using service: %s [status=3D0x%x]&quot;,</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        msg(M_WARN, &quot;Register_dns failed usi=
ng service: %s [status=3D0x%lx]&quot;,</span><br><span>             strerro=
r_win32(ack=2Eerror_number, &amp;gc), ack=2Eerror_number);</span><br><span>=
     }</span><br><span> </span><br><span>diff --git a/src/openvpn/win32=2Ec=
 b/src/openvpn/win32=2Ec</span><br><span>index 2415847=2E=2Ea4ed152 100644<=
/span><br><span>--- a/src/openvpn/win32=2Ec</span><br><span>+++ b/src/openv=
pn/win32=2Ec</span><br><span>@@ -1239,7 +1239,7 @@</span><br><span>     if =
(ack=2Eerror_number !=3D NO_ERROR)</span><br><span>     {</span><br><span> =
        msg(M_WARN,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
          &quot;WFP block: %s block filters using service failed: %s [statu=
s=3D0x%x if_index=3D%lu]&quot;,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            &quot;WFP block: %s block filters using service fai=
led: %s [status=3D0x%lx if_index=3D%lu]&quot;,</span><br><span>            =
 (add ? &quot;adding&quot; : &quot;deleting&quot;), strerror_win32(ack=2Eer=
ror_number, &amp;gc), ack=2Eerror_number,</span><br><span>             data=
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
:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: I1f775940c13cf989c=
f804bf637d4a63c3fe5aaaf </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2355 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<=
div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@licht=
enheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne =
Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--t97SA3ernUk=--


--===============4124167243899842035==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4124167243899842035==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4124167243899842035==--

