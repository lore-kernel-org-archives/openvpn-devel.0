Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3CD606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BJ8v9l88;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Z36C+T4H;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EYh1SgLb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fXVOxV5M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=mn8b8wwfHijIS5xQ/lV2oKWPVuoWB50ROzZoB5RPyZk=; b=BJ8v9l88jLnmfLcm2w76x5dJc1
	YKdHDgmJ9R6Al37oP7BtGQ22Ukk2U+2pU+3NItvK7rh7scEWM2TPVObywnkjTIeI3G5q2HkhUkKya
	+KNCzaz+N6zGxslCHMgNbr6DmJj5FegKgQOuUXmmNKXKRK3EZr6EOmVXHtJ2iMgEH0wI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiyGe-0000000076G-2AG1;
	Wed, 30 Dec 2026 18:19:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiyGd-00000000769-1ZxQ
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 18:19:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6zAGCocC3hO4SYXGyfqIXoKgOd8xTpigbjlAYs0ANJM=; b=Z36C+T4HkEvzNRyaScjqz+YgSx
 7J5/QQUXTckZMPXrGPWzhS5E1NcCSey9o8xXxoi7ltcLuT1Mam773eD7dmCDWIi21ZReR7bTyyrqw
 3UiXnZ9CVSD91D7zt0hMR+ae7udewKO7ZylAm1xZczrENebO5DNPZMJPtbYppb3o8IgI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6zAGCocC3hO4SYXGyfqIXoKgOd8xTpigbjlAYs0ANJM=; b=EYh1SgLb12guARW2TZEK605pCp
 v7FsbPQfwBkzssn+YaXnDsH+vmwWQqTJZ1xxlAXicEkxjSdaf30cOxulKfIiHYFrsxDzmnDEtfvm1
 okQZ6e7wViQdczWAtyQulCQuu+vk9i2Ts8hUgtnTkrjmN8zsbbvTf6A3YtL6+WwB4k1U=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiyGb-000000007ZF-2w4U for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 18:19:19 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4f16b711e33so2139299f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 10:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798654751; x=1799259551; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6zAGCocC3hO4SYXGyfqIXoKgOd8xTpigbjlAYs0ANJM=;
 b=fXVOxV5M2vTI39qN1/2+c0vypgVUboEfO6RkMysE9o3v+xXY+gMj7W8tifFbgB+GDG
 B+5c6wNAMo66Zh+CO76fZKyEY4EnKeRkaXIpWUDrm5niz5KjRSVMyAJCXtZXCiXXoFfN
 L9Cuwdm/AuJxp90BdbOE9cDvl0Cm+DtlzULI1Vd1zF8oDfIu59KIwzH+aytOvJyb1+M8
 VVBDHSmkn4TBIHJ5ik6yqJm6a4TZFuvq4Du3zgH84DCxEO1LKip95pJPVzADKOM/73V8
 s4jPN/zN/dUPs8liBCVXOgRnKncC1M24qDO8Ave6HHAuU8JrpovBH1zIL5QQ3Zj6nZb1
 0aZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798654751; x=1799259551;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6zAGCocC3hO4SYXGyfqIXoKgOd8xTpigbjlAYs0ANJM=;
 b=Tv2snMnEtRS80/35LnJattYRFeSc56Kb9KhgHbKj613iwbP2cn52z72OjLnOROiRB1
 vfjXjLVm7WlUexy/r/UodrPttRc6k1HzxzgtmHaC8YZjdMlh5VlwrflfzjBJl0TOKHqF
 LwEz19up3ktb1msImmFawoihpt3rMqsERrMNuEyVJZvRW5Jx99No9aW3QZULJCuxgnIq
 kbxJjGJOcjyDRk1lX/Om5Mqo4LjInZ355DEFCcrMg32z2/rvme294JX08gNsXSptv5pz
 JHfyhhJ38cjhDXlxqjoaR2FccXQiL6VETr59HRwmSSofu3mUv3Wrg9/x61QDV2975QUO
 sxzA==
X-Gm-Message-State: AB4q+uGQwXiPrt19oMDHjSaE66pPMHLOE8mSiKzsuW8RMr5fwdL1Yv6E
 VPvWMT/nU/3mEmqX08Jxd9Z7rb8fII3tW4AZOjqCjbwiRASKHCJbNu6dq+9ci9y0tLcQqGflMIX
 Ve1X24AlESy+Di8FhKPQof/DU3hW4DpKJGHy9Q6ncgi21pQxiXrE8/THscrXCkKM4T2A/O3t9z2
 EVMO5gQg==
X-Gm-Gg: AZFdTZchbrgDQS59HCk23EDrf+/9w6mnIfLk/fqGiYPNGQFD4OXRq7QG4TGILZ8m6ZG
 peUNIxFRrcKA+2MRwa6bxVdb75Oho5QTiGYCpMx9zb05OPtcor76UuMYAU/0KCgDaifLykXvW3v
 MplRwuE3ML1KiPw75sa9u9aWTYX+xO3d8OkJNafaPrxZzdbQXTeS26KBU/Xb7CN1wKRl8dnvKBT
 VOgUyaT4kCuxS756pMyXEM3Kojh08G+Aq7ZiOrd+JIpLLJDlZK+uq3LOkHAkIRQGa9teK4Q841q
 9SiCWr3Z63wRlaf+r12XDxI79jOhKTQJPoQjaZ2yngfYnZvY0bqMJn5LM+w32+BTsYYcKs1fnhU
 W9DtIfIHojRWHRS6jdcsGCtE5N/2y7h5WbGv5UPYPtVs1s3ywr0+nXbdnw9UibAeMPYfM+o9i+b
 1f0ZMfJPvBhwkX5NEDi49xH+s/8VZgsY0UIqPdnbHqY6PjqOjBds4epI+D6bFkVhO73+laX+nhI
 azvVQ+YZr3Z5Uw0a7YKlqq91f/ikvSdauPPxHgqerAZpqjZMchBxNGXn85xhjBQNNDZsXTFbRuu
 bgt//YQ+j1lhI2ZA7bql8r93C5uuz8QGiSTJVfNzUH7C8kEUYuYNtirYXiV/SeuH5Sh5vQ/F8Oz
 UG0+WT/USNK3nF3sEtk3SqcuB65+6Wji+gaoS96XDa76MVfmf18YggTlk9DG50cRNRrF/DaEcJB
 UTCFZsxTCsjHGAZNhJY4sQLwH0b0DJEKLlw1ggzg==
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id
 5b1f17b1804b1-4bdcf8e3bddmr412247375e9.29.1798654750901; 
 Wed, 30 Dec 2026 10:19:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb95c42e5sm655614095e9.10.2026.12.30.10.19.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:19:10 -0800 (PST)
X-Google-Original-From: "Ralf Lici (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 18:19:10 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3b6c120c0ba8fa2fc6a4be863e12db2e0d72795a
X-Gerrit-Change-Number: 2516
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2516?usp=email>
X-Gerrit-Commit: 49d28eac9de0aed54f2eb0a3bd5e6244529269ac
References: <gerrit.1798654749000.I3b6c120c0ba8fa2fc6a4be863e12db2e0d72795a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjU0NzQ5MDAwLkkzYjZjMTIwYzBiYThmYTJmYzZhNGJlODYzZTEyZGIyZTBkNzI3OTVhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <29a248d8e8a754f69ba6d9d4a4cc0cad56e542e3-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiyGb-000000007ZF-2w4U
Subject: [Openvpn-devel] [M] Change in openvpn[master]: epoch: rotate on
 decrypt failures with ChaCha20-Poly1305 too
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Ralf Lici \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: ralf@mandelbit.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Ralf Lici \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7924932139237859302=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7924932139237859302==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="BlZQCfRa5VQ="; charset=UTF-8

--BlZQCfRa5VQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2516?usp=3Demail

to review the following change=2E
=


Change subject: epoch: rotate on decrypt failures with ChaCha20-Poly1305 =
too
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

epoch: =
rotate on decrypt failures with ChaCha20-Poly1305 too

epoch_check_send_ite=
rate only evaluates the conditions for moving the
send epoch forward when a=
ead_usage_limit is set=2E That limit is 0 for
ChaCha20-Poly1305, as the cip=
her has no confidentiality limit, so the
decrypt failure warn check is neve=
r reached with it=2E Excessive
verification failures on the current decrypt=
 key never ask the peer to
move to a new epoch, even though the 2^36 hard l=
imit still applies and
eventually drops every packet of that epoch=2E

aead=
_usage_limit_reached already returns false for a zero limit, so drop
the ou=
ter check and evaluate the conditions for every cipher=2E

Change-Id: I3b6c=
120c0ba8fa2fc6a4be863e12db2e0d72795a
Signed-off-by: Ralf Lici <ralf@mandelb=
it=2Ecom>
---
M src/openvpn/crypto_epoch=2Ec
1 file changed, 29 insertions(=
+), 32 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/16/2516/1

diff --git a/src/openvpn/crypto_epoch=2Ec b/src/o=
penvpn/crypto_epoch=2Ec
index 40e8cec=2E=2Ef16a62f3 100644
--- a/src/openvp=
n/crypto_epoch=2Ec
+++ b/src/openvpn/crypto_epoch=2Ec
@@ -415,39 +415,36 @@=

         /* limit of epoch keys reached, cannot move to a newer key anymor=
e */
         return;
     }
-    if (opt->aead_usage_limit)
+    if (aead_=
usage_limit_reached(opt->aead_usage_limit, &opt->key_ctx_bi=2Eencrypt,
+   =
                              opt->packet_id=2Esend=2Eid))
     {
-        =
if (aead_usage_limit_reached(opt->aead_usage_limit, &opt->key_ctx_bi=2Eencr=
ypt,
-                                     opt->packet_id=2Esend=2Eid))
-  =
      {
-            /* Send key limit reached */
-            epoch_iterat=
e_send_key(opt);
-        }
-        /* draft 8 of the aead usage limit sti=
ll had but draft 9 complete
-         * dropped this statement:
-         *=

-         *    In particular, in two-party communication, one participant =
cannot
-         *    regard apparent overuse of a key by other participant=
s as
-         *    being in error, when it could be that the other partici=
pant has
-         *    better information about bounds=2E
-         *
-   =
      * OpenVPN 2=2Ex implements a compromise of not regarding this as an
-=
         * error but still accepting packets of the usage limit but tries t=
o
-         * push the peer to a new epoch key by increasing our own key ep=
och
-         *
-         * Also try to push the sender to use a new key if=
 we are the
-         * decryption fail warn limit=2E
-         * */
-     =
   else if (opt->key_ctx_bi=2Eencrypt=2Eepoch =3D=3D opt->key_ctx_bi=2Edecr=
ypt=2Eepoch
-                 && (aead_usage_limit_reached(opt->aead_usage_=
limit, &opt->key_ctx_bi=2Edecrypt,
-                                       =
       opt->packet_id=2Erec=2Eid)
-                     || cipher_decrypt_v=
erify_fail_warn(&opt->key_ctx_bi=2Edecrypt)))
-        {
-            /* Re=
ceive key limit reached=2E Increase our own send key to signal
-           =
  * that we want to use a new epoch=2E Peer should then also move its
-    =
         * key but is not required to do this */
-            epoch_iterate=
_send_key(opt);
-        }
+        /* Send key limit reached */
+        e=
poch_iterate_send_key(opt);
+    }
+    /* draft 8 of the aead usage limit =
still had but draft 9 complete
+     * dropped this statement:
+     *
+   =
  *    In particular, in two-party communication, one participant cannot
+ =
    *    regard apparent overuse of a key by other participants as
+     * =
   being in error, when it could be that the other participant has
+     * =
   better information about bounds=2E
+     *
+     * OpenVPN 2=2Ex impleme=
nts a compromise of not regarding this as an
+     * error but still accept=
ing packets of the usage limit but tries to
+     * push the peer to a new =
epoch key by increasing our own key epoch
+     *
+     * Also try to push =
the sender to use a new key if we are the
+     * decryption fail warn limi=
t=2E
+     * */
+    else if (opt->key_ctx_bi=2Eencrypt=2Eepoch =3D=3D opt-=
>key_ctx_bi=2Edecrypt=2Eepoch
+             && (aead_usage_limit_reached(op=
t->aead_usage_limit, &opt->key_ctx_bi=2Edecrypt,
+                         =
                 opt->packet_id=2Erec=2Eid)
+                 || cipher_dec=
rypt_verify_fail_warn(&opt->key_ctx_bi=2Edecrypt)))
+    {
+        /* Rece=
ive key limit reached=2E Increase our own send key to signal
+         * th=
at we want to use a new epoch=2E Peer should then also move its
+         *=
 key but is not required to do this */
+        epoch_iterate_send_key(opt)=
;
     }
 
     if (opt->packet_id=2Esend=2Eid =3D=3D PACKET_ID_EPOCH_MAX)
=

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2516?usp=3De=
mail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit=
-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3b6c120c0ba8fa2f=
c6a4be863e12db2e0d72795a
Gerrit-Change-Number: 2516
Gerrit-PatchSet: 1
Gerr=
it-Owner: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <a=
rne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>

--BlZQCfRa5VQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Ralf Lici would like Arne Sch=
wabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2516?usp=3Demail">View Change</a></p><pre =
class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pr=
e-wrap;">epoch: rotate on decrypt failures with ChaCha20-Poly1305 too<br><b=
r>epoch_check_send_iterate only evaluates the conditions for moving the<br>=
send epoch forward when aead_usage_limit is set=2E That limit is 0 for<br>C=
haCha20-Poly1305, as the cipher has no confidentiality limit, so the<br>dec=
rypt failure warn check is never reached with it=2E Excessive<br>verificati=
on failures on the current decrypt key never ask the peer to<br>move to a n=
ew epoch, even though the 2^36 hard limit still applies and<br>eventually d=
rops every packet of that epoch=2E<br><br>aead_usage_limit_reached already =
returns false for a zero limit, so drop<br>the outer check and evaluate the=
 conditions for every cipher=2E<br><br>Change-Id: I3b6c120c0ba8fa2fc6a4be86=
3e12db2e0d72795a<br>Signed-off-by: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt;<b=
r>---<br>M src/openvpn/crypto_epoch=2Ec<br>1 file changed, 29 insertions(+)=
, 32 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: =
monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvp=
n=2Enet:29418/openvpn refs/changes/16/2516/1</pre><pre style=3D"font-family=
: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openv=
pn/crypto_epoch=2Ec b/src/openvpn/crypto_epoch=2Ec</span><br><span>index 40=
e8cec=2E=2Ef16a62f3 100644</span><br><span>--- a/src/openvpn/crypto_epoch=
=2Ec</span><br><span>+++ b/src/openvpn/crypto_epoch=2Ec</span><br><span>@@ =
-415,39 +415,36 @@</span><br><span>         /* limit of epoch keys reached,=
 cannot move to a newer key anymore */</span><br><span>         return;</sp=
an><br><span>     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  if (opt-&gt;aead_usage_limit)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (aead_usage_limit_reached(opt-&gt;aead_usage_limit, &amp=
;opt-&gt;key_ctx_bi=2Eencrypt,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                                 opt-&gt;packet_id=2Esend=2Eid))=
</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        if (aead_usage_limit_reached(opt-&gt;aead_usage_limit, &amp;opt-&=
gt;key_ctx_bi=2Eencrypt,</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                                     opt-&gt;packet_id=2Esend=2Eid))</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-            /* Send key limit reached=
 */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            epoch_=
iterate_send_key(opt);</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        /* =
draft 8 of the aead usage limit still had but draft 9 complete</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-         * dropped this statement:=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         *</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-         *    In particular, in =
two-party communication, one participant cannot</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-         *    regard apparent overuse of a key by=
 other participants as</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-         *    being in error, when it could be that the other participant =
has</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         *    bett=
er information about bounds=2E</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-         *</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
       * OpenVPN 2=2Ex implements a compromise of not regarding this as an<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-         * error but s=
till accepting packets of the usage limit but tries to</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-         * push the peer to a new epoch ke=
y by increasing our own key epoch</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-         *</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-         * Also try to push the sender to use a new key if we are the</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-         * decryption fail=
 warn limit=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
  * */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        else if=
 (opt-&gt;key_ctx_bi=2Eencrypt=2Eepoch =3D=3D opt-&gt;key_ctx_bi=2Edecrypt=
=2Eepoch</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
    &amp;&amp; (aead_usage_limit_reached(opt-&gt;aead_usage_limit, &amp;opt=
-&gt;key_ctx_bi=2Edecrypt,</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                                              opt-&gt;packet_id=2Erec=
=2Eid)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-               =
      || cipher_decrypt_verify_fail_warn(&amp;opt-&gt;key_ctx_bi=2Edecrypt)=
))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-            /* Receive key limi=
t reached=2E Increase our own send key to signal</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-             * that we want to use a new epoch=
=2E Peer should then also move its</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-             * key but is not required to do this */</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-            epoch_iterate_send_=
key(opt);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* Send key li=
mit reached */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   epoch_iterate_send_key(opt);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  /* draft 8 of the aead usage limit still had but draft 9 complete</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+     * dropped this stateme=
nt:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     *</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+     *    In particular, in t=
wo-party communication, one participant cannot</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+     *    regard apparent overuse of a key by ot=
her participants as</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
     *    being in error, when it could be that the other participant has</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+     *    better info=
rmation about bounds=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+     *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * Op=
enVPN 2=2Ex implements a compromise of not regarding this as an</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+     * error but still acceptin=
g packets of the usage limit but tries to</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+     * push the peer to a new epoch key by increasing=
 our own key epoch</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
    *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * Also tr=
y to push the sender to use a new key if we are the</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * decryption fail warn limit=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+     * */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    else if (opt-&gt;key_ctx_bi=2E=
encrypt=2Eepoch =3D=3D opt-&gt;key_ctx_bi=2Edecrypt=2Eepoch</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+             &amp;&amp; (aead_usage=
_limit_reached(opt-&gt;aead_usage_limit, &amp;opt-&gt;key_ctx_bi=2Edecrypt,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
                       opt-&gt;packet_id=2Erec=2Eid)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                 || cipher_decrypt_verify=
_fail_warn(&amp;opt-&gt;key_ctx_bi=2Edecrypt)))</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        /* Receive key limit reached=2E Increase our own send=
 key to signal</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
    * that we want to use a new epoch=2E Peer should then also move its</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+         * key but is n=
ot required to do this */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        epoch_iterate_send_key(opt);</span><br><span>     }</span><br=
><span> </span><br><span>     if (opt-&gt;packet_id=2Esend=2Eid =3D=3D PACK=
ET_ID_EPOCH_MAX)</span><br></pre><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2516?usp=3Demail">change 2516</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2516?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> G=
errit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: m=
aster </div>
<div style=3D"display:none"> Gerrit-Change-Id: I3b6c120c0ba8fa=
2fc6a4be863e12db2e0d72795a </div>
<div style=3D"display:none"> Gerrit-Chang=
e-Number: 2516 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div=
>
<div style=3D"display:none"> Gerrit-Owner: Ralf Lici &lt;ralf@mandelbit=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-ope=
nvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--BlZQCfRa5VQ=--


--===============7924932139237859302==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7924932139237859302==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7924932139237859302==--

