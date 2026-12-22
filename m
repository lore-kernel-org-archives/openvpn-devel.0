Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1C5606A336
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cn1c3rYF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CIsxtloW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=USI/Tl2y;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OjM8Y3Lc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V+0GwcyUXtsLlWFC+Q0tQrC8zLsMIy2rwAfsCMbEX3s=; b=cn1c3rYFWNX3B2WmsBtBgfUIy6
	J6mU8Ox/PpqIbtcGgNMopomRQW633c6z4Kr7RVZjtsLJbbxAbWNTAU4626F4mfp4Wo0pungup5KA4
	3WUBgRWUE0/b6nxye4c6C8LOks/Pf+8y02BjZy+EwGdF4x7gpExZFKVakZuqhg5Fecgs=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg2ni-000000000Xc-3pBH;
	Tue, 22 Dec 2026 16:33:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg2ng-000000000XU-3d9T
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:33:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3lmBGDJWfKoFMamVWei7cpJ4mof1HtLd/3/qo26eqI0=; b=CIsxtloWjVZ26UHm4CbC1aJOhd
 Kl0B+hYcgKVyxXqUGkdoNeZGjK6kFZ6WAmr3DJIjo0dMrFR4aHq9ppwT85eB6Ga6ZbpY0UGp3shlS
 6dFi7tHjVDQWtsP1fRiAXrd0oTdDCtjnJm79vATS7oYzRw2HVCuiK8LToNgZYlq/hPUI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3lmBGDJWfKoFMamVWei7cpJ4mof1HtLd/3/qo26eqI0=; b=USI/Tl2ylFBmWcj+4NWrt65MJs
 LEC4F4ocAmpME5Nhyvrc3LElOtGrnRYDPtXEr3ofyK0RIKSyJ9wLK44YbzMOWKuPrxjkGzC3ymmGL
 WMTQUeBtEJc44y+FByGX1oOnWkqWYNL/cXG7uUXf/31g769l4LvMIZMikbGosz4yCUMM=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg2nf-000000006LD-1BCl for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:33:20 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso638686f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 08:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797957192; x=1798561992; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=3lmBGDJWfKoFMamVWei7cpJ4mof1HtLd/3/qo26eqI0=;
 b=OjM8Y3LcT11XksiMLo2B8bDUlxU5cL0FrAthnBroHuVNEwTFS/JeP5flP/iv4IPVzn
 MbjOTztBXsUN40y/5jhdM9ibzKNkiET92oEAXql5KpgPXeVAtbWZEcNGsjnsYE78PZaI
 dSwqzSNGKEBnd9RlUDSrs5ViAs53hxBV9Dcp54RsVqQaWuQrxy4eAmONkqWmTDDvHMhd
 qCweKgkWQgIdsrkJW7EwpDXtlj7on0wJq17aczb7Yrxkg79nMibin/CGeykLnFyR0A6K
 ZL9y6CPA0OaPwGmYUpXY7iJdssYHf+/TvuT9OCdhHF2tAvuQd0PGp4QZcbOSq/VWU+eX
 u7oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797957193; x=1798561993;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=3lmBGDJWfKoFMamVWei7cpJ4mof1HtLd/3/qo26eqI0=;
 b=jtOAEXm1YPG29vRLAYt8QTkmEls5dylhPheF1Kw+7BzHjDJCB/jIGItL+jkOcye4Kh
 al3UrSy6jrn+MJJl2+9K8VUAh2yjHwAAvVID57Hj4fkbW4hMYdcrOYGWc3FytEhAQf6Y
 QkqTfwpWwRrgHnBgtu4sSnOi7YKsT6LFuHXeBdC49Z0cbMMQdIRtwKaC9lw5c09lOSpa
 gQR7rd+cXjdxu4W+tYsTBUsgHJ7YscRjurF9lxn0AvzXQp2ycgGtS3tpw5yw0SeeCCdK
 0RUO1xKsvfRgbxRyXbaF3w3BLXaIXCooSlquMH0axytVvBz5lchPir0Z0wy6t7evUDIC
 3G/A==
X-Gm-Message-State: AB4q+uFccx6POanfQWUUTIWimnkdaDY7WaEJOxOMa46gE3NHVkgVtxhU
 17rRhdgfeULK3noL3xuWwuAGUfEOav3bEf2GaSvJNPA08IM71aAKkBXSUhgBQPRcWa+nY2sUQA9
 prEEsCfJf3JSF78+/Fou8lBgSfYjQKaqSaOTdh3EEBMzAEdxuANnF01y/yvDaQQqUEm35FajT+r
 /vnpK9iA==
X-Gm-Gg: AZFdTZdeXGzpAEMEQ2w7SPmps5TA7aTxgQYW+v0bhkk0rnJreFQzYqz5GNqd0dMBq+3
 j4y+zRkKxuDJgq8SAOy5q7XmFYyRmAhdORpLeD23HmWdqTGhvLlHjAwAva8FrdYlgarUvAmIcwn
 x/Myi/mVyIXefzeI6RiQ4xQ28HgSwT/HHNaLSBtAj5oyGxB7A/+gl2cMNYWmVqR5DC+GJfW61kY
 5j/IfH1uY7pBmDG39SFjUVWxwaTSx2pBXVz/bIQZVS+xKyrXpT5q0uSwf+06l1qREfwaafyxt/f
 zsGjVYiQ2+wiRnM6x7CzkWGrBbpjQ4HZCro+RCIw+toPrD7dCzODB0i+SvXDA/jUNl2ApI9s/PA
 zgo45YWV3Wy2IMiLJhdJtzYkVTg9lT2Xn4G4i52RhIxArQe4u/CfEHyBBKfxgTLCfXsa+AY/m6r
 B5E86yod4fCh0/EeWqB/xhq7AXi6YpoaG+8fTbLTmBYsBD5BS7cnXxv8Kj1mSKg96HNuo7zPzrR
 hAAMsZU4utuXGAOGpKs4qH019sFO4bfhCBfdn4AMMFFLdrhQaHdAZnRZICDAbnmNmQRywPWX0IP
 BRQdRgoZelgNREoehcL7rEX7gts6m4rNdTBVfeebHLzAHP+HSoNzazy4luaEMPzhJz6UDI8M0Am
 J5wibYbDDVIVAeccymxxLfKpKHpDfDta+dGtmDcyK2VRxeyaURDhGGMOLkIf9KHxDG94/fhrip4
 nfcfKhGGV7KH5++e4U/TYfxda4WuuowPutqYA3ww==
X-Received: by 2002:a05:6000:1a8c:b0:4eb:d1b:e51e with SMTP id
 ffacd0b85a97d-4f00dc0264fmr4875163f8f.34.1797957192097; 
 Tue, 22 Dec 2026 08:33:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efbba2373fsm17780646f8f.27.2026.12.22.08.33.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:33:11 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 16:33:10 +0000
To: Steffan Karger <steffan@karger.me>, Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
X-Gerrit-Change-Number: 2180
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2180?usp=email>
X-Gerrit-Commit: b8eb78fe4da0b2f8d40dcf38e8375f95161a5d04
In-Reply-To: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
References: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0NDg5MjE5MDAwLkk0YjA3ZGJjNmFkMWYyOTAyMWUxYmU0NzY2NTAwZjRkMjkxYmJhZGM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <43751f854742123324251bd5f1f0bea7b87320f2-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg2nf-000000006LD-1BCl
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Free address lists
 by DNS cache ownership, not --preresolve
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
 openvpn-devel@lists.sourceforge.net, steffan@karger.me
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8752246656105745086=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8752246656105745086==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="c/E+1QyKKEc="; charset=UTF-8

--c/E+1QyKKEc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru, S=
teffan Karger=2E

Hello Arne Schwabe, Steffan Karger, 

I'd like you to ree=
xamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2180?usp=3Demail

to look at the new patch set (#3)=2E

The following =
approvals got outdated and were removed:
Code-Review+1 by Steffan Karger


=
Change subject: Free address lists by DNS cache ownership, not --preresolve=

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

Change-Id: I4b07dbc6ad1=
f29021e1be4766500f4d291bbadc6
Signed-off-by: Razvan Cojocaru <razvanc@mailb=
ox=2Eorg>
---
M src/openvpn/init=2Ec
M src/openvpn/resolve=2Ec
M src/openvp=
n/resolve=2Eh
M src/openvpn/socket=2Ec
4 files changed, 35 insertions(+), 2=
1 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs=
/changes/80/2180/3

diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2E=
c
index e1052c5=2E=2E4ee8936 100644
--- a/src/openvpn/init=2Ec
+++ b/src/op=
envpn/init=2Ec
@@ -499,13 +499,9 @@
  * Clear the remote address list
  */
=
 static void
-clear_remote_addrlist(struct link_socket_addr *lsa, bool free=
)
+clear_remote_addrlist(struct link_socket_addr *lsa, const struct cached_=
dns_entry *dns_cache)
 {
-    if (lsa->remote_list && free)
-    {
-       =
 freeaddrinfo(lsa->remote_list);
-    }
-    lsa->remote_list =3D NULL;
+  =
  free_addrinfo_unless_cached(dns_cache, &lsa->remote_list);
     lsa->curr=
ent_remote =3D NULL;
 }
 
@@ -554,8 +550,7 @@
                      */
    =
                 if (c->c1=2Elink_socket_addrs[0]=2Eremote_list)
          =
           {
-                        clear_remote_addrlist(&c->c1=2Elink_s=
ocket_addrs[0],
-                                              !c->options=
=2Eresolve_in_advance);
+                        clear_remote_addrlist(&c->=
c1=2Elink_socket_addrs[0], c->c1=2Edns_cache);
                     }
 
   =
                  /* close_instance should have cleared the addrinfo object=
s */
@@ -3893,7 +3888,7 @@
                        && c->c1=2Elink_socket_a=
ddrs[0]=2Ecurrent_remote->ai_next)
                       || c->options=2En=
o_advance)))))
     {
-        clear_remote_addrlist(&c->c1=2Elink_socket_a=
ddrs[0], !c->options=2Eresolve_in_advance);
+        clear_remote_addrlist(=
&c->c1=2Elink_socket_addrs[0], c->c1=2Edns_cache);
     }
 
     /* Clear t=
he remote actual address when persist_remote_ip is not in use */
@@ -3909,1=
2 +3904,7 @@
     {
         for (int i =3D 0; i < c->c1=2Elink_sockets_num=
; i++)
         {
-            if (c->c1=2Elink_socket_addrs[i]=2Ebind_loca=
l && !c->options=2Eresolve_in_advance)
-            {
-                free=
addrinfo(c->c1=2Elink_socket_addrs[i]=2Ebind_local);
-            }
-
-    =
        c->c1=2Elink_socket_addrs[i]=2Ebind_local =3D NULL;
+            fr=
ee_addrinfo_unless_cached(c->c1=2Edns_cache, &c->c1=2Elink_socket_addrs[i]=
=2Ebind_local);
         }
     }
 }
diff --git a/src/openvpn/resolve=2Ec b=
/src/openvpn/resolve=2Ec
index b8d9899=2E=2E08babf8 100644
--- a/src/openvp=
n/resolve=2Ec
+++ b/src/openvpn/resolve=2Ec
@@ -524,6 +524,28 @@
     retur=
n -1;
 }
 
+static bool
+dns_cache_owns(const struct cached_dns_entry *dns_=
cache, const struct addrinfo *ai)
+{
+    for (const struct cached_dns_entr=
y *ph =3D dns_cache; ph; ph =3D ph->next)
+    {
+        if (ph->ai =3D=3D=
 ai)
+        {
+            return true;
+        }
+    }
+    return fal=
se;
+}
+
+void
+free_addrinfo_unless_cached(const struct cached_dns_entry *=
dns_cache, struct addrinfo **ai)
+{
+    if (*ai && !dns_cache_owns(dns_cac=
he, *ai))
+    {
+        freeaddrinfo(*ai);
+    }
+    *ai =3D NULL;
+}
 =

 static int
 do_preresolve_host(struct context *c, const char *hostname, c=
onst char *servname, const int af,
diff --git a/src/openvpn/resolve=2Eh b/s=
rc/openvpn/resolve=2Eh
index 9069af7=2E=2Ebb308ff 100644
--- a/src/openvpn/=
resolve=2Eh
+++ b/src/openvpn/resolve=2Eh
@@ -103,4 +103,10 @@
            =
              const char *servname, int ai_family,
                        =
  unsigned int resolve_flags, struct addrinfo **ai);
 
+/**
+ * Free \c *ai=
 unless it is a cached entry, and set it to NULL=2E Cached
+ * entries are =
freed with the context gc, never with freeaddrinfo()=2E
+ */
+void free_add=
rinfo_unless_cached(const struct cached_dns_entry *dns_cache, struct addrin=
fo **ai);
+
 #endif /* RESOLVE_H */
diff --git a/src/openvpn/socket=2Ec b/s=
rc/openvpn/socket=2Ec
index c07ef60=2E=2E2868217 100644
--- a/src/openvpn/s=
ocket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -1269,12 +1269,8 @@
     sock->re=
mote_port =3D sock->proxy_dest_port;
 
     addr_zero_host(&sock->info=2Els=
a->actual=2Edest);
-    if (sock->info=2Elsa->remote_list)
-    {
-        =
freeaddrinfo(sock->info=2Elsa->remote_list);
-        sock->info=2Elsa->cur=
rent_remote =3D NULL;
-        sock->info=2Elsa->remote_list =3D NULL;
-   =
 }
+    free_addrinfo_unless_cached(sock->dns_cache, &sock->info=2Elsa->rem=
ote_list);
+    sock->info=2Elsa->current_remote =3D NULL;
 
     resolve_r=
emote(sock, 1, sig_info);
 }

-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2180?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Ge=
rrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
Gerrit-Change-Num=
ber: 2180
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ger=
rit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel=
 <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Co=
jocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Steffan Karger <steffan@ka=
rger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--c/E+1QyKKEc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru, Steffan Karger=2E=
 </p>
<p>R=C4=83zvan Cojocaru <strong>uploaded patch set #3</strong> to thi=
s change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/218=
0?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review+1 by Steffan Karger</p><pre class=3D"blocks" s=
tyle=3D"font-family: monospace,monospace; white-space: pre-wrap;">Free addr=
ess lists by DNS cache ownership, not --preresolve<br><br>With --preresolve=
, remote_list and bind_local were never freed on the<br>assumption that the=
y came from the DNS cache, which is freed with the<br>context gc=2E Lookups=
 that miss the cache leaked a getaddrinfo() list on<br>every restart=2E Mea=
nwhile phase2_socks_client() freed remote_list<br>unconditionally, a double=
 free once the cache hits=2E<br><br>Free a list unless the cache owns it=2E=
<br><br>Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6<br>Signed-off-=
by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/i=
nit=2Ec<br>M src/openvpn/resolve=2Ec<br>M src/openvpn/resolve=2Eh<br>M src/=
openvpn/socket=2Ec<br>4 files changed, 35 insertions(+), 21 deletions(-)<br=
><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/80/2180/3</pre><pre style=3D"font-family: monospace,monospac=
e; white-space: pre-wrap;"><span>diff --git a/src/openvpn/init=2Ec b/src/op=
envpn/init=2Ec</span><br><span>index e1052c5=2E=2E4ee8936 100644</span><br>=
<span>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec=
</span><br><span>@@ -499,13 +499,9 @@</span><br><span>  * Clear the remote =
address list</span><br><span>  */</span><br><span> static void</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-clear_remote_addrlist(struct link_=
socket_addr *lsa, bool free)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+clear_remote_addrlist(struct link_socket_addr *lsa, const struct c=
ached_dns_entry *dns_cache)</span><br><span> {</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    if (lsa-&gt;remote_list &amp;&amp; free)</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        freeaddrinfo(lsa-&gt;remote_list);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    lsa-&gt;remote_list =3D NULL;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_addrinfo_unless=
_cached(dns_cache, &amp;lsa-&gt;remote_list);</span><br><span>     lsa-&gt;=
current_remote =3D NULL;</span><br><span> }</span><br><span> </span><br><sp=
an>@@ -554,8 +550,7 @@</span><br><span>                      */</span><br><=
span>                     if (c-&gt;c1=2Elink_socket_addrs[0]=2Eremote_list=
)</span><br><span>                     {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                        clear_remote_addrlist(&amp;c-&gt=
;c1=2Elink_socket_addrs[0],</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                                              !c-&gt;options=2Eresolv=
e_in_advance);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
                   clear_remote_addrlist(&amp;c-&gt;c1=2Elink_socket_addrs[=
0], c-&gt;c1=2Edns_cache);</span><br><span>                     }</span><br=
><span> </span><br><span>                     /* close_instance should have=
 cleared the addrinfo objects */</span><br><span>@@ -3893,7 +3888,7 @@</spa=
n><br><span>                        &amp;&amp; c-&gt;c1=2Elink_socket_addrs=
[0]=2Ecurrent_remote-&gt;ai_next)</span><br><span>                       ||=
 c-&gt;options=2Eno_advance)))))</span><br><span>     {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        clear_remote_addrlist(&amp;c-&gt;=
c1=2Elink_socket_addrs[0], !c-&gt;options=2Eresolve_in_advance);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        clear_remote_addrlist(=
&amp;c-&gt;c1=2Elink_socket_addrs[0], c-&gt;c1=2Edns_cache);</span><br><spa=
n>     }</span><br><span> </span><br><span>     /* Clear the remote actual =
address when persist_remote_ip is not in use */</span><br><span>@@ -3909,12=
 +3904,7 @@</span><br><span>     {</span><br><span>         for (int i =3D =
0; i &lt; c-&gt;c1=2Elink_sockets_num; i++)</span><br><span>         {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (c-&gt;c1=
=2Elink_socket_addrs[i]=2Ebind_local &amp;&amp; !c-&gt;options=2Eresolve_in=
_advance)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                free=
addrinfo(c-&gt;c1=2Elink_socket_addrs[i]=2Ebind_local);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            }</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-            c-&gt;c1=2Elink_socket_addrs[i]=2Ebind_local =3D NULL;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            free_addrin=
fo_unless_cached(c-&gt;c1=2Edns_cache, &amp;c-&gt;c1=2Elink_socket_addrs[i]=
=2Ebind_local);</span><br><span>         }</span><br><span>     }</span><br=
><span> }</span><br><span>diff --git a/src/openvpn/resolve=2Ec b/src/openvp=
n/resolve=2Ec</span><br><span>index b8d9899=2E=2E08babf8 100644</span><br><=
span>--- a/src/openvpn/resolve=2Ec</span><br><span>+++ b/src/openvpn/resolv=
e=2Ec</span><br><span>@@ -524,6 +524,28 @@</span><br><span>     return -1;<=
/span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+dns_cache_owns(const struct cached_dns_entry *dns_cache, const str=
uct addrinfo *ai)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (const struc=
t cached_dns_entry *ph =3D dns_cache; ph; ph =3D ph-&gt;next)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        if (ph-&gt;ai =3D=3D ai)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            return true;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    return false;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+free_addrinfo_unless_cached(const struct =
cached_dns_entry *dns_cache, struct addrinfo **ai)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (*ai &amp;&amp; !dns_cache_owns(dns_cache, *ai))</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        freeaddrinfo(*ai);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    *ai =3D NULL;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+}</span><br><span> </span><br><span> static int</=
span><br><span> do_preresolve_host(struct context *c, const char *hostname,=
 const char *servname, const int af,</span><br><span>diff --git a/src/openv=
pn/resolve=2Eh b/src/openvpn/resolve=2Eh</span><br><span>index 9069af7=2E=
=2Ebb308ff 100644</span><br><span>--- a/src/openvpn/resolve=2Eh</span><br><=
span>+++ b/src/openvpn/resolve=2Eh</span><br><span>@@ -103,4 +103,10 @@</sp=
an><br><span>                          const char *servname, int ai_family,=
</span><br><span>                          unsigned int resolve_flags, stru=
ct addrinfo **ai);</span><br><span> </span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * Free \c *ai unless it is a cached entry, and set it to NULL=2E Cached</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * entries are freed =
with the context gc, never with freeaddrinfo()=2E</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+void free_addrinfo_unless_cached(const struct cached_dns_entr=
y *dns_cache, struct addrinfo **ai);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span> #endif /* RESOLVE_H */</span><br><span>d=
iff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</span><br><span=
>index c07ef60=2E=2E2868217 100644</span><br><span>--- a/src/openvpn/socket=
=2Ec</span><br><span>+++ b/src/openvpn/socket=2Ec</span><br><span>@@ -1269,=
12 +1269,8 @@</span><br><span>     sock-&gt;remote_port =3D sock-&gt;proxy_=
dest_port;</span><br><span> </span><br><span>     addr_zero_host(&amp;sock-=
&gt;info=2Elsa-&gt;actual=2Edest);</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    if (sock-&gt;info=2Elsa-&gt;remote_list)</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        freeaddrinfo(sock-&gt;info=2Elsa-&gt;remote_lis=
t);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        sock-&gt;i=
nfo=2Elsa-&gt;current_remote =3D NULL;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        sock-&gt;info=2Elsa-&gt;remote_list =3D NULL;</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    free_addrinfo_unless_cached(sock-&gt=
;dns_cache, &amp;sock-&gt;info=2Elsa-&gt;remote_list);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    sock-&gt;info=2Elsa-&gt;current_remo=
te =3D NULL;</span><br><span> </span><br><span>     resolve_remote(sock, 1,=
 sig_info);</span><br><span> }</span><br></pre><p>To view, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail">change 2180</=
a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div =
itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope item=
prop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=
=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demai=
l"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div sty=
le=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"d=
isplay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> G=
errit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: =
I4b07dbc6ad1f29021e1be4766500f4d291bbadc6 </div>
<div style=3D"display:none=
"> Gerrit-Change-Number: 2180 </div>
<div style=3D"display:none"> Gerrit-Pa=
tchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Coj=
ocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=
=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;=
openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;ste=
ffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--c/E+1QyKKEc=--


--===============8752246656105745086==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8752246656105745086==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8752246656105745086==--

