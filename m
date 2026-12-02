Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EC6606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SVSb9FxA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GWEillD1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BmBCGKnx;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=UOUO6vju
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uI+fPMEbaWzNW4anOKWiGm3Zs8QWxs7n5/VirSIdIXo=; b=SVSb9FxArTGnrLCJd1eiJcApUz
	+ePwnP7c49we14bOxeaOW0K3tJM3V6nx0Z0mv+2rthU2UrSrT4kwkp39tNwi8x0nGaPVny3i00y5G
	y3zHhVeGCU2GJxmu4P6SMn6F/lXlfGp5y4qOf/8nyqrFEs7ilfTnZXP8LXnEzjckXq4U=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYiyM-000000004yg-3Hmz;
	Wed, 02 Dec 2026 11:58:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYiyL-000000004ya-1sYF
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:58:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vrtXPKGa0HWGxcR5gBJqtF09C6rBdoYU409QTGBXchY=; b=GWEillD1rTxpIgb+WlSobjVKyQ
 1pAC+jz3rgJmr8Lg/DdctACrfUD4xM4q074AU9m/ZP2g+gznJhQ6gftPTo5gyg4O0IQffUbWC6eUe
 DwW1GvP5eI+dOWElZHu6bKxLullGG/bfwa9JatnTUj97pwwTshC9dHcX6y9T5ArgExwE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vrtXPKGa0HWGxcR5gBJqtF09C6rBdoYU409QTGBXchY=; b=BmBCGKnxPP1MVtv9cqbVJKYU36
 KsJJyw2iXvtT0tYC373AcFvHQ3912JDplq/VieYM8JBxiUz/MYS28Hx0DCDb5w3ap7cg7W7G3g7RT
 tASWneKfmalTtRQOZ3IyG9DahxcGVArPciiaXRwF5HEIS/BglfUY0oCVGoQnN6vCj5y0=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYiyH-000000002dY-26U2 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:58:05 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so100630835e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 03:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796212675; x=1796817475; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vrtXPKGa0HWGxcR5gBJqtF09C6rBdoYU409QTGBXchY=;
 b=UOUO6vjuWxsEHgZ5w5PUfEwSZCVNiJtYdhfSRp5cHImuEhf+U1b9sps3Mvln43EGbA
 6H+ClQx+0rt8l0VBoW6xX7LIjpHvrtF2m0QWkYhBtnvWorKlnaNqgqT/oHo1Li3loa2j
 YJUadeQqXfyRIOaHwx06JCSCkj9JCrz2HjqbF564/C/yKWkiKghYgXVJJpE4wMspbiFP
 SjIxprQzsxRh7B0hGvF54TYEuvjxON4T7TGwmQIeeihh53D1eCheWqUYZZiiFRLJxwtc
 XtziSdZ9hIQGPXlx8q6nsnWi/1cK9/8YwiYp9Xj2wA1o2ugPibEAzfjGbQZzLdn9RVAy
 nQcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796212675; x=1796817475;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=vrtXPKGa0HWGxcR5gBJqtF09C6rBdoYU409QTGBXchY=;
 b=jhZfBI7LwxUdAbaRnJDabY8nObv7rQAQsasGAJcRRebBlCKWTBie00ld6hHXsSko0V
 /0nPe8BF8OkzHFXBEwP8yE54qnFg8tyLEOsy6UgHfGyHsj5PtESIrGjRKuG+T+ZPkg4g
 8hW1bXX7p0URsUGuFQgDxm5aNQgdpwU20fcYS5Jz8S9LOsi+XvecRM0OoSZjTqs1Y4Lq
 FBvMLBleKQmAG7OEdlrBdijwI8Fq0qyy++AJzkbBfK6AvocWQHOqspdvEYEj31nwpzQy
 eWmUPBD1Kj8/ba+rJf8wALaeReZzzBZcmqnxGcDpA8jc6/4xI91+JxYhiwDY0GgQtsQM
 ahrw==
X-Forwarded-Encrypted: i=1;
 AL+hErG4fiFYW0fToZx/rkr8EER1Kw9WcPBntNVYesTuMRwS4859RiEBciCXHxYkkLMpzUTvBnNhf3Kpmw055eqj@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8yiAw5Tch5QOybTI64GIPYQdQ+NieoDAd+2XR8vRiYrTqnKBEY
 x1xZTHvsVxBOXptj5PNU+VTPU0h82yKIQvKfZx5wuxiTojlSj1z4h5VMCsIr3rDAZQhyBWXkhDM
 BGBZyreQrTDaewMs8pWIZ3RxUNTrIPwZWMH7dvpA094ePkJXQoXWo8LvcMwkJrgentIq+
X-Gm-Gg: AZFdTZcrqTA/uaaB6XdbhZXMeGog8yChVX5Ab2ysAPhz5DJ5w3yOzlkY4qYzpnlOVZz
 DHWGeZGyEGfCGM6sdD750m67mtJ5Aubdmfn7Wn25nYF/yhCRy0FuGMuQrOAXpH98A1D2krP+3ty
 S/mksUC+JJ4sOK7tkUWngiu7hfqwL3RCDNUpvxZA44NR6GE6wjUG9TQf3vhrhmQBSjnRc/eocjk
 AW4U2e5pnrb21xzUYTeiQ7qVOq3kjPjSRYVpAm/ES7PmUI2lnEI9lhry9gYVz13pjLbUL/ndQUn
 zYpLhYAKSzlXq27j5JvotpHi5jtiEK0hMz9y5+U51Y8EqJ+hnK1+pwu66wXH5bnAhm7RYjZx/XE
 dy6tvfsflrr6rBXW0gwGe2TStGYL1psmbuxX9qcdtWb4mxfOxIdp51CA93Yg23mrg5Q5OJdHCu8
 2QREK5mORA3lqTxfZTzg3r6GX8Q3OHN1ZXXDvE3yZF2TPJSHNwY8ZjyAdUALJrFk3T5TQHtgr94
 3S7ClFTw+T4YxuNjIVlSaQQ1nNcIqhkfR6qpPoTOX3GKuILTjk3GUz2Ozb3kV0lAiw5RgouuyyP
 YzPN3muboGH2SGDh3+2O+vRs5F6LjqEPwNj0D/wYchUpIFArnew8q2lncBxzC66f7iA00UjrqYF
 IzvpV8XGL0xId8YeWNJdu5vFtMB3uALCpXtq+SZ1VIA18cHPg5XLO+oCTbzVhu47v1y/IvFjkZN
 UBilb/w8EcdHNMEQ==
X-Received: by 2002:a05:600c:3ba5:b0:4b0:a307:46f8 with SMTP id
 5b1f17b1804b1-4bb8880f29bmr871603305e9.10.1796212674767; 
 Wed, 02 Dec 2026 03:57:54 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b216esm1156279375e9.12.2026.12.02.03.57.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:57:54 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 11:57:54 +0000
To: Gianmarco De Gregori <gianmarco@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I06302e82cdc7c98503430500daa4ec95f5ce961f
X-Gerrit-Change-Number: 2212
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2212?usp=email>
X-Gerrit-Commit: 7d545017e5b48a47affd22663958db93c69569d2
In-Reply-To: <gerrit.1794924454000.I06302e82cdc7c98503430500daa4ec95f5ce961f@gerrit.openvpn.net>
References: <gerrit.1794924454000.I06302e82cdc7c98503430500daa4ec95f5ce961f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTI0NDU0MDAwLkkwNjMwMmU4MmNkYzdjOTg1MDM0MzA1MDBkYWE0ZWM5NWY1Y2U5NjFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <230457908a10bddaadc23bdbc12f6505e2edf017-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYiyH-000000002dY-26U2
Subject: [Openvpn-devel] [S] Change in openvpn[master]: manage: stop polling
 the listen socket while a client is connected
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 gianmarco@mandelbit.com, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6358932709937766970=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6358932709937766970==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="HFGz/+7pJwU="; charset=UTF-8

--HFGz/+7pJwU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2212?usp=3Demail )

Change subject: manage: stop polling the li=
sten socket while a client is connected
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

manage: stop polling the listen socket while a=
 client is connected

In server mode the management listen socket stays in =
the persistent
event set after a client is accepted=2E A second connection =
queued on it
keeps it readable, so every event wait returns immediately for=
 the
management, management_io() finds nothing to do on the client socket,
=
and the server spins at 100% CPU while timers starve=2E

Remove sd_top from=
 the event set on accept; it is re-added when the
state goes back to MS_LIS=
TEN=2E Reset the cached state on removal, so the
next update registers the =
right socket even after an accept or close in
a standalone management loop,=
 and skip the removal when nothing is
registered=2E

Trac: #681
Change-Id: =
I06302e82cdc7c98503430500daa4ec95f5ce961f
Signed-off-by: Gianmarco De Grego=
ri <gianmarco@mandelbit=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2212
Message=
-Id: <20261130190054=2E7645-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Em=
ail-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42243=2Ehtml
S=
igned-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/mana=
ge=2Ec
M src/openvpn/multi=2Ec
2 files changed, 16 insertions(+), 5 deletio=
ns(-)




diff --git a/src/openvpn/manage=2Ec b/src/openvpn/manage=2Ec
inde=
x 9028366=2E=2E8c30a13 100644
--- a/src/openvpn/manage=2Ec
+++ b/src/openvp=
n/manage=2Ec
@@ -346,6 +346,17 @@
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
@@ -354,10 +365,7 @@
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
@@ -2102,6 +2110,8 @@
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
index a71a484=2E=2E8dbde76 100644
--- a/src/op=
envpn/multi=2Ec
+++ b/src/openvpn/multi=2Ec
@@ -4071,9 +4071,10 @@
 managem=
ent_delete_event(void *arg, event_t event)
 {
     struct multi_context *m =
=3D (struct multi_context *)arg;
-    if (m->multi_io)
+    if (m->multi_io=
 && m->multi_io->management_persist_flags)
     {
         multi_io_delete_=
event(m->multi_io, event);
+        m->multi_io->management_persist_flags =
=3D 0;
     }
 }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2212?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
06302e82cdc7c98503430500daa4ec95f5ce961f
Gerrit-Change-Number: 2212
Gerrit-=
PatchSet: 4
Gerrit-Owner: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
=
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer:=
 R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <ope=
nvpn-devel@lists=2Esourceforge=2Enet>

--HFGz/+7pJwU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2212?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">manage: stop polling the listen so=
cket while a client is connected<br><br>In server mode the management liste=
n socket stays in the persistent<br>event set after a client is accepted=2E=
 A second connection queued on it<br>keeps it readable, so every event wait=
 returns immediately for the<br>management, management_io() finds nothing t=
o do on the client socket,<br>and the server spins at 100% CPU while timers=
 starve=2E<br><br>Remove sd_top from the event set on accept; it is re-adde=
d when the<br>state goes back to MS_LISTEN=2E Reset the cached state on rem=
oval, so the<br>next update registers the right socket even after an accept=
 or close in<br>a standalone management loop, and skip the removal when not=
hing is<br>registered=2E<br><br>Trac: #681<br>Change-Id: I06302e82cdc7c9850=
3430500daa4ec95f5ce961f<br>Signed-off-by: Gianmarco De Gregori &lt;gianmarc=
o@mandelbit=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eor=
g&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2212<br>Mes=
sage-Id: &lt;20261130190054=2E7645-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: ht=
tps://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg4=
2243=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<=
br>---<br>M src/openvpn/manage=2Ec<br>M src/openvpn/multi=2Ec<br>2 files ch=
anged, 16 insertions(+), 5 deletions(-)<br><br></pre>
<pre style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/o=
penvpn/manage=2Ec b/src/openvpn/manage=2Ec</span><br><span>index 9028366=2E=
=2E8c30a13 100644</span><br><span>--- a/src/openvpn/manage=2Ec</span><br><s=
pan>+++ b/src/openvpn/manage=2Ec</span><br><span>@@ -346,6 +346,17 @@</span=
><br><span> #endif</span><br><span> }</span><br><span> </span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#ifndef _WIN32</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+man_delete_event(struct management *man, const socke=
t_descriptor_t sd)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (man-&gt;per=
sist=2Ecallback=2Edelete_event)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      (*man-&gt;persist=2Ecallback=2Edelete_event)(man-&gt;persist=2Ecallba=
ck=2Earg, sd);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span> static void</span><br><span> man=
_close_socket(struct management *man, const socket_descriptor_t sd)</span><=
br><span> {</span><br><span>@@ -354,10 +365,7 @@</span><br><span>      * Wi=
ndows doesn&#39;t need this because the ne32 event is permanently</span><br=
><span>      * enabled at struct management scope=2E</span><br><span>      =
*/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (man-&gt;per=
sist=2Ecallback=2Edelete_event)</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  (*man-&gt;persist=2Ecallback=2Edelete_event)(man-&gt;persist=2Ecallback=
=2Earg, sd);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    man_delete_event(ma=
n, sd);</span><br><span> #endif</span><br><span>     openvpn_close_socket(s=
d);</span><br><span> }</span><br><span>@@ -2102,6 +2110,8 @@</span><br><spa=
n>         {</span><br><span> #ifdef _WIN32</span><br><span>             ma=
n_stop_ne32(man);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#e=
lse</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            man_=
delete_event(man, man-&gt;connection=2Esd_top);</span><br><span> #endif</sp=
an><br><span>         }</span><br><span> </span><br><span>diff --git a/src/=
openvpn/multi=2Ec b/src/openvpn/multi=2Ec</span><br><span>index a71a484=2E=
=2E8dbde76 100644</span><br><span>--- a/src/openvpn/multi=2Ec</span><br><sp=
an>+++ b/src/openvpn/multi=2Ec</span><br><span>@@ -4071,9 +4071,10 @@</span=
><br><span> management_delete_event(void *arg, event_t event)</span><br><sp=
an> {</span><br><span>     struct multi_context *m =3D (struct multi_contex=
t *)arg;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (m-&gt=
;multi_io)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (m=
-&gt;multi_io &amp;&amp; m-&gt;multi_io-&gt;management_persist_flags)</span=
><br><span>     {</span><br><span>         multi_io_delete_event(m-&gt;mult=
i_io, event);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  m-&gt;multi_io-&gt;management_persist_flags =3D 0;</span><br><span>     }=
</span><br><span> }</span><br></pre><p>To view, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2212?usp=3Demail">change 2212</a>=2E To un=
subscribe, or for help writing mail filters, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope i=
temtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"act=
ion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2212?usp=3Demail"/><meta it=
emprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displa=
y:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Ger=
rit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mas=
ter </div>
<div style=3D"display:none"> Gerrit-Change-Id: I06302e82cdc7c985=
03430500daa4ec95f5ce961f </div>
<div style=3D"display:none"> Gerrit-Change-=
Number: 2212 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 4 </div>
=
<div style=3D"display:none"> Gerrit-Owner: Gianmarco De Gregori &lt;gianmar=
co@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn=
-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--HFGz/+7pJwU=--


--===============6358932709937766970==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6358932709937766970==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6358932709937766970==--

