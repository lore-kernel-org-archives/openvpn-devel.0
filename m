Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D39606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=O5S0CFJB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GCDp5SsE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GETihSQm;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=CDYNnKU5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F+KBtktIhlDSu0R8sFa7lcSdaMLN4RS7SZceOorq+Ms=; b=O5S0CFJBGo3EQs8peuw5n/L6NQ
	zx1MiCHKeqrls9CAWno7AL33s8O6bgMJXn4EzZFTcWNaUeTbMUUcRGv9MjFVbLgLvl7apevuUFbQV
	MRkUCL+No0ufZTNYdYPAwhMiOdaoE1TprXdHM5lM6IUmj5Wu24W/aD9MlC2+6d+uxg74=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXzcv-0000000044J-2vAl;
	Mon, 30 Nov 2026 11:32:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXzcu-00000000449-2Zsc
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:32:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WjEfMZtg1A1Ck9MGhOF4s2hZGJNZfr2VkM7zLmhaU5s=; b=GCDp5SsEYH+A9LKDoanL4yfCU7
 xT4LL75b5k1+dUI8feSS+XdlZgR82gTWgisNb3IE/uuZOppEjXuGZGHdHJJpqVayW3nV/T60Sly7w
 sccHFBrlRWdkDdxxmsKAJUi/aPQ+mLhoE+HUepYHxuJ21bCc+BlpyQPEuA52fJhTvS2s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WjEfMZtg1A1Ck9MGhOF4s2hZGJNZfr2VkM7zLmhaU5s=; b=GETihSQm4/7g6zafgBQW67NGA5
 4sT8U4cMumfDElaXzCvGJlFQ5565P4qB7Ou5SPvxT/NSPDcFNwd9Qo//E15BLWuvARD9BFmmgLzgA
 aQ/d1wxpB1BEoh8KUr4t7VmPAioCArS6v3YQy5QPPh748qFgNMax6lbImx4mZFQ503Uk=;
Received: from mail-ej1-f50.google.com ([209.85.218.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXzco-000000003qI-0T76 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:32:56 +0000
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c5126505cb3so1374685766b.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 03:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796038363; x=1796643163; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WjEfMZtg1A1Ck9MGhOF4s2hZGJNZfr2VkM7zLmhaU5s=;
 b=CDYNnKU53tQoz7IN47Y/NVjw70hO1qANWjQVbO9glLvAbltxAazpoHUPYk+FKiQwzL
 eikKF8+IOez3h0BhcXu0r0WFViFq6RG+EhxvXlYWnDT0sOxs4rMIC2DnB11iuhNC17MC
 yWSoHniY+gcInDnO0twsB6ETaYdRwVDd5kLaadBeC1dk3S8Pon9sokaMQUyp/l6ZyAHR
 FXFnd1XsBFkSol+u4mtnpGO/bAioEzCS5zKlM3Cz8wJyosPfRAk/rNi9aNEhsYdCtgtM
 fbRpW6moL5FwUPDxI+wtWSuoyNpm77SPtBDGdVPW5JHFN0Xz7aA2bkl+mDV3LKiwj5GX
 t/KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038363; x=1796643163;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=WjEfMZtg1A1Ck9MGhOF4s2hZGJNZfr2VkM7zLmhaU5s=;
 b=rqft5Mj0KCsW9vZya7OZKYwB1CwZqME6EYitxw3JnZiZ414y0MmrPTMvv9PebZ+D+w
 7MyG8n2InbFaHw9dDcEctQzpOOP1btk/2qsalW4BVO5WiXug7TGWxkn+oGHG6b+bX0uU
 OjNtsX/jM0w/hf1U6DNvnFh/QQScOic2sVuQQKYdRWnNLaAwSkT59C0Yjx1A5IVcl9bF
 qkMdjJ1fd46+hlhvgUKouYC4XUNItVTMtBCGKbptivea7AlJ5VDegBSbtW3gPWVd4gwn
 /8peHcgvMuIcvByoNZdbhFF4J7TvfL46LW8vs13eDMGPTcXnoRB0LHkz1W+oN6tozeuK
 dkJA==
X-Forwarded-Encrypted: i=1;
 AL+hErEUSgfCiQTkEKsYpNwyZ9ziXak2JusSBbO/+u4q7UIPZ4HUKBjzbu9yAAAqK4LqDtAaclCj5HJu8u+uA0cH@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/iXCY+dlahyaI7SdcvOuCFcFGu7tkSbFhM7Gk94n20fPd0o8za
 gxOutUq+BDpwUZ1wvUDyM4CKrg7Id8T0/atOUclullgqPHtSQrwpDj9WkghD9ZYrC5hnKVgjEpz
 1LOrzWOpcbYxKSKrnTRJLgomWppnOKCxr8OyWB6F7KsCcW/Ownw1fdLWaroowE1hvnInb
X-Gm-Gg: AZFdTZeNGJnAeTtXXbHPm3kDQ2ipk91hlQKA4LdNUzleup2dG/Kf9U8bnTHfswZgY9c
 gyFfE6IrBxwh95O3rwEDgHRy69rpspIWV7u48SvhENgt9uQDl/P72T0xqSbiZrAoLkReNUQSh1A
 0EZ0VfwAtC8xV0pxY5mzxQAJf8OI4TrEoXdDJDmPtkugorLWnmVmbFjjqk0TdhAETehrCRiFFwY
 9HN2XdmDEulVB0FzZsnhTH0UfhtEUikbhtp/kJjPcXEqSwWNiIlPkpcygLQrluzZ3TZxnsyzm8g
 szLbSzA6cs1AzFCxZmS/Xy1XRRYwBNaiXsTYFTwIlN5uOYybPjFoareRPMzCS3kk+F+pS+XmZVN
 JUo98xREbh0tcMnKLwPSjnGdKSiQkPMAmfLQu03LaqmodvRTIMOnUoeqI6BWXVQVrdjDSJizcdD
 OizbmFJKDDXO7qpHpc5GToH5NJvQsvwJNBXf0xefM53NQKaVB+isITCpkHOKClTPJFGudA6g5pv
 VMZOdtZ1bKxIpcC8S6CwQGfQaj+Jx60yBUYwsKg05Ml6a0hQAEBOC9APHFyn4oR/ZWbecmG+0iJ
 LWuhMQUzxscx3kccGdOFLbo3XnCjLTPpt49BFqFmYCncBYK753OGPy3VsRz1LzUvdeLRgo7v0tL
 y+IUr1mBU5DoR89ORGTQExlAZljTqVMOlsQbzwwsZxs/p1QsKK33FSO4bxu1+H6JQ+rVJ6mBt23
 NK+TgElzUS70lN6Pu4ulOjiffWNwjk5vSXiZPfjw==
X-Received: by 2002:a17:907:608c:b0:c2e:6a4f:a88b with SMTP id
 a640c23a62f3a-c513a1f5c8cmr2633683866b.0.1796038362617; 
 Mon, 30 Nov 2026 03:32:42 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm59591335f8f.25.2026.11.30.03.32.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:32:42 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 11:32:41 +0000
To: Gianmarco De Gregori <gianmarco@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6
X-Gerrit-Change-Number: 1981
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1981?usp=email>
X-Gerrit-Commit: f326046475476172cc84e4efc8662f6088d22c88
In-Reply-To: <gerrit.1791286452000.I0051effe7f0636e30557d9ce92c50c458002f9e6@gerrit.openvpn.net>
References: <gerrit.1791286452000.I0051effe7f0636e30557d9ce92c50c458002f9e6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkxMjg2NDUyMDAwLkkwMDUxZWZmZTdmMDYzNmUzMDU1N2Q5Y2U5MmM1MGM0NTgwMDJmOWU2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <dcbe7cb85429fcb5f21505622fd57f4de1e1db5c-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXzco-000000003qI-0T76
Subject: [Openvpn-devel] [XL] Change in openvpn[master]: dco: detect local
 kernel capabilities through netlink policies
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 gianmarco@mandelbit.com, openvpn-devel@lists.sourceforge.net,
 ralf@mandelbit.com, antonio@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8563374806095496600=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8563374806095496600==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="5O/iomEOtPE="; charset=UTF-8

--5O/iomEOtPE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1981?usp=3Demail )

Change subject: dco: detect local kernel ca=
pabilities through netlink policies
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

dco: detect local kernel capabilities through netlin=
k policies

The ovpn module lives in the kernel, so the attributes it accep=
ts may
differ from what we were built against=2E CTRL_CMD_GETPOLICY dumps t=
he
validation policy of a family: which attributes each command takes, of
w=
hat type, and for a nested one the sub-policy that validates it=2E

Add a h=
elper to query it, wrapped in dco_probe_capabilities() so the
rest of the t=
ree never talks to netlink itself=2E Answering a requirement
means followin=
g a chain - which policy validates the command, where its
nested attribute =
points if it has one, what type the target attribute
has there=2E One dump =
of the whole family answers every requirement: it is
recorded as it arrives=
 and the chains are followed once it is complete=2E

The answer has three v=
alues rather than two: without "could not ask", a
netlink error would look =
the same as a kernel without the feature=2E

The query needs uapi headers f=
rom 5=2E10 or later=2E Built against older
ones, it is left out and dco_pro=
be_capabilities() reports no capability=2E

No capability is defined yet, s=
o the bitmap comes back empty; the rows
that fill it arrive with the featur=
es that need them=2E The unit test
feeds hand-built dumps to the pass and c=
hecks what each requirement
resolves to=2E

Change-Id: I0051effe7f0636e3055=
7d9ce92c50c458002f9e6
Signed-off-by: Gianmarco De Gregori <gianmarco@mandel=
bit=2Ecom>
Acked-by: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit URL: https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/1981
Message-Id: <20261130090650=2E11956-=
1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-de=
vel@lists=2Esourceforge=2Enet/msg42191=2Ehtml
Signed-off-by: Gert Doering <=
gert@greenie=2Emuc=2Ede>
---
M CMakeLists=2Etxt
M config=2Eh=2Ecmake=2Ein
M=
 configure=2Eac
M src/openvpn/dco=2Eh
M src/openvpn/dco_freebsd=2Ec
M src/o=
penvpn/dco_linux=2Ec
M src/openvpn/dco_win=2Ec
M tests/unit_tests/openvpn/M=
akefile=2Eam
A tests/unit_tests/openvpn/mock_dco_dependencies=2Ec
A tests/u=
nit_tests/openvpn/test_dco=2Ec
10 files changed, 1,002 insertions(+), 0 del=
etions(-)




diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index c6dcf6=
5=2E=2Ef365b44 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -19,=
6 +19,7 @@
 include(CheckLinkerFlag OPTIONAL)
 include(CheckTypeSize)
 incl=
ude(CheckStructHasMember)
+include(CheckCSourceCompiles)
 include(CTest)
 
=
 option(UNSUPPORTED_BUILDS "Allow unsupported builds" OFF)
@@ -205,6 +206,1=
1 @@
     check_symbol_exists(getpeereid "unistd=2Eh;sys/socket=2Eh" HAVE_G=
ETPEEREID)
 endif()
 
+if (ENABLE_LINUXDCO)
+    check_c_source_compiles("#=
include <linux/genetlink=2Eh>
+int main(void) { return CTRL_ATTR_OP_POLICY;=
 }" HAVE_DECL_CTRL_ATTR_OP_POLICY)
+endif ()
+
 check_include_files(grp=2Eh=
 HAVE_GRP_H)
 if (HAVE_GRP_H)
     check_symbol_exists(getgrnam grp=2Eh HAV=
E_GETGRNAM)
@@ -730,6 +736,12 @@
             )
     endif ()
 
+    if (EN=
ABLE_LINUXDCO AND HAVE_DECL_CTRL_ATTR_OP_POLICY)
+        list(APPEND unit_=
tests
+            "test_dco"
+            )
+    endif ()
+
     if (NOT W=
IN32 AND ${ENABLE_PKCS11})
         set(_HAVE_SOFTHSM2 YES)
         find_p=
rogram(P11TOOL p11tool)
@@ -973,6 +985,14 @@
             )
     endif ()
 =

+    if (TARGET test_dco)
+        target_sources(test_dco PRIVATE
+      =
      tests/unit_tests/openvpn/mock_dco_dependencies=2Ec
+            tests=
/unit_tests/openvpn/mock_get_random=2Ec
+            src/openvpn/fdmisc=2Ec=

+            )
+    endif ()
+
     target_compile_definitions(test_dhcp P=
RIVATE DHCP_UNIT_TEST)
     target_sources(test_dhcp PRIVATE
         tests=
/unit_tests/openvpn/mock_get_random=2Ec
diff --git a/config=2Eh=2Ecmake=2Ei=
n b/config=2Eh=2Ecmake=2Ein
index f7818cf=2E=2Eaa21532 100644
--- a/config=
=2Eh=2Ecmake=2Ein
+++ b/config=2Eh=2Ecmake=2Ein
@@ -87,6 +87,9 @@
 /* Defin=
e to 1 if you have the `daemon' function=2E */
 #cmakedefine HAVE_DAEMON
 
=
+/* Define to 1 if linux/genetlink=2Eh has netlink policy introspection (5=
=2E10) */
+#cmakedefine01 HAVE_DECL_CTRL_ATTR_OP_POLICY
+
 /* Define to 1 i=
f you have the <direct=2Eh> header file=2E */
 #cmakedefine HAVE_DIRECT_H
 =

diff --git a/configure=2Eac b/configure=2Eac
index 05fa964=2E=2Eef05253 10=
0644
--- a/configure=2Eac
+++ b/configure=2Eac
@@ -664,6 +664,7 @@
 		;;
 e=
sac
 
+dco_unit_tests=3D"no"
 if test "$enable_dco" !=3D "no"; then
 	enabl=
e_dco_arg=3D"$enable_dco"
 	if test "${enable_iproute2}" =3D "yes"; then
@@=
 -692,6 +693,12 @@
 				OPTIONAL_LIBNL_GENL_CFLAGS=3D"${LIBNL_GENL_CFLAGS}"=

 				OPTIONAL_LIBNL_GENL_LIBS=3D"${LIBNL_GENL_LIBS}"
 
+				dnl
+				dnl N=
etlink policy introspection needs uapi headers from 5=2E10
+				dnl
+				AC=
_CHECK_DECLS([CTRL_ATTR_OP_POLICY], , , [[#include <linux/genetlink=2Eh>]])=

+				dco_unit_tests=3D"${ac_cv_have_decl_CTRL_ATTR_OP_POLICY}"
+
 				AC_D=
EFINE(ENABLE_DCO, 1, [Enable shared data channel offload])
 				AC_MSG_NOTI=
CE([Enabled ovpn-dco (via ovpn kernel module) support for Linux])
 			fi
@@=
 -1340,6 +1347,7 @@
 AC_SUBST([PLUGIN_AUTH_PAM_LIBS])
 
 AM_CONDITIONAL([WI=
N32], [test "${WIN32}" =3D "yes"])
+AM_CONDITIONAL([DCO_UNIT_TESTS], [test =
"${dco_unit_tests}" =3D "yes"])
 AM_CONDITIONAL([GIT_CHECKOUT], [test "${GI=
T_CHECKOUT}" =3D "yes"])
 AM_CONDITIONAL([ENABLE_PLUGIN_AUTH_PAM], [test "$=
{enable_plugin_auth_pam}" =3D "yes"])
 AM_CONDITIONAL([ENABLE_PLUGIN_DOWN_R=
OOT], [test "${enable_plugin_down_root}" =3D "yes"])
diff --git a/src/openv=
pn/dco=2Eh b/src/openvpn/dco=2Eh
index c435f8c=2E=2Eb0a8621 100644
--- a/sr=
c/openvpn/dco=2Eh
+++ b/src/openvpn/dco=2Eh
@@ -254,6 +254,17 @@
  */
 bool=

 dco_supports_epoch_data(const struct context *c);
+
+/**
+ * Return a bit=
map of DCO_CAP_* bits describing the negotiable features the
+ * local kern=
el supports=2E Everything DCO does without negotiating is available
+ * reg=
ardless=2E Resolved once and reused; platforms without capability probing
+=
 * return 0=2E
+ *
+ * @return  bitmask of DCO_CAP_* flags; 0 both when the=
 kernel supports none
+ *          of them and when it could not be asked
+=
 */
+unsigned int dco_probe_capabilities(void);
 #else  /* if defined(ENABL=
E_DCO) */
 
 typedef void *dco_context_t;
@@ -388,5 +399,11 @@
 {
     retu=
rn false;
 }
+
+static inline unsigned int
+dco_probe_capabilities(void)
+{=

+    return 0;
+}
 #endif /* defined(ENABLE_DCO) */
 #endif /* ifndef DCO_=
H */
diff --git a/src/openvpn/dco_freebsd=2Ec b/src/openvpn/dco_freebsd=2Ec=

index 6701d21=2E=2Eb85b32c 100644
--- a/src/openvpn/dco_freebsd=2Ec
+++ b/=
src/openvpn/dco_freebsd=2Ec
@@ -707,6 +707,12 @@
     return 0;
 }
 
+unsig=
ned int
+dco_probe_capabilities(void)
+{
+    return 0;
+}
+
 bool
 dco_ava=
ilable(msglvl_t msglevel)
 {
diff --git a/src/openvpn/dco_linux=2Ec b/src/o=
penvpn/dco_linux=2Ec
index b1d191e=2E=2E87130cd 100644
--- a/src/openvpn/dc=
o_linux=2Ec
+++ b/src/openvpn/dco_linux=2Ec
@@ -99,6 +99,360 @@
     return=
 ret;
 }
 
+/* What the local kernel supports=2E It cannot change while we =
run, so the first
+ * caller resolves it and the rest just read it=2E */
+s=
tatic unsigned int dco_caps =3D 0;
+static bool dco_caps_resolved =3D false=
;
+
+#if HAVE_DECL_CTRL_ATTR_OP_POLICY
+/*
+ * Netlink policy introspection=
: the ovpn module lives in the kernel, so the
+ * attributes it accepts may=
 differ from what we were built against=2E
+ * CTRL_CMD_GETPOLICY says whic=
h attributes each command takes and of what type=2E
+ */
+
+/* One row per =
capability, all resolved from the same dump=2E A row can
+ * only ask for a=
n attribute the dump reports: UNSPEC and REJECT ones never
+ * appear, and =
before Linux 7=2E4 neither do BE16/BE32 ones (b785f5c56fb3)=2E */
+struct o=
vpn_cap_req
+{
+    uint16_t cmd;
+    uint16_t nested_attr; /* 0 if target=
_attr is not nested */
+    uint16_t target_attr;
+    int expected_type;
+=
};
+
+/** the outcome of resolving one capability requirement */
+enum ovpn=
_cap_status
+{
+    OVPN_CAP_UNKNOWN,     /**< the question could not be as=
ked */
+    OVPN_CAP_SUPPORTED,   /**< the kernel accepts the attribute */
=
+    OVPN_CAP_UNSUPPORTED, /**< the kernel answered, and does not accept it=
 */
+};
+
+/* The command map is kept with the policies under this index: t=
here `id` is a
+ * command and `nested` the policy of its doit=2E -1 means =
"not reported"=2E */
+#define OVPN_CAP_CMD_MAP (-2)
+
+/* ovpn on Linux 7=
=2E3 reports 77 links */
+#define OVPN_CAP_INITIAL_LINKS 128
+
+/* inside `=
policy`, attribute `id` has type `type` and, if nested, is
+ * validated by=
 policy `nested` */
+struct ovpn_cap_link
+{
+    int policy;
+    uint16_t=
 id;
+    int type;
+    int nested;
+};
+
+struct ovpn_cap_query
+{
+    s=
truct ovpn_cap_link *links;
+    size_t n_links;
+    size_t max_links;
+
+=
    bool cmd_map; /* the dump carried a command map */
+    int err;      /=
* a message we could not parse, or no memory to record it */
+};
+
+static =
struct nla_policy ovpn_cap_ctrl_policy[CTRL_ATTR_MAX + 1] =3D {
+    [CTRL_=
ATTR_POLICY] =3D { =2Etype =3D NLA_NESTED },
+    [CTRL_ATTR_OP_POLICY] =3D=
 { =2Etype =3D NLA_NESTED },
+};
+
+static struct nla_policy ovpn_cap_op_po=
licy[CTRL_ATTR_POLICY_DUMP_MAX + 1] =3D {
+    [CTRL_ATTR_POLICY_DO] =3D { =
=2Etype =3D NLA_U32 },
+};
+
+static struct nla_policy ovpn_cap_attr_policy=
[NL_POLICY_TYPE_ATTR_MAX + 1] =3D {
+    [NL_POLICY_TYPE_ATTR_TYPE] =3D { =
=2Etype =3D NLA_U32 },
+    [NL_POLICY_TYPE_ATTR_POLICY_IDX] =3D { =2Etype =
=3D NLA_U32 },
+};
+
+static int
+ovpn_cap_add_link(struct ovpn_cap_query *=
query, int policy, uint16_t id, int type, int nested)
+{
+    if (query->n_=
links =3D=3D query->max_links)
+    {
+        size_t max_links =3D query->=
max_links ? 2 * query->max_links : OVPN_CAP_INITIAL_LINKS;
+        struct =
ovpn_cap_link *links =3D realloc(query->links, max_links * sizeof(*links));=

+        if (!links)
+        {
+            return -NLE_NOMEM;
+        }=

+
+        query->links =3D links;
+        query->max_links =3D max_links=
;
+    }
+
+    query->links[query->n_links++] =3D (struct ovpn_cap_link){ =
policy, id, type, nested };
+
+    return 0;
+}
+
+static const struct ovpn=
_cap_link *
+ovpn_cap_find(const struct ovpn_cap_query *query, int policy, =
uint16_t id)
+{
+    for (size_t i =3D 0; i < query->n_links; i++)
+    {
+=
        if (query->links[i]=2Epolicy =3D=3D policy && query->links[i]=2Eid =
=3D=3D id)
+        {
+            return &query->links[i];
+        }
+   =
 }
+
+    return NULL;
+}
+
+/*
+ * One message of the dump carries either =
the command map or a slice of one
+ * policy=2E Everything is recorded and =
the chain is followed only once the
+ * dump is complete, so the order of t=
he messages does not matter=2E
+ */
+static int
+ovpn_cap_query_cb(struct n=
l_msg *msg, void *arg)
+{
+    struct ovpn_cap_query *query =3D arg;
+    s=
truct nlattr *tb[CTRL_ATTR_MAX + 1];
+    const struct genlmsghdr *ghdr =3D=
 nlmsg_data(nlmsg_hdr(msg));
+
+    query->err =3D nla_parse(tb, CTRL_ATTR_=
MAX, genlmsg_attrdata(ghdr, 0),
+                           genlmsg_attrlen=
(ghdr, 0), ovpn_cap_ctrl_policy);
+    if (query->err)
+    {
+        retu=
rn NL_STOP;
+    }
+
+    /* CTRL_ATTR_OP_POLICY: which policy validates th=
e doit of each command */
+    if (tb[CTRL_ATTR_OP_POLICY])
+    {
+       =
 const struct nlattr *nla_cmd;
+        int rem_cmd;
+
+        query->cmd_=
map =3D true;
+
+        nla_for_each_nested(nla_cmd, tb[CTRL_ATTR_OP_POLIC=
Y], rem_cmd)
+        {
+            struct nlattr *tb_cmd[CTRL_ATTR_POLICY=
_DUMP_MAX + 1];
+
+            query->err =3D nla_parse(tb_cmd, CTRL_ATTR_P=
OLICY_DUMP_MAX, nla_data(nla_cmd),
+                                   nla_=
len(nla_cmd), ovpn_cap_op_policy);
+            if (query->err)
+          =
  {
+                return NL_STOP;
+            }
+
+            if (tb_c=
md[CTRL_ATTR_POLICY_DO])
+            {
+                query->err =3D ovp=
n_cap_add_link(query, OVPN_CAP_CMD_MAP, (uint16_t)nla_type(nla_cmd),
+     =
                                          -1, (int)nla_get_u32(tb_cmd[CTRL_=
ATTR_POLICY_DO]));
+                if (query->err)
+                {
+   =
                 return NL_STOP;
+                }
+            }
+       =
 }
+    }
+
+    /* CTRL_ATTR_POLICY: which attributes each policy accepts =
*/
+    if (!tb[CTRL_ATTR_POLICY])
+    {
+        return NL_OK;
+    }
+
+=
    const struct nlattr *nla_policy;
+    int rem_policy;
+
+    nla_for_ea=
ch_nested(nla_policy, tb[CTRL_ATTR_POLICY], rem_policy)
+    {
+        str=
uct nlattr *nla_attr;
+        int rem_attr;
+        int policy_id =3D nla=
_type(nla_policy);
+
+        nla_for_each_nested(nla_attr, nla_policy, rem=
_attr)
+        {
+            struct nlattr *tb_attr[NL_POLICY_TYPE_ATTR_M=
AX + 1];
+            int attr_id =3D nla_type(nla_attr);
+            int =
type =3D -1;
+            int nested =3D -1;
+
+            query->err =3D =
nla_parse_nested(tb_attr, NL_POLICY_TYPE_ATTR_MAX, nla_attr,
+             =
                             ovpn_cap_attr_policy);
+            if (query-=
>err)
+            {
+                return NL_STOP;
+            }
+
+   =
         if (tb_attr[NL_POLICY_TYPE_ATTR_TYPE])
+            {
+           =
     type =3D (int)nla_get_u32(tb_attr[NL_POLICY_TYPE_ATTR_TYPE]);
+       =
     }
+            if (tb_attr[NL_POLICY_TYPE_ATTR_POLICY_IDX])
+         =
   {
+                nested =3D (int)nla_get_u32(tb_attr[NL_POLICY_TYPE_AT=
TR_POLICY_IDX]);
+            }
+
+            query->err =3D ovpn_cap_add_=
link(query, policy_id, (uint16_t)attr_id, type, nested);
+            if (q=
uery->err)
+            {
+                return NL_STOP;
+            }
+=
        }
+    }
+
+    return NL_OK;
+}
+
+/* Dump the policies of the fam=
ily into query->links=2E Returns 0, or the
+ * netlink error that kept us f=
rom reading it all=2E */
+static int
+ovpn_cap_ask(struct ovpn_cap_query *q=
uery)
+{
+    struct nl_msg *nl_msg =3D NULL;
+    int ret =3D 0;
+
+    st=
ruct nl_sock *nl_sock =3D nl_socket_alloc();
+    if (!nl_sock)
+    {
+   =
     return -NLE_NOMEM;
+    }
+
+    ret =3D genl_connect(nl_sock);
+    i=
f (ret < 0)
+    {
+        goto out;
+    }
+    set_cloexec(nl_socket_get=
_fd(nl_sock));
+
+    nl_msg =3D nlmsg_alloc();
+    if (!nl_msg)
+    {
+ =
       ret =3D -NLE_NOMEM;
+        goto out;
+    }
+
+    /* nlctrl has a=
 fixed family id, so there is nothing to resolve first=2E
+     * Unlike CT=
RL_CMD_GETFAMILY, CTRL_CMD_GETPOLICY does not load the module:
+     * this=
 relies on dco_available() having resolved the family already=2E */
+    if=
 (!genlmsg_put(nl_msg, NL_AUTO_PORT, NL_AUTO_SEQ, GENL_ID_CTRL, 0, NLM_F_DU=
MP,
+                     CTRL_CMD_GETPOLICY, 0))
+    {
+        ret =3D -=
NLE_MSGSIZE;
+        goto out;
+    }
+
+    ret =3D nla_put_string(nl_msg=
, CTRL_ATTR_FAMILY_NAME, OVPN_FAMILY_NAME);
+    if (ret < 0)
+    {
+     =
   goto out;
+    }
+
+    ret =3D nl_socket_modify_cb(nl_sock, NL_CB_VALID=
, NL_CB_CUSTOM, ovpn_cap_query_cb, query);
+    if (ret < 0)
+    {
+      =
  goto out;
+    }
+
+    ret =3D nl_send_auto(nl_sock, nl_msg);
+    if (r=
et < 0)
+    {
+        goto out;
+    }
+
+    ret =3D nl_recvmsgs_default=
(nl_sock);
+    if (ret >=3D 0)
+    {
+        ret =3D query->err;
+    }
=
+
+out:
+    nlmsg_free(nl_msg);
+    nl_socket_free(nl_sock);
+
+    retur=
n ret < 0 ? ret : 0;
+}
+
+/*
+ * Decide whether the kernel supports the re=
quirement, from the links the pass
+ * collected=2E A link the kernel never=
 mentioned is a no=2E A dump without a
+ * command map is not an answer eit=
her way, and is reported as such, but the
+ * capability stays off just the=
 same=2E
+ */
+static enum ovpn_cap_status
+ovpn_cap_resolve(const struct o=
vpn_cap_query *query, const struct ovpn_cap_req *req)
+{
+    /* no command=
 map: the dump cannot say which policy validates the command */
+    if (!q=
uery->cmd_map)
+    {
+        return OVPN_CAP_UNKNOWN;
+    }
+
+    /* a =
link is missing: the command, the container or the target is not there */
+=
    const struct ovpn_cap_link *link =3D ovpn_cap_find(query, OVPN_CAP_CMD_=
MAP, req->cmd);
+    if (link && req->nested_attr)
+    {
+        link =3D=
 ovpn_cap_find(query, link->nested, req->nested_attr);
+    }
+    if (link=
)
+    {
+        link =3D ovpn_cap_find(query, link->nested, req->target_a=
ttr);
+    }
+    if (!link)
+    {
+        return OVPN_CAP_UNSUPPORTED;
+=
    }
+
+    /* the whole chain is there: a yes only if the attribute has t=
he type we
+     * would be writing into it */
+    return (link->type =3D=
=3D req->expected_type) ? OVPN_CAP_SUPPORTED : OVPN_CAP_UNSUPPORTED;
+}
+
+=
unsigned int
+dco_probe_capabilities(void)
+{
+    if (dco_caps_resolved)
+=
    {
+        return dco_caps;
+    }
+
+    /* no capability is defined y=
et: resolve one whose answer we already know */
+    static const struct ov=
pn_cap_req self_test =3D { OVPN_CMD_PEER_NEW, OVPN_A_PEER,
+               =
                                    OVPN_A_PEER_ID, NL_ATTR_TYPE_U32 };
+  =
  struct ovpn_cap_query query;
+    CLEAR(query);
+    int err =3D ovpn_cap=
_ask(&query);
+    enum ovpn_cap_status status =3D err ? OVPN_CAP_UNKNOWN :=
 ovpn_cap_resolve(&query, &self_test);
+    free(query=2Elinks);
+
+    msg=
(D_DCO_DEBUG, "%s: policy introspection self-test: %s (status %d, err %d)",=
 __func__,
+        status =3D=3D OVPN_CAP_SUPPORTED ? "ok" : "unexpected",=
 (int)status, err);
+
+    dco_caps_resolved =3D true;
+    msg(D_DCO_DEBUG=
, "%s: DCO local capabilities: 0x%x", __func__, dco_caps);
+
+    return dc=
o_caps;
+}
+
+#else  /* if HAVE_DECL_CTRL_ATTR_OP_POLICY */
+
+unsigned int=

+dco_probe_capabilities(void)
+{
+    if (!dco_caps_resolved)
+    {
+    =
    msg(D_DCO_DEBUG,
+            "%s: built without netlink policy introsp=
ection, no DCO capability can be detected",
+            __func__);
+      =
  dco_caps_resolved =3D true;
+    }
+
+    return dco_caps;
+}
+
+#endif /=
* if HAVE_DECL_CTRL_ATTR_OP_POLICY */
+
 static struct nl_msg *
 ovpn_dco_n=
lmsg_create(const dco_context_t *dco, uint8_t cmd)
 {
@@ -424,6 +778,12 @@
=
 {
     dco->ovpn_dco_id =3D resolve_ovpn_netlink_id(M_FATAL);
 
+    /* no=
thing consumes the bitmap yet; resolve it here to exercise the path */
+   =
 if (check_debug_level(D_DCO_DEBUG))
+    {
+        dco_probe_capabilities=
();
+    }
+
     dco->nl_sock =3D nl_socket_alloc();
 
     if (!dco->nl_s=
ock)
diff --git a/src/openvpn/dco_win=2Ec b/src/openvpn/dco_win=2Ec
index 8=
a896e8=2E=2Ef0a839c 100644
--- a/src/openvpn/dco_win=2Ec
+++ b/src/openvpn/=
dco_win=2Ec
@@ -612,6 +612,12 @@
     return 0;
 }
 
+unsigned int
+dco_pro=
be_capabilities(void)
+{
+    return 0;
+}
+
 bool
 dco_available(msglvl_t =
msglevel)
 {
diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/un=
it_tests/openvpn/Makefile=2Eam
index b06ae5e=2E=2Ede498d2 100644
--- a/test=
s/unit_tests/openvpn/Makefile=2Eam
+++ b/tests/unit_tests/openvpn/Makefile=
=2Eam
@@ -40,6 +40,12 @@
 endif
 endif
 
+if HAVE_SITNL
+if DCO_UNIT_TESTS
=
+test_binaries +=3D dco_testdriver
+endif
+endif
+
 if !CROSS_COMPILING
 TE=
STS =3D $(test_binaries)
 endif
@@ -454,4 +460,16 @@
 	$(top_srcdir)/src/op=
envpn/run_command=2Ec \
 	$(top_srcdir)/src/openvpn/socket_util=2Ec
 
+dco_=
testdriver_CFLAGS  =3D \
+	-I$(top_srcdir)/include -I$(top_srcdir)/src/comp=
at -I$(top_srcdir)/src/openvpn \
+	@TEST_CFLAGS@ $(OPTIONAL_CRYPTO_CFLAGS)
=
+dco_testdriver_LDFLAGS =3D @TEST_LDFLAGS@ $(OPTIONAL_CRYPTO_LIBS)
+dco_tes=
tdriver_SOURCES =3D test_dco=2Ec \
+	mock_msg=2Ec mock_msg=2Eh mock_dco_dep=
endencies=2Ec mock_get_random=2Ec test_common=2Eh \
+	$(top_srcdir)/src/com=
pat/compat-strlcpy=2Ec \
+	$(top_srcdir)/src/openvpn/buffer=2Ec \
+	$(top_s=
rcdir)/src/openvpn/fdmisc=2Ec \
+	$(top_srcdir)/src/openvpn/platform=2Ec \
=
+	$(top_srcdir)/src/openvpn/win32-util=2Ec
+
 build-tests-local: $(check_PR=
OGRAMS)
diff --git a/tests/unit_tests/openvpn/mock_dco_dependencies=2Ec b/t=
ests/unit_tests/openvpn/mock_dco_dependencies=2Ec
new file mode 100644
inde=
x 0000000=2E=2Ee7f20f5
--- /dev/null
+++ b/tests/unit_tests/openvpn/mock_dc=
o_dependencies=2Ec
@@ -0,0 +1,80 @@
+/*
+ *  OpenVPN -- An application to s=
ecurely tunnel IP networks
+ *             over a single UDP port, with sup=
port for SSL/TLS-based
+ *             session authentication and key excha=
nge,
+ *             packet encryption, packet authentication, and
+ *     =
        packet compression=2E
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc =
<sales@openvpn=2Enet>
+ *  Copyright (C) 2026 Gianmarco De Gregori <gianmar=
co@mandelbit=2Ecom>
+ *
+ *  This program is free software; you can redistr=
ibute it and/or modify
+ *  it under the terms of the GNU General Public Li=
cense version 2
+ *  as published by the Free Software Foundation=2E
+ *
+ =
*  This program is distributed in the hope that it will be useful,
+ *  but=
 WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTAB=
ILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Publ=
ic License for more details=2E
+ *
+ *  You should have received a copy of =
the GNU General Public License along
+ *  with this program; if not, see <h=
ttps://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+/*
+ *  Stubs for what dco_lin=
ux=2Ec drags in but capability probing never reaches:
+ *  the data path, t=
he event loop and the signal machinery=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#in=
clude "config=2Eh"
+#endif
+
+#include "syshead=2Eh"
+#include "dco=2Eh"
+#=
include "crypto_backend=2Eh"
+#include "forward=2Eh"
+#include "multi=2Eh"
=
+#include "networking=2Eh"
+#include "socket_util=2Eh"
+
+void
+multi_proce=
ss_incoming_dco(dco_context_t *dco)
+{
+}
+
+void
+process_incoming_dco(dco=
_context_t *dco)
+{
+}
+
+void
+register_signal(struct signal_info *si, int=
 signum, const char *signal_text)
+{
+}
+
+int
+net_iface_new(const openvpn=
_net_ctx_t *ctx, const openvpn_net_iface_t *iface, const char *type,
+     =
         const void *arg)
+{
+    return 0;
+}
+
+int
+net_iface_del(const =
openvpn_net_ctx_t *ctx, const openvpn_net_iface_t *iface)
+{
+    return 0;=

+}
+
+unsigned int
+cipher_kt_key_size(const char *ciphername)
+{
+    ret=
urn 0;
+}
+
+const char *
+print_sockaddr_ex(const struct sockaddr *addr, c=
onst char *separator, const unsigned int flags,
+                  struct g=
c_arena *gc)
+{
+    return "[mock]";
+}
diff --git a/tests/unit_tests/open=
vpn/test_dco=2Ec b/tests/unit_tests/openvpn/test_dco=2Ec
new file mode 1006=
44
index 0000000=2E=2E1be7ffe
--- /dev/null
+++ b/tests/unit_tests/openvpn/=
test_dco=2Ec
@@ -0,0 +1,484 @@
+/*
+ *  OpenVPN -- An application to secure=
ly tunnel IP networks
+ *             over a single UDP port, with support =
for SSL/TLS-based
+ *             session authentication and key exchange,
=
+ *             packet encryption, packet authentication, and
+ *          =
   packet compression=2E
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sale=
s@openvpn=2Enet>
+ *  Copyright (C) 2026 Gianmarco De Gregori <gianmarco@ma=
ndelbit=2Ecom>
+ *
+ *  This program is free software; you can redistribute=
 it and/or modify
+ *  it under the terms of the GNU General Public License=
 version 2
+ *  as published by the Free Software Foundation=2E
+ *
+ *  Th=
is program is distributed in the hope that it will be useful,
+ *  but WITH=
OUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY=
 or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Public Li=
cense for more details=2E
+ *
+ *  You should have received a copy of the G=
NU General Public License along
+ *  with this program; if not, see <https:=
//www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+/*
+ *  Unit tests for the DCO capa=
bility queries=2E
+ *
+ *  Resolving a requirement is a pass over a policy =
dump that records what it
+ *  reports, followed by a walk along what the p=
ass recorded=2E The pass is fed
+ *  dumps built by hand, which cover what =
would otherwise need a particular
+ *  kernel=2E
+ */
+
+#ifdef HAVE_CONFIG=
_H
+#include "config=2Eh"
+#endif
+
+#include "syshead=2Eh"
+
+#include <st=
darg=2Eh>
+#include <setjmp=2Eh>
+#include <cmocka=2Eh>
+
+#include "dco_li=
nux=2Ec"
+
+#define CMD_POLICY   4
+#define SUB_POLICY   9
+#define OTHER_P=
OLICY 7
+
+static const struct ovpn_cap_req test_req =3D { =2Ecmd =3D OVPN_=
CMD_PEER_NEW,
+                                              =2Enested_attr=
 =3D OVPN_A_PEER,
+                                              =2Etarget_=
attr =3D OVPN_A_PEER_KEEPALIVE_INTERVAL,
+                                 =
             =2Eexpected_type =3D NL_ATTR_TYPE_U32 };
+
+/* the same requir=
ement without a container: the target sits in the command's
+ * own policy =
*/
+static const struct ovpn_cap_req flat_req =3D { =2Ecmd =3D OVPN_CMD_PEE=
R_NEW,
+                                              =2Enested_attr =3D 0,=

+                                              =2Etarget_attr =3D OVPN_A_I=
FINDEX,
+                                              =2Eexpected_type =3D=
 NL_ATTR_TYPE_U32 };
+
+static struct ovpn_cap_query
+new_query(void)
+{
+ =
   struct ovpn_cap_query query;
+
+    CLEAR(query);
+    return query;
+}
=
+
+/* a CTRL_ATTR_OP_POLICY message saying which policy validates `cmd` */
=
+static struct nl_msg *
+msg_op_policy(uint16_t cmd, uint32_t do_policy)
+{=

+    struct nl_msg *msg =3D nlmsg_alloc();
+    struct nlattr *ops, *op;
+=

+    assert_non_null(msg);
+    assert_non_null(genlmsg_put(msg, NL_AUTO_P=
ORT, NL_AUTO_SEQ, 0, 0, 0, CTRL_CMD_GETPOLICY, 0));
+
+    ops =3D nla_nest=
_start(msg, CTRL_ATTR_OP_POLICY);
+    op =3D nla_nest_start(msg, cmd);
+  =
  assert_int_equal(nla_put_u32(msg, CTRL_ATTR_POLICY_DO, do_policy), 0);
+ =
   nla_nest_end(msg, op);
+    nla_nest_end(msg, ops);
+
+    return msg;
+=
}
+
+/* one attribute of a policy: its id, which field of its descriptor to=
 set,
+ * and the value to put there */
+struct attr_desc
+{
+    uint16_t =
attr_id;
+    int field;
+    uint32_t value;
+};
+
+/* a CTRL_ATTR_POLICY =
message describing `n` attributes of one policy */
+static struct nl_msg *
=
+msg_policy_attrs(uint16_t policy_id, const struct attr_desc *descs, size_t=
 n)
+{
+    struct nl_msg *msg =3D nlmsg_alloc();
+    struct nlattr *polic=
ies, *policy;
+
+    assert_non_null(msg);
+    assert_non_null(genlmsg_put=
(msg, NL_AUTO_PORT, NL_AUTO_SEQ, 0, 0, 0, CTRL_CMD_GETPOLICY, 0));
+
+    p=
olicies =3D nla_nest_start(msg, CTRL_ATTR_POLICY);
+    policy =3D nla_nest=
_start(msg, policy_id);
+    for (size_t i =3D 0; i < n; i++)
+    {
+     =
   struct nlattr *attr =3D nla_nest_start(msg, descs[i]=2Eattr_id);
+      =
  assert_int_equal(nla_put_u32(msg, descs[i]=2Efield, descs[i]=2Evalue), 0)=
;
+        nla_nest_end(msg, attr);
+    }
+    nla_nest_end(msg, policy);
=
+    nla_nest_end(msg, policies);
+
+    return msg;
+}
+
+/* the shape the=
 kernel actually sends: one attribute per message */
+static struct nl_msg =
*
+msg_policy_attr(uint16_t policy_id, uint16_t attr_id, int field, uint32_=
t value)
+{
+    const struct attr_desc one =3D { attr_id, field, value };
=
+
+    return msg_policy_attrs(policy_id, &one, 1);
+}
+
+static void
+feed=
(struct ovpn_cap_query *query, struct nl_msg *msg)
+{
+    assert_int_equal=
(ovpn_cap_query_cb(msg, query), NL_OK);
+    nlmsg_free(msg);
+}
+
+/* Walk=
 the whole chain, with both policies carrying attributes we are not
+ * aft=
er and the ones we are neither first nor last, so that the pass has to
+ * =
skip past them rather than stop at the first mismatch=2E */
+static void
+f=
eed_full_chain(struct ovpn_cap_query *query)
+{
+    const struct attr_desc=
 cmd_attrs[] =3D {
+        { OVPN_A_IFINDEX, NL_POLICY_TYPE_ATTR_TYPE, NL_=
ATTR_TYPE_U32 },
+        { OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX, SU=
B_POLICY },
+        { OVPN_A_KEYCONF, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TY=
PE_NESTED },
+    };
+    const struct attr_desc sub_attrs[] =3D {
+       =
 { OVPN_A_PEER_ID, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 },
+        {=
 OVPN_A_PEER_REMOTE_PORT, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U16 },
+  =
      { test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 =
},
+        { OVPN_A_PEER_LOCAL_PORT, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYP=
E_U16 },
+    };
+
+    feed(query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_PO=
LICY));
+    feed(query, msg_policy_attrs(CMD_POLICY, cmd_attrs, SIZE(cmd_a=
ttrs)));
+    feed(query, msg_policy_attrs(SUB_POLICY, sub_attrs, SIZE(sub_=
attrs)));
+}
+
+/* the map tells us which policy validates the command we a=
sked about */
+static void
+test_reads_command_policy(void **state)
+{
+   =
 struct ovpn_cap_query query =3D new_query();
+
+    feed(&query, msg_op_po=
licy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    const struct ovpn_cap_link *link=
 =3D ovpn_cap_find(&query, OVPN_CAP_CMD_MAP, OVPN_CMD_PEER_NEW);
+    asser=
t_non_null(link);
+    assert_int_equal(link->nested, CMD_POLICY);
+    fre=
e(query=2Elinks);
+}
+
+/* and not about another one */
+static void
+test_=
ignores_other_command(void **state)
+{
+    struct ovpn_cap_query query =3D=
 new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_DEL, CMD_POLI=
CY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_=
TYPE_ATTR_POLICY_IDX,
+                                 SUB_POLICY));
+    =
feed(&query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr, NL_POLICY_=
TYPE_ATTR_TYPE,
+                                 NL_ATTR_TYPE_U32));
+    =
assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPORTED)=
;
+    free(query=2Elinks);
+}
+
+/* the nested attribute of that policy po=
ints at the sub-policy */
+static void
+test_follows_nested_attribute(void =
**state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    feed(&=
query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&query, msg=
_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+    =
                             SUB_POLICY));
+    const struct ovpn_cap_link =
*link =3D ovpn_cap_find(&query, CMD_POLICY, OVPN_A_PEER);
+    assert_non_n=
ull(link);
+    assert_int_equal(link->nested, SUB_POLICY);
+    free(query=
=2Elinks);
+}
+
+/* an attribute id only means something inside its own pol=
icy, so the same
+ * number elsewhere says nothing about our question: a co=
mmand policy without
+ * the container is a no, whatever comes after it */
=
+static void
+test_ignores_nested_attribute_elsewhere(void **state)
+{
+   =
 struct ovpn_cap_query query =3D new_query();
+
+    feed(&query, msg_op_po=
licy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD=
_POLICY, OVPN_A_IFINDEX, NL_POLICY_TYPE_ATTR_TYPE,
+                       =
          NL_ATTR_TYPE_U32));
+    feed(&query, msg_policy_attr(OTHER_POLIC=
Y, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                          =
       SUB_POLICY));
+    feed(&query, msg_policy_attr(SUB_POLICY, test_req=
=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                                =
 NL_ATTR_TYPE_U32));
+    assert_int_equal(ovpn_cap_resolve(&query, &test_r=
eq), OVPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* the type of =
the target attribute is read in the sub-policy */
+static void
+test_reads_=
target_type(void **state)
+{
+    struct ovpn_cap_query query =3D new_query=
();
+
+    feed_full_chain(&query);
+    const struct ovpn_cap_link *link =
=3D ovpn_cap_find(&query, SUB_POLICY, test_req=2Etarget_attr);
+    assert_=
non_null(link);
+    assert_int_equal(link->type, NL_ATTR_TYPE_U32);
+    f=
ree(query=2Elinks);
+}
+
+/* and the same holds for the target attribute: a=
 type read off some other
+ * policy is not an answer to what we asked */
+=
static void
+test_ignores_target_attribute_elsewhere(void **state)
+{
+    =
struct ovpn_cap_query query =3D new_query();
+
+    feed(&query, msg_op_pol=
icy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD_=
POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                     =
            SUB_POLICY));
+    feed(&query, msg_policy_attr(OTHER_POLICY, t=
est_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                         =
        NL_ATTR_TYPE_U32));
+    assert_int_equal(ovpn_cap_resolve(&query, =
&test_req), OVPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* the c=
ommand's own policy does get read, so the target attribute has to be
+ * tu=
rned away there too: the same id there is a different attribute */
+static =
void
+test_ignores_target_attribute_in_command_policy(void **state)
+{
+   =
 struct ovpn_cap_query query =3D new_query();
+
+    feed(&query, msg_op_po=
licy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD=
_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                    =
             SUB_POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, te=
st_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                          =
       NL_ATTR_TYPE_U32));
+    assert_int_equal(ovpn_cap_resolve(&query, &=
test_req), OVPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* the su=
b-policy is read too, so the nested attribute has to be turned away
+ * the=
re as well */
+static void
+test_ignores_nested_attribute_in_sub_policy(voi=
d **state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    feed=
(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&query, m=
sg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+  =
                               SUB_POLICY));
+    feed(&query, msg_policy_a=
ttr(SUB_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+             =
                    OTHER_POLICY));
+    feed(&query, msg_policy_attr(OTHER=
_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+               =
                  NL_ATTR_TYPE_U32));
+    assert_int_equal(ovpn_cap_resolv=
e(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+=

+/* an attribute that is there but not as a nest has nothing to follow */
=
+static void
+test_nested_attribute_without_policy_idx(void **state)
+{
+  =
  struct ovpn_cap_query query =3D new_query();
+
+    feed(&query, msg_op_p=
olicy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr(CM=
D_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_TYPE,
+                         =
        NL_ATTR_TYPE_U32));
+    feed(&query, msg_policy_attr(SUB_POLICY, t=
est_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                         =
        NL_ATTR_TYPE_U32));
+    assert_int_equal(ovpn_cap_resolve(&query, =
&test_req), OVPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* and o=
ne that is a nest says nothing about the type we are after */
+static void
=
+test_target_attribute_without_type(void **state)
+{
+    struct ovpn_cap_q=
uery query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER=
_NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PE=
ER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                                 SUB_P=
OLICY));
+    feed(&query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_at=
tr,
+                                 NL_POLICY_TYPE_ATTR_POLICY_IDX, OTHER=
_POLICY));
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_=
CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* a flat requirement nee=
ds no hop: the command's policy is where to look */
+static void
+test_flat=
_requirement_reads_command_policy(void **state)
+{
+    struct ovpn_cap_que=
ry query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_N=
EW, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, flat_req=2E=
target_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                                 NL=
_ATTR_TYPE_U32));
+    assert_int_equal(ovpn_cap_resolve(&query, &flat_req)=
, OVPN_CAP_SUPPORTED);
+    free(query=2Elinks);
+}
+
+/* and an absent one=
 is a plain no */
+static void
+test_flat_requirement_absent_is_unsupported=
(void **state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    =
feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&quer=
y, msg_policy_attr(OTHER_POLICY, flat_req=2Etarget_attr, NL_POLICY_TYPE_ATT=
R_TYPE,
+                                 NL_ATTR_TYPE_U32));
+    assert_i=
nt_equal(ovpn_cap_resolve(&query, &flat_req), OVPN_CAP_UNSUPPORTED);
+    f=
ree(query=2Elinks);
+}
+
+/* a message we cannot parse stops the pass with =
an error, rather than
+ * leaving a hole that would read as a no */
+static=
 void
+test_malformed_message_stops(void **state)
+{
+    struct ovpn_cap_q=
uery query =3D new_query();
+    struct nl_msg *msg =3D nlmsg_alloc();
+   =
 struct nlattr *ops, *op;
+
+    assert_non_null(msg);
+    assert_non_null=
(genlmsg_put(msg, NL_AUTO_PORT, NL_AUTO_SEQ, 0, 0, 0, CTRL_CMD_GETPOLICY, 0=
));
+    ops =3D nla_nest_start(msg, CTRL_ATTR_OP_POLICY);
+    op =3D nla_=
nest_start(msg, OVPN_CMD_PEER_NEW);
+    assert_int_equal(nla_put_u16(msg, =
CTRL_ATTR_POLICY_DO, CMD_POLICY), 0);
+    nla_nest_end(msg, op);
+    nla_=
nest_end(msg, ops);
+
+    assert_int_equal(ovpn_cap_query_cb(msg, &query),=
 NL_STOP);
+    assert_true(query=2Eerr < 0);
+    assert_int_equal(query=
=2En_links, 0);
+    nlmsg_free(msg);
+    free(query=2Elinks);
+}
+
+/* no=
thing to read an answer out of is not the same as a "no" */
+static void
+t=
est_resolve_without_command_policy(void **state)
+{
+    struct ovpn_cap_qu=
ery query =3D new_query();
+
+    assert_int_equal(ovpn_cap_resolve(&query,=
 &test_req), OVPN_CAP_UNKNOWN);
+}
+
+/* a kernel that does not nest the at=
tribute simply never mentions it */
+static void
+test_resolve_nested_absen=
t(void **state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+   =
 feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    assert_in=
t_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+    fr=
ee(query=2Elinks);
+}
+
+/* the sub-policy is there but does not define the=
 attribute: the ordinary no */
+static void
+test_resolve_target_absent(voi=
d **state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    feed=
(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&query, m=
sg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+  =
                               SUB_POLICY));
+    assert_int_equal(ovpn_cap=
_resolve(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+    free(query=2Elinks=
);
+}
+
+/* right name, wrong type: not the attribute we would be writing *=
/
+static void
+test_resolve_wrong_type(void **state)
+{
+    struct ovpn_c=
ap_query query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_=
PEER_NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_=
A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                                 S=
UB_POLICY));
+    feed(&query, msg_policy_attr(SUB_POLICY, test_req=2Etarge=
t_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                                 NL_ATTR=
_TYPE_U8));
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN=
_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* and the whole chain, =
from a dump to a yes */
+static void
+test_resolve_complete_chain(void **st=
ate)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    feed_full_=
chain(&query);
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), O=
VPN_CAP_SUPPORTED);
+    free(query=2Elinks);
+}
+
+/* the kernel's order i=
s not relied upon */
+static void
+test_resolve_any_order(void **state)
+{
=
+    struct ovpn_cap_query query =3D new_query();
+
+    feed(&query, msg_p=
olicy_attr(SUB_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+ =
                                NL_ATTR_TYPE_U32));
+    feed(&query, msg_p=
olicy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+      =
                           SUB_POLICY));
+    feed(&query, msg_op_policy(OV=
PN_CMD_PEER_NEW, CMD_POLICY));
+    assert_int_equal(ovpn_cap_resolve(&quer=
y, &test_req), OVPN_CAP_SUPPORTED);
+    free(query=2Elinks);
+}
+
+/* a du=
mp larger than the first allocation */
+static void
+test_resolve_large_dum=
p(void **state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+   =
 for (uint16_t attr_id =3D 1; attr_id <=3D 3 * OVPN_CAP_INITIAL_LINKS; attr=
_id++)
+    {
+        feed(&query, msg_policy_attr(OTHER_POLICY, attr_id, =
NL_POLICY_TYPE_ATTR_TYPE,
+                                     NL_ATTR_TYP=
E_U32));
+    }
+    feed_full_chain(&query);
+    assert_true(query=2En_li=
nks <=3D query=2Emax_links);
+    assert_int_equal(ovpn_cap_resolve(&query,=
 &test_req), OVPN_CAP_SUPPORTED);
+    free(query=2Elinks);
+}
+
+int
+main=
(void)
+{
+    const struct CMUnitTest tests[] =3D {
+        cmocka_unit_t=
est(test_reads_command_policy),
+        cmocka_unit_test(test_ignores_othe=
r_command),
+        cmocka_unit_test(test_follows_nested_attribute),
+    =
    cmocka_unit_test(test_ignores_nested_attribute_elsewhere),
+        cmo=
cka_unit_test(test_reads_target_type),
+        cmocka_unit_test(test_ignor=
es_target_attribute_elsewhere),
+        cmocka_unit_test(test_ignores_targ=
et_attribute_in_command_policy),
+        cmocka_unit_test(test_ignores_nes=
ted_attribute_in_sub_policy),
+        cmocka_unit_test(test_nested_attribu=
te_without_policy_idx),
+        cmocka_unit_test(test_target_attribute_wit=
hout_type),
+        cmocka_unit_test(test_flat_requirement_reads_command_p=
olicy),
+        cmocka_unit_test(test_flat_requirement_absent_is_unsupport=
ed),
+        cmocka_unit_test(test_malformed_message_stops),
+        cmoc=
ka_unit_test(test_resolve_without_command_policy),
+        cmocka_unit_tes=
t(test_resolve_nested_absent),
+        cmocka_unit_test(test_resolve_targe=
t_absent),
+        cmocka_unit_test(test_resolve_wrong_type),
+        cmo=
cka_unit_test(test_resolve_complete_chain),
+        cmocka_unit_test(test_=
resolve_any_order),
+        cmocka_unit_test(test_resolve_large_dump),
+  =
  };
+
+    return cmocka_run_group_tests_name("dco", tests, NULL, NULL);
+=
}

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1981?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerri=
t-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I0051effe7f0636e=
30557d9ce92c50c458002f9e6
Gerrit-Change-Number: 1981
Gerrit-PatchSet: 7
Ger=
rit-Owner: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
Gerrit-Reviewer=
: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2E=
com>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--5O/iomEOtPE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1981?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">dco: detect local kernel capabilit=
ies through netlink policies<br><br>The ovpn module lives in the kernel, so=
 the attributes it accepts may<br>differ from what we were built against=2E=
 CTRL_CMD_GETPOLICY dumps the<br>validation policy of a family: which attri=
butes each command takes, of<br>what type, and for a nested one the sub-pol=
icy that validates it=2E<br><br>Add a helper to query it, wrapped in dco_pr=
obe_capabilities() so the<br>rest of the tree never talks to netlink itself=
=2E Answering a requirement<br>means following a chain - which policy valid=
ates the command, where its<br>nested attribute points if it has one, what =
type the target attribute<br>has there=2E One dump of the whole family answ=
ers every requirement: it is<br>recorded as it arrives and the chains are f=
ollowed once it is complete=2E<br><br>The answer has three values rather th=
an two: without &quot;could not ask&quot;, a<br>netlink error would look th=
e same as a kernel without the feature=2E<br><br>The query needs uapi heade=
rs from 5=2E10 or later=2E Built against older<br>ones, it is left out and =
dco_probe_capabilities() reports no capability=2E<br><br>No capability is d=
efined yet, so the bitmap comes back empty; the rows<br>that fill it arrive=
 with the features that need them=2E The unit test<br>feeds hand-built dump=
s to the pass and checks what each requirement<br>resolves to=2E<br><br>Cha=
nge-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6<br>Signed-off-by: Gianmar=
co De Gregori &lt;gianmarco@mandelbit=2Ecom&gt;<br>Acked-by: Ralf Lici &lt;=
ralf@mandelbit=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/1981<br>Message-Id: &lt;20261130090650=2E11956-1-gert@greenie=2Emuc=
=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Eso=
urceforge=2Enet/msg42191=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@gre=
enie=2Emuc=2Ede&gt;<br>---<br>M CMakeLists=2Etxt<br>M config=2Eh=2Ecmake=2E=
in<br>M configure=2Eac<br>M src/openvpn/dco=2Eh<br>M src/openvpn/dco_freebs=
d=2Ec<br>M src/openvpn/dco_linux=2Ec<br>M src/openvpn/dco_win=2Ec<br>M test=
s/unit_tests/openvpn/Makefile=2Eam<br>A tests/unit_tests/openvpn/mock_dco_d=
ependencies=2Ec<br>A tests/unit_tests/openvpn/test_dco=2Ec<br>10 files chan=
ged, 1,002 insertions(+), 0 deletions(-)<br><br></pre>
<pre style=3D"font-f=
amily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/CMak=
eLists=2Etxt b/CMakeLists=2Etxt</span><br><span>index c6dcf65=2E=2Ef365b44 =
100644</span><br><span>--- a/CMakeLists=2Etxt</span><br><span>+++ b/CMakeLi=
sts=2Etxt</span><br><span>@@ -19,6 +19,7 @@</span><br><span> include(CheckL=
inkerFlag OPTIONAL)</span><br><span> include(CheckTypeSize)</span><br><span=
> include(CheckStructHasMember)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+include(CheckCSourceCompiles)</span><br><span> include(CTest)</=
span><br><span> </span><br><span> option(UNSUPPORTED_BUILDS &quot;Allow uns=
upported builds&quot; OFF)</span><br><span>@@ -205,6 +206,11 @@</span><br><=
span>     check_symbol_exists(getpeereid &quot;unistd=2Eh;sys/socket=2Eh&qu=
ot; HAVE_GETPEEREID)</span><br><span> endif()</span><br><span> </span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+if (ENABLE_LINUXDCO)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    check_c_source_compiles(&q=
uot;#include &lt;linux/genetlink=2Eh&gt;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+int main(void) { return CTRL_ATTR_OP_POLICY; }&quot; H=
AVE_DECL_CTRL_ATTR_OP_POLICY)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+endif ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span> check_include_files(grp=2Eh HAVE_GRP_H)</span><br><span> i=
f (HAVE_GRP_H)</span><br><span>     check_symbol_exists(getgrnam grp=2Eh HA=
VE_GETGRNAM)</span><br><span>@@ -730,6 +736,12 @@</span><br><span>         =
    )</span><br><span>     endif ()</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (ENABLE_LINUXDCO AND HAVE_DECL_CTR=
L_ATTR_OP_POLICY)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      list(APPEND unit_tests</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            &quot;test_dco&quot;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            )</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    endif ()</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span>     if (NOT WIN32 AND ${ENABLE_PKCS11})</span><b=
r><span>         set(_HAVE_SOFTHSM2 YES)</span><br><span>         find_prog=
ram(P11TOOL p11tool)</span><br><span>@@ -973,6 +985,14 @@</span><br><span> =
            )</span><br><span>     endif ()</span><br><span> </span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    if (TARGET test_dco)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        target_sources(test_=
dco PRIVATE</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    tests/unit_tests/openvpn/mock_dco_dependencies=2Ec</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            tests/unit_tests/openvpn/moc=
k_get_random=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         src/openvpn/fdmisc=2Ec</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            )</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    endif ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span>     target_compile_definitions(test_dhcp PRIVATE DHCP_UNIT=
_TEST)</span><br><span>     target_sources(test_dhcp PRIVATE</span><br><spa=
n>         tests/unit_tests/openvpn/mock_get_random=2Ec</span><br><span>dif=
f --git a/config=2Eh=2Ecmake=2Ein b/config=2Eh=2Ecmake=2Ein</span><br><span=
>index f7818cf=2E=2Eaa21532 100644</span><br><span>--- a/config=2Eh=2Ecmake=
=2Ein</span><br><span>+++ b/config=2Eh=2Ecmake=2Ein</span><br><span>@@ -87,=
6 +87,9 @@</span><br><span> /* Define to 1 if you have the `daemon&#39; fun=
ction=2E */</span><br><span> #cmakedefine HAVE_DAEMON</span><br><span> </sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Define to 1 if linux=
/genetlink=2Eh has netlink policy introspection (5=2E10) */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#cmakedefine01 HAVE_DECL_CTRL_ATTR_=
OP_POLICY</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span> /* Define to 1 if you have the &lt;direct=2Eh&gt; header file=2E */=
</span><br><span> #cmakedefine HAVE_DIRECT_H</span><br><span> </span><br><s=
pan>diff --git a/configure=2Eac b/configure=2Eac</span><br><span>index 05fa=
964=2E=2Eef05253 100644</span><br><span>--- a/configure=2Eac</span><br><spa=
n>+++ b/configure=2Eac</span><br><span>@@ -664,6 +664,7 @@</span><br><span>=
 		;;</span><br><span> esac</span><br><span> </span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+dco_unit_tests=3D&quot;no&quot;</span><br><span> =
if test &quot;$enable_dco&quot; !=3D &quot;no&quot;; then</span><br><span> =
	enable_dco_arg=3D&quot;$enable_dco&quot;</span><br><span> 	if test &quot;$=
{enable_iproute2}&quot; =3D &quot;yes&quot;; then</span><br><span>@@ -692,6=
 +693,12 @@</span><br><span> 				OPTIONAL_LIBNL_GENL_CFLAGS=3D&quot;${LIBNL=
_GENL_CFLAGS}&quot;</span><br><span> 				OPTIONAL_LIBNL_GENL_LIBS=3D&quot;$=
{LIBNL_GENL_LIBS}&quot;</span><br><span> </span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+				dnl</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+				dnl Netlink policy introspection needs uapi headers from 5=2E=
10</span><br><span style=3D"color: hsl(120, 100%, 40%);">+				dnl</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+				AC_CHECK_DECLS([CTRL_ATTR=
_OP_POLICY], , , [[#include &lt;linux/genetlink=2Eh&gt;]])</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+				dco_unit_tests=3D&quot;${ac_cv_h=
ave_decl_CTRL_ATTR_OP_POLICY}&quot;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span> 				AC_DEFINE(ENABLE_DCO, 1, [Enable shar=
ed data channel offload])</span><br><span> 				AC_MSG_NOTICE([Enabled ovpn-=
dco (via ovpn kernel module) support for Linux])</span><br><span> 			fi</sp=
an><br><span>@@ -1340,6 +1347,7 @@</span><br><span> AC_SUBST([PLUGIN_AUTH_P=
AM_LIBS])</span><br><span> </span><br><span> AM_CONDITIONAL([WIN32], [test =
&quot;${WIN32}&quot; =3D &quot;yes&quot;])</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+AM_CONDITIONAL([DCO_UNIT_TESTS], [test &quot;${dco_u=
nit_tests}&quot; =3D &quot;yes&quot;])</span><br><span> AM_CONDITIONAL([GIT=
_CHECKOUT], [test &quot;${GIT_CHECKOUT}&quot; =3D &quot;yes&quot;])</span><=
br><span> AM_CONDITIONAL([ENABLE_PLUGIN_AUTH_PAM], [test &quot;${enable_plu=
gin_auth_pam}&quot; =3D &quot;yes&quot;])</span><br><span> AM_CONDITIONAL([=
ENABLE_PLUGIN_DOWN_ROOT], [test &quot;${enable_plugin_down_root}&quot; =3D =
&quot;yes&quot;])</span><br><span>diff --git a/src/openvpn/dco=2Eh b/src/op=
envpn/dco=2Eh</span><br><span>index c435f8c=2E=2Eb0a8621 100644</span><br><=
span>--- a/src/openvpn/dco=2Eh</span><br><span>+++ b/src/openvpn/dco=2Eh</s=
pan><br><span>@@ -254,6 +254,17 @@</span><br><span>  */</span><br><span> bo=
ol</span><br><span> dco_supports_epoch_data(const struct context *c);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * Return a bitmap of DCO_CAP_* bits describing the negotiab=
le features the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * l=
ocal kernel supports=2E Everything DCO does without negotiating is availabl=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * regardless=2E R=
esolved once and reused; platforms without capability probing</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * return 0=2E</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * @return  bitmask of DCO_CAP_* flags; 0 both when the=
 kernel supports none</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ *          of them and when it could not be asked</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+unsigned int dco_probe_capabilities(void);</span><br><spa=
n> #else  /* if defined(ENABLE_DCO) */</span><br><span> </span><br><span> t=
ypedef void *dco_context_t;</span><br><span>@@ -388,5 +399,11 @@</span><br>=
<span> {</span><br><span>     return false;</span><br><span> }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static inline unsigned int</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+dco_probe_capabilities(void)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    return 0;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+}</span><br><span> #endif /* defined(ENABLE_DCO) */</span><=
br><span> #endif /* ifndef DCO_H */</span><br><span>diff --git a/src/openvp=
n/dco_freebsd=2Ec b/src/openvpn/dco_freebsd=2Ec</span><br><span>index 6701d=
21=2E=2Eb85b32c 100644</span><br><span>--- a/src/openvpn/dco_freebsd=2Ec</s=
pan><br><span>+++ b/src/openvpn/dco_freebsd=2Ec</span><br><span>@@ -707,6 +=
707,12 @@</span><br><span>     return 0;</span><br><span> }</span><br><span=
> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+unsigned int</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+dco_probe_capabilities(v=
oid)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span> bool</span><br><span> dco_available(msg=
lvl_t msglevel)</span><br><span> {</span><br><span>diff --git a/src/openvpn=
/dco_linux=2Ec b/src/openvpn/dco_linux=2Ec</span><br><span>index b1d191e=2E=
=2E87130cd 100644</span><br><span>--- a/src/openvpn/dco_linux=2Ec</span><br=
><span>+++ b/src/openvpn/dco_linux=2Ec</span><br><span>@@ -99,6 +99,360 @@<=
/span><br><span>     return ret;</span><br><span> }</span><br><span> </span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+/* What the local kernel =
supports=2E It cannot change while we run, so the first</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * caller resolves it and the rest just=
 read it=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stati=
c unsigned int dco_caps =3D 0;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+static bool dco_caps_resolved =3D false;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#if HAVE_DECL_CTRL_ATTR_OP_POLICY</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * Netlink policy introspection: the ovpn module lives in the k=
ernel, so the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * att=
ributes it accepts may differ from what we were built against=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * CTRL_CMD_GETPOLICY says whi=
ch attributes each command takes and of what type=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/=
* One row per capability, all resolved from the same dump=2E A row can</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * only ask for an attri=
bute the dump reports: UNSPEC and REJECT ones never</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * appear, and before Linux 7=2E4 neither=
 do BE16/BE32 ones (b785f5c56fb3)=2E */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+struct ovpn_cap_req</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    uint16_t cmd;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    uint16_t nested_attr; /* 0 if target_attr is not nested */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    uint16_t target_attr;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    int expected_type;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+/** the outcome of resolving one capability requirement */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+enum ovpn_cap_status=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    OVPN_CAP_UNKNOWN,     /**&lt; the=
 question could not be asked */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    OVPN_CAP_SUPPORTED,   /**&lt; the kernel accepts the attrib=
ute */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    OVPN_CAP_=
UNSUPPORTED, /**&lt; the kernel answered, and does not accept it */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+/* The command map is kept with the policies under this index: =
there `id` is a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * c=
ommand and `nested` the policy of its doit=2E -1 means &quot;not reported&q=
uot;=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define O=
VPN_CAP_CMD_MAP (-2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* ovpn on Linux 7=
=2E3 reports 77 links */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#define OVPN_CAP_INITIAL_LINKS 128</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/* inside `policy`, attribute `id` has type `type` and, if nested, is</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * validated by policy `=
nested` */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct ov=
pn_cap_link</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    int policy;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    uint16_t id;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    int type;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    int nested;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
ruct ovpn_cap_query</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_ca=
p_link *links;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
ize_t n_links;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
ize_t max_links;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool cmd_map; /* t=
he dump carried a command map */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    int err;      /* a message we could not parse, or no memor=
y to record it */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+static struct nla_policy ovpn_cap_ctrl=
_policy[CTRL_ATTR_MAX + 1] =3D {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    [CTRL_ATTR_POLICY] =3D { =2Etype =3D NLA_NESTED },</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    [CTRL_ATTR_OP_POLICY] =
=3D { =2Etype =3D NLA_NESTED },</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+static struct nla_policy=
 ovpn_cap_op_policy[CTRL_ATTR_POLICY_DUMP_MAX + 1] =3D {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    [CTRL_ATTR_POLICY_DO] =3D { =2Etyp=
e =3D NLA_U32 },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+static struct nla_policy ovpn_cap_attr_=
policy[NL_POLICY_TYPE_ATTR_MAX + 1] =3D {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    [NL_POLICY_TYPE_ATTR_TYPE] =3D { =2Etype =3D NLA_=
U32 },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    [NL_POLIC=
Y_TYPE_ATTR_POLICY_IDX] =3D { =2Etype =3D NLA_U32 },</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
atic int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ovpn_cap_ad=
d_link(struct ovpn_cap_query *query, int policy, uint16_t id, int type, int=
 nested)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    if (query-&gt;n_links =3D=
=3D query-&gt;max_links)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        s=
ize_t max_links =3D query-&gt;max_links ? 2 * query-&gt;max_links : OVPN_CA=
P_INITIAL_LINKS;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     struct ovpn_cap_link *links =3D realloc(query-&gt;links, max_links * s=
izeof(*links));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    if (!links)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            re=
turn -NLE_NOMEM;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        query-&gt;links =3D link=
s;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        query-&gt=
;max_links =3D max_links;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    query-&gt;links[query-&=
gt;n_links++] =3D (struct ovpn_cap_link){ policy, id, type, nested };</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    return 0;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static const=
 struct ovpn_cap_link *</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ovpn_cap_find(const struct ovpn_cap_query *query, int policy, uint16_t =
id)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0; i &lt; qu=
ery-&gt;n_links; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (=
query-&gt;links[i]=2Epolicy =3D=3D policy &amp;&amp; query-&gt;links[i]=2Ei=
d =3D=3D id)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            retur=
n &amp;query-&gt;links[i];</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    return NULL;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/=
*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * One message of =
the dump carries either the command map or a slice of one</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * policy=2E Everything is recorded a=
nd the chain is followed only once the</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * dump is complete, so the order of the messages does n=
ot matter=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ovpn_cap_query_cb(struct nl_msg =
*msg, void *arg)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_q=
uery *query =3D arg;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    struct nlattr *tb[CTRL_ATTR_MAX + 1];</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    const struct genlmsghdr *ghdr =3D nlmsg_data(nlm=
sg_hdr(msg));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    query-&gt;err =3D nla=
_parse(tb, CTRL_ATTR_MAX, genlmsg_attrdata(ghdr, 0),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                           genlmsg_attrle=
n(ghdr, 0), ovpn_cap_ctrl_policy);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if (query-&gt;err)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        return NL_STOP;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* CTRL_ATTR_OP_POLIC=
Y: which policy validates the doit of each command */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (tb[CTRL_ATTR_OP_POLICY])</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        const struct nlattr *nla_cmd;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        int rem_cmd;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        query-&gt;cmd_map =3D true;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        nla_for_each_nested(nla_cmd, tb[CTRL=
_ATTR_OP_POLICY], rem_cmd)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         struct nlattr *tb_cmd[CTRL_ATTR_POLICY_DUMP_MAX + 1];</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            query-&gt;err =3D nla_parse(tb_cmd, CTR=
L_ATTR_POLICY_DUMP_MAX, nla_data(nla_cmd),</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                                   nla_len(nla_cmd),=
 ovpn_cap_op_policy);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            if (query-&gt;err)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                return NL_STOP;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      if (tb_cmd[CTRL_ATTR_POLICY_DO])</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                query-&gt;err =3D ovpn_cap_add_link(query, OVP=
N_CAP_CMD_MAP, (uint16_t)nla_type(nla_cmd),</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                                               -1, =
(int)nla_get_u32(tb_cmd[CTRL_ATTR_POLICY_DO]));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                if (query-&gt;err)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                    return NL_STOP=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    /* CTRL_ATTR_POLICY: which attributes each policy accepts */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!tb[CTRL_ATTR_PO=
LICY])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        return NL_OK;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    const struct nlattr *nla_policy;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    int rem_policy;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    nla_for_each_nested(nla_policy, tb[CTRL_ATTR_POLICY], re=
m_policy)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct nlattr *n=
la_attr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        int=
 rem_attr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        i=
nt policy_id =3D nla_type(nla_policy);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        nla_for_each_nested(nla_attr, nla_policy, rem_attr)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            struct nlattr *tb_attr[NL_POLICY_=
TYPE_ATTR_MAX + 1];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            int attr_id =3D nla_type(nla_attr);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            int type =3D -1;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            int nested =3D -1;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            query-&gt;err =3D nla_parse_nested=
(tb_attr, NL_POLICY_TYPE_ATTR_MAX, nla_attr,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                                          ovpn_cap=
_attr_policy);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       if (query-&gt;err)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                return NL_STOP;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            i=
f (tb_attr[NL_POLICY_TYPE_ATTR_TYPE])</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                type =3D (int)nla_get_u32(tb_attr[NL_POLICY_TYP=
E_ATTR_TYPE]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 if (tb_attr[NL_POLICY_TYPE_ATTR_POLICY_IDX])</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                nested =3D (int)nla_get_u32(tb_attr[NL_=
POLICY_TYPE_ATTR_POLICY_IDX]);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            qu=
ery-&gt;err =3D ovpn_cap_add_link(query, policy_id, (uint16_t)attr_id, type=
, nested);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   if (query-&gt;err)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
            return NL_STOP;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return NL_OK;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
Dump the policies of the family into query-&gt;links=2E Returns 0, or the</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * netlink error that=
 kept us from reading it all=2E */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static int</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ovpn_cap_ask(struct ovpn_cap_query *query)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct nl_msg *nl_msg =3D NULL;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    int ret =3D 0;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct nl_sock *nl_sock =3D nl_socket_alloc();</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    if (!nl_sock)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        return -NLE_NOMEM;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
ret =3D genl_connect(nl_sock);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    if (ret &lt; 0)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     goto out;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    set_cloexec(nl_=
socket_get_fd(nl_sock));</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    nl_msg =3D=
 nlmsg_alloc();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if (!nl_msg)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ret =3D -NLE_=
NOMEM;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        goto =
out;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    /* nlctrl has a fixed family id, so there is=
 nothing to resolve first=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+     * Unlike CTRL_CMD_GETFAMILY, CTRL_CMD_GETPOLICY does not load=
 the module:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * =
this relies on dco_available() having resolved the family already=2E */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!genlmsg_put(nl=
_msg, NL_AUTO_PORT, NL_AUTO_SEQ, GENL_ID_CTRL, 0, NLM_F_DUMP,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                     CTRL_CMD_GET=
POLICY, 0))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        ret =3D -NLE_M=
SGSIZE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        goto=
 out;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    ret =3D nla_put_string(nl_msg, CTRL_ATTR_FA=
MILY_NAME, OVPN_FAMILY_NAME);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    if (ret &lt; 0)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    goto out;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    ret =3D nl_socket_modify_cb(nl_sock=
, NL_CB_VALID, NL_CB_CUSTOM, ovpn_cap_query_cb, query);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    if (ret &lt; 0)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        goto out;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ret =3D n=
l_send_auto(nl_sock, nl_msg);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    if (ret &lt; 0)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    goto out;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    ret =3D nl_recvmsgs_default(nl_sock=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (ret &gt;=
=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        ret =3D query-&gt;e=
rr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+out:</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    nlmsg_free(nl_msg);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    nl_socket_free(nl_sock);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    return ret &lt; 0 ? ret : 0;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * Decide whether the kernel support=
s the requirement, from the links the pass</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * collected=2E A link the kernel never mentioned is=
 a no=2E A dump without a</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * command map is not an answer either way, and is reported as such, =
but the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * capabilit=
y stays off just the same=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
enum ovpn_cap_status</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ovpn_cap_resolve(const struct ovpn_cap_query *query, const struct ovpn_cap=
_req *req)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    /* no command map: the =
dump cannot say which policy validates the command */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (!query-&gt;cmd_map)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        return OVPN_CAP_UNKNOWN;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    /* a link is missing: the command, the container or the target =
is not there */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
const struct ovpn_cap_link *link =3D ovpn_cap_find(query, OVPN_CAP_CMD_MAP,=
 req-&gt;cmd);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
f (link &amp;&amp; req-&gt;nested_attr)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        link =3D ovpn_cap_find(query, link-&gt;nested, req-&gt;nested=
_attr);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    if (link)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        link =3D ovpn_cap_find(query, link-&gt=
;nested, req-&gt;target_attr);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 if (!link)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        return OVPN_CA=
P_UNSUPPORTED;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    /* the whole chain is there: a yes=
 only if the attribute has the type we</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+     * would be writing into it */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return (link-&gt;type =3D=3D req-&gt;=
expected_type) ? OVPN_CAP_SUPPORTED : OVPN_CAP_UNSUPPORTED;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+unsigned int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+dco_=
probe_capabilities(void)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (dco_c=
aps_resolved)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return dco_c=
aps;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    /* no capability is defined yet: resolve one=
 whose answer we already know */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    static const struct ovpn_cap_req self_test =3D { OVPN_CMD_=
PEER_NEW, OVPN_A_PEER,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                                                   OVPN_A_PEER_ID, NL_AT=
TR_TYPE_U32 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
truct ovpn_cap_query query;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    CLEAR(query);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    int err =3D ovpn_cap_ask(&amp;query);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    enum ovpn_cap_status status =3D err ? OVPN_=
CAP_UNKNOWN : ovpn_cap_resolve(&amp;query, &amp;self_test);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    msg(D_DCO_DEBUG, &quot;%s: policy introspecti=
on self-test: %s (status %d, err %d)&quot;, __func__,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        status =3D=3D OVPN_CAP_SUPPORTED =
? &quot;ok&quot; : &quot;unexpected&quot;, (int)status, err);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    dco_caps_resolved =3D true;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    msg(D_DCO_DEBUG, &quot;%s: DCO local=
 capabilities: 0x%x&quot;, __func__, dco_caps);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    return dco_caps;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#else  /* if HAVE_DECL_CTRL=
_ATTR_OP_POLICY */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+unsigned int</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+dco_probe_capabilities(void=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (!dco_caps_resolved)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        msg(D_DCO_DEBUG,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            &quot;%s: built without =
netlink policy introspection, no DCO capability can be detected&quot;,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            __func__);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        dco_caps_reso=
lved =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    return dco_caps;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#endif /* if HAVE_DECL_CTRL_ATTR_OP_POLICY */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span> static struct nl_msg *</span><=
br><span> ovpn_dco_nlmsg_create(const dco_context_t *dco, uint8_t cmd)</spa=
n><br><span> {</span><br><span>@@ -424,6 +778,12 @@</span><br><span> {</spa=
n><br><span>     dco-&gt;ovpn_dco_id =3D resolve_ovpn_netlink_id(M_FATAL);<=
/span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  /* nothing consumes the bitmap yet; resolve it here to exercise the path =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (check_deb=
ug_level(D_DCO_DEBUG))</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        dco=
_probe_capabilities();</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span>     dco-&gt;nl_sock =3D nl_socket_alloc();</span><br><span> </span><=
br><span>     if (!dco-&gt;nl_sock)</span><br><span>diff --git a/src/openvp=
n/dco_win=2Ec b/src/openvpn/dco_win=2Ec</span><br><span>index 8a896e8=2E=2E=
f0a839c 100644</span><br><span>--- a/src/openvpn/dco_win=2Ec</span><br><spa=
n>+++ b/src/openvpn/dco_win=2Ec</span><br><span>@@ -612,6 +612,12 @@</span>=
<br><span>     return 0;</span><br><span> }</span><br><span> </span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+unsigned int</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+dco_probe_capabilities(void)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    return 0;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span> bool</span><br><span> dco_available(msglvl_t msglevel)<=
/span><br><span> {</span><br><span>diff --git a/tests/unit_tests/openvpn/Ma=
kefile=2Eam b/tests/unit_tests/openvpn/Makefile=2Eam</span><br><span>index =
b06ae5e=2E=2Ede498d2 100644</span><br><span>--- a/tests/unit_tests/openvpn/=
Makefile=2Eam</span><br><span>+++ b/tests/unit_tests/openvpn/Makefile=2Eam<=
/span><br><span>@@ -40,6 +40,12 @@</span><br><span> endif</span><br><span> =
endif</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+if HAVE_SITNL</span><br><span style=3D"color: hsl(120, 100%, 40%);">+if=
 DCO_UNIT_TESTS</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test=
_binaries +=3D dco_testdriver</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+endi=
f</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> =
if !CROSS_COMPILING</span><br><span> TESTS =3D $(test_binaries)</span><br><=
span> endif</span><br><span>@@ -454,4 +460,16 @@</span><br><span> 	$(top_sr=
cdir)/src/openvpn/run_command=2Ec \</span><br><span> 	$(top_srcdir)/src/ope=
nvpn/socket_util=2Ec</span><br><span> </span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+dco_testdriver_CFLAGS  =3D \</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+	-I$(top_srcdir)/include -I$(top_srcdir)/src/co=
mpat -I$(top_srcdir)/src/openvpn \</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+	@TEST_CFLAGS@ $(OPTIONAL_CRYPTO_CFLAGS)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+dco_testdriver_LDFLAGS =3D @TEST_LDFLAG=
S@ $(OPTIONAL_CRYPTO_LIBS)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+dco_testdriver_SOURCES =3D test_dco=2Ec \</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+	mock_msg=2Ec mock_msg=2Eh mock_dco_dependenci=
es=2Ec mock_get_random=2Ec test_common=2Eh \</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/compat/compat-strlcpy=2Ec \</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/open=
vpn/buffer=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(=
top_srcdir)/src/openvpn/fdmisc=2Ec \</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+	$(top_srcdir)/src/openvpn/platform=2Ec \</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/win32-uti=
l=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an> build-tests-local: $(check_PROGRAMS)</span><br><span>diff --git a/tests=
/unit_tests/openvpn/mock_dco_dependencies=2Ec b/tests/unit_tests/openvpn/mo=
ck_dco_dependencies=2Ec</span><br><span>new file mode 100644</span><br><spa=
n>index 0000000=2E=2Ee7f20f5</span><br><span>--- /dev/null</span><br><span>=
+++ b/tests/unit_tests/openvpn/mock_dco_dependencies=2Ec</span><br><span>@@=
 -0,0 +1,80 @@</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN -- An appl=
ication to securely tunnel IP networks</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ *             over a single UDP port, with support for =
SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *    =
         session authentication and key exchange,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ *             packet encryption, packet auth=
entication, and</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  =
           packet compression=2E</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  =
Copyright (C) 2002-2026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *  Copyright (C) 2026 Gianmarc=
o De Gregori &lt;gianmarco@mandelbit=2Ecom&gt;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *  This program is free software; you can redistribute it and/or=
 modify</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  it under=
 the terms of the GNU General Public License version 2</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ *  as published by the Free Software Fo=
undation=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This program is distr=
ibuted in the hope that it will be useful,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; without even the impli=
ed warranty of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  M=
ERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *  GNU General Public License f=
or more details=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  You should hav=
e received a copy of the GNU General Public License along</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *  with this program; if not, see &l=
t;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ *  Stubs for what dco_linux=
=2Ec drags in but capability probing never reaches:</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *  the data path, the event loop and the=
 signal machinery=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#include &quot;config=2Eh&quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#include &quot;syshead=2Eh&quot;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#include &quot;dco=2Eh&quot;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;crypto_backend=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;forward=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#include &quot;multi=2Eh&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#include &quot;networking=2Eh&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#include &quot;socket_util=2Eh&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+multi_process_incoming_dco(dco_context_t *dco)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+process_incoming_dco(dco_cont=
ext_t *dco)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+reg=
ister_signal(struct signal_info *si, int signum, const char *signal_text)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+i=
nt</span><br><span style=3D"color: hsl(120, 100%, 40%);">+net_iface_new(con=
st openvpn_net_ctx_t *ctx, const openvpn_net_iface_t *iface, const char *ty=
pe,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              co=
nst void *arg)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+net_ifa=
ce_del(const openvpn_net_ctx_t *ctx, const openvpn_net_iface_t *iface)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+unsigned =
int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+cipher_kt_key_si=
ze(const char *ciphername)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return =
0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+const char *</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+print_sockaddr_ex(const struct sockaddr *addr, const char *se=
parator, const unsigned int flags,</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                  struct gc_arena *gc)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    return &quot;[mock]&quot;;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/tests/unit_tests/=
openvpn/test_dco=2Ec b/tests/unit_tests/openvpn/test_dco=2Ec</span><br><spa=
n>new file mode 100644</span><br><span>index 0000000=2E=2E1be7ffe</span><br=
><span>--- /dev/null</span><br><span>+++ b/tests/unit_tests/openvpn/test_dc=
o=2Ec</span><br><span>@@ -0,0 +1,484 @@</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *  OpenVPN -- An application to securely tunnel IP networks</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *             over a single UD=
P port, with support for SSL/TLS-based</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ *             session authentication and key exchange,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *             packe=
t encryption, packet authentication, and</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *             packet compression=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *  Copyright (C) 2002-2026 OpenVPN Inc &lt;sales@open=
vpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Co=
pyright (C) 2026 Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ *  This program is free software; you c=
an redistribute it and/or modify</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *  it under the terms of the GNU General Public License versi=
on 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as publishe=
d by the Free Software Foundation=2E</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *  This program is distributed in the hope that it will be useful,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANT=
Y; without even the implied warranty of</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=
=2E  See the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  GNU=
 General Public License for more details=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *  You should have received a copy of the GNU General Public Licens=
e along</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with thi=
s program; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
  Unit tests for the DCO capability queries=2E</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *  Resolving a requirement is a pass over a policy dump that rec=
ords what it</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  rep=
orts, followed by a walk along what the pass recorded=2E The pass is fed</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  dumps built by han=
d, which cover what would otherwise need a particular</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *  kernel=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef =
HAVE_CONFIG_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#inclu=
de &quot;config=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;syshead=2Eh=
&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#include &lt;stdarg=2Eh&gt;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;setjmp=2Eh&=
gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;cmo=
cka=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;dco_linux=2E=
c&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#define CMD_POLICY   4</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#define SUB_POLICY   9</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#define OTHER_POLICY 7</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static const struct ovpn_cap_req test_req=
 =3D { =2Ecmd =3D OVPN_CMD_PEER_NEW,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                                              =2Enested_at=
tr =3D OVPN_A_PEER,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                                              =2Etarget_attr =3D OVPN_A_PEE=
R_KEEPALIVE_INTERVAL,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                                              =2Eexpected_type =3D NL_ATT=
R_TYPE_U32 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+/* the same requirement w=
ithout a container: the target sits in the command&#39;s</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * own policy */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static const struct ovpn_cap_req flat_req=
 =3D { =2Ecmd =3D OVPN_CMD_PEER_NEW,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                                              =2Enested_at=
tr =3D 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
                                    =2Etarget_attr =3D OVPN_A_IFINDEX,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                        =
                      =2Eexpected_type =3D NL_ATTR_TYPE_U32 };</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static struct ovpn_cap_query</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+new_query(void)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    struct ovpn_cap_query query;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    CLEAR(query);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    return query;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+/* a CTRL_ATTR_OP_POLICY message sa=
ying which policy validates `cmd` */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+static struct nl_msg *</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+msg_op_policy(uint16_t cmd, uint32_t do_policy)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct nl_msg *msg =3D nlmsg_alloc();</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct nlattr *ops,=
 *op;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(msg);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(genlmsg=
_put(msg, NL_AUTO_PORT, NL_AUTO_SEQ, 0, 0, 0, CTRL_CMD_GETPOLICY, 0));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ops =3D nla_nest_start(msg, CTRL_ATTR=
_OP_POLICY);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    op =
=3D nla_nest_start(msg, cmd);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_int_equal(nla_put_u32(msg, CTRL_ATTR_POLICY_DO, do_pol=
icy), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    nla_ne=
st_end(msg, op);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 nla_nest_end(msg, ops);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return msg=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+/* one attribute of a policy: its id, which field of it=
s descriptor to set,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * and the value to put there */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+struct attr_desc</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uin=
t16_t attr_id;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
nt field;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint32=
_t value;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+/* a CTRL_ATTR_POLICY message describing `n` a=
ttributes of one policy */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+static struct nl_msg *</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+msg_policy_attrs(uint16_t policy_id, const struct attr_desc *desc=
s, size_t n)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct nl_msg *msg =
=3D nlmsg_alloc();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct nlattr *policies, *policy;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_non_null(msg);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_non_null(genlmsg_put(msg, NL_AUTO_PORT, NL_AUTO_SEQ, 0, 0, 0=
, CTRL_CMD_GETPOLICY, 0));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    policies=
 =3D nla_nest_start(msg, CTRL_ATTR_POLICY);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    policy =3D nla_nest_start(msg, policy_id);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0;=
 i &lt; n; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct nla=
ttr *attr =3D nla_nest_start(msg, descs[i]=2Eattr_id);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(nla_put_u32(msg=
, descs[i]=2Efield, descs[i]=2Evalue), 0);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        nla_nest_end(msg, attr);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    nla_nest_end(msg, policy);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    nla_nest_end(msg, policies);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    return msg;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* the shape =
the kernel actually sends: one attribute per message */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+static struct nl_msg *</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+msg_policy_attr(uint16_t policy_id, =
uint16_t attr_id, int field, uint32_t value)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    const struct attr_desc one =3D { attr_id, field, value };</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    return msg_policy_attrs(policy_id, &amp;o=
ne, 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+feed(struct ovpn_cap_query *query, struct nl_msg *msg)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_query_cb(m=
sg, query), NL_OK);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    nlmsg_free(msg);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/* Walk the whole chain, with both p=
olicies carrying attributes we are not</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * after and the ones we are neither first nor last, so =
that the pass has to</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * skip past them rather than stop at the first mismatch=2E */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+feed_full_chain(struct ovpn_cap_query *=
query)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    const struct attr_desc cmd_=
attrs[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  { OVPN_A_IFINDEX, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 },</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        { OVPN_A_PEER, NL_POL=
ICY_TYPE_ATTR_POLICY_IDX, SUB_POLICY },</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        { OVPN_A_KEYCONF, NL_POLICY_TYPE_ATTR_TYPE, NL_=
ATTR_TYPE_NESTED },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const str=
uct attr_desc sub_attrs[] =3D {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        { OVPN_A_PEER_ID, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYP=
E_U32 },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { O=
VPN_A_PEER_REMOTE_PORT, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U16 },</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        { test_req=2Etarg=
et_attr, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 },</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        { OVPN_A_PEER_LOCAL_PORT, NL_POL=
ICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U16 },</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(que=
ry, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    feed(query, msg_policy_attrs(CMD_POLICY,=
 cmd_attrs, SIZE(cmd_attrs)));</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    feed(query, msg_policy_attrs(SUB_POLICY, sub_attrs, SIZE(sub=
_attrs)));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+/* the map tells us which policy validates the=
 command we asked about */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+t=
est_reads_command_policy(void **state)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    struct ovpn_cap_query query =3D new_query();</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY=
));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct=
 ovpn_cap_link *link =3D ovpn_cap_find(&amp;query, OVPN_CAP_CMD_MAP, OVPN_C=
MD_PEER_NEW);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_non_null(link);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_int_equal(link-&gt;nested, CMD_POLICY);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+/* and not about another one */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+test_ignores_other_command(void **state)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    struct ovpn_cap_query query =3D new_query();</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_DEL, CM=
D_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed=
(&amp;query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_P=
OLICY_IDX,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
                        SUB_POLICY));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(SUB_POLICY, test_req=
=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                                 NL_ATTR_TYPE_U32));<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal=
(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* the nested attribute of that policy points at the sub-p=
olicy */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_follows_nested=
_attribute(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ov=
pn_cap_query query =3D new_query();</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_polic=
y_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                               =
  SUB_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
const struct ovpn_cap_link *link =3D ovpn_cap_find(&amp;query, CMD_POLICY, =
OVPN_A_PEER);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_non_null(link);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_int_equal(link-&gt;nested, SUB_POLICY);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+/* an attribute id only means something inside its own policy, so the sam=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * number elsewher=
e says nothing about our question: a command policy without</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * the container is a no, whatever =
comes after it */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
atic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_ignor=
es_nested_attribute_elsewhere(void **state)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct ovpn_cap_query query =3D new_query();</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_P=
OLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&a=
mp;query, msg_policy_attr(CMD_POLICY, OVPN_A_IFINDEX, NL_POLICY_TYPE_ATTR_T=
YPE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
                  NL_ATTR_TYPE_U32));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(OTHER_POLICY, OVPN_A=
_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                                 SUB_POLICY));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_poli=
cy_attr(SUB_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                         =
        NL_ATTR_TYPE_U32));</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_int_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), O=
VPN_CAP_UNSUPPORTED);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    free(query=2Elinks);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+/* the type of the target attr=
ibute is read in the sub-policy */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+test_reads_target_type(void **state)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct ovpn_cap_query query =3D new_query();</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    feed_full_chain(&amp;query);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    const struct ovpn_cap_link *link =3D ovpn_=
cap_find(&amp;query, SUB_POLICY, test_req=2Etarget_attr);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(link);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(link-&gt;=
type, NL_ATTR_TYPE_U32);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    free(query=2Elinks);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+/* and the same holds for t=
he target attribute: a type read off some other</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * policy is not an answer to what we asked */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+test_ignores_target_attribut=
e_elsewhere(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct o=
vpn_cap_query query =3D new_query();</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_poli=
cy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                              =
   SUB_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 feed(&amp;query, msg_policy_attr(OTHER_POLICY, test_req=2Etarget_attr, NL_=
POLICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                                 NL_ATTR_TYPE_U32));</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolve(&=
amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*=
 the command&#39;s own policy does get read, so the target attribute has to=
 be</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * turned away t=
here too: the same id there is a different attribute */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+test_ignores_target_attribute_in_command_policy=
(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_que=
ry query =3D new_query();</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp=
;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(CMD=
_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                 SUB_POLI=
CY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;=
query, msg_policy_attr(CMD_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_A=
TTR_TYPE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
                       NL_ATTR_TYPE_U32));</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolve(&amp;query, &a=
mp;test_req), OVPN_CAP_UNSUPPORTED);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    free(query=2Elinks);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* the sub-poli=
cy is read too, so the nested attribute has to be turned away</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * there as well */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_ignores_nested_attribute_in_sub_poli=
cy(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_q=
uery query =3D new_query();</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&a=
mp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(C=
MD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                                 SUB_PO=
LICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&am=
p;query, msg_policy_attr(SUB_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLIC=
Y_IDX,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
                    OTHER_POLICY));</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(OTHER_POLICY, test_req=
=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                                 NL_ATTR_TYPE_U32));<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal=
(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* an attribute that is there but not as a nest has nothin=
g to follow */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stati=
c void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_nested_a=
ttribute_without_policy_idx(void **state)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct ovpn_cap_query query =3D new_query();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_PO=
LICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&am=
p;query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_TYPE,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
              NL_ATTR_TYPE_U32));</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    feed(&amp;query, msg_policy_attr(SUB_POLICY, test_req=2Et=
arget_attr, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                                 NL_ATTR_TYPE_U32));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovp=
n_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* and one that is a nest says nothing about the type we are=
 after */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static voi=
d</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_target_attrib=
ute_without_type(void **state)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct ovpn_cap_query query =3D new_query();</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg=
_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                         =
        SUB_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    feed(&amp;query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    =
             NL_POLICY_TYPE_ATTR_POLICY_IDX, OTHER_POLICY));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_reso=
lve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+/* a flat requirement needs no hop: the command&#39;s policy is where to=
 look */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_flat_requireme=
nt_reads_command_policy(void **state)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct ovpn_cap_query query =3D new_query();</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY)=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;que=
ry, msg_policy_attr(CMD_POLICY, flat_req=2Etarget_attr, NL_POLICY_TYPE_ATTR=
_TYPE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
                    NL_ATTR_TYPE_U32));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolve(&amp;query, &amp;=
flat_req), OVPN_CAP_SUPPORTED);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    free(query=2Elinks);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* and an absent one=
 is a plain no */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
atic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_flat_=
requirement_absent_is_unsupported(void **state)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct ovpn_cap_query query =3D new_query();</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, C=
MD_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    fee=
d(&amp;query, msg_policy_attr(OTHER_POLICY, flat_req=2Etarget_attr, NL_POLI=
CY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                                NL_ATTR_TYPE_U32));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolve(&am=
p;query, &amp;flat_req), OVPN_CAP_UNSUPPORTED);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
a message we cannot parse stops the pass with an error, rather than</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * leaving a hole that woul=
d read as a no */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
atic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_malfo=
rmed_message_stops(void **state)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
truct ovpn_cap_query query =3D new_query();</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    struct nl_msg *msg =3D nlmsg_alloc();</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct nlattr *ops, *op;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(msg);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(genlmsg_put(m=
sg, NL_AUTO_PORT, NL_AUTO_SEQ, 0, 0, 0, CTRL_CMD_GETPOLICY, 0));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    ops =3D nla_nest_start(msg=
, CTRL_ATTR_OP_POLICY);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    op =3D nla_nest_start(msg, OVPN_CMD_PEER_NEW);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(nla_put_u16(msg, CT=
RL_ATTR_POLICY_DO, CMD_POLICY), 0);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    nla_nest_end(msg, op);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    nla_nest_end(msg, ops);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    assert_int_equal(ovpn_cap_query_cb(msg, &amp;query), NL_STO=
P);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(=
query=2Eerr &lt; 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_int_equal(query=2En_links, 0);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    nlmsg_free(msg);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* nothi=
ng to read an answer out of is not the same as a &quot;no&quot; */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+test_resolve_without_command_policy(=
void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_quer=
y query =3D new_query();</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int=
_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNKNOWN);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* a kernel that does not nest the attribute simply never me=
ntions it */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_resolve_ne=
sted_absent(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct o=
vpn_cap_query query =3D new_query();</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap=
_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+/* the sub-policy is there but does not define the attribute: the o=
rdinary no */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static=
 void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_resolve_t=
arget_absent(void **state)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
ovpn_cap_query query =3D new_query();</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_pol=
icy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                             =
    SUB_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_int_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_UN=
SUPPORTED);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free=
(query=2Elinks);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/* right name, wrong type: not the attri=
bute we would be writing */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
test_resolve_wrong_type(void **state)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct ovpn_cap_query query =3D new_query();</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY)=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;que=
ry, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                  =
               SUB_POLICY));</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    feed(&amp;query, msg_policy_attr(SUB_POLICY, test_req=2Etarget=
_attr, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                                 NL_ATTR_TYPE_U8));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_=
resolve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+/* and the whole chain, from a dump to a yes */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+test_resolve_complete_chain(void **state)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_query query =3D new_quer=
y();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    feed_full_chain(&amp;query);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_SUPPORTED);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* the kernel&#39;s order is not relied upon */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+test_resolve_any_order(void **state)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_query query =3D new_q=
uery();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy=
_attr(SUB_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                           =
      NL_ATTR_TYPE_U32));</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    feed(&amp;query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLI=
CY_TYPE_ATTR_POLICY_IDX,</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                                 SUB_POLICY));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_C=
MD_PEER_NEW, CMD_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_int_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OV=
PN_CAP_SUPPORTED);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   free(query=2Elinks);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+/* a dump larger than the first a=
llocation */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_resolve_la=
rge_dump(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn=
_cap_query query =3D new_query();</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    f=
or (uint16_t attr_id =3D 1; attr_id &lt;=3D 3 * OVPN_CAP_INITIAL_LINKS; att=
r_id++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        feed(&amp;query, m=
sg_policy_attr(OTHER_POLICY, attr_id, NL_POLICY_TYPE_ATTR_TYPE,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                               =
      NL_ATTR_TYPE_U32));</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed=
_full_chain(&amp;query);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_true(query=2En_links &lt;=3D query=2Emax_links);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_=
resolve(&amp;query, &amp;test_req), OVPN_CAP_SUPPORTED);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+main(void)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    const struct CMUnitTest tests[] =
=3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka=
_unit_test(test_reads_command_policy),</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        cmocka_unit_test(test_ignores_other_command),</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_te=
st(test_follows_nested_attribute),</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        cmocka_unit_test(test_ignores_nested_attribute_elsew=
here),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmock=
a_unit_test(test_reads_target_type),</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        cmocka_unit_test(test_ignores_target_attribute_els=
ewhere),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmo=
cka_unit_test(test_ignores_target_attribute_in_command_policy),</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_i=
gnores_nested_attribute_in_sub_policy),</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        cmocka_unit_test(test_nested_attribute_without_=
policy_idx),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 cmocka_unit_test(test_target_attribute_without_type),</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_flat_requi=
rement_reads_command_policy),</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        cmocka_unit_test(test_flat_requirement_absent_is_unsuppor=
ted),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka=
_unit_test(test_malformed_message_stops),</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        cmocka_unit_test(test_resolve_without_command=
_policy),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cm=
ocka_unit_test(test_resolve_nested_absent),</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        cmocka_unit_test(test_resolve_target_absent=
),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_un=
it_test(test_resolve_wrong_type),</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        cmocka_unit_test(test_resolve_complete_chain),</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(t=
est_resolve_any_order),</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        cmocka_unit_test(test_resolve_large_dump),</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    return cmocka_run_group_tests_name(&quot;dco&quot;, tests, NULL, NUL=
L);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br></pr=
e><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1=
981?usp=3Demail">change 1981</a>=2E To unsubscribe, or for help writing mai=
l filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Ema=
ilMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eo=
rg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/1981?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Ch=
ange"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: merge=
d </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div s=
tyle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:n=
one"> Gerrit-Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6 </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Number: 1981 </div>
<div style=3D"=
display:none"> Gerrit-PatchSet: 7 </div>
<div style=3D"display:none"> Gerri=
t-Owner: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Antonio Quartulli &lt;antonio@man=
delbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne =
Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esou=
rceforge=2Enet&gt; </div>

</body></html>
--5O/iomEOtPE=--


--===============8563374806095496600==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8563374806095496600==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8563374806095496600==--

