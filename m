Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6987606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 13:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=i4YjCsuL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=a3ghPPWl;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kjIYXb25;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=UbIe7Sly
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=8s7W2R/8tusVzVA2/TTqzxzT7gDiRzRYXx10IeY4PsM=; b=i4YjCsuLLA39+0NJejtFc1Eq13
	ZkHa1wNaxrYjNLCeS/ErA/k2e85ZNUaEEPPRnN+xqldbdgRhsXfP8iZip32BOXa8jg8ZFm7tZIXsN
	sXAv09kX3NKQ0Jhy8YcTO7n4jYMuEwyGr+Twpvkalv8xLr1mUl5nR/jvi/oUf9OPlgrc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgMUv-000000002tl-34I6;
	Wed, 23 Dec 2026 13:35:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgMUt-000000002te-3yB0
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 13:35:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kIDgvUdeQ0adAl84RRWXtGXmT3z5AkS1bxVFUaxLcXU=; b=a3ghPPWlWdIW/Atotbus1dmu1e
 b7I3KYOUUElrTg34558WpkebGPaqb+dESLEx7g2tRPCNpt9kLNU04C8pUtfPIMSnBvxW1ErnVkitp
 EikHyEv+O+qEb6v9rSLDCR6BscLEqsqxlVyoLSTz5Ybqcz25PQkTXk2S30EcoTg0JlPc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kIDgvUdeQ0adAl84RRWXtGXmT3z5AkS1bxVFUaxLcXU=; b=kjIYXb25d7Jy0GLqpe6JU0/kt7
 rW5p9pcQfxPC3NRYgDcWeWfcblRWfa/nvURkMN27CcfgINfSf8AzjCjkuQthd+topZl+XRfOXip7Z
 dZoKX1CJcwKWw9GTZgEZgwwzvTBz6h2wiaXkOCgdGPYphD2+OaH9dvvKi/BVGj0iEnWs=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgMUs-0000000051y-3byR for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 13:35:15 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bdb10988eeso15397375e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 05:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798032908; x=1798637708; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kIDgvUdeQ0adAl84RRWXtGXmT3z5AkS1bxVFUaxLcXU=;
 b=UbIe7SlyjK53p9zV6jEBcw7eLutKGwW1MSb23P2HRBFKnPnNn5P8lQrHADm6QY6aWC
 LVQlCDUxEyPvpRiYEMr9+aT3Po+TqjqYsM2ce7VSnHpRypZUeCS7h/PXomAYK+k35rGa
 tpL3EfCQdX/Y02n4JQK+Gzrd77GnW1McUHgBLsEVkS0O3gBnywBLuhfr/WO0DbQ3Wb2F
 4tSkg9eoDHHLc9i4gr0SfUfbEajpwofii7cjpbd+gAQ29j627rJwoV6jeV9LUNc1eFwh
 hNo3Vs0YpLDIbLpTUbVQLiI1ytaG1Da1C9JFbEUQtZTl06gkTz3P8/ixZV39h2hzkJVa
 N7ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798032908; x=1798637708;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kIDgvUdeQ0adAl84RRWXtGXmT3z5AkS1bxVFUaxLcXU=;
 b=P52tiH7ExEHVaDXzsyVY4D13PP3+LAzUXEWkhxAR0W6oj4QMHNb0bpOsu1EdrO0TGO
 HiyJE2kXh/me9M9GI/H2zK/B+VyANf/MxyXWGAcHRkdqJISVOOjx3YbIZOrA7WmD6tjD
 crwVWcV9a3I7vYMSNUj9kZ6mjkvA7MuQrOtze2vdHhj91ieFB9egZ68LWott1usVVWYi
 eIWCmEqxWcRNRygZM19+q5Fpl2a2s7BIWojB0FuHzg1clVBTcjZXeihASanDl7lh4gIW
 vc8NHGuEp9QXtBZngruQN4ghbs7uF23GIq/WPhhnobXKOfYzjehWWFRT/B8KrEit+jwy
 v5VQ==
X-Gm-Message-State: AB4q+uE1E/0gQDP6YNN5eaRzbukOx/oYF+mrJfaIGekVn5XKre+Y8XIO
 Gr4qQpQZFjJoi+ye3YvCgt6+iOTPapqFkHIZHI+iMVLZ/v7Boyp1HQdyiwLMAeRJBE3jMeOaq4t
 mbwckRxP4CFhfRxFnQC3ZuAf/HjWqcI5KzptT9S8rjRZCMVCrfMI026K2IQ/5FHE9nZAEm5LpZp
 Ur0c1iYA==
X-Gm-Gg: AZFdTZci0FZjCqCIaOZ8rZZ5mQbyVDhI/rb7TS2p+pqHxMsnQt/Uxv5lRHB+D05vEnF
 LkBaoB8Os6u8m8KCwwGwE5OhlxyOGeKQVC+mPPlWxXse2aH+T85nIcCDfN88piPHDeF517g7zrI
 Ka6dovHTrrOPGG/xpsUAGigbptN1vxtmepEugoC3iG9xGXpXFoz9OMi2zII69/TOva0213cLfIb
 B4YLYL9rHQ6V2wc+4+M+QT+fNEj4viaB4gg+evSMIXxHj1kI6CVlrp8SBR+6ypVyxc9CQJEGPd0
 2LTj//dQw4c8c8OaWoPRp7nW+u2PKQ7UQrmCZHWuweEzQ+yIQWK1RWGe6xeC2m+zmXBkmoGmuEA
 9P0pcD0slOdtGNBZWM/nMy/Wxc6Aw/tKIlPF5xjg8mfuuWdRsOrK0G8gODVH/TFgT0iKBoZWOxx
 ApFVRCJF2FaIYc1XL5JQT3qULssBDk7tSFytj+6bCBTlh4jB1HSibUJwk9COzmnq0m4psjhnjWL
 s4lFgZx/kuq8wMU7UPEff8tTs3IjkIFquSEwTnMpAVG4An9s7KgV+U5VjaugUOpY7mDyI7SuDTL
 Gvz1MYLJqtDLiSe0dnZobkvZ4s2j6VlCwdQZbe6DEkWCAv9jQ/O1XZZrQpSer7LyMxa7Y5fE2u0
 /8zJBGdJbEy4SPHj3EtD6EItis2KI3uw4+LFYBbUH/f9nWk8P1041vzM7RG/v86uX1ecbHdIMUj
 ClJ+TvxQ4RGlO9PCrKSt9UZycClSIloxadsPd7Pg==
X-Received: by 2002:a05:600c:a08b:b0:4bc:9068:fc5a with SMTP id
 5b1f17b1804b1-4bdcf8d692bmr100032805e9.19.1798032907954; 
 Wed, 23 Dec 2026 05:35:07 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm432362155e9.2.2026.12.23.05.35.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 05:35:07 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 13:35:07 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
X-Gerrit-Change-Number: 2471
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2471?usp=email>
X-Gerrit-Commit: a0d677dbcb51e838fc538f3a50cd5cd449de2be7
References: <gerrit.1798032905000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDMyOTA1MDAwLkk0YjA3ZGJjNmFkMWYyOTAyMWUxYmU0NzY2NTAwZjRkMjkxYmJhZGM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <818491add9ad9c8ec9f01308f9214775dd8ee9e6-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgMUs-0000000051y-3byR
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
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2234512552239263238=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2234512552239263238==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="sQk6Q3t9uO0="; charset=UTF-8

--sQk6Q3t9uO0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2471?usp=3Demail

to review the following change=2E
=


Change subject: Free address lists by DNS cache ownership, not --preresol=
ve
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Free addre=
ss lists by DNS cache ownership, not --preresolve

With --preresolve, remot=
e_list and bind_local were never freed on the
assumption that they came fro=
m the DNS cache, which is freed with the
context gc=2E Lookups that miss th=
e cache leaked a getaddrinfo() list on
every restart=2E Meanwhile phase2_so=
cks_client() freed remote_list
unconditionally, a double free once the cach=
e hits=2E

Free a list unless the cache owns it=2E

Backport: the helpers g=
o to socket=2Ec, 2=2E7 has no resolve=2Ec=2E

Change-Id: I4b07dbc6ad1f29021=
e1be4766500f4d291bbadc6
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eo=
rg>
(cherry picked from commit aabd19da9f98e24a8ca80d27f1b7ed2785a7d9b3)
--=
-
M src/openvpn/init=2Ec
M src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
=
3 files changed, 35 insertions(+), 21 deletions(-)



  git pull ssh://gerr=
it=2Eopenvpn=2Enet:29418/openvpn refs/changes/71/2471/1

diff --git a/src/o=
penvpn/init=2Ec b/src/openvpn/init=2Ec
index e88327f=2E=2Ea0cb773 100644
--=
- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -501,13 +501,9 @@
  =
* Clear the remote address list
  */
 static void
-clear_remote_addrlist(st=
ruct link_socket_addr *lsa, bool free)
+clear_remote_addrlist(struct link_s=
ocket_addr *lsa, const struct cached_dns_entry *dns_cache)
 {
-    if (lsa-=
>remote_list && free)
-    {
-        freeaddrinfo(lsa->remote_list);
-    =
}
-    lsa->remote_list =3D NULL;
+    free_addrinfo_unless_cached(dns_cach=
e, &lsa->remote_list);
     lsa->current_remote =3D NULL;
 }
 
@@ -556,8 +5=
52,7 @@
                      */
                     if (c->c1=2Elink_sock=
et_addrs[0]=2Eremote_list)
                     {
-                        =
clear_remote_addrlist(&c->c1=2Elink_socket_addrs[0],
-                     =
                         !c->options=2Eresolve_in_advance);
+              =
          clear_remote_addrlist(&c->c1=2Elink_socket_addrs[0], c->c1=2Edns_=
cache);
                     }
 
                     /* close_instance sho=
uld have cleared the addrinfo objects */
@@ -4003,7 +3998,7 @@
            =
            && c->c1=2Elink_socket_addrs[0]=2Ecurrent_remote->ai_next)
    =
                   || c->options=2Eno_advance)))))
     {
-        clear_re=
mote_addrlist(&c->c1=2Elink_socket_addrs[0], !c->options=2Eresolve_in_advan=
ce);
+        clear_remote_addrlist(&c->c1=2Elink_socket_addrs[0], c->c1=2E=
dns_cache);
     }
 
     /* Clear the remote actual address when persist_r=
emote_ip is not in use */
@@ -4019,12 +4014,7 @@
     {
         for (int i=
 =3D 0; i < c->c1=2Elink_sockets_num; i++)
         {
-            if (c->c=
1=2Elink_socket_addrs[i]=2Ebind_local && !c->options=2Eresolve_in_advance)
=
-            {
-                freeaddrinfo(c->c1=2Elink_socket_addrs[i]=
=2Ebind_local);
-            }
-
-            c->c1=2Elink_socket_addrs[i]=
=2Ebind_local =3D NULL;
+            free_addrinfo_unless_cached(c->c1=2Edn=
s_cache, &c->c1=2Elink_socket_addrs[i]=2Ebind_local);
         }
     }
 }
=
diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index 6b93622=
=2E=2Ebd2d95e 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=
=2Ec
@@ -274,6 +274,28 @@
     return -1;
 }
 
+static bool
+dns_cache_owns=
(const struct cached_dns_entry *dns_cache, const struct addrinfo *ai)
+{
+ =
   for (const struct cached_dns_entry *ph =3D dns_cache; ph; ph =3D ph->nex=
t)
+    {
+        if (ph->ai =3D=3D ai)
+        {
+            return tru=
e;
+        }
+    }
+    return false;
+}
+
+void
+free_addrinfo_unless_ca=
ched(const struct cached_dns_entry *dns_cache, struct addrinfo **ai)
+{
+  =
  if (*ai && !dns_cache_owns(dns_cache, *ai))
+    {
+        freeaddrinfo(=
*ai);
+    }
+    *ai =3D NULL;
+}
 
 static int
 do_preresolve_host(struct=
 context *c, const char *hostname, const char *servname, const int af,
@@ -=
1607,12 +1629,8 @@
     sock->remote_port =3D sock->proxy_dest_port;
 
    =
 addr_zero_host(&sock->info=2Elsa->actual=2Edest);
-    if (sock->info=2Els=
a->remote_list)
-    {
-        freeaddrinfo(sock->info=2Elsa->remote_list)=
;
-        sock->info=2Elsa->current_remote =3D NULL;
-        sock->info=
=2Elsa->remote_list =3D NULL;
-    }
+    free_addrinfo_unless_cached(sock-=
>dns_cache, &sock->info=2Elsa->remote_list);
+    sock->info=2Elsa->current=
_remote =3D NULL;
 
     resolve_remote(sock, 1, sig_info);
 }
diff --git a=
/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh
index ea0e6e712=2E=2Ed07ab=
f4 100644
--- a/src/openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -363=
,6 +363,12 @@
 
 void do_preresolve(struct context *c);
 
+/**
+ * Free \c =
*ai unless it is a cached entry, and set it to NULL=2E Cached
+ * entries a=
re freed with the context gc, never with freeaddrinfo()=2E
+ */
+void free_=
addrinfo_unless_cached(const struct cached_dns_entry *dns_cache, struct add=
rinfo **ai);
+
 void link_socket_close(struct link_socket *sock);
 
 void s=
d_close(socket_descriptor_t *sd);

-- 
To view, visit https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2471?usp=3Demail
To unsubscribe, or for help writing =
mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ge=
rrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: release/=
2=2E7
Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
Gerrit-Ch=
ange-Number: 2471
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <ra=
zvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2E=
org>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Ger=
rit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--sQk6Q3t9uO0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2471?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">Free address lists by DNS cache ownership, not --preres=
olve<br><br>With --preresolve, remote_list and bind_local were never freed =
on the<br>assumption that they came from the DNS cache, which is freed with=
 the<br>context gc=2E Lookups that miss the cache leaked a getaddrinfo() li=
st on<br>every restart=2E Meanwhile phase2_socks_client() freed remote_list=
<br>unconditionally, a double free once the cache hits=2E<br><br>Free a lis=
t unless the cache owns it=2E<br><br>Backport: the helpers go to socket=2Ec=
, 2=2E7 has no resolve=2Ec=2E<br><br>Change-Id: I4b07dbc6ad1f29021e1be47665=
00f4d291bbadc6<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&=
gt;<br>(cherry picked from commit aabd19da9f98e24a8ca80d27f1b7ed2785a7d9b3)=
<br>---<br>M src/openvpn/init=2Ec<br>M src/openvpn/socket=2Ec<br>M src/open=
vpn/socket=2Eh<br>3 files changed, 35 insertions(+), 21 deletions(-)<br><br=
></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whi=
te-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn re=
fs/changes/71/2471/1</pre><pre style=3D"font-family: monospace,monospace; w=
hite-space: pre-wrap;"><span>diff --git a/src/openvpn/init=2Ec b/src/openvp=
n/init=2Ec</span><br><span>index e88327f=2E=2Ea0cb773 100644</span><br><spa=
n>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec</sp=
an><br><span>@@ -501,13 +501,9 @@</span><br><span>  * Clear the remote addr=
ess list</span><br><span>  */</span><br><span> static void</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-clear_remote_addrlist(struct link_sock=
et_addr *lsa, bool free)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+clear_remote_addrlist(struct link_socket_addr *lsa, const struct cache=
d_dns_entry *dns_cache)</span><br><span> {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    if (lsa-&gt;remote_list &amp;&amp; free)</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        freeaddrinfo(lsa-&gt;remote_list);</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    lsa-&gt;remote_list =3D NULL;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    free_addrinfo_unless_cac=
hed(dns_cache, &amp;lsa-&gt;remote_list);</span><br><span>     lsa-&gt;curr=
ent_remote =3D NULL;</span><br><span> }</span><br><span> </span><br><span>@=
@ -556,8 +552,7 @@</span><br><span>                      */</span><br><span=
>                     if (c-&gt;c1=2Elink_socket_addrs[0]=2Eremote_list)</s=
pan><br><span>                     {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-                        clear_remote_addrlist(&amp;c-&gt;c1=
=2Elink_socket_addrs[0],</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                                              !c-&gt;options=2Eresolve_i=
n_advance);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
                clear_remote_addrlist(&amp;c-&gt;c1=2Elink_socket_addrs[0],=
 c-&gt;c1=2Edns_cache);</span><br><span>                     }</span><br><s=
pan> </span><br><span>                     /* close_instance should have cl=
eared the addrinfo objects */</span><br><span>@@ -4003,7 +3998,7 @@</span><=
br><span>                        &amp;&amp; c-&gt;c1=2Elink_socket_addrs[0]=
=2Ecurrent_remote-&gt;ai_next)</span><br><span>                       || c-=
&gt;options=2Eno_advance)))))</span><br><span>     {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        clear_remote_addrlist(&amp;c-&gt;c1=
=2Elink_socket_addrs[0], !c-&gt;options=2Eresolve_in_advance);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        clear_remote_addrlist(&a=
mp;c-&gt;c1=2Elink_socket_addrs[0], c-&gt;c1=2Edns_cache);</span><br><span>=
     }</span><br><span> </span><br><span>     /* Clear the remote actual ad=
dress when persist_remote_ip is not in use */</span><br><span>@@ -4019,12 +=
4014,7 @@</span><br><span>     {</span><br><span>         for (int i =3D 0;=
 i &lt; c-&gt;c1=2Elink_sockets_num; i++)</span><br><span>         {</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-            if (c-&gt;c1=2El=
ink_socket_addrs[i]=2Ebind_local &amp;&amp; !c-&gt;options=2Eresolve_in_adv=
ance)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-                freeaddr=
info(c-&gt;c1=2Elink_socket_addrs[i]=2Ebind_local);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            }</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-            c-&gt;c1=2Elink_socket_addrs[i]=2Ebind_local =3D NULL;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            free_addrinfo=
_unless_cached(c-&gt;c1=2Edns_cache, &amp;c-&gt;c1=2Elink_socket_addrs[i]=
=2Ebind_local);</span><br><span>         }</span><br><span>     }</span><br=
><span> }</span><br><span>diff --git a/src/openvpn/socket=2Ec b/src/openvpn=
/socket=2Ec</span><br><span>index 6b93622=2E=2Ebd2d95e 100644</span><br><sp=
an>--- a/src/openvpn/socket=2Ec</span><br><span>+++ b/src/openvpn/socket=2E=
c</span><br><span>@@ -274,6 +274,28 @@</span><br><span>     return -1;</spa=
n><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+dns_cache_owns(const struct cached_dns_entry *dns_cache, const struct =
addrinfo *ai)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (const struct ca=
ched_dns_entry *ph =3D dns_cache; ph; ph =3D ph-&gt;next)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        if (ph-&gt;ai =3D=3D ai)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            return true;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    return false;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+free_addrinfo_unless_cached(const struct cac=
hed_dns_entry *dns_cache, struct addrinfo **ai)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    if (*ai &amp;&amp; !dns_cache_owns(dns_cache, *ai))</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        freeaddrinfo(*ai);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    *ai =3D NULL;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+}</span><br><span> </span><br><span> static int</s=
pan><br><span> do_preresolve_host(struct context *c, const char *hostname, =
const char *servname, const int af,</span><br><span>@@ -1607,12 +1629,8 @@<=
/span><br><span>     sock-&gt;remote_port =3D sock-&gt;proxy_dest_port;</sp=
an><br><span> </span><br><span>     addr_zero_host(&amp;sock-&gt;info=2Elsa=
-&gt;actual=2Edest);</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   if (sock-&gt;info=2Elsa-&gt;remote_list)</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        freeaddrinfo(sock-&gt;info=2Elsa-&gt;remote_list);</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        sock-&gt;info=2Elsa-&gt;=
current_remote =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        sock-&gt;info=2Elsa-&gt;remote_list =3D NULL;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    free_addrinfo_unless_cached(sock-&gt;dns_cache, &a=
mp;sock-&gt;info=2Elsa-&gt;remote_list);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    sock-&gt;info=2Elsa-&gt;current_remote =3D NULL;</=
span><br><span> </span><br><span>     resolve_remote(sock, 1, sig_info);</s=
pan><br><span> }</span><br><span>diff --git a/src/openvpn/socket=2Eh b/src/=
openvpn/socket=2Eh</span><br><span>index ea0e6e712=2E=2Ed07abf4 100644</spa=
n><br><span>--- a/src/openvpn/socket=2Eh</span><br><span>+++ b/src/openvpn/=
socket=2Eh</span><br><span>@@ -363,6 +363,12 @@</span><br><span> </span><br=
><span> void do_preresolve(struct context *c);</span><br><span> </span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * Free \c *ai unless it is a cached entry, an=
d set it to NULL=2E Cached</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * entries are freed with the context gc, never with freeaddrinfo()=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+void free_addrinfo_unless_cached=
(const struct cached_dns_entry *dns_cache, struct addrinfo **ai);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> void link_s=
ocket_close(struct link_socket *sock);</span><br><span> </span><br><span> v=
oid sd_close(socket_descriptor_t *sd);</span><br></pre><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2471?usp=3Demail">chang=
e 2471</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2471?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: release/2=2E7 </div>
<div style=3D"display:none"> Gerrit=
-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6 </div>
<div style=3D"=
display:none"> Gerrit-Change-Number: 2471 </div>
<div style=3D"display:none=
"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-d=
evel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</bod=
y></html>
--sQk6Q3t9uO0=--


--===============2234512552239263238==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2234512552239263238==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2234512552239263238==--

