Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFB7606A31F
	for <openvpn-devel@archiver.kernel.org>; Fri,  1 Jan 2027 13:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AzU+UWTL;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AVHX0+BE;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TzoeeeWJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=U8+9Ig8G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=VJpXGOZbwipCotaqHJlx+0dgnXN+iBXXOYwntCSEEMY=; b=AzU+UWTLqSW8pCcU2nnvM69mSY
	nf7YVEsSvV4v+Y7EZgFbkUyXwO4/8/M+d1a0t4ccfG7F3qmJ60IHpZRicvdSnup0rzvFQ//mKS/fZ
	R4mimMNMJYcdYcg1nJ9yOy/+PSnLjPEzqWw4gFRjtBabMXssk+5SX6APYLTYz4uLmREE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjcju-000000002rT-0yGz;
	Fri, 01 Jan 2027 13:32:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjcjs-000000002rM-3dDs
 for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 13:32:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MW59gSqxpOgtWn88iptvkFML9FJ2VTd/dUgyZhoJzRM=; b=AVHX0+BEV6++J5IBOrAtKayMnY
 YhIXQPZo6kFdo4YvaJbb59ujRm7VXjiJbWdvI7uSiPZUR/y8Ft+AKMQaR+isGqmbbiQrgysY6Ys9G
 xb8Xe0x85jkr1/OB+Ge3wwgSgya+9nFAzWhHRm7gIR8bwsbobZbhVDfCuj2RGIzbaU08=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MW59gSqxpOgtWn88iptvkFML9FJ2VTd/dUgyZhoJzRM=; b=TzoeeeWJQ5TWv9L6ZXYAKwS296
 0WLRjQHqeLehAyFZLVSPp8xq/HJgHiyUH1p8zkg7gunAza/eJf4EYufgjLCtI8+LlJcyqJrx1fW+2
 ddKURztwSk7oPyvK0M4eucxjp4OtC4DoVgl0L/CIiqc6J3hV01hoT+/hRMX9zWnGzVuM=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjcjr-000000006FG-0hxc for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 13:32:12 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so62628515e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 05:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798810324; x=1799415124; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MW59gSqxpOgtWn88iptvkFML9FJ2VTd/dUgyZhoJzRM=;
 b=U8+9Ig8GX7e12N5l9eH2iijaKMVVJ97PDBJteEQF0PGQTUj/rdJAGEUwfRZf//gNXl
 TMpSF0PkGN89uFLlpzoLqDTI/iOxiK8iYI+9JUY/3wJscMRnJue8cZptGWw+ya0Z5wOF
 6tVcK8w6+OST5SN0gxim1ks9hD/Hy3KzXAzzUJseEGJj77xYIQeojXF4LEqTdMaNHLoR
 Z6LRF3vQup8PP1l5WCG0aSkYPOGVf32eCXO2IhHokMbiZSb7eXVbLzJ4FTthQydyzIE3
 LhWJKo9tFwGb24DRTCxbOSjBWala7+akkirmkTjEefBqXNYmGwqyhNca856FtBatYGl9
 kL4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798810324; x=1799415124;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MW59gSqxpOgtWn88iptvkFML9FJ2VTd/dUgyZhoJzRM=;
 b=ZwoDvXoPlRNNBlKyNabeG4BW+NSThwONY/Pz92v7BM3XMpgMh7fE2bW/waxm+BcgkK
 8VKkKm8vHU6j2lvAjkJvVuugCONpca9xSdj54Jqihsqw+Wl5ThlY+FESgmQAXcmVsBVr
 3JtydDd6/7SrKQ9GA+QAPY+UsrsbUUO5ef58x8XZUhTwZMRvISrHJSKtV6VPYHjp0r4C
 W0zaO2iB9SDdNQaJ6T1ehhDXsfh91yXuwPNi/0mHRQBZWU+5LyNV+2uMKH8HCtn+LZv/
 WF41rueyfUQSeVAdUXpA3RPIjCcfl8hjgEurf+arX8pREor0NWorK9loOGKHMvgago4e
 LR4g==
X-Gm-Message-State: AB4q+uFW3eL7Tem88n9NxJGFC/HEqJCIgm8YKDdP6mzhIBs8JCWXYnBs
 sH/ox71lo114BJ4/AWHjcEHL9rVqXLGEUkW4uInXkyVh9H3pN4HKdDK0bQErQBMAl1KfX7PgpQn
 EgI9Z/+zt0lftaTlrMhvxKi6AJ4DMgjesGto1nJUDVG2x6o0XK4P95FIjPlQ8/7WSaHnIRskEh2
 5aIiVZkQ==
X-Gm-Gg: AZFdTZeCv/O3ZBo6RC6/ugCSAZIWRzCGOHn2KoiNdT/mI2M9R1+dzExAuuvA5RQGg9e
 cRGHCsk1ZgDq7SDtvTcVGTyrDNLSpwkqU65h/zNihoexisk5zDFDebONWk1mki4XQYDSVuVU6uk
 n7rZxsHKlIU7kKtwZypMkSyjplZaxiwkcMYu9bfMmTtC0rzAhGXXGBwHKUIzxNZfl0VX4TYskfL
 98mcFKGMfl/GRzNzeKb1fHqo/hqipaLN3CsLaWyE467n9bjgI5bphDe3N5OEMEgZpHzzUcx32T1
 FRIeEL7cK6sPhnpd8PNVKeCnTdw1khS3mUkT17FT7JbZHloJ2ip9EnlBGAyEtCgLs+ZALuuaI5U
 tN+IdPWqLYvGDK5fdykH+Teff9cxUPnciPHI5ZI3/wV9kFVJqmvYvZ/zF1fMV5iJp1qgeQmWbrK
 9R/N6PCyuY1LvOlGtPrJeK0u7n4sEvNW95tO7Wh4OeJFw7UFA/H12JbdJIdoGmGssjShReDn+9k
 8KCiUwumEAqg4iLP7hHUmSmOjwrqclPzO0qd3jAB9iBNbEWAx2wwrN3fC7/QW/RutvV5lBF/j24
 KYPD0tWas1sz+Be86VMW2To5Fto6g+IffweqOvlaoROUHC9gVBXCt7Kydq6yV0YwsIKltNewQhz
 KGFVPBNvLgVgDkINwIJDwHtOVEjd/G/bRYbksEs2f0DsEli1RA4ydJSbBX9qMBTmB9Lh6SXuwUJ
 dKTWnbRTTrJgn2hDD1HjXtmVZazDS9PoPiTgSS
X-Received: by 2002:a05:600c:894:b0:4bd:b5ef:a63c with SMTP id
 5b1f17b1804b1-4bdccf64cc5mr384583375e9.18.1798810324403; 
 Fri, 01 Jan 2027 05:32:04 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efae474099sm76946318f8f.1.2027.01.01.05.32.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 05:32:04 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 1 Jan 2027 13:32:03 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: If7c43f55a8eafceacbad79e7b073b30624a46afe
X-Gerrit-Change-Number: 2523
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2523?usp=email>
X-Gerrit-Commit: 276fc029f96ad317c2330c6c331249afbc154477
References: <gerrit.1798810322000.If7c43f55a8eafceacbad79e7b073b30624a46afe@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4ODEwMzIyMDAwLklmN2M0M2Y1NWE4ZWFmY2VhY2JhZDc5ZTdiMDczYjMwNjI0YTQ2YWZlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cce4f014f2667f2713f92dbe58b319dfa386c329-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjcjr-000000006FG-0hxc
Subject: [Openvpn-devel] [M] Change in openvpn[master]: buffer: keep
 gc_malloc() and gc_realloc() within ALLOC_SIZE_MAX
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5840620975225345359=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5840620975225345359==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/c992emrilk="; charset=UTF-8

--/c992emrilk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2523?usp=3Demail

to review the following change=2E
=


Change subject: buffer: keep gc_malloc() and gc_realloc() within ALLOC_SI=
ZE_MAX
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

buff=
er: keep gc_malloc() and gc_realloc() within ALLOC_SIZE_MAX

With an arena,=
 gc_malloc() allocates size + sizeof(struct gc_entry)=2E
A size close to SI=
ZE_MAX wraps that sum to a few bytes, and gc_malloc()
then stores the list =
pointer and, if asked to clear, size zero bytes
into it=2E gc_malloc(SIZE_M=
AX - 1, true, &gc) gets a 6-byte block and
AddressSanitizer reports a heap-=
buffer-overflow on the e->next store
(3 runs of 3)=2E gc_realloc() passes a=
ny size on to realloc()=2E

array_mult_safe() already keeps array allocatio=
ns below ALLOC_SIZE_MAX,
but a few callers multiply the size themselves and=
 bypass it:
alloc_local_entry(), alloc_connection_entry(), alloc_remote_ent=
ry(),
CIRC_LIST_ALLOC() (the packet-id replay window), probe_apply_order()
=
and client_probe_and_order_remotes()=2E

Check the size in gc_malloc() and =
gc_realloc() against ALLOC_SIZE_MAX
and fail with buf_size_error(), as allo=
c_buf() does, and route the
open-coded multiplications through array_mult_s=
afe() and
ALLOC_ARRAY_GC()/ALLOC_ARRAY_CLEAR_GC()=2E No caller passes such =
a size
today; this makes the allocator fail closed instead of relying on th=
at=2E

The new test_buffer_gc_malloc_limit fails without the change: the
SI=
ZE_MAX - 1 allocation returns instead of hitting the fatal error=2E

Change=
-Id: If7c43f55a8eafceacbad79e7b073b30624a46afe
Signed-off-by: Hansaem Wi <h=
ansaemw@gmail=2Ecom>
Assisted-by: Claude Code:claude-opus-5-5
---
M src/ope=
nvpn/buffer=2Ec
M src/openvpn/circ_list=2Eh
M src/openvpn/options=2Ec
M src=
/openvpn/probe_client=2Ec
M tests/unit_tests/openvpn/test_buffer=2Ec
5 file=
s changed, 58 insertions(+), 16 deletions(-)



  git pull ssh://gerrit=2Eo=
penvpn=2Enet:29418/openvpn refs/changes/23/2523/1

diff --git a/src/openvpn=
/buffer=2Ec b/src/openvpn/buffer=2Ec
index 2059f2a=2E=2E9b9d079 100644
--- =
a/src/openvpn/buffer=2Ec
+++ b/src/openvpn/buffer=2Ec
@@ -321,6 +321,13 @@
=
 gc_malloc(size_t size, bool clear, struct gc_arena *a)
 {
     void *ret;
=
+    /* Same limit as array_mult_safe()=2E Near SIZE_MAX, size + sizeof(str=
uct
+     * gc_entry) below would wrap to a small allocation that the memse=
t()
+     * then overruns=2E */
+    if (unlikely(size > ALLOC_SIZE_MAX))
+=
    {
+        buf_size_error(size);
+    }
     if (a)
     {
         str=
uct gc_entry *e;
@@ -345,6 +352,10 @@
 void *
 gc_realloc(void *ptr, size_t=
 size, struct gc_arena *a)
 {
+    if (unlikely(size > ALLOC_SIZE_MAX))
+  =
  {
+        buf_size_error(size);
+    }
     void *ret =3D realloc(ptr, s=
ize);
     check_malloc_return(ret);
     if (a)
diff --git a/src/openvpn/c=
irc_list=2Eh b/src/openvpn/circ_list=2Eh
index 76484ca=2E=2E74461f5 100644
=
--- a/src/openvpn/circ_list=2Eh
+++ b/src/openvpn/circ_list=2Eh
@@ -58,14 +=
58,16 @@
         (obj)->x_size =3D 0;   \
     }
 
-#define CIRC_LIST_ALLO=
C(dest, list_type, size)                                    \
-    {       =
                                                                      \
-  =
      const size_t so =3D sizeof(list_type) + sizeof((dest)->x_list[0]) * (=
size); \
-        (dest) =3D (list_type *)malloc(so);                      =
                   \
-        check_malloc_return(dest);                   =
                             \
-        memset((dest), 0, so);             =
                                       \
-        (dest)->x_cap =3D size;  =
                                                   \
-        (dest)->x_siz=
eof =3D so;                                                    \
+#define C=
IRC_LIST_ALLOC(dest, list_type, size)                         \
+    {     =
                                                             \
+        con=
st size_t so =3D                                              \
+          =
  array_mult_safe(sizeof((dest)->x_list[0]), (size_t)(size), \
+           =
                 sizeof(list_type));                        \
+        (des=
t) =3D (list_type *)malloc(so);                              \
+        che=
ck_malloc_return(dest);                                     \
+        mems=
et((dest), 0, so);                                         \
+        (dest=
)->x_cap =3D size;                                          \
+        (des=
t)->x_sizeof =3D so;                                         \
     }
 
 #d=
efine CIRC_LIST_FREE(dest) free(dest)
diff --git a/src/openvpn/options=2Ec =
b/src/openvpn/options=2Ec
index a0b6f72=2E=2E6f11753 100644
--- a/src/openv=
pn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -1393,7 +1393,7 @@
        =
 const int new_cap =3D l->capacity + 1;
         const size_t elem_size =3D=
 sizeof(*l->array);
 
-        l->array =3D gc_realloc(l->array, new_cap * =
elem_size, gc);
+        l->array =3D gc_realloc(l->array, array_mult_safe(=
(size_t)new_cap, elem_size, 0), gc);
         l->capacity =3D new_cap;
    =
 }
 
@@ -1423,7 +1423,9 @@
     if (l->len =3D=3D l->capacity)
     {
     =
    int capacity =3D l->capacity + CONNECTION_LIST_SIZE;
-        l->array =
=3D gc_realloc(l->array, capacity * sizeof(struct connection_entry *), &opt=
ions->gc);
+        l->array =3D gc_realloc(l->array,
+                    =
          array_mult_safe((size_t)capacity, sizeof(struct connection_entry =
*), 0),
+                              &options->gc);
         l->capacity =
=3D capacity;
     }
     ALLOC_OBJ_GC(e, struct connection_entry, &options=
->gc);
@@ -1450,7 +1452,9 @@
     if (l->len =3D=3D l->capacity)
     {
   =
      int capacity =3D l->capacity + CONNECTION_LIST_SIZE;
-        l->arra=
y =3D gc_realloc(l->array, capacity * sizeof(struct remote_entry *), &optio=
ns->gc);
+        l->array =3D gc_realloc(l->array,
+                      =
        array_mult_safe((size_t)capacity, sizeof(struct remote_entry *), 0)=
,
+                              &options->gc);
         l->capacity =3D ca=
pacity;
     }
     ALLOC_OBJ_GC(e, struct remote_entry, &options->gc);
dif=
f --git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec
index=
 c5c9ce7=2E=2Ec283eb0 100644
--- a/src/openvpn/probe_client=2Ec
+++ b/src/o=
penvpn/probe_client=2Ec
@@ -494,7 +494,8 @@
 probe_apply_order(struct conne=
ction_list *l, const struct probe_result *ranked,
                   struct=
 gc_arena *gc)
 {
-    struct connection_entry **reordered =3D gc_malloc(si=
zeof(*reordered) * (size_t)l->len, false, gc);
+    struct connection_entry=
 **reordered;
+    ALLOC_ARRAY_GC(reordered, struct connection_entry *, (si=
ze_t)l->len, gc);
     for (int i =3D 0; i < l->len; i++)
     {
         r=
eordered[i] =3D l->array[ranked[i]=2Eindex];
@@ -652,10 +653,14 @@
     }
 =

     struct gc_arena gc =3D gc_new();
-    struct probe_run run =3D { =2Es=
ocks =3D gc_malloc(sizeof(*run=2Esocks) * (size_t)l->len, true, &gc) };
-  =
  run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes) * (size_t)l->len, true, =
&gc);
-    struct probe **probe_of =3D gc_malloc(sizeof(*probe_of) * (size_=
t)l->len, true, &gc);
-    struct probe_result *results =3D gc_malloc(sizeo=
f(*results) * (size_t)l->len, true, &gc);
+    const size_t n =3D (size_t)l=
->len;
+    struct probe_run run =3D { =2Esocks =3D NULL };
+    ALLOC_ARRA=
Y_CLEAR_GC(run=2Esocks, struct probe_socket, n, &gc);
+    ALLOC_ARRAY_CLEA=
R_GC(run=2Eprobes, struct probe, n, &gc);
+    struct probe **probe_of;
+  =
  ALLOC_ARRAY_CLEAR_GC(probe_of, struct probe *, n, &gc);
+    struct probe=
_result *results;
+    ALLOC_ARRAY_CLEAR_GC(results, struct probe_result, n=
, &gc);
 
     /* Resolve every remote first, so only the probe sockets in =
use get opened=2E */
     for (int i =3D 0; i < l->len; i++)
diff --git a/t=
ests/unit_tests/openvpn/test_buffer=2Ec b/tests/unit_tests/openvpn/test_buf=
fer=2Ec
index 14f5d1d=2E=2Ebc23032 100644
--- a/tests/unit_tests/openvpn/te=
st_buffer=2Ec
+++ b/tests/unit_tests/openvpn/test_buffer=2Ec
@@ -344,6 +344=
,25 @@
 }
 
 static void
+test_buffer_gc_malloc_limit(void **state)
+{
+   =
 struct gc_arena gc =3D gc_new();
+
+    /* Within the limit, as the larges=
t allocations in OpenVPN are */
+    void *p =3D gc_malloc(BUF_SIZE_MAX, tr=
ue, &gc);
+    assert_non_null(p);
+
+/* NOTE: expect_assert_failure does n=
ot seem to work with MSVC */
+#ifndef _MSC_VER
+    /* Would wrap size + si=
zeof(struct gc_entry) to a few bytes */
+    expect_assert_failure(gc_mallo=
c(SIZE_MAX - 1, false, &gc));
+    expect_assert_failure(gc_malloc((size_t)=
ALLOC_SIZE_MAX + 1, false, &gc));
+#endif
+
+    gc_free(&gc);
+}
+
+static=
 void
 test_character_class(void **state)
 {
     char buf[256];
@@ -679,6 =
+698,7 @@
         cmocka_unit_test(test_buffer_free_gc_one),
         cmoc=
ka_unit_test(test_buffer_free_gc_two),
         cmocka_unit_test(test_buffe=
r_gc_realloc),
+        cmocka_unit_test(test_buffer_gc_malloc_limit),
    =
     cmocka_unit_test(test_character_class),
         cmocka_unit_test(test=
_character_string_mod_buf),
         cmocka_unit_test(test_snprintf),

-- 
=
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2523?usp=3Demail
=
To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eop=
envpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Proj=
ect: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: If7c43f55a8eafceacbad7=
9e7b073b30624a46afe
Gerrit-Change-Number: 2523
Gerrit-PatchSet: 1
Gerrit-Ow=
ner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-=
openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esour=
ceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--/c992emrilk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2523?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">buffer: keep gc_malloc() and gc_realloc() within ALLOC_SIZE_MAX<b=
r><br>With an arena, gc_malloc() allocates size + sizeof(struct gc_entry)=
=2E<br>A size close to SIZE_MAX wraps that sum to a few bytes, and gc_mallo=
c()<br>then stores the list pointer and, if asked to clear, size zero bytes=
<br>into it=2E gc_malloc(SIZE_MAX - 1, true, &amp;gc) gets a 6-byte block a=
nd<br>AddressSanitizer reports a heap-buffer-overflow on the e-&gt;next sto=
re<br>(3 runs of 3)=2E gc_realloc() passes any size on to realloc()=2E<br><=
br>array_mult_safe() already keeps array allocations below ALLOC_SIZE_MAX,<=
br>but a few callers multiply the size themselves and bypass it:<br>alloc_l=
ocal_entry(), alloc_connection_entry(), alloc_remote_entry(),<br>CIRC_LIST_=
ALLOC() (the packet-id replay window), probe_apply_order()<br>and client_pr=
obe_and_order_remotes()=2E<br><br>Check the size in gc_malloc() and gc_real=
loc() against ALLOC_SIZE_MAX<br>and fail with buf_size_error(), as alloc_bu=
f() does, and route the<br>open-coded multiplications through array_mult_sa=
fe() and<br>ALLOC_ARRAY_GC()/ALLOC_ARRAY_CLEAR_GC()=2E No caller passes suc=
h a size<br>today; this makes the allocator fail closed instead of relying =
on that=2E<br><br>The new test_buffer_gc_malloc_limit fails without the cha=
nge: the<br>SIZE_MAX - 1 allocation returns instead of hitting the fatal er=
ror=2E<br><br>Change-Id: If7c43f55a8eafceacbad79e7b073b30624a46afe<br>Signe=
d-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>Assisted-by: Claude Co=
de:claude-opus-5-5<br>---<br>M src/openvpn/buffer=2Ec<br>M src/openvpn/circ=
_list=2Eh<br>M src/openvpn/options=2Ec<br>M src/openvpn/probe_client=2Ec<br=
>M tests/unit_tests/openvpn/test_buffer=2Ec<br>5 files changed, 58 insertio=
ns(+), 16 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fam=
ily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eo=
penvpn=2Enet:29418/openvpn refs/changes/23/2523/1</pre><pre style=3D"font-f=
amily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/=
openvpn/buffer=2Ec b/src/openvpn/buffer=2Ec</span><br><span>index 2059f2a=
=2E=2E9b9d079 100644</span><br><span>--- a/src/openvpn/buffer=2Ec</span><br=
><span>+++ b/src/openvpn/buffer=2Ec</span><br><span>@@ -321,6 +321,13 @@</s=
pan><br><span> gc_malloc(size_t size, bool clear, struct gc_arena *a)</span=
><br><span> {</span><br><span>     void *ret;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    /* Same limit as array_mult_safe()=2E Near SI=
ZE_MAX, size + sizeof(struct</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+     * gc_entry) below would wrap to a small allocation that the m=
emset()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * then =
overruns=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
f (unlikely(size &gt; ALLOC_SIZE_MAX))</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        buf_size_error(size);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    }</span><br><span>     if (a)</span><br><span>     {</sp=
an><br><span>         struct gc_entry *e;</span><br><span>@@ -345,6 +352,10=
 @@</span><br><span> void *</span><br><span> gc_realloc(void *ptr, size_t s=
ize, struct gc_arena *a)</span><br><span> {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (unlikely(size &gt; ALLOC_SIZE_MAX))</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        buf_size_error(size);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span>     void=
 *ret =3D realloc(ptr, size);</span><br><span>     check_malloc_return(ret)=
;</span><br><span>     if (a)</span><br><span>diff --git a/src/openvpn/circ=
_list=2Eh b/src/openvpn/circ_list=2Eh</span><br><span>index 76484ca=2E=2E74=
461f5 100644</span><br><span>--- a/src/openvpn/circ_list=2Eh</span><br><spa=
n>+++ b/src/openvpn/circ_list=2Eh</span><br><span>@@ -58,14 +58,16 @@</span=
><br><span>         (obj)-&gt;x_size =3D 0;   \</span><br><span>     }</spa=
n><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define =
CIRC_LIST_ALLOC(dest, list_type, size)                                    \=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {                =
                                                             \</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        const size_t so =3D sizeof=
(list_type) + sizeof((dest)-&gt;x_list[0]) * (size); \</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        (dest) =3D (list_type *)malloc(so)=
;                                         \</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        check_malloc_return(dest);                   =
                             \</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        memset((dest), 0, so);                                    =
                \</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    (dest)-&gt;x_cap =3D size;                                             =
        \</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        (des=
t)-&gt;x_sizeof =3D so;                                                    =
\</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define CIRC_LIST_=
ALLOC(dest, list_type, size)                         \</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    {                                   =
                               \</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        const size_t so =3D                                   =
           \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     array_mult_safe(sizeof((dest)-&gt;x_list[0]), (size_t)(size), \</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                          =
  sizeof(list_type));                        \</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        (dest) =3D (list_type *)malloc(so);     =
                         \</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        check_malloc_return(dest);                                  =
   \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        memset(=
(dest), 0, so);                                         \</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        (dest)-&gt;x_cap =3D size;   =
                                       \</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        (dest)-&gt;x_sizeof =3D so;                   =
                      \</span><br><span>     }</span><br><span> </span><br>=
<span> #define CIRC_LIST_FREE(dest) free(dest)</span><br><span>diff --git a=
/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>index a0=
b6f72=2E=2E6f11753 100644</span><br><span>--- a/src/openvpn/options=2Ec</sp=
an><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -1393,7 +1393=
,7 @@</span><br><span>         const int new_cap =3D l-&gt;capacity + 1;</s=
pan><br><span>         const size_t elem_size =3D sizeof(*l-&gt;array);</sp=
an><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
 l-&gt;array =3D gc_realloc(l-&gt;array, new_cap * elem_size, gc);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        l-&gt;array =3D gc_r=
ealloc(l-&gt;array, array_mult_safe((size_t)new_cap, elem_size, 0), gc);</s=
pan><br><span>         l-&gt;capacity =3D new_cap;</span><br><span>     }</=
span><br><span> </span><br><span>@@ -1423,7 +1423,9 @@</span><br><span>    =
 if (l-&gt;len =3D=3D l-&gt;capacity)</span><br><span>     {</span><br><spa=
n>         int capacity =3D l-&gt;capacity + CONNECTION_LIST_SIZE;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        l-&gt;array =3D gc_rea=
lloc(l-&gt;array, capacity * sizeof(struct connection_entry *), &amp;option=
s-&gt;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        l=
-&gt;array =3D gc_realloc(l-&gt;array,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                              array_mult_safe((size_t)ca=
pacity, sizeof(struct connection_entry *), 0),</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                              &amp;options-&gt;g=
c);</span><br><span>         l-&gt;capacity =3D capacity;</span><br><span> =
    }</span><br><span>     ALLOC_OBJ_GC(e, struct connection_entry, &amp;op=
tions-&gt;gc);</span><br><span>@@ -1450,7 +1452,9 @@</span><br><span>     i=
f (l-&gt;len =3D=3D l-&gt;capacity)</span><br><span>     {</span><br><span>=
         int capacity =3D l-&gt;capacity + CONNECTION_LIST_SIZE;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        l-&gt;array =3D gc_reall=
oc(l-&gt;array, capacity * sizeof(struct remote_entry *), &amp;options-&gt;=
gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        l-&gt;a=
rray =3D gc_realloc(l-&gt;array,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                              array_mult_safe((size_t)capacity=
, sizeof(struct remote_entry *), 0),</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                              &amp;options-&gt;gc);</span>=
<br><span>         l-&gt;capacity =3D capacity;</span><br><span>     }</spa=
n><br><span>     ALLOC_OBJ_GC(e, struct remote_entry, &amp;options-&gt;gc);=
</span><br><span>diff --git a/src/openvpn/probe_client=2Ec b/src/openvpn/pr=
obe_client=2Ec</span><br><span>index c5c9ce7=2E=2Ec283eb0 100644</span><br>=
<span>--- a/src/openvpn/probe_client=2Ec</span><br><span>+++ b/src/openvpn/=
probe_client=2Ec</span><br><span>@@ -494,7 +494,8 @@</span><br><span> probe=
_apply_order(struct connection_list *l, const struct probe_result *ranked,<=
/span><br><span>                   struct gc_arena *gc)</span><br><span> {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct connection_=
entry **reordered =3D gc_malloc(sizeof(*reordered) * (size_t)l-&gt;len, fal=
se, gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
connection_entry **reordered;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    ALLOC_ARRAY_GC(reordered, struct connection_entry *, (size_t)=
l-&gt;len, gc);</span><br><span>     for (int i =3D 0; i &lt; l-&gt;len; i+=
+)</span><br><span>     {</span><br><span>         reordered[i] =3D l-&gt;a=
rray[ranked[i]=2Eindex];</span><br><span>@@ -652,10 +653,14 @@</span><br><s=
pan>     }</span><br><span> </span><br><span>     struct gc_arena gc =3D gc=
_new();</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct pro=
be_run run =3D { =2Esocks =3D gc_malloc(sizeof(*run=2Esocks) * (size_t)l-&g=
t;len, true, &amp;gc) };</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes) * (size_t)l-&gt;len=
, true, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
struct probe **probe_of =3D gc_malloc(sizeof(*probe_of) * (size_t)l-&gt;len=
, true, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
struct probe_result *results =3D gc_malloc(sizeof(*results) * (size_t)l-&gt=
;len, true, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    const size_t n =3D (size_t)l-&gt;len;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    struct probe_run run =3D { =2Esocks =3D NULL };=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLE=
AR_GC(run=2Esocks, struct probe_socket, n, &amp;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR_GC(run=2Eprobes, st=
ruct probe, n, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    struct probe **probe_of;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    ALLOC_ARRAY_CLEAR_GC(probe_of, struct probe *, n, &amp;gc=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_=
result *results;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 ALLOC_ARRAY_CLEAR_GC(results, struct probe_result, n, &amp;gc);</span><br>=
<span> </span><br><span>     /* Resolve every remote first, so only the pro=
be sockets in use get opened=2E */</span><br><span>     for (int i =3D 0; i=
 &lt; l-&gt;len; i++)</span><br><span>diff --git a/tests/unit_tests/openvpn=
/test_buffer=2Ec b/tests/unit_tests/openvpn/test_buffer=2Ec</span><br><span=
>index 14f5d1d=2E=2Ebc23032 100644</span><br><span>--- a/tests/unit_tests/o=
penvpn/test_buffer=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_=
buffer=2Ec</span><br><span>@@ -344,6 +344,25 @@</span><br><span> }</span><b=
r><span> </span><br><span> static void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+test_buffer_gc_malloc_limit(void **state)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* Within the limit, as the largest allocations in=
 OpenVPN are */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
void *p =3D gc_malloc(BUF_SIZE_MAX, true, &amp;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(p);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+/* NOTE: expect_assert_failure does not seem to work wit=
h MSVC */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef _M=
SC_VER</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Would =
wrap size + sizeof(struct gc_entry) to a few bytes */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    expect_assert_failure(gc_malloc(SIZE_=
MAX - 1, false, &amp;gc));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    expect_assert_failure(gc_malloc((size_t)ALLOC_SIZE_MAX + 1, fals=
e, &amp;gc));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+static void</span><br><span> test_character_class(void **state)</span><br=
><span> {</span><br><span>     char buf[256];</span><br><span>@@ -679,6 +69=
8,7 @@</span><br><span>         cmocka_unit_test(test_buffer_free_gc_one),<=
/span><br><span>         cmocka_unit_test(test_buffer_free_gc_two),</span><=
br><span>         cmocka_unit_test(test_buffer_gc_realloc),</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_buffe=
r_gc_malloc_limit),</span><br><span>         cmocka_unit_test(test_characte=
r_class),</span><br><span>         cmocka_unit_test(test_character_string_m=
od_buf),</span><br><span>         cmocka_unit_test(test_snprintf),</span><b=
r></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2523?usp=3Demail">change 2523</a>=2E To unsubscribe, or for help writi=
ng mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eo=
rg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sche=
ma=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2523?usp=3Demail"/><meta itemprop=3D"name" content=3D"V=
iew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType:=
 newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </di=
v>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"=
display:none"> Gerrit-Change-Id: If7c43f55a8eafceacbad79e7b073b30624a46afe =
</div>
<div style=3D"display:none"> Gerrit-Change-Number: 2523 </div>
<div =
style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:non=
e"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--/c992emrilk=--


--===============5840620975225345359==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5840620975225345359==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5840620975225345359==--

