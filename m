Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A930B606A323
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SEIT7yzF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jPaotByp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PHe1Mheu;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WnSPcmP3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xY+jZE3rHAFB3zGcAlx5FrRIHv4ON55ZrQEFpUd6L6Q=; b=SEIT7yzF6HWqq434k16XhQZL0f
	OGWp4FrdjAZUeS4qXQof9eNXePY1DBivbZ1SSAIag7vId88t5AtSxXWnxY/DMXWg+i3/oJi2E9490
	Hejw0Eqe9f13Rt/tG0gCosRLKuevEuXqhrkMVxOMKBRMe43VqTDLqMl4YIco/XmHAdSc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYiwH-000000004tz-1R7h;
	Wed, 02 Dec 2026 11:55:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYiwF-000000004tr-1coR
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:55:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7TICvARLcmSX50JuBj2xiBDW8WXx/W5IMVts8mum49E=; b=jPaotBypA0fsSw5IIDsBDo4x+g
 xMwVZNWQ9gjDFXJjm5qOnlOc7+yTaqoz/jThhlgRFsHp5meqGFKi56/FUGkSu7TsWBct6Q5TaxYzE
 VoDiwWrjY6YmrP4qCtIucv3ZJJvNPm5R4+B+kmrhCSwmGdYZvC7psAealjueAkJ0jfMc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7TICvARLcmSX50JuBj2xiBDW8WXx/W5IMVts8mum49E=; b=PHe1MheucLFt+Q5hYOvY69Byxa
 Q/l2V99swqplfIepuUSZEdJwyJg1FpNQAuotFzgccRnBcYOzbJ9YclUNsQJPO40NHj+YuMJccAAHR
 NwUPRx5/QO+AELc3FL+cbugcWmI3rBoYuwl/vQFhjrHo3bR9VQj/BKtbYxluWrnSWtno=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYiwD-000000002Or-2J5F for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:55:55 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso120212475e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 03:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796212547; x=1796817347; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7TICvARLcmSX50JuBj2xiBDW8WXx/W5IMVts8mum49E=;
 b=WnSPcmP3jZWXc0jgNTOUAtjd7hVXqXAJ+XDNhzKowkLbuEj8JkHjdx1cKfhvgKTQ26
 fykaNaSOXa5rI11TizTYhONlz1U0w5njVOg9sCzSlzl18EEEed+b6fhTxVQo00nUazhn
 s6fapLWEUjOiAN1tk30DQ3Z9nG0yyuxIpFwqa0QI0qAGR62gQp6gP46+HXCBGdEdIZHG
 jWkdb87G2PecEb/Z0PGIy37PD5e8Y/emSB7Qk/xJvjPsCEJwWFy5S/Ggqow13EsBo761
 q7Q/h66hF/2xXj7hw37YaYm0ErwmJRCdHfV7G7Pm0rJkh600AWvmZFxrGIyxrhkZnpMV
 dnEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796212547; x=1796817347;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=7TICvARLcmSX50JuBj2xiBDW8WXx/W5IMVts8mum49E=;
 b=1mT7J8/fxS+V68HWvFfZthFEJ8EJd7VFtrFRlwNBK3jTRXWDDYlJKqsNqGvuZvRkYs
 uoVqXiIOKKoMOADQN8Nw2H/Q/g/jJyc9BcCLZYR0pxQBc8AiASHzKy4iAn9vGGrA3wZV
 1RIRiCF6s7GITBMClQZqbKozwgoNjF0lEocov/NMlP3Ipr11mgzCRu7VY60fHcGMe5Ey
 0tmrMc1b8MsN+D+b764cBa5twNrbkNr2zIXcZCPGmgpdkEsVnTY46xlfc0rcQrPHEGdl
 EQ4z69DUnlgc11sw8nxUH/5hoeCun7ui7u5Vuo4Uz2zGwh+PlcykyZFkxYX5PbFPvI37
 bxng==
X-Gm-Message-State: APuU4Z8/6Ftz/trl70xBJNcMCmkX0S1Bxv6iRLHoqbj+ZA5cNyAIYEk3
 24yAqFeBEAxHnn8TUIUpCvqyPzrJcmB2lFhCF4KlKt0XWJ9LuxPbkkoNW9pUf+bo2na/tRBq+Nn
 D6V+n5XJ3YlAORXki/8XJEAgwEpJpsprOpGbZVs7PKfNDTvGdSouPxsUq79VJypPtlZr2
X-Gm-Gg: AZFdTZcQ77cmjGFzeUnxaWbj+ld7SHCI0VMXeGPe0SPF0CrNYLhsrbpRRGq76X08kdL
 VivuE45JqEM59YK97dCOiiE2ctNd9db6H40nCgTW1kqwXhKf8YZQv8/LD6EueB7u8J8iE6vtaoT
 GKm2y3CM99ap7EOnOfGXiTdgsPRU89TEOcY9SLigUbvjs+3xP3L5Epme6f/7Cgl6YYBtJpxUE+R
 fqG2ThEo1+muFVpy6VZKoiUD5fXBoUbhrt8QYVsJwxo00kCBFzHo603Uo2MkarKuN0AvIZuCK+9
 T5FMNkbUFn81J2dKQVs88XSlXiP0tTW/jYzti35Z9Hoi66kEIZBLlnGVdizCzaXuajNMQHH//kH
 Llem8o2lFilUF3YQiAELTafZs/QEAMrBGSDUAwuyp/9yY+guYU9KYD9Ltnjf30lDvjYv1w3knlt
 2gH2K9QNIIWcz02qQEBPi0/EA1u3+piq/JjdPNIxHbqQ0uQP7rm7ipuHikLGEBZtMKhdKXzZD14
 uyMLbiOK8kiCWN1GxplImCPpP28FP0epdoaNwYcdRSZSOyggeACu1rbVW/OAekx/qiSrp3HIXHB
 vAJaM11lEaUbaKULhqYfia5B8jm1Y2IDwLVEk2vWRxAgXKmWMhlJ13qKJq7HNp4r8dn36QjAGtT
 LRLPLImszJHY0ipGIGg/TVYZJoVsciVz8BSJhKo8RS9hcZIfANGB/iIpd+lhY3VSH2MeqdIieUF
 QvXExN2ZAG2XDzog==
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id
 5b1f17b1804b1-4bb88804c5fmr989508535e9.11.1796212546627; 
 Wed, 02 Dec 2026 03:55:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b2437sm1460637305e9.13.2026.12.02.03.55.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:55:46 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 11:55:45 +0000
To: Gianmarco De Gregori <gianmarco@mandelbit.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03
X-Gerrit-Change-Number: 2210
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2210?usp=email>
X-Gerrit-Commit: eea8240de4612635df7705bf62d42a49e82e91ef
In-Reply-To: <gerrit.1794924454000.I978041ea4e6323f5a92d8721809f0fa44b9c2e03@gerrit.openvpn.net>
References: <gerrit.1794924454000.I978041ea4e6323f5a92d8721809f0fa44b9c2e03@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTI0NDU0MDAwLkk5NzgwNDFlYTRlNjMyM2Y1YTkyZDg3MjE4MDlmMGZhNDRiOWMyZTAzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8b3fa3c2e83d6ab232344640ffe076cff2a46467-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYiwD-000000002Or-2J5F
Subject: [Openvpn-devel] [M] Change in openvpn[master]: socket: pause the
 listeners when accept() runs out of resources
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
Content-Type: multipart/mixed; boundary="===============6527521551177849069=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6527521551177849069==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="wX5XEpGruPU="; charset=UTF-8

--wX5XEpGruPU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#4) to the change originally cre=
ated by Gianmarco De Gregori=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2210?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by R=C4=83zvan Cojocaru


Change subject: socket: pause the=
 listeners when accept() runs out of resources
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

socket: pause the listeners when accept(=
) runs out of resources

When accept() fails with EMFILE, Linux and FreeBSD=
 leave the pending
connection in the listen queue and the level-triggered l=
istener is
reported again on every wait=2E The server keeps creating and de=
stroying
an instance for it, never gets an empty event set, so the timers d=
o not
run and hand-window never reaps the idle connections that hold the
de=
scriptors: the server stays at 100% CPU, writes the failure to the log
in a=
 loop and stops serving new TCP and UDP clients until the peer
closes its c=
onnections=2E A management client connecting while the
descriptors are exha=
usted causes the same loop on the management
listener=2E

When accept() fai=
ls for lack of resources, stop polling the TCP
listeners and, in server mod=
e, the management listener for up to a
second=2E Clients may see failed con=
nections meanwhile, so log a warning,
at most once a minute=2E

GitHub: Ope=
nVPN/openvpn#1148
Change-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03
Sign=
ed-off-by: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
Acked-by: Razva=
n Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2210
Message-Id: <20261118175328=2E32744-1-gert@greenie=2Emu=
c=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcef=
orge=2Enet/msg41645=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=
=2Ede>
---
M src/openvpn/manage=2Ec
M src/openvpn/multi_io=2Ec
M src/openvp=
n/socket=2Ec
M src/openvpn/socket=2Eh
4 files changed, 91 insertions(+), 5 =
deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/c=
hanges/10/2210/4

diff --git a/src/openvpn/manage=2Ec b/src/openvpn/manage=
=2Ec
index 6adc2c4=2E=2E9028366 100644
--- a/src/openvpn/manage=2Ec
+++ b/s=
rc/openvpn/manage=2Ec
@@ -3316,6 +3316,18 @@
     msg(M_CLIENT, ">PASSWORD:=
Auth-Token:%s", token);
 }
 
+/**
+ * Track which event the management sock=
et is registered for in a persistent
+ * event set, so that event_ctl() is =
only called when it changes=2E
+ *
+ * @param persistent  The cached state,=
 or NULL if the event set is rebuilt
+ *                    before every wa=
it=2E
+ * @param n           The new state: 1 listening, 2 waiting to read =
from the
+ *                    client, 3 waiting to write to the client, 4=
 listening
+ *                    while accept() is paused for lack of reso=
urces=2E
+ *
+ * @return true if the socket must be registered again with e=
vent_ctl()=2E
+ */
 static inline bool
 man_persist_state(unsigned int *per=
sistent, const int n)
 {
@@ -3344,11 +3356,14 @@
         switch (man->conn=
ection=2Estate)
         {
             case MS_LISTEN:
-                if=
 (man_persist_state(persistent, 1))
+            {
+                const b=
ool paused =3D (man->settings=2Eflags & MF_SERVER) && socket_accept_paused(=
);
+                if (man_persist_state(persistent, paused ? 4 : 1))
    =
             {
-                    event_ctl(es, ev, EVENT_READ, arg);
+  =
                  event_ctl(es, ev, paused ? 0 : EVENT_READ, arg);
        =
         }
                 break;
+            }
 
             case MS_CC=
_WAIT_READ:
                 if (man_persist_state(persistent, 2))
@@ -3426=
,11 +3441,14 @@
     switch (man->connection=2Estate)
     {
         case =
MS_LISTEN:
-            if (man_persist_state(persistent, 1))
+        {
+ =
           const bool paused =3D (man->settings=2Eflags & MF_SERVER) && soc=
ket_accept_paused();
+            if (man_persist_state(persistent, paused =
? 4 : 1))
             {
-                event_ctl(es, man->connection=2Es=
d_top, EVENT_READ, arg);
+                event_ctl(es, man->connection=2Es=
d_top, paused ? 0 : EVENT_READ, arg);
             }
             break;
+ =
       }
 
         case MS_CC_WAIT_READ:
             if (man_persist_stat=
e(persistent, 2))
diff --git a/src/openvpn/multi_io=2Ec b/src/openvpn/multi=
_io=2Ec
index e07b691=2E=2Ec06fbda 100644
--- a/src/openvpn/multi_io=2Ec
++=
+ b/src/openvpn/multi_io=2Ec
@@ -187,10 +187,25 @@
         }
         else=
 if (!tuntap_is_dco_win(m->top=2Ec1=2Etuntap))
         {
-            sock=
et_set_listen_persistent(sock, m->multi_io->es, &sock->ev_arg);
+          =
  if (socket_accept_paused())
+            {
+                socket_unset_=
listen_persistent(sock, m->multi_io->es);
+            }
+            else
=
+            {
+                socket_set_listen_persistent(sock, m->multi=
_io->es, &sock->ev_arg);
+            }
         }
     }
 
+    const time=
_t delay =3D socket_accept_paused();
+    if (delay && m->top=2Ec2=2Etimeva=
l=2Etv_sec >=3D delay)
+    {
+        m->top=2Ec2=2Etimeval=2Etv_sec =3D (=
tv_sec_t)delay;
+        m->top=2Ec2=2Etimeval=2Etv_usec =3D 0;
+        m-=
>earliest_wakeup =3D NULL;
+    }
+
     tun_set(m->top=2Ec1=2Etuntap, m->m=
ulti_io->es, EVENT_READ, MULTI_IO_TUN, persistent);
 #if defined(ENABLE_DCO=
)
     dco_event_set(&m->top=2Ec1=2Etuntap->dco, m->multi_io->es, MULTI_IO_=
DCO);
diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index 36=
cb0e5=2E=2E27b4236 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/so=
cket=2Ec
@@ -425,6 +425,38 @@
     gc_free(&gc);
 }
 
+/* accept() failed f=
or lack of resources: no new accept() before this time */
+static time_t ac=
cept_resume =3D 0;       /* GLOBAL */
+static time_t accept_pause_logged =
=3D 0; /* GLOBAL */
+
+static void
+accept_check_resources(const int err)
+=
{
+#ifdef _WIN32
+    const bool out_of_resources =3D (err =3D=3D WSAEMFILE=
 || err =3D=3D WSAENOBUFS);
+#else
+    const bool out_of_resources =3D
+  =
      (err =3D=3D EMFILE || err =3D=3D ENFILE || err =3D=3D ENOBUFS || err =
=3D=3D ENOMEM);
+#endif
+    if (out_of_resources)
+    {
+        accept_r=
esume =3D now + 1;
+        if (now >=3D accept_pause_logged + 60)
+       =
 {
+            msg(M_WARN, "WARNING: out of resources to accept new connec=
tions, not accepting any "
+                        "for a second=2E New co=
nnections may fail meanwhile; check the open files "
+                     =
   "limit=2E This message is shown at most once a minute=2E");
+           =
 accept_pause_logged =3D now;
+        }
+    }
+}
+
+time_t
+socket_accept=
_paused(void)
+{
+    return now < accept_resume ? accept_resume - now : 0;=

+}
+
 #if defined(__GNUC__) || defined(__clang__)
 #pragma GCC diagnostic =
push
 #pragma GCC diagnostic ignored "-Wsign-conversion"
@@ -459,6 +491,10 =
@@
     else
     {
         new_sd =3D accept(sd, &act->dest=2Eaddr=2Esa, =
&remote_len);
+        if (!socket_defined(new_sd))
+        {
+           =
 accept_check_resources(openvpn_errno());
+        }
     }
 
 #if 0 /* For=
 debugging only, test the effect of accept() failures */
@@ -2705,6 +2741,1=
0 @@
          * scripts don't have access to it */
         set_cloexec(re=
t);
     }
+    else
+    {
+        accept_check_resources(openvpn_errno()=
);
+    }
     return ret;
 }
 
diff --git a/src/openvpn/socket=2Eh b/src/o=
penvpn/socket=2Eh
index 084b9cc=2E=2Ecc9519b 100644
--- a/src/openvpn/socke=
t=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -417,6 +417,9 @@
                    =
                              const char *bind_dev, struct addrinfo *bind_a=
ddr,
                                                  bool bind_ipv6_only,=
 bool optional);
 
+/* Seconds left before accept() is retried after it fai=
led for lack of resources */
+time_t socket_accept_paused(void);
+
 socket_=
descriptor_t socket_do_accept(socket_descriptor_t sd, struct link_socket_ac=
tual *act,
                                      const bool nowait);
 
@@ -=
853,6 +856,16 @@
 }
 
 static inline void
+socket_unset_listen_persistent(s=
truct link_socket *sock, struct event_set *es)
+{
+    if (sock && sock->li=
sten_persistent_queued)
+    {
+        event_del(es, socket_listen_event_h=
andle(sock));
+        sock->listen_persistent_queued =3D false;
+    }
+}
=
+
+static inline void
 socket_reset_listen_persistent(struct link_socket *s=
ock)
 {
 #ifdef _WIN32

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2210?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Cha=
nge-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03
Gerrit-Change-Number: 221=
0
Gerrit-PatchSet: 4
Gerrit-Owner: Gianmarco De Gregori <gianmarco@mandelbi=
t=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zv=
an Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel=
@lists=2Esourceforge=2Enet>

--wX5XEpGruPU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #4</strong> to the change originally created by Gian=
marco De Gregori=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2210?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre clas=
s=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wr=
ap;">socket: pause the listeners when accept() runs out of resources<br><br=
>When accept() fails with EMFILE, Linux and FreeBSD leave the pending<br>co=
nnection in the listen queue and the level-triggered listener is<br>reporte=
d again on every wait=2E The server keeps creating and destroying<br>an ins=
tance for it, never gets an empty event set, so the timers do not<br>run an=
d hand-window never reaps the idle connections that hold the<br>descriptors=
: the server stays at 100% CPU, writes the failure to the log<br>in a loop =
and stops serving new TCP and UDP clients until the peer<br>closes its conn=
ections=2E A management client connecting while the<br>descriptors are exha=
usted causes the same loop on the management<br>listener=2E<br><br>When acc=
ept() fails for lack of resources, stop polling the TCP<br>listeners and, i=
n server mode, the management listener for up to a<br>second=2E Clients may=
 see failed connections meanwhile, so log a warning,<br>at most once a minu=
te=2E<br><br>GitHub: OpenVPN/openvpn#1148<br>Change-Id: I978041ea4e6323f5a9=
2d8721809f0fa44b9c2e03<br>Signed-off-by: Gianmarco De Gregori &lt;gianmarco=
@mandelbit=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg=
&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2210<br>Mess=
age-Id: &lt;20261118175328=2E32744-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: ht=
tps://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg4=
1645=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<=
br>---<br>M src/openvpn/manage=2Ec<br>M src/openvpn/multi_io=2Ec<br>M src/o=
penvpn/socket=2Ec<br>M src/openvpn/socket=2Eh<br>4 files changed, 91 insert=
ions(+), 5 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2E=
openvpn=2Enet:29418/openvpn refs/changes/10/2210/4</pre><pre style=3D"font-=
family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src=
/openvpn/manage=2Ec b/src/openvpn/manage=2Ec</span><br><span>index 6adc2c4=
=2E=2E9028366 100644</span><br><span>--- a/src/openvpn/manage=2Ec</span><br=
><span>+++ b/src/openvpn/manage=2Ec</span><br><span>@@ -3316,6 +3316,18 @@<=
/span><br><span>     msg(M_CLIENT, &quot;&gt;PASSWORD:Auth-Token:%s&quot;, =
token);</span><br><span> }</span><br><span> </span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * Track which event the management socket is registered for in a =
persistent</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * event =
set, so that event_ctl() is only called when it changes=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * @param persistent  The cached state, or NULL if th=
e event set is rebuilt</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *                    before every wait=2E</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * @param n           The new state: 1 listening,=
 2 waiting to read from the</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *                    client, 3 waiting to write to the client, 4 l=
istening</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *         =
           while accept() is paused for lack of resources=2E</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * @return true if the socket must be registered ag=
ain with event_ctl()=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ */</span><br><span> static inline bool</span><br><span> man_persist_st=
ate(unsigned int *persistent, const int n)</span><br><span> {</span><br><sp=
an>@@ -3344,11 +3356,14 @@</span><br><span>         switch (man-&gt;connect=
ion=2Estate)</span><br><span>         {</span><br><span>             case M=
S_LISTEN:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
    if (man_persist_state(persistent, 1))</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+                const bool paused =3D (man-&gt;settings=2Ef=
lags &amp; MF_SERVER) &amp;&amp; socket_accept_paused();</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                if (man_persist_state(=
persistent, paused ? 4 : 1))</span><br><span>                 {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-                    event_ctl(es,=
 ev, EVENT_READ, arg);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                    event_ctl(es, ev, paused ? 0 : EVENT_READ, arg);</sp=
an><br><span>                 }</span><br><span>                 break;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br=
><span> </span><br><span>             case MS_CC_WAIT_READ:</span><br><span=
>                 if (man_persist_state(persistent, 2))</span><br><span>@@ =
-3426,11 +3441,14 @@</span><br><span>     switch (man-&gt;connection=2Estat=
e)</span><br><span>     {</span><br><span>         case MS_LISTEN:</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-            if (man_persist_st=
ate(persistent, 1))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  const bool paused =3D (man-&gt;settings=2Eflags &amp; MF_SERVER) &amp;&am=
p; socket_accept_paused();</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            if (man_persist_state(persistent, paused ? 4 : 1))</span=
><br><span>             {</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-                event_ctl(es, man-&gt;connection=2Esd_top, EVENT_READ, =
arg);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
  event_ctl(es, man-&gt;connection=2Esd_top, paused ? 0 : EVENT_READ, arg);=
</span><br><span>             }</span><br><span>             break;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span> =
</span><br><span>         case MS_CC_WAIT_READ:</span><br><span>           =
  if (man_persist_state(persistent, 2))</span><br><span>diff --git a/src/op=
envpn/multi_io=2Ec b/src/openvpn/multi_io=2Ec</span><br><span>index e07b691=
=2E=2Ec06fbda 100644</span><br><span>--- a/src/openvpn/multi_io=2Ec</span><=
br><span>+++ b/src/openvpn/multi_io=2Ec</span><br><span>@@ -187,10 +187,25 =
@@</span><br><span>         }</span><br><span>         else if (!tuntap_is_=
dco_win(m-&gt;top=2Ec1=2Etuntap))</span><br><span>         {</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-            socket_set_listen_persis=
tent(sock, m-&gt;multi_io-&gt;es, &amp;sock-&gt;ev_arg);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            if (socket_accept_paused()=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                socket_u=
nset_listen_persistent(sock, m-&gt;multi_io-&gt;es);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            else</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                socket_set_listen_persistent(sock, m-&gt=
;multi_io-&gt;es, &amp;sock-&gt;ev_arg);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            }</span><br><span>         }</span><br><sp=
an>     }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    const time_t delay =3D socket_accept_paused();</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (delay &amp;&amp; m-&gt;top=
=2Ec2=2Etimeval=2Etv_sec &gt;=3D delay)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        m-&gt;top=2Ec2=2Etimeval=2Etv_sec =3D (tv_sec_t)delay;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        m-&gt;top=2Ec2=2Et=
imeval=2Etv_usec =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        m-&gt;earliest_wakeup =3D NULL;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span>     tun_set(m-&gt;top=2Ec1=2Etuntap, m-&gt;mult=
i_io-&gt;es, EVENT_READ, MULTI_IO_TUN, persistent);</span><br><span> #if de=
fined(ENABLE_DCO)</span><br><span>     dco_event_set(&amp;m-&gt;top=2Ec1=2E=
tuntap-&gt;dco, m-&gt;multi_io-&gt;es, MULTI_IO_DCO);</span><br><span>diff =
--git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</span><br><span>ind=
ex 36cb0e5=2E=2E27b4236 100644</span><br><span>--- a/src/openvpn/socket=2Ec=
</span><br><span>+++ b/src/openvpn/socket=2Ec</span><br><span>@@ -425,6 +42=
5,38 @@</span><br><span>     gc_free(&amp;gc);</span><br><span> }</span><br=
><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* accept()=
 failed for lack of resources: no new accept() before this time */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+static time_t accept_resume =
=3D 0;       /* GLOBAL */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+static time_t accept_pause_logged =3D 0; /* GLOBAL */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+accept_check_resources(const int err)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#ifdef _WIN32</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    const bool out_of_resources =3D (err =3D=3D WSAEMFILE || err =3D=
=3D WSAENOBUFS);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#el=
se</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const bool ou=
t_of_resources =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       (err =3D=3D EMFILE || err =3D=3D ENFILE || err =3D=3D ENOBUFS || err=
 =3D=3D ENOMEM);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#en=
dif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (out_of_r=
esources)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        accept_resume =
=3D now + 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 if (now &gt;=3D accept_pause_logged + 60)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            msg(M_WARN, &quot;WARNING: out of resources to acc=
ept new connections, not accepting any &quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                        &quot;for a second=2E New=
 connections may fail meanwhile; check the open files &quot;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                        &quot;limi=
t=2E This message is shown at most once a minute=2E&quot;);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            accept_pause_logged =3D=
 now;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
time_t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+socket_accept=
_paused(void)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    return now &lt; acce=
pt_resume ? accept_resume - now : 0;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span> #if defined(__GNUC__) || defined(__clang__)</span><br><spa=
n> #pragma GCC diagnostic push</span><br><span> #pragma GCC diagnostic igno=
red &quot;-Wsign-conversion&quot;</span><br><span>@@ -459,6 +491,10 @@</spa=
n><br><span>     else</span><br><span>     {</span><br><span>         new_s=
d =3D accept(sd, &amp;act-&gt;dest=2Eaddr=2Esa, &amp;remote_len);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        if (!socket_defined(n=
ew_sd))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            accept_che=
ck_resources(openvpn_errno());</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        }</span><br><span>     }</span><br><span> </span><br><sp=
an> #if 0 /* For debugging only, test the effect of accept() failures */</s=
pan><br><span>@@ -2705,6 +2741,10 @@</span><br><span>          * scripts do=
n&#39;t have access to it */</span><br><span>         set_cloexec(ret);</sp=
an><br><span>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        accept_check_reso=
urces(openvpn_errno());</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span>     return ret;</span><br><span> }</span><br><sp=
an> </span><br><span>diff --git a/src/openvpn/socket=2Eh b/src/openvpn/sock=
et=2Eh</span><br><span>index 084b9cc=2E=2Ecc9519b 100644</span><br><span>--=
- a/src/openvpn/socket=2Eh</span><br><span>+++ b/src/openvpn/socket=2Eh</sp=
an><br><span>@@ -417,6 +417,9 @@</span><br><span>                          =
                        const char *bind_dev, struct addrinfo *bind_addr,</=
span><br><span>                                                  bool bind_=
ipv6_only, bool optional);</span><br><span> </span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+/* Seconds left before accept() is retried after i=
t failed for lack of resources */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+time_t socket_accept_paused(void);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span> socket_descriptor_t socket_d=
o_accept(socket_descriptor_t sd, struct link_socket_actual *act,</span><br>=
<span>                                      const bool nowait);</span><br><=
span> </span><br><span>@@ -853,6 +856,16 @@</span><br><span> }</span><br><s=
pan> </span><br><span> static inline void</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+socket_unset_listen_persistent(struct link_socket *so=
ck, struct event_set *es)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (sock=
 &amp;&amp; sock-&gt;listen_persistent_queued)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        event_del(es, socket_listen_event_handle(sock));</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        sock-&gt;listen_p=
ersistent_queued =3D false;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static inline void</span><br><span> socke=
t_reset_listen_persistent(struct link_socket *sock)</span><br><span> {</spa=
n><br><span> #ifdef _WIN32</span><br></pre><p>To view, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2210?usp=3Demail">change 2210</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2210?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I9=
78041ea4e6323f5a92d8721809f0fa44b9c2e03 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2210 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Gianmarco De Greg=
ori &lt;gianmarco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Em=
uc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; =
</div>

</body></html>
--wX5XEpGruPU=--


--===============6527521551177849069==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6527521551177849069==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6527521551177849069==--

