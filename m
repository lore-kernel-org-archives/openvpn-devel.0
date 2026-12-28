Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EC7606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 09:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TgIHWuWO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XEPjmeG6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=h4THWlQ6;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XCXa3V+Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qvZzz3fj17Trp6UII6eChhSJkkwW2iITlMH0q0alass=; b=TgIHWuWOWi2igemI55XBQQlegc
	wlHNOhMla9OjW6rNDynuEJYstoV5oeINAZRTV0sFUpun/UbWM/S/caLoMt3IfBxUane7scFz7xtMa
	E6eQ/2UZBZIC+ueDah4w6iesl6nVSC7toK+T2jIMfQGk9v9j5k0uGqj+tpLOnDuIBoio=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xi6xt-000000003HY-439T;
	Mon, 28 Dec 2026 09:24:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xi6xs-000000003HJ-1FiL
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 09:24:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SHIgzSv0mY/oaiJfvh/6hGVql7mgCdRO49V/ES0poFg=; b=XEPjmeG65jqF4H4HBUJoHOdgpL
 FGkcxosE0aXRscMEayP6VAL8Oo2ZucApT85YgPE+s0EF1Xt/cHjSeZlJyTFzJNlTQuwMNDYSYgRYi
 mTsMtvnpCeUSaxxw4iWLhFgp4scBUTJ6ao1hyOygLaxPhbBENO+Q3u220ob7ozTThoHo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SHIgzSv0mY/oaiJfvh/6hGVql7mgCdRO49V/ES0poFg=; b=h4THWlQ65b0InRJS5RjY6ab720
 30TZaidEI/vqQzOohreK1ldX0MVgDBr/N7/QrrJyvWFmxGOVBoSQsTvyqI7n/2zhlqVgwgpgIFY4N
 S6TUuwFfho/AV6hj6AIWZmlL/ZW1mnMZuhwPVAOaSRIrqIoI1g/7iTD+plK+WwUfpJfw=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xi6xq-000000003g0-3im2 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 09:24:24 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca7c7so31130985e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 01:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798449856; x=1799054656; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SHIgzSv0mY/oaiJfvh/6hGVql7mgCdRO49V/ES0poFg=;
 b=XCXa3V+YvEhsvI/3v6v3WU+XhDB+irXWrzp8FXVIg18wK/+Wm8LDZc06V3GRag3/te
 wfOwKO/v5I6rBF4xmmkl0mzFtLZRYXbxYxbHoNE1n41LfjnqqiiV5hwN//zivvThEIMz
 cBiZhb7ud4y/Esu1ot3IuksAOScEwvxXEo56+BsX7qS6g2ccn2JpVOZmLD108xMnJ8XY
 sfa/on3PGjy6edJFt336KToGFGv062v7SwEzLscAIqOz47NhOF8hhBtdNVmWGzis9fkx
 12sqdKVmubR9+0MNu2uMNjnl9Udh1GvEFfrQGEzdCvOlNqy9wpMy6ewZNqICNeXzdsYA
 LyXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798449856; x=1799054656;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SHIgzSv0mY/oaiJfvh/6hGVql7mgCdRO49V/ES0poFg=;
 b=g9F1htOs95rILgfIuv1f8RtRSQATM1xW3RSLPbLybraEfmLDCgUZBeRu1QtffIl2P9
 OiM/H+Qo0qHvtS/AxMTprY2VA3HIfd4lKHhJQeN68ES1umOwiHfN6aTQ6wvjYW5PerVr
 7aljDb4mOZwO+BMyvgQrvfOzO6hddsejC1ZB/N4O5+SvETAN8T2XBeGAhmdASIa4vfA4
 fBLq4uMFfGaBfMSzXgogmy20QQSh/6QL7Gb/J1WCgMGcWl3IaO4jiPH7ArjXkluzcSxC
 /tI3PcnvcjxhxGbxC3y706sf+85KAzrihugec5/B/vKkd9pDj2UXZlNm1KG4R9YYRtzm
 0SFA==
X-Gm-Message-State: AB4q+uEUEqym0RKYIISWrZrX7lJOvc5MCyHDFWcCw6N/7hV3vx9NS3ON
 x7DXwPOjzkars8w6jATahd5zlC34wxkqudbvJsrkM0Oc96TtyxdGALHI163JgQUB+N2TN4Iq+an
 0ZnQHXgcd+f4b5pTCniFHtVy1d7cjOXVHgvwGODqlLnAhlVZCCWfYQl7ub6RuY79pe5GL
X-Gm-Gg: AZFdTZfUjsRttKRF8KbiRUspHPsyDiMWHkKRomLCk2WCxbyjr/5khQhJTiN4SyBSdQU
 SHVrijresqNwzfFwh8IDFTE89s2xrTeMktCqWcdM4e3icCPoRg0NzW4BzlJ+U+8vYd767vYs/5V
 0pPLCJClRc4vVn86xftFK4VaqW3Y5RpEV/6QQXuJKWHCBcxNBuaODl6g+ajTUkAOMK4zW7oSm08
 Jr2wQHEYCkGhxQLnXfZBxF6PZBgPqzvg1KAKl5QIupXFmSOf9sLatBamC/5g4Eh4EE1wfWSMg5l
 JXmLSiSPiqUJS7dRXlW0wq+H14BuOckBCvHdJ32G9C3qjevSZvvYLd56kHttagK9/e2Op7p0TEa
 TtsOEd8V1fdRsqzFLzeiFKRXHvtp0KgHxwTEZJT7orSP+WnPPMfmu4dM4qXb4U20QmWPwtb/duH
 azj/IsMuXfQ3YhKhGl2oB/hwnF2i5CHj6w8to4MMiMpTuvw6zH8PLlhsuyC1xcfjGZ6VaoEDu/e
 rAGDuLlnQe1M45QXhlEnMKnctNK6oDQTIhOAnDYxL2Pelbg2AGWGKNKLQiq8saLhp8d70141pX6
 a8SY+f1xsWPwJxhTY7WmjZK8SewduikmSYhLbP0PIBFTbyQ8vScJJt+NZbnVVHl8iqpDY7KHNO6
 qTTMJzRgejC3TeY4gUZbFR14uzdD6rB4viqDuXPD3X0QB5nTs2W4NSzYXGxzRuu0iNhvtCukFHU
 UbgCzTyHFwkGZJqCQ/Dg5G0d5eW31K65Uqyy1khA==
X-Received: by 2002:a05:600c:310e:b0:4bc:3ac7:ad24 with SMTP id
 5b1f17b1804b1-4bdcf8cc5f5mr328188325e9.19.1798449856089; 
 Mon, 28 Dec 2026 01:24:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101d0a1sm695614785e9.5.2026.12.28.01.24.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 01:24:15 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 09:24:14 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
X-Gerrit-Change-Number: 2471
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2471?usp=email>
X-Gerrit-Commit: 511e96d07d7a8386929c0077db8aa534bc14b334
In-Reply-To: <gerrit.1798032905000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
References: <gerrit.1798032905000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDMyOTA1MDAwLkk0YjA3ZGJjNmFkMWYyOTAyMWUxYmU0NzY2NTAwZjRkMjkxYmJhZGM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <618588d035993499bc9c5db0ff64e0ff4893e7da-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xi6xq-000000003g0-3im2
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5575718949574963871=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5575718949574963871==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="LqxHLKnYs/w="; charset=UTF-8

--LqxHLKnYs/w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2471?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Gert Doering


Change subject: Free address lists by DNS=
 cache ownership, not --preresolve
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

Free address lists by DNS cache ownership, not --pre=
resolve

With --preresolve, remote_list and bind_local were never freed on =
the
assumption that they came from the DNS cache, which is freed with the
c=
ontext gc=2E Lookups that miss the cache leaked a getaddrinfo() list on
eve=
ry restart=2E Meanwhile phase2_socks_client() freed remote_list
uncondition=
ally, a double free once the cache hits=2E

Free a list unless the cache ow=
ns it=2E

Backport: the helpers go to socket=2Ec, 2=2E7 has no resolve=2Ec=
=2E

Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
Signed-off-by: Ra=
zvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2471
(c=
herry picked from commit aabd19da9f98e24a8ca80d27f1b7ed2785a7d9b3)
Message-=
Id: <20261227202117=2E26339-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Em=
ail-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42992=2Ehtml
S=
igned-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/init=
=2Ec
M src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
3 files changed, 35 =
insertions(+), 21 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn refs/changes/71/2471/2

diff --git a/src/openvpn/init=2Ec b/src=
/openvpn/init=2Ec
index e88327f=2E=2Ea0cb773 100644
--- a/src/openvpn/init=
=2Ec
+++ b/src/openvpn/init=2Ec
@@ -501,13 +501,9 @@
  * Clear the remote a=
ddress list
  */
 static void
-clear_remote_addrlist(struct link_socket_add=
r *lsa, bool free)
+clear_remote_addrlist(struct link_socket_addr *lsa, con=
st struct cached_dns_entry *dns_cache)
 {
-    if (lsa->remote_list && free=
)
-    {
-        freeaddrinfo(lsa->remote_list);
-    }
-    lsa->remote_l=
ist =3D NULL;
+    free_addrinfo_unless_cached(dns_cache, &lsa->remote_list=
);
     lsa->current_remote =3D NULL;
 }
 
@@ -556,8 +552,7 @@
            =
          */
                     if (c->c1=2Elink_socket_addrs[0]=2Eremote=
_list)
                     {
-                        clear_remote_addrlis=
t(&c->c1=2Elink_socket_addrs[0],
-                                         =
     !c->options=2Eresolve_in_advance);
+                        clear_remo=
te_addrlist(&c->c1=2Elink_socket_addrs[0], c->c1=2Edns_cache);
            =
         }
 
                     /* close_instance should have cleared the=
 addrinfo objects */
@@ -4003,7 +3998,7 @@
                        && c->c1=
=2Elink_socket_addrs[0]=2Ecurrent_remote->ai_next)
                       |=
| c->options=2Eno_advance)))))
     {
-        clear_remote_addrlist(&c->c1=
=2Elink_socket_addrs[0], !c->options=2Eresolve_in_advance);
+        clear_=
remote_addrlist(&c->c1=2Elink_socket_addrs[0], c->c1=2Edns_cache);
     }
 =

     /* Clear the remote actual address when persist_remote_ip is not in u=
se */
@@ -4019,12 +4014,7 @@
     {
         for (int i =3D 0; i < c->c1=2E=
link_sockets_num; i++)
         {
-            if (c->c1=2Elink_socket_addr=
s[i]=2Ebind_local && !c->options=2Eresolve_in_advance)
-            {
-    =
            freeaddrinfo(c->c1=2Elink_socket_addrs[i]=2Ebind_local);
-     =
       }
-
-            c->c1=2Elink_socket_addrs[i]=2Ebind_local =3D NULL;=

+            free_addrinfo_unless_cached(c->c1=2Edns_cache, &c->c1=2Elink_=
socket_addrs[i]=2Ebind_local);
         }
     }
 }
diff --git a/src/openvp=
n/socket=2Ec b/src/openvpn/socket=2Ec
index 6b93622=2E=2Ebd2d95e 100644
---=
 a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -274,6 +274,28 @@=

     return -1;
 }
 
+static bool
+dns_cache_owns(const struct cached_dns_=
entry *dns_cache, const struct addrinfo *ai)
+{
+    for (const struct cach=
ed_dns_entry *ph =3D dns_cache; ph; ph =3D ph->next)
+    {
+        if (ph=
->ai =3D=3D ai)
+        {
+            return true;
+        }
+    }
+   =
 return false;
+}
+
+void
+free_addrinfo_unless_cached(const struct cached_=
dns_entry *dns_cache, struct addrinfo **ai)
+{
+    if (*ai && !dns_cache_o=
wns(dns_cache, *ai))
+    {
+        freeaddrinfo(*ai);
+    }
+    *ai =3D=
 NULL;
+}
 
 static int
 do_preresolve_host(struct context *c, const char *=
hostname, const char *servname, const int af,
@@ -1607,12 +1629,8 @@
     s=
ock->remote_port =3D sock->proxy_dest_port;
 
     addr_zero_host(&sock->in=
fo=2Elsa->actual=2Edest);
-    if (sock->info=2Elsa->remote_list)
-    {
- =
       freeaddrinfo(sock->info=2Elsa->remote_list);
-        sock->info=2El=
sa->current_remote =3D NULL;
-        sock->info=2Elsa->remote_list =3D NUL=
L;
-    }
+    free_addrinfo_unless_cached(sock->dns_cache, &sock->info=2El=
sa->remote_list);
+    sock->info=2Elsa->current_remote =3D NULL;
 
     re=
solve_remote(sock, 1, sig_info);
 }
diff --git a/src/openvpn/socket=2Eh b/s=
rc/openvpn/socket=2Eh
index ea0e6e712=2E=2Ed07abf4 100644
--- a/src/openvpn=
/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -363,6 +363,12 @@
 
 void do_pr=
eresolve(struct context *c);
 
+/**
+ * Free \c *ai unless it is a cached e=
ntry, and set it to NULL=2E Cached
+ * entries are freed with the context g=
c, never with freeaddrinfo()=2E
+ */
+void free_addrinfo_unless_cached(cons=
t struct cached_dns_entry *dns_cache, struct addrinfo **ai);
+
 void link_s=
ocket_close(struct link_socket *sock);
 
 void sd_close(socket_descriptor_t=
 *sd);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2471?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchs=
et
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E7
Gerrit-Change-Id: I=
4b07dbc6ad1f29021e1be4766500f4d291bbadc6
Gerrit-Change-Number: 2471
Gerrit-=
PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ger=
t Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel=
@lists=2Esourceforge=2Enet>

--LqxHLKnYs/w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2471?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Gert Doering</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">Fre=
e address lists by DNS cache ownership, not --preresolve<br><br>With --prer=
esolve, remote_list and bind_local were never freed on the<br>assumption th=
at they came from the DNS cache, which is freed with the<br>context gc=2E L=
ookups that miss the cache leaked a getaddrinfo() list on<br>every restart=
=2E Meanwhile phase2_socks_client() freed remote_list<br>unconditionally, a=
 double free once the cache hits=2E<br><br>Free a list unless the cache own=
s it=2E<br><br>Backport: the helpers go to socket=2Ec, 2=2E7 has no resolve=
=2Ec=2E<br><br>Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6<br>Sign=
ed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Gert =
Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2471<br>(cherry picked from commit aabd19da9f98e24a8=
ca80d27f1b7ed2785a7d9b3)<br>Message-Id: &lt;20261227202117=2E26339-1-gert@g=
reenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-deve=
l@lists=2Esourceforge=2Enet/msg42992=2Ehtml<br>Signed-off-by: Gert Doering =
&lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/init=2Ec<br>M src/o=
penvpn/socket=2Ec<br>M src/openvpn/socket=2Eh<br>3 files changed, 35 insert=
ions(+), 21 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-f=
amily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/71/2471/2</pre><pre style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/=
src/openvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><span>index e88327f=
=2E=2Ea0cb773 100644</span><br><span>--- a/src/openvpn/init=2Ec</span><br><=
span>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -501,13 +501,9 @@</span>=
<br><span>  * Clear the remote address list</span><br><span>  */</span><br>=
<span> static void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-cle=
ar_remote_addrlist(struct link_socket_addr *lsa, bool free)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+clear_remote_addrlist(struct link_s=
ocket_addr *lsa, const struct cached_dns_entry *dns_cache)</span><br><span>=
 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (lsa-&gt;rem=
ote_list &amp;&amp; free)</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        free=
addrinfo(lsa-&gt;remote_list);</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    lsa=
-&gt;remote_list =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    free_addrinfo_unless_cached(dns_cache, &amp;lsa-&gt;remote_list)=
;</span><br><span>     lsa-&gt;current_remote =3D NULL;</span><br><span> }<=
/span><br><span> </span><br><span>@@ -556,8 +552,7 @@</span><br><span>     =
                 */</span><br><span>                     if (c-&gt;c1=2Elin=
k_socket_addrs[0]=2Eremote_list)</span><br><span>                     {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-                        c=
lear_remote_addrlist(&amp;c-&gt;c1=2Elink_socket_addrs[0],</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-                                      =
        !c-&gt;options=2Eresolve_in_advance);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                        clear_remote_addrlist(&am=
p;c-&gt;c1=2Elink_socket_addrs[0], c-&gt;c1=2Edns_cache);</span><br><span> =
                    }</span><br><span> </span><br><span>                   =
  /* close_instance should have cleared the addrinfo objects */</span><br><=
span>@@ -4003,7 +3998,7 @@</span><br><span>                        &amp;&am=
p; c-&gt;c1=2Elink_socket_addrs[0]=2Ecurrent_remote-&gt;ai_next)</span><br>=
<span>                       || c-&gt;options=2Eno_advance)))))</span><br><=
span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        cl=
ear_remote_addrlist(&amp;c-&gt;c1=2Elink_socket_addrs[0], !c-&gt;options=2E=
resolve_in_advance);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        clear_remote_addrlist(&amp;c-&gt;c1=2Elink_socket_addrs[0], c-&gt;=
c1=2Edns_cache);</span><br><span>     }</span><br><span> </span><br><span> =
    /* Clear the remote actual address when persist_remote_ip is not in use=
 */</span><br><span>@@ -4019,12 +4014,7 @@</span><br><span>     {</span><br=
><span>         for (int i =3D 0; i &lt; c-&gt;c1=2Elink_sockets_num; i++)<=
/span><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-            if (c-&gt;c1=2Elink_socket_addrs[i]=2Ebind_local &amp;&amp=
; !c-&gt;options=2Eresolve_in_advance)</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-            {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-                freeaddrinfo(c-&gt;c1=2Elink_socket_addrs[i]=2Ebin=
d_local);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            c-&gt;c1=2Elink_socket_addrs[=
i]=2Ebind_local =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            free_addrinfo_unless_cached(c-&gt;c1=2Edns_cache, &amp;c-=
&gt;c1=2Elink_socket_addrs[i]=2Ebind_local);</span><br><span>         }</sp=
an><br><span>     }</span><br><span> }</span><br><span>diff --git a/src/ope=
nvpn/socket=2Ec b/src/openvpn/socket=2Ec</span><br><span>index 6b93622=2E=
=2Ebd2d95e 100644</span><br><span>--- a/src/openvpn/socket=2Ec</span><br><s=
pan>+++ b/src/openvpn/socket=2Ec</span><br><span>@@ -274,6 +274,28 @@</span=
><br><span>     return -1;</span><br><span> }</span><br><span> </span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+dns_cache_owns(const struct cached_dns_=
entry *dns_cache, const struct addrinfo *ai)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    for (const struct cached_dns_entry *ph =3D dns_cache; ph; ph =3D=
 ph-&gt;next)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ph-&gt;a=
i =3D=3D ai)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            retur=
n true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    return false;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+free_addrinfo_u=
nless_cached(const struct cached_dns_entry *dns_cache, struct addrinfo **ai=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (*ai &amp;&amp; !dns_cache_ow=
ns(dns_cache, *ai))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        freead=
drinfo(*ai);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    *ai =3D NULL;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span> </sp=
an><br><span> static int</span><br><span> do_preresolve_host(struct context=
 *c, const char *hostname, const char *servname, const int af,</span><br><s=
pan>@@ -1607,12 +1629,8 @@</span><br><span>     sock-&gt;remote_port =3D so=
ck-&gt;proxy_dest_port;</span><br><span> </span><br><span>     addr_zero_ho=
st(&amp;sock-&gt;info=2Elsa-&gt;actual=2Edest);</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    if (sock-&gt;info=2Elsa-&gt;remote_list)</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        freeaddrinfo(sock-&gt;info=2Elsa-&=
gt;remote_list);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   sock-&gt;info=2Elsa-&gt;current_remote =3D NULL;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        sock-&gt;info=2Elsa-&gt;remote_list=
 =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_addrinfo_unless_=
cached(sock-&gt;dns_cache, &amp;sock-&gt;info=2Elsa-&gt;remote_list);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    sock-&gt;info=2Elsa-&=
gt;current_remote =3D NULL;</span><br><span> </span><br><span>     resolve_=
remote(sock, 1, sig_info);</span><br><span> }</span><br><span>diff --git a/=
src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh</span><br><span>index ea0e6=
e712=2E=2Ed07abf4 100644</span><br><span>--- a/src/openvpn/socket=2Eh</span=
><br><span>+++ b/src/openvpn/socket=2Eh</span><br><span>@@ -363,6 +363,12 @=
@</span><br><span> </span><br><span> void do_preresolve(struct context *c);=
</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/=
**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Free \c *ai un=
less it is a cached entry, and set it to NULL=2E Cached</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * entries are freed with the context g=
c, never with freeaddrinfo()=2E</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void=
 free_addrinfo_unless_cached(const struct cached_dns_entry *dns_cache, stru=
ct addrinfo **ai);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span> void link_socket_close(struct link_socket *sock);</span><b=
r><span> </span><br><span> void sd_close(socket_descriptor_t *sd);</span><b=
r></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2471?usp=3Demail">change 2471</a>=2E To unsubscribe, or for help writi=
ng mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eo=
rg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sche=
ma=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2471?usp=3Demail"/><meta itemprop=3D"name" content=3D"V=
iew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType:=
 newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </=
div>
<div style=3D"display:none"> Gerrit-Branch: release/2=2E7 </div>
<div =
style=3D"display:none"> Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d2=
91bbadc6 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2471 </d=
iv>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"di=
splay:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;ar=
ne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Rev=
iewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--LqxHLKnYs/w=--


--===============5575718949574963871==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5575718949574963871==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5575718949574963871==--

