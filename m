Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96952606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 13:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bRFNNeNh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=S0RzVR9h;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jpFEq+qz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KMZnx2wj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cmaud07TSln3pIjgVpf33IdbbRWk+/pAODb+b9YfpuA=; b=bRFNNeNh5MgVT9/OKoW16IHMiQ
	FSvFIYhKk+pgpmCq0q9L2FHkOHAcBu68zAVffhWdkZiHneZmKLYstsD8DvESCASG42U6Rc1Tqqe8L
	NJSwbbAHO/HBTC5Gn3OmAf/UoPqK+2+dK5LVg3I0RsoP+oiLseUBYLK351xNUHw8KI5U=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgMCO-000000001Lv-2lIm;
	Wed, 23 Dec 2026 13:16:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgMCL-000000001Lm-0o1K
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 13:16:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=arkTsxdMRlIAzH+HwwD9qVhYxvdSRKIXGM9MXB80Vfo=; b=S0RzVR9hB/McP4EJAa6cOFfjfn
 PQ7sr3R7wDzoIZQ4GkHuNSzxh2T1VoahLtEbbor22gRNNPEOsqZuw80bq1wk+BX5zihLj8LLt9C5B
 bq8RJ26+myOjMfkjr0EtvczxJOihfJlP32pg0ROjum8k1JHPcVHEfF3VdLd224OtEDSI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=arkTsxdMRlIAzH+HwwD9qVhYxvdSRKIXGM9MXB80Vfo=; b=jpFEq+qznRRniQ1hfVl3uccZQe
 dw7LgOy4Nut9pq68wAiFUr66Imc0iCqitNnxds4+9NviKTUm4Tidh+N0wa+n3lYEpAEgidVR11/bI
 SJ5vr96Y8l7XlKYAOxHOWlt03GVUuQxDNZJykiVNk822+vBpfwaIR1XegBj37Q7oqGok=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgMCJ-00000000772-1VwU for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 13:16:05 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so17640305e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 05:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798031757; x=1798636557; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=arkTsxdMRlIAzH+HwwD9qVhYxvdSRKIXGM9MXB80Vfo=;
 b=KMZnx2wjGykhWuJCgDi8rGLBDXnTGKYPz0Nnz8ZX0RA2Hw/uOD60uRTalLCUdlKLti
 K5AN9VUGlmiXx7NHjSkJ0TfDReijl+58CTJlYXXWFjJGK6dcqPTJoxOnLAw77CnKfDdy
 aHFlw+VTilQJA8hxZnDz1N7MIZVHGlogbYQu9ROjjJpTc0jKiiigPXBj/MzeudwS4Lit
 4Ik1oRravrf5brCC+mzYdOqqnlYiA/qWmrFOeQY9nAwlOdeSy/gpfZGdo6DhHwvHbOPt
 XQYQX5KruWV4heSBk61Jv9rrpsOHvojb/R3NbjCHZtus73Xu7Yhygh8ilo0Dq4aAMDm4
 JlQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798031757; x=1798636557;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=arkTsxdMRlIAzH+HwwD9qVhYxvdSRKIXGM9MXB80Vfo=;
 b=a3sI7ObVXkufEmAiCQl8Uo36nldOuqoRscUbDnuM6zXTdmDigEhu1e7IUKEx4+XkNw
 wB7h2QwbC3Ak9oFiBjBoDlrWtNnd4U4ftDMtDioxoD7bseu3ljBWpyK5ymFYLe4cMDX/
 IShIIPXeXA2QMnSSDdYjS2BEjDM0xRtpS6Y541dfpwo5xcuYJG+8WQ/yfW6C27Nzr66f
 35WA1d8SiM5wW8WvUexavEjnRLIuawjMaK6/ViPUZiRYzC3K+pS2XeW3PGcD02ITr9KO
 1FvWLzc+Z1UAtdZJ1I1HH/cZdka77IT4wMPuHxdPiv4jKkEMFMJP8h2C/MmT64G0ePLg
 GP7A==
X-Forwarded-Encrypted: i=1;
 AL+hErFBx1LX5hrdFrBglB632HlcR46EouhBmW2RIiLQMH0TZrbaL4nJttMKme2CenVKuq+cNFRIFctPUPitVIl3@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGnkuasiSBK2oH0wcDRWLuYbT0/7tlMCMMkvqh2fdODc9NSHDH2
 fh2Xn0NI+dcB2DDNw1F8PT3Y9SbUI2/p6e2mp3wyStcrnGW9MhF0VmUFDXN+h6IsL93jhZwBxOn
 bK3xsWQmzz5nlpYpXQ3w398arABeOPovgidNHDwzkrEWyreAa3Czrn82VhrWXKuS7nbXf
X-Gm-Gg: AZFdTZco06crJnJWly4rqNz+ThH73JVOS1UfuELqYWobRDYXxrw090QRP3VZ5y9QRcd
 R9UcX/meAob1T7Nz8VBWUJ2ql8Q75pJ8GJ0xgIWFsBHu3mo5QdGuWwsXrM1P3WUjizLV2uvssSp
 ZyvUTVIIWt9/ZMWkgAkzT/7bHdHu7hjOQAydTxljrSwm4QvWZSK/xX0CupeAgHUFdR91U3GniV0
 bfswKP/TFBgGFs2yiSns+Z00OOmS1pfqwyblQzdL1sF7hj7MymnKSgaI1r8vI6lAgeAOkuAk6fL
 dbXRFHTXpTS4Jcq2Z43Lw2fDEorq7ArkYuwOAOXZmci5hj/jS4MZnwsfWqtXk/pJQv+UV5IKdod
 roA1aH+l3fcjXAdjVH8XwK7bKZst7QJfIq+WFu4d/dfgB8i+5kVEmZQzWsqfZB4H8clanWwGYfP
 27FPYz9SxV637J1spOodVE87X93rHLZ9Bs2SFf866YM4CaTbzJtOW4+qqRYQBnHWulR3sUM/Xhq
 8MNwNXRoP2/6Xyu5+I/oQY0MDDZhwmFlb4rOYnjzgWeRlu2JGPlU0TFYm++u+e0UWXU2+j+nTR1
 M4bCM/mXFyH3uYkuFE98HJJZcroUhtz8clzAhvjlS3DuN2WuYykblyfVks0XIOuSrde01NB79q7
 the5Rxv3A+XyOfwnpgNnFJndDlyQIJgvenNJLJOnKGYxkpYkSoOo6OwXk531SOU9TnR/QW0uJ+j
 SuFWo2bexVqdCCPAatDprc2qYy4vbrAJb6VMBYtQ==
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id
 5b1f17b1804b1-4bdcf88fc41mr100176395e9.3.1798031756564; 
 Wed, 23 Dec 2026 05:15:56 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm29420198f8f.30.2026.12.23.05.15.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 05:15:56 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 13:15:55 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
X-Gerrit-Change-Number: 2180
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2180?usp=email>
X-Gerrit-Commit: aabd19da9f98e24a8ca80d27f1b7ed2785a7d9b3
In-Reply-To: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
References: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0NDg5MjE5MDAwLkk0YjA3ZGJjNmFkMWYyOTAyMWUxYmU0NzY2NTAwZjRkMjkxYmJhZGM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6a6dd4d3d4a526500a591a60e092bbb988c3f9bc-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgMCJ-00000000772-1VwU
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6483761713605100060=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6483761713605100060==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="WfFWnnv+8eg="; charset=UTF-8

--WfFWnnv+8eg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2180?usp=3Demail )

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

Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
Signed-off-by: =
Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Steffan Karger <steffan@k=
arger=2Eme>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180
Mes=
sage-Id: <20261223070503=2E8973-1-gert@greenie=2Emuc=2Ede>
URL: https://lor=
e=2Ekernel=2Eorg/openvpn-devel/20261223070503=2E8973-1-gert@greenie=2Emuc=
=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openv=
pn/init=2Ec
M src/openvpn/resolve=2Ec
M src/openvpn/resolve=2Eh
M src/openv=
pn/socket=2Ec
4 files changed, 35 insertions(+), 21 deletions(-)




diff -=
-git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
index fdb26ab=2E=2Ea393c=
cb 100644
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -485,13 =
+485,9 @@
  * Clear the remote address list
  */
 static void
-clear_remote=
_addrlist(struct link_socket_addr *lsa, bool free)
+clear_remote_addrlist(s=
truct link_socket_addr *lsa, const struct cached_dns_entry *dns_cache)
 {
-=
    if (lsa->remote_list && free)
-    {
-        freeaddrinfo(lsa->remote_=
list);
-    }
-    lsa->remote_list =3D NULL;
+    free_addrinfo_unless_cac=
hed(dns_cache, &lsa->remote_list);
     lsa->current_remote =3D NULL;
 }
 
=
@@ -540,8 +536,7 @@
                      */
                     if (c->c1=
=2Elink_socket_addrs[0]=2Eremote_list)
                     {
-            =
            clear_remote_addrlist(&c->c1=2Elink_socket_addrs[0],
-         =
                                     !c->options=2Eresolve_in_advance);
+  =
                      clear_remote_addrlist(&c->c1=2Elink_socket_addrs[0], =
c->c1=2Edns_cache);
                     }
 
                     /* close_=
instance should have cleared the addrinfo objects */
@@ -3890,7 +3885,7 @@
=
                        && c->c1=2Elink_socket_addrs[0]=2Ecurrent_remote->a=
i_next)
                       || c->options=2Eno_advance)))))
     {
-    =
    clear_remote_addrlist(&c->c1=2Elink_socket_addrs[0], !c->options=2Ereso=
lve_in_advance);
+        clear_remote_addrlist(&c->c1=2Elink_socket_addrs[=
0], c->c1=2Edns_cache);
     }
 
     /* Clear the remote actual address wh=
en persist_remote_ip is not in use */
@@ -3906,12 +3901,7 @@
     {
       =
  for (int i =3D 0; i < c->c1=2Elink_sockets_num; i++)
         {
-        =
    if (c->c1=2Elink_socket_addrs[i]=2Ebind_local && !c->options=2Eresolve_=
in_advance)
-            {
-                freeaddrinfo(c->c1=2Elink_socke=
t_addrs[i]=2Ebind_local);
-            }
-
-            c->c1=2Elink_socket=
_addrs[i]=2Ebind_local =3D NULL;
+            free_addrinfo_unless_cached(c=
->c1=2Edns_cache, &c->c1=2Elink_socket_addrs[i]=2Ebind_local);
         }
 =
    }
 }
diff --git a/src/openvpn/resolve=2Ec b/src/openvpn/resolve=2Ec
ind=
ex 77918e3=2E=2E2cac703 100644
--- a/src/openvpn/resolve=2Ec
+++ b/src/open=
vpn/resolve=2Ec
@@ -524,6 +524,28 @@
     return -1;
 }
 
+static bool
+dns=
_cache_owns(const struct cached_dns_entry *dns_cache, const struct addrinfo=
 *ai)
+{
+    for (const struct cached_dns_entry *ph =3D dns_cache; ph; ph =
=3D ph->next)
+    {
+        if (ph->ai =3D=3D ai)
+        {
+           =
 return true;
+        }
+    }
+    return false;
+}
+
+void
+free_addrinf=
o_unless_cached(const struct cached_dns_entry *dns_cache, struct addrinfo *=
*ai)
+{
+    if (*ai && !dns_cache_owns(dns_cache, *ai))
+    {
+        fr=
eeaddrinfo(*ai);
+    }
+    *ai =3D NULL;
+}
 
 static int
 do_preresolve_=
host(struct context *c, const char *hostname, const char *servname, const i=
nt af,
diff --git a/src/openvpn/resolve=2Eh b/src/openvpn/resolve=2Eh
index=
 9069af7=2E=2Ebb308ff 100644
--- a/src/openvpn/resolve=2Eh
+++ b/src/openvp=
n/resolve=2Eh
@@ -103,4 +103,10 @@
                          const char *se=
rvname, int ai_family,
                          unsigned int resolve_flags=
, struct addrinfo **ai);
 
+/**
+ * Free \c *ai unless it is a cached entry=
, and set it to NULL=2E Cached
+ * entries are freed with the context gc, n=
ever with freeaddrinfo()=2E
+ */
+void free_addrinfo_unless_cached(const st=
ruct cached_dns_entry *dns_cache, struct addrinfo **ai);
+
 #endif /* RESOL=
VE_H */
diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index =
c579788=2E=2E52b739e 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/=
socket=2Ec
@@ -1308,12 +1308,8 @@
     sock->remote_port =3D sock->proxy_de=
st_port;
 
     addr_zero_host(&sock->info=2Elsa->actual=2Edest);
-    if (=
sock->info=2Elsa->remote_list)
-    {
-        freeaddrinfo(sock->info=2Els=
a->remote_list);
-        sock->info=2Elsa->current_remote =3D NULL;
-     =
   sock->info=2Elsa->remote_list =3D NULL;
-    }
+    free_addrinfo_unless=
_cached(sock->dns_cache, &sock->info=2Elsa->remote_list);
+    sock->info=
=2Elsa->current_remote =3D NULL;
 
     resolve_remote(sock, 1, sig_info);
=
 }

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerri=
t-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4b07dbc6ad1f290=
21e1be4766500f4d291bbadc6
Gerrit-Change-Number: 2180
Gerrit-PatchSet: 5
Ger=
rit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan Karger <st=
effan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefo=
rge=2Enet>

--WfFWnnv+8eg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2180?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Free address lists by DNS cache ow=
nership, not --preresolve<br><br>With --preresolve, remote_list and bind_lo=
cal were never freed on the<br>assumption that they came from the DNS cache=
, which is freed with the<br>context gc=2E Lookups that miss the cache leak=
ed a getaddrinfo() list on<br>every restart=2E Meanwhile phase2_socks_clien=
t() freed remote_list<br>unconditionally, a double free once the cache hits=
=2E<br><br>Free a list unless the cache owns it=2E<br><br>Change-Id: I4b07d=
bc6ad1f29021e1be4766500f4d291bbadc6<br>Signed-off-by: Razvan Cojocaru &lt;r=
azvanc@mailbox=2Eorg&gt;<br>Acked-by: Steffan Karger &lt;steffan@karger=2Em=
e&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180<br>Mes=
sage-Id: &lt;20261223070503=2E8973-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: ht=
tps://lore=2Ekernel=2Eorg/openvpn-devel/20261223070503=2E8973-1-gert@greeni=
e=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;=
<br>---<br>M src/openvpn/init=2Ec<br>M src/openvpn/resolve=2Ec<br>M src/ope=
nvpn/resolve=2Eh<br>M src/openvpn/socket=2Ec<br>4 files changed, 35 inserti=
ons(+), 21 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/init=2Ec =
b/src/openvpn/init=2Ec</span><br><span>index fdb26ab=2E=2Ea393ccb 100644</s=
pan><br><span>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/=
init=2Ec</span><br><span>@@ -485,13 +485,9 @@</span><br><span>  * Clear the=
 remote address list</span><br><span>  */</span><br><span> static void</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-clear_remote_addrlist(stru=
ct link_socket_addr *lsa, bool free)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+clear_remote_addrlist(struct link_socket_addr *lsa, const =
struct cached_dns_entry *dns_cache)</span><br><span> {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    if (lsa-&gt;remote_list &amp;&amp; fre=
e)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        freeaddrinfo(lsa-&gt;remote=
_list);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    lsa-&gt;remote_list =3D NU=
LL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_addrinf=
o_unless_cached(dns_cache, &amp;lsa-&gt;remote_list);</span><br><span>     =
lsa-&gt;current_remote =3D NULL;</span><br><span> }</span><br><span> </span=
><br><span>@@ -540,8 +536,7 @@</span><br><span>                      */</sp=
an><br><span>                     if (c-&gt;c1=2Elink_socket_addrs[0]=2Erem=
ote_list)</span><br><span>                     {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-                        clear_remote_addrlist(&a=
mp;c-&gt;c1=2Elink_socket_addrs[0],</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-                                              !c-&gt;options=
=2Eresolve_in_advance);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                        clear_remote_addrlist(&amp;c-&gt;c1=2Elink_sock=
et_addrs[0], c-&gt;c1=2Edns_cache);</span><br><span>                     }<=
/span><br><span> </span><br><span>                     /* close_instance sh=
ould have cleared the addrinfo objects */</span><br><span>@@ -3890,7 +3885,=
7 @@</span><br><span>                        &amp;&amp; c-&gt;c1=2Elink_soc=
ket_addrs[0]=2Ecurrent_remote-&gt;ai_next)</span><br><span>                =
       || c-&gt;options=2Eno_advance)))))</span><br><span>     {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        clear_remote_addrlist(&a=
mp;c-&gt;c1=2Elink_socket_addrs[0], !c-&gt;options=2Eresolve_in_advance);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        clear_remote_=
addrlist(&amp;c-&gt;c1=2Elink_socket_addrs[0], c-&gt;c1=2Edns_cache);</span=
><br><span>     }</span><br><span> </span><br><span>     /* Clear the remot=
e actual address when persist_remote_ip is not in use */</span><br><span>@@=
 -3906,12 +3901,7 @@</span><br><span>     {</span><br><span>         for (i=
nt i =3D 0; i &lt; c-&gt;c1=2Elink_sockets_num; i++)</span><br><span>      =
   {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (c=
-&gt;c1=2Elink_socket_addrs[i]=2Ebind_local &amp;&amp; !c-&gt;options=2Eres=
olve_in_advance)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
       {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
   freeaddrinfo(c-&gt;c1=2Elink_socket_addrs[i]=2Ebind_local);</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-            }</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-            c-&gt;c1=2Elink_socket_addrs[i]=2Ebind_local =3D NU=
LL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            free=
_addrinfo_unless_cached(c-&gt;c1=2Edns_cache, &amp;c-&gt;c1=2Elink_socket_a=
ddrs[i]=2Ebind_local);</span><br><span>         }</span><br><span>     }</s=
pan><br><span> }</span><br><span>diff --git a/src/openvpn/resolve=2Ec b/src=
/openvpn/resolve=2Ec</span><br><span>index 77918e3=2E=2E2cac703 100644</spa=
n><br><span>--- a/src/openvpn/resolve=2Ec</span><br><span>+++ b/src/openvpn=
/resolve=2Ec</span><br><span>@@ -524,6 +524,28 @@</span><br><span>     retu=
rn -1;</span><br><span> }</span><br><span> </span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+dns_cache_owns(const struct cached_dns_entry *dns_cache, co=
nst struct addrinfo *ai)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (cons=
t struct cached_dns_entry *ph =3D dns_cache; ph; ph =3D ph-&gt;next)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        if (ph-&gt;ai =3D=3D ai)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            return true;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return false;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+free_addrinfo_unless_cached(const =
struct cached_dns_entry *dns_cache, struct addrinfo **ai)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (*ai &amp;&amp; !dns_cache_owns(dns_cache, *ai))=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        freeaddrinfo(*ai);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    *ai =3D NULL;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span> </span><br><span> stat=
ic int</span><br><span> do_preresolve_host(struct context *c, const char *h=
ostname, const char *servname, const int af,</span><br><span>diff --git a/s=
rc/openvpn/resolve=2Eh b/src/openvpn/resolve=2Eh</span><br><span>index 9069=
af7=2E=2Ebb308ff 100644</span><br><span>--- a/src/openvpn/resolve=2Eh</span=
><br><span>+++ b/src/openvpn/resolve=2Eh</span><br><span>@@ -103,4 +103,10 =
@@</span><br><span>                          const char *servname, int ai_f=
amily,</span><br><span>                          unsigned int resolve_flags=
, struct addrinfo **ai);</span><br><span> </span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * Free \c *ai unless it is a cached entry, and set it to NULL=2E Ca=
ched</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * entries are =
freed with the context gc, never with freeaddrinfo()=2E</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+void free_addrinfo_unless_cached(const struct cached_dn=
s_entry *dns_cache, struct addrinfo **ai);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span> #endif /* RESOLVE_H */</span><br><=
span>diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</span><br=
><span>index c579788=2E=2E52b739e 100644</span><br><span>--- a/src/openvpn/=
socket=2Ec</span><br><span>+++ b/src/openvpn/socket=2Ec</span><br><span>@@ =
-1308,12 +1308,8 @@</span><br><span>     sock-&gt;remote_port =3D sock-&gt;=
proxy_dest_port;</span><br><span> </span><br><span>     addr_zero_host(&amp=
;sock-&gt;info=2Elsa-&gt;actual=2Edest);</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    if (sock-&gt;info=2Elsa-&gt;remote_list)</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        freeaddrinfo(sock-&gt;info=2Elsa-&gt;remo=
te_list);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        sock=
-&gt;info=2Elsa-&gt;current_remote =3D NULL;</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        sock-&gt;info=2Elsa-&gt;remote_list =3D NULL=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    free_addrinfo_unless_cached(so=
ck-&gt;dns_cache, &amp;sock-&gt;info=2Elsa-&gt;remote_list);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    sock-&gt;info=2Elsa-&gt;curren=
t_remote =3D NULL;</span><br><span> </span><br><span>     resolve_remote(so=
ck, 1, sig_info);</span><br><span> }</span><br></pre><p>To view, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail">change =
2180</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D=
"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none">=
 Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id=
: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6 </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Number: 2180 </div>
<div style=3D"display:none"> Gerrit-=
PatchSet: 5 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan C=
ojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=
=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;=
openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--WfFWnnv+8eg=--


--===============6483761713605100060==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6483761713605100060==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6483761713605100060==--

