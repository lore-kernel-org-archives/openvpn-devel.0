Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3FC606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 09:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WWmB4KHo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XodMdP7Y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=N8CM4aq5;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Fx634WhY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KqkNkSlVLnGnNrxfgjLJqRdFljiJvvv41VgdXrT4VVI=; b=WWmB4KHoinjQWWOlwA9Dal5h87
	/7ZFKZochYbucwEC2vej2mBvNg7ZHGnzucYNrp9iauJWscAhZ1WmJCAH8mFYQKRKMDyfmyDdUfPFi
	t/vJcRYwQqtbHjN8LvN59Y8+fZBvcpsCUfh7oaFLb9I+KEVMtKYHbPhSNEPBsrgWlJVU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xi6xv-000000001yL-0naS;
	Mon, 28 Dec 2026 09:24:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xi6xt-000000001yE-1A6a
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 09:24:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ansZtg3PxtjDrrCMW7z0/S0eFwrgb553X5OLPlmggXY=; b=XodMdP7Yepoj5Yp4oioUbIOWWX
 yAeNY6EPs1mrZ1+qpuYigzWQKJwTmWSjeX6nUmq/WefOqUI1oL9ofKL6Qn+tnG/JtlFm3Zg2nBuAh
 dQlr1wWXhbU37BHwyU6lgpnp96UDtHgvVevR3wG7B1en9HN6BKFawmEKplFG3Ffw8B7U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ansZtg3PxtjDrrCMW7z0/S0eFwrgb553X5OLPlmggXY=; b=N8CM4aq5WYFJLbJ3wLXQhXMt9C
 Hr9Jn0MFfeL6+QYditlV4xvrLt/gV8x73xRaV40YPO2CBqfpkSAUICYZjqUkbJejbuC90g9yTuP+6
 1xUjoR2KyPDMqYHJ4SoaqZ46aOA01zl/OUh5wEnupzG3zPyzxxGjFPYAvn8ExjBZGxIo=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xi6xr-000000003g7-2xvA for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 09:24:25 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4f15e363f36so1611437f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 01:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798449857; x=1799054657; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ansZtg3PxtjDrrCMW7z0/S0eFwrgb553X5OLPlmggXY=;
 b=Fx634WhYHSAH3w7jggNcrIQp2H4QdLZ7Wi86egQ6Qg9MIwp9ykhw3zRAJ/x3Si1tiJ
 8n6w7OrGKCil4wo2f5z15ihHhPf3eErN8K5t/njFE1U+AWWwYahEYJbvKoR9ZQ975M4T
 YlGEYf3O2OU51jIrU6lMKc9AD0ogT1CpQbfjBEAyEF71JTTvjNhgCtWWZ3HsgwrP4jWS
 LkZMqKbx57WsrEqXRt6B1G01k0pzzGpfzZ78n/+XIbycfkr38NiVEYOfTddR6pkxvKqe
 5wwMB8Um7Sr2lChyFXOA0VJ0bRcH5ZUB2R7aNGuwpB8a8KHHwAA3H9gjHF8eAzqifL3O
 9COQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798449857; x=1799054657;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ansZtg3PxtjDrrCMW7z0/S0eFwrgb553X5OLPlmggXY=;
 b=P00yJLymiYNi+kf+7TiTsCUlACLBDMiUKJOIBbTHb92yjd4rXtZPQS2nJBdR4SkPlM
 QvgHSsbfo3fTh8151nXAhq78G+1AujdgzGr/HMhZjSv8jLNY9SuBxYkVbVWvbukDTqD/
 Err0m5t8srUIb65AuwWsy7/Wv6XWNh0NG/pk45ymohHvIBm/nZDBF747RfAMMu5EKZQq
 iN5fHWvieHZ9W00XvT/NeCmbc/oY7MNxGgWcMP5R40RrU7o6xcy/ODXe4QFAz4iEFK12
 05v8y5BuE7ZfM8526bQtd9INmdYKQRwFG2dfW9jwt0bey7MTpcMl6Re4X9oPx9IZBuJD
 CYjw==
X-Forwarded-Encrypted: i=1;
 AL+hErECqcRBk0DUTQKxvYC00tyW70bUM25wd7QHd11/Tmohep/OGBWM2K0VvHduc4CQ/HKPeCr4AGX0sj73Mked@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEAyf/BXPCweGNSGm8GBfk9f6ezSMKc2zaSw2oxcPBuQKlqEuV3
 4QZGaMGsXAbqI/V36Dxz2mUyqupsSkeYb3mxKyUvahpf82C4znj75GOA+qwRHl+rNmUyI2oYHOU
 W+7h3VeQ8kWmUOReeTq2xvIws633cn721bW+LIIv1erlrR4HoZag9+tdJNIkyySAej/+M
X-Gm-Gg: AZFdTZexsVT18KzwOHQarxyKdc3N+0Hb5yy8EA8Ue6LSSa8SXtV0XWRgZz85MdppsH6
 /Ee72pJtzofnHw+6QZOmAJDXME8WW9ARqbMeiP6sZhtDHLp1MIbpaku3AALYATvNT8TZcVFdqwv
 b4QG0+ino6ZqNWwoWkBjSJEuK+RRw7zEOQVKlM/cGwFyMBnOs+QP014Ctw+HOk+cah8wI0rk1Cl
 Q9LpeBRl+YVB/hQaL/AmYQJeGPLABSeflGV/tUC5n/U+o5v361Bn5N+MBRrX5D4qKH1rWFM1D4c
 077bjtx+OoQ7umFx3hlbgBqwsm4sUEjs/wFa/jxLaQ/K3pBIb/mjNrOGtYdDbbnqsfUG0ZrOZM+
 FpRJ91ih5kfF0lYEgWS/ryxyxXXVjgekGRc8JruQGJHRA/lT78GMVuF+rDV9ksH3Iu1eEMYMEXX
 dK15u90jzSk8c7X0tgdZflUOb9vHBusk3dtPSWoZm66xrli8NC/S2pXuuMlaP+Hpk/o62LPwFwC
 EfZsbquT3OmYNjmFSDMQF/PAY0cEkZqBlVzUlDXNWb0klQ82h4Ysi24SwntPcRSLUIzy9DocF/D
 r+mqOixeDYgmMF8lF4/BBqeIijHgjNuYXcJLFyYo4H1OrVLgjfgEG1iFeocoCj9xZmWmuiKIfJB
 goyaKhMgEMqTF+fb8lvvDoXw27FFsr0ghnlXq9F11UMbfhSMoO4Zk3R9YKEuy5SJAUDiDUxhD4L
 tzvpa/pzlZBVbUih1uXlFclxtgE8xhat1VCnXA1U8=
X-Received: by 2002:a05:6000:288c:b0:4f1:6ac6:6b64 with SMTP id
 ffacd0b85a97d-4f16ac66c4fmr4073140f8f.33.1798449856875; 
 Mon, 28 Dec 2026 01:24:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a372csm35691722f8f.16.2026.12.28.01.24.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 01:24:16 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 09:24:16 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
X-Gerrit-Change-Number: 2471
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2471?usp=email>
X-Gerrit-Commit: 511e96d07d7a8386929c0077db8aa534bc14b334
In-Reply-To: <gerrit.1798032905000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
References: <gerrit.1798032905000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDMyOTA1MDAwLkk0YjA3ZGJjNmFkMWYyOTAyMWUxYmU0NzY2NTAwZjRkMjkxYmJhZGM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <618588d035993499bc9c5db0ff64e0ff4893e7da-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xi6xr-000000003g7-2xvA
Subject: [Openvpn-devel] [M] Change in openvpn[release/2.7]: Free address
 lists by DNS cache ownership, not --preresolve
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2118240533776019304=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2118240533776019304==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Ei8/dzJPo8s="; charset=UTF-8

--Ei8/dzJPo8s=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2471?usp=3Demail )

Change subject: Free address lists by DNS c=
ache ownership, not --preresolve
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

Free address lists by DNS cache ownership, not --preres=
olve

With --preresolve, remote_list and bind_local were never freed on the=

assumption that they came from the DNS cache, which is freed with the
cont=
ext gc=2E Lookups that miss the cache leaked a getaddrinfo() list on
every =
restart=2E Meanwhile phase2_socks_client() freed remote_list
unconditionall=
y, a double free once the cache hits=2E

Free a list unless the cache owns =
it=2E

Backport: the helpers go to socket=2Ec, 2=2E7 has no resolve=2Ec=2E
=

Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
Signed-off-by: Razvan=
 Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <gert@greenie=2Emu=
c=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2471
(cherry=
 picked from commit aabd19da9f98e24a8ca80d27f1b7ed2785a7d9b3)
Message-Id: <=
20261227202117=2E26339-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-a=
rchive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42992=2Ehtml
Signed=
-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/init=2Ec
=
M src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
3 files changed, 35 inser=
tions(+), 21 deletions(-)




diff --git a/src/openvpn/init=2Ec b/src/openv=
pn/init=2Ec
index e88327f=2E=2Ea0cb773 100644
--- a/src/openvpn/init=2Ec
++=
+ b/src/openvpn/init=2Ec
@@ -501,13 +501,9 @@
  * Clear the remote address =
list
  */
 static void
-clear_remote_addrlist(struct link_socket_addr *lsa,=
 bool free)
+clear_remote_addrlist(struct link_socket_addr *lsa, const stru=
ct cached_dns_entry *dns_cache)
 {
-    if (lsa->remote_list && free)
-    =
{
-        freeaddrinfo(lsa->remote_list);
-    }
-    lsa->remote_list =3D=
 NULL;
+    free_addrinfo_unless_cached(dns_cache, &lsa->remote_list);
    =
 lsa->current_remote =3D NULL;
 }
 
@@ -556,8 +552,7 @@
                   =
   */
                     if (c->c1=2Elink_socket_addrs[0]=2Eremote_list)
=
                     {
-                        clear_remote_addrlist(&c->c=
1=2Elink_socket_addrs[0],
-                                              !c=
->options=2Eresolve_in_advance);
+                        clear_remote_addr=
list(&c->c1=2Elink_socket_addrs[0], c->c1=2Edns_cache);
                   =
  }
 
                     /* close_instance should have cleared the addrin=
fo objects */
@@ -4003,7 +3998,7 @@
                        && c->c1=2Elink=
_socket_addrs[0]=2Ecurrent_remote->ai_next)
                       || c->op=
tions=2Eno_advance)))))
     {
-        clear_remote_addrlist(&c->c1=2Elink=
_socket_addrs[0], !c->options=2Eresolve_in_advance);
+        clear_remote_=
addrlist(&c->c1=2Elink_socket_addrs[0], c->c1=2Edns_cache);
     }
 
     /=
* Clear the remote actual address when persist_remote_ip is not in use */
@=
@ -4019,12 +4014,7 @@
     {
         for (int i =3D 0; i < c->c1=2Elink_so=
ckets_num; i++)
         {
-            if (c->c1=2Elink_socket_addrs[i]=2E=
bind_local && !c->options=2Eresolve_in_advance)
-            {
-           =
     freeaddrinfo(c->c1=2Elink_socket_addrs[i]=2Ebind_local);
-            =
}
-
-            c->c1=2Elink_socket_addrs[i]=2Ebind_local =3D NULL;
+     =
       free_addrinfo_unless_cached(c->c1=2Edns_cache, &c->c1=2Elink_socket_=
addrs[i]=2Ebind_local);
         }
     }
 }
diff --git a/src/openvpn/socke=
t=2Ec b/src/openvpn/socket=2Ec
index 6b93622=2E=2Ebd2d95e 100644
--- a/src/=
openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -274,6 +274,28 @@
     r=
eturn -1;
 }
 
+static bool
+dns_cache_owns(const struct cached_dns_entry *=
dns_cache, const struct addrinfo *ai)
+{
+    for (const struct cached_dns_=
entry *ph =3D dns_cache; ph; ph =3D ph->next)
+    {
+        if (ph->ai =
=3D=3D ai)
+        {
+            return true;
+        }
+    }
+    retu=
rn false;
+}
+
+void
+free_addrinfo_unless_cached(const struct cached_dns_e=
ntry *dns_cache, struct addrinfo **ai)
+{
+    if (*ai && !dns_cache_owns(d=
ns_cache, *ai))
+    {
+        freeaddrinfo(*ai);
+    }
+    *ai =3D NULL=
;
+}
 
 static int
 do_preresolve_host(struct context *c, const char *hostn=
ame, const char *servname, const int af,
@@ -1607,12 +1629,8 @@
     sock->=
remote_port =3D sock->proxy_dest_port;
 
     addr_zero_host(&sock->info=2E=
lsa->actual=2Edest);
-    if (sock->info=2Elsa->remote_list)
-    {
-      =
  freeaddrinfo(sock->info=2Elsa->remote_list);
-        sock->info=2Elsa->c=
urrent_remote =3D NULL;
-        sock->info=2Elsa->remote_list =3D NULL;
- =
   }
+    free_addrinfo_unless_cached(sock->dns_cache, &sock->info=2Elsa->r=
emote_list);
+    sock->info=2Elsa->current_remote =3D NULL;
 
     resolve=
_remote(sock, 1, sig_info);
 }
diff --git a/src/openvpn/socket=2Eh b/src/op=
envpn/socket=2Eh
index ea0e6e712=2E=2Ed07abf4 100644
--- a/src/openvpn/sock=
et=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -363,6 +363,12 @@
 
 void do_prereso=
lve(struct context *c);
 
+/**
+ * Free \c *ai unless it is a cached entry,=
 and set it to NULL=2E Cached
+ * entries are freed with the context gc, ne=
ver with freeaddrinfo()=2E
+ */
+void free_addrinfo_unless_cached(const str=
uct cached_dns_entry *dns_cache, struct addrinfo **ai);
+
 void link_socket=
_close(struct link_socket *sock);
 
 void sd_close(socket_descriptor_t *sd)=
;

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2471?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerri=
t-Project: openvpn
Gerrit-Branch: release/2=2E7
Gerrit-Change-Id: I4b07dbc6=
ad1f29021e1be4766500f4d291bbadc6
Gerrit-Change-Number: 2471
Gerrit-PatchSet=
: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Revie=
wer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doerin=
g <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>

--Ei8/dzJPo8s=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2471?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Free address lists by DNS cache ow=
nership, not --preresolve<br><br>With --preresolve, remote_list and bind_lo=
cal were never freed on the<br>assumption that they came from the DNS cache=
, which is freed with the<br>context gc=2E Lookups that miss the cache leak=
ed a getaddrinfo() list on<br>every restart=2E Meanwhile phase2_socks_clien=
t() freed remote_list<br>unconditionally, a double free once the cache hits=
=2E<br><br>Free a list unless the cache owns it=2E<br><br>Backport: the hel=
pers go to socket=2Ec, 2=2E7 has no resolve=2Ec=2E<br><br>Change-Id: I4b07d=
bc6ad1f29021e1be4766500f4d291bbadc6<br>Signed-off-by: Razvan Cojocaru &lt;r=
azvanc@mailbox=2Eorg&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2471<br=
>(cherry picked from commit aabd19da9f98e24a8ca80d27f1b7ed2785a7d9b3)<br>Me=
ssage-Id: &lt;20261227202117=2E26339-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: =
https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/ms=
g42992=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt=
;<br>---<br>M src/openvpn/init=2Ec<br>M src/openvpn/socket=2Ec<br>M src/ope=
nvpn/socket=2Eh<br>3 files changed, 35 insertions(+), 21 deletions(-)<br><b=
r></pre>
<pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec</span>=
<br><span>index e88327f=2E=2Ea0cb773 100644</span><br><span>--- a/src/openv=
pn/init=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -=
501,13 +501,9 @@</span><br><span>  * Clear the remote address list</span><b=
r><span>  */</span><br><span> static void</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-clear_remote_addrlist(struct link_socket_addr *lsa, boo=
l free)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+clear_remote=
_addrlist(struct link_socket_addr *lsa, const struct cached_dns_entry *dns_=
cache)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    if (lsa-&gt;remote_list &amp;&amp; free)</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        freeaddrinfo(lsa-&gt;remote_list);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    lsa-&gt;remote_list =3D NULL;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    free_addrinfo_unless_cached(dns_cache, &a=
mp;lsa-&gt;remote_list);</span><br><span>     lsa-&gt;current_remote =3D NU=
LL;</span><br><span> }</span><br><span> </span><br><span>@@ -556,8 +552,7 @=
@</span><br><span>                      */</span><br><span>                =
     if (c-&gt;c1=2Elink_socket_addrs[0]=2Eremote_list)</span><br><span>   =
                  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
                      clear_remote_addrlist(&amp;c-&gt;c1=2Elink_socket_add=
rs[0],</span><br><span style=3D"color: hsl(0, 100%, 40%);">-               =
                               !c-&gt;options=2Eresolve_in_advance);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                        cl=
ear_remote_addrlist(&amp;c-&gt;c1=2Elink_socket_addrs[0], c-&gt;c1=2Edns_ca=
che);</span><br><span>                     }</span><br><span> </span><br><s=
pan>                     /* close_instance should have cleared the addrinfo=
 objects */</span><br><span>@@ -4003,7 +3998,7 @@</span><br><span>         =
               &amp;&amp; c-&gt;c1=2Elink_socket_addrs[0]=2Ecurrent_remote-=
&gt;ai_next)</span><br><span>                       || c-&gt;options=2Eno_a=
dvance)))))</span><br><span>     {</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        clear_remote_addrlist(&amp;c-&gt;c1=2Elink_socket_addr=
s[0], !c-&gt;options=2Eresolve_in_advance);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        clear_remote_addrlist(&amp;c-&gt;c1=2Elink_=
socket_addrs[0], c-&gt;c1=2Edns_cache);</span><br><span>     }</span><br><s=
pan> </span><br><span>     /* Clear the remote actual address when persist_=
remote_ip is not in use */</span><br><span>@@ -4019,12 +4014,7 @@</span><br=
><span>     {</span><br><span>         for (int i =3D 0; i &lt; c-&gt;c1=2E=
link_sockets_num; i++)</span><br><span>         {</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-            if (c-&gt;c1=2Elink_socket_addrs[i]=
=2Ebind_local &amp;&amp; !c-&gt;options=2Eresolve_in_advance)</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-            {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                freeaddrinfo(c-&gt;c1=2Elin=
k_socket_addrs[i]=2Ebind_local);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-            }</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            c-&gt;=
c1=2Elink_socket_addrs[i]=2Ebind_local =3D NULL;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            free_addrinfo_unless_cached(c-&gt;=
c1=2Edns_cache, &amp;c-&gt;c1=2Elink_socket_addrs[i]=2Ebind_local);</span><=
br><span>         }</span><br><span>     }</span><br><span> }</span><br><sp=
an>diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</span><br><=
span>index 6b93622=2E=2Ebd2d95e 100644</span><br><span>--- a/src/openvpn/so=
cket=2Ec</span><br><span>+++ b/src/openvpn/socket=2Ec</span><br><span>@@ -2=
74,6 +274,28 @@</span><br><span>     return -1;</span><br><span> }</span><b=
r><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+static boo=
l</span><br><span style=3D"color: hsl(120, 100%, 40%);">+dns_cache_owns(con=
st struct cached_dns_entry *dns_cache, const struct addrinfo *ai)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    for (const struct cached_dns_entry *ph =3D =
dns_cache; ph; ph =3D ph-&gt;next)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (ph-&gt;ai =3D=3D ai)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            return true;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return fals=
e;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+free_addrinfo_unless_cached(const struct cached_dns_entry *dns_cache,=
 struct addrinfo **ai)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (*ai &am=
p;&amp; !dns_cache_owns(dns_cache, *ai))</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        freeaddrinfo(*ai);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    *ai =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span> </span><br><span> static int</span><br><span> do_preresolv=
e_host(struct context *c, const char *hostname, const char *servname, const=
 int af,</span><br><span>@@ -1607,12 +1629,8 @@</span><br><span>     sock-&=
gt;remote_port =3D sock-&gt;proxy_dest_port;</span><br><span> </span><br><s=
pan>     addr_zero_host(&amp;sock-&gt;info=2Elsa-&gt;actual=2Edest);</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    if (sock-&gt;info=2Elsa-=
&gt;remote_list)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        freeaddrinfo(=
sock-&gt;info=2Elsa-&gt;remote_list);</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        sock-&gt;info=2Elsa-&gt;current_remote =3D NULL;</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        sock-&gt;info=2E=
lsa-&gt;remote_list =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    fr=
ee_addrinfo_unless_cached(sock-&gt;dns_cache, &amp;sock-&gt;info=2Elsa-&gt;=
remote_list);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    so=
ck-&gt;info=2Elsa-&gt;current_remote =3D NULL;</span><br><span> </span><br>=
<span>     resolve_remote(sock, 1, sig_info);</span><br><span> }</span><br>=
<span>diff --git a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh</span><b=
r><span>index ea0e6e712=2E=2Ed07abf4 100644</span><br><span>--- a/src/openv=
pn/socket=2Eh</span><br><span>+++ b/src/openvpn/socket=2Eh</span><br><span>=
@@ -363,6 +363,12 @@</span><br><span> </span><br><span> void do_preresolve(=
struct context *c);</span><br><span> </span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * Free \c *ai unless it is a cached entry, and set it to NULL=2E Cached<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * entries are freed=
 with the context gc, never with freeaddrinfo()=2E</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+void free_addrinfo_unless_cached(const struct cached_dns_ent=
ry *dns_cache, struct addrinfo **ai);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span> void link_socket_close(struct link_sock=
et *sock);</span><br><span> </span><br><span> void sd_close(socket_descript=
or_t *sd);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2471?usp=3Demail">change 2471</a>=2E To unsubscribe=
, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2471?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Pr=
oject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: release/2=
=2E7 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I4b07dbc6ad1f290=
21e1be4766500f4d291bbadc6 </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 2471 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>=

<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>=

<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@li=
sts=2Esourceforge=2Enet&gt; </div>

</body></html>
--Ei8/dzJPo8s=--


--===============2118240533776019304==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2118240533776019304==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2118240533776019304==--

