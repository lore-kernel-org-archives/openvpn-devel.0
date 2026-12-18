Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFE3606A68B
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WSqkb581;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OrPNnBTV;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZGGIFgVz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AMqZJxGm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fcql/kOupWDSjoISbCd9G1mJn+CE6EYevnaz81S5WPI=; b=WSqkb581KITIf2A0pu39ohqpQe
	TTHedHPLTZXcGKDUufMYQjjX5TpwePFc3GBk4Q9RL1421P1NHVfI6wT+yuH7v2fLHpmAnhKPC6f61
	F+AqQWHkraKw5Ex6qefvOGbGchHZSaFlEFaeij6GUvu0BvDZ+IgIHC+3j5QfApDpuZDA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xed8j-0000000074y-2oR1;
	Fri, 18 Dec 2026 18:57:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xed8h-0000000074h-1Cr3
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 18:57:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wWHVwtCj+aD2HFa7JO3iwllL9l/aGfQDMGD8MsGCu6c=; b=OrPNnBTVxC6dFhsmFlldEU/8sB
 j1USLzL1gPTRUzmznlCSJ2dLZnnsA5BWNgqB+Ud+/9MDOI0qqfPcIzKsDQCNat3CrGMik39Sb4ASw
 LvlGzW/55tYTVPNRcPFpWoJ32eLeemKAewxuKZ5UyoB6IcVXk2EJD1//C6C646F9brik=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wWHVwtCj+aD2HFa7JO3iwllL9l/aGfQDMGD8MsGCu6c=; b=ZGGIFgVzr/nP2MNX+oxsx3Hv16
 PwUc2M6nXwsMD0I/IkS5cbWZTJeH3IlHPxngDICJjAD36/B1vgDvInhiMZYxIVdW9sF2SSny+rjXI
 ThDKhoOtCcp9o0NxKdNL/bT8TZgc3jg/n/IYYid1D+OjPI5H0xX0uh+AF4oL4ZbrosAA=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xed8e-000000006iu-3c8t for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 18:57:11 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso1130574f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 10:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797620222; x=1798225022; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wWHVwtCj+aD2HFa7JO3iwllL9l/aGfQDMGD8MsGCu6c=;
 b=AMqZJxGmaPG3FcvnQWkNvaXr9BaqMFfQeHpTdjh7c006XklCWgrPxnHEusE9kgDz8M
 45fp87fOrflWEEatLaIWFwUcf8PqbKLDBhkX15mEwwM/bI/yvFEclhhL705hb4flIIsf
 efEMfVYJf3UnONVHEXVxwJrKR38YviyijsUQxRhmvX7jvaPR9gahmo0R+ZVh81pg1pmf
 s+VRGatPafFvdkS5pvXxcnLd6ESKVTgM2eOX+NbFGipx4IJPPLA2X7ArTzUSPxFkKxSn
 1rEk4Wqd8a7nzLsgOEOoCvx/WKcg5Lj6EP+6Tq8JAIfOHBa+ijzKOB82KZAZY4tnZIJU
 IZNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797620222; x=1798225022;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wWHVwtCj+aD2HFa7JO3iwllL9l/aGfQDMGD8MsGCu6c=;
 b=pCIH7WbFBDyo38zmtdk9gI7xO2G1HZpNiSW6gNobeEzAOp9lrwWnAjyplUYH1lQhDK
 uG8aPDXL5I5XM6vImEg2k53UEpVYlgihc0byvlpw0/pM231DbuHK8/5YO2nI81gh464A
 +Zo+m3VveEXFZDY8TzXGNZDMRJLP9Ypy0X5R5kumRXDConC0rvV/Gl2H0V98vK7tzHhF
 wwi/ZM1lrF3LMuOz3JNAmBX+JdBdO36tve04KxVaF+yvkl5Df6XhA5cFi/2OTuxf6qrt
 Nmh23k0ovwA6KLDrSQlcsOMf758IdsdVUQQY95Ev24SCbIkob83WhjRNFtrxJy0cRv10
 EpiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFMLEyc5+vB96Bl8E366mL2Bh6VAwI1LLhXyjaMaBl7xTbcNJoRZzhnwk28fBrpL8mntZht1TtS08OtQPYA@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHk/tqnLa9hQDvtgAALLx0vxt64BfE7WCsnevOy1JK0/Eb7TNbL
 jqLOaTXmOpOtIG57tx/VFuP9omMR9CnCYLuptLv1ALzpe3Hk+sQwAK+Fk3znryVDUFL4n2wLiNa
 +RRqNlbEy6XjG6Mkf2e8K/YpsHfNVN+5kc2rdf0EkRetQxu9+M0GDjvCcRGn55wzzJijV
X-Gm-Gg: AZFdTZepm3BdzqnV5GCSLM7vEY4zEoc4RcssEA4w8iDTJIJOPmTWnzNHLIs3mPSCGbG
 8Ztp10fl9nCcdg1sf49TtR4HhjapN9W7GWaHzUMpvF9ObmzcNQUpcbNQwYRE0TFS5nmo7AJ2Jcf
 tMqDglo3aJKGYrWderXJPXoLJflHz0GnlqWXgLRMTIVfQBxJKDfFF10CVQyHa/Br2fs7Y6qUoL7
 GS1oXKMC/1fmXramDq9Xh1tNZOc2E2ksleV+dJKYGxZkRZFCcoVOrUwcc+y4+BVC2Fo5Z5HJSO6
 QxXcEhBPT9HqmQ+b/2wLGNe5LT95cmolE4TS0zWrLSr20vdBHEJC6gL7HYYdN1Hn392p2Sh1VKY
 28RtX9GC3Tr5S8zcZk39h064iNqnc2SPndlJb2nFI716c7Vo1kVfxiCoteJX9VhZ9FF27a1nudP
 QOCg/PtKKt+cAPI7HbEfN2OgbY7Augyjs1yr8TdbmUGrm60vjvmYmsjoPtThAqEoO5DJPnw+9eo
 QTqkFOuvqKh1RL5NcjQuGOoXaKnasoEJjhr6VoACdThIDGaHq9iIPwB5CnAyKBvEdlurW2TEF8m
 1slMmLHrcl5SRhTxjAyw+Xw6XFp1jPeC/t6EdTJIHAhl2HTZG7okbkhvceZ4ADjWB9zVrEJ3cQa
 e7B2WLZIM0OK3Es2b6zGDM0m22ry27MqxKTTb4LV6xpVkXEfkBHTaPHbRtTSZCheKOu+yxO5Q/J
 fm9ZE44Yy1gs9mKWSyRg5d1h6Hw2VrQUYyl31Wbg==
X-Received: by 2002:a05:600c:a0b:b0:4bc:19d3:778a with SMTP id
 5b1f17b1804b1-4bd9dee88c5mr115007805e9.0.1797620222081; 
 Fri, 18 Dec 2026 10:57:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4ed232sm12931115e9.10.2026.12.18.10.57.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:57:01 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 18:57:01 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408
X-Gerrit-Change-Number: 2429
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2429?usp=email>
X-Gerrit-Commit: 1564f9241e959bbe859b51a9c2e572ccd527d57d
In-Reply-To: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
References: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY0MTc0MDAwLklkNmNiNmUwZDM2NWIzOTg1ZjYxNDIxNTliOGViZjliZGFhZmRkNDA4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7e365c85a442d5fe7904ec0d6f294219f3bb5c7c-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xed8e-000000006iu-3c8t
Subject: [Openvpn-devel] [S] Change in openvpn[master]: cmake: Document that
 minimum version is at least 3.20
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2728195693151625084=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2728195693151625084==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="TghIU3sm5Ic="; charset=UTF-8

--TghIU3sm5Ic=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2429?usp=3Demail )

Change subject: cmake: Document that minimu=
m version is at least 3=2E20
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

cmake: Document that minimum version is at least 3=2E20

F=
or cmake_path()

Reported-by: Aravind O R <aravindor@gmail=2Ecom>
Change-Id=
: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408
Signed-off-by: Frank Lichtenhel=
d <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eor=
g>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429
Message-Id: =
<20261218163221=2E7727-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekerne=
l=2Eorg/openvpn-devel/20261218163221=2E7727-1-gert@greenie=2Emuc=2Ede
Signe=
d-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M CMakeLists=2Etxt
1 f=
ile changed, 3 insertions(+), 8 deletions(-)




diff --git a/CMakeLists=2E=
txt b/CMakeLists=2Etxt
index b655d9a=2E=2E97aa81b 100644
--- a/CMakeLists=
=2Etxt
+++ b/CMakeLists=2Etxt
@@ -1,4 +1,4 @@
-cmake_minimum_required(VERSI=
ON 3=2E14)
+cmake_minimum_required(VERSION 3=2E20)
 set(CMAKE_CONFIGURATION=
_TYPES "Release;Debug;ASAN")
 project(openvpn)
 
@@ -16,7 +16,7 @@
 include=
(CheckSymbolExists)
 include(CheckIncludeFiles)
 include(CheckCCompilerFlag=
)
-include(CheckLinkerFlag OPTIONAL)
+include(CheckLinkerFlag)
 include(Che=
ckTypeSize)
 include(CheckStructHasMember)
 include(CheckCSourceCompiles)
@=
@ -724,12 +724,7 @@
     endif ()
 
     # MSVC and Apple's LLVM ld do not =
support --wrap
-    # This test requires cmake >=3D 3=2E18, so check if che=
ck_linker_flag is
-    # available
-    if (COMMAND check_linker_flag)
-   =
     check_linker_flag(C -Wl,--wrap=3Dparse_line LD_SUPPORTS_WRAP)
-    end=
if()
-
+    check_linker_flag(C -Wl,--wrap=3Dparse_line LD_SUPPORTS_WRAP)
 =
    # Clang-cl (which is also MSVC) is wrongly detected to support wrap
   =
  if (NOT MSVC AND "${LD_SUPPORTS_WRAP}")
         list(APPEND unit_tests

=
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=3Dem=
ail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Pr=
oject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id6cb6e0d365b3985f61=
42159b8ebf9bdaafdd408
Gerrit-Change-Number: 2429
Gerrit-PatchSet: 3
Gerrit-=
Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <r=
azvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>

--TghIU3sm5Ic=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2429?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">cmake: Document that minimum versi=
on is at least 3=2E20<br><br>For cmake_path()<br><br>Reported-by: Aravind O=
 R &lt;aravindor@gmail=2Ecom&gt;<br>Change-Id: Id6cb6e0d365b3985f6142159b8e=
bf9bdaafdd408<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ec=
om&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit=
 URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429<br>Message-Id: &lt;20=
261218163221=2E7727-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Eke=
rnel=2Eorg/openvpn-devel/20261218163221=2E7727-1-gert@greenie=2Emuc=2Ede<br=
>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M CM=
akeLists=2Etxt<br>1 file changed, 3 insertions(+), 8 deletions(-)<br><br></=
pre>
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;=
"><span>diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><br><span>in=
dex b655d9a=2E=2E97aa81b 100644</span><br><span>--- a/CMakeLists=2Etxt</spa=
n><br><span>+++ b/CMakeLists=2Etxt</span><br><span>@@ -1,4 +1,4 @@</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-cmake_minimum_required(VERSION=
 3=2E14)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+cmake_minim=
um_required(VERSION 3=2E20)</span><br><span> set(CMAKE_CONFIGURATION_TYPES =
&quot;Release;Debug;ASAN&quot;)</span><br><span> project(openvpn)</span><br=
><span> </span><br><span>@@ -16,7 +16,7 @@</span><br><span> include(CheckSy=
mbolExists)</span><br><span> include(CheckIncludeFiles)</span><br><span> in=
clude(CheckCCompilerFlag)</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-include(CheckLinkerFlag OPTIONAL)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+include(CheckLinkerFlag)</span><br><span> include(CheckTy=
peSize)</span><br><span> include(CheckStructHasMember)</span><br><span> inc=
lude(CheckCSourceCompiles)</span><br><span>@@ -724,12 +724,7 @@</span><br><=
span>     endif ()</span><br><span> </span><br><span>     # MSVC and Apple&=
#39;s LLVM ld do not support --wrap</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    # This test requires cmake &gt;=3D 3=2E18, so check if ch=
eck_linker_flag is</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 # available</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (C=
OMMAND check_linker_flag)</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        check_linker_flag(C -Wl,--wrap=3Dparse_line LD_SUPPORTS_WRAP)</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    endif()</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    check_linker_flag(C -Wl,--wrap=3Dparse_line LD_S=
UPPORTS_WRAP)</span><br><span>     # Clang-cl (which is also MSVC) is wrong=
ly detected to support wrap</span><br><span>     if (NOT MSVC AND &quot;${L=
D_SUPPORTS_WRAP}&quot;)</span><br><span>         list(APPEND unit_tests</sp=
an><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2429?usp=3Demail">change 2429</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2429?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </=
div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd=
408 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2429 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-ope=
nvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--TghIU3sm5Ic=--


--===============2728195693151625084==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2728195693151625084==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2728195693151625084==--

