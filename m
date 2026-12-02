Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9896D606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DZHwxI1j;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IPu6z7uI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Yt4SDS41;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Pn/Kq+cS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4bKQt+w87bzDizJyseBbOmAkH2kqku3t/tVScUj/xnQ=; b=DZHwxI1jw2d18QSmuOZYIoMvSm
	gh9HpZib9gcjO/AHmj5W4QP4/DchCK6/4ws9u3X7/TeKtzyu6WmpmXvJ5X+InsLmcsEczV0M/ToVT
	65anrnqjGRiJ4D9e3VDTcPjwZn9nvfRVguLsI5r0dgy8VgSMMAe7LIizhAtC8bjr4YMA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYoAX-0000000035g-2iC0;
	Wed, 02 Dec 2026 17:31:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYoAT-0000000035D-3wNf
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:30:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SWUv5Nm64i8JWFJZNdoqAJd/lZiXiqC53qeSeJZAC9A=; b=IPu6z7uIXVBtIuYPhd+BfQWAwI
 qSjV5IYiPu9UQU6C/OlVCzSngs9skimivEgrUMO0CXRTQ5+YI52lwD9SDK97ZWRZF0aWRSBNZqdqQ
 RiPgbHS2Ho5tj761KJc8EdU5iKvwT3BI3hCYk/9BOJyfFbL0MJKB+U0HGnoBsdCdnTFM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SWUv5Nm64i8JWFJZNdoqAJd/lZiXiqC53qeSeJZAC9A=; b=Yt4SDS413PaNefMBO7pGYbRPdU
 PWiYqoyFcV3AS/X+rv13TVbggg+V2ThvjMRKx++iNj7LUjcv78Ubrmi3v5ApAclWMnUxbsL735xP4
 t1HPhK+XoZmu3fel7szTMplPaGcFyZPrx0tAP1yJUB+EROrxKsjPtLOJqAAMrBMItsLY=;
Received: from mail-lj1-f170.google.com ([209.85.208.170])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYoAS-000000006K5-1WDQ for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:30:57 +0000
Received: by mail-lj1-f170.google.com with SMTP id
 38308e7fff4ca-3ab4354db11so129515551fa.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 09:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796232650; x=1796837450; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SWUv5Nm64i8JWFJZNdoqAJd/lZiXiqC53qeSeJZAC9A=;
 b=Pn/Kq+cSlaeckufXtg7QGooOKPO/1irfckDxHANUZYvKANaeo3pQXikowdgdMthbnd
 ofNqBVgK0h6oVtm54inmognuyZ1a3Kf2MznxOxJOoZAxlQg4e5fJLGqPCKiadqEsV7/d
 ANMJO4eNfZNEi3EBI/QPNTPj143jWDuxoOmv5hoWDxcG/wZFzTgvvgChXxSrxl5fqi/k
 XJFN4sNma1/IUzylxSGP0Wk41AWxbh/H5IVXEsasGLKtAS8L7lTRr0hmI05BZhbisU5P
 J9d9MsmMw0pD5/yjdnLN4GvO4frxB9Ksyf2e7ZhJsOhhaQJhj1b93iWAXBo5+ae/W8mI
 Wy9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796232650; x=1796837450;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SWUv5Nm64i8JWFJZNdoqAJd/lZiXiqC53qeSeJZAC9A=;
 b=Qndij2LDc3ZBeHOszVUflQglk+Mr5oFKNbKgw65LMnbzeCiow7O5Gc75ppcjy3TPOj
 DeCaaXBTEyFiEpTIK1wxG5SeU6yaZOmnclEDaiAy/9+j3MkduNptSA8r3ImpfE9Nv/Gv
 KF7KlBfZ0bZk5jKr/QGO2MPs2tdi2vfJnJRnvyZgxwV/pS8uRvOwMjmiuccf53Iptzle
 +d0+Kzuz4xAPeWDOin5es59Gqc4AkExmdxKeebEXzM/qFmktw6vqkJnle1qKsW3LuXGw
 HyyV6Qwf+1e3UZhnzQIhCwCOk7GJaMh/UCpqVwX309xffGs7k2tgbf89C87iQ7++WaA0
 OAEw==
X-Gm-Message-State: APuU4Z+dZyG4FyoJ7HmZnrclukSb5RBmQUWsy8PX/Z63jcD6i7J1OT5R
 +N0cuBizwhfN2Z54GCasxQ3nNjm/ngLfLi2FKzINZqTPcujN+WFf2Zo4mdBTVzbjUwQerT9Uhjd
 dKvI7+sIxhFnh81/WLx9tuQvfWy/drjshr9BX3ISE3TwEm+jRppDPlAtxUaIKKYXnophKqtFabF
 qC6z7Crg==
X-Gm-Gg: AZFdTZegN23VXtLYPYe/MQjNPYjEbkYIPIQ+LkLjNZN4W28wg52ipRd3rPdWvs6nAq/
 TzxDzSlZJfsqhkUkw4TuMnF8Fn8nRt3tAQC3rW+y6J7WBRUuM7YL4ha6FTrHVv4ME7OmOQk3HXQ
 Ek1g9pwgvWQ2QrU3IepKZOiaoHeXO6fkbguvcyQoTWVkjv+DgW2Kq/GAhW1UaLH01PRk2qphPru
 puuIgEeKl7/fkVLWfs9FZSGWIzgc7Og10qtzFwmPd8bAVPYwAxh6OCpIFuek5P62xtKMJOk6Bpk
 uOfxz+fHFoQpZR+5a8jZnGC2Zp6KBpy1EIC9pPP2++dEoYhSJlRp4Uwh29GQ1pVS12eBpd+D0jE
 L1ypH0JuK8qDtTbAjZpYrYObnf/gIUcsEBdATKFXEkJ7CKAZSIBxUGMqPMu54zD+KVrmoW5H/sQ
 SC45U2Cc3+pZLivFhOgo8xj4yk3ame4FoRoXUCdJYL564MEiodRRXWnmaYXrWzPrK4Cs451Ue54
 z5bzNHmcSW8dvktMCGMJOSx49N5YWYIFnjFz9GIc6zzrwp7TlPg71Bk8Lrj3KqCL7ZKtor3RBQ5
 EBH7woEaIp6L3sumu7xpvfVer3okE4e95pZhoFnIPyhFfMC3Dfw4SfTgdXFMqOtx0qfs5Gf3S/z
 QUSywgQE1ZhdTV77Yc3/+pWVqbUrIAJLemFLO84MP7hAb7q1s4+iZuMuFNunOJGmdLELXO6KZZ9
 Tm84HOJZ2HiM2krohtkY5rMhoiAqAyTN3jj4kw
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id
 5b1f17b1804b1-4bb888120famr826294625e9.16.1796230983093; 
 Wed, 02 Dec 2026 09:03:03 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0055020sm1436175e9.4.2026.12.02.09.03.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 09:03:02 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 17:03:01 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
X-Gerrit-Change-Number: 2394
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2394?usp=email>
X-Gerrit-Commit: acd547caffafe8d0ce14e3f98ce2bb7e6ab4e8dd
In-Reply-To: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
References: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMwNzE4MDAwLklmYWViYjhmNWU3MjQ1YzUwNWEyOWM4N2Y5MTdmOTJiZjE2ZmE4MDI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <70d5c84096bb71b13584c741f48c8bc9cb4fe91b-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYoAS-000000006K5-1WDQ
Subject: [Openvpn-devel] [S] Change in openvpn[master]: unit_tests: Fix
 build with CMocka 2.0.3
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7929843605179381622=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7929843605179381622==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="XVfShcCcXrM="; charset=UTF-8

--XVfShcCcXrM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2394?usp=3Demail

to look at the new patch set (#=
2)=2E


Change subject: unit_tests: Fix build with CMocka 2=2E0=2E3
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

unit_tests: Fix bui=
ld with CMocka 2=2E0=2E3

As seen in Fedora Rawhide builds=2E

- mock_asser=
t type for line argument changed, make sure
  we avoid sign conversion erro=
rs=2E
- fail_msg doesn't seem to work without and VA_ARGS anymore=2E
  This=
 might or might not be a bug (the documentation hasn't
  changed, but work =
around it either way)=2E

Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8=
027
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M tests/=
unit_tests/openvpn/mock_msg=2Ec
M tests/unit_tests/openvpn/test_common=2Eh
=
M tests/unit_tests/openvpn/test_provider=2Ec
3 files changed, 19 insertions=
(+), 3 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn=
 refs/changes/94/2394/2

diff --git a/tests/unit_tests/openvpn/mock_msg=2Ec=
 b/tests/unit_tests/openvpn/mock_msg=2Ec
index 3e73d19=2E=2Eb3b00a0 100644
=
--- a/tests/unit_tests/openvpn/mock_msg=2Ec
+++ b/tests/unit_tests/openvpn/=
mock_msg=2Ec
@@ -37,6 +37,7 @@
 #include "errlevel=2Eh"
 #include "error=2E=
h"
 #include "mock_msg=2Eh"
+#include "test_common=2Eh"
 
 msglvl_t x_debug=
_level =3D 0; /* Default to (almost) no debugging output */
 msglvl_t print=
_x_debug_level =3D 0;
@@ -115,7 +116,7 @@
 void
 assert_failed(const char *=
filename, int line, const char *condition)
 {
-    mock_assert(false, condi=
tion ? condition : "", filename, line);
+    mock_assert(false, condition ?=
 condition : "", filename, (ovpn_cmocka_line_t)line);
     /* Keep compiler=
 happy=2E  Should not happen, mock_assert() does not return */
     exit(1)=
;
 }
diff --git a/tests/unit_tests/openvpn/test_common=2Eh b/tests/unit_tes=
ts/openvpn/test_common=2Eh
index 85e099f=2E=2E11eda42 100644
--- a/tests/un=
it_tests/openvpn/test_common=2Eh
+++ b/tests/unit_tests/openvpn/test_common=
=2Eh
@@ -31,6 +31,7 @@
 
 /* Do we use cmocka < 2=2E0=2E0? */
 #ifndef HAVE=
_CMOCKA_VERSION_H
+
 #define HAVE_OLD_CMOCKA_API 1
 /* compat with various =
versions of cmocka=2Eh
  * Older versions have LargestIntegralType=2E Newer=

@@ -50,6 +51,20 @@
 #define cast_ptr_to_cmocka_value(x)           (x)
 #de=
fine assert_int_in_range(value, min, max)  assert_in_range((value), (min), =
(max))
 #define assert_uint_in_range(value, min, max) assert_in_range((valu=
e), (min), (max))
+
+typedef int ovpn_cmocka_line_t;
+
+#else
+
+#include <=
cmocka_version=2Eh>
+
+/* handle differences in different 2=2Ex versions */=

+#if CMOCKA_VERSION_INT >=3D CM_VERSION_INT(2, 0, 3)
+typedef size_t ovpn_=
cmocka_line_t;
+#else
+typedef int ovpn_cmocka_line_t;
+#endif
+
 #endif
 
=
 /**
diff --git a/tests/unit_tests/openvpn/test_provider=2Ec b/tests/unit_t=
ests/openvpn/test_provider=2Ec
index 5d31da3=2E=2Ec2c0a41 100644
--- a/test=
s/unit_tests/openvpn/test_provider=2Ec
+++ b/tests/unit_tests/openvpn/test_=
provider=2Ec
@@ -256,7 +256,7 @@
 
     if (!mctx || EVP_DigestSignInit_ex(=
mctx, &pctx, mdname, NULL, NULL, pkey, params) <=3D 0)
     {
-        fail=
_msg("Failed to initialize EVP_DigestSignInit_ex()");
+        fail_msg("%s=
", "Failed to initialize EVP_DigestSignInit_ex()");
         goto done;
   =
  }
 
@@ -266,7 +266,7 @@
 
     if ((sig =3D test_calloc(1, siglen)) =3D=
=3D NULL)
     {
-        fail_msg("Out of memory");
+        fail_msg("%s"=
, "Out of memory");
     }
     assert_int_equal(EVP_DigestSign(mctx, sig, =
&siglen, (uint8_t *)test_msg, strlen(test_msg)), 1);
 

-- 
To view, visit =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail
To unsubscribe,=
 or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
=
Gerrit-Branch: master
Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16=
fa8027
Gerrit-Change-Number: 2394
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Li=
chtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--XVfShcCcXrM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld <strong>upl=
oaded patch set #2</strong> to this change=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail">View Change</a></p><pre cl=
ass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;">unit_tests: Fix build with CMocka 2=2E0=2E3<br><br>As seen in Fedora=
 Rawhide builds=2E<br><br>- mock_assert type for line argument changed, mak=
e sure<br>  we avoid sign conversion errors=2E<br>- fail_msg doesn&#39;t se=
em to work without and VA_ARGS anymore=2E<br>  This might or might not be a=
 bug (the documentation hasn&#39;t<br>  changed, but work around it either =
way)=2E<br><br>Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027<br>Sign=
ed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M te=
sts/unit_tests/openvpn/mock_msg=2Ec<br>M tests/unit_tests/openvpn/test_comm=
on=2Eh<br>M tests/unit_tests/openvpn/test_provider=2Ec<br>3 files changed, =
19 insertions(+), 3 deletions(-)<br><br></pre><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/94/2394/2</pre><pre sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff =
--git a/tests/unit_tests/openvpn/mock_msg=2Ec b/tests/unit_tests/openvpn/mo=
ck_msg=2Ec</span><br><span>index 3e73d19=2E=2Eb3b00a0 100644</span><br><spa=
n>--- a/tests/unit_tests/openvpn/mock_msg=2Ec</span><br><span>+++ b/tests/u=
nit_tests/openvpn/mock_msg=2Ec</span><br><span>@@ -37,6 +37,7 @@</span><br>=
<span> #include &quot;errlevel=2Eh&quot;</span><br><span> #include &quot;er=
ror=2Eh&quot;</span><br><span> #include &quot;mock_msg=2Eh&quot;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;test_common=2Eh=
&quot;</span><br><span> </span><br><span> msglvl_t x_debug_level =3D 0; /* =
Default to (almost) no debugging output */</span><br><span> msglvl_t print_=
x_debug_level =3D 0;</span><br><span>@@ -115,7 +116,7 @@</span><br><span> v=
oid</span><br><span> assert_failed(const char *filename, int line, const ch=
ar *condition)</span><br><span> {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    mock_assert(false, condition ? condition : &quot;&quot;, fi=
lename, line);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    m=
ock_assert(false, condition ? condition : &quot;&quot;, filename, (ovpn_cmo=
cka_line_t)line);</span><br><span>     /* Keep compiler happy=2E  Should no=
t happen, mock_assert() does not return */</span><br><span>     exit(1);</s=
pan><br><span> }</span><br><span>diff --git a/tests/unit_tests/openvpn/test=
_common=2Eh b/tests/unit_tests/openvpn/test_common=2Eh</span><br><span>inde=
x 85e099f=2E=2E11eda42 100644</span><br><span>--- a/tests/unit_tests/openvp=
n/test_common=2Eh</span><br><span>+++ b/tests/unit_tests/openvpn/test_commo=
n=2Eh</span><br><span>@@ -31,6 +31,7 @@</span><br><span> </span><br><span> =
/* Do we use cmocka &lt; 2=2E0=2E0? */</span><br><span> #ifndef HAVE_CMOCKA=
_VERSION_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span> #define HAVE_OLD_CMOCKA_API 1</span><br><span> /* compat with vari=
ous versions of cmocka=2Eh</span><br><span>  * Older versions have LargestI=
ntegralType=2E Newer</span><br><span>@@ -50,6 +51,20 @@</span><br><span> #d=
efine cast_ptr_to_cmocka_value(x)           (x)</span><br><span> #define as=
sert_int_in_range(value, min, max)  assert_in_range((value), (min), (max))<=
/span><br><span> #define assert_uint_in_range(value, min, max) assert_in_ra=
nge((value), (min), (max))</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+typedef int =
ovpn_cmocka_line_t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#include &lt;cmocka_version=2Eh&gt;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+/* handle differences in different 2=2Ex versions */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#if CMOCKA_VERSION_INT=
 &gt;=3D CM_VERSION_INT(2, 0, 3)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+typedef size_t ovpn_cmocka_line_t;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+typedef int ovpn_cmocka_line_t;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span> #endif</span><br><span> </span><br><span> /*=
*</span><br><span>diff --git a/tests/unit_tests/openvpn/test_provider=2Ec b=
/tests/unit_tests/openvpn/test_provider=2Ec</span><br><span>index 5d31da3=
=2E=2Ec2c0a41 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_pr=
ovider=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_provider=2Ec=
</span><br><span>@@ -256,7 +256,7 @@</span><br><span> </span><br><span>    =
 if (!mctx || EVP_DigestSignInit_ex(mctx, &amp;pctx, mdname, NULL, NULL, pk=
ey, params) &lt;=3D 0)</span><br><span>     {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        fail_msg(&quot;Failed to initialize EVP_Dig=
estSignInit_ex()&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        fail_msg(&quot;%s&quot;, &quot;Failed to initialize EVP_Digest=
SignInit_ex()&quot;);</span><br><span>         goto done;</span><br><span> =
    }</span><br><span> </span><br><span>@@ -266,7 +266,7 @@</span><br><span=
> </span><br><span>     if ((sig =3D test_calloc(1, siglen)) =3D=3D NULL)</=
span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
        fail_msg(&quot;Out of memory&quot;);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        fail_msg(&quot;%s&quot;, &quot;Out of memo=
ry&quot;);</span><br><span>     }</span><br><span>     assert_int_equal(EVP=
_DigestSign(mctx, sig, &amp;siglen, (uint8_t *)test_msg, strlen(test_msg)),=
 1);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2394?usp=3Demail">change 2394</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f=
917f92bf16fa8027 </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
2394 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div sty=
le=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-ope=
nvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--XVfShcCcXrM=--


--===============7929843605179381622==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7929843605179381622==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7929843605179381622==--

