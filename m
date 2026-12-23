Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9933D606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 13:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lGiIQiRr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jMzQmU7r;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Q6xSqLwI;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KAIdO9G0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Kt4n3FDgakNDX+cptfYd2tZEajlgr3cDJVNJjfrH1js=; b=lGiIQiRrC0HNe7ccM2KiEJje86
	oNaPfETz2kKhgi5+8xgnYDwIgjkhjWC6XMNzyPEI5596Tn2Jv91D3PfEZkIWy2RglWr/qMXMfxKIB
	4nutGlXflNG2K4R4sgURCg+Ky1XTKonU2lHfT130liGxUTuHLWHorArFamvPEvnkI22U=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgMCN-000000001RJ-1VkB;
	Wed, 23 Dec 2026 13:16:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgMCK-000000001R1-27IJ
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 13:16:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5FXGKMI4Le/1DQ8YsRJiVajaQaxWF4caBR1ebR+V4Bs=; b=jMzQmU7rR5O+AKoDoPMA/VdTEx
 L2lv96kUt7wdRriBMbQMbbvTZAtn8kc57QorVoOgma41i8RsmSmI9oRLr5nnuMBWz/kEtm+dXsguP
 jqAL+bKXLfxih76zkYpxSqRkSfLS9XNq8s7HR79bAd9ucqXAkJ/LNQ5qL6EiHraBOM6w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5FXGKMI4Le/1DQ8YsRJiVajaQaxWF4caBR1ebR+V4Bs=; b=Q6xSqLwIvhFpfV/+xogAPfzt5P
 jt9JLi6l+HT6kaUdeiXZvjCOCMVJKHPuTDDJotQeZyhTW6/MYiZJcqrM+AYhgOpdzDOh3tIyvCQuA
 s5jOxEy/U6+IgwDfuaNJCM8D/9QQNP7NTmCg4s49102DgT80ue/r00zMDBR+G6ZRIy5Q=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgMCI-000000004eO-2BZu for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 13:16:04 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4eff3b8cf92so1052484f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 05:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798031756; x=1798636556; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5FXGKMI4Le/1DQ8YsRJiVajaQaxWF4caBR1ebR+V4Bs=;
 b=KAIdO9G0RFbMDJQbnf1cwPthwbLLe8CRXFLVXCld2BO3dIaIcKKiwdom6pdQgBsQrT
 i1+XqkcUvcuCL1CcMrt8UGRw7kQVkrBHsc6MXRG64M6Pg5f/J6ytYB7G6rb2JOLHqXBA
 jKpxFQ6qSd/qNEVVwAfwGLZt2GIZUm+DTikocoqC2aMMzEx3wClQSSR2DGpbok28Ta6Q
 QWpoZ+c8VWJZqcif/geUOVDkU2oLc6fjR7W/55iI3wZfSJ4p9AMhGxE8uSW5sEL4E7ag
 gaEijrVn+HiaHJsv5DmaPftgkR+KZyFcgyS4U4kKn1+a3CaYJuyH0VclPu/hLRfbmpoE
 IOlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798031756; x=1798636556;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5FXGKMI4Le/1DQ8YsRJiVajaQaxWF4caBR1ebR+V4Bs=;
 b=Du1XPJkk9SCsxusFheNOhiY+/4bAJVZBh1YnXX9dRGMYsSvhdxnv9vCx/JCVviZms9
 Je0odzSU91iD/rnygYqQSLhkdM5dSa+WYOJ+hbTRumq6zARJwVI5jghsAIgb/wvxullj
 sHQIhe3Id9vdp8ndWuCq9PrDKY/sWBteMDoNMdj9bqg1S/i4yUmhw0mCqpRHofcmsym6
 cH0X4EOCaExA9+wlnvfz8U0YZELuBBcfVgrBmc3RC97CGkBAmg/uBTonngh9DOX3MTBj
 BbXLxx0PxER7ZRbuB2AhGTLts8B8e9C193PqCgInE/5hfOXbM/HXsbT8omC1hW0gRPse
 UHmg==
X-Gm-Message-State: AB4q+uFRk8AodPRuhVKk/LTk++ix8ofxpppArqcqHWln1J+nNaCb1vQh
 Afw3IoHjakE0KygLiWOntVC8EDZwT+2PCIl4fTLgQ1CdvsQpnfzmO3+o98vdLLuwVxBOBUM6j12
 sZ10FYN1j1IMSGoaL6iSsBFgjIgboAGSrhT8P7nf6TitoX7U5y97kvTrnM8K9Zt/597U1
X-Gm-Gg: AZFdTZdyiysufesa1e6JacjALx+eC1ZgzbfmQOvf6tmDLU76iE5ydEj9FAu39NjAINO
 j5TkY9j1tvFxMLsNZ3RBKuOU4PU3Xna27Uv17erpGxkswrYYryeIzwfi9nt87Isq2W00orTg/oA
 JP9oKRU/qzFNBD7MPRFTU3cdDzi6MFqt95woVsInQ0ENwbT0I/qDqJriui8x368q0IaMHtvYNui
 EveGh0M44mx+JUlz+60gTVxkC6A0SF4OcvzmxDBjftsogNqRlU4/8m2pD/CJAQwdkae8uIMpXos
 hbuisj2lawXskUt3WWr1A3NtPZ07oHbQz3Io9ZmQrgjzfwDo4bbhZxtEOJ8MAQTRqmlGENqfWTk
 QBzPiXLEPzLL7CJoslv7LfA3YKxjOoHZikVbQ2MNC9TV3nyTq9FdsFxC5q/nczr8mR//AC55X+o
 KmUa92RaUZ0R1TkmNxWcRC5+mpaECqfH1eBe3NV1BI9qNAX8z3l4UHRDOeJOfI6SerjeIY6cPBQ
 HvG+TyjWi0VsH9mq7pFZv2BU52A2SYA3ea3Ddhgi6A6/ocY0/U0f4RnXoeGKOXJcMvLz7Bwj+6F
 sDMj2yNAd4A/yloMgFUZEFK+r7ZteS5l71tv6qm74dQWuZzolDOfsRdZ5OBaud90aXIObdFlhKU
 820TSfdlGKIHDAzPntdk9HagXV38k+7mexXmteRGK2ycP3CZdj4l0BRIlRLEGwAGlUYpwCJlyHr
 FFwlqf/Dl4ISqhHu+P94vVElgN5Cwm1OK10AJo1Y4+OJnAva1HHrSH3g4RAdYx
X-Received: by 2002:a05:6000:288b:b0:4ef:905a:668a with SMTP id
 ffacd0b85a97d-4effe7c3c2bmr10187941f8f.49.1798031755653; 
 Wed, 23 Dec 2026 05:15:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm31493378f8f.40.2026.12.23.05.15.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 05:15:55 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 13:15:54 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Steffan Karger <steffan@karger.me>, Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
X-Gerrit-Change-Number: 2180
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2180?usp=email>
X-Gerrit-Commit: aabd19da9f98e24a8ca80d27f1b7ed2785a7d9b3
In-Reply-To: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
References: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0NDg5MjE5MDAwLkk0YjA3ZGJjNmFkMWYyOTAyMWUxYmU0NzY2NTAwZjRkMjkxYmJhZGM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6a6dd4d3d4a526500a591a60e092bbb988c3f9bc-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgMCI-000000004eO-2BZu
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, steffan@karger.me
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2220865348161899803=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2220865348161899803==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="odDfCT+BX80="; charset=UTF-8

--odDfCT+BX80=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#5) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2180?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Steffan Karger


Change subject: Free address lists by D=
NS cache ownership, not --preresolve
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

Free address lists by DNS cache ownership, not --=
preresolve

With --preresolve, remote_list and bind_local were never freed =
on the
assumption that they came from the DNS cache, which is freed with th=
e
context gc=2E Lookups that miss the cache leaked a getaddrinfo() list on
=
every restart=2E Meanwhile phase2_socks_client() freed remote_list
uncondit=
ionally, a double free once the cache hits=2E

Free a list unless the cache=
 owns it=2E

Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
Signed-of=
f-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Steffan Karger <ste=
ffan@karger=2Eme>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/21=
80
Message-Id: <20261223070503=2E8973-1-gert@greenie=2Emuc=2Ede>
URL: https=
://lore=2Ekernel=2Eorg/openvpn-devel/20261223070503=2E8973-1-gert@greenie=
=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src=
/openvpn/init=2Ec
M src/openvpn/resolve=2Ec
M src/openvpn/resolve=2Eh
M src=
/openvpn/socket=2Ec
4 files changed, 35 insertions(+), 21 deletions(-)


  =
git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/80/2180/5
=

diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
index fdb26ab=2E=
=2Ea393ccb 100644
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ =
-485,13 +485,9 @@
  * Clear the remote address list
  */
 static void
-clea=
r_remote_addrlist(struct link_socket_addr *lsa, bool free)
+clear_remote_ad=
drlist(struct link_socket_addr *lsa, const struct cached_dns_entry *dns_cac=
he)
 {
-    if (lsa->remote_list && free)
-    {
-        freeaddrinfo(lsa-=
>remote_list);
-    }
-    lsa->remote_list =3D NULL;
+    free_addrinfo_un=
less_cached(dns_cache, &lsa->remote_list);
     lsa->current_remote =3D NUL=
L;
 }
 
@@ -540,8 +536,7 @@
                      */
                     i=
f (c->c1=2Elink_socket_addrs[0]=2Eremote_list)
                     {
-    =
                    clear_remote_addrlist(&c->c1=2Elink_socket_addrs[0],
- =
                                             !c->options=2Eresolve_in_advan=
ce);
+                        clear_remote_addrlist(&c->c1=2Elink_socket_ad=
drs[0], c->c1=2Edns_cache);
                     }
 
                     /=
* close_instance should have cleared the addrinfo objects */
@@ -3890,7 +38=
85,7 @@
                        && c->c1=2Elink_socket_addrs[0]=2Ecurrent_r=
emote->ai_next)
                       || c->options=2Eno_advance)))))
    =
 {
-        clear_remote_addrlist(&c->c1=2Elink_socket_addrs[0], !c->option=
s=2Eresolve_in_advance);
+        clear_remote_addrlist(&c->c1=2Elink_socke=
t_addrs[0], c->c1=2Edns_cache);
     }
 
     /* Clear the remote actual ad=
dress when persist_remote_ip is not in use */
@@ -3906,12 +3901,7 @@
     {=

         for (int i =3D 0; i < c->c1=2Elink_sockets_num; i++)
         {
-=
            if (c->c1=2Elink_socket_addrs[i]=2Ebind_local && !c->options=2E=
resolve_in_advance)
-            {
-                freeaddrinfo(c->c1=2Eli=
nk_socket_addrs[i]=2Ebind_local);
-            }
-
-            c->c1=2Elin=
k_socket_addrs[i]=2Ebind_local =3D NULL;
+            free_addrinfo_unless_=
cached(c->c1=2Edns_cache, &c->c1=2Elink_socket_addrs[i]=2Ebind_local);
    =
     }
     }
 }
diff --git a/src/openvpn/resolve=2Ec b/src/openvpn/resolve=
=2Ec
index 77918e3=2E=2E2cac703 100644
--- a/src/openvpn/resolve=2Ec
+++ b/=
src/openvpn/resolve=2Ec
@@ -524,6 +524,28 @@
     return -1;
 }
 
+static b=
ool
+dns_cache_owns(const struct cached_dns_entry *dns_cache, const struct =
addrinfo *ai)
+{
+    for (const struct cached_dns_entry *ph =3D dns_cache;=
 ph; ph =3D ph->next)
+    {
+        if (ph->ai =3D=3D ai)
+        {
+   =
         return true;
+        }
+    }
+    return false;
+}
+
+void
+free=
_addrinfo_unless_cached(const struct cached_dns_entry *dns_cache, struct ad=
drinfo **ai)
+{
+    if (*ai && !dns_cache_owns(dns_cache, *ai))
+    {
+  =
      freeaddrinfo(*ai);
+    }
+    *ai =3D NULL;
+}
 
 static int
 do_pre=
resolve_host(struct context *c, const char *hostname, const char *servname,=
 const int af,
diff --git a/src/openvpn/resolve=2Eh b/src/openvpn/resolve=
=2Eh
index 9069af7=2E=2Ebb308ff 100644
--- a/src/openvpn/resolve=2Eh
+++ b/=
src/openvpn/resolve=2Eh
@@ -103,4 +103,10 @@
                          cons=
t char *servname, int ai_family,
                          unsigned int res=
olve_flags, struct addrinfo **ai);
 
+/**
+ * Free \c *ai unless it is a ca=
ched entry, and set it to NULL=2E Cached
+ * entries are freed with the con=
text gc, never with freeaddrinfo()=2E
+ */
+void free_addrinfo_unless_cache=
d(const struct cached_dns_entry *dns_cache, struct addrinfo **ai);
+
 #endi=
f /* RESOLVE_H */
diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=
=2Ec
index c579788=2E=2E52b739e 100644
--- a/src/openvpn/socket=2Ec
+++ b/s=
rc/openvpn/socket=2Ec
@@ -1308,12 +1308,8 @@
     sock->remote_port =3D soc=
k->proxy_dest_port;
 
     addr_zero_host(&sock->info=2Elsa->actual=2Edest)=
;
-    if (sock->info=2Elsa->remote_list)
-    {
-        freeaddrinfo(sock=
->info=2Elsa->remote_list);
-        sock->info=2Elsa->current_remote =3D N=
ULL;
-        sock->info=2Elsa->remote_list =3D NULL;
-    }
+    free_addr=
info_unless_cached(sock->dns_cache, &sock->info=2Elsa->remote_list);
+    s=
ock->info=2Elsa->current_remote =3D NULL;
 
     resolve_remote(sock, 1, si=
g_info);
 }

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2180?usp=3Demail
To unsubscribe, or for help writing mail filters, visit ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newp=
atchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4b=
07dbc6ad1f29021e1be4766500f4d291bbadc6
Gerrit-Change-Number: 2180
Gerrit-Pa=
tchSet: 5
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit=
-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steff=
an Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lis=
ts=2Esourceforge=2Enet>

--odDfCT+BX80=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #5</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2180?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Steffan Karger</p><pre class=3D"b=
locks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">F=
ree address lists by DNS cache ownership, not --preresolve<br><br>With --pr=
eresolve, remote_list and bind_local were never freed on the<br>assumption =
that they came from the DNS cache, which is freed with the<br>context gc=2E=
 Lookups that miss the cache leaked a getaddrinfo() list on<br>every restar=
t=2E Meanwhile phase2_socks_client() freed remote_list<br>unconditionally, =
a double free once the cache hits=2E<br><br>Free a list unless the cache ow=
ns it=2E<br><br>Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6<br>Sig=
ned-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Stef=
fan Karger &lt;steffan@karger=2Eme&gt;<br>Gerrit URL: https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2180<br>Message-Id: &lt;20261223070503=2E8973-1-gert@=
greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20=
261223070503=2E8973-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/init=2Ec<br>M src=
/openvpn/resolve=2Ec<br>M src/openvpn/resolve=2Eh<br>M src/openvpn/socket=
=2Ec<br>4 files changed, 35 insertions(+), 21 deletions(-)<br><br></pre><pr=
e class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes=
/80/2180/5</pre><pre style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;"><span>diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec=
</span><br><span>index fdb26ab=2E=2Ea393ccb 100644</span><br><span>--- a/sr=
c/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec</span><br><sp=
an>@@ -485,13 +485,9 @@</span><br><span>  * Clear the remote address list</=
span><br><span>  */</span><br><span> static void</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-clear_remote_addrlist(struct link_socket_addr *l=
sa, bool free)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+clear=
_remote_addrlist(struct link_socket_addr *lsa, const struct cached_dns_entr=
y *dns_cache)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    if (lsa-&gt;remote_list &amp;&amp; free)</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        freeaddrinfo(lsa-&gt;remote_list);</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    lsa-&gt;remote_list =3D NULL;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    free_addrinfo_unless_cached(dns_ca=
che, &amp;lsa-&gt;remote_list);</span><br><span>     lsa-&gt;current_remote=
 =3D NULL;</span><br><span> }</span><br><span> </span><br><span>@@ -540,8 +=
536,7 @@</span><br><span>                      */</span><br><span>         =
            if (c-&gt;c1=2Elink_socket_addrs[0]=2Eremote_list)</span><br><s=
pan>                     {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                        clear_remote_addrlist(&amp;c-&gt;c1=2Elink_soc=
ket_addrs[0],</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
                                      !c-&gt;options=2Eresolve_in_advance);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
     clear_remote_addrlist(&amp;c-&gt;c1=2Elink_socket_addrs[0], c-&gt;c1=
=2Edns_cache);</span><br><span>                     }</span><br><span> </sp=
an><br><span>                     /* close_instance should have cleared the=
 addrinfo objects */</span><br><span>@@ -3890,7 +3885,7 @@</span><br><span>=
                        &amp;&amp; c-&gt;c1=2Elink_socket_addrs[0]=2Ecurren=
t_remote-&gt;ai_next)</span><br><span>                       || c-&gt;optio=
ns=2Eno_advance)))))</span><br><span>     {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        clear_remote_addrlist(&amp;c-&gt;c1=2Elink_so=
cket_addrs[0], !c-&gt;options=2Eresolve_in_advance);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        clear_remote_addrlist(&amp;c-&gt;=
c1=2Elink_socket_addrs[0], c-&gt;c1=2Edns_cache);</span><br><span>     }</s=
pan><br><span> </span><br><span>     /* Clear the remote actual address whe=
n persist_remote_ip is not in use */</span><br><span>@@ -3906,12 +3901,7 @@=
</span><br><span>     {</span><br><span>         for (int i =3D 0; i &lt; c=
-&gt;c1=2Elink_sockets_num; i++)</span><br><span>         {</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-            if (c-&gt;c1=2Elink_socke=
t_addrs[i]=2Ebind_local &amp;&amp; !c-&gt;options=2Eresolve_in_advance)</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-            {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-                freeaddrinfo(c-&g=
t;c1=2Elink_socket_addrs[i]=2Ebind_local);</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-            }</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
    c-&gt;c1=2Elink_socket_addrs[i]=2Ebind_local =3D NULL;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            free_addrinfo_unless_cac=
hed(c-&gt;c1=2Edns_cache, &amp;c-&gt;c1=2Elink_socket_addrs[i]=2Ebind_local=
);</span><br><span>         }</span><br><span>     }</span><br><span> }</sp=
an><br><span>diff --git a/src/openvpn/resolve=2Ec b/src/openvpn/resolve=2Ec=
</span><br><span>index 77918e3=2E=2E2cac703 100644</span><br><span>--- a/sr=
c/openvpn/resolve=2Ec</span><br><span>+++ b/src/openvpn/resolve=2Ec</span><=
br><span>@@ -524,6 +524,28 @@</span><br><span>     return -1;</span><br><sp=
an> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+static bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+dns_=
cache_owns(const struct cached_dns_entry *dns_cache, const struct addrinfo =
*ai)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    for (const struct cached_dns_=
entry *ph =3D dns_cache; ph; ph =3D ph-&gt;next)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        if (ph-&gt;ai =3D=3D ai)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            return true;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+free_addrinfo_unless_cached(const struct cached_dns_ent=
ry *dns_cache, struct addrinfo **ai)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   if (*ai &amp;&amp; !dns_cache_owns(dns_cache, *ai))</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        freeaddrinfo(*ai);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    *ai =3D NULL;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+}</span><br><span> </span><br><span> static int</span><br><span=
> do_preresolve_host(struct context *c, const char *hostname, const char *s=
ervname, const int af,</span><br><span>diff --git a/src/openvpn/resolve=2Eh=
 b/src/openvpn/resolve=2Eh</span><br><span>index 9069af7=2E=2Ebb308ff 10064=
4</span><br><span>--- a/src/openvpn/resolve=2Eh</span><br><span>+++ b/src/o=
penvpn/resolve=2Eh</span><br><span>@@ -103,4 +103,10 @@</span><br><span>   =
                       const char *servname, int ai_family,</span><br><span=
>                          unsigned int resolve_flags, struct addrinfo **ai=
);</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Free \c *ai =
unless it is a cached entry, and set it to NULL=2E Cached</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * entries are freed with the context=
 gc, never with freeaddrinfo()=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+vo=
id free_addrinfo_unless_cached(const struct cached_dns_entry *dns_cache, st=
ruct addrinfo **ai);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span> #endif /* RESOLVE_H */</span><br><span>diff --git a/src/=
openvpn/socket=2Ec b/src/openvpn/socket=2Ec</span><br><span>index c579788=
=2E=2E52b739e 100644</span><br><span>--- a/src/openvpn/socket=2Ec</span><br=
><span>+++ b/src/openvpn/socket=2Ec</span><br><span>@@ -1308,12 +1308,8 @@<=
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
pan><br><span> }</span><br></pre><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail">change 2180</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I4b07dbc6ad1f=
29021e1be4766500f4d291bbadc6 </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 2180 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 5 </d=
iv>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div=
>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@l=
ists=2Esourceforge=2Enet&gt; </div>

</body></html>
--odDfCT+BX80=--


--===============2220865348161899803==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2220865348161899803==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2220865348161899803==--

