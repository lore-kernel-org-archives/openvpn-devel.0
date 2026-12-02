Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C02606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=X8e3wD4L;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ljVuAW2Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SA/68mDq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Cm6fzNbV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RaepIuqM88Yn4SmKEJWLSxcIEBvftPd3YdzMuS+HCQo=; b=X8e3wD4LxFeiDyreelZMdibmNN
	UdgqQM6lQadGn2JTBNWbYB67O8CqWq0v1DzIhCitxijR442EVbNJbZ1b+OjbQPYozihOGuZLa12IK
	cR/Yp3jKhbVNuonNHtz+uagh7CgdWvoJ4L3bBdgkKCTFzgmbLrtgWefMirEk5wTfcf2U=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYiwH-000000004I5-0wfT;
	Wed, 02 Dec 2026 11:55:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYiwG-000000004Hr-0OT3
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:55:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4KST/2XMs+yp142j5RlhQFWV0yBUNak4RkSzaaDY0Jw=; b=ljVuAW2QTMyqMZqswxMPKmIfMl
 36LEIWMAmHCgTr6LfQX4H1lcjOHO2HYWu020eoCsfMkQ3az/BcE+QgFzxXtSDbrf/i9skyjAGgy45
 i9b3nmpIs6OBCfFckZUHbRaGXlSmQqlYLqcSs4VIhkT0JhN3TS0t6uHPnjBM2KqqX8dU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4KST/2XMs+yp142j5RlhQFWV0yBUNak4RkSzaaDY0Jw=; b=SA/68mDqywxJ6eSmYh2HdRubOo
 PW8iHacYsEPkcqSutvD1Vdcotofmx0Flbta5bIR9ZWbENzAMHEWljcbt02a1ZFb1bdifYhtg7iuhb
 9DNjFziso7f8KOEjYqXcUIyRiX4Jb/RfL+rwPDYpFqwZ5Gm3Mn9l02l21dgnB0qLUWok=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYiwE-000000002P0-0YAH for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:55:56 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so116184755e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 03:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796212547; x=1796817347; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4KST/2XMs+yp142j5RlhQFWV0yBUNak4RkSzaaDY0Jw=;
 b=Cm6fzNbVo2yb8OLvmzapyijka3LpKPvkj7Fg7AtMOOS2xrcyo1qGNUI3ShB2CnrYxA
 r17EegiP6HErIA/HEST+5GlB06wYJV/tUA4UImZyCb/d0gJC+4450WqrpGAffkYLkWYZ
 eSzhVAnLjpqNBSgAO8PaqNxd+niN6LpXkROaQpAKp1MtsLiAIxQ8+gefDxTkWVoEIjKB
 gULfF4qSmpbe2WD88meDayXpEMns2JE44XOrTHX2YIdbAKILMXSVGOfWCV4UKT1Lc0Bv
 8dBTqHvXb1dK1BT/hS+lieEk1Ab8sF40AmmBqCVns0+pq1DI5vKhYBqhdQo66ZlOWo5F
 QHtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796212547; x=1796817347;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=4KST/2XMs+yp142j5RlhQFWV0yBUNak4RkSzaaDY0Jw=;
 b=2tyFsh44aEBEX1Z6sKsAhOXqVDQldbUBA7x0aHEHgyKQfxAajEawgCTyQv7+MLJ7jV
 vTJz5TZGOctkrsdLO6nRP4fRZAZjRoUWT1xSfJr+KjuJhCKrMtTYy6Wk9OO72Ua2oUj5
 KRtgUTgB9IbHcRrvqz/L8TKLw+1jy67Dt+R7DLzXgucd5KxgQme3nu5d8wTzyAfdEDS+
 qa2c2NrEnhS3fql7HU3EhHZtQqJinYuqLJWhOMAjF0xy3d4E6XTdqLPMybVzRJzHrrvw
 wO+yEFYmKMAhG8Ns9k+mMt0IkCVdCuLZg3KI0FwfZ63yOlvozzVO0Eqs0vj60uqw37iY
 oOmw==
X-Forwarded-Encrypted: i=1;
 AL+hErEzWpW5HBNMYbIQcFbBdgw7BfkHkI0y9yvTka+E83e/ljwmBBiZJsRqwUFKNX5EeVbnPuCW/ghnsfbP03HL@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9TarU4RYABd+oIfPMptlVslZFTRaLYxxFamJVGI7SWo+LHWjFl
 H3xaEsVpe71hhKL7PxdvGsQFmLWPPLLO28jEQkFjMt9MZfb/bPPY3DPhTm3h1aI7ApNrdAnhRgs
 Y61/6gJkmwPat9o5CdLd+TqVGMvrZ8Nyv8tHJPp32rsBReUu07pceYK9Yq3u1YI+VBYAg
X-Gm-Gg: AZFdTZeOpOpjrNBp56TPoyjytuxMvTmD05GcJ0Z4N63DKQ6T7IM/nKDCiYxF8ngS76A
 cqJUuZTmSHf0L4ppdS1IlsKWwZgSz5fFowt6PsNkME0JeQeonEkQlL+JBbuYnIbB9ZRj7jxygP8
 yG33BQcozoDwxVJcVjs1AbrkwpdLdqnpXcyvQtQTbCc6Mpy9qp1GC60bx22oYkVKkb2xBJjNgPk
 TTbRm2xIaY0PMFXcmGHn5Rz4C0QdPTdNiyAK9wpZbR1hpoxQt3d3ZePpE5X+782HKMpfJ9V2NaT
 GqW8EpxItLVnTx5IFOc760kdoR5hpfE2/Vua+WHMqPozJa0KT5sXIcPWRpxnEirHNOtRle+N1rj
 cDW7jWlYzx6EK4wk1hJ24rtolqUOoE2Bpgr96CO0wWAPrX6GRa//83iKNj+/6pC6B20U4W8B9Qs
 eaCuHbQke/5MvCcjsEhhelD8OZZqd/hz4RbLsjzBDKB3cSWUzzlUOsgkeRZTDmpUnA5SA938Jd3
 /bpr7dOx0cV49BWIgHmUGoqY6TUt+B5+4TLE706dAC5RCHhu5agBw4jOCBdrJPR2VA+mKWrI7Qh
 EDPe7fRhyyyvoQ/Pxntt8WqTPTm/oaA5ys/zLLLqCquLo3xhzIUNgES/dgNOA7PZpOVg9m0OT04
 E6fkXaVCDKwLE8VRMEJiurEgOtJav2qHZ3bwow6/wwJTYUuQmcjV9EXjdS8YkqPWs/LQqFWejlS
 dcd72UL47Zn6DUxA==
X-Received: by 2002:a05:600c:4689:b0:4bb:d8f0:20a4 with SMTP id
 5b1f17b1804b1-4bbd8f021b1mr26495205e9.26.1796212547322; 
 Wed, 02 Dec 2026 03:55:47 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bba6a0d65fsm614700575e9.3.2026.12.02.03.55.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:55:47 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 11:55:46 +0000
To: Gianmarco De Gregori <gianmarco@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03
X-Gerrit-Change-Number: 2210
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2210?usp=email>
X-Gerrit-Commit: eea8240de4612635df7705bf62d42a49e82e91ef
In-Reply-To: <gerrit.1794924454000.I978041ea4e6323f5a92d8721809f0fa44b9c2e03@gerrit.openvpn.net>
References: <gerrit.1794924454000.I978041ea4e6323f5a92d8721809f0fa44b9c2e03@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTI0NDU0MDAwLkk5NzgwNDFlYTRlNjMyM2Y1YTkyZDg3MjE4MDlmMGZhNDRiOWMyZTAzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8b3fa3c2e83d6ab232344640ffe076cff2a46467-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYiwE-000000002P0-0YAH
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2635135557078073131=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2635135557078073131==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="i3Y/oS02uS4="; charset=UTF-8

--i3Y/oS02uS4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2210?usp=3Demail )

Change subject: socket: pause the listeners=
 when accept() runs out of resources
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

socket: pause the listeners when accept() runs ou=
t of resources

When accept() fails with EMFILE, Linux and FreeBSD leave th=
e pending
connection in the listen queue and the level-triggered listener i=
s
reported again on every wait=2E The server keeps creating and destroying
=
an instance for it, never gets an empty event set, so the timers do not
run=
 and hand-window never reaps the idle connections that hold the
descriptors=
: the server stays at 100% CPU, writes the failure to the log
in a loop and=
 stops serving new TCP and UDP clients until the peer
closes its connection=
s=2E A management client connecting while the
descriptors are exhausted cau=
ses the same loop on the management
listener=2E

When accept() fails for la=
ck of resources, stop polling the TCP
listeners and, in server mode, the ma=
nagement listener for up to a
second=2E Clients may see failed connections =
meanwhile, so log a warning,
at most once a minute=2E

GitHub: OpenVPN/open=
vpn#1148
Change-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03
Signed-off-by=
: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
Acked-by: Razvan Cojocar=
u <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2210
Message-Id: <20261118175328=2E32744-1-gert@greenie=2Emuc=2Ede>
U=
RL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Ene=
t/msg41645=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---=

M src/openvpn/manage=2Ec
M src/openvpn/multi_io=2Ec
M src/openvpn/socket=
=2Ec
M src/openvpn/socket=2Eh
4 files changed, 91 insertions(+), 5 deletion=
s(-)




diff --git a/src/openvpn/manage=2Ec b/src/openvpn/manage=2Ec
index=
 6adc2c4=2E=2E9028366 100644
--- a/src/openvpn/manage=2Ec
+++ b/src/openvpn=
/manage=2Ec
@@ -3316,6 +3316,18 @@
     msg(M_CLIENT, ">PASSWORD:Auth-Token=
:%s", token);
 }
 
+/**
+ * Track which event the management socket is regi=
stered for in a persistent
+ * event set, so that event_ctl() is only calle=
d when it changes=2E
+ *
+ * @param persistent  The cached state, or NULL i=
f the event set is rebuilt
+ *                    before every wait=2E
+ * =
@param n           The new state: 1 listening, 2 waiting to read from the
+=
 *                    client, 3 waiting to write to the client, 4 listening=

+ *                    while accept() is paused for lack of resources=2E
+=
 *
+ * @return true if the socket must be registered again with event_ctl()=
=2E
+ */
 static inline bool
 man_persist_state(unsigned int *persistent, c=
onst int n)
 {
@@ -3344,11 +3356,14 @@
         switch (man->connection=2Es=
tate)
         {
             case MS_LISTEN:
-                if (man_pers=
ist_state(persistent, 1))
+            {
+                const bool paused=
 =3D (man->settings=2Eflags & MF_SERVER) && socket_accept_paused();
+      =
          if (man_persist_state(persistent, paused ? 4 : 1))
              =
   {
-                    event_ctl(es, ev, EVENT_READ, arg);
+            =
        event_ctl(es, ev, paused ? 0 : EVENT_READ, arg);
                 }=

                 break;
+            }
 
             case MS_CC_WAIT_READ=
:
                 if (man_persist_state(persistent, 2))
@@ -3426,11 +3441,=
14 @@
     switch (man->connection=2Estate)
     {
         case MS_LISTEN:=

-            if (man_persist_state(persistent, 1))
+        {
+           =
 const bool paused =3D (man->settings=2Eflags & MF_SERVER) && socket_accept=
_paused();
+            if (man_persist_state(persistent, paused ? 4 : 1))
=
             {
-                event_ctl(es, man->connection=2Esd_top, EVE=
NT_READ, arg);
+                event_ctl(es, man->connection=2Esd_top, pau=
sed ? 0 : EVENT_READ, arg);
             }
             break;
+        }
 =

         case MS_CC_WAIT_READ:
             if (man_persist_state(persiste=
nt, 2))
diff --git a/src/openvpn/multi_io=2Ec b/src/openvpn/multi_io=2Ec
in=
dex e07b691=2E=2Ec06fbda 100644
--- a/src/openvpn/multi_io=2Ec
+++ b/src/op=
envpn/multi_io=2Ec
@@ -187,10 +187,25 @@
         }
         else if (!tunt=
ap_is_dco_win(m->top=2Ec1=2Etuntap))
         {
-            socket_set_lis=
ten_persistent(sock, m->multi_io->es, &sock->ev_arg);
+            if (sock=
et_accept_paused())
+            {
+                socket_unset_listen_per=
sistent(sock, m->multi_io->es);
+            }
+            else
+         =
   {
+                socket_set_listen_persistent(sock, m->multi_io->es, &=
sock->ev_arg);
+            }
         }
     }
 
+    const time_t delay =
=3D socket_accept_paused();
+    if (delay && m->top=2Ec2=2Etimeval=2Etv_se=
c >=3D delay)
+    {
+        m->top=2Ec2=2Etimeval=2Etv_sec =3D (tv_sec_t)=
delay;
+        m->top=2Ec2=2Etimeval=2Etv_usec =3D 0;
+        m->earliest=
_wakeup =3D NULL;
+    }
+
     tun_set(m->top=2Ec1=2Etuntap, m->multi_io->=
es, EVENT_READ, MULTI_IO_TUN, persistent);
 #if defined(ENABLE_DCO)
     dc=
o_event_set(&m->top=2Ec1=2Etuntap->dco, m->multi_io->es, MULTI_IO_DCO);
dif=
f --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index 36cb0e5=2E=
=2E27b4236 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec=

@@ -425,6 +425,38 @@
     gc_free(&gc);
 }
 
+/* accept() failed for lack =
of resources: no new accept() before this time */
+static time_t accept_res=
ume =3D 0;       /* GLOBAL */
+static time_t accept_pause_logged =3D 0; /* =
GLOBAL */
+
+static void
+accept_check_resources(const int err)
+{
+#ifdef =
_WIN32
+    const bool out_of_resources =3D (err =3D=3D WSAEMFILE || err =
=3D=3D WSAENOBUFS);
+#else
+    const bool out_of_resources =3D
+        (e=
rr =3D=3D EMFILE || err =3D=3D ENFILE || err =3D=3D ENOBUFS || err =3D=3D E=
NOMEM);
+#endif
+    if (out_of_resources)
+    {
+        accept_resume =
=3D now + 1;
+        if (now >=3D accept_pause_logged + 60)
+        {
+  =
          msg(M_WARN, "WARNING: out of resources to accept new connections,=
 not accepting any "
+                        "for a second=2E New connecti=
ons may fail meanwhile; check the open files "
+                        "li=
mit=2E This message is shown at most once a minute=2E");
+            accep=
t_pause_logged =3D now;
+        }
+    }
+}
+
+time_t
+socket_accept_pause=
d(void)
+{
+    return now < accept_resume ? accept_resume - now : 0;
+}
+
=
 #if defined(__GNUC__) || defined(__clang__)
 #pragma GCC diagnostic push
 =
#pragma GCC diagnostic ignored "-Wsign-conversion"
@@ -459,6 +491,10 @@
   =
  else
     {
         new_sd =3D accept(sd, &act->dest=2Eaddr=2Esa, &remot=
e_len);
+        if (!socket_defined(new_sd))
+        {
+            accep=
t_check_resources(openvpn_errno());
+        }
     }
 
 #if 0 /* For debug=
ging only, test the effect of accept() failures */
@@ -2705,6 +2741,10 @@
 =
         * scripts don't have access to it */
         set_cloexec(ret);
  =
   }
+    else
+    {
+        accept_check_resources(openvpn_errno());
+  =
  }
     return ret;
 }
 
diff --git a/src/openvpn/socket=2Eh b/src/openvpn=
/socket=2Eh
index 084b9cc=2E=2Ecc9519b 100644
--- a/src/openvpn/socket=2Eh
=
+++ b/src/openvpn/socket=2Eh
@@ -417,6 +417,9 @@
                          =
                        const char *bind_dev, struct addrinfo *bind_addr,
 =
                                                 bool bind_ipv6_only, bool =
optional);
 
+/* Seconds left before accept() is retried after it failed fo=
r lack of resources */
+time_t socket_accept_paused(void);
+
 socket_descri=
ptor_t socket_do_accept(socket_descriptor_t sd, struct link_socket_actual *=
act,
                                      const bool nowait);
 
@@ -853,6 =
+856,16 @@
 }
 
 static inline void
+socket_unset_listen_persistent(struct =
link_socket *sock, struct event_set *es)
+{
+    if (sock && sock->listen_p=
ersistent_queued)
+    {
+        event_del(es, socket_listen_event_handle(=
sock));
+        sock->listen_persistent_queued =3D false;
+    }
+}
+
+sta=
tic inline void
 socket_reset_listen_persistent(struct link_socket *sock)
 =
{
 #ifdef _WIN32

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2210?usp=3Demail
To unsubscribe, or for help writing mail filters, vis=
it https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType:=
 merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I97=
8041ea4e6323f5a92d8721809f0fa44b9c2e03
Gerrit-Change-Number: 2210
Gerrit-Pa=
tchSet: 4
Gerrit-Owner: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
Ge=
rrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: G=
ert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru=
 <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>

--i3Y/oS02uS4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2210?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">socket: pause the listeners when a=
ccept() runs out of resources<br><br>When accept() fails with EMFILE, Linux=
 and FreeBSD leave the pending<br>connection in the listen queue and the le=
vel-triggered listener is<br>reported again on every wait=2E The server kee=
ps creating and destroying<br>an instance for it, never gets an empty event=
 set, so the timers do not<br>run and hand-window never reaps the idle conn=
ections that hold the<br>descriptors: the server stays at 100% CPU, writes =
the failure to the log<br>in a loop and stops serving new TCP and UDP clien=
ts until the peer<br>closes its connections=2E A management client connecti=
ng while the<br>descriptors are exhausted causes the same loop on the manag=
ement<br>listener=2E<br><br>When accept() fails for lack of resources, stop=
 polling the TCP<br>listeners and, in server mode, the management listener =
for up to a<br>second=2E Clients may see failed connections meanwhile, so l=
og a warning,<br>at most once a minute=2E<br><br>GitHub: OpenVPN/openvpn#11=
48<br>Change-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03<br>Signed-off-by=
: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt;<br>Acked-by: Razva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2210<br>Message-Id: &lt;20261118175328=2E32744-1-ge=
rt@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-=
devel@lists=2Esourceforge=2Enet/msg41645=2Ehtml<br>Signed-off-by: Gert Doer=
ing &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/manage=2Ec<br>M=
 src/openvpn/multi_io=2Ec<br>M src/openvpn/socket=2Ec<br>M src/openvpn/sock=
et=2Eh<br>4 files changed, 91 insertions(+), 5 deletions(-)<br><br></pre>
<=
pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><spa=
n>diff --git a/src/openvpn/manage=2Ec b/src/openvpn/manage=2Ec</span><br><s=
pan>index 6adc2c4=2E=2E9028366 100644</span><br><span>--- a/src/openvpn/man=
age=2Ec</span><br><span>+++ b/src/openvpn/manage=2Ec</span><br><span>@@ -33=
16,6 +3316,18 @@</span><br><span>     msg(M_CLIENT, &quot;&gt;PASSWORD:Auth=
-Token:%s&quot;, token);</span><br><span> }</span><br><span> </span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * Track which event the management socket is reg=
istered for in a persistent</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * event set, so that event_ctl() is only called when it changes=2E=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * @param persistent  The cached sta=
te, or NULL if the event set is rebuilt</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *                    before every wait=2E</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * @param n           The new st=
ate: 1 listening, 2 waiting to read from the</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ *                    client, 3 waiting to write t=
o the client, 4 listening</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *                    while accept() is paused for lack of resources=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * @return true if the socket mus=
t be registered again with event_ctl()=2E</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ */</span><br><span> static inline bool</span><br><sp=
an> man_persist_state(unsigned int *persistent, const int n)</span><br><spa=
n> {</span><br><span>@@ -3344,11 +3356,14 @@</span><br><span>         switc=
h (man-&gt;connection=2Estate)</span><br><span>         {</span><br><span> =
            case MS_LISTEN:</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                if (man_persist_state(persistent, 1))</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                const bool paused =3D (ma=
n-&gt;settings=2Eflags &amp; MF_SERVER) &amp;&amp; socket_accept_paused();<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                if (=
man_persist_state(persistent, paused ? 4 : 1))</span><br><span>            =
     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-               =
     event_ctl(es, ev, EVENT_READ, arg);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                    event_ctl(es, ev, paused ? 0 : EVE=
NT_READ, arg);</span><br><span>                 }</span><br><span>         =
        break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       }</span><br><span> </span><br><span>             case MS_CC_WAIT_REA=
D:</span><br><span>                 if (man_persist_state(persistent, 2))</=
span><br><span>@@ -3426,11 +3441,14 @@</span><br><span>     switch (man-&gt=
;connection=2Estate)</span><br><span>     {</span><br><span>         case M=
S_LISTEN:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
if (man_persist_state(persistent, 1))</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            const bool paused =3D (man-&gt;settings=2Eflags &amp; M=
F_SERVER) &amp;&amp; socket_accept_paused();</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            if (man_persist_state(persistent, paus=
ed ? 4 : 1))</span><br><span>             {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-                event_ctl(es, man-&gt;connection=2Esd=
_top, EVENT_READ, arg);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                event_ctl(es, man-&gt;connection=2Esd_top, paused ? 0 :=
 EVENT_READ, arg);</span><br><span>             }</span><br><span>         =
    break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }=
</span><br><span> </span><br><span>         case MS_CC_WAIT_READ:</span><br=
><span>             if (man_persist_state(persistent, 2))</span><br><span>d=
iff --git a/src/openvpn/multi_io=2Ec b/src/openvpn/multi_io=2Ec</span><br><=
span>index e07b691=2E=2Ec06fbda 100644</span><br><span>--- a/src/openvpn/mu=
lti_io=2Ec</span><br><span>+++ b/src/openvpn/multi_io=2Ec</span><br><span>@=
@ -187,10 +187,25 @@</span><br><span>         }</span><br><span>         el=
se if (!tuntap_is_dco_win(m-&gt;top=2Ec1=2Etuntap))</span><br><span>       =
  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            socket=
_set_listen_persistent(sock, m-&gt;multi_io-&gt;es, &amp;sock-&gt;ev_arg);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (sock=
et_accept_paused())</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
          socket_unset_listen_persistent(sock, m-&gt;multi_io-&gt;es);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            else</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                socket_set_listen_persi=
stent(sock, m-&gt;multi_io-&gt;es, &amp;sock-&gt;ev_arg);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span>       =
  }</span><br><span>     }</span><br><span> </span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    const time_t delay =3D socket_accept_paused();=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (delay &amp;=
&amp; m-&gt;top=2Ec2=2Etimeval=2Etv_sec &gt;=3D delay)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        m-&gt;top=2Ec2=2Etimeval=2Etv_sec =3D (tv_sec_=
t)delay;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        m-&=
gt;top=2Ec2=2Etimeval=2Etv_usec =3D 0;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        m-&gt;earliest_wakeup =3D NULL;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span>     tun_set(m-&gt;top=2Ec1=2Etun=
tap, m-&gt;multi_io-&gt;es, EVENT_READ, MULTI_IO_TUN, persistent);</span><b=
r><span> #if defined(ENABLE_DCO)</span><br><span>     dco_event_set(&amp;m-=
&gt;top=2Ec1=2Etuntap-&gt;dco, m-&gt;multi_io-&gt;es, MULTI_IO_DCO);</span>=
<br><span>diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</spa=
n><br><span>index 36cb0e5=2E=2E27b4236 100644</span><br><span>--- a/src/ope=
nvpn/socket=2Ec</span><br><span>+++ b/src/openvpn/socket=2Ec</span><br><spa=
n>@@ -425,6 +425,38 @@</span><br><span>     gc_free(&amp;gc);</span><br><sp=
an> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/* accept() failed for lack of resources: no new accept() before this t=
ime */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static time_t=
 accept_resume =3D 0;       /* GLOBAL */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+static time_t accept_pause_logged =3D 0; /* GLOBAL */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+accept_check_resources(const int err)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    const bool out_of_resources =3D (err =3D=3D WSAEM=
FILE || err =3D=3D WSAENOBUFS);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  const bool out_of_resources =3D</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        (err =3D=3D EMFILE || err =3D=3D ENFILE || err =3D=3D=
 ENOBUFS || err =3D=3D ENOMEM);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   if (out_of_resources)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        a=
ccept_resume =3D now + 1;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        if (now &gt;=3D accept_pause_logged + 60)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            msg(M_WARN, &quot;WARNING: out of res=
ources to accept new connections, not accepting any &quot;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                        &quot;for a =
second=2E New connections may fail meanwhile; check the open files &quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                     =
   &quot;limit=2E This message is shown at most once a minute=2E&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            accept_pau=
se_logged =3D now;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+time_t</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+socket_accept_paused(void)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    retur=
n now &lt; accept_resume ? accept_resume - now : 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span> #if defined(__GNUC__) || defined(__clang_=
_)</span><br><span> #pragma GCC diagnostic push</span><br><span> #pragma GC=
C diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><span>@@ -459,=
6 +491,10 @@</span><br><span>     else</span><br><span>     {</span><br><sp=
an>         new_sd =3D accept(sd, &amp;act-&gt;dest=2Eaddr=2Esa, &amp;remot=
e_len);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (=
!socket_defined(new_sd))</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       accept_check_resources(openvpn_errno());</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        }</span><br><span>     }</span><br><spa=
n> </span><br><span> #if 0 /* For debugging only, test the effect of accept=
() failures */</span><br><span>@@ -2705,6 +2741,10 @@</span><br><span>     =
     * scripts don&#39;t have access to it */</span><br><span>         set_=
cloexec(ret);</span><br><span>     }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    else</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
accept_check_resources(openvpn_errno());</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span>     return ret;</span><br><span=
> }</span><br><span> </span><br><span>diff --git a/src/openvpn/socket=2Eh b=
/src/openvpn/socket=2Eh</span><br><span>index 084b9cc=2E=2Ecc9519b 100644</=
span><br><span>--- a/src/openvpn/socket=2Eh</span><br><span>+++ b/src/openv=
pn/socket=2Eh</span><br><span>@@ -417,6 +417,9 @@</span><br><span>         =
                                         const char *bind_dev, struct addri=
nfo *bind_addr,</span><br><span>                                           =
       bool bind_ipv6_only, bool optional);</span><br><span> </span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+/* Seconds left before accept() i=
s retried after it failed for lack of resources */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+time_t socket_accept_paused(void);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> socket_desc=
riptor_t socket_do_accept(socket_descriptor_t sd, struct link_socket_actual=
 *act,</span><br><span>                                      const bool now=
ait);</span><br><span> </span><br><span>@@ -853,6 +856,16 @@</span><br><spa=
n> }</span><br><span> </span><br><span> static inline void</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+socket_unset_listen_persistent(struc=
t link_socket *sock, struct event_set *es)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    if (sock &amp;&amp; sock-&gt;listen_persistent_queued)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        event_del(es, socket_listen_event_han=
dle(sock));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
sock-&gt;listen_persistent_queued =3D false;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+static inline void</span><=
br><span> socket_reset_listen_persistent(struct link_socket *sock)</span><b=
r><span> {</span><br><span> #ifdef _WIN32</span><br></pre><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2210?usp=3Demail">ch=
ange 2210</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2210=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div styl=
e=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:no=
ne"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chang=
e-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03 </div>
<div style=3D"displa=
y:none"> Gerrit-Change-Number: 2210 </div>
<div style=3D"display:none"> Ger=
rit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Gianmarco=
 De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gre=
enie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--i3Y/oS02uS4=--


--===============2635135557078073131==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2635135557078073131==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2635135557078073131==--

