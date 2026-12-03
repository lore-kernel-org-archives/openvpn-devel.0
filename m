Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6437D606A333
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Bwsa6lmQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kB9KwRTB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gZWBQKrz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=P4HUnwUA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=sq6GEeNnJ9xjIRiUR0TXhRz3WSrKM9lBFZ+pMm5/PD4=; b=Bwsa6lmQe7OkQiFQabFXPd2uS+
	2L8dkShsctP5J2CUnTgzngMmeyaJrRDY3QBcqbLiQBPYXv7GmXmP5bczc1fxFIDu+OdCKefxjHqnq
	srq2yLYpDhZd7p2VL57DXHqsOeC04fZNi7yMaW0cXu0YKJFstDhWT6hD6W777Kn1HDNU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYwnQ-000000005ko-1BlG;
	Thu, 03 Dec 2026 02:43:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYwnA-000000005kZ-069S
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 02:43:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2/0iqvrmlZA47QA5fdhgRk+pnIYY3uY+t1HQaMmzxHo=; b=kB9KwRTBJWUIUIcMemp9FBZtza
 krekhgkxt9s5qVNUNdMn97gCMKtfXCr/LZr/HnqLC+EdxZV0Si+cbZw5cI2Vlf+ZOrvr6PlJ4coaY
 y8xr3vg6mRbbdwi1u+HCGRNSEZeUsNUDHQ2U7GfdfTh5aboup104dzb7gNW3uAU/TUwE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2/0iqvrmlZA47QA5fdhgRk+pnIYY3uY+t1HQaMmzxHo=; b=gZWBQKrzZ7PfzOfRmrBhWqpGTI
 IXP9X7UFix33mbpCf0GfJSqMlTjcbGzKqbGm7PNGSut7C0bJGTCuTRP8aRQuEyD2Hjbwes/Aca9sc
 MpNR6f/yowGZlcZYOaZN45iVHcg7U34/ev9ZJuYqPFXLGdne1lqh9txgBaqbrXvsIH3g=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYwn7-000000007Yx-0SM1 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 02:43:27 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so7956600f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 18:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796265798; x=1796870598; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2/0iqvrmlZA47QA5fdhgRk+pnIYY3uY+t1HQaMmzxHo=;
 b=P4HUnwUAF4PDrYoO5ErEG62tjjCm2DUsgB3ZydDf0em71Bvq1KQJ/ZUCW5oNpvRx5H
 ab8Z+JjscWYIynKEUq5wQYZ+gCx2jtOxyD5FkvsiG8xAwazNt8OvQNtF0DWVsTN8Jgym
 COGz3RiLchCAie9cK4XSqPfPxz3TAyD1sFlHBtXGOdQvuepB+3WrfkLe9KSE0MnuKLdJ
 rCBy/IO149mzqSkio6en45RvtjL4F2h/N1Ggc9n3xilLxbWe+HLsJ5A8+boFPas1Abbt
 w31Er/lxF+mPOfV8N7rfgj9NRM1EYZSkNNhlLoyEJlWgp3O8wZ+3VYU21Jiy1K2oxw2y
 6bkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796265798; x=1796870598;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2/0iqvrmlZA47QA5fdhgRk+pnIYY3uY+t1HQaMmzxHo=;
 b=SHS0XuAZsahRwEKhAghMEncptyiaFah5fPz9XonjRWJG6MuMCR64fe8KMysJdW27SD
 MjT3s/xaUNb7NkyR8tyk6m5dURYsej0DKJV3iOUpZS4MnWlk1RBfTCUDG42EkbLA1l7s
 AAuX9Ei7zwjgDvMSXJc/NJdlTQ3gISSqstr2I1gm8TsoM37e1UnYkL5J5PoVBazCxFoc
 CC2eU+jSHPb5TKibGlTcpNzwx+fX6aIRZM4AIdAD+RvnlnR0JbMIJRW33PndjYr/wJ8G
 NYSyKJAzs7CfCPq/PmXLAtiA6EDLO5NQistheZxE1LDCiu2Am3IT7NA3ag6eFkUIbqU6
 D/Qw==
X-Gm-Message-State: APuU4Z+s3iBlMBLonT5a9hEQZBbfYglIX9H9zlV4lsFNkpqmALgr94CZ
 qnSk1BHG52oGulgm0rgg6HzyHzQsTl3+y9nscSlzv/4OW+Qx22n0E7/SQNl6aAxbFsvsSoedwDI
 b92FIODr7oavhVwdRoJDPQJJ0xtRtM7egvzbuCjq0NvsipmPeusOkzIWZkvYUahq78yBfjFHuqS
 z17KPHTA==
X-Gm-Gg: AZFdTZcq4pZB3B/GJYVkJB/HklZm9mqneqASrn0/CGH0cOsWv2ghc4OZhamGAj3aFm/
 6vCAWic6cIOV7Vhdb6ipbDg96npBCEEW46CtE1kYlOfrHojsjQEomhGeH/2/P5JHmQCHJUSgNcW
 vt1J3holH6OHrcOOkQq1P0bIWytm0ml9yuAfQGC/lmWTsbVmW9KxaEyA/fmEWIvW9u4kgSZ1XpH
 5sw2ioPLIov4YkXvhEb+lnVThfHmwH+k9kRigcvSKowviHn2ezO05pSRFW1RMwHhZXOY+nvnHjI
 D/pve7UWUu/alIkXWORS9AJ1R4nvWtP6eowywkAhTsnXSi1pPFFdeKL7n19ctusbJNtiB3baLUA
 Swhtu15Q0qpAKrwfsU7O8xEOwPbRH9FErqr1sEoo2ZJdMRwxwTnC8A6OSx4d+YRVrR+h3fRCBnF
 BzlLvlgRI2xPcsHtTjTury81qDEvDNgi1pf9ZnQWSSHsYi0rDtejsr39/qe9wBw3iJhptHYJ0ip
 vXpxQjwUnVtxL6+AUKyosojSCRvxM6urbcKlt0csSOo5+tOXuRkrAgwHOApnkX0jMNOAXQMCCvE
 I7H4l4TEOkq1A20AOR33mu+5Iik1dSlgCPWCegK/Zoij0ni0sMZoGndPEwX3HuzQrOQfrqHJxK5
 JpeQi389ik+QD9UmEkJYrEUI9oCjIpEEk48YWU3X/5z0hNDovAFUZZyEumA7Bo+a6+lLa9TR1rM
 evAMEKaLnxW55MhA==
X-Received: by 2002:a05:600c:1d03:b0:4bb:6118:4f57 with SMTP id
 5b1f17b1804b1-4bb888130cfmr944401685e9.18.1796265798319; 
 Wed, 02 Dec 2026 18:43:18 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe005fa80sm30758325e9.8.2026.12.02.18.43.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 18:43:18 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 02:43:17 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03
X-Gerrit-Change-Number: 2398
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2398?usp=email>
X-Gerrit-Commit: b4d7491d865c49cd04d57939447be86632682140
References: <gerrit.1796265794000.I978041ea4e6323f5a92d8721809f0fa44b9c2e03@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjY1Nzk0MDAwLkk5NzgwNDFlYTRlNjMyM2Y1YTkyZDg3MjE4MDlmMGZhNDRiOWMyZTAzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <474f04aa5541bb540f8888914e7b65ccd36b593b-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYwn7-000000007Yx-0SM1
Subject: [Openvpn-devel] [M] Change in openvpn[release/2.7]: socket: pause
 the listeners when accept() runs out of resources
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
Content-Type: multipart/mixed; boundary="===============5554129510356980978=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5554129510356980978==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="D6KD1pOI0q4="; charset=UTF-8

--D6KD1pOI0q4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2398?usp=3Demail

to review the following change=2E
=


Change subject: socket: pause the listeners when accept() runs out of res=
ources
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

sock=
et: pause the listeners when accept() runs out of resources

When accept() =
fails with EMFILE, Linux and FreeBSD leave the pending
connection in the li=
sten queue and the level-triggered listener is
reported again on every wait=
=2E The server keeps creating and destroying
an instance for it, never gets=
 an empty event set, so the timers do not
run and hand-window never reaps t=
he idle connections that hold the
descriptors: the server stays at 100% CPU=
, writes the failure to the log
in a loop and stops serving new TCP and UDP=
 clients until the peer
closes its connections=2E A management client conne=
cting while the
descriptors are exhausted causes the same loop on the manag=
ement
listener=2E

When accept() fails for lack of resources, stop polling =
the TCP
listeners and, in server mode, the management listener for up to a
=
second=2E Clients may see failed connections meanwhile, so log a warning,
a=
t most once a minute=2E

GitHub: OpenVPN/openvpn#1148
GitHub: OpenVPN/openv=
pn#1167
Change-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03
Signed-off-by:=
 Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
Acked-by: Razvan Cojocaru=
 <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2210
Message-Id: <20261118175328=2E32744-1-gert@greenie=2Emuc=2Ede>
UR=
L: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet=
/msg41645=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
(che=
rry picked from commit eea8240de4612635df7705bf62d42a49e82e91ef)
---
M src/=
openvpn/manage=2Ec
M src/openvpn/multi_io=2Ec
M src/openvpn/socket=2Ec
M sr=
c/openvpn/socket=2Eh
4 files changed, 91 insertions(+), 5 deletions(-)



 =
 git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/98/2398/1=


diff --git a/src/openvpn/manage=2Ec b/src/openvpn/manage=2Ec
index 70adcf=
9=2E=2E75431a0 100644
--- a/src/openvpn/manage=2Ec
+++ b/src/openvpn/manage=
=2Ec
@@ -3289,6 +3289,18 @@
     msg(M_CLIENT, ">PASSWORD:Auth-Token:%s", t=
oken);
 }
 
+/**
+ * Track which event the management socket is registered =
for in a persistent
+ * event set, so that event_ctl() is only called when =
it changes=2E
+ *
+ * @param persistent  The cached state, or NULL if the e=
vent set is rebuilt
+ *                    before every wait=2E
+ * @param =
n           The new state: 1 listening, 2 waiting to read from the
+ *     =
               client, 3 waiting to write to the client, 4 listening
+ *   =
                 while accept() is paused for lack of resources=2E
+ *
+ * =
@return true if the socket must be registered again with event_ctl()=2E
+ *=
/
 static inline bool
 man_persist_state(unsigned int *persistent, const in=
t n)
 {
@@ -3317,11 +3329,14 @@
         switch (man->connection=2Estate)
 =
        {
             case MS_LISTEN:
-                if (man_persist_sta=
te(persistent, 1))
+            {
+                const bool paused =3D (m=
an->settings=2Eflags & MF_SERVER) && socket_accept_paused();
+             =
   if (man_persist_state(persistent, paused ? 4 : 1))
                 {
- =
                   event_ctl(es, ev, EVENT_READ, arg);
+                   =
 event_ctl(es, ev, paused ? 0 : EVENT_READ, arg);
                 }
      =
           break;
+            }
 
             case MS_CC_WAIT_READ:
     =
            if (man_persist_state(persistent, 2))
@@ -3399,11 +3414,14 @@
 =
    switch (man->connection=2Estate)
     {
         case MS_LISTEN:
-     =
       if (man_persist_state(persistent, 1))
+        {
+            const =
bool paused =3D (man->settings=2Eflags & MF_SERVER) && socket_accept_paused=
();
+            if (man_persist_state(persistent, paused ? 4 : 1))
       =
      {
-                event_ctl(es, man->connection=2Esd_top, EVENT_READ=
, arg);
+                event_ctl(es, man->connection=2Esd_top, paused ? 0=
 : EVENT_READ, arg);
             }
             break;
+        }
 
      =
   case MS_CC_WAIT_READ:
             if (man_persist_state(persistent, 2))=

diff --git a/src/openvpn/multi_io=2Ec b/src/openvpn/multi_io=2Ec
index 622=
a2c5=2E=2E3564fc9 100644
--- a/src/openvpn/multi_io=2Ec
+++ b/src/openvpn/m=
ulti_io=2Ec
@@ -208,10 +208,25 @@
         }
         else if (!tuntap_is_d=
co_win(m->top=2Ec1=2Etuntap))
         {
-            socket_set_listen_per=
sistent(sock, m->multi_io->es, &sock->ev_arg);
+            if (socket_acce=
pt_paused())
+            {
+                socket_unset_listen_persistent=
(sock, m->multi_io->es);
+            }
+            else
+            {
+ =
               socket_set_listen_persistent(sock, m->multi_io->es, &sock->e=
v_arg);
+            }
         }
     }
 
+    const time_t delay =3D sock=
et_accept_paused();
+    if (delay && m->top=2Ec2=2Etimeval=2Etv_sec >=3D d=
elay)
+    {
+        m->top=2Ec2=2Etimeval=2Etv_sec =3D (tv_sec_t)delay;
+=
        m->top=2Ec2=2Etimeval=2Etv_usec =3D 0;
+        m->earliest_wakeup =
=3D NULL;
+    }
+
     tun_set(m->top=2Ec1=2Etuntap, m->multi_io->es, EVEN=
T_READ, MULTI_IO_TUN, persistent);
 #if defined(ENABLE_DCO)
     dco_event_=
set(&m->top=2Ec1=2Etuntap->dco, m->multi_io->es, MULTI_IO_DCO);
diff --git =
a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index 6b93622=2E=2E7ba685=
3 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -753,=
6 +753,38 @@
     gc_free(&gc);
 }
 
+/* accept() failed for lack of resour=
ces: no new accept() before this time */
+static time_t accept_resume =3D 0=
;       /* GLOBAL */
+static time_t accept_pause_logged =3D 0; /* GLOBAL */=

+
+static void
+accept_check_resources(const int err)
+{
+#ifdef _WIN32
+ =
   const bool out_of_resources =3D (err =3D=3D WSAEMFILE || err =3D=3D WSAE=
NOBUFS);
+#else
+    const bool out_of_resources =3D
+        (err =3D=3D E=
MFILE || err =3D=3D ENFILE || err =3D=3D ENOBUFS || err =3D=3D ENOMEM);
+#e=
ndif
+    if (out_of_resources)
+    {
+        accept_resume =3D now + 1;
=
+        if (now >=3D accept_pause_logged + 60)
+        {
+            msg=
(M_WARN, "WARNING: out of resources to accept new connections, not acceptin=
g any "
+                        "for a second=2E New connections may fail =
meanwhile; check the open files "
+                        "limit=2E This m=
essage is shown at most once a minute=2E");
+            accept_pause_logge=
d =3D now;
+        }
+    }
+}
+
+time_t
+socket_accept_paused(void)
+{
+ =
   return now < accept_resume ? accept_resume - now : 0;
+}
+
 socket_descr=
iptor_t
 socket_do_accept(socket_descriptor_t sd, struct link_socket_actual=
 *act, const bool nowait)
 {
@@ -782,6 +814,10 @@
     else
     {
        =
 new_sd =3D accept(sd, &act->dest=2Eaddr=2Esa, &remote_len);
+        if (!=
socket_defined(new_sd))
+        {
+            accept_check_resources(open=
vpn_errno());
+        }
     }
 
 #if 0 /* For debugging only, test the ef=
fect of accept() failures */
@@ -3023,6 +3059,10 @@
          * scripts don=
't have access to it */
         set_cloexec(ret);
     }
+    else
+    {
=
+        accept_check_resources(openvpn_errno());
+    }
     return ret;
 =
}
 
diff --git a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh
index ea0e=
6e712=2E=2E1e92f29 100644
--- a/src/openvpn/socket=2Eh
+++ b/src/openvpn/so=
cket=2Eh
@@ -398,6 +398,9 @@
 
 socket_descriptor_t create_socket_tcp(struc=
t addrinfo *);
 
+/* Seconds left before accept() is retried after it faile=
d for lack of resources */
+time_t socket_accept_paused(void);
+
 socket_de=
scriptor_t socket_do_accept(socket_descriptor_t sd, struct link_socket_actu=
al *act,
                                      const bool nowait);
 
@@ -81=
6,6 +819,16 @@
 }
 
 static inline void
+socket_unset_listen_persistent(str=
uct link_socket *sock, struct event_set *es)
+{
+    if (sock && sock->list=
en_persistent_queued)
+    {
+        event_del(es, socket_listen_event_han=
dle(sock));
+        sock->listen_persistent_queued =3D false;
+    }
+}
+
=
+static inline void
 socket_reset_listen_persistent(struct link_socket *soc=
k)
 {
 #ifdef _WIN32

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2398?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: newchange
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E7
Gerrit-=
Change-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03
Gerrit-Change-Number: =
2398
Gerrit-PatchSet: 1
Gerrit-Owner: Gianmarco De Gregori <gianmarco@mande=
lbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atten=
tion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--D6KD1pOI0q4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Gianmarco De Gregori would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2398?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">socket: pause the listeners when accept() runs out of r=
esources<br><br>When accept() fails with EMFILE, Linux and FreeBSD leave th=
e pending<br>connection in the listen queue and the level-triggered listene=
r is<br>reported again on every wait=2E The server keeps creating and destr=
oying<br>an instance for it, never gets an empty event set, so the timers d=
o not<br>run and hand-window never reaps the idle connections that hold the=
<br>descriptors: the server stays at 100% CPU, writes the failure to the lo=
g<br>in a loop and stops serving new TCP and UDP clients until the peer<br>=
closes its connections=2E A management client connecting while the<br>descr=
iptors are exhausted causes the same loop on the management<br>listener=2E<=
br><br>When accept() fails for lack of resources, stop polling the TCP<br>l=
isteners and, in server mode, the management listener for up to a<br>second=
=2E Clients may see failed connections meanwhile, so log a warning,<br>at m=
ost once a minute=2E<br><br>GitHub: OpenVPN/openvpn#1148<br>GitHub: OpenVPN=
/openvpn#1167<br>Change-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03<br>Si=
gned-off-by: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt;<br>Acke=
d-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2210<br>Message-Id: &lt;20261118175328=
=2E32744-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=
=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg41645=2Ehtml<br>Signed-of=
f-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>(cherry picked from c=
ommit eea8240de4612635df7705bf62d42a49e82e91ef)<br>---<br>M src/openvpn/man=
age=2Ec<br>M src/openvpn/multi_io=2Ec<br>M src/openvpn/socket=2Ec<br>M src/=
openvpn/socket=2Eh<br>4 files changed, 91 insertions(+), 5 deletions(-)<br>=
<br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn=
 refs/changes/98/2398/1</pre><pre style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;"><span>diff --git a/src/openvpn/manage=2Ec b/src/o=
penvpn/manage=2Ec</span><br><span>index 70adcf9=2E=2E75431a0 100644</span><=
br><span>--- a/src/openvpn/manage=2Ec</span><br><span>+++ b/src/openvpn/man=
age=2Ec</span><br><span>@@ -3289,6 +3289,18 @@</span><br><span>     msg(M_C=
LIENT, &quot;&gt;PASSWORD:Auth-Token:%s&quot;, token);</span><br><span> }</=
span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Track which even=
t the management socket is registered for in a persistent</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * event set, so that event_ctl() is =
only called when it changes=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @pa=
ram persistent  The cached state, or NULL if the event set is rebuilt</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ *                    bef=
ore every wait=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 @param n           The new state: 1 listening, 2 waiting to read from the<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *                  =
  client, 3 waiting to write to the client, 4 listening</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ *                    while accept() is=
 paused for lack of resources=2E</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @=
return true if the socket must be registered again with event_ctl()=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span> sta=
tic inline bool</span><br><span> man_persist_state(unsigned int *persistent=
, const int n)</span><br><span> {</span><br><span>@@ -3317,11 +3329,14 @@</=
span><br><span>         switch (man-&gt;connection=2Estate)</span><br><span=
>         {</span><br><span>             case MS_LISTEN:</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-                if (man_persist_state(pe=
rsistent, 1))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
    const bool paused =3D (man-&gt;settings=2Eflags &amp; MF_SERVER) &amp;&=
amp; socket_accept_paused();</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                if (man_persist_state(persistent, paused ? 4 : 1))=
</span><br><span>                 {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-                    event_ctl(es, ev, EVENT_READ, arg);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                    event=
_ctl(es, ev, paused ? 0 : EVENT_READ, arg);</span><br><span>               =
  }</span><br><span>                 break;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            }</span><br><span> </span><br><span>   =
          case MS_CC_WAIT_READ:</span><br><span>                 if (man_pe=
rsist_state(persistent, 2))</span><br><span>@@ -3399,11 +3414,14 @@</span><=
br><span>     switch (man-&gt;connection=2Estate)</span><br><span>     {</s=
pan><br><span>         case MS_LISTEN:</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-            if (man_persist_state(persistent, 1))</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            const bool paused =3D (man=
-&gt;settings=2Eflags &amp; MF_SERVER) &amp;&amp; socket_accept_paused();</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (man_p=
ersist_state(persistent, paused ? 4 : 1))</span><br><span>             {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-                event_ct=
l(es, man-&gt;connection=2Esd_top, EVENT_READ, arg);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                event_ctl(es, man-&gt;con=
nection=2Esd_top, paused ? 0 : EVENT_READ, arg);</span><br><span>          =
   }</span><br><span>             break;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        }</span><br><span> </span><br><span>         c=
ase MS_CC_WAIT_READ:</span><br><span>             if (man_persist_state(per=
sistent, 2))</span><br><span>diff --git a/src/openvpn/multi_io=2Ec b/src/op=
envpn/multi_io=2Ec</span><br><span>index 622a2c5=2E=2E3564fc9 100644</span>=
<br><span>--- a/src/openvpn/multi_io=2Ec</span><br><span>+++ b/src/openvpn/=
multi_io=2Ec</span><br><span>@@ -208,10 +208,25 @@</span><br><span>        =
 }</span><br><span>         else if (!tuntap_is_dco_win(m-&gt;top=2Ec1=2Etu=
ntap))</span><br><span>         {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-            socket_set_listen_persistent(sock, m-&gt;multi_io-&=
gt;es, &amp;sock-&gt;ev_arg);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            if (socket_accept_paused())</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                socket_unset_listen_persistent(sock=
, m-&gt;multi_io-&gt;es);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
       socket_set_listen_persistent(sock, m-&gt;multi_io-&gt;es, &amp;sock-=
&gt;ev_arg);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     }</span><br><span>         }</span><br><span>     }</span><br><span> <=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const time_t del=
ay =3D socket_accept_paused();</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    if (delay &amp;&amp; m-&gt;top=2Ec2=2Etimeval=2Etv_sec &gt;=
=3D delay)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        m-&gt;top=2Ec2=
=2Etimeval=2Etv_sec =3D (tv_sec_t)delay;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        m-&gt;top=2Ec2=2Etimeval=2Etv_usec =3D 0;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        m-&gt;earliest_w=
akeup =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> =
    tun_set(m-&gt;top=2Ec1=2Etuntap, m-&gt;multi_io-&gt;es, EVENT_READ, MUL=
TI_IO_TUN, persistent);</span><br><span> #if defined(ENABLE_DCO)</span><br>=
<span>     dco_event_set(&amp;m-&gt;top=2Ec1=2Etuntap-&gt;dco, m-&gt;multi_=
io-&gt;es, MULTI_IO_DCO);</span><br><span>diff --git a/src/openvpn/socket=
=2Ec b/src/openvpn/socket=2Ec</span><br><span>index 6b93622=2E=2E7ba6853 10=
0644</span><br><span>--- a/src/openvpn/socket=2Ec</span><br><span>+++ b/src=
/openvpn/socket=2Ec</span><br><span>@@ -753,6 +753,38 @@</span><br><span>  =
   gc_free(&amp;gc);</span><br><span> }</span><br><span> </span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/* accept() failed for lack of resour=
ces: no new accept() before this time */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+static time_t accept_resume =3D 0;       /* GLOBAL */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+static time_t accept=
_pause_logged =3D 0; /* GLOBAL */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stati=
c void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+accept_check_=
resources(const int err)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN32=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const bool out_=
of_resources =3D (err =3D=3D WSAEMFILE || err =3D=3D WSAENOBUFS);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    const bool out_of_resources =3D</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        (err =3D=3D EMFIL=
E || err =3D=3D ENFILE || err =3D=3D ENOBUFS || err =3D=3D ENOMEM);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    if (out_of_resources)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        accept_resume =3D now + 1;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        if (now &gt;=3D accept_pa=
use_logged + 60)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            m=
sg(M_WARN, &quot;WARNING: out of resources to accept new connections, not a=
ccepting any &quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                        &quot;for a second=2E New connections may fail mean=
while; check the open files &quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                        &quot;limit=2E This message is shown=
 at most once a minute=2E&quot;);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            accept_pause_logged =3D now;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+time_t</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+socket_accept_paused(void)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    return now &lt; accept_resume ? accept_resume =
- now : 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> socket_de=
scriptor_t</span><br><span> socket_do_accept(socket_descriptor_t sd, struct=
 link_socket_actual *act, const bool nowait)</span><br><span> {</span><br><=
span>@@ -782,6 +814,10 @@</span><br><span>     else</span><br><span>     {<=
/span><br><span>         new_sd =3D accept(sd, &amp;act-&gt;dest=2Eaddr=2Es=
a, &amp;remote_len);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (!socket_defined(new_sd))</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            accept_check_resources(openvpn_errno());</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span>     }</=
span><br><span> </span><br><span> #if 0 /* For debugging only, test the eff=
ect of accept() failures */</span><br><span>@@ -3023,6 +3059,10 @@</span><b=
r><span>          * scripts don&#39;t have access to it */</span><br><span>=
         set_cloexec(ret);</span><br><span>     }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    else</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        accept_check_resources(openvpn_errno());</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span>     return ret;</s=
pan><br><span> }</span><br><span> </span><br><span>diff --git a/src/openvpn=
/socket=2Eh b/src/openvpn/socket=2Eh</span><br><span>index ea0e6e712=2E=2E1=
e92f29 100644</span><br><span>--- a/src/openvpn/socket=2Eh</span><br><span>=
+++ b/src/openvpn/socket=2Eh</span><br><span>@@ -398,6 +398,9 @@</span><br>=
<span> </span><br><span> socket_descriptor_t create_socket_tcp(struct addri=
nfo *);</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+/* Seconds left before accept() is retried after it failed for lack o=
f resources */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+time_=
t socket_accept_paused(void);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span> socket_descriptor_t socket_do_accept(socket_des=
criptor_t sd, struct link_socket_actual *act,</span><br><span>             =
                         const bool nowait);</span><br><span> </span><br><s=
pan>@@ -816,6 +819,16 @@</span><br><span> }</span><br><span> </span><br><sp=
an> static inline void</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+socket_unset_listen_persistent(struct link_socket *sock, struct event_se=
t *es)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (sock &amp;&amp; sock-&g=
t;listen_persistent_queued)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  event_del(es, socket_listen_event_handle(sock));</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        sock-&gt;listen_persistent_queued =
=3D false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static inline void</span><br><span> socket_reset_listen_pers=
istent(struct link_socket *sock)</span><br><span> {</span><br><span> #ifdef=
 _WIN32</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2398?usp=3Demail">change 2398</a>=2E To unsubscribe, o=
r for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2398?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: release/2=
=2E7 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I978041ea4e6323f=
5a92d8721809f0fa44b9c2e03 </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 2398 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>=

<div style=3D"display:none"> Gerrit-Owner: Gianmarco De Gregori &lt;gianma=
rco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--D6KD1pOI0q4=--


--===============5554129510356980978==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5554129510356980978==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5554129510356980978==--

