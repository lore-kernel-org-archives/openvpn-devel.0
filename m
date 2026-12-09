Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90231606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lEKp4nAo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fS+W19Bc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TspgZjTf;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RfqbzZbC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=WM/m3b2T1GbYF5yDiti+aLRZXzhYsNMWCOsDIGgZp2Q=; b=lEKp4nAoBVk5T1WRud46EHpku1
	uix967V0pBU3t0khswQRKwQdP7zTRDPrCcSYVIqFIo2iDUL14+jCfOdoNga9TojoizMK9HM/loXXd
	E9HIrUH3UR6OBzknb9TNWKhikKdqPyWyqpNnld+rpFEMf3l7Q4TEZquq2HTFFFvTbGzM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbJp9-000000008HE-3Rhq;
	Wed, 09 Dec 2026 15:43:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbJos-000000008Fo-0zNC
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 15:43:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0w9oQXSHQmihYcHzN3RPnog3tyMNaw1UxaBUR0IITSI=; b=fS+W19Bcgmw5yKWMvdveDvQvIj
 bo/dpriIuCebXpQ2lXF9LBbkvojcBFMSzsSzL2N3WihXykNJgTZkbKcnrSSTUwI4pPR2f3ptxT+iI
 HCf38zrWiV+vTdAo9q2/3sLz/EFOfdP65clwCXFVtLmtGzvt4X8Xm8HMYpVgOVeQV+Ss=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0w9oQXSHQmihYcHzN3RPnog3tyMNaw1UxaBUR0IITSI=; b=TspgZjTf7JtfdN02W9hCPhLfmH
 Qrdplk89EeaPwiM2GPTOoAz1tkUPWkp3XBywUvGP5Neo09ojP1RbYxfgHF7s1fDAb8nuH+s20eEz7
 wTi5IbGE9/uoD8KfblzkrvxyE69DHR2hucV9FduMUtNj9m4Q9yinLa1hq75C/hXxGGAg=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbJom-000000005wh-3cRk for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 15:42:59 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso10872765e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 07:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796830970; x=1797435770; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0w9oQXSHQmihYcHzN3RPnog3tyMNaw1UxaBUR0IITSI=;
 b=RfqbzZbCUZea7GdTkzwCqnGiY1BauVNL+DPakvPsKGzjy5dPhDdIxdRh02UjTYXDrC
 8QMPBatpvv4y8jWBoT0/UjMooENLDJfypRDRcOCy0Ci60WYKq5CInYJt/ScPTDQsuq8X
 R9m8/PAD/fBvMoxr8NJuJcJO4Nw9VH8gvOyfFxuGKZIpWSWF7yun31MvRqHkmZnsmGOg
 0VzNO/UbqB3mXPR0+yih8NRjdYGLSAaYGxPfQs4CeKKUROkkmIEX94BKwRO+P9lh14Iz
 Rb+6pd0XaZ15CWzm4CB1TzRErqzhQxRWhLVrJqQO/1qU5DrkWFr0h+s+7HUhgpev2WhW
 aN+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796830970; x=1797435770;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0w9oQXSHQmihYcHzN3RPnog3tyMNaw1UxaBUR0IITSI=;
 b=mD3urT9hZxrXeaPVusaNIcxXVP3hnFb6zpObEE1BWOcgV/KLgQue22Jc3GFNWiRlg+
 vkeCsMeNiX4tcEUt3vL0G41ePyUe4jZyCY74ffAP3hsiWBisk3YINRlv3/9M4UICTKDl
 Q1+zrmYbbaegl04330udJZ590N1G/1uNRouoGDbDk4GjX3P7apDnn1W/GiQ9q5IDn+Dd
 Mgu2cPTg5jugBnPNcACbQ3D5/Tr0ONxCJCEHEj+t3+8paknReHN9dz1DbOChszXmq7Ct
 bQMdM8FCBKJNUaL6vuMlBqPLZ1gg49Rxyn9Psb7a5YenVVnfiSKviNUqadtJUTNdeCKk
 FcKw==
X-Gm-Message-State: APuU4Z8qA7vJaNNCoMKAFuS177u6csSL0deL4PeZ0ys+g5LlvbLKojCg
 QgCm4bnIrOZJD9iK/FI3p7QBix9SBefZNEYoIHTB4GTlEdJvSgqt8zwXF/RpJF2kS8eOmAnb/tD
 Xe88MgbSXrCFkWgzEbFdUqcGbG36YYSghfh0U0fotrKppXG/SWCQIYDr0k4CzHL/Mhf8D7D7lGk
 vMt4Bl3Q==
X-Gm-Gg: AZFdTZdHQnuydyQY4E/cr7uaynUfdWHM6mIonwRIWM4XqbubNibrA+K3AW/BznofW1Y
 iQAoUvNEl4hNwvagHPfqEfvNR9qxlo3da5INkgy/wbYQLvXHzARHnKloxclH7hnmauNK4BiKKHb
 KbWDWOfBCXclvX5ifw2zUM2zplac6TvH7EQiTxcaAnf4BGitODTZ9WY/5lj+sutbRBHDip1tDWy
 KYESC874PUdPImoHcYJnzP4LYvpsCsxUXEEeFbYOHjHA2jhwA7zy0ahwR7zQnRVToOGcb2KWjjd
 Npm3BTD3rY8Z2fR9/zqm2xgsuixnVPs+2WMlWl7lmyKzgYqZD5wB1jHICfMUs1x3EghsxXoTGIS
 5r7HAJGbnTaOLlYmxGNi13G1zrC3iIsTJ6bdfkvs3A+OaABEWJiZBcb4bYNBKHYJMLOYG1SKnUK
 HZ72TOzVIzghluWkV6JdY91EY+blIzldovIkYeHrwKLmZ1QSweSBeH/zSBmif/VrmqWARl8T6Lh
 AsmnmhkyO7qKmFJHHi39sPf3K8GBkU7jZT3AAmQMciSgo/8p6i9RS46LtziUlcgIIOVzcnM6rr3
 2B1TEw101aCMJug/CoRGdnfvsDTydsnAHMop9i9ZdfPDHIsid2Bg8vRCEfWO3sdWERe4AWfIgHQ
 D+0FaVV18WLjMw8J5kN6bIITjVh/WUKW356XeCSoWYrzt6f7dx359AZeG2oc0UbFGGu06AaeQ7t
 5ZMXsE+PrfcF276A==
X-Received: by 2002:a05:600c:621a:b0:4bb:fb13:9ba7 with SMTP id
 5b1f17b1804b1-4bc0ed05388mr60019565e9.7.1796830969882; 
 Wed, 09 Dec 2026 07:42:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11c83ca8sm43695895e9.1.2026.12.09.07.42.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 07:42:49 -0800 (PST)
X-Google-Original-From: "Marco Baffo (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 15:42:49 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I0a803f2f6c128fa9daec848070c4d893ac5c9b99
X-Gerrit-Change-Number: 2414
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2414?usp=email>
X-Gerrit-Commit: bb3a40221e1c322d75a81bc915c3d5ed395c141e
References: <gerrit.1796830965000.I0a803f2f6c128fa9daec848070c4d893ac5c9b99@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODMwOTY1MDAwLkkwYTgwM2YyZjZjMTI4ZmE5ZGFlYzg0ODA3MGM0ZDg5M2FjNWM5Yjk5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <473eff039d53e5ef89d7788ef385cabafbbc2754-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbJom-000000005wh-3cRk
Subject: [Openvpn-devel] [M] Change in openvpn[master]: dns: use applied
 settings for dns-down
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Marco Baffo \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: marco@mandelbit.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Marco Baffo \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7090824800726904962=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7090824800726904962==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="gxgJhj2Gr6Y="; charset=UTF-8

--gxgJhj2Gr6Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2414?usp=3Demail

to review the following change=2E
=


Change subject: dns: use applied settings for dns-down
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

dns: use applied settings for d=
ns-down

The client applies PUSH_UPDATE before closing the tunnel=2E As a r=
esult,
dns-down receives the new DNS settings=2E If the update removes the =
last
server, the client skips dns-down entirely and can leave DNS configure=
d=2E

Save a copy of the DNS options used for dns-up=2E Pass that copy to
d=
ns-down so it can remove the settings that were applied, then free it=2E

C=
opy the domain names and server SNI strings too, so the saved DNS
settings =
own the strings they use=2E

Change-Id: I0a803f2f6c128fa9daec848070c4d893ac=
5c9b99
Signed-off-by: Marco Baffo <marco@mandelbit=2Ecom>
---
M src/openvpn=
/dns=2Ec
M src/openvpn/dns=2Eh
2 files changed, 61 insertions(+), 33 deleti=
ons(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/change=
s/14/2414/1

diff --git a/src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec
index 8=
c6fd97=2E=2E79c3ac67 100644
--- a/src/openvpn/dns=2Ec
+++ b/src/openvpn/dns=
=2Ec
@@ -245,6 +245,7 @@
         ALLOC_OBJ_CLEAR_GC(*new_entry, struct dns=
_domain, gc);
         struct dns_domain *new_domain =3D *new_entry;
      =
   *new_domain =3D *domain;
+        new_domain->name =3D string_alloc(doma=
in->name, gc);
         new_entry =3D &new_domain->next;
         domain =
=3D domain->next;
     }
@@ -264,6 +265,7 @@
         struct dns_server *ne=
w_server =3D *new_entry;
         *new_server =3D *server;
         new_ser=
ver->domains =3D clone_dns_domains(server->domains, gc);
+        new_serve=
r->sni =3D string_alloc(server->sni, gc);
         new_entry =3D &new_serve=
r->next;
         server =3D server->next;
     }
@@ -417,10 +419,10 @@
 #e=
ndif
 
 static void
-run_up_down_service(bool add, const struct options *o,=
 const struct tuntap *tt)
+run_up_down_service(bool add, const struct optio=
ns *o, const struct dns_options *dns,
+                    const struct tun=
tap *tt)
 {
-    const struct dns_server *server =3D o->dns_options=2Eserve=
rs;
-    const struct dns_domain *search_domains =3D o->dns_options=2Esearc=
h_domains;
+    const struct dns_server *server =3D dns->servers;
 
     wh=
ile (true)
     {
@@ -479,7 +481,7 @@
     make_domain_list("dns server res=
olve domains", server->domains, true, nrpt=2Eresolve_domains,
             =
         sizeof(nrpt=2Eresolve_domains));
 
-    make_domain_list("dns sear=
ch domains", search_domains, false, nrpt=2Esearch_domains,
+    make_domain=
_list("dns search domains", dns->search_domains, false, nrpt=2Esearch_domai=
ns,
                      sizeof(nrpt=2Esearch_domains));
 
     msg(D_LOW,=
 "%s NRPT DNS%s%s on '%s' (if_index =3D %lu) using service",
@@ -869,7 +871=
,7 @@
 }
 
 static bool
-run_updown_runner(struct options *o, struct dns_up=
down_runner_info *updown_runner)
+run_updown_runner(const struct dns_option=
s *dns, struct dns_updown_runner_info *updown_runner)
 {
     int dns_pipe_=
fd[2];
     int ack_pipe_fd[2];
@@ -949,7 +951,7 @@
             struct env=
_set *es =3D env_set_create(&gc);
             if (dns_vars_setenv(vars, va=
rs_size, es))
             {
-                res =3D do_run_up_down_comman=
d(&o->dns_options, es);
+                res =3D do_run_up_down_command(dns=
, es);
             }
             else
             {
@@ -975,15 +977,9 @@=

 }
 
 static void
-run_up_down_command(bool up, struct options *o, const s=
truct tuntap *tt,
+run_up_down_command(bool up, const struct dns_options *d=
ns, const struct tuntap *tt,
                     struct dns_updown_runner_=
info *updown_runner)
 {
-    const struct dns_options *dns =3D &o->dns_opti=
ons;
-    if (!dns->updown || (o->up_script && !dns_updown_user_set(dns) &&=
 !dns_updown_forced(dns)))
-    {
-        return;
-    }
-
     int status=
 =3D -1;
     struct gc_arena gc =3D gc_new();
     struct env_set *es =3D =
env_set_create(&gc);
@@ -997,7 +993,7 @@
     else
     {
         /* Need =
to set up privilege preserving child first */
-        if (updown_runner->p=
id < 1 && !run_updown_runner(o, updown_runner))
+        if (updown_runner-=
>pid < 1 && !run_updown_runner(dns, updown_runner))
         {
            =
 gc_free(&gc);
             return;
@@ -1107,24 +1103,26 @@
 }
 
 void
-run=
_dns_up_down(bool up, struct options *o, const struct tuntap *tt,
+run_dns_=
up_down(bool up, const struct options *o, const struct tuntap *tt,
        =
         struct dns_updown_runner_info *duri)
 {
-    if (!o->dns_options=
=2Eservers)
+    struct dns_options *applied =3D &duri->applied_options;
+ =
   const struct dns_options *dns =3D up ? &o->dns_options : applied;
+    i=
f (!dns->servers)
     {
         return;
     }
 #ifdef _WIN32
-    /* Don=
't use iservice in DHCP mode */
+    /* Skip DNS setup through iservice in =
DHCP mode=2E */
     const struct tuntap_options *tto =3D &o->tuntap_option=
s;
-    if (tto->ip_win32_type =3D=3D IPW32_SET_DHCP_MASQ || tto->ip_win32_=
type =3D=3D IPW32_SET_ADAPTIVE)
+    if (up && (tto->ip_win32_type =3D=3D I=
PW32_SET_DHCP_MASQ || tto->ip_win32_type =3D=3D IPW32_SET_ADAPTIVE))
     {=

         return;
     }
 #endif
 
     /* Warn about adding servers of uns=
upported AF */
-    const struct dns_server *s =3D o->dns_options=2Eservers=
;
+    const struct dns_server *s =3D dns->servers;
     while (up && s)
  =
   {
         size_t bad_count =3D 0;
@@ -1153,9 +1151,34 @@
         s =3D=
 s->next;
     }
 
+    if (up)
+    {
+#ifndef _WIN32
+        if (!dns->u=
pdown || (o->up_script && !dns_updown_user_set(dns) && !dns_updown_forced(d=
ns)))
+        {
+            return;
+        }
+#endif
+
+        /* Push=
 processing can replace these options before DNS is brought down=2E */
+   =
     struct gc_arena *gc =3D &applied->gc;
+        gc_free(gc);
+        a=
pplied->search_domains =3D clone_dns_domains(dns->search_domains, gc);
+   =
     applied->servers =3D clone_dns_servers(dns->servers, gc);
+        app=
lied->updown =3D string_alloc(dns->updown, gc);
+        applied->updown_fl=
ags =3D dns->updown_flags;
+        dns =3D applied;
+    }
+
 #ifdef _WIN3=
2
-    run_up_down_service(up, o, tt);
+    run_up_down_service(up, o, dns,=
 tt);
 #else
-    run_up_down_command(up, o, tt, duri);
+    run_up_down_co=
mmand(up, dns, tt, duri);
 #endif /* ifdef _WIN32 */
+
+    if (!up)
+    {=

+        gc_free(&applied->gc);
+        CLEAR(*applied);
+    }
 }
diff -=
-git a/src/openvpn/dns=2Eh b/src/openvpn/dns=2Eh
index 2c20b0e=2E=2E63a24fa=
 100644
--- a/src/openvpn/dns=2Eh
+++ b/src/openvpn/dns=2Eh
@@ -79,15 +79,6=
 @@
     const char *sni;
 };
 
-struct dns_updown_runner_info
-{
-    bool=
 required;
-    int fds[2];
-#if !defined(_WIN32)
-    pid_t pid;
-#endif
-=
};
-
 #ifndef N_DHCP_ADDR
 #define N_DHCP_ADDR 4u
 #endif
@@ -120,6 +111,16=
 @@
     enum dns_updown_flags updown_flags;
 };
 
+struct dns_updown_runne=
r_info
+{
+    bool required;
+    int fds[2];
+#if !defined(_WIN32)
+    p=
id_t pid;
+#endif
+    struct dns_options applied_options;
+};
+
 /**
  * P=
arses a string DNS server priority and validates it=2E
  *
@@ -170,7 +171,9=
 @@
 bool dns_options_verify(msglvl_t msglevel, const struct dns_options *o=
);
 
 /**
- * Makes a deep copy of the passed DNS options=2E
+ * Clones DNS=
 options with independent server and domain lists=2E
+ * The --dns-updown c=
ommand and strings in from_dhcp keep their existing
+ * ownership=2E
  *
  =
* @param   o           Pointer to the DNS options to clone
  * @param   gc =
         Pointer to the gc_arena to use for the clone
@@ -193,13 +196,15 @@=

 void dns_options_postprocess_pull(struct dns_options *o);
 
 /**
- * Invo=
kes the action associated with bringing DNS up or down
+ * Uses the current=
 DNS settings for dns-up and saves them for dns-down=2E
+ * dns-down uses t=
he saved settings and releases the copy=2E
+ *
  * @param   up          Boo=
lean to set this call to "up" when true
  * @param   o           Pointer to=
 the program options
  * @param   tt          Pointer to the connection's t=
untap struct
  * @param   duri        Pointer to the updown runner info str=
uct
  */
-void run_dns_up_down(bool up, struct options *o, const struct tun=
tap *tt,
+void run_dns_up_down(bool up, const struct options *o, const stru=
ct tuntap *tt,
                      struct dns_updown_runner_info *duri);
=
 
 /**

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2414?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange=

Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I0a803f2f6=
c128fa9daec848070c4d893ac5c9b99
Gerrit-Change-Number: 2414
Gerrit-PatchSet:=
 1
Gerrit-Owner: Marco Baffo <marco@mandelbit=2Ecom>
Gerrit-Reviewer: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-deve=
l@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>

--gxgJhj2Gr6Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Marco Baffo would like Arne S=
chwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2414?usp=3Demail">View Change</a></p><pr=
e class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;">dns: use applied settings for dns-down<br><br>The client applies=
 PUSH_UPDATE before closing the tunnel=2E As a result,<br>dns-down receives=
 the new DNS settings=2E If the update removes the last<br>server, the clie=
nt skips dns-down entirely and can leave DNS configured=2E<br><br>Save a co=
py of the DNS options used for dns-up=2E Pass that copy to<br>dns-down so i=
t can remove the settings that were applied, then free it=2E<br><br>Copy th=
e domain names and server SNI strings too, so the saved DNS<br>settings own=
 the strings they use=2E<br><br>Change-Id: I0a803f2f6c128fa9daec848070c4d89=
3ac5c9b99<br>Signed-off-by: Marco Baffo &lt;marco@mandelbit=2Ecom&gt;<br>--=
-<br>M src/openvpn/dns=2Ec<br>M src/openvpn/dns=2Eh<br>2 files changed, 61 =
insertions(+), 33 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"=
font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://ge=
rrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/14/2414/1</pre><pre style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --=
git a/src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec</span><br><span>index 8c6fd=
97=2E=2E79c3ac67 100644</span><br><span>--- a/src/openvpn/dns=2Ec</span><br=
><span>+++ b/src/openvpn/dns=2Ec</span><br><span>@@ -245,6 +245,7 @@</span>=
<br><span>         ALLOC_OBJ_CLEAR_GC(*new_entry, struct dns_domain, gc);</=
span><br><span>         struct dns_domain *new_domain =3D *new_entry;</span=
><br><span>         *new_domain =3D *domain;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        new_domain-&gt;name =3D string_alloc(domai=
n-&gt;name, gc);</span><br><span>         new_entry =3D &amp;new_domain-&gt=
;next;</span><br><span>         domain =3D domain-&gt;next;</span><br><span=
>     }</span><br><span>@@ -264,6 +265,7 @@</span><br><span>         struct=
 dns_server *new_server =3D *new_entry;</span><br><span>         *new_serve=
r =3D *server;</span><br><span>         new_server-&gt;domains =3D clone_dn=
s_domains(server-&gt;domains, gc);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        new_server-&gt;sni =3D string_alloc(server-&gt;sni, =
gc);</span><br><span>         new_entry =3D &amp;new_server-&gt;next;</span=
><br><span>         server =3D server-&gt;next;</span><br><span>     }</spa=
n><br><span>@@ -417,10 +419,10 @@</span><br><span> #endif</span><br><span> =
</span><br><span> static void</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-run_up_down_service(bool add, const struct options *o, const struct=
 tuntap *tt)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+run_up_=
down_service(bool add, const struct options *o, const struct dns_options *d=
ns,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
    const struct tuntap *tt)</span><br><span> {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    const struct dns_server *server =3D o-&gt;dns=
_options=2Eservers;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  const struct dns_domain *search_domains =3D o-&gt;dns_options=2Esearch_do=
mains;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const str=
uct dns_server *server =3D dns-&gt;servers;</span><br><span> </span><br><sp=
an>     while (true)</span><br><span>     {</span><br><span>@@ -479,7 +481,=
7 @@</span><br><span>     make_domain_list(&quot;dns server resolve domains=
&quot;, server-&gt;domains, true, nrpt=2Eresolve_domains,</span><br><span> =
                     sizeof(nrpt=2Eresolve_domains));</span><br><span> </sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    make_domain_list(&quo=
t;dns search domains&quot;, search_domains, false, nrpt=2Esearch_domains,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    make_domain_list(=
&quot;dns search domains&quot;, dns-&gt;search_domains, false, nrpt=2Esearc=
h_domains,</span><br><span>                      sizeof(nrpt=2Esearch_domai=
ns));</span><br><span> </span><br><span>     msg(D_LOW, &quot;%s NRPT DNS%s=
%s on &#39;%s&#39; (if_index =3D %lu) using service&quot;,</span><br><span>=
@@ -869,7 +871,7 @@</span><br><span> }</span><br><span> </span><br><span> s=
tatic bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">-run_updown_=
runner(struct options *o, struct dns_updown_runner_info *updown_runner)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+run_updown_runner(const=
 struct dns_options *dns, struct dns_updown_runner_info *updown_runner)</sp=
an><br><span> {</span><br><span>     int dns_pipe_fd[2];</span><br><span>  =
   int ack_pipe_fd[2];</span><br><span>@@ -949,7 +951,7 @@</span><br><span>=
             struct env_set *es =3D env_set_create(&amp;gc);</span><br><spa=
n>             if (dns_vars_setenv(vars, vars_size, es))</span><br><span>  =
           {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
       res =3D do_run_up_down_command(&amp;o-&gt;dns_options, es);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                res =3D do_r=
un_up_down_command(dns, es);</span><br><span>             }</span><br><span=
>             else</span><br><span>             {</span><br><span>@@ -975,1=
5 +977,9 @@</span><br><span> }</span><br><span> </span><br><span> static vo=
id</span><br><span style=3D"color: hsl(0, 100%, 40%);">-run_up_down_command=
(bool up, struct options *o, const struct tuntap *tt,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+run_up_down_command(bool up, const struct=
 dns_options *dns, const struct tuntap *tt,</span><br><span>               =
      struct dns_updown_runner_info *updown_runner)</span><br><span> {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    const struct dns_optio=
ns *dns =3D &amp;o-&gt;dns_options;</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    if (!dns-&gt;updown || (o-&gt;up_script &amp;&amp; !dns_u=
pdown_user_set(dns) &amp;&amp; !dns_updown_forced(dns)))</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        return;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</s=
pan><br><span>     int status =3D -1;</span><br><span>     struct gc_arena =
gc =3D gc_new();</span><br><span>     struct env_set *es =3D env_set_create=
(&amp;gc);</span><br><span>@@ -997,7 +993,7 @@</span><br><span>     else</s=
pan><br><span>     {</span><br><span>         /* Need to set up privilege p=
reserving child first */</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        if (updown_runner-&gt;pid &lt; 1 &amp;&amp; !run_updown_runner(o=
, updown_runner))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if (updown_runner-&gt;pid &lt; 1 &amp;&amp; !run_updown_runner(dns, u=
pdown_runner))</span><br><span>         {</span><br><span>             gc_f=
ree(&amp;gc);</span><br><span>             return;</span><br><span>@@ -1107=
,24 +1103,26 @@</span><br><span> }</span><br><span> </span><br><span> void<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-run_dns_up_down(bool u=
p, struct options *o, const struct tuntap *tt,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+run_dns_up_down(bool up, const struct options *o=
, const struct tuntap *tt,</span><br><span>                 struct dns_updo=
wn_runner_info *duri)</span><br><span> {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    if (!o-&gt;dns_options=2Eservers)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    struct dns_options *applied =3D &a=
mp;duri-&gt;applied_options;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    const struct dns_options *dns =3D up ? &amp;o-&gt;dns_options =
: applied;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!=
dns-&gt;servers)</span><br><span>     {</span><br><span>         return;</s=
pan><br><span>     }</span><br><span> #ifdef _WIN32</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    /* Don&#39;t use iservice in DHCP mode =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Skip DNS s=
etup through iservice in DHCP mode=2E */</span><br><span>     const struct =
tuntap_options *tto =3D &amp;o-&gt;tuntap_options;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    if (tto-&gt;ip_win32_type =3D=3D IPW32_SET=
_DHCP_MASQ || tto-&gt;ip_win32_type =3D=3D IPW32_SET_ADAPTIVE)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    if (up &amp;&amp; (tto-&gt;i=
p_win32_type =3D=3D IPW32_SET_DHCP_MASQ || tto-&gt;ip_win32_type =3D=3D IPW=
32_SET_ADAPTIVE))</span><br><span>     {</span><br><span>         return;</=
span><br><span>     }</span><br><span> #endif</span><br><span> </span><br><=
span>     /* Warn about adding servers of unsupported AF */</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    const struct dns_server *s =3D o-=
&gt;dns_options=2Eservers;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    const struct dns_server *s =3D dns-&gt;servers;</span><br><span>=
     while (up &amp;&amp; s)</span><br><span>     {</span><br><span>       =
  size_t bad_count =3D 0;</span><br><span>@@ -1153,9 +1151,34 @@</span><br>=
<span>         s =3D s-&gt;next;</span><br><span>     }</span><br><span> </=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (up)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#ifndef _WIN32</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        if (!dns-&gt;updown || (o-&gt;up_scrip=
t &amp;&amp; !dns_updown_user_set(dns) &amp;&amp; !dns_updown_forced(dns)))=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            return;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        /* Push processing can replace these options before DNS is brou=
ght down=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   struct gc_arena *gc =3D &amp;applied-&gt;gc;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        gc_free(gc);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        applied-&gt;search_domains =3D clone_d=
ns_domains(dns-&gt;search_domains, gc);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        applied-&gt;servers =3D clone_dns_servers(dns-&=
gt;servers, gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     applied-&gt;updown =3D string_alloc(dns-&gt;updown, gc);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        applied-&gt;updown_flags =
=3D dns-&gt;updown_flags;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        dns =3D applied;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span> #ifdef _WIN32</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    run_up_down_service(up, o, tt);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    run_up_down_service(up, o, dns, tt);</span><br><=
span> #else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    run_up=
_down_command(up, o, tt, duri);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    run_up_down_command(up, dns, tt, duri);</span><br><span> #e=
ndif /* ifdef _WIN32 */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!up)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp;applied-&gt;gc)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        CLEAR(*app=
lied);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span> }</span><br><span>diff --git a/src/openvpn/dns=2Eh b/src/openvpn/=
dns=2Eh</span><br><span>index 2c20b0e=2E=2E63a24fa 100644</span><br><span>-=
-- a/src/openvpn/dns=2Eh</span><br><span>+++ b/src/openvpn/dns=2Eh</span><b=
r><span>@@ -79,15 +79,6 @@</span><br><span>     const char *sni;</span><br>=
<span> };</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-struct dns_updown_runner_info</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bo=
ol required;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int f=
ds[2];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if !defined(_W=
IN32)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    pid_t pid;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-};</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-</span><br><span> #ifndef N_DHCP_ADDR</span><br><span> #d=
efine N_DHCP_ADDR 4u</span><br><span> #endif</span><br><span>@@ -120,6 +111=
,16 @@</span><br><span>     enum dns_updown_flags updown_flags;</span><br><=
span> };</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+struct dns_updown_runner_info</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   bool required;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  int fds[2];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if !d=
efined(_WIN32)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p=
id_t pid;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct dns_options =
applied_options;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /*=
*</span><br><span>  * Parses a string DNS server priority and validates it=
=2E</span><br><span>  *</span><br><span>@@ -170,7 +171,9 @@</span><br><span=
> bool dns_options_verify(msglvl_t msglevel, const struct dns_options *o);<=
/span><br><span> </span><br><span> /**</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">- * Makes a deep copy of the passed DNS options=2E</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * Clones DNS options with i=
ndependent server and domain lists=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * The --dns-updown command and strings in from_dhcp keep=
 their existing</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * o=
wnership=2E</span><br><span>  *</span><br><span>  * @param   o           Po=
inter to the DNS options to clone</span><br><span>  * @param   gc          =
Pointer to the gc_arena to use for the clone</span><br><span>@@ -193,13 +19=
6,15 @@</span><br><span> void dns_options_postprocess_pull(struct dns_optio=
ns *o);</span><br><span> </span><br><span> /**</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">- * Invokes the action associated with bringing DNS=
 up or down</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Uses =
the current DNS settings for dns-up and saves them for dns-down=2E</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * dns-down uses the saved s=
ettings and releases the copy=2E</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *</span><br><span>  * @param   up          Boolean to set thi=
s call to &quot;up&quot; when true</span><br><span>  * @param   o          =
 Pointer to the program options</span><br><span>  * @param   tt          Po=
inter to the connection&#39;s tuntap struct</span><br><span>  * @param   du=
ri        Pointer to the updown runner info struct</span><br><span>  */</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-void run_dns_up_down(bool=
 up, struct options *o, const struct tuntap *tt,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+void run_dns_up_down(bool up, const struct opt=
ions *o, const struct tuntap *tt,</span><br><span>                      str=
uct dns_updown_runner_info *duri);</span><br><span> </span><br><span> /**</=
span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2414?usp=3Demail">change 2414</a>=2E To unsubscribe, or for hel=
p writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sch=
ema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http=
://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2414?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: newchange </div>
<div style=3D"display:none"> Gerrit-Project: ope=
nvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div =
style=3D"display:none"> Gerrit-Change-Id: I0a803f2f6c128fa9daec848070c4d893=
ac5c9b99 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2414 </d=
iv>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"di=
splay:none"> Gerrit-Owner: Marco Baffo &lt;marco@mandelbit=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>

</body></html>
--gxgJhj2Gr6Y=--


--===============7090824800726904962==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7090824800726904962==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7090824800726904962==--

