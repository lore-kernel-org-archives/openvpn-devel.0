Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B831606A330
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 03:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WvxApMEk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aJK9xuFE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cTLTNwH4;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OlfB5eBp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rtXMz3bGa2DjkpFFXMW/4cUAHdhY/3rhhvSoO1mpRYY=; b=WvxApMEkWTW8LRNyppQY41De3m
	SofnCV3kVPIu2tzIo7/jlHYBVAsoVWGv+jmzmGZmCsEa+TqHYDv4HdKgM/71/FhZqqQZe7vE3fFmn
	0xjmCXS7wN4qPQInWbCkplmv2k9ZT7pLaU4sI6o486PrveHRGzbeNiQWqHAd1NpNMhBs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZJg3-000000003Uc-1Q0b;
	Fri, 04 Dec 2026 03:09:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZJg1-000000003UK-0RDT
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 03:09:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0MkzL8za6xv3gGoeouCMqs4ASyx9k5Py6V9QwivlGIU=; b=aJK9xuFEa//kHPPfHOK+N6dOM7
 EIdEkISDPpwErHlf/MZWYnJ4eIl9OW6pDV9QqpsTWJlG5SmFiWmganyL3uI9cFPI4W/+Ok9GWBU9X
 LS0h+/uzXtzDwCmCRJGo6yrZitbcHYp7sr+/CK7Y4HOLPZ2C3j4bqA4fCxrC0KO91fDc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0MkzL8za6xv3gGoeouCMqs4ASyx9k5Py6V9QwivlGIU=; b=cTLTNwH4uXnemqq0eRIzTU8dx9
 oAMrHKCWAUBh2uvUu55RGnZ07uFLpauQtzO9Zed6WVMrMPC9p2vGlu5hWQV8kKj87u0kwzSnYoZED
 ziiZzMJKuLddXaq8yOPyCEmYpolPqChD88h5ve//rcxxwQ1I0xzzjafkq1yBpe5RNjxU=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZJfz-000000001CT-1R2Y for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 03:09:37 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so2672345e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 19:09:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796353769; x=1796958569; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0MkzL8za6xv3gGoeouCMqs4ASyx9k5Py6V9QwivlGIU=;
 b=OlfB5eBph9y6OSHvA3SYxrOQetzEVJPplTViXLwZSVsugvQ8H74iarlCcQMEjcjK36
 z22He/aIsZoYRVRVMOlwvWwhlYVQCq/LALT0gF9ANYkKHyr29rPKAbH/eODdYksHGcRU
 lzyGUdUzIQvUa5yqd9ZObzWnXHeLjc2tFgryiTEYiWYu1wm9TyfvLbs3uyJJaP4gjgBx
 qia2CLXrqtRkM4aivy4I1DMYpdAJfS0CQZZG5VZDWdi+3HgjkRRtyzXC3s3wq8JZXlkS
 0zNE2rkL8Osv6SUlIDTisryL9f0zSKUEpEE7BFHybdYRhQTMbefn2Egat70N2CQQO55v
 BmBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796353769; x=1796958569;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=0MkzL8za6xv3gGoeouCMqs4ASyx9k5Py6V9QwivlGIU=;
 b=0/xgG3YFZ4eitjqugcBMaBLe+nEAdqlvwhOzhhjvvto5mk3RZXAU/amcUsqdUSfVtj
 +OapIF0Dy8419wunUIAfhq7i1GX/rLBUUsO7LOrTLiRaWW+YY5kLbTc+24Y2j88kRt3G
 IC/21O/a+KAv9DFADwneyVxlHsRMETQAwt+7C4zQEuFuuQrqEibqKbhqd8tX83kZHXZY
 MtI22QJP1TaKKW72+XAxCmW2mRsTNVpvqZ+LnM7e/a2xonBaeWK/ORVQqhc/RIQkSR+k
 IlHSJYPszddzp44XjVCuzqJwJNs05ArW5aysJxah1wT9bn111Zc10YcOvXdkvh8d6e6Y
 h/kQ==
X-Gm-Message-State: APuU4Z+fqJLUtvNXi37qwn5XVMZ4OAUC9hZB9BDd/Dvvyr7buCeMIE36
 Us2g/SOXNwbuHnPEVU1Bkzp4JvBxga5zsbxtoDSXPTQLhfW2HeznQfExvQZ9hMwqeayVvAwDvA4
 4RqiX/Y1YgpgjsUcwBLGaSjWQ1QJ2Fd/gQaCfRtE/GDZMeZzwggh1lu6OwPoW6Slptmkt
X-Gm-Gg: AZFdTZeUnY5QJkv0R1nDKpgfZWJSOzQ7U1xMg3R2pz+tDjyikMYYnWT1UxC6BkG8W2v
 bP5xWzc+svp6IsnvWQGBKv90zfJHTIb0FFgxl7yU0hxmLPJKY1t05/oi3I2izo8Q3JMSIdXTSo8
 AkTywS3Ng3cb2wglxY5S/mFoBQY4gILs6m6vaCsVubr1nkcfCN0hRa0MTSvbrUAoSZgspCXiv2E
 fDMp7f2JXXGWp+62Fs1CVFIouS60RJJnZIbTC2YhBMwkdNAuotYzPy9LV/tPpTN+oMBREZlr5tS
 n9fCZSeFVZTe1Uz9oAHvLCrppayUgXOs+UMn67Ik0ynqiaW60+xLPQYhggA1z3DyU9eKC/FQ9Nv
 0PJXy/NK+uFAwRa98bRsF3ZYpUTUe9np1FGh8TeR/0tOZQfeuoaOSnlVplZYfxSpZ1TwYoi1tHN
 MVQu7y1M0SnQrGyyZvQjet5m16LEFg6r9u7hP7kJIR0ZDbPqf6afMWDvWjP3o3zpKXi1D37/IzK
 NqNF0lcOeDscxctaOIbMCGoNq5+oFsSDZ6brFVOa685yS+T9XlhdGSAfMsD5lbVGqrPvSqW4e8S
 2jRZVVJVqMgaIsM2LXxcNr3cRMLQcvoFmDHw7CLBdmZfiVBVdhpWPRAp24E98W8tmFC/GdcDz4k
 iCBt4O58hwlke9kC3IIny3kTZc3RKoLiITvij3BhEFQvm0wGPXYNXlYlCDnXQu4C4gZS9ThxnDM
 8K2Llbuk/Li5fkYg==
X-Received: by 2002:a05:600c:4692:b0:4a1:825a:56fd with SMTP id
 5b1f17b1804b1-4bbeb8f783dmr8921915e9.32.1796353768598; 
 Thu, 03 Dec 2026 19:09:28 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2ac245sm18800875e9.13.2026.12.03.19.09.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 19:09:28 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 03:09:20 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ie755169bb32da856e941a214f43fbb243b768d75
X-Gerrit-Change-Number: 2051
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2051?usp=email>
X-Gerrit-Commit: 885c829cd785ea5a03bfeec50f7e4541d6da8b07
In-Reply-To: <gerrit.1793094393000.Ie755169bb32da856e941a214f43fbb243b768d75@gerrit.openvpn.net>
References: <gerrit.1793094393000.Ie755169bb32da856e941a214f43fbb243b768d75@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzMDk0MzkzMDAwLkllNzU1MTY5YmIzMmRhODU2ZTk0MWEyMTRmNDNmYmIyNDNiNzY4ZDc1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <eb86c0ae57ac11b633e07baea6343326e68c6043-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZJfz-000000001CT-1R2Y
Subject: [Openvpn-devel] [M] Change in openvpn[master]: multi: drop
 MPP_CLOSE_ON_SIGNAL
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
Content-Type: multipart/mixed; boundary="===============4552251409961275644=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4552251409961275644==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="YZdf0Yt2YpQ="; charset=UTF-8

--YZdf0Yt2YpQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gianmarco De Gregori=2E=


Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like you to reexamine a c=
hange=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2051?=
usp=3Demail

to look at the new patch set (#4)=2E

The change is no longer =
submittable: checks~ChecksSubmitRule is unsatisfied now=2E


Change subject=
: multi: drop MPP_CLOSE_ON_SIGNAL
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

multi: drop MPP_CLOSE_ON_SIGNAL

The UDP path, the l=
ast user of MPP_CLOSE_ON_SIGNAL, now goes through
multi_io_action(), which =
closes the signalled instance itself=2E Without
the flag multi_process_post=
() always returns true, and the functions
that only passed its result along=
 return a value nobody reads=2E

Drop the flag and make multi_process_post(=
), the incoming and timeout
processing functions and the static write funct=
ions of multi_io=2Ec
return void=2E The check of the multi_process_post() r=
esult in
multi_create_instance() could never fail and goes away as well=2E
=

Change-Id: Ie755169bb32da856e941a214f43fbb243b768d75
Signed-off-by: Gianma=
rco De Gregori <gianmarco@mandelbit=2Ecom>
---
M src/openvpn/multi=2Ec
M sr=
c/openvpn/multi=2Eh
M src/openvpn/multi_io=2Ec
3 files changed, 26 insertio=
ns(+), 74 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/open=
vpn refs/changes/51/2051/4

diff --git a/src/openvpn/multi=2Ec b/src/openvp=
n/multi=2Ec
index 3cf1ab4=2E=2E86c25a5 100644
--- a/src/openvpn/multi=2Ec
+=
++ b/src/openvpn/multi=2Ec
@@ -847,11 +847,7 @@
     mi->inotify_watch =3D =
-1;
 #endif
 
-    if (!multi_process_post(m, mi, MPP_PRE_SELECT))
-    {
-=
        msg(D_MULTI_ERRORS, "MULTI: signal occurred during client instance =
initialization");
-        goto err;
-    }
+    multi_process_post(m, mi, =
MPP_PRE_SELECT);
 
     mi->ev_arg=2Etype =3D EVENT_ARG_MULTI_INSTANCE;
   =
  mi->ev_arg=2Eu=2Emi =3D mi;
@@ -3068,14 +3064,10 @@
  * Figure instance-s=
pecific timers, convert
  * earliest to absolute time in mi->wakeup,
  * ca=
ll scheduler with our future wakeup time=2E
- *
- * Also close context on s=
ignal=2E
  */
-bool
+void
 multi_process_post(struct multi_context *m, stru=
ct multi_instance *mi, const unsigned int flags)
 {
-    bool ret =3D true;=

-
     if (!IS_SIG(&mi->context)
         && ((flags & MPP_PRE_SELECT)))
 =
    {
@@ -3133,16 +3125,8 @@
         }
     }
 
-    if (IS_SIG(&mi->conte=
xt))
-    {
-        if (flags & MPP_CLOSE_ON_SIGNAL)
-        {
-         =
   multi_close_instance_on_signal(m, mi);
-            ret =3D false;
-    =
    }
-    }
 #ifdef MULTI_DEBUG_EVENT_LOOP
-    else
+    if (!IS_SIG(&mi-=
>context))
     {
         printf("POST %s[%d] to=3D%d lo=3D%d/%d w=3D%" PR=
Ii64 "/%ld\n", id(mi), (int)ANY_OUT(&mi->context),
                mi->cont=
ext=2Ec2=2Eto_tun=2Elen, mi->context=2Ec2=2Eto_link=2Elen,
@@ -3155,8 +3139=
,6 @@
     {
         *m->mpp_touched =3D mi;
     }
-
-    return ret;
 }
=
 
 /**
@@ -3589,13 +3571,12 @@
  * Process packets in the TCP/UDP socket ->=
 TUN/TAP interface direction,
  * i=2Ee=2E client -> server direction=2E
  =
*/
-bool
+void
 multi_process_incoming_link(struct multi_context *m, struct=
 multi_instance *instance,
                             const unsigned int =
mpp_flags, struct link_socket *sock)
 {
     struct multi_instance *mi =3D =
instance;
     struct context *c;
-    bool ret =3D true;
     bool floated=
 =3D false;
 
     if (!mi)
@@ -3608,7 +3589,7 @@
 
     if (!mi)
     {
- =
       return true;
+        return;
     }
     set_prefix(mi);
 
@@ -3633=
,22 +3614,18 @@
     }
 
     /* postprocess and set wakeup */
-    ret =3D=
 multi_process_post(m, mi, mpp_flags);
+    multi_process_post(m, mi, mpp_f=
lags);
 
     clear_prefix();
-
-    return ret;
 }
 
 /*
  * Process packe=
ts in the TUN/TAP interface -> TCP/UDP socket direction,
  * i=2Ee=2E serve=
r -> client direction=2E
  */
-bool
+void
 multi_process_incoming_tun(struc=
t multi_context *m, const unsigned int mpp_flags)
 {
-    bool ret =3D true=
;
-
     if (BLEN(&m->top=2Ec2=2Ebuf) > 0)
     {
         unsigned int mro=
ute_flags;
@@ -3665,7 +3642,7 @@
             vid =3D vlan_decapsulate(&m->=
top, &m->top=2Ec2=2Ebuf);
             if (vid < 0)
             {
-       =
         return false;
+                return;
             }
         }
 =

@@ -3716,14 +3693,13 @@
                     process_incoming_tun(c, c->c2=
=2Elink_sockets[0]);
 
                     /* postprocess and set wakeup *=
/
-                    ret =3D multi_process_post(m, mi, mpp_flags);
+     =
               multi_process_post(m, mi, mpp_flags);
 
                    =
 clear_prefix();
                 }
             }
         }
     }
-    r=
eturn ret;
 }
 
 /*
@@ -3780,11 +3756,9 @@
  * Called when an I/O wait time=
s out=2E  Usually means that a particular
  * client instance object needs =
timer-based service=2E
  */
-bool
+void
 multi_process_timeout(struct multi=
_context *m, const unsigned int mpp_flags)
 {
-    bool ret =3D true;
-
 #i=
fdef MULTI_DEBUG_EVENT_LOOP
     printf("%s -> TIMEOUT\n", id(m->earliest_w=
akeup));
 #endif
@@ -3801,12 +3775,11 @@
         else
         {
         =
    set_prefix(m->earliest_wakeup);
-            ret =3D multi_process_post=
(m, m->earliest_wakeup, mpp_flags);
+            multi_process_post(m, m->e=
arliest_wakeup, mpp_flags);
             clear_prefix();
         }
       =
  m->earliest_wakeup =3D NULL;
     }
-    return ret;
 }
 
 /*
diff --git =
a/src/openvpn/multi=2Eh b/src/openvpn/multi=2Eh
index 305208a=2E=2E9d0fa85 =
100644
--- a/src/openvpn/multi=2Eh
+++ b/src/openvpn/multi=2Eh
@@ -284,11 +=
284,10 @@
 
 void multi_close_instance(struct multi_context *m, struct mult=
i_instance *mi, bool shutdown);
 
-bool multi_process_timeout(struct multi_=
context *m, const unsigned int mpp_flags);
+void multi_process_timeout(stru=
ct multi_context *m, const unsigned int mpp_flags);
 
-#define MPP_PRE_SELE=
CT      (1 << 0)
-#define MPP_CLOSE_ON_SIGNAL (1 << 1)
-#define MPP_RECORD_=
TOUCH    (1 << 2)
+#define MPP_PRE_SELECT   (1 << 0)
+#define MPP_RECORD_TO=
UCH (1 << 2)
 
 
 /********************************************************=
******************/
@@ -307,13 +306,8 @@
  * @param mi           - The \c m=
ulti_instance of the VPN tunnel to be
  *                       postprocess=
ed=2E
  * @param flags        - Fast I/O optimization flags=2E
- *
- * @ret=
urn
- *  - True, if the VPN tunnel instance \a mi was not closed due to a
-=
 *    signal during processing=2E
- *  - False, if the VPN tunnel instance =
\a mi was closed=2E
  */
-bool multi_process_post(struct multi_context *m, =
struct multi_instance *mi,
+void multi_process_post(struct multi_context *m=
, struct multi_instance *mi,
                         const unsigned int fl=
ags);
 
 /**
@@ -347,7 +341,7 @@
  * @param mpp_flags    - Fast I/O optimiz=
ation flags=2E
  * @param sock         - Socket where the packet was receiv=
ed=2E
  */
-bool multi_process_incoming_link(struct multi_context *m, struc=
t multi_instance *instance,
+void multi_process_incoming_link(struct multi_=
context *m, struct multi_instance *instance,
                              =
    const unsigned int mpp_flags, struct link_socket *sock);
 
 
@@ -366,7 =
+360,7 @@
  * @param m            - The single \c multi_context structure=
=2E
  * @param mpp_flags    - Fast I/O optimization flags=2E
  */
-bool mul=
ti_process_incoming_tun(struct multi_context *m, const unsigned int mpp_fla=
gs);
+void multi_process_incoming_tun(struct multi_context *m, const unsign=
ed int mpp_flags);
 
 
 struct multi_instance *multi_get_queue(struct mbuf_=
set *ms);
diff --git a/src/openvpn/multi_io=2Ec b/src/openvpn/multi_io=2Ec
=
index 656c2f8=2E=2E41b79b0 100644
--- a/src/openvpn/multi_io=2Ec
+++ b/src/=
openvpn/multi_io=2Ec
@@ -277,26 +277,18 @@
  * @param m            - The si=
ngle \c multi_context structure=2E
  * @param mi           - The \c multi_i=
nstance with the packet to send=2E
  * @param mpp_flags    - Fast I/O optim=
ization flags=2E
- *
- * @return
- *  - True, if the \c multi_instance asso=
ciated with the packet sent was
- *    not closed due to a signal during pr=
ocessing=2E
- *  - Falls, if the \c multi_instance was closed=2E
  */
-stat=
ic bool
+static void
 multi_io_write_tun(struct multi_context *m, struct mu=
lti_instance *mi, const unsigned int mpp_flags)
 {
-    bool ret =3D true;
=
-
 #ifdef MULTI_DEBUG_EVENT_LOOP
     printf("%s -> TUN len=3D%d\n", id(mi)=
, mi->context=2Ec2=2Eto_tun=2Elen);
 #endif
     set_prefix(mi);
     vlan_=
process_outgoing_tun(m, mi);
     process_outgoing_tun(&mi->context, mi->co=
ntext=2Ec2=2Elink_sockets[0]);
-    ret =3D multi_process_post(m, mi, mpp_f=
lags);
+    multi_process_post(m, mi, mpp_flags);
     clear_prefix();
-   =
 return ret;
 }
 
 /*
@@ -316,23 +308,20 @@
     clear_prefix();
 }
 
-stat=
ic bool
+static void
 multi_io_send_link(struct multi_context *m, struct mu=
lti_instance *mi, const unsigned int mpp_flags)
 {
-    bool ret =3D true;
=
     set_prefix(mi);
     process_outgoing_link(&mi->context, mi->context=
=2Ec2=2Elink_sockets[0]);
-    ret =3D multi_process_post(m, mi, mpp_flags)=
;
+    multi_process_post(m, mi, mpp_flags);
     clear_prefix();
-    retu=
rn ret;
 }
 
-static bool
+static void
 multi_io_write_link_deferred(struct=
 multi_context *m, struct multi_instance *mi,
                             =
 const unsigned int mpp_flags)
 {
     struct mbuf_item item;
-    bool ret=
 =3D true;
     ASSERT(mi);
 
     /* extract from queue */
@@ -342,18 +331=
,15 @@
 
         ASSERT(mi =3D=3D item=2Einstance);
         mi->context=
=2Ec2=2Eto_link =3D item=2Ebuffer->buf;
-        ret =3D multi_io_send_link=
(m, mi, mpp_flags);
+        multi_io_send_link(m, mi, mpp_flags);
        =
 mbuf_free_buf(item=2Ebuffer);
     }
-    return ret;
 }
 
-static bool
+s=
tatic void
 multi_io_write_link(struct multi_context *m, struct multi_insta=
nce *mi, bool defer,
                     const unsigned int mpp_flags)
 {
=
-    bool ret =3D true;
-
     if (mi && LINK_OUT(&mi->context))
     {
   =
      if ((defer && !proto_is_dgram(mi->context=2Ec2=2Elink_sockets[0]->inf=
o=2Eproto))
@@ -373,16 +359,15 @@
                 mbuf_add_item(mi->tcp_li=
nk_out_deferred, &item);
                 mbuf_free_buf(mb);
              =
   buf_reset(buf);
-                ret =3D multi_process_post(m, mi, mpp_f=
lags);
+                multi_process_post(m, mi, mpp_flags);
             =
    clear_prefix();
             }
         }
         else
         {
-   =
         ret =3D multi_io_send_link(m, mi, mpp_flags);
+            multi_i=
o_send_link(m, mi, mpp_flags);
         }
     }
-    return ret;
 }
 
 sta=
tic struct multi_instance *

-- 
To view, visit https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2051?usp=3Demail
To unsubscribe, or for help writing mail f=
ilters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-M=
essageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerri=
t-Change-Id: Ie755169bb32da856e941a214f43fbb243b768d75
Gerrit-Change-Number=
: 2051
Gerrit-PatchSet: 4
Gerrit-Owner: Gianmarco De Gregori <gianmarco@man=
delbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gianmarco De Gregori=
 <gianmarco@mandelbit=2Ecom>

--YZdf0Yt2YpQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gianmarco De Gregori=2E </p>
<p>Gianmar=
co De Gregori <strong>uploaded patch set #4</strong> to this change=2E</p><=
p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2051?usp=3Demail">V=
iew Change</a></p><p>The change is no longer submittable: checks~ChecksSubm=
itRule is unsatisfied now=2E</p><pre class=3D"blocks" style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;">multi: drop MPP_CLOSE_ON_SIGN=
AL<br><br>The UDP path, the last user of MPP_CLOSE_ON_SIGNAL, now goes thro=
ugh<br>multi_io_action(), which closes the signalled instance itself=2E Wit=
hout<br>the flag multi_process_post() always returns true, and the function=
s<br>that only passed its result along return a value nobody reads=2E<br><b=
r>Drop the flag and make multi_process_post(), the incoming and timeout<br>=
processing functions and the static write functions of multi_io=2Ec<br>retu=
rn void=2E The check of the multi_process_post() result in<br>multi_create_=
instance() could never fail and goes away as well=2E<br><br>Change-Id: Ie75=
5169bb32da856e941a214f43fbb243b768d75<br>Signed-off-by: Gianmarco De Gregor=
i &lt;gianmarco@mandelbit=2Ecom&gt;<br>---<br>M src/openvpn/multi=2Ec<br>M =
src/openvpn/multi=2Eh<br>M src/openvpn/multi_io=2Ec<br>3 files changed, 26 =
insertions(+), 74 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"=
font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://ge=
rrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/51/2051/4</pre><pre style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --=
git a/src/openvpn/multi=2Ec b/src/openvpn/multi=2Ec</span><br><span>index 3=
cf1ab4=2E=2E86c25a5 100644</span><br><span>--- a/src/openvpn/multi=2Ec</spa=
n><br><span>+++ b/src/openvpn/multi=2Ec</span><br><span>@@ -847,11 +847,7 @=
@</span><br><span>     mi-&gt;inotify_watch =3D -1;</span><br><span> #endif=
</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 if (!multi_process_post(m, mi, MPP_PRE_SELECT))</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        msg(D_MULTI_ERRORS, &quot;MULTI: signal occurred during =
client instance initialization&quot;);</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        goto err;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   multi_process_post(m, mi, MPP_PRE_SELECT);</span><br><span> </span><br><=
span>     mi-&gt;ev_arg=2Etype =3D EVENT_ARG_MULTI_INSTANCE;</span><br><spa=
n>     mi-&gt;ev_arg=2Eu=2Emi =3D mi;</span><br><span>@@ -3068,14 +3064,10 =
@@</span><br><span>  * Figure instance-specific timers, convert</span><br><=
span>  * earliest to absolute time in mi-&gt;wakeup,</span><br><span>  * ca=
ll scheduler with our future wakeup time=2E</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">- *</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">- * Also close context on signal=2E</span><br><span>  */</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-bool</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+void</span><br><span> multi_process_post(struct multi=
_context *m, struct multi_instance *mi, const unsigned int flags)</span><br=
><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool ret=
 =3D true;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br>=
<span>     if (!IS_SIG(&amp;mi-&gt;context)</span><br><span>         &amp;&=
amp; ((flags &amp; MPP_PRE_SELECT)))</span><br><span>     {</span><br><span=
>@@ -3133,16 +3125,8 @@</span><br><span>         }</span><br><span>     }</=
span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    i=
f (IS_SIG(&amp;mi-&gt;context))</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  if (flags &amp; MPP_CLOSE_ON_SIGNAL)</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-            multi_close_instance_on_signal(m, mi);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            ret =3D false;</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    }</span><br><span> #ifdef MULTI_DEBUG_EVENT_=
LOOP</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    else</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (!IS_SIG(&amp;mi-&gt;=
context))</span><br><span>     {</span><br><span>         printf(&quot;POST=
 %s[%d] to=3D%d lo=3D%d/%d w=3D%&quot; PRIi64 &quot;/%ld\n&quot;, id(mi), (=
int)ANY_OUT(&amp;mi-&gt;context),</span><br><span>                mi-&gt;co=
ntext=2Ec2=2Eto_tun=2Elen, mi-&gt;context=2Ec2=2Eto_link=2Elen,</span><br><=
span>@@ -3155,8 +3139,6 @@</span><br><span>     {</span><br><span>         =
*m-&gt;mpp_touched =3D mi;</span><br><span>     }</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    return ret;</span><br><span> }</span><br><span> </span><br><span=
> /**</span><br><span>@@ -3589,13 +3571,12 @@</span><br><span>  * Process p=
ackets in the TCP/UDP socket -&gt; TUN/TAP interface direction,</span><br><=
span>  * i=2Ee=2E client -&gt; server direction=2E</span><br><span>  */</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-bool</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+void</span><br><span> multi_process_inco=
ming_link(struct multi_context *m, struct multi_instance *instance,</span><=
br><span>                             const unsigned int mpp_flags, struct =
link_socket *sock)</span><br><span> {</span><br><span>     struct multi_ins=
tance *mi =3D instance;</span><br><span>     struct context *c;</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    bool ret =3D true;</span><br>=
<span>     bool floated =3D false;</span><br><span> </span><br><span>     i=
f (!mi)</span><br><span>@@ -3608,7 +3589,7 @@</span><br><span> </span><br><=
span>     if (!mi)</span><br><span>     {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        return true;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        return;</span><br><span>     }</span><br><span=
>     set_prefix(mi);</span><br><span> </span><br><span>@@ -3633,22 +3614,1=
8 @@</span><br><span>     }</span><br><span> </span><br><span>     /* postp=
rocess and set wakeup */</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    ret =3D multi_process_post(m, mi, mpp_flags);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    multi_process_post(m, mi, mpp_flags);=
</span><br><span> </span><br><span>     clear_prefix();</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    return ret;</span><br><span> }</span><br><span> </span><br=
><span> /*</span><br><span>  * Process packets in the TUN/TAP interface -&g=
t; TCP/UDP socket direction,</span><br><span>  * i=2Ee=2E server -&gt; clie=
nt direction=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
void</span><br><span> multi_process_incoming_tun(struct multi_context *m, c=
onst unsigned int mpp_flags)</span><br><span> {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    bool ret =3D true;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-</span><br><span>     if (BLEN(&amp;m-&gt;top=2E=
c2=2Ebuf) &gt; 0)</span><br><span>     {</span><br><span>         unsigned =
int mroute_flags;</span><br><span>@@ -3665,7 +3642,7 @@</span><br><span>   =
          vid =3D vlan_decapsulate(&amp;m-&gt;top, &amp;m-&gt;top=2Ec2=2Ebu=
f);</span><br><span>             if (vid &lt; 0)</span><br><span>          =
   {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                r=
eturn false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
         return;</span><br><span>             }</span><br><span>         }<=
/span><br><span> </span><br><span>@@ -3716,14 +3693,13 @@</span><br><span> =
                    process_incoming_tun(c, c-&gt;c2=2Elink_sockets[0]);</s=
pan><br><span> </span><br><span>                     /* postprocess and set=
 wakeup */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
         ret =3D multi_process_post(m, mi, mpp_flags);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                    multi_process_post(m=
, mi, mpp_flags);</span><br><span> </span><br><span>                     cl=
ear_prefix();</span><br><span>                 }</span><br><span>          =
   }</span><br><span>         }</span><br><span>     }</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    return ret;</span><br><span> }</span><=
br><span> </span><br><span> /*</span><br><span>@@ -3780,11 +3756,9 @@</span=
><br><span>  * Called when an I/O wait times out=2E  Usually means that a p=
articular</span><br><span>  * client instance object needs timer-based serv=
ice=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</spa=
n><br><span> multi_process_timeout(struct multi_context *m, const unsigned =
int mpp_flags)</span><br><span> {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    bool ret =3D true;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-</span><br><span> #ifdef MULTI_DEBUG_EVENT_LOOP</span><br><spa=
n>     printf(&quot;%s -&gt; TIMEOUT\n&quot;, id(m-&gt;earliest_wakeup));</=
span><br><span> #endif</span><br><span>@@ -3801,12 +3775,11 @@</span><br><s=
pan>         else</span><br><span>         {</span><br><span>             s=
et_prefix(m-&gt;earliest_wakeup);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-            ret =3D multi_process_post(m, m-&gt;earliest_wakeup=
, mpp_flags);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      multi_process_post(m, m-&gt;earliest_wakeup, mpp_flags);</span><br><s=
pan>             clear_prefix();</span><br><span>         }</span><br><span=
>         m-&gt;earliest_wakeup =3D NULL;</span><br><span>     }</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    return ret;</span><br><span>=
 }</span><br><span> </span><br><span> /*</span><br><span>diff --git a/src/o=
penvpn/multi=2Eh b/src/openvpn/multi=2Eh</span><br><span>index 305208a=2E=
=2E9d0fa85 100644</span><br><span>--- a/src/openvpn/multi=2Eh</span><br><sp=
an>+++ b/src/openvpn/multi=2Eh</span><br><span>@@ -284,11 +284,10 @@</span>=
<br><span> </span><br><span> void multi_close_instance(struct multi_context=
 *m, struct multi_instance *mi, bool shutdown);</span><br><span> </span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-bool multi_process_timeout(stru=
ct multi_context *m, const unsigned int mpp_flags);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void multi_process_timeout(struct multi_c=
ontext *m, const unsigned int mpp_flags);</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-#define MPP_PRE_SELECT      (1 &lt;&l=
t; 0)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define MPP_CLOS=
E_ON_SIGNAL (1 &lt;&lt; 1)</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#define MPP_RECORD_TOUCH    (1 &lt;&lt; 2)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#define MPP_PRE_SELECT   (1 &lt;&lt; 0)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#define MPP_RECORD_TOUCH (1=
 &lt;&lt; 2)</span><br><span> </span><br><span> </span><br><span> /********=
******************************************************************/</span><=
br><span>@@ -307,13 +306,8 @@</span><br><span>  * @param mi           - The=
 \c multi_instance of the VPN tunnel to be</span><br><span>  *             =
          postprocessed=2E</span><br><span>  * @param flags        - Fast I=
/O optimization flags=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">- *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @return</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">- *  - True, if the VPN tunn=
el instance \a mi was not closed due to a</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">- *    signal during processing=2E</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- *  - False, if the VPN tunnel instance \a =
mi was closed=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-bool multi_process_post(struct multi_context *m, struct mul=
ti_instance *mi,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+voi=
d multi_process_post(struct multi_context *m, struct multi_instance *mi,</s=
pan><br><span>                         const unsigned int flags);</span><br=
><span> </span><br><span> /**</span><br><span>@@ -347,7 +341,7 @@</span><br=
><span>  * @param mpp_flags    - Fast I/O optimization flags=2E</span><br><=
span>  * @param sock         - Socket where the packet was received=2E</spa=
n><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-bool =
multi_process_incoming_link(struct multi_context *m, struct multi_instance =
*instance,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void mult=
i_process_incoming_link(struct multi_context *m, struct multi_instance *ins=
tance,</span><br><span>                                  const unsigned int=
 mpp_flags, struct link_socket *sock);</span><br><span> </span><br><span> <=
/span><br><span>@@ -366,7 +360,7 @@</span><br><span>  * @param m           =
 - The single \c multi_context structure=2E</span><br><span>  * @param mpp_=
flags    - Fast I/O optimization flags=2E</span><br><span>  */</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-bool multi_process_incoming_tun(st=
ruct multi_context *m, const unsigned int mpp_flags);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void multi_process_incoming_tun(struct mu=
lti_context *m, const unsigned int mpp_flags);</span><br><span> </span><br>=
<span> </span><br><span> struct multi_instance *multi_get_queue(struct mbuf=
_set *ms);</span><br><span>diff --git a/src/openvpn/multi_io=2Ec b/src/open=
vpn/multi_io=2Ec</span><br><span>index 656c2f8=2E=2E41b79b0 100644</span><b=
r><span>--- a/src/openvpn/multi_io=2Ec</span><br><span>+++ b/src/openvpn/mu=
lti_io=2Ec</span><br><span>@@ -277,26 +277,18 @@</span><br><span>  * @param=
 m            - The single \c multi_context structure=2E</span><br><span>  =
* @param mi           - The \c multi_instance with the packet to send=2E</s=
pan><br><span>  * @param mpp_flags    - Fast I/O optimization flags=2E</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">- *</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- * @return</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">- *  - True, if the \c multi_instance associated with t=
he packet sent was</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * =
   not closed due to a signal during processing=2E</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">- *  - Falls, if the \c multi_instance was clos=
ed=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-static bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sta=
tic void</span><br><span> multi_io_write_tun(struct multi_context *m, struc=
t multi_instance *mi, const unsigned int mpp_flags)</span><br><span> {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool ret =3D true;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #ifdef =
MULTI_DEBUG_EVENT_LOOP</span><br><span>     printf(&quot;%s -&gt; TUN len=
=3D%d\n&quot;, id(mi), mi-&gt;context=2Ec2=2Eto_tun=2Elen);</span><br><span=
> #endif</span><br><span>     set_prefix(mi);</span><br><span>     vlan_pro=
cess_outgoing_tun(m, mi);</span><br><span>     process_outgoing_tun(&amp;mi=
-&gt;context, mi-&gt;context=2Ec2=2Elink_sockets[0]);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    ret =3D multi_process_post(m, mi, mpp_f=
lags);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    multi_pro=
cess_post(m, mi, mpp_flags);</span><br><span>     clear_prefix();</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    return ret;</span><br><span=
> }</span><br><span> </span><br><span> /*</span><br><span>@@ -316,23 +308,2=
0 @@</span><br><span>     clear_prefix();</span><br><span> }</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-static bool</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><spa=
n> multi_io_send_link(struct multi_context *m, struct multi_instance *mi, c=
onst unsigned int mpp_flags)</span><br><span> {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    bool ret =3D true;</span><br><span>     set_p=
refix(mi);</span><br><span>     process_outgoing_link(&amp;mi-&gt;context, =
mi-&gt;context=2Ec2=2Elink_sockets[0]);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    ret =3D multi_process_post(m, mi, mpp_flags);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    multi_process_post(m, m=
i, mpp_flags);</span><br><span>     clear_prefix();</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    return ret;</span><br><span> }</span><b=
r><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-static bool<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><b=
r><span> multi_io_write_link_deferred(struct multi_context *m, struct multi=
_instance *mi,</span><br><span>                              const unsigned=
 int mpp_flags)</span><br><span> {</span><br><span>     struct mbuf_item it=
em;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool ret =3D t=
rue;</span><br><span>     ASSERT(mi);</span><br><span> </span><br><span>   =
  /* extract from queue */</span><br><span>@@ -342,18 +331,15 @@</span><br>=
<span> </span><br><span>         ASSERT(mi =3D=3D item=2Einstance);</span><=
br><span>         mi-&gt;context=2Ec2=2Eto_link =3D item=2Ebuffer-&gt;buf;<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        ret =3D multi_=
io_send_link(m, mi, mpp_flags);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        multi_io_send_link(m, mi, mpp_flags);</span><br><span> =
        mbuf_free_buf(item=2Ebuffer);</span><br><span>     }</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    return ret;</span><br><span> }</=
span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-stati=
c bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</=
span><br><span> multi_io_write_link(struct multi_context *m, struct multi_i=
nstance *mi, bool defer,</span><br><span>                     const unsigne=
d int mpp_flags)</span><br><span> {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    bool ret =3D true;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-</span><br><span>     if (mi &amp;&amp; LINK_OUT(&amp;mi-&gt=
;context))</span><br><span>     {</span><br><span>         if ((defer &amp;=
&amp; !proto_is_dgram(mi-&gt;context=2Ec2=2Elink_sockets[0]-&gt;info=2Eprot=
o))</span><br><span>@@ -373,16 +359,15 @@</span><br><span>                 =
mbuf_add_item(mi-&gt;tcp_link_out_deferred, &amp;item);</span><br><span>   =
              mbuf_free_buf(mb);</span><br><span>                 buf_reset=
(buf);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-               =
 ret =3D multi_process_post(m, mi, mpp_flags);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                multi_process_post(m, mi, mpp_fl=
ags);</span><br><span>                 clear_prefix();</span><br><span>    =
         }</span><br><span>         }</span><br><span>         else</span><=
br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
          ret =3D multi_io_send_link(m, mi, mpp_flags);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            multi_io_send_link(m, mi, m=
pp_flags);</span><br><span>         }</span><br><span>     }</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    return ret;</span><br><span> }</=
span><br><span> </span><br><span> static struct multi_instance *</span><br>=
</pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2051?usp=3Demail">change 2051</a>=2E To unsubscribe, or for help writing=
 mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2051?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </d=
iv>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D=
"display:none"> Gerrit-Change-Id: Ie755169bb32da856e941a214f43fbb243b768d75=
 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2051 </div>
<div=
 style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:no=
ne"> Gerrit-Owner: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"=
display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefor=
ge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Attention: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; <=
/div>

</body></html>
--YZdf0Yt2YpQ=--


--===============4552251409961275644==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4552251409961275644==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4552251409961275644==--

