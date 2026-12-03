Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6266D606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JI6Llyi8;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QuAwkaPF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QqeNfftX;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aoKhrimT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=34+gY9/ifqsjLbwNGu/RNNw619g9u/0fkfujAhoRFIc=; b=JI6Llyi8G0eicXBPOw1MMTecwn
	R5xeff0GftY19KSRuaa2VsJgQw6hHqv5F9UPnaIzZo7UezkPQE8I8mQ+fPIuY/1iDhnpYqXbke9PU
	gaLerCNs5us6wnBNlfsEUsdsyR+x2f9ZEd23DbtJ+lhCaFxZVZ7ZhzoCnM3Wp5Ti1//c=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYwnR-000000000C5-0UUA;
	Thu, 03 Dec 2026 02:43:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYwn9-000000000Bq-29iv
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 02:43:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PDEXjIiqB+6lz10X3y5XW42kepBCGDUJjE2m7Ub6AUo=; b=QuAwkaPFzp/0kVv5Z5F8pQ3Yf2
 IuNn/ZGFnAoEAxH0flEsv+nKNz+U+Ca7vH1zBDkf7zOA/7qE0U0s1ok5QqMZDR3NHaJaD3fxKfklp
 SZiAqNwdTX+XwQTDkECA3BWVR2HMmVvtIM7cpv6eY6qz2U5kJbYMLP4l5Yl5A1eUgkV4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PDEXjIiqB+6lz10X3y5XW42kepBCGDUJjE2m7Ub6AUo=; b=QqeNfftXijJ0tHqhg5KZnqhJAv
 hCcfQgytjWyKbM3QpIxi6no8AWbCj7/3AzHaynIEnmjPkwOQeU7japU0EI+iBzYTiZHkjq7IkZYHY
 VFejCSs7QofU3gm7Q0dY33Cmf0wJDywqm5+EfontJMZIdMYOBlmbofM+DqX6dy1I0gIQ=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYwn7-000000002Pp-3xHP for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 02:43:27 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so127627455e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 18:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796265799; x=1796870599; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PDEXjIiqB+6lz10X3y5XW42kepBCGDUJjE2m7Ub6AUo=;
 b=aoKhrimTA6SMIHGw3nMKt3e9jrY44PXO8PTMe1H+mKRh07hiy7uxSSgT3IZfxvJiN5
 rE7o/en8YlmBq/LE38fgtvbTm4W1bjMZoe5sUrGVFvWPSXyhYX5kD8tehc6CW2NEGLKv
 sKxvtcuo4p/lcPXqktCYJrf9mFV3n/j8JSN83x5gcr/DClXCgafHIaHmseOso7NaNNv9
 w4hqv5DA40uTqMIN44C3BzFJq9FPyvOQGvfwyh2HzlUH8a/4+bIzqi+1MNJK69HuTXg9
 TYtzQ5+n6wixqXtVKrSaqAN9ZGknMNNmFJdIHeagxf0WUcDgE3fu5yHlLJBx6HBYXxWb
 0hvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796265799; x=1796870599;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PDEXjIiqB+6lz10X3y5XW42kepBCGDUJjE2m7Ub6AUo=;
 b=OpAI2L2SRnsXVHp0CZGC+zYNwUqwPB+cHyWjXq3wBJgKCX//8qTFKo8YTcc9pYqjbb
 OUBta8bSOJtizZh30pqdEZHJipKBBThjuk7rnZxlZyWHMY/FMnviS4b0PdtkDxrJ7iwS
 Ja1wRmmcICrPfeUWzXLCo5Gv2EKrXJFTWv78Qs9vibnxxPdnGNyCkOQUrK2tDeECc87V
 vuLOZQJlkmT9ZK+7W3GK1+BisNw/faxn6T0zDiskUeu3eADFbIMvVjoXkfxcmLkbZhCe
 +F4OQ9CTiMp6dMXjhSLmESXRYwFRukkIBOcQtA0GYsoA06uuphVVaZ9CJ3y9ZPvtYpOL
 rLig==
X-Gm-Message-State: APuU4Z8LcuxpdFtZxGSBUumcN9JsQErqaKxzQH+dNUQb9iZCMEWC2pQC
 1wSsxhpkVt4f+n9Uto/KsVusB5nUcYxSI8SQyFJxzBeE5GirOnUeCRG/3j2GnfsXMmATpBBRP8o
 NjBEHzCx//Ta/q17bdpTVgLMyobioNIXQPILyOBPYlQK5PEZCvRG8csV0PYKoq86TN76TbER+xy
 KVlOx/6g==
X-Gm-Gg: AZFdTZcHAFWureAfWXsVvVBD0eIrMfenpTr/E8vBEDeBnF/2FKCPpOTwBEDReHhxf1q
 JNhKrJ4gh16QgPdCeeSJXtrWF/fmegDJJhWm90o/I9hWFP/yGzlruki3DTKGvWXy79MCMaJ00rM
 MXXrXTL/rPRkLe7mAqZQQSWkOheELnETY2KDTB8+OpbV40gCiicFzc7MBITz75Gu5cufSAYQJRQ
 texHK7zBdkB+7PZl0tlga2TUHCP5nad74o9NN06/hKY53jpSh7Tzmbkv/NIyAJ5v0VFcYRcx+pe
 3g+e+BnXEHxqbmUPcH2mUZAv4Jken/eWFW1bL+E6GO/0SoCCaJyLhFGFHC8CsIdMYYeU1tJ40Yj
 PdsUjtx/bKhN7+h8xDyfM83iOf5Ba94mENakCkRJR/4ns8AFMhIrj4LO/SBtmcT3+kzs+ktYZzE
 WQhRWLlakWl7di8XALe7+qTtg6oTxtB68gWlHeR1QD0TKShkB4FzS1l1m9xK2UiXiGlzW8nndCu
 qztxWLhKeqp59dekY+CxbPXNIDbg6F6PsGR8EbdYmR5aTSpflhkNjRVZ3mDvoS1aaDVBpcWgbuI
 xrF0+3lJ2yWTI8IOLJJsEFvDMxBMXg+gi5MwLZBTD8QsrWK8CRWAO40pVRZDzqZ1wRbP1yzf9bU
 Y+LPFyOTkJzwwoXguB5hyiGyrZdNvCWlriVauJLZ6PkMGKqNoGK1FD6OHdL2dkOhT4/K2rX8M+L
 znBLozKXtuf5U43iYBLtY4lT9JapypyGRIChw=
X-Received: by 2002:a05:600c:4fd6:b0:4bb:aa4f:c027 with SMTP id
 5b1f17b1804b1-4bbca9a47f9mr189798365e9.0.1796265799206; 
 Wed, 02 Dec 2026 18:43:19 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00a30absm34070715e9.10.2026.12.02.18.43.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 18:43:18 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 02:43:18 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I06302e82cdc7c98503430500daa4ec95f5ce961f
X-Gerrit-Change-Number: 2399
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2399?usp=email>
X-Gerrit-Commit: b984b4812d78b1708ef1fd432eda15e02bf83415
References: <gerrit.1796265794000.I06302e82cdc7c98503430500daa4ec95f5ce961f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjY1Nzk0MDAwLkkwNjMwMmU4MmNkYzdjOTg1MDM0MzA1MDBkYWE0ZWM5NWY1Y2U5NjFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <eabe40547e97f32d3bcb57b4143024b4b89e36ce-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYwn7-000000002Pp-3xHP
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
Content-Type: multipart/mixed; boundary="===============8792282655194743475=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8792282655194743475==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="JmkLNUty1q0="; charset=UTF-8

--JmkLNUty1q0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2399?usp=3Demail

to review the following change=2E
=


Change subject: manage: stop polling the listen socket while a client is =
connected
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

m=
anage: stop polling the listen socket while a client is connected

In serve=
r mode the management listen socket stays in the persistent
event set after=
 a client is accepted=2E A second connection queued on it
keeps it readable=
, so every event wait returns immediately for the
management, management_io=
() finds nothing to do on the client socket,
and the server spins at 100% C=
PU while timers starve=2E

Remove sd_top from the event set on accept; it i=
s re-added when the
state goes back to MS_LISTEN=2E Reset the cached state =
on removal, so the
next update registers the right socket even after an acc=
ept or close in
a standalone management loop, and skip the removal when not=
hing is
registered=2E

Trac: #681
GitHub: closes OpenVPN/openvpn#1167
Chang=
e-Id: I06302e82cdc7c98503430500daa4ec95f5ce961f
Signed-off-by: Gianmarco De=
 Gregori <gianmarco@mandelbit=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mai=
lbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2212
Mes=
sage-Id: <20261130190054=2E7645-1-gert@greenie=2Emuc=2Ede>
URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42243=2Eht=
ml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
(cherry picked fro=
m commit 7d545017e5b48a47affd22663958db93c69569d2)
---
M src/openvpn/manage=
=2Ec
M src/openvpn/multi=2Ec
2 files changed, 16 insertions(+), 5 deletions=
(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/9=
9/2399/1

diff --git a/src/openvpn/manage=2Ec b/src/openvpn/manage=2Ec
inde=
x 75431a0=2E=2Eb032963 100644
--- a/src/openvpn/manage=2Ec
+++ b/src/openvp=
n/manage=2Ec
@@ -343,6 +343,17 @@
 #endif
 }
 
+#ifndef _WIN32
+static void=

+man_delete_event(struct management *man, const socket_descriptor_t sd)
+{=

+    if (man->persist=2Ecallback=2Edelete_event)
+    {
+        (*man->pe=
rsist=2Ecallback=2Edelete_event)(man->persist=2Ecallback=2Earg, sd);
+    }=

+}
+#endif
+
 static void
 man_close_socket(struct management *man, const =
socket_descriptor_t sd)
 {
@@ -351,10 +362,7 @@
      * Windows doesn't nee=
d this because the ne32 event is permanently
      * enabled at struct mana=
gement scope=2E
      */
-    if (man->persist=2Ecallback=2Edelete_event)
-=
    {
-        (*man->persist=2Ecallback=2Edelete_event)(man->persist=2Ecal=
lback=2Earg, sd);
-    }
+    man_delete_event(man, sd);
 #endif
     openv=
pn_close_socket(sd);
 }
@@ -2075,6 +2083,8 @@
         {
 #ifdef _WIN32
   =
          man_stop_ne32(man);
+#else
+            man_delete_event(man, man=
->connection=2Esd_top);
 #endif
         }
 
diff --git a/src/openvpn/multi=
=2Ec b/src/openvpn/multi=2Ec
index c71bcc1=2E=2E16cb438 100644
--- a/src/op=
envpn/multi=2Ec
+++ b/src/openvpn/multi=2Ec
@@ -4048,9 +4048,10 @@
 managem=
ent_delete_event(void *arg, event_t event)
 {
     struct multi_context *m =
=3D (struct multi_context *)arg;
-    if (m->multi_io)
+    if (m->multi_io=
 && m->multi_io->management_persist_flags)
     {
         multi_tcp_delete=
_event(m->multi_io, event);
+        m->multi_io->management_persist_flags =
=3D 0;
     }
 }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2399?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: newchange
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E7
Gerrit-Ch=
ange-Id: I06302e82cdc7c98503430500daa4ec95f5ce961f
Gerrit-Change-Number: 23=
99
Gerrit-PatchSet: 1
Gerrit-Owner: Gianmarco De Gregori <gianmarco@mandelb=
it=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--JmkLNUty1q0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Gianmarco De Gregori would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2399?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">manage: stop polling the listen socket while a client i=
s connected<br><br>In server mode the management listen socket stays in the=
 persistent<br>event set after a client is accepted=2E A second connection =
queued on it<br>keeps it readable, so every event wait returns immediately =
for the<br>management, management_io() finds nothing to do on the client so=
cket,<br>and the server spins at 100% CPU while timers starve=2E<br><br>Rem=
ove sd_top from the event set on accept; it is re-added when the<br>state g=
oes back to MS_LISTEN=2E Reset the cached state on removal, so the<br>next =
update registers the right socket even after an accept or close in<br>a sta=
ndalone management loop, and skip the removal when nothing is<br>registered=
=2E<br><br>Trac: #681<br>GitHub: closes OpenVPN/openvpn#1167<br>Change-Id: =
I06302e82cdc7c98503430500daa4ec95f5ce961f<br>Signed-off-by: Gianmarco De Gr=
egori &lt;gianmarco@mandelbit=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;ra=
zvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2212<br>Message-Id: &lt;20261130190054=2E7645-1-gert@greenie=2Emuc=
=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Eso=
urceforge=2Enet/msg42243=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@gre=
enie=2Emuc=2Ede&gt;<br>(cherry picked from commit 7d545017e5b48a47affd22663=
958db93c69569d2)<br>---<br>M src/openvpn/manage=2Ec<br>M src/openvpn/multi=
=2Ec<br>2 files changed, 16 insertions(+), 5 deletions(-)<br><br></pre><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/=
99/2399/1</pre><pre style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;"><span>diff --git a/src/openvpn/manage=2Ec b/src/openvpn/manage=
=2Ec</span><br><span>index 75431a0=2E=2Eb032963 100644</span><br><span>--- =
a/src/openvpn/manage=2Ec</span><br><span>+++ b/src/openvpn/manage=2Ec</span=
><br><span>@@ -343,6 +343,17 @@</span><br><span> #endif</span><br><span> }<=
/span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#i=
fndef _WIN32</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+man_delete_even=
t(struct management *man, const socket_descriptor_t sd)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    if (man-&gt;persist=2Ecallback=2Edelete_event)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        (*man-&gt;persist=2Ecallback=2Ed=
elete_event)(man-&gt;persist=2Ecallback=2Earg, sd);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span> static void</span><br><span> man_close_socket(struct management *man=
, const socket_descriptor_t sd)</span><br><span> {</span><br><span>@@ -351,=
10 +362,7 @@</span><br><span>      * Windows doesn&#39;t need this because =
the ne32 event is permanently</span><br><span>      * enabled at struct man=
agement scope=2E</span><br><span>      */</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    if (man-&gt;persist=2Ecallback=2Edelete_event)</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        (*man-&gt;persist=2Ecallback=2Edel=
ete_event)(man-&gt;persist=2Ecallback=2Earg, sd);</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    man_delete_event(man, sd);</span><br><span> #endif</span>=
<br><span>     openvpn_close_socket(sd);</span><br><span> }</span><br><span=
>@@ -2075,6 +2083,8 @@</span><br><span>         {</span><br><span> #ifdef _=
WIN32</span><br><span>             man_stop_ne32(man);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            man_delete_event(man, man-&gt;connection=
=2Esd_top);</span><br><span> #endif</span><br><span>         }</span><br><s=
pan> </span><br><span>diff --git a/src/openvpn/multi=2Ec b/src/openvpn/mult=
i=2Ec</span><br><span>index c71bcc1=2E=2E16cb438 100644</span><br><span>---=
 a/src/openvpn/multi=2Ec</span><br><span>+++ b/src/openvpn/multi=2Ec</span>=
<br><span>@@ -4048,9 +4048,10 @@</span><br><span> management_delete_event(v=
oid *arg, event_t event)</span><br><span> {</span><br><span>     struct mul=
ti_context *m =3D (struct multi_context *)arg;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    if (m-&gt;multi_io)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    if (m-&gt;multi_io &amp;&amp; m-&gt;multi_=
io-&gt;management_persist_flags)</span><br><span>     {</span><br><span>   =
      multi_tcp_delete_event(m-&gt;multi_io, event);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        m-&gt;multi_io-&gt;management_per=
sist_flags =3D 0;</span><br><span>     }</span><br><span> }</span><br></pre=
><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/23=
99?usp=3Demail">change 2399</a>=2E To unsubscribe, or for help writing mail=
 filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Emai=
lMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eor=
g/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2399?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Cha=
nge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newcha=
nge </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div=
 style=3D"display:none"> Gerrit-Branch: release/2=2E7 </div>
<div style=3D"=
display:none"> Gerrit-Change-Id: I06302e82cdc7c98503430500daa4ec95f5ce961f =
</div>
<div style=3D"display:none"> Gerrit-Change-Number: 2399 </div>
<div =
style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:non=
e"> Gerrit-Owner: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>

</body></html>
--JmkLNUty1q0=--


--===============8792282655194743475==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8792282655194743475==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8792282655194743475==--

