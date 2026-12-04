Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D22606A334
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 03:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZIvY75dj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=A8CpvPrG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IcbkBUdn;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Rzmy6EXt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SM8uqhBQixJ+YipE4OpiSXxCLu+Rh0fOmGCIyafW14w=; b=ZIvY75djcjz7CG9orIhD7qxAQe
	aHBnQmKFzW5Jn30Kin1bgsRh2RrBIYocACkgJG5+9h18SStfkDmbSi+DPromuOvKGVQdBlLn3iQDY
	Bd3987vJppJ9as5CWB87/fXJMTACRTQCGD8vOu4BZfTigDpplsT7GyQ6nRUd/wXufOQs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZJg0-00000000781-3ueb;
	Fri, 04 Dec 2026 03:09:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZJfz-0000000077t-3UNc
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 03:09:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lZwKBE3jLNoBXFajunnXl/LHWMsAw39LIoCMXGg9DMw=; b=A8CpvPrGIM3EtSJRUYepGqKcmC
 4RMv2p1bZ8Q0oUygUZv9oIRP4WHlWl3pdeiyizXAkh8Fso/Ya0ZjgO+ZrCiNiA4w+gRC13c4d9e5z
 ujNTDNzL673wLK51GY+yi0/A3bTh7T2YL5tVWH/79fg37DAmrdYpwL5bvUVLt+3J9NKg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lZwKBE3jLNoBXFajunnXl/LHWMsAw39LIoCMXGg9DMw=; b=IcbkBUdnO9WYYWvEpE+EsmA8lj
 OzoajMdDLBRMSVIv5C0txjkqlCS/ik8EHSsx0DC2nTko2i0UlEwpvnftbTBZ3T2XCzDu0qIzpnc9Z
 5iCY1F9dm/WKDUTEm+mAVsRWDuTXEn4tvv3QDUUCEafHK+YjVro6ndBzKEvUjyAtOwUQ=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZJfy-0000000030k-18yC for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 03:09:35 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so235389f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 19:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796353768; x=1796958568; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=lZwKBE3jLNoBXFajunnXl/LHWMsAw39LIoCMXGg9DMw=;
 b=Rzmy6EXtdAiER6JfHvDMqvby7Y50DDPNfN/AJ1remZJHddh7PCxzu0gLzZIPe/iJIa
 e5M6hsdBt7akuuUxUQc9bcekQnNgK8uaa9ir8nx+UPMcybp8FIsMS+jRxTPJTc4QL6Fu
 +gjuaM1ehWysqaLzLrzT+JYqKzHc0adkcOWKqOWd5py/FZ0KiTygZSHoz4slpGSbDmYd
 PjjIFvXDudxPIczncN7w9J5ZMxkgIQebSF6JyE0cbE7q3OGHdIg0zCj5A5zruI9p1kdy
 +YdP8LdIsKwO37dT6W8EE7FZQyu3HSDT7wytVhsiKwBFAosWjstq0qo7GtSwsz62265q
 cdSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796353768; x=1796958568;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=lZwKBE3jLNoBXFajunnXl/LHWMsAw39LIoCMXGg9DMw=;
 b=xjp8j4FL66H98MSemuZqcOvFTNz+RuMpdIXtrg7W829ZErS2x84aRkPE9crHs3u59h
 pdNNpMo4RvokWEu4GlUv7+yIT+W05RWGAnt9e7WR2lAoeoprKEPXQlvC1Z7/dY15GTgO
 3rf/89qbUQpcAIs0wDck1J8lf7qy+pIXt8WNX60YZIOqv2vFOtZh+MAQWBrObX6bx8v7
 C/GnE9z6d6MFyDYyFJszPLJ7VqfCIkg2oVXt+JqM/bvzK1aMqWXy3nkp0VN7VFuHiONC
 e6rLmlgnEnt+QJ9/ei0ydxbYoBjQtD+qimTz1W5MMP9b+VZMf2pt2qrj+vABiuGOQKWy
 MouQ==
X-Gm-Message-State: APuU4Z8Mle195C1z87tuewmg8yU30ttrm+hLCCjeHcX3+yiAVj/hZOyE
 n2K/dJYtgHW6Irn0sKux4GL9FvurQPdPwSokOBuwn/q6gt4fMnM3c6VmEu7b24sfxVINetzmtcY
 BPLmC+nA/Ei1jeCJrHADo5LDsJh8igtf0Mck4b+KPInBD7OsybDx960VZDEFcjhoj5I8W
X-Gm-Gg: AZFdTZfyhMJ006YJa3dxMXgXtmUpot/wyCHUcTRWLb22gXhB8qqw4OFMs8pUcZhaDme
 uyCfCkEZXjgDMIGp87I98Ym8JZ7cQTg4KRkzHpnC3qmjIDc4CphSgeZOs7PXMD3vB0DRU+5o48k
 QyCZF4M/wTvCpS5tMREBndYONvtFNdX7ivQ2M0hUfQdoDmsl2njf9vyqPoKb6o28XmkFUDkUXA4
 5MmABN6jS2nz23d9KLmM6O2T9zY0C1YjASoXmSBI9ecCXAcsQHhBjIBHpZNoepTSFfR0/PvjZ6T
 aOrhotgQCd3fHUM74/avItUqrwoBJ1Hj1jIsf9xNPMOGLT3wVyrT8K9VPWelMJMHH3ss1Z6YCuL
 zthIYb1okGrlu4xlQcLvV063AiSYil1Dospn17zldAtKCGQgGJINJMynxL2Hc5m+7fuYnUghL5t
 uYskCDgJ9JoqvWctOSSq+1uY7PwrMFzp939FuDRL6sOpMDpqq94gt9N8hmT454yTh19+CLJxo8w
 SpdZFvQRfYTcviMX75x4cfQ/D4EtFCaU95dwd1S05vFaHGiCtCJxKvNErHX7ugqpVQ1mPuPnoY+
 7i2ngydh2Txm3PM40CKZe0zvJOLpum7jWaCismNy4kAcNGJa/o1LU8h5bjWx/s7R9T5YoAIqMnP
 qZG+b30h/OkCwrucJCaTYBsdJwNjTJkTXX6MERe+7eUszKxxUlEjlpRajv/0ppVwyXuKmfnZUT5
 vOtU8YMGV/GgwnVfY=
X-Received: by 2002:a05:6000:2907:b0:491:fd47:5df3 with SMTP id
 ffacd0b85a97d-4d1e291c0ebmr1246088f8f.7.1796353767611; 
 Thu, 03 Dec 2026 19:09:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8aadsm2801825f8f.18.2026.12.03.19.09.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 19:09:27 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 03:09:20 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I4379a167419d464c000dca3c5c032aaebb6dac73
X-Gerrit-Change-Number: 2050
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2050?usp=email>
X-Gerrit-Commit: bddd4c43482123ce3cadcabeeec2bcd83aa760dd
In-Reply-To: <gerrit.1793094393000.I4379a167419d464c000dca3c5c032aaebb6dac73@gerrit.openvpn.net>
References: <gerrit.1793094393000.I4379a167419d464c000dca3c5c032aaebb6dac73@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzMDk0MzkzMDAwLkk0Mzc5YTE2NzQxOWQ0NjRjMDAwZGNhM2M1YzAzMmFhZWJiNmRhYzczQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <37e3da713d0197989864f64f6340ea8eab7fdf4b-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZJfy-0000000030k-18yC
Subject: [Openvpn-devel] [S] Change in openvpn[master]: multi_io: avoid
 redundant event_ctl() calls in multi_io_wait()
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
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net
Cc: "Gianmarco De Gregori \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1670574670465142862=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1670574670465142862==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="8z+LEUzJOcA="; charset=UTF-8

--8z+LEUzJOcA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gianmarco De Gregori, R=
=C4=83zvan Cojocaru=2E

Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd lik=
e you to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2050?usp=3Demail

to look at the new patch set (#4)=2E

=
The following approvals got outdated and were removed:
Code-Review+2 by R=
=C4=83zvan Cojocaru

The change is no longer submittable: Code-Review and c=
hecks~ChecksSubmitRule are unsatisfied now=2E


Change subject: multi_io: a=
void redundant event_ctl() calls in multi_io_wait()
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

multi_io: avoid redundant event_ct=
l() calls in multi_io_wait()

multi_io_wait() registered each server UDP so=
cket through
multi_io_process_flags(), which calls socket_set() without a p=
ersistent
cache and tun_set() once more for every UDP socket, also without =
a
cache=2E Both ended up in an event_ctl() on every loop iteration even
tho=
ugh nothing changed=2E

Now that the UDP sockets and the tun device are onl=
y ever armed for
reading, set them directly with EVENT_READ, caching the UD=
P socket
rwflags in the new link_socket=2Erwflags_persistent and the tun on=
es in
multi_io->tun_rwflags=2E

On a server with two UDP and one TCP listen=
er this removes the
remaining epoll_ctl() calls from the loop (syscalls per=
 received
packet 4=2E64 -> 3=2E36, UDP only 5=2E29 -> 3=2E77); at saturatio=
n the
server delivers 2-7% more traffic with UDP and uses 4-13% less CPU
at=
 a fixed load=2E

With --enable-async-push the inotify descriptor was also =
registered on
every iteration; register it once (1504 -> 12 epoll_ctl() wit=
h
deferred auth)=2E

Change-Id: I4379a167419d464c000dca3c5c032aaebb6dac73
S=
igned-off-by: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
---
M src/op=
envpn/forward=2Eh
M src/openvpn/multi_io=2Ec
M src/openvpn/multi_io=2Eh
M s=
rc/openvpn/socket=2Eh
4 files changed, 12 insertions(+), 6 deletions(-)


 =
 git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/50/2050/4=


diff --git a/src/openvpn/forward=2Eh b/src/openvpn/forward=2Eh
index 1a67=
319=2E=2E3eb4c61 100644
--- a/src/openvpn/forward=2Eh
+++ b/src/openvpn/for=
ward=2Eh
@@ -73,8 +73,7 @@
  * Evaluates the current I/O state (`flags`) an=
d context mode to determine
  * which READ or WRITE events to register in t=
he event loop=2E
  *
- * @note This function gets called from client instan=
ces from @c io_wait()
- * and from p2mp (Point-to-multipoint) instances in =
@c multi_io_wait()=2E
+ * @note This function gets called from @c io_wait()=
=2E
  *
  * @param c      Pointer to the core context=2E
  * @param es     =
The event set where descriptors are registered=2E
diff --git a/src/openvpn/=
multi_io=2Ec b/src/openvpn/multi_io=2Ec
index 33fab46=2E=2E656c2f8 100644
-=
-- a/src/openvpn/multi_io=2Ec
+++ b/src/openvpn/multi_io=2Ec
@@ -145,7 +145=
,6 @@
 multi_io_wait(struct multi_context *m)
 {
     int status;
-    unsi=
gned int *persistent =3D &m->multi_io->tun_rwflags;
 
     for (int i =3D 0=
; i < m->top=2Ec1=2Elink_sockets_num; i++)
     {
@@ -153,7 +152,7 @@
 
   =
      if (proto_is_dgram(sock->info=2Eproto))
         {
-            multi=
_io_process_flags(&m->top, m->multi_io->es, sock, IOW_READ | IOW_WAIT_SIGNA=
L);
+            socket_set(sock, m->multi_io->es, EVENT_READ, &sock->ev_ar=
g, &sock->rwflags_persistent);
         }
         else if (!tuntap_is_dco_=
win(m->top=2Ec1=2Etuntap))
         {
@@ -176,7 +175,7 @@
         m->earli=
est_wakeup =3D NULL;
     }
 
-    tun_set(m->top=2Ec1=2Etuntap, m->multi_i=
o->es, EVENT_READ, MULTI_IO_TUN, persistent);
+    tun_set(m->top=2Ec1=2Etu=
ntap, m->multi_io->es, EVENT_READ, MULTI_IO_TUN, &m->multi_io->tun_rwflags)=
;
 #if defined(ENABLE_DCO)
     dco_event_set(&m->top=2Ec1=2Etuntap->dco, m=
->multi_io->es, MULTI_IO_DCO);
 #endif
@@ -191,7 +190,11 @@
 
 #ifdef ENABL=
E_ASYNC_PUSH
     /* arm inotify watcher */
-    event_ctl(m->multi_io->es,=
 m->top=2Ec2=2Einotify_fd, EVENT_READ, MULTI_IO_FILE_CLOSE_WRITE);
+    if =
(!m->multi_io->inotify_set)
+    {
+        event_ctl(m->multi_io->es, m->t=
op=2Ec2=2Einotify_fd, EVENT_READ, MULTI_IO_FILE_CLOSE_WRITE);
+        m->m=
ulti_io->inotify_set =3D true;
+    }
 #endif
 
     status =3D
diff --git =
a/src/openvpn/multi_io=2Eh b/src/openvpn/multi_io=2Eh
index e178240=2E=2E6c=
7fd11 100644
--- a/src/openvpn/multi_io=2Eh
+++ b/src/openvpn/multi_io=2Eh
=
@@ -55,6 +55,7 @@
     int n_esr;
     int maxevents;
     unsigned int tun=
_rwflags;
+    bool inotify_set;
 #ifdef ENABLE_MANAGEMENT
     unsigned in=
t management_persist_flags;
 #endif
diff --git a/src/openvpn/socket=2Eh b/s=
rc/openvpn/socket=2Eh
index cc9519b=2E=2E4697836 100644
--- a/src/openvpn/s=
ocket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -177,6 +177,9 @@
     /* used for=
 long-term queueing of pre-accepted socket listen */
     bool listen_persi=
stent_queued;
 
+    /* last rwflags set on the shared server-side UDP sock=
et */
+    unsigned int rwflags_persistent;
+
     const char *remote_host;=

     const char *remote_port;
     const char *local_host;

-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2050?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: ope=
nvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4379a167419d464c000dca3c5c032=
aaebb6dac73
Gerrit-Change-Number: 2050
Gerrit-PatchSet: 4
Gerrit-Owner: Gia=
nmarco De Gregori <gianmarco@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvan=
c@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforg=
e=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ger=
rit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: =
Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>

--8z+LEUzJOcA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gianmarco De Gregori, R=C4=83zvan Cojoc=
aru=2E </p>
<p>Gianmarco De Gregori <strong>uploaded patch set #4</strong> =
to this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2050?usp=3Demail">View Change</a></p><p>The following approvals got outd=
ated and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><p>The chan=
ge is no longer submittable: Code-Review and checks~ChecksSubmitRule are un=
satisfied now=2E</p><pre class=3D"blocks" style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;">multi_io: avoid redundant event_ctl() cal=
ls in multi_io_wait()<br><br>multi_io_wait() registered each server UDP soc=
ket through<br>multi_io_process_flags(), which calls socket_set() without a=
 persistent<br>cache and tun_set() once more for every UDP socket, also wit=
hout a<br>cache=2E Both ended up in an event_ctl() on every loop iteration =
even<br>though nothing changed=2E<br><br>Now that the UDP sockets and the t=
un device are only ever armed for<br>reading, set them directly with EVENT_=
READ, caching the UDP socket<br>rwflags in the new link_socket=2Erwflags_pe=
rsistent and the tun ones in<br>multi_io-&gt;tun_rwflags=2E<br><br>On a ser=
ver with two UDP and one TCP listener this removes the<br>remaining epoll_c=
tl() calls from the loop (syscalls per received<br>packet 4=2E64 -&gt; 3=2E=
36, UDP only 5=2E29 -&gt; 3=2E77); at saturation the<br>server delivers 2-7=
% more traffic with UDP and uses 4-13% less CPU<br>at a fixed load=2E<br><b=
r>With --enable-async-push the inotify descriptor was also registered on<br=
>every iteration; register it once (1504 -&gt; 12 epoll_ctl() with<br>defer=
red auth)=2E<br><br>Change-Id: I4379a167419d464c000dca3c5c032aaebb6dac73<br=
>Signed-off-by: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt;<br>-=
--<br>M src/openvpn/forward=2Eh<br>M src/openvpn/multi_io=2Ec<br>M src/open=
vpn/multi_io=2Eh<br>M src/openvpn/socket=2Eh<br>4 files changed, 12 inserti=
ons(+), 6 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fam=
ily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eo=
penvpn=2Enet:29418/openvpn refs/changes/50/2050/4</pre><pre style=3D"font-f=
amily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/=
openvpn/forward=2Eh b/src/openvpn/forward=2Eh</span><br><span>index 1a67319=
=2E=2E3eb4c61 100644</span><br><span>--- a/src/openvpn/forward=2Eh</span><b=
r><span>+++ b/src/openvpn/forward=2Eh</span><br><span>@@ -73,8 +73,7 @@</sp=
an><br><span>  * Evaluates the current I/O state (`flags`) and context mode=
 to determine</span><br><span>  * which READ or WRITE events to register in=
 the event loop=2E</span><br><span>  *</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">- * @note This function gets called from client instances f=
rom @c io_wait()</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * an=
d from p2mp (Point-to-multipoint) instances in @c multi_io_wait()=2E</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * @note This function get=
s called from @c io_wait()=2E</span><br><span>  *</span><br><span>  * @para=
m c      Pointer to the core context=2E</span><br><span>  * @param es     T=
he event set where descriptors are registered=2E</span><br><span>diff --git=
 a/src/openvpn/multi_io=2Ec b/src/openvpn/multi_io=2Ec</span><br><span>inde=
x 33fab46=2E=2E656c2f8 100644</span><br><span>--- a/src/openvpn/multi_io=2E=
c</span><br><span>+++ b/src/openvpn/multi_io=2Ec</span><br><span>@@ -145,7 =
+145,6 @@</span><br><span> multi_io_wait(struct multi_context *m)</span><br=
><span> {</span><br><span>     int status;</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    unsigned int *persistent =3D &amp;m-&gt;multi_io-&=
gt;tun_rwflags;</span><br><span> </span><br><span>     for (int i =3D 0; i =
&lt; m-&gt;top=2Ec1=2Elink_sockets_num; i++)</span><br><span>     {</span><=
br><span>@@ -153,7 +152,7 @@</span><br><span> </span><br><span>         if =
(proto_is_dgram(sock-&gt;info=2Eproto))</span><br><span>         {</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-            multi_io_process_f=
lags(&amp;m-&gt;top, m-&gt;multi_io-&gt;es, sock, IOW_READ | IOW_WAIT_SIGNA=
L);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            sock=
et_set(sock, m-&gt;multi_io-&gt;es, EVENT_READ, &amp;sock-&gt;ev_arg, &amp;=
sock-&gt;rwflags_persistent);</span><br><span>         }</span><br><span>  =
       else if (!tuntap_is_dco_win(m-&gt;top=2Ec1=2Etuntap))</span><br><spa=
n>         {</span><br><span>@@ -176,7 +175,7 @@</span><br><span>         m=
-&gt;earliest_wakeup =3D NULL;</span><br><span>     }</span><br><span> </sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    tun_set(m-&gt;top=2Ec=
1=2Etuntap, m-&gt;multi_io-&gt;es, EVENT_READ, MULTI_IO_TUN, persistent);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tun_set(m-&gt;top=
=2Ec1=2Etuntap, m-&gt;multi_io-&gt;es, EVENT_READ, MULTI_IO_TUN, &amp;m-&gt=
;multi_io-&gt;tun_rwflags);</span><br><span> #if defined(ENABLE_DCO)</span>=
<br><span>     dco_event_set(&amp;m-&gt;top=2Ec1=2Etuntap-&gt;dco, m-&gt;mu=
lti_io-&gt;es, MULTI_IO_DCO);</span><br><span> #endif</span><br><span>@@ -1=
91,7 +190,11 @@</span><br><span> </span><br><span> #ifdef ENABLE_ASYNC_PUSH=
</span><br><span>     /* arm inotify watcher */</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    event_ctl(m-&gt;multi_io-&gt;es, m-&gt;top=2E=
c2=2Einotify_fd, EVENT_READ, MULTI_IO_FILE_CLOSE_WRITE);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    if (!m-&gt;multi_io-&gt;inotify_se=
t)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        event_ctl(m-&gt;multi_i=
o-&gt;es, m-&gt;top=2Ec2=2Einotify_fd, EVENT_READ, MULTI_IO_FILE_CLOSE_WRIT=
E);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        m-&gt;mu=
lti_io-&gt;inotify_set =3D true;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    }</span><br><span> #endif</span><br><span> </span><br><spa=
n>     status =3D</span><br><span>diff --git a/src/openvpn/multi_io=2Eh b/s=
rc/openvpn/multi_io=2Eh</span><br><span>index e178240=2E=2E6c7fd11 100644</=
span><br><span>--- a/src/openvpn/multi_io=2Eh</span><br><span>+++ b/src/ope=
nvpn/multi_io=2Eh</span><br><span>@@ -55,6 +55,7 @@</span><br><span>     in=
t n_esr;</span><br><span>     int maxevents;</span><br><span>     unsigned =
int tun_rwflags;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 bool inotify_set;</span><br><span> #ifdef ENABLE_MANAGEMENT</span><br><spa=
n>     unsigned int management_persist_flags;</span><br><span> #endif</span=
><br><span>diff --git a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh</sp=
an><br><span>index cc9519b=2E=2E4697836 100644</span><br><span>--- a/src/op=
envpn/socket=2Eh</span><br><span>+++ b/src/openvpn/socket=2Eh</span><br><sp=
an>@@ -177,6 +177,9 @@</span><br><span>     /* used for long-term queueing =
of pre-accepted socket listen */</span><br><span>     bool listen_persisten=
t_queued;</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    /* last rwflags set on the shared server-side UDP socket */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    unsigned int rwflag=
s_persistent;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span>     const char *remote_host;</span><br><span>     const char *r=
emote_port;</span><br><span>     const char *local_host;</span><br></pre><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2050?=
usp=3Demail">change 2050</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2050?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchs=
et </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div =
style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:=
none"> Gerrit-Change-Id: I4379a167419d464c000dca3c5c032aaebb6dac73 </div>
<=
div style=3D"display:none"> Gerrit-Change-Number: 2050 </div>
<div style=3D=
"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerr=
it-Owner: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Coj=
ocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Ger=
rit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: Gianmarco De Gregori &lt;gianmarc=
o@mandelbit=2Ecom&gt; </div>

</body></html>
--8z+LEUzJOcA=--


--===============1670574670465142862==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1670574670465142862==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1670574670465142862==--

