Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DFA606A323
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=d/Bl+85N;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WjvmLJON;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=X4DpF6iH;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YExYiGFZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ppz7pjs3l+1EmIC2hViP2A5va4U5EMwjdO+f+UHEXsY=; b=d/Bl+85NcYnIdPoL9EbxLw1Gk6
	C09oLNgH+Fw4CoaMRmK73qm2ufmsmZHLRSDVPd5cfOZ2aXSZjsCCH+JmdDG5mDHmJ/+To9vDWHcd7
	2lUPrEaOlFsnF1KJiaRcp3E5kI5o98dSsu8OVM+diqm3iyqHyssJlPeOmxM1QKd2/9Iw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYiyL-0000000037h-1YWw;
	Wed, 02 Dec 2026 11:58:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYiyK-0000000037a-2bYs
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:58:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bkSBxABBxlim54SM1Sc8cZtxErTYDaTeYserpVL6yOQ=; b=WjvmLJONEl5T34oHbU8d5efqWQ
 GiL5jnoJW/W3M+QrTlifu/Yg8NvS0kXvlcMucc/dykJJqIbzTaiMVjpR9jdLMpaiKhiv77a6Mzi6J
 lkx9R1IPnM9aN+Sw5b1Zsv2F6Fm//k+d12FYDlTNYnEd6lGm7T8SEK6+xLRLIeJ6huxI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bkSBxABBxlim54SM1Sc8cZtxErTYDaTeYserpVL6yOQ=; b=X4DpF6iHloHiMxb8H0JuAdzKnc
 AMDebd5TCMODnJFxGQPZdFBHHI/EOl5GQ1JvAfivrhAbTk1mNPOH43DOtlJgPL5SovVsPqpWvXne1
 UQ4h+A3MGqSekI1c7w+PDRMkT6sVA+LCWElLHzlihG0FmMMqQ0gnMYM9Ni/LnkVAxE5E=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYiyG-000000007KJ-38bx for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:58:04 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so8659600f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 03:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796212674; x=1796817474; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bkSBxABBxlim54SM1Sc8cZtxErTYDaTeYserpVL6yOQ=;
 b=YExYiGFZxVFlCuEEFZb4PQCtwNnlDsDGtHzakCSHmyZD2ZZEvFM41M1x+a0zxPByWp
 K20oV8esv+tjtvEqrHRaY0rV0xy3ejWllqNfdIw+48QXxY9XyydJ+BL7A4YlmCmfhjlr
 Y7yoqmBMr6DfPHNfFOizZtQPivKPRqPIEL0hKPq+UUxF+A63xWREi4eO2MrJA8xGyr+x
 5C6UldpiIm7ZxwXEZhXPvA60jRjSFo82Z7T7gs33LdKaN6dX7pXUyrpukkOSFOF1wgzA
 U2f8DXLZExcNQ9v8J9qgbn2++iGwOZsrnFGEhU1mIR+F0SfejuoyrghAV4yv3U9LYhSn
 TIPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796212674; x=1796817474;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bkSBxABBxlim54SM1Sc8cZtxErTYDaTeYserpVL6yOQ=;
 b=s30zfKdz6NtvvpQsMoJeASOBxf2W2g5UmGmW+Ch8cUApq8SKCzm2s72B1afTc9ze9i
 aKUspbYs1AoohnnViUO1KRFh9HMy3xsGHvLa7/SuxAz5l3H4ST0KOpmBCO3bfVQbDrJ1
 nSBjxpnvfd9U8Cy+pUQMJkNuzNj2j5AEAuOxH69tkgzdFfwaTas4gWwOkJZ8FCitjVi7
 4D+7luAyAKhLZsLsybXqgRbTlhzNg1DUmV9vZfEHbv0fzM3j8xEXNZ9fRJz+omaEPaSa
 v2EVE0f6bZjoI0/8e02hCmiF5ujpexrmgt9vvQWYE3UU7k3XeUs7Zs5CZYFor1iqMlQr
 BF3g==
X-Gm-Message-State: APuU4Z/p46L0TQllgxFGp9J8YySum9qeyvqKVkdplVCHr4OSOfDB1LaH
 eAMmtgPcQifctpMXzv5zyJTwG071B+fMygR+FZydZNgqM8cpNCjk4WTi5v9oqhVK6EZBXD+5C9I
 CaOTfB2RlAyetcohn3fIcU87M6FnCwl5EVNb00ihsLwtwRKJh8ni8vP0VwM5qnaBhz2UI
X-Gm-Gg: AZFdTZf9oTCMXiXeM34MUwjVM0Iu/rm+BUtk8MNg9CmO73R/WdN4fckaOzz4mLoSLIQ
 sqzvUm+8WrLRJzkzyzNerzFTnPpzoAVRQIGy8h+gXM5y1Bujrd/T5zS2wRWL7xG2ADWKZ0MgPna
 vRRVxY0Mqb4YclMklHF8UxuMQC9Mj608WrT3wtP6hmXM7LcuEVJpXpm5WxhaLjKkptpK9c4hH/1
 o/tdjmG+E3yFGd7sxV95t2InSqzLZtG+gSFJAR/9iz2Eh2+Z/n38s405nVJfOmvOPVb5a5f+EQg
 CdobsqWkU8SSsqrxzssEhUed88j9oEYUrvV49ol6bU0gssrIcf3xyIDxfe0CMtiEhgX7olAUE0R
 0t9DSjEm3bbCENNBqfGmt1RFIf7eg27QU7ikHDwGPhaRdUe0NvfJsx+IczT1/WsnM/UOu6T9VFb
 rMtddJNDHLdYygYZRq9kCPH72chhknAAvqMgW1g/70F3PTtnMQr+CcQrYaxMZ0II3038B5/Y5Tm
 KCumxqJWeTO/dTinVW8AvCYGmQ/RF9qnjBkIy893zPz4BUWRMxzY/TNkWH1fZ1yb7FXXhuD7zt1
 pPNIfoCXRsb5FGIyogBg1Lsi2+k5+tUK7igT3CKgDw8jzG31Mt30R8fc5q+YiF7wVDjQG66SBor
 3lODUPWaISEZN0DZPhUzDBWPEXbU1qXiUenVheVnhM9cQLYsRllRJ4RQPIvxIKtjnxzPiNkmgOO
 CsWbZ2Dy3I1PX5Bg==
X-Received: by 2002:a05:6000:2c13:b0:4a6:4687:233e with SMTP id
 ffacd0b85a97d-4abaa9773b6mr78992968f8f.7.1796212674104; 
 Wed, 02 Dec 2026 03:57:54 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab9cf005f2sm64510946f8f.45.2026.12.02.03.57.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:57:53 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 11:57:52 +0000
To: Gianmarco De Gregori <gianmarco@mandelbit.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I06302e82cdc7c98503430500daa4ec95f5ce961f
X-Gerrit-Change-Number: 2212
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2212?usp=email>
X-Gerrit-Commit: 7d545017e5b48a47affd22663958db93c69569d2
In-Reply-To: <gerrit.1794924454000.I06302e82cdc7c98503430500daa4ec95f5ce961f@gerrit.openvpn.net>
References: <gerrit.1794924454000.I06302e82cdc7c98503430500daa4ec95f5ce961f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTI0NDU0MDAwLkkwNjMwMmU4MmNkYzdjOTg1MDM0MzA1MDBkYWE0ZWM5NWY1Y2U5NjFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <230457908a10bddaadc23bdbc12f6505e2edf017-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYiyG-000000007KJ-38bx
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4399193965729605747=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4399193965729605747==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="lUFFBD2zS8s="; charset=UTF-8

--lUFFBD2zS8s=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#4) to the change originally cre=
ated by Gianmarco De Gregori=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2212?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by R=C4=83zvan Cojocaru


Change subject: manage: stop poll=
ing the listen socket while a client is connected
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

manage: stop polling the listen socke=
t while a client is connected

In server mode the management listen socket =
stays in the persistent
event set after a client is accepted=2E A second co=
nnection queued on it
keeps it readable, so every event wait returns immedi=
ately for the
management, management_io() finds nothing to do on the client=
 socket,
and the server spins at 100% CPU while timers starve=2E

Remove sd=
_top from the event set on accept; it is re-added when the
state goes back =
to MS_LISTEN=2E Reset the cached state on removal, so the
next update regis=
ters the right socket even after an accept or close in
a standalone managem=
ent loop, and skip the removal when nothing is
registered=2E

Trac: #681
Ch=
ange-Id: I06302e82cdc7c98503430500daa4ec95f5ce961f
Signed-off-by: Gianmarco=
 De Gregori <gianmarco@mandelbit=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2212
=
Message-Id: <20261130190054=2E7645-1-gert@greenie=2Emuc=2Ede>
URL: https://=
www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42243=
=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/ope=
nvpn/manage=2Ec
M src/openvpn/multi=2Ec
2 files changed, 16 insertions(+), =
5 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs=
/changes/12/2212/4

diff --git a/src/openvpn/manage=2Ec b/src/openvpn/manag=
e=2Ec
index 9028366=2E=2E8c30a13 100644
--- a/src/openvpn/manage=2Ec
+++ b/=
src/openvpn/manage=2Ec
@@ -346,6 +346,17 @@
 #endif
 }
 
+#ifndef _WIN32
+s=
tatic void
+man_delete_event(struct management *man, const socket_descripto=
r_t sd)
+{
+    if (man->persist=2Ecallback=2Edelete_event)
+    {
+       =
 (*man->persist=2Ecallback=2Edelete_event)(man->persist=2Ecallback=2Earg, s=
d);
+    }
+}
+#endif
+
 static void
 man_close_socket(struct management *m=
an, const socket_descriptor_t sd)
 {
@@ -354,10 +365,7 @@
      * Windows d=
oesn't need this because the ne32 event is permanently
      * enabled at s=
truct management scope=2E
      */
-    if (man->persist=2Ecallback=2Edelet=
e_event)
-    {
-        (*man->persist=2Ecallback=2Edelete_event)(man->per=
sist=2Ecallback=2Earg, sd);
-    }
+    man_delete_event(man, sd);
 #endif
=
     openvpn_close_socket(sd);
 }
@@ -2102,6 +2110,8 @@
         {
 #ifdef =
_WIN32
             man_stop_ne32(man);
+#else
+            man_delete_even=
t(man, man->connection=2Esd_top);
 #endif
         }
 
diff --git a/src/ope=
nvpn/multi=2Ec b/src/openvpn/multi=2Ec
index a71a484=2E=2E8dbde76 100644
--=
- a/src/openvpn/multi=2Ec
+++ b/src/openvpn/multi=2Ec
@@ -4071,9 +4071,10 @=
@
 management_delete_event(void *arg, event_t event)
 {
     struct multi_c=
ontext *m =3D (struct multi_context *)arg;
-    if (m->multi_io)
+    if (m=
->multi_io && m->multi_io->management_persist_flags)
     {
         multi_=
io_delete_event(m->multi_io, event);
+        m->multi_io->management_persi=
st_flags =3D 0;
     }
 }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2212?usp=3Demail
To unsubscribe, or for help writing mail f=
ilters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-M=
essageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerri=
t-Change-Id: I06302e82cdc7c98503430500daa4ec95f5ce961f
Gerrit-Change-Number=
: 2212
Gerrit-PatchSet: 4
Gerrit-Owner: Gianmarco De Gregori <gianmarco@man=
delbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--lUFFBD2zS8s=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #4</strong> to the change originally created by Gian=
marco De Gregori=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2212?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre clas=
s=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wr=
ap;">manage: stop polling the listen socket while a client is connected<br>=
<br>In server mode the management listen socket stays in the persistent<br>=
event set after a client is accepted=2E A second connection queued on it<br=
>keeps it readable, so every event wait returns immediately for the<br>mana=
gement, management_io() finds nothing to do on the client socket,<br>and th=
e server spins at 100% CPU while timers starve=2E<br><br>Remove sd_top from=
 the event set on accept; it is re-added when the<br>state goes back to MS_=
LISTEN=2E Reset the cached state on removal, so the<br>next update register=
s the right socket even after an accept or close in<br>a standalone managem=
ent loop, and skip the removal when nothing is<br>registered=2E<br><br>Trac=
: #681<br>Change-Id: I06302e82cdc7c98503430500daa4ec95f5ce961f<br>Signed-of=
f-by: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt;<br>Acked-by: R=
azvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2212<br>Message-Id: &lt;20261130190054=2E7645-=
1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/open=
vpn-devel@lists=2Esourceforge=2Enet/msg42243=2Ehtml<br>Signed-off-by: Gert =
Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/manage=2Ec<=
br>M src/openvpn/multi=2Ec<br>2 files changed, 16 insertions(+), 5 deletion=
s(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418=
/openvpn refs/changes/12/2212/4</pre><pre style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/manage=2Ec=
 b/src/openvpn/manage=2Ec</span><br><span>index 9028366=2E=2E8c30a13 100644=
</span><br><span>--- a/src/openvpn/manage=2Ec</span><br><span>+++ b/src/ope=
nvpn/manage=2Ec</span><br><span>@@ -346,6 +346,17 @@</span><br><span> #endi=
f</span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#ifndef _WIN32</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+man_delete_event(struct management *man, const socket_descriptor_t sd=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (man-&gt;persist=2Ecallback=
=2Edelete_event)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        (*man-&gt=
;persist=2Ecallback=2Edelete_event)(man-&gt;persist=2Ecallback=2Earg, sd);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span> static void</span><br><span> man_close_socket(s=
truct management *man, const socket_descriptor_t sd)</span><br><span> {</sp=
an><br><span>@@ -354,10 +365,7 @@</span><br><span>      * Windows doesn&#39=
;t need this because the ne32 event is permanently</span><br><span>      * =
enabled at struct management scope=2E</span><br><span>      */</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    if (man-&gt;persist=2Ecallback=
=2Edelete_event)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        (*man-&gt;per=
sist=2Ecallback=2Edelete_event)(man-&gt;persist=2Ecallback=2Earg, sd);</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    man_delete_event(man, sd);</span><br=
><span> #endif</span><br><span>     openvpn_close_socket(sd);</span><br><sp=
an> }</span><br><span>@@ -2102,6 +2110,8 @@</span><br><span>         {</spa=
n><br><span> #ifdef _WIN32</span><br><span>             man_stop_ne32(man);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            man_delete_event(man,=
 man-&gt;connection=2Esd_top);</span><br><span> #endif</span><br><span>    =
     }</span><br><span> </span><br><span>diff --git a/src/openvpn/multi=2Ec=
 b/src/openvpn/multi=2Ec</span><br><span>index a71a484=2E=2E8dbde76 100644<=
/span><br><span>--- a/src/openvpn/multi=2Ec</span><br><span>+++ b/src/openv=
pn/multi=2Ec</span><br><span>@@ -4071,9 +4071,10 @@</span><br><span> manage=
ment_delete_event(void *arg, event_t event)</span><br><span> {</span><br><s=
pan>     struct multi_context *m =3D (struct multi_context *)arg;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    if (m-&gt;multi_io)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (m-&gt;multi_io &amp=
;&amp; m-&gt;multi_io-&gt;management_persist_flags)</span><br><span>     {<=
/span><br><span>         multi_io_delete_event(m-&gt;multi_io, event);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        m-&gt;multi_io-&=
gt;management_persist_flags =3D 0;</span><br><span>     }</span><br><span> =
}</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2212?usp=3Demail">change 2212</a>=2E To unsubscribe, or for =
help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://=
schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"h=
ttp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2212?usp=3Demail"/><meta itemprop=3D"name" co=
ntent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Me=
ssageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: =
openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Id: I06302e82cdc7c98503430500daa4e=
c95f5ce961f </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2212 =
</div>
<div style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D=
"display:none"> Gerrit-Owner: Gianmarco De Gregori &lt;gianmarco@mandelbit=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>

</body></html>
--lUFFBD2zS8s=--


--===============4399193965729605747==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4399193965729605747==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4399193965729605747==--

