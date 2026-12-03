Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F19606A32C
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dorKw6p2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bqcSttwU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZsxdsMxZ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XjrCHGRA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RJixJ3kEd/OheJa8GbOO67sQwWw9F7+svv2wPTkZpAc=; b=dorKw6p2N+h/ug245tQ3r2ImzM
	qUXu5mD7kK7FalhEH3i2tStdpSEjnGlirTK/pcLWb6D0IdwnxTxTWVl59cnc81hvpTGXIQOiCmY4T
	n0YWTTVdRHuq7w26A7D/lSk4I/qYfS2mXYky7U/FSzubV6BZmI36x13OKjChIB1wY9kI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYx1G-000000000xF-02KP;
	Thu, 03 Dec 2026 02:58:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYx16-000000000wu-0NjC
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 02:57:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FXUtTtgxYAZwAmtKH9/55wCSRTWYERYUDM7CESWe8dU=; b=bqcSttwU7RVgaP9VrT6oKRHI7a
 9heX5hklehjUZ8lOSYomtIR6CvfkGEiYLnqM03VGVlBbLeA+kRRuSw5LT0QtlmmdQ7HlJ/gL/Rl95
 R7o0XIpvenCU1z0ouE/k0Som6NCPhTHjSLhWQe4EBcwU8oX56RYyAmj3zEvxMNuyJYb8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FXUtTtgxYAZwAmtKH9/55wCSRTWYERYUDM7CESWe8dU=; b=ZsxdsMxZ8wH0PJLNClPeancmaD
 YJ/uVxf4IPKkKkXTeyPOfunKPy54zWMGk2KJZbHADZtxgJF0tQm7K2DdqDh6CL2e7dG7HzotLGWrF
 8cdm6CF7PnneFczhxtaErAzJAkpbVdWF36sU5bcIGu8Viy+ePm3l52FlMwQ4hbYiAJ18=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYx14-000000002hU-3oq8 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 02:57:51 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4a358881793so7369155f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 18:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796266664; x=1796871464; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FXUtTtgxYAZwAmtKH9/55wCSRTWYERYUDM7CESWe8dU=;
 b=XjrCHGRAQNJA54sEGPgBkzWJzdsXAl+pBn3Rk7QnFeiP8RKtVCoDgYuJsF9A7sDN5d
 WW6Q4X0ZGUGGcBNyY6XsAihz1jv5B71iBqxRJrNbTf7W6V4oEsjkemjNdP8u5SFcSFzw
 5s+GwTX0VMDvadEgxLis8Q7m/Xba+L6LUBaZVzViF6V+TYiMvsZqlaIRooUiJwEKFjjz
 fw7slm9Q+5GFRIryFMOJt2F67+xObWiL58MucChDZoLAQSrIxc0hsTnvKMKPqskoi/1y
 ffbcVySZgB07micajxJMgLQRGG9mABwPAkAdtoo30QNeh2mR+9QLV7r69UDRQS2rZ5Dj
 Muow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796266664; x=1796871464;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=FXUtTtgxYAZwAmtKH9/55wCSRTWYERYUDM7CESWe8dU=;
 b=gQ15/Na4eFh/tDMGGjq1Di1nsDNeHhx8xFvqMgPuQFBc/gADig857yTee474GRzLSp
 Lot7wp0uz/MwohL3OuaAFlDEoScl6DrDzVZ8eqQMRmVW+kQM/zdsUHEpV6G8DdWO24dK
 lsYiEmllTBL/h+AvliMOZGVdsEOv/JsO8Pk0jfLUllTlKignLcFOz8WpNtxFU7J3RI/l
 cVcyuuzjChticgbA2DWg7aZGapQXL+xQUVEAV1ipZHunDYyWrA3Ir06jlulTcdQKyXUZ
 VIX5ISHxpOoHezVPpeOKrX7vTWZ7SEzrrYKt23lw6fQFj18R/WU80PHAi7AV1iGjCLKC
 eGjw==
X-Gm-Message-State: APuU4Z//AZ5u6gz1oMwvvhr6gCjzevzNkLIGy0vUytT6XSr34lt3SeX0
 59P7VPi3rDoCdsndS7f3/HvbzTBYqMRMeIyl9P25Sw035DBKh/Skv5+0JcS07p8P1S3TbKcdCBy
 mpGyNtHdFykgu0cYb+On+0gAOkeyEeo/4/ZjdNeTPI9vLNx5x6cginuKhak5iiclAk/2r8VsS1b
 1dV44TDQ==
X-Gm-Gg: AZFdTZfkbyt1aLNFHCbqUzQXMH+9Cv5FZcnstNnbMQ239wr1QYFU3kEYmYe6OjyXRIG
 CCyBlep7zR5FM/drn+UVTNm3V/YzpFr++ZB51IbhrDEUr/grqZcxw6vOu6+mEhaBpJrTTH+ylo7
 DVXura563hZcodzg+bgNef+2Zz3pX2Ah+oXXYSzZscKdIXMQpLbB4RIltRVGGRc5Gr+Vbh1xntn
 egoaGtsDwTbOvgCJWheLrRC47ApuiHEDwrmNAbW2ckjnvBynUIijJ8B8MQGEMRX6kI1AuK6++Z/
 2AnhS74dy1B9Xzrk+kYBfhJPwVHoPLu/aYW0N12n1QtaReL58kVqxeo34BJp+YMe+4+0hLz3oGr
 glFc9Fbw9GEAsn8yYeFSJqRQ73c1J+IzSVVDL4/kvSdmkAxkcwU1yUYPoSrMj8hF5ks/AnvtK0C
 5EFh3JPUFrc1CYqlTJN2PKbb9OzTO5qAuLohneeQl8oCTB93lZnVzl5bERY6HqL9TdmSZxOCYeP
 e17QnjeR3JT14n4wofgu+klwqgJMtyAqTIPVurCw6buSFHyulutVltyhGuAXNW5MKN5Qmhkon9U
 c+4edHwR2qFl35lX2cpXXi9dowH7UnZcv9Y7IGKYne4dWeTZtdmW0QcYCfilstXuWaF4KhBL+xU
 uQlpDO5dUHRhf7QmhcOZeHYWoy00n4aVN/GTOPabXmHzkRiGhLTxyFn/ykMnoKLAI4KEVs1H7AB
 XVfgokqLqQQN77BQ==
X-Received: by 2002:a05:6000:2386:b0:4b7:6dcb:e90c with SMTP id
 ffacd0b85a97d-4b76dcbead5mr56447695f8f.17.1796266664181; 
 Wed, 02 Dec 2026 18:57:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a680355sm67375673f8f.27.2026.12.02.18.57.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 18:57:43 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 02:57:41 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I06302e82cdc7c98503430500daa4ec95f5ce961f
X-Gerrit-Change-Number: 2399
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2399?usp=email>
X-Gerrit-Commit: 2e7bd0bdb5bcc65fd584469656800ab09544e5bf
In-Reply-To: <gerrit.1796265794000.I06302e82cdc7c98503430500daa4ec95f5ce961f@gerrit.openvpn.net>
References: <gerrit.1796265794000.I06302e82cdc7c98503430500daa4ec95f5ce961f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjY1Nzk0MDAwLkkwNjMwMmU4MmNkYzdjOTg1MDM0MzA1MDBkYWE0ZWM5NWY1Y2U5NjFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <71d52cb412070521a6079ca0d72fd25a545eb9eb-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYx14-000000002hU-3oq8
Subject: [Openvpn-devel] [S] Change in openvpn[release/2.7]: manage: stop
 polling the listen socket while a client is connected
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gianmarco De Gregori \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gianmarco@mandelbit.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gianmarco De Gregori \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0513222023694481476=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0513222023694481476==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6vfEedyEhto="; charset=UTF-8

--6vfEedyEhto=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2399?usp=3Demail

to look at the new patch set (#=
2)=2E


Change subject: manage: stop polling the listen socket while a clie=
nt is connected
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

manage: stop polling the listen socket while a client is connected

In=
 server mode the management listen socket stays in the persistent
event set=
 after a client is accepted=2E A second connection queued on it
keeps it re=
adable, so every event wait returns immediately for the
management, managem=
ent_io() finds nothing to do on the client socket,
and the server spins at =
100% CPU while timers starve=2E

Remove sd_top from the event set on accept=
; it is re-added when the
state goes back to MS_LISTEN=2E Reset the cached =
state on removal, so the
next update registers the right socket even after =
an accept or close in
a standalone management loop, and skip the removal wh=
en nothing is
registered=2E

Trac: #681
GitHub: closes OpenVPN/openvpn#1167=

Change-Id: I06302e82cdc7c98503430500daa4ec95f5ce961f
Signed-off-by: Gianma=
rco De Gregori <gianmarco@mandelbit=2Ecom>
---
M src/openvpn/manage=2Ec
M s=
rc/openvpn/multi=2Ec
2 files changed, 16 insertions(+), 5 deletions(-)


  =
git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/99/2399/2
=

diff --git a/src/openvpn/manage=2Ec b/src/openvpn/manage=2Ec
index 75431a0=
=2E=2Eb032963 100644
--- a/src/openvpn/manage=2Ec
+++ b/src/openvpn/manage=
=2Ec
@@ -343,6 +343,17 @@
 #endif
 }
 
+#ifndef _WIN32
+static void
+man_de=
lete_event(struct management *man, const socket_descriptor_t sd)
+{
+    if=
 (man->persist=2Ecallback=2Edelete_event)
+    {
+        (*man->persist=2E=
callback=2Edelete_event)(man->persist=2Ecallback=2Earg, sd);
+    }
+}
+#en=
dif
+
 static void
 man_close_socket(struct management *man, const socket_d=
escriptor_t sd)
 {
@@ -351,10 +362,7 @@
      * Windows doesn't need this b=
ecause the ne32 event is permanently
      * enabled at struct management s=
cope=2E
      */
-    if (man->persist=2Ecallback=2Edelete_event)
-    {
- =
       (*man->persist=2Ecallback=2Edelete_event)(man->persist=2Ecallback=2E=
arg, sd);
-    }
+    man_delete_event(man, sd);
 #endif
     openvpn_close=
_socket(sd);
 }
@@ -2075,6 +2083,8 @@
         {
 #ifdef _WIN32
           =
  man_stop_ne32(man);
+#else
+            man_delete_event(man, man->connec=
tion=2Esd_top);
 #endif
         }
 
diff --git a/src/openvpn/multi=2Ec b/s=
rc/openvpn/multi=2Ec
index c71bcc1=2E=2E16cb438 100644
--- a/src/openvpn/mu=
lti=2Ec
+++ b/src/openvpn/multi=2Ec
@@ -4048,9 +4048,10 @@
 management_dele=
te_event(void *arg, event_t event)
 {
     struct multi_context *m =3D (str=
uct multi_context *)arg;
-    if (m->multi_io)
+    if (m->multi_io && m->m=
ulti_io->management_persist_flags)
     {
         multi_tcp_delete_event(m=
->multi_io, event);
+        m->multi_io->management_persist_flags =3D 0;
 =
    }
 }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
399?usp=3Demail
To unsubscribe, or for help writing mail filters, visit htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpa=
tchset
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E7
Gerrit-Change-I=
d: I06302e82cdc7c98503430500daa4ec95f5ce961f
Gerrit-Change-Number: 2399
Ger=
rit-PatchSet: 2
Gerrit-Owner: Gianmarco De Gregori <gianmarco@mandelbit=2Ec=
om>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: o=
penvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>

--6vfEedyEhto=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Gianmarco De Gregori <strong>=
uploaded patch set #2</strong> to this change=2E</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2399?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">manage: stop polling the listen socket while a client is connecte=
d<br><br>In server mode the management listen socket stays in the persisten=
t<br>event set after a client is accepted=2E A second connection queued on =
it<br>keeps it readable, so every event wait returns immediately for the<br=
>management, management_io() finds nothing to do on the client socket,<br>a=
nd the server spins at 100% CPU while timers starve=2E<br><br>Remove sd_top=
 from the event set on accept; it is re-added when the<br>state goes back t=
o MS_LISTEN=2E Reset the cached state on removal, so the<br>next update reg=
isters the right socket even after an accept or close in<br>a standalone ma=
nagement loop, and skip the removal when nothing is<br>registered=2E<br><br=
>Trac: #681<br>GitHub: closes OpenVPN/openvpn#1167<br>Change-Id: I06302e82c=
dc7c98503430500daa4ec95f5ce961f<br>Signed-off-by: Gianmarco De Gregori &lt;=
gianmarco@mandelbit=2Ecom&gt;<br>---<br>M src/openvpn/manage=2Ec<br>M src/o=
penvpn/multi=2Ec<br>2 files changed, 16 insertions(+), 5 deletions(-)<br><b=
r></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; wh=
ite-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn r=
efs/changes/99/2399/2</pre><pre style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;"><span>diff --git a/src/openvpn/manage=2Ec b/src/ope=
nvpn/manage=2Ec</span><br><span>index 75431a0=2E=2Eb032963 100644</span><br=
><span>--- a/src/openvpn/manage=2Ec</span><br><span>+++ b/src/openvpn/manag=
e=2Ec</span><br><span>@@ -343,6 +343,17 @@</span><br><span> #endif</span><b=
r><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#ifndef _WIN32</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+man_=
delete_event(struct management *man, const socket_descriptor_t sd)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    if (man-&gt;persist=2Ecallback=2Edelete_ev=
ent)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        (*man-&gt;persist=2Ec=
allback=2Edelete_event)(man-&gt;persist=2Ecallback=2Earg, sd);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span> static void</span><br><span> man_close_socket(struct manage=
ment *man, const socket_descriptor_t sd)</span><br><span> {</span><br><span=
>@@ -351,10 +362,7 @@</span><br><span>      * Windows doesn&#39;t need this=
 because the ne32 event is permanently</span><br><span>      * enabled at s=
truct management scope=2E</span><br><span>      */</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    if (man-&gt;persist=2Ecallback=2Edelete_ev=
ent)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        (*man-&gt;persist=2Ecallb=
ack=2Edelete_event)(man-&gt;persist=2Ecallback=2Earg, sd);</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    man_delete_event(man, sd);</span><br><span> #end=
if</span><br><span>     openvpn_close_socket(sd);</span><br><span> }</span>=
<br><span>@@ -2075,6 +2083,8 @@</span><br><span>         {</span><br><span>=
 #ifdef _WIN32</span><br><span>             man_stop_ne32(man);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            man_delete_event(man, man-&gt;con=
nection=2Esd_top);</span><br><span> #endif</span><br><span>         }</span=
><br><span> </span><br><span>diff --git a/src/openvpn/multi=2Ec b/src/openv=
pn/multi=2Ec</span><br><span>index c71bcc1=2E=2E16cb438 100644</span><br><s=
pan>--- a/src/openvpn/multi=2Ec</span><br><span>+++ b/src/openvpn/multi=2Ec=
</span><br><span>@@ -4048,9 +4048,10 @@</span><br><span> management_delete_=
event(void *arg, event_t event)</span><br><span> {</span><br><span>     str=
uct multi_context *m =3D (struct multi_context *)arg;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    if (m-&gt;multi_io)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    if (m-&gt;multi_io &amp;&amp; m-&gt=
;multi_io-&gt;management_persist_flags)</span><br><span>     {</span><br><s=
pan>         multi_tcp_delete_event(m-&gt;multi_io, event);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        m-&gt;multi_io-&gt;manageme=
nt_persist_flags =3D 0;</span><br><span>     }</span><br><span> }</span><br=
></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2399?usp=3Demail">change 2399</a>=2E To unsubscribe, or for help writin=
g mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eor=
g/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schem=
a=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2399?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </d=
iv>
<div style=3D"display:none"> Gerrit-Branch: release/2=2E7 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Id: I06302e82cdc7c98503430500daa4ec95f=
5ce961f </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2399 </di=
v>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>

</body></html>
--6vfEedyEhto=--


--===============0513222023694481476==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0513222023694481476==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0513222023694481476==--

