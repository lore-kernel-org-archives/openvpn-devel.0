Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C664606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BNeffIYF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iTeTklhJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NshcqKnU;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VYwWYzlj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ofVaggvYKDamDTQrAR1nrik6KRmrgbur6Z/h/me1508=; b=BNeffIYFl09kDtN9lD9ktW3mGg
	ZFFh1dwRFFFIZ2n/SRIn7G1A2p7Pkj6QMloxl15xtfoSF4BsLch6uuHVpgPq7EJI9FA032JWj4ZDU
	mKV/1e4IYjZzJLmkQVUu7tsX+MtxIAEA27yCzDRhel0xDNaod7xCPrBKYX8/jmcufpN8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYx1F-0000000068l-1c3e;
	Thu, 03 Dec 2026 02:58:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYx15-0000000068W-1mqH
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 02:57:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/eeSPUmNr0KTofy6eg+4ZlLCDBgd4rbaqB6/hHrTBnI=; b=iTeTklhJ5moJMgK/QhY4IxkffI
 jb0DxoYdkMBvYk7IRsSy+f5qE0flHvAsL7Pbz8rlfLxAyGYcaINx0UJSaUBqfSu2UcaUJXrlyA6dG
 o0XDjbEk4s5AMXGpblV8iLZ+fkISjaPmbqYfE6CgCXLFTkaDlPFV80Y7bNCGFONifSGk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/eeSPUmNr0KTofy6eg+4ZlLCDBgd4rbaqB6/hHrTBnI=; b=NshcqKnUL8GXqqIUquVBbvVoyO
 1KbsyUaYDTtFP+kuOfk/MgF3yoS80EoZ9Ud7I7Bv1l+WmEL400p4B73FAP6BZ93V/baFuvv8CAzBQ
 BFBlqmW1oqWBHgfaEKXl4CnHizXwVJJ/p9OZlP9q6qQCTG6rUKjkDkIDn09gHANtA4XU=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYx14-000000007rx-0J9E for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 02:57:51 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so8783606f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 18:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796266663; x=1796871463; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/eeSPUmNr0KTofy6eg+4ZlLCDBgd4rbaqB6/hHrTBnI=;
 b=VYwWYzlj35EwUcMH0fTDHB4O7LOzjbaT0GlWDGw7hX+3LTBOyIqi4blyBFV9FGL0D1
 gzDiNLWtuJ/PSNFRerG8sfYr1pt+MCY16K+ZnRW0r4y4fUpqKUE7cscMIdGAm16DrQvY
 M5cX/W5hws+PTU/rdIl0IjwfmPyUureLzgrztl0MSfuMS7eRFtSWaP8n3PiF+4XsQdRQ
 uoNMg4wg74CLxAF2qKezzsDEQuRsjilNEXA8q8NwX/mXENpDYpgX5WgjsGk5bclV9t+X
 OGZXV1hhmkpCQ84dHR5/FNatTfhNKEZOGjJdUgtIof8y9QIR7lt/EAIcH4KP7b8/mcKR
 yCcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796266663; x=1796871463;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/eeSPUmNr0KTofy6eg+4ZlLCDBgd4rbaqB6/hHrTBnI=;
 b=rxfoieNyInWYzn6Ko1TNM9HU2SK0ttOvgA5hd3a9elbd5iX6nw3NXDPDu1oQFTQ4bK
 RIeabvmscHDoqZfbwRquypOrCVe0TCJj869gF+yWygjlOFbTrfDHSy8jcESZNgRp9GWH
 +frjI+73NpfMmnuuoA80N0JdUd8gyu+gTDupucxFpABIi/rnROEgCCdZ7kf8HSbsIlqq
 tL3uMd1ntpw5RgPbzChqHYwI3YcFEmivgpkAkkbN5P/0IScBsvYFtjhLc+BAnWhYXzHT
 ObvpHeBe56ImTg7xijDn4LfaPZUtIt67TTEHQGfM2e5s2Rk56Vu5wwS13Vzc0E6iTtp6
 /e+g==
X-Gm-Message-State: APuU4Z9izmQ84c084oACgL8Os6LXb8IbuCoSTUB+SFY7iEFiwAtR27/O
 Aq7scbXQNuIKdcZfZ7obu5oQeYvT3c7RevWICs+wyvlcwwq1MjXIyZUyc2lVxu67GbXJ8dJZbqW
 ICiLC5BcLwGyPHY3PBXuk1RsQZG97w+CBawCIR2T34PPcG9vNIp/jfG5szTFpmK3URi95reqRQC
 g3fvt5WQ==
X-Gm-Gg: AZFdTZcuImMGmahq0ZNIyQF2qXbsyFqlBCTGoO+1q/HxqYeVAHqsrBl70djmAQVZdyp
 dHFiOhsmazkT1yLZONgGTgbnMTIlOin5HHEEUC1Gb+2MgRqP5TcaD2pjVU4PuHWyec0kS7FWeuc
 FWzpUyZnK7TQOgk4TW53djtcwIl3lOIzD9pc+KAZ1DZE50/uMfJJSCHfKENlHuhV1Cw437KS+le
 NhRfGqvQAINGAnD1ytpZg/IcGpvibyvfpKlXv1Mx1HOR1kHJ6jIEOXuH7nmvF71MFtEyxl3S1zj
 LgAjH06Dldm9RI4H68c2LgCBkkAjeWDl79gJxFvm7/Vrbey5BAgQPef9PpvjKXpErYfa4uCo/PC
 U7WCpS66Ylhc5/vGEL0IAwIKK3fDo6wuUsW538lb1mZY8q/c9We/NjcteuSo2/t4LXeNHQXYmZ4
 TEGMaR5AbZX6+4+q1KBr+zes5c2eG0Ssba9IN6PfNX4+zpSC2yC07Mlvty2Q0Rd4H+Co1uqB2Hb
 qRHwLQ3+c2DYjItDB2eLY7VskJx70/2ATMEMMLEz32Q+SBziVKs1wTXfhB2/uR9MC+GKCCsFsAd
 WK6+3euiiwdDG8wThF/8DtutE2qoNJX+acFBlrqYa0W69TeNsJ9084L3eqdVUh/tda7sTRF1FMC
 ijGKFVE2RaIF+61xK9TfMc6mbAoSfpeOpa+xu2ydTS7IoClgqw8q5oB/SjEFpfcu2fe7/SGUICL
 4nxJl1xrdjrtxV8Q==
X-Received: by 2002:a05:6000:2c04:b0:4ad:2699:74ec with SMTP id
 ffacd0b85a97d-4ad269975e8mr88178123f8f.39.1796266663284; 
 Wed, 02 Dec 2026 18:57:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ce93f4c487sm2887795f8f.50.2026.12.02.18.57.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 18:57:42 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 02:57:41 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03
X-Gerrit-Change-Number: 2398
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2398?usp=email>
X-Gerrit-Commit: c958e2556d4c23eda944d493aab7e08f119b51c2
In-Reply-To: <gerrit.1796265794000.I978041ea4e6323f5a92d8721809f0fa44b9c2e03@gerrit.openvpn.net>
References: <gerrit.1796265794000.I978041ea4e6323f5a92d8721809f0fa44b9c2e03@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjY1Nzk0MDAwLkk5NzgwNDFlYTRlNjMyM2Y1YTkyZDg3MjE4MDlmMGZhNDRiOWMyZTAzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6c8bf4bcc0d2c234143dbcd9f693aa301c87095a-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYx14-000000007rx-0J9E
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
Content-Type: multipart/mixed; boundary="===============7235225606935867204=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7235225606935867204==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Ux55ESoronk="; charset=UTF-8

--Ux55ESoronk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2398?usp=3Demail

to look at the new patch set (#=
2)=2E


Change subject: socket: pause the listeners when accept() runs out =
of resources
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


socket: pause the listeners when accept() runs out of resources

When acc=
ept() fails with EMFILE, Linux and FreeBSD leave the pending
connection in =
the listen queue and the level-triggered listener is
reported again on ever=
y wait=2E The server keeps creating and destroying
an instance for it, neve=
r gets an empty event set, so the timers do not
run and hand-window never r=
eaps the idle connections that hold the
descriptors: the server stays at 10=
0% CPU, writes the failure to the log
in a loop and stops serving new TCP a=
nd UDP clients until the peer
closes its connections=2E A management client=
 connecting while the
descriptors are exhausted causes the same loop on the=
 management
listener=2E

When accept() fails for lack of resources, stop po=
lling the TCP
listeners and, in server mode, the management listener for up=
 to a
second=2E Clients may see failed connections meanwhile, so log a warn=
ing,
at most once a minute=2E

GitHub: OpenVPN/openvpn#1148
GitHub: OpenVPN=
/openvpn#1167
Change-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03
Signed-o=
ff-by: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
---
M src/openvpn/m=
anage=2Ec
M src/openvpn/multi_io=2Ec
M src/openvpn/socket=2Ec
M src/openvpn=
/socket=2Eh
4 files changed, 91 insertions(+), 5 deletions(-)


  git pull =
ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/98/2398/2

diff --g=
it a/src/openvpn/manage=2Ec b/src/openvpn/manage=2Ec
index 70adcf9=2E=2E754=
31a0 100644
--- a/src/openvpn/manage=2Ec
+++ b/src/openvpn/manage=2Ec
@@ -3=
289,6 +3289,18 @@
     msg(M_CLIENT, ">PASSWORD:Auth-Token:%s", token);
 }
=
 
+/**
+ * Track which event the management socket is registered for in a p=
ersistent
+ * event set, so that event_ctl() is only called when it changes=
=2E
+ *
+ * @param persistent  The cached state, or NULL if the event set i=
s rebuilt
+ *                    before every wait=2E
+ * @param n         =
  The new state: 1 listening, 2 waiting to read from the
+ *               =
     client, 3 waiting to write to the client, 4 listening
+ *             =
       while accept() is paused for lack of resources=2E
+ *
+ * @return tr=
ue if the socket must be registered again with event_ctl()=2E
+ */
 static =
inline bool
 man_persist_state(unsigned int *persistent, const int n)
 {
@@=
 -3317,11 +3329,14 @@
         switch (man->connection=2Estate)
         {
=
             case MS_LISTEN:
-                if (man_persist_state(persist=
ent, 1))
+            {
+                const bool paused =3D (man->settin=
gs=2Eflags & MF_SERVER) && socket_accept_paused();
+                if (man=
_persist_state(persistent, paused ? 4 : 1))
                 {
-           =
         event_ctl(es, ev, EVENT_READ, arg);
+                    event_ctl=
(es, ev, paused ? 0 : EVENT_READ, arg);
                 }
                =
 break;
+            }
 
             case MS_CC_WAIT_READ:
               =
  if (man_persist_state(persistent, 2))
@@ -3399,11 +3414,14 @@
     switch=
 (man->connection=2Estate)
     {
         case MS_LISTEN:
-            if =
(man_persist_state(persistent, 1))
+        {
+            const bool pause=
d =3D (man->settings=2Eflags & MF_SERVER) && socket_accept_paused();
+     =
       if (man_persist_state(persistent, paused ? 4 : 1))
             {
- =
               event_ctl(es, man->connection=2Esd_top, EVENT_READ, arg);
+ =
               event_ctl(es, man->connection=2Esd_top, paused ? 0 : EVENT_R=
EAD, arg);
             }
             break;
+        }
 
         case MS=
_CC_WAIT_READ:
             if (man_persist_state(persistent, 2))
diff --gi=
t a/src/openvpn/multi_io=2Ec b/src/openvpn/multi_io=2Ec
index 622a2c5=2E=2E=
3564fc9 100644
--- a/src/openvpn/multi_io=2Ec
+++ b/src/openvpn/multi_io=2E=
c
@@ -208,10 +208,25 @@
         }
         else if (!tuntap_is_dco_win(m->=
top=2Ec1=2Etuntap))
         {
-            socket_set_listen_persistent(so=
ck, m->multi_io->es, &sock->ev_arg);
+            if (socket_accept_paused(=
))
+            {
+                socket_unset_listen_persistent(sock, m->=
multi_io->es);
+            }
+            else
+            {
+           =
     socket_set_listen_persistent(sock, m->multi_io->es, &sock->ev_arg);
+ =
           }
         }
     }
 
+    const time_t delay =3D socket_accept_=
paused();
+    if (delay && m->top=2Ec2=2Etimeval=2Etv_sec >=3D delay)
+   =
 {
+        m->top=2Ec2=2Etimeval=2Etv_sec =3D (tv_sec_t)delay;
+        m-=
>top=2Ec2=2Etimeval=2Etv_usec =3D 0;
+        m->earliest_wakeup =3D NULL;
=
+    }
+
     tun_set(m->top=2Ec1=2Etuntap, m->multi_io->es, EVENT_READ, MU=
LTI_IO_TUN, persistent);
 #if defined(ENABLE_DCO)
     dco_event_set(&m->to=
p=2Ec1=2Etuntap->dco, m->multi_io->es, MULTI_IO_DCO);
diff --git a/src/open=
vpn/socket=2Ec b/src/openvpn/socket=2Ec
index 6b93622=2E=2E7ba6853 100644
-=
-- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -753,6 +753,38 =
@@
     gc_free(&gc);
 }
 
+/* accept() failed for lack of resources: no ne=
w accept() before this time */
+static time_t accept_resume =3D 0;       /*=
 GLOBAL */
+static time_t accept_pause_logged =3D 0; /* GLOBAL */
+
+static=
 void
+accept_check_resources(const int err)
+{
+#ifdef _WIN32
+    const b=
ool out_of_resources =3D (err =3D=3D WSAEMFILE || err =3D=3D WSAENOBUFS);
+=
#else
+    const bool out_of_resources =3D
+        (err =3D=3D EMFILE || e=
rr =3D=3D ENFILE || err =3D=3D ENOBUFS || err =3D=3D ENOMEM);
+#endif
+    =
if (out_of_resources)
+    {
+        accept_resume =3D now + 1;
+        i=
f (now >=3D accept_pause_logged + 60)
+        {
+            msg(M_WARN, "=
WARNING: out of resources to accept new connections, not accepting any "
+ =
                       "for a second=2E New connections may fail meanwhile;=
 check the open files "
+                        "limit=2E This message is =
shown at most once a minute=2E");
+            accept_pause_logged =3D now;=

+        }
+    }
+}
+
+time_t
+socket_accept_paused(void)
+{
+    return =
now < accept_resume ? accept_resume - now : 0;
+}
+
 socket_descriptor_t
 s=
ocket_do_accept(socket_descriptor_t sd, struct link_socket_actual *act, con=
st bool nowait)
 {
@@ -782,6 +814,10 @@
     else
     {
         new_sd =
=3D accept(sd, &act->dest=2Eaddr=2Esa, &remote_len);
+        if (!socket_d=
efined(new_sd))
+        {
+            accept_check_resources(openvpn_errn=
o());
+        }
     }
 
 #if 0 /* For debugging only, test the effect of =
accept() failures */
@@ -3023,6 +3059,10 @@
          * scripts don't have =
access to it */
         set_cloexec(ret);
     }
+    else
+    {
+       =
 accept_check_resources(openvpn_errno());
+    }
     return ret;
 }
 
diff=
 --git a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh
index ea0e6e712=2E=
=2E1e92f29 100644
--- a/src/openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh=

@@ -398,6 +398,9 @@
 
 socket_descriptor_t create_socket_tcp(struct addrin=
fo *);
 
+/* Seconds left before accept() is retried after it failed for la=
ck of resources */
+time_t socket_accept_paused(void);
+
 socket_descriptor=
_t socket_do_accept(socket_descriptor_t sd, struct link_socket_actual *act,=

                                      const bool nowait);
 
@@ -816,6 +819=
,16 @@
 }
 
 static inline void
+socket_unset_listen_persistent(struct link=
_socket *sock, struct event_set *es)
+{
+    if (sock && sock->listen_persi=
stent_queued)
+    {
+        event_del(es, socket_listen_event_handle(sock=
));
+        sock->listen_persistent_queued =3D false;
+    }
+}
+
+static =
inline void
 socket_reset_listen_persistent(struct link_socket *sock)
 {
 #=
ifdef _WIN32

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2398?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: new=
patchset
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E7
Gerrit-Change=
-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03
Gerrit-Change-Number: 2398
G=
errit-PatchSet: 2
Gerrit-Owner: Gianmarco De Gregori <gianmarco@mandelbit=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-C=
C: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--Ux55ESoronk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Gianmarco De Gregori <strong>=
uploaded patch set #2</strong> to this change=2E</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2398?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">socket: pause the listeners when accept() runs out of resources<b=
r><br>When accept() fails with EMFILE, Linux and FreeBSD leave the pending<=
br>connection in the listen queue and the level-triggered listener is<br>re=
ported again on every wait=2E The server keeps creating and destroying<br>a=
n instance for it, never gets an empty event set, so the timers do not<br>r=
un and hand-window never reaps the idle connections that hold the<br>descri=
ptors: the server stays at 100% CPU, writes the failure to the log<br>in a =
loop and stops serving new TCP and UDP clients until the peer<br>closes its=
 connections=2E A management client connecting while the<br>descriptors are=
 exhausted causes the same loop on the management<br>listener=2E<br><br>Whe=
n accept() fails for lack of resources, stop polling the TCP<br>listeners a=
nd, in server mode, the management listener for up to a<br>second=2E Client=
s may see failed connections meanwhile, so log a warning,<br>at most once a=
 minute=2E<br><br>GitHub: OpenVPN/openvpn#1148<br>GitHub: OpenVPN/openvpn#1=
167<br>Change-Id: I978041ea4e6323f5a92d8721809f0fa44b9c2e03<br>Signed-off-b=
y: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt;<br>---<br>M src/o=
penvpn/manage=2Ec<br>M src/openvpn/multi_io=2Ec<br>M src/openvpn/socket=2Ec=
<br>M src/openvpn/socket=2Eh<br>4 files changed, 91 insertions(+), 5 deleti=
ons(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:294=
18/openvpn refs/changes/98/2398/2</pre><pre style=3D"font-family: monospace=
,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/manage=
=2Ec b/src/openvpn/manage=2Ec</span><br><span>index 70adcf9=2E=2E75431a0 10=
0644</span><br><span>--- a/src/openvpn/manage=2Ec</span><br><span>+++ b/src=
/openvpn/manage=2Ec</span><br><span>@@ -3289,6 +3289,18 @@</span><br><span>=
     msg(M_CLIENT, &quot;&gt;PASSWORD:Auth-Token:%s&quot;, token);</span><b=
r><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Trac=
k which event the management socket is registered for in a persistent</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * event set, so that eve=
nt_ctl() is only called when it changes=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * @param persistent  The cached state, or NULL if the event set is r=
ebuilt</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *           =
         before every wait=2E</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * @param n           The new state: 1 listening, 2 waiting to re=
ad from the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *      =
              client, 3 waiting to write to the client, 4 listening</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ *                    while=
 accept() is paused for lack of resources=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * @return true if the socket must be registered again with event_c=
tl()=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><b=
r><span> static inline bool</span><br><span> man_persist_state(unsigned int=
 *persistent, const int n)</span><br><span> {</span><br><span>@@ -3317,11 +=
3329,14 @@</span><br><span>         switch (man-&gt;connection=2Estate)</sp=
an><br><span>         {</span><br><span>             case MS_LISTEN:</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                if (man_pers=
ist_state(persistent, 1))</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                const bool paused =3D (man-&gt;settings=2Eflags &amp; MF_SE=
RVER) &amp;&amp; socket_accept_paused();</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                if (man_persist_state(persistent, paus=
ed ? 4 : 1))</span><br><span>                 {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                    event_ctl(es, ev, EVENT_READ,=
 arg);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
       event_ctl(es, ev, paused ? 0 : EVENT_READ, arg);</span><br><span>   =
              }</span><br><span>                 break;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span> </span><=
br><span>             case MS_CC_WAIT_READ:</span><br><span>               =
  if (man_persist_state(persistent, 2))</span><br><span>@@ -3399,11 +3414,1=
4 @@</span><br><span>     switch (man-&gt;connection=2Estate)</span><br><sp=
an>     {</span><br><span>         case MS_LISTEN:</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-            if (man_persist_state(persistent, =
1))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            const bool pau=
sed =3D (man-&gt;settings=2Eflags &amp; MF_SERVER) &amp;&amp; socket_accept=
_paused();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   if (man_persist_state(persistent, paused ? 4 : 1))</span><br><span>     =
        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
    event_ctl(es, man-&gt;connection=2Esd_top, EVENT_READ, arg);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                event_ctl(es, =
man-&gt;connection=2Esd_top, paused ? 0 : EVENT_READ, arg);</span><br><span=
>             }</span><br><span>             break;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span> </span><br><sp=
an>         case MS_CC_WAIT_READ:</span><br><span>             if (man_pers=
ist_state(persistent, 2))</span><br><span>diff --git a/src/openvpn/multi_io=
=2Ec b/src/openvpn/multi_io=2Ec</span><br><span>index 622a2c5=2E=2E3564fc9 =
100644</span><br><span>--- a/src/openvpn/multi_io=2Ec</span><br><span>+++ b=
/src/openvpn/multi_io=2Ec</span><br><span>@@ -208,10 +208,25 @@</span><br><=
span>         }</span><br><span>         else if (!tuntap_is_dco_win(m-&gt;=
top=2Ec1=2Etuntap))</span><br><span>         {</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            socket_set_listen_persistent(sock, m-&=
gt;multi_io-&gt;es, &amp;sock-&gt;ev_arg);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            if (socket_accept_paused())</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                socket_unset_listen_pe=
rsistent(sock, m-&gt;multi_io-&gt;es);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            else</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                socket_set_listen_persistent(sock, m-&gt;multi_io-&gt;e=
s, &amp;sock-&gt;ev_arg);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            }</span><br><span>         }</span><br><span>     }</span=
><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    con=
st time_t delay =3D socket_accept_paused();</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (delay &amp;&amp; m-&gt;top=2Ec2=2Etimeval=
=2Etv_sec &gt;=3D delay)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        m=
-&gt;top=2Ec2=2Etimeval=2Etv_sec =3D (tv_sec_t)delay;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        m-&gt;top=2Ec2=2Etimeval=2Etv_use=
c =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        m-&=
gt;earliest_wakeup =3D NULL;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span>     tun_set(m-&gt;top=2Ec1=2Etuntap, m-&gt;multi_io-&gt;es, EV=
ENT_READ, MULTI_IO_TUN, persistent);</span><br><span> #if defined(ENABLE_DC=
O)</span><br><span>     dco_event_set(&amp;m-&gt;top=2Ec1=2Etuntap-&gt;dco,=
 m-&gt;multi_io-&gt;es, MULTI_IO_DCO);</span><br><span>diff --git a/src/ope=
nvpn/socket=2Ec b/src/openvpn/socket=2Ec</span><br><span>index 6b93622=2E=
=2E7ba6853 100644</span><br><span>--- a/src/openvpn/socket=2Ec</span><br><s=
pan>+++ b/src/openvpn/socket=2Ec</span><br><span>@@ -753,6 +753,38 @@</span=
><br><span>     gc_free(&amp;gc);</span><br><span> }</span><br><span> </spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* accept() failed for l=
ack of resources: no new accept() before this time */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static time_t accept_resume =3D 0;       =
/* GLOBAL */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
time_t accept_pause_logged =3D 0; /* GLOBAL */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
accept_check_resources(const int err)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#ifdef _WIN32</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    co=
nst bool out_of_resources =3D (err =3D=3D WSAEMFILE || err =3D=3D WSAENOBUF=
S);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    const bool out_of_resource=
s =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        (err =
=3D=3D EMFILE || err =3D=3D ENFILE || err =3D=3D ENOBUFS || err =3D=3D ENOM=
EM);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (out_of_resources)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        accept_resume =3D now + 1;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (now &gt;=
=3D accept_pause_logged + 60)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            msg(M_WARN, &quot;WARNING: out of resources to accept new conne=
ctions, not accepting any &quot;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                        &quot;for a second=2E New connections =
may fail meanwhile; check the open files &quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                        &quot;limit=2E This mes=
sage is shown at most once a minute=2E&quot;);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            accept_pause_logged =3D now;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+time_t</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+socket_accept_paused(void)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    return now &lt; accept_resume ? a=
ccept_resume - now : 0;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an> socket_descriptor_t</span><br><span> socket_do_accept(socket_descriptor=
_t sd, struct link_socket_actual *act, const bool nowait)</span><br><span> =
{</span><br><span>@@ -782,6 +814,10 @@</span><br><span>     else</span><br>=
<span>     {</span><br><span>         new_sd =3D accept(sd, &amp;act-&gt;de=
st=2Eaddr=2Esa, &amp;remote_len);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        if (!socket_defined(new_sd))</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            accept_check_resources(openvpn_errno());</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><=
span>     }</span><br><span> </span><br><span> #if 0 /* For debugging only,=
 test the effect of accept() failures */</span><br><span>@@ -3023,6 +3059,1=
0 @@</span><br><span>          * scripts don&#39;t have access to it */</sp=
an><br><span>         set_cloexec(ret);</span><br><span>     }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    else</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        accept_check_resources(openvpn_errno());</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span>    =
 return ret;</span><br><span> }</span><br><span> </span><br><span>diff --gi=
t a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh</span><br><span>index e=
a0e6e712=2E=2E1e92f29 100644</span><br><span>--- a/src/openvpn/socket=2Eh</=
span><br><span>+++ b/src/openvpn/socket=2Eh</span><br><span>@@ -398,6 +398,=
9 @@</span><br><span> </span><br><span> socket_descriptor_t create_socket_t=
cp(struct addrinfo *);</span><br><span> </span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+/* Seconds left before accept() is retried after it fa=
iled for lack of resources */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+time_t socket_accept_paused(void);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span> socket_descriptor_t socket_do_ac=
cept(socket_descriptor_t sd, struct link_socket_actual *act,</span><br><spa=
n>                                      const bool nowait);</span><br><span=
> </span><br><span>@@ -816,6 +819,16 @@</span><br><span> }</span><br><span>=
 </span><br><span> static inline void</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+socket_unset_listen_persistent(struct link_socket *sock, =
struct event_set *es)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (sock &am=
p;&amp; sock-&gt;listen_persistent_queued)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        event_del(es, socket_listen_event_handle(sock));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        sock-&gt;listen_persi=
stent_queued =3D false;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+static inline void</span><br><span> socket_rese=
t_listen_persistent(struct link_socket *sock)</span><br><span> {</span><br>=
<span> #ifdef _WIN32</span><br></pre><p>To view, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2398?usp=3Demail">change 2398</a>=2E To u=
nsubscribe, or for help writing mail filters, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope =
itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"ac=
tion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2398?usp=3Demail"/><meta i=
temprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displ=
ay:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none=
"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branc=
h: release/2=2E7 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I978=
041ea4e6323f5a92d8721809f0fa44b9c2e03 </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2398 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Gianmarco De Gregor=
i &lt;gianmarco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--Ux55ESoronk=--


--===============7235225606935867204==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7235225606935867204==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7235225606935867204==--

