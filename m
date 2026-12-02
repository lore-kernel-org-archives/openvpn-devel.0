Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E742606A322
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=X5oQQeVP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YaoFrCJm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SYBZh7R8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PbE0JVjQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AMf4PXR8BIId36CKP+UEPzk3zJYVJSX09VzCqyvjVcw=; b=X5oQQeVPst+f7VhfGA0cypWWIs
	Fcz/eI2tAZQStXtGRsKZt1uJUGFqBh0hPL3Oh9jCWOTjyFFltnf9RTo3QG5Y8ateJpbv7mjpOB5OP
	hvTtXPfeZxWbh5gIVOkP8rwjzyQ200WeOL/t6nR1saZb/9T+Vg82vbzxxF1Mg4krwWZ4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYsXU-000000002Kt-1hcS;
	Wed, 02 Dec 2026 22:11:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYsXT-000000002Kn-04hj
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 22:10:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QrXMNO+uxjD/oZrknKN2PlI6CNy7LEHVMSn7dZSK1zQ=; b=YaoFrCJmi2WNYf7TUJ0Js8W93r
 9k8DkGaCxbW4p0mzfGVkNp2NVzGemS4xPzMmSj3RJ05jK2+dzeK4dTiZRSp+QGmuIU2Ig1n7VrQj1
 7Xwp57T/+OjeNA7pMwMoWnqcmUS8w2gA5xal6aH76kvbLR8Zwex+gxBn3tsPveCZIbH8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QrXMNO+uxjD/oZrknKN2PlI6CNy7LEHVMSn7dZSK1zQ=; b=SYBZh7R8C+WvLKBeT5gU3tnk0N
 gXLZH1vh7pWoD94lsKkrpmhTUkj7U8KkSUdFpKfUVRiA3VE3vTt36KSyK7w+B/NTnYSlxHTxAWVvh
 AhbamSIrzPD68vfJUWXr+joS6JNWKDw6ucIyh8AM6oORAtrUZD88elZNNn9gCyRiE2Es=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYsXR-000000005vq-1d2C for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 22:10:58 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so70780595e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 14:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796249451; x=1796854251; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QrXMNO+uxjD/oZrknKN2PlI6CNy7LEHVMSn7dZSK1zQ=;
 b=PbE0JVjQjseP83NvxnFY2+Qxboybt3L0q0JnaKw0K6S2Ok4wHFlRUiggW7k2ilFpRr
 yfGF5MYG/ntnkGRV6gz5P4Z9lpeeAYVT7Y1mBhE7dynv6cIIXPK1C3QZZDDtjRM4kdtM
 vtSaf8WoFD6VjZl51fcrcPNOebNGpJhEFa4zlOgAfG91vZP9lAd9N9euDvkKHbX0Zf/4
 uOr54hK/GNWxr66Y2fBA+m6MJmZ/LvQOLNhENQIB/XAg21/KwXPtddajZ+CNG89Jai7/
 yk2Ytn2W0750ijUyDKWs0wnTrMxqdKZN0ojJaKZZ8ABM0GDayRIie8mgvPxm/Ph/+eRI
 x8qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796249451; x=1796854251;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=QrXMNO+uxjD/oZrknKN2PlI6CNy7LEHVMSn7dZSK1zQ=;
 b=oOYPa93jmkxE6XZv+XDW/BVf2EBGTAUo0rG/qtH4dRWTnf/WWR1HrfK+T+q7Ej++n1
 3xe5l0KSkyq344ixNxdUxjwqyJEF6Lc8clJzHj0xGaxhhLl7ljCHrYrDuUlFaUTc5K4G
 fld2qbQgfYHTAfwZeAVn8TSmYuuB0BvOWPgAPK8GTeWA4kdiDzQ4Z+ldLmOkFSVlhoeI
 Xv+S8N8P9+u1Ba/C5iuWc1VOoBipM7Eg255opdoP9Of/TTYjjSVFr6o/yjqPJKjzw0Fm
 RW92HwlZhj9Jdh3iFozIOZjjq4xpzW3jkffv021vquQ45sWUCxVjE91gollp867xZCSO
 5ZZA==
X-Gm-Message-State: APuU4Z98EjrBEjXr4IE5iAg9OrdqKQ8YFy7xY2BLlek5alFvqD0O4VWs
 zeSz0UG7ADtJmLAm9N3LjFozYEQy/VnA0Iu0haZeSHrJ971MAuNptezxQ8pu6RsYAjCmPks2Jwj
 ch5qLdDjbR3QRPVSlQ6ytDMam3MLBdH1nmUOdPS7Z1IVR1JUvX08zuBbyqdh1nk8mEGh9
X-Gm-Gg: AZFdTZfy/t4cD7Opy638YgOjya0+uV3Cfy7KZzmxwogwQlmflo9O8I8DaCFfnKzI8PR
 ke917Oo1NGjvyzYA4q3eREnJpWsc4NSUDrJzbkon2dn35Y976M6xBpRzWWajc+y7U5mSmjV8NIk
 hdpyT3oG9lowyWdkxKGxmYvpQvZpRxD0t5wabLOynE2X2I/2wpSlmU14/PicXdGM/AV509Gos0x
 7fw6pHStLYfvQy+kiAn4ktItJzVbiNPGVD4x/uh9fZ7ToYEF3uIc0FUZrETyB48BOm2im+GIvZ9
 +ByPdvoDjkUf0vQ1IJBxBW+COqZnlD1fVcb8HqqXXulmc1xxJTZmtiw3LYF7/68JVLD3Ll+ESUj
 3DVL2mqIb1htOVuKHKNSfaFh7SVYCYjxW5rSv9KPks+jj81R+OFsgd/a6hbZ6pxKbjJKcr//1j6
 d4eLU2t6cfYICgvk0NaBWn12zTzeUEb+umsVQpLrN+urZTDJ4hZ3t2G0do0TaRsXsvIbYUjP3/b
 nLlPmFpX5t3VuO4oRpDYSXvm0vamZAHX3UC0IuoAEdkiwbsntO7Gfx1zIacO1vL91YoBHoD6loz
 hkPW7YnmN/RzGCmzXZUpRp6F5ZmBE9hFAFTgJtqEne8iUvwEiG5KfiYGqW/YgzhDlenf2WD2EDz
 1cMzQmZl2PDJ5GnWyYs0IAMZmFtcjYE/t6WEfSndVnT/GN7y+aVhj41fIYkWjlEWDFwngCVI3Sq
 VqBPfuTnbNm8/GIMkvU5gHa61VlVrLNc4HAtU=
X-Received: by 2002:a05:600c:674b:b0:4bb:6947:3e1d with SMTP id
 5b1f17b1804b1-4bb8892c0fcmr716097875e9.20.1796249450580; 
 Wed, 02 Dec 2026 14:10:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88f148aasm456422315e9.0.2026.12.02.14.10.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:10:50 -0800 (PST)
X-Google-Original-From: "Selva Nair (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 22:10:48 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a
X-Gerrit-Change-Number: 2388
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2388?usp=email>
X-Gerrit-Commit: 539b505359bafba6c53ba8ec518d827bfdf288b3
In-Reply-To: <gerrit.1796183260000.Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a@gerrit.openvpn.net>
References: <gerrit.1796183260000.Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MTgzMjYwMDAwLkliZDMzZjIwMTA4ZDNjYThkZGMxN2YxNDU1MDJkMjFkMmY2ZTZkOTFhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5ba2096a6659b60fe1e1da2fd1983ee602a890fb-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYsXR-000000005vq-1d2C
Subject: [Openvpn-devel] [S] Change in openvpn[master]: pkcs11: Initialize
 pkcs11-helper early
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Selva Nair \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: selva.nair@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Selva Nair \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3572416890227366045=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3572416890227366045==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1QL/bRsiWI0="; charset=UTF-8

--1QL/bRsiWI0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like you to reexamine a c=
hange=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?=
usp=3Demail

to look at the new patch set (#2)=2E

The following approvals =
got outdated and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru

The c=
hange is no longer submittable: Code-Review and checks~ChecksSubmitRule are=
 unsatisfied now=2E


Change subject: pkcs11: Initialize pkcs11-helper earl=
y
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

pkcs11: In=
itialize pkcs11-helper early

Initializing before open_management() is requ=
ired for
management interface directives such as pkcs11-id-count to
not err=
or out if used during the first management-hold,
for example=2E

Github: fi=
xes OpenVPN/openvpn#1166

Change-Id: Ibd33f20108d3ca8ddc17f145502d21d2f6e6d=
91a
Signed-off-by: Selva Nair <selva=2Enair@gmail=2Ecom>
---
M src/openvpn/=
init=2Ec
M src/openvpn/init=2Eh
M src/openvpn/openvpn=2Ec
3 files changed, =
23 insertions(+), 14 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet=
:29418/openvpn refs/changes/88/2388/2

diff --git a/src/openvpn/init=2Ec b/=
src/openvpn/init=2Ec
index 49fcaf6=2E=2Ed26d759 100644
--- a/src/openvpn/in=
it=2Ec
+++ b/src/openvpn/init=2Ec
@@ -747,20 +747,6 @@
 
     do_link_socke=
t_addr_new(c);
 
-#if defined(ENABLE_PKCS11)
-    if (c->first_time)
-    {=

-        int i;
-        pkcs11_initialize(true, c->options=2Epkcs11_pin_c=
ache_period);
-        for (i =3D 0; i < MAX_PARMS && c->options=2Epkcs11_p=
roviders[i] !=3D NULL; i++)
-        {
-            pkcs11_addProvider(
-  =
              c->options=2Epkcs11_providers[i], c->options=2Epkcs11_protect=
ed_authentication[i],
-                c->options=2Epkcs11_private_mode[i],=
 c->options=2Epkcs11_cert_private[i]);
-        }
-    }
-#endif
-
 #if 0 /=
* test get_user_pass with GET_USER_PASS_NEED_OK flag */
     {
         /*
=
@@ -786,6 +772,26 @@
 }
 
 void
+init_pkcs11(const struct context *c)
+{
+#=
if defined(ENABLE_PKCS11)
+    if (c->first_time)
+    {
+        if (!pkcs=
11_initialize(true, c->options=2Epkcs11_pin_cache_period))
+        {
+    =
        msg(M_FATAL, "ERROR: pkcs11-helper initialization failed=2E");
+   =
     }
+        for (int i =3D 0; i < MAX_PARMS && c->options=2Epkcs11_prov=
iders[i] !=3D NULL; i++)
+        {
+            pkcs11_addProvider(
+     =
           c->options=2Epkcs11_providers[i], c->options=2Epkcs11_protected_=
authentication[i],
+                c->options=2Epkcs11_private_mode[i], c-=
>options=2Epkcs11_cert_private[i]);
+        }
+    }
+#endif
+}
+
+void
 c=
ontext_gc_free(struct context *c)
 {
     gc_free(&c->c2=2Egc);
diff --git =
a/src/openvpn/init=2Eh b/src/openvpn/init=2Eh
index d028280=2E=2Eb3ee75b 10=
0644
--- a/src/openvpn/init=2Eh
+++ b/src/openvpn/init=2Eh
@@ -34,6 +34,7 @=
@
 void context_clear_2(struct context *c);
 
 void context_init_1(struct c=
ontext *c);
+void init_pkcs11(const struct context *c);
 
 void context_cle=
ar_all_except_first_time(struct context *c);
 
diff --git a/src/openvpn/ope=
nvpn=2Ec b/src/openvpn/openvpn=2Ec
index d9a7c85=2E=2E50be82c 100644
--- a/=
src/openvpn/openvpn=2Ec
+++ b/src/openvpn/openvpn=2Ec
@@ -280,6 +280,8 @@
 =
                write_pid_file(c=2Eoptions=2Ewritepid, c=2Eoptions=2Echroot=
_dir);
             }
 
+            init_pkcs11(&c);
+
 #ifdef ENABLE_MANA=
GEMENT
             /* open management subsystem */
             if (!open_=
management(&c))

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2388?usp=3Demail
To unsubscribe, or for help writing mail filters, visi=
t https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: =
newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id:=
 Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a
Gerrit-Change-Number: 2388
Gerri=
t-PatchSet: 2
Gerrit-Owner: Selva Nair <selva=2Enair@gmail=2Ecom>
Gerrit-Re=
viewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83z=
van Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-deve=
l@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvan=
c@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>

--1QL/bRsiWI0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Selva N=
air <strong>uploaded patch set #2</strong> to this change=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail">View Chang=
e</a></p><p>The following approvals got outdated and were removed:
Code-Rev=
iew+2 by R=C4=83zvan Cojocaru</p><p>The change is no longer submittable: Co=
de-Review and checks~ChecksSubmitRule are unsatisfied now=2E</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">pkcs11: Initialize pkcs11-helper early<br><br>Initializing before open_=
management() is required for<br>management interface directives such as pkc=
s11-id-count to<br>not error out if used during the first management-hold,<=
br>for example=2E<br><br>Github: fixes OpenVPN/openvpn#1166<br><br>Change-I=
d: Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a<br>Signed-off-by: Selva Nair &=
lt;selva=2Enair@gmail=2Ecom&gt;<br>---<br>M src/openvpn/init=2Ec<br>M src/o=
penvpn/init=2Eh<br>M src/openvpn/openvpn=2Ec<br>3 files changed, 23 inserti=
ons(+), 14 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2E=
openvpn=2Enet:29418/openvpn refs/changes/88/2388/2</pre><pre style=3D"font-=
family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src=
/openvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><span>index 49fcaf6=2E=
=2Ed26d759 100644</span><br><span>--- a/src/openvpn/init=2Ec</span><br><spa=
n>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -747,20 +747,6 @@</span><br=
><span> </span><br><span>     do_link_socket_addr_new(c);</span><br><span> =
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(ENABLE_PK=
CS11)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (c-&gt;fi=
rst_time)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        int i;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        pkcs11_initialize(true, c-&=
gt;options=2Epkcs11_pin_cache_period);</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        for (i =3D 0; i &lt; MAX_PARMS &amp;&amp; c-&gt;op=
tions=2Epkcs11_providers[i] !=3D NULL; i++)</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            pkcs11_addProvider(</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                c-&gt;options=2Epkcs11_providers[i], c-=
&gt;options=2Epkcs11_protected_authentication[i],</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-                c-&gt;options=2Epkcs11_private_=
mode[i], c-&gt;options=2Epkcs11_cert_private[i]);</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><spa=
n> #if 0 /* test get_user_pass with GET_USER_PASS_NEED_OK flag */</span><br=
><span>     {</span><br><span>         /*</span><br><span>@@ -786,6 +772,26=
 @@</span><br><span> }</span><br><span> </span><br><span> void</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+init_pkcs11(const struct context=
 *c)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#if defined(ENABLE_PKCS11)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    if (c-&gt;first_time)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        if (!pkcs11_initialize(tru=
e, c-&gt;options=2Epkcs11_pin_cache_period))</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            msg(M_FATAL, &quot;ERROR: pkcs11-helper initiali=
zation failed=2E&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   for (int i =3D 0; i &lt; MAX_PARMS &amp;&amp; c-&gt;options=2Epkcs11_pro=
viders[i] !=3D NULL; i++)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        pkcs11_addProvider(</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                c-&gt;options=2Epkcs11_providers[i], c-&gt;options=
=2Epkcs11_protected_authentication[i],</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                c-&gt;options=2Epkcs11_private_mode[i], =
c-&gt;options=2Epkcs11_cert_private[i]);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#en=
dif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+void</span><br><span> context_gc_free(struct context =
*c)</span><br><span> {</span><br><span>     gc_free(&amp;c-&gt;c2=2Egc);</s=
pan><br><span>diff --git a/src/openvpn/init=2Eh b/src/openvpn/init=2Eh</spa=
n><br><span>index d028280=2E=2Eb3ee75b 100644</span><br><span>--- a/src/ope=
nvpn/init=2Eh</span><br><span>+++ b/src/openvpn/init=2Eh</span><br><span>@@=
 -34,6 +34,7 @@</span><br><span> void context_clear_2(struct context *c);</=
span><br><span> </span><br><span> void context_init_1(struct context *c);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+void init_pkcs11(cons=
t struct context *c);</span><br><span> </span><br><span> void context_clear=
_all_except_first_time(struct context *c);</span><br><span> </span><br><spa=
n>diff --git a/src/openvpn/openvpn=2Ec b/src/openvpn/openvpn=2Ec</span><br>=
<span>index d9a7c85=2E=2E50be82c 100644</span><br><span>--- a/src/openvpn/o=
penvpn=2Ec</span><br><span>+++ b/src/openvpn/openvpn=2Ec</span><br><span>@@=
 -280,6 +280,8 @@</span><br><span>                 write_pid_file(c=2Eoptio=
ns=2Ewritepid, c=2Eoptions=2Echroot_dir);</span><br><span>             }</s=
pan><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        init_pkcs11(&amp;c);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span> #ifdef ENABLE_MANAGEMENT</span><br><span>       =
      /* open management subsystem */</span><br><span>             if (!ope=
n_management(&amp;c))</span><br></pre><p>To view, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail">change 2388</a>=2E To =
unsubscribe, or for help writing mail filters, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope=
 itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"a=
ction" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail"/><meta =
itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"disp=
lay:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:non=
e"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bran=
ch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ibd33f2010=
8d3ca8ddc17f145502d21d2f6e6d91a </div>
<div style=3D"display:none"> Gerrit-=
Change-Number: 2388 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 =
</div>
<div style=3D"display:none"> Gerrit-Owner: Selva Nair &lt;selva=2Ena=
ir@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-dev=
el@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>

</body></html>
--1QL/bRsiWI0=--


--===============3572416890227366045==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3572416890227366045==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3572416890227366045==--

