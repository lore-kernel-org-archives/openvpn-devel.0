Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9DCF606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 07:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NaJnOJv+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RYCOWwWQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=d8AJogFk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OeNaUuvS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B5l4fsIAMajVdYAopq5+b4tlqitkolRi6kHAVV0aG+Y=; b=NaJnOJv+fgV9FDXwNNbD1DY10L
	/CDMCv8aUgCYlTwVbHCUy1KpBaZIfaMrnaVs5WTl6xTO4fXDjTzsl3gXTBNcWULdsgtmAT+W47603
	6/xlCqNh3PJPWlEmqLcJKeNU9uuArsXNVbmBQMTrWPMBlxSyt5ZdldXwykV30w0e4s1g=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXwAc-000000006NV-1M5H;
	Mon, 30 Nov 2026 07:51:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXwAa-000000006NE-2FPm
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 07:51:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=d/iWZA+LUTMMP7vVzrgRBopQxB/6ZyP3nf4hyWXMHGE=; b=RYCOWwWQXwhSFLYdagnGiA3Kaw
 obpEnuAlWZA56xfEy5bvOHk13DDgrh4aPAf5pFCa+z9QSZwLNNDbG22ZexZINAQ9J8MBya6DeQoDa
 NjwP0/ogbrjNOG9pu+Sy1nyhE9Xi/d14zsoMAS+A/6eMubVhvrKu7YStVn6/0aKGArXs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=d/iWZA+LUTMMP7vVzrgRBopQxB/6ZyP3nf4hyWXMHGE=; b=d8AJogFkDzy0HXj0r7pHwZdHb3
 Ggl66bkijKE1oQ8w3+zcUCaj3bZwF+n9en4pvctbBreuShVED87+cdcUVV1ScwMV8QeIataPbuSNr
 1zJrJzTFzYkgur596uXAooRcHksxEQeD6w2gJ/vxoOI4+38K0MbTDg2ky5fflgrlwR3o=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXwAU-000000001wC-3QTZ for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 07:51:28 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb77a462c6so78327495e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 23:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796025076; x=1796629876; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=d/iWZA+LUTMMP7vVzrgRBopQxB/6ZyP3nf4hyWXMHGE=;
 b=OeNaUuvSWiDKmJ0OErD7juG/QQXj8D1Mb2mmhpi4ThG1L0zlCY9e7y2XdACTvvZ0Tz
 GReiyZdRCqxipHMBjHPwhxXOcL03CH7gwmPXRpzfp+ocVwHpkreTKAsFh4L1scHUF3Zv
 pE73dOSfJZDDjwKbljLiLGIZWnX4jWqAhPEMO0Z7/7vQOvDiWMEU6a2w6a4uk2Jd61zy
 ICIjMi97THJj+sE0sZ8+jU79XKjSZ1OG4KLzBuQTKRfAAO05NIGTyhmTgQsNi+upL5fR
 2Nkp85IlGbPWvKpk51hKckC+oDgjX9S70234E8z1CIlhoYecdf69oYdAXW4vwFMD34qq
 9JSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796025076; x=1796629876;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=d/iWZA+LUTMMP7vVzrgRBopQxB/6ZyP3nf4hyWXMHGE=;
 b=Zx/73OEpbOiz5Y+Abce/SLYmpninz1vYwIKz8CcRrPNukA+V+WfAAWl77Rx279Tpz8
 p2Ag8srzUIiqwwJuxyaMTQOIx4qDjo3+fngUssFGLeww11AbNJLkZOQfIVc1bMm8jB9Z
 1Z5piVMEb5zlYp2kGAL8QfRqXI4jvxcMXIoNi9CtutvO62gpPoaeiUVRLOv8QXYNPnpG
 +2I1+Fea4Hx25aj6Q/BzTNEJJWb3+5A8dAyeM1cRqm1AOHamTCPgTZXXz0hoDOEIgDxA
 4iW9ykM+lGmzZ/o4ZKb+UhFgeZx0e6cp7t1iWgCbvaCNwlhUqvOvBRBssVaMnixBTJEe
 qTQQ==
X-Gm-Message-State: APuU4Z+eqbQohk2t+OlpDkup0thvxmVMOqJI6Ka7R7L5QlU9i7HzXe8P
 iBUw/A071KLi6mpanN9F7cIRQyEghk7rr/2GKyGrZ0IFd2skUopXJW5OJVazzCFoETVIbCSLh1O
 4F4w3LQZ0hKgD378tEmVujPAHzglOHchl2GENxVGnmCapzCtiab30inm7bAiGfBRQCxKg
X-Gm-Gg: AZFdTZc7ycjT2PwUhSLO9bNdtC71ALL77DGhRYqluaSR4Hb0qy1PTjwgGb94Cbh3gmu
 dKbbap9RbGUZYIpedS/nGRBwD5ZeyYACmPzhZsoWKRo7ufAMWSSZOzV4Vo3Y4Cy0qm+diXvXoIv
 5QQv+ti/364cz71BjGf8OvfXZnrvygkB7svlV+W7iot9DUw1j4XJfVmwVYgAdOSABRK1VYs+Wf4
 sITW6X7WHSk8Dsm3Y/MiJeu3EoGkuBlfm9x2nbNLBK4KrQJR31V7qo4Hzwf8Pam0h9wTFd43hEI
 dWAQF+Q48WwvKb2axkRxBT9VO86VDEQGlpQS3LJaf6elFMZif0YjFZaMSvj7huhlCQHL313z2zq
 jkWT3JtIprKWNr1iaWgGdfcMyAvcYG1MNsmb0qeBmrk013IZ1p+X/kaeO6TFRX0kS9QOauawyad
 vqPHs8e7oZ5cTAXTj/2lkqCpNWcc3k1IyloFdl1a2rdp+mW5gnSJeU5HyQSenL9duVf2Es6EvJN
 G+nTPfRk3Hemb8kFRlqGh3RdhTLOEGopxzM7XSu6zPfmEAHHn0GEL2miVjnAWiAfdneYGlfl6Mi
 4QgOtAqxFMLG3pxdqCTn9B2413xjbqluWW2nfhR60MrTPiyIOfwgY7tO9GA4fr/l7zv9pFulb72
 VuCgf6tEHy/iN3tbrY9Waj/ahg8SCO0vwlrPOxxFe1uv2Lv6mw2acxfIMHPV6Tqz0YxL9HtkMyo
 X4cMNvLBYsSj6QEFs=
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id
 5b1f17b1804b1-4bb887fc396mr662086485e9.3.1796025075728; 
 Sun, 29 Nov 2026 23:51:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8960068fsm367517095e9.4.2026.11.29.23.51.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 23:51:15 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 07:51:12 +0000
To: Ralf Lici <ralf@mandelbit.com>,
	Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6
X-Gerrit-Change-Number: 1981
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1981?usp=email>
X-Gerrit-Commit: 68e7204c6473f1d1a93883b9c57fb00a2f21cb87
In-Reply-To: <gerrit.1791286452000.I0051effe7f0636e30557d9ce92c50c458002f9e6@gerrit.openvpn.net>
References: <gerrit.1791286452000.I0051effe7f0636e30557d9ce92c50c458002f9e6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkxMjg2NDUyMDAwLkkwMDUxZWZmZTdmMDYzNmUzMDU1N2Q5Y2U5MmM1MGM0NTgwMDJmOWU2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c66a0745bb5692ee1bacedf06fffbe387925648b-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXwAU-000000001wC-3QTZ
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
From: "Gianmarco De Gregori \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gianmarco@mandelbit.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, antonio@mandelbit.com
Cc: "Gianmarco De Gregori \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8747170018614437786=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8747170018614437786==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Zpgr6bzyP5Y="; charset=UTF-8

--Zpgr6bzyP5Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Antonio Quartulli, Arne Schwabe, Gian=
marco De Gregori, Ralf Lici=2E

Hello Antonio Quartulli, Arne Schwabe, Ralf=
 Lici, 

I'd like you to reexamine a change=2E Please visit

    https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/1981?usp=3Demail

to look at the new patch=
 set (#5)=2E

The following approvals got outdated and were removed:
Code-R=
eview+2 by Antonio Quartulli, Code-Review+2 by Ralf Lici

The change is no =
longer submittable: Code-Review and checks~ChecksSubmitRule are unsatisfied=
 now=2E


Change subject: dco: detect local kernel capabilities through net=
link policies
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


dco: detect local kernel capabilities through netlink policies

The ovpn =
module lives in the kernel, so the attributes it accepts may
differ from wh=
at we were built against=2E CTRL_CMD_GETPOLICY dumps the
validation policy =
of a family: which attributes each command takes, of
what type, and for a n=
ested one the sub-policy that validates it=2E

Add a helper to query it, wr=
apped in dco_probe_capabilities() so the
rest of the tree never talks to ne=
tlink itself=2E Answering a requirement
means following a chain - which pol=
icy validates the command, where its
nested attribute points if it has one,=
 what type the target attribute
has there=2E One dump of the whole family a=
nswers every requirement: it is
recorded as it arrives and the chains are f=
ollowed once it is complete=2E

The answer has three values rather than two=
: without "could not ask", a
netlink error would look the same as a kernel =
without the feature=2E

The query needs uapi headers from 5=2E10 or later=
=2E Built against older
ones, it is left out and dco_probe_capabilities() r=
eports no capability=2E

No capability is defined yet, so the bitmap comes =
back empty; the rows
that fill it arrive with the features that need them=
=2E The unit test
feeds hand-built dumps to the pass and checks what each r=
equirement
resolves to=2E

Change-Id: I0051effe7f0636e30557d9ce92c50c458002=
f9e6
Signed-off-by: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
---
M =
CMakeLists=2Etxt
M config=2Eh=2Ecmake=2Ein
M configure=2Eac
M src/openvpn/d=
co=2Eh
M src/openvpn/dco_freebsd=2Ec
M src/openvpn/dco_linux=2Ec
M src/open=
vpn/dco_win=2Ec
M tests/unit_tests/openvpn/Makefile=2Eam
A tests/unit_tests=
/openvpn/mock_dco_dependencies=2Ec
A tests/unit_tests/openvpn/test_dco=2Ec
=
10 files changed, 1,006 insertions(+), 0 deletions(-)


  git pull ssh://ge=
rrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/81/1981/5

diff --git a/CMa=
keLists=2Etxt b/CMakeLists=2Etxt
index c6dcf65=2E=2Ef365b44 100644
--- a/CM=
akeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -19,6 +19,7 @@
 include(CheckLinke=
rFlag OPTIONAL)
 include(CheckTypeSize)
 include(CheckStructHasMember)
+inc=
lude(CheckCSourceCompiles)
 include(CTest)
 
 option(UNSUPPORTED_BUILDS "Al=
low unsupported builds" OFF)
@@ -205,6 +206,11 @@
     check_symbol_exists(=
getpeereid "unistd=2Eh;sys/socket=2Eh" HAVE_GETPEEREID)
 endif()
 
+if (ENA=
BLE_LINUXDCO)
+    check_c_source_compiles("#include <linux/genetlink=2Eh>
=
+int main(void) { return CTRL_ATTR_OP_POLICY; }" HAVE_DECL_CTRL_ATTR_OP_POL=
ICY)
+endif ()
+
 check_include_files(grp=2Eh HAVE_GRP_H)
 if (HAVE_GRP_H)
=
     check_symbol_exists(getgrnam grp=2Eh HAVE_GETGRNAM)
@@ -730,6 +736,12 =
@@
             )
     endif ()
 
+    if (ENABLE_LINUXDCO AND HAVE_DECL_CT=
RL_ATTR_OP_POLICY)
+        list(APPEND unit_tests
+            "test_dco"
=
+            )
+    endif ()
+
     if (NOT WIN32 AND ${ENABLE_PKCS11})
   =
      set(_HAVE_SOFTHSM2 YES)
         find_program(P11TOOL p11tool)
@@ -97=
3,6 +985,14 @@
             )
     endif ()
 
+    if (TARGET test_dco)
+  =
      target_sources(test_dco PRIVATE
+            tests/unit_tests/openvpn=
/mock_dco_dependencies=2Ec
+            tests/unit_tests/openvpn/mock_get_r=
andom=2Ec
+            src/openvpn/fdmisc=2Ec
+            )
+    endif ()
=
+
     target_compile_definitions(test_dhcp PRIVATE DHCP_UNIT_TEST)
     ta=
rget_sources(test_dhcp PRIVATE
         tests/unit_tests/openvpn/mock_get_r=
andom=2Ec
diff --git a/config=2Eh=2Ecmake=2Ein b/config=2Eh=2Ecmake=2Ein
in=
dex f7818cf=2E=2Eaa21532 100644
--- a/config=2Eh=2Ecmake=2Ein
+++ b/config=
=2Eh=2Ecmake=2Ein
@@ -87,6 +87,9 @@
 /* Define to 1 if you have the `daemon=
' function=2E */
 #cmakedefine HAVE_DAEMON
 
+/* Define to 1 if linux/genet=
link=2Eh has netlink policy introspection (5=2E10) */
+#cmakedefine01 HAVE_=
DECL_CTRL_ATTR_OP_POLICY
+
 /* Define to 1 if you have the <direct=2Eh> hea=
der file=2E */
 #cmakedefine HAVE_DIRECT_H
 
diff --git a/configure=2Eac b/=
configure=2Eac
index 05fa964=2E=2Eef05253 100644
--- a/configure=2Eac
+++ b=
/configure=2Eac
@@ -664,6 +664,7 @@
 		;;
 esac
 
+dco_unit_tests=3D"no"
 i=
f test "$enable_dco" !=3D "no"; then
 	enable_dco_arg=3D"$enable_dco"
 	if =
test "${enable_iproute2}" =3D "yes"; then
@@ -692,6 +693,12 @@
 				OPTIONA=
L_LIBNL_GENL_CFLAGS=3D"${LIBNL_GENL_CFLAGS}"
 				OPTIONAL_LIBNL_GENL_LIBS=
=3D"${LIBNL_GENL_LIBS}"
 
+				dnl
+				dnl Netlink policy introspection ne=
eds uapi headers from 5=2E10
+				dnl
+				AC_CHECK_DECLS([CTRL_ATTR_OP_POL=
ICY], , , [[#include <linux/genetlink=2Eh>]])
+				dco_unit_tests=3D"${ac_c=
v_have_decl_CTRL_ATTR_OP_POLICY}"
+
 				AC_DEFINE(ENABLE_DCO, 1, [Enable s=
hared data channel offload])
 				AC_MSG_NOTICE([Enabled ovpn-dco (via ovpn=
 kernel module) support for Linux])
 			fi
@@ -1340,6 +1347,7 @@
 AC_SUBST(=
[PLUGIN_AUTH_PAM_LIBS])
 
 AM_CONDITIONAL([WIN32], [test "${WIN32}" =3D "ye=
s"])
+AM_CONDITIONAL([DCO_UNIT_TESTS], [test "${dco_unit_tests}" =3D "yes"]=
)
 AM_CONDITIONAL([GIT_CHECKOUT], [test "${GIT_CHECKOUT}" =3D "yes"])
 AM_C=
ONDITIONAL([ENABLE_PLUGIN_AUTH_PAM], [test "${enable_plugin_auth_pam}" =3D =
"yes"])
 AM_CONDITIONAL([ENABLE_PLUGIN_DOWN_ROOT], [test "${enable_plugin_d=
own_root}" =3D "yes"])
diff --git a/src/openvpn/dco=2Eh b/src/openvpn/dco=
=2Eh
index c435f8c=2E=2Eb0a8621 100644
--- a/src/openvpn/dco=2Eh
+++ b/src/=
openvpn/dco=2Eh
@@ -254,6 +254,17 @@
  */
 bool
 dco_supports_epoch_data(co=
nst struct context *c);
+
+/**
+ * Return a bitmap of DCO_CAP_* bits descri=
bing the negotiable features the
+ * local kernel supports=2E Everything DC=
O does without negotiating is available
+ * regardless=2E Resolved once and=
 reused; platforms without capability probing
+ * return 0=2E
+ *
+ * @retu=
rn  bitmask of DCO_CAP_* flags; 0 both when the kernel supports none
+ *   =
       of them and when it could not be asked
+ */
+unsigned int dco_probe_=
capabilities(void);
 #else  /* if defined(ENABLE_DCO) */
 
 typedef void *d=
co_context_t;
@@ -388,5 +399,11 @@
 {
     return false;
 }
+
+static inlin=
e unsigned int
+dco_probe_capabilities(void)
+{
+    return 0;
+}
 #endif /=
* defined(ENABLE_DCO) */
 #endif /* ifndef DCO_H */
diff --git a/src/openvp=
n/dco_freebsd=2Ec b/src/openvpn/dco_freebsd=2Ec
index 11b8dff=2E=2E9613c63 =
100644
--- a/src/openvpn/dco_freebsd=2Ec
+++ b/src/openvpn/dco_freebsd=2Ec
=
@@ -707,6 +707,12 @@
     return 0;
 }
 
+unsigned int
+dco_probe_capabilit=
ies(void)
+{
+    return 0;
+}
+
 bool
 dco_available(msglvl_t msglevel)
 {=

diff --git a/src/openvpn/dco_linux=2Ec b/src/openvpn/dco_linux=2Ec
index 3=
a55b6e=2E=2Efefc517 100644
--- a/src/openvpn/dco_linux=2Ec
+++ b/src/openvp=
n/dco_linux=2Ec
@@ -103,6 +103,361 @@
     return ret;
 }
 
+/* What the lo=
cal kernel supports=2E It cannot change while we run, so the first
+ * call=
er resolves it and the rest just read it=2E */
+static unsigned int dco_cap=
s =3D 0;
+static bool dco_caps_resolved =3D false;
+
+#if HAVE_DECL_CTRL_AT=
TR_OP_POLICY
+/*
+ * Netlink policy introspection: the ovpn module lives in=
 the kernel, so the
+ * attributes it accepts may differ from what we were =
built against=2E
+ * CTRL_CMD_GETPOLICY says which attributes each command =
takes and of what type=2E
+ */
+
+/* One row per capability, all resolved f=
rom the same dump=2E A row can
+ * only ask for an attribute the dump repor=
ts: UNSPEC and REJECT ones never
+ * appear, and before Linux 7=2E4 neither=
 do BE16/BE32 ones (b785f5c56fb3)=2E */
+struct ovpn_cap_req
+{
+    unsign=
ed int cap;
+    uint16_t cmd;
+    uint16_t nested_attr; /* 0 if target_at=
tr is not nested */
+    uint16_t target_attr;
+    int expected_type;
+};
=
+
+/** the outcome of resolving one capability requirement */
+enum ovpn_ca=
p_status
+{
+    OVPN_CAP_UNKNOWN,     /**< the question could not be asked=
 */
+    OVPN_CAP_SUPPORTED,   /**< the kernel accepts the attribute */
+  =
  OVPN_CAP_UNSUPPORTED, /**< the kernel answered, and does not accept it */=

+};
+
+/* The command map is kept with the policies under this index: ther=
e `id` is a
+ * command and `nested` the policy of its doit=2E -1 means "no=
t reported"=2E */
+#define OVPN_CAP_CMD_MAP (-2)
+
+/* ovpn on Linux 7=2E3 =
reports 77 links */
+#define OVPN_CAP_INITIAL_LINKS 128
+
+/* inside `polic=
y`, attribute `id` has type `type` and, if nested, is
+ * validated by poli=
cy `nested` */
+struct ovpn_cap_link
+{
+    int policy;
+    uint16_t id;
=
+    int type;
+    int nested;
+};
+
+struct ovpn_cap_query
+{
+    struct=
 ovpn_cap_link *links;
+    size_t n_links;
+    size_t max_links;
+
+    b=
ool cmd_map; /* the dump carried a command map */
+    int err;      /* a m=
essage we could not parse, or no memory to record it */
+};
+
+static struc=
t nla_policy ovpn_cap_ctrl_policy[CTRL_ATTR_MAX + 1] =3D {
+    [CTRL_ATTR_=
POLICY] =3D { =2Etype =3D NLA_NESTED },
+    [CTRL_ATTR_OP_POLICY] =3D { =
=2Etype =3D NLA_NESTED },
+};
+
+static struct nla_policy ovpn_cap_op_polic=
y[CTRL_ATTR_POLICY_DUMP_MAX + 1] =3D {
+    [CTRL_ATTR_POLICY_DO] =3D { =2E=
type =3D NLA_U32 },
+};
+
+static struct nla_policy ovpn_cap_attr_policy[NL=
_POLICY_TYPE_ATTR_MAX + 1] =3D {
+    [NL_POLICY_TYPE_ATTR_TYPE] =3D { =2Et=
ype =3D NLA_U32 },
+    [NL_POLICY_TYPE_ATTR_POLICY_IDX] =3D { =2Etype =3D =
NLA_U32 },
+};
+
+static int
+ovpn_cap_add_link(struct ovpn_cap_query *quer=
y, int policy, uint16_t id, int type, int nested)
+{
+    if (query->n_link=
s =3D=3D query->max_links)
+    {
+        size_t max_links =3D query->max_=
links ? 2 * query->max_links : OVPN_CAP_INITIAL_LINKS;
+        struct ovpn=
_cap_link *links =3D realloc(query->links, max_links * sizeof(*links));
+  =
      if (!links)
+        {
+            return -NLE_NOMEM;
+        }
+
+=
        query->links =3D links;
+        query->max_links =3D max_links;
+ =
   }
+
+    query->links[query->n_links++] =3D (struct ovpn_cap_link){ poli=
cy, id, type, nested };
+
+    return 0;
+}
+
+static const struct ovpn_cap=
_link *
+ovpn_cap_find(const struct ovpn_cap_query *query, int policy, uint=
16_t id)
+{
+    for (size_t i =3D 0; i < query->n_links; i++)
+    {
+    =
    if (query->links[i]=2Epolicy =3D=3D policy && query->links[i]=2Eid =3D=
=3D id)
+        {
+            return &query->links[i];
+        }
+    }
=
+
+    return NULL;
+}
+
+/*
+ * One message of the dump carries either the=
 command map or a slice of one
+ * policy=2E Everything is recorded and the=
 chain is followed only once the
+ * dump is complete, so the order of the =
messages does not matter=2E
+ */
+static int
+ovpn_cap_query_cb(struct nl_m=
sg *msg, void *arg)
+{
+    struct ovpn_cap_query *query =3D arg;
+    stru=
ct nlattr *tb[CTRL_ATTR_MAX + 1];
+    const struct genlmsghdr *ghdr =3D nl=
msg_data(nlmsg_hdr(msg));
+
+    query->err =3D nla_parse(tb, CTRL_ATTR_MAX=
, genlmsg_attrdata(ghdr, 0),
+                           genlmsg_attrlen(gh=
dr, 0), ovpn_cap_ctrl_policy);
+    if (query->err)
+    {
+        return =
NL_STOP;
+    }
+
+    /* CTRL_ATTR_OP_POLICY: which policy validates the d=
oit of each command */
+    if (tb[CTRL_ATTR_OP_POLICY])
+    {
+        co=
nst struct nlattr *nla_cmd;
+        int rem_cmd;
+
+        query->cmd_map=
 =3D true;
+
+        nla_for_each_nested(nla_cmd, tb[CTRL_ATTR_OP_POLICY],=
 rem_cmd)
+        {
+            struct nlattr *tb_cmd[CTRL_ATTR_POLICY_DU=
MP_MAX + 1];
+
+            query->err =3D nla_parse(tb_cmd, CTRL_ATTR_POLI=
CY_DUMP_MAX, nla_data(nla_cmd),
+                                   nla_len=
(nla_cmd), ovpn_cap_op_policy);
+            if (query->err)
+            {=

+                return NL_STOP;
+            }
+
+            if (tb_cmd[=
CTRL_ATTR_POLICY_DO])
+            {
+                query->err =3D ovpn_c=
ap_add_link(query, OVPN_CAP_CMD_MAP, (uint16_t)nla_type(nla_cmd),
+        =
                                       -1, (int)nla_get_u32(tb_cmd[CTRL_ATT=
R_POLICY_DO]));
+                if (query->err)
+                {
+      =
              return NL_STOP;
+                }
+            }
+        }
=
+    }
+
+    /* CTRL_ATTR_POLICY: which attributes each policy accepts */
=
+    if (!tb[CTRL_ATTR_POLICY])
+    {
+        return NL_OK;
+    }
+
+   =
 const struct nlattr *nla_policy;
+    int rem_policy;
+
+    nla_for_each_=
nested(nla_policy, tb[CTRL_ATTR_POLICY], rem_policy)
+    {
+        struct=
 nlattr *nla_attr;
+        int rem_attr;
+        int policy_id =3D nla_ty=
pe(nla_policy);
+
+        nla_for_each_nested(nla_attr, nla_policy, rem_at=
tr)
+        {
+            struct nlattr *tb_attr[NL_POLICY_TYPE_ATTR_MAX =
+ 1];
+            int attr_id =3D nla_type(nla_attr);
+            int typ=
e =3D -1;
+            int nested =3D -1;
+
+            query->err =3D nla=
_parse_nested(tb_attr, NL_POLICY_TYPE_ATTR_MAX, nla_attr,
+                =
                          ovpn_cap_attr_policy);
+            if (query->er=
r)
+            {
+                return NL_STOP;
+            }
+
+      =
      if (tb_attr[NL_POLICY_TYPE_ATTR_TYPE])
+            {
+              =
  type =3D (int)nla_get_u32(tb_attr[NL_POLICY_TYPE_ATTR_TYPE]);
+          =
  }
+            if (tb_attr[NL_POLICY_TYPE_ATTR_POLICY_IDX])
+            =
{
+                nested =3D (int)nla_get_u32(tb_attr[NL_POLICY_TYPE_ATTR_=
POLICY_IDX]);
+            }
+
+            query->err =3D ovpn_cap_add_lin=
k(query, policy_id, (uint16_t)attr_id, type, nested);
+            if (quer=
y->err)
+            {
+                return NL_STOP;
+            }
+   =
     }
+    }
+
+    return NL_OK;
+}
+
+/* Dump the policies of the family=
 into query->links=2E Returns 0, or the
+ * netlink error that kept us from=
 reading it all=2E */
+static int
+ovpn_cap_ask(struct ovpn_cap_query *quer=
y)
+{
+    struct nl_msg *nl_msg =3D NULL;
+    int ret =3D 0;
+
+    struc=
t nl_sock *nl_sock =3D nl_socket_alloc();
+    if (!nl_sock)
+    {
+      =
  return -NLE_NOMEM;
+    }
+
+    ret =3D genl_connect(nl_sock);
+    if (=
ret < 0)
+    {
+        goto out;
+    }
+    set_cloexec(nl_socket_get_fd=
(nl_sock));
+
+    nl_msg =3D nlmsg_alloc();
+    if (!nl_msg)
+    {
+    =
    ret =3D -NLE_NOMEM;
+        goto out;
+    }
+
+    /* nlctrl has a fi=
xed family id, so there is nothing to resolve first=2E
+     * Unlike CTRL_=
CMD_GETFAMILY, CTRL_CMD_GETPOLICY does not load the module:
+     * this re=
lies on dco_available() having resolved the family already=2E */
+    if (!=
genlmsg_put(nl_msg, NL_AUTO_PORT, NL_AUTO_SEQ, GENL_ID_CTRL, 0, NLM_F_DUMP,=

+                     CTRL_CMD_GETPOLICY, 0))
+    {
+        ret =3D -NLE=
_MSGSIZE;
+        goto out;
+    }
+
+    ret =3D nla_put_string(nl_msg, C=
TRL_ATTR_FAMILY_NAME, OVPN_FAMILY_NAME);
+    if (ret < 0)
+    {
+        =
goto out;
+    }
+
+    ret =3D nl_socket_modify_cb(nl_sock, NL_CB_VALID, N=
L_CB_CUSTOM, ovpn_cap_query_cb, query);
+    if (ret < 0)
+    {
+        g=
oto out;
+    }
+
+    ret =3D nl_send_auto(nl_sock, nl_msg);
+    if (ret =
< 0)
+    {
+        goto out;
+    }
+
+    ret =3D nl_recvmsgs_default(nl=
_sock);
+    if (ret >=3D 0)
+    {
+        ret =3D query->err;
+    }
+
+=
out:
+    nlmsg_free(nl_msg);
+    nl_socket_free(nl_sock);
+
+    return r=
et < 0 ? ret : 0;
+}
+
+/*
+ * Decide whether the kernel supports the requi=
rement, from the links the pass
+ * collected=2E A link the kernel never me=
ntioned is a no=2E A dump without a
+ * command map is not an answer either=
 way, and is reported as such, but the
+ * capability stays off just the sa=
me=2E
+ */
+static enum ovpn_cap_status
+ovpn_cap_resolve(const struct ovpn=
_cap_query *query, const struct ovpn_cap_req *req)
+{
+    /* no command ma=
p: the dump cannot say which policy validates the command */
+    if (!quer=
y->cmd_map)
+    {
+        return OVPN_CAP_UNKNOWN;
+    }
+
+    /* a lin=
k is missing: the command, the container or the target is not there */
+   =
 const struct ovpn_cap_link *link =3D ovpn_cap_find(query, OVPN_CAP_CMD_MAP=
, req->cmd);
+    if (link && req->nested_attr)
+    {
+        link =3D ov=
pn_cap_find(query, link->nested, req->nested_attr);
+    }
+    if (link)
+=
    {
+        link =3D ovpn_cap_find(query, link->nested, req->target_attr=
);
+    }
+    if (!link)
+    {
+        return OVPN_CAP_UNSUPPORTED;
+   =
 }
+
+    /* the whole chain is there: a yes only if the attribute has the =
type we
+     * would be writing into it */
+    return (link->type =3D=3D =
req->expected_type) ? OVPN_CAP_SUPPORTED : OVPN_CAP_UNSUPPORTED;
+}
+
+unsi=
gned int
+dco_probe_capabilities(void)
+{
+    if (dco_caps_resolved)
+    =
{
+        return dco_caps;
+    }
+
+    /* no capability is defined yet: =
resolve one whose answer we already know */
+    static const struct ovpn_c=
ap_req self_test =3D { 0, OVPN_CMD_PEER_NEW, OVPN_A_PEER,
+                =
                                   OVPN_A_PEER_ID, NL_ATTR_TYPE_U32 };
+   =
 struct ovpn_cap_query query;
+    CLEAR(query);
+    int err =3D ovpn_cap_=
ask(&query);
+    enum ovpn_cap_status status =3D err ? OVPN_CAP_UNKNOWN : =
ovpn_cap_resolve(&query, &self_test);
+    free(query=2Elinks);
+
+    msg(=
D_DCO_DEBUG, "%s: policy introspection self-test: %s (status %d, err %d)", =
__func__,
+        status =3D=3D OVPN_CAP_SUPPORTED ? "ok" : "unexpected", =
(int)status, err);
+
+    dco_caps_resolved =3D true;
+    msg(D_DCO_DEBUG,=
 "%s: DCO local capabilities: 0x%x", __func__, dco_caps);
+
+    return dco=
_caps;
+}
+
+#else  /* if HAVE_DECL_CTRL_ATTR_OP_POLICY */
+
+unsigned int
=
+dco_probe_capabilities(void)
+{
+    if (!dco_caps_resolved)
+    {
+     =
   msg(D_DCO_DEBUG,
+            "%s: built without netlink policy introspe=
ction, no DCO capability can be detected",
+            __func__);
+       =
 dco_caps_resolved =3D true;
+    }
+
+    return dco_caps;
+}
+
+#endif /*=
 if HAVE_DECL_CTRL_ATTR_OP_POLICY */
+
 static struct nl_msg *
 ovpn_dco_nl=
msg_create(const dco_context_t *dco, uint8_t cmd)
 {
@@ -428,6 +783,12 @@
 =
{
     dco->ovpn_dco_id =3D resolve_ovpn_netlink_id(M_FATAL);
 
+    /* not=
hing consumes the bitmap yet; resolve it here to exercise the path */
+    =
if (check_debug_level(D_DCO_DEBUG))
+    {
+        dco_probe_capabilities(=
);
+    }
+
     dco->nl_sock =3D nl_socket_alloc();
 
     if (!dco->nl_so=
ck)
diff --git a/src/openvpn/dco_win=2Ec b/src/openvpn/dco_win=2Ec
index 60=
74552=2E=2E0f2b9eb 100644
--- a/src/openvpn/dco_win=2Ec
+++ b/src/openvpn/d=
co_win=2Ec
@@ -612,6 +612,12 @@
     return 0;
 }
 
+unsigned int
+dco_prob=
e_capabilities(void)
+{
+    return 0;
+}
+
 bool
 dco_available(msglvl_t m=
sglevel)
 {
diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/uni=
t_tests/openvpn/Makefile=2Eam
index b06ae5e=2E=2Ede498d2 100644
--- a/tests=
/unit_tests/openvpn/Makefile=2Eam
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
index 0000000=2E=2E42a52cd
--- /dev/null
+++ b/tests/unit_tests/openvpn/=
test_dco=2Ec
@@ -0,0 +1,487 @@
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
+/* the bit is never read here, only the chain that would set it =
*/
+static const struct ovpn_cap_req test_req =3D { =2Ecap =3D 1u,
+       =
                                       =2Ecmd =3D OVPN_CMD_PEER_NEW,
+     =
                                         =2Enested_attr =3D OVPN_A_PEER,
+ =
                                             =2Etarget_attr =3D OVPN_A_PEER=
_KEEPALIVE_INTERVAL,
+                                              =2Eexpe=
cted_type =3D NL_ATTR_TYPE_U32 };
+
+/* the same requirement without a cont=
ainer: the target sits in the command's
+ * own policy */
+static const str=
uct ovpn_cap_req flat_req =3D { =2Ecap =3D 1u,
+                           =
                   =2Ecmd =3D OVPN_CMD_PEER_NEW,
+                         =
                     =2Enested_attr =3D 0,
+                               =
               =2Etarget_attr =3D OVPN_A_IFINDEX,
+                        =
                      =2Eexpected_type =3D NL_ATTR_TYPE_U32 };
+
+static st=
ruct ovpn_cap_query
+new_query(void)
+{
+    struct ovpn_cap_query query;
+=

+    CLEAR(query);
+    return query;
+}
+
+/* a CTRL_ATTR_OP_POLICY messa=
ge saying which policy validates `cmd` */
+static struct nl_msg *
+msg_op_p=
olicy(uint16_t cmd, uint32_t do_policy)
+{
+    struct nl_msg *msg =3D nlms=
g_alloc();
+    struct nlattr *ops, *op;
+
+    assert_non_null(msg);
+    =
assert_non_null(genlmsg_put(msg, NL_AUTO_PORT, NL_AUTO_SEQ, 0, 0, 0, CTRL_C=
MD_GETPOLICY, 0));
+
+    ops =3D nla_nest_start(msg, CTRL_ATTR_OP_POLICY);=

+    op =3D nla_nest_start(msg, cmd);
+    assert_int_equal(nla_put_u32(ms=
g, CTRL_ATTR_POLICY_DO, do_policy), 0);
+    nla_nest_end(msg, op);
+    nl=
a_nest_end(msg, ops);
+
+    return msg;
+}
+
+/* one attribute of a policy=
: its id, which field of its descriptor to set,
+ * and the value to put th=
ere */
+struct attr_desc
+{
+    uint16_t attr_id;
+    int field;
+    uin=
t32_t value;
+};
+
+/* a CTRL_ATTR_POLICY message describing `n` attributes=
 of one policy */
+static struct nl_msg *
+msg_policy_attrs(uint16_t policy=
_id, const struct attr_desc *descs, size_t n)
+{
+    struct nl_msg *msg =
=3D nlmsg_alloc();
+    struct nlattr *policies, *policy;
+
+    assert_non=
_null(msg);
+    assert_non_null(genlmsg_put(msg, NL_AUTO_PORT, NL_AUTO_SEQ=
, 0, 0, 0, CTRL_CMD_GETPOLICY, 0));
+
+    policies =3D nla_nest_start(msg,=
 CTRL_ATTR_POLICY);
+    policy =3D nla_nest_start(msg, policy_id);
+    fo=
r (size_t i =3D 0; i < n; i++)
+    {
+        struct nlattr *attr =3D nla_=
nest_start(msg, descs[i]=2Eattr_id);
+        assert_int_equal(nla_put_u32(=
msg, descs[i]=2Efield, descs[i]=2Evalue), 0);
+        nla_nest_end(msg, at=
tr);
+    }
+    nla_nest_end(msg, policy);
+    nla_nest_end(msg, policies=
);
+
+    return msg;
+}
+
+/* the shape the kernel actually sends: one att=
ribute per message */
+static struct nl_msg *
+msg_policy_attr(uint16_t pol=
icy_id, uint16_t attr_id, int field, uint32_t value)
+{
+    const struct a=
ttr_desc one =3D { attr_id, field, value };
+
+    return msg_policy_attrs(=
policy_id, &one, 1);
+}
+
+static void
+feed(struct ovpn_cap_query *query, =
struct nl_msg *msg)
+{
+    assert_int_equal(ovpn_cap_query_cb(msg, query),=
 NL_OK);
+    nlmsg_free(msg);
+}
+
+/* Walk the whole chain, with both pol=
icies carrying attributes we are not
+ * after and the ones we are neither =
first nor last, so that the pass has to
+ * skip past them rather than stop=
 at the first mismatch=2E */
+static void
+feed_full_chain(struct ovpn_cap_=
query *query)
+{
+    const struct attr_desc cmd_attrs[] =3D {
+        { O=
VPN_A_IFINDEX, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 },
+        { OVP=
N_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX, SUB_POLICY },
+        { OVPN_A_K=
EYCONF, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_NESTED },
+    };
+    const=
 struct attr_desc sub_attrs[] =3D {
+        { OVPN_A_PEER_ID, NL_POLICY_TY=
PE_ATTR_TYPE, NL_ATTR_TYPE_U32 },
+        { OVPN_A_PEER_REMOTE_PORT, NL_PO=
LICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U16 },
+        { test_req=2Etarget_attr,=
 NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 },
+        { OVPN_A_PEER_LOCAL=
_PORT, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U16 },
+    };
+
+    feed(qu=
ery, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(query, msg_po=
licy_attrs(CMD_POLICY, cmd_attrs, SIZE(cmd_attrs)));
+    feed(query, msg_p=
olicy_attrs(SUB_POLICY, sub_attrs, SIZE(sub_attrs)));
+}
+
+/* the map tell=
s us which policy validates the command we asked about */
+static void
+tes=
t_reads_command_policy(void **state)
+{
+    struct ovpn_cap_query query =
=3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_P=
OLICY));
+    const struct ovpn_cap_link *link =3D ovpn_cap_find(&query, OV=
PN_CAP_CMD_MAP, OVPN_CMD_PEER_NEW);
+    assert_non_null(link);
+    assert=
_int_equal(link->nested, CMD_POLICY);
+    free(query=2Elinks);
+}
+
+/* an=
d not about another one */
+static void
+test_ignores_other_command(void **=
state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    feed(&qu=
ery, msg_op_policy(OVPN_CMD_PEER_DEL, CMD_POLICY));
+    feed(&query, msg_p=
olicy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+      =
                           SUB_POLICY));
+    feed(&query, msg_policy_attr(=
SUB_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+            =
                     NL_ATTR_TYPE_U32));
+    assert_int_equal(ovpn_cap_res=
olve(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+=
}
+
+/* the nested attribute of that policy points at the sub-policy */
+st=
atic void
+test_follows_nested_attribute(void **state)
+{
+    struct ovpn_=
cap_query query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD=
_PEER_NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN=
_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                                 =
SUB_POLICY));
+    const struct ovpn_cap_link *link =3D ovpn_cap_find(&quer=
y, CMD_POLICY, OVPN_A_PEER);
+    assert_non_null(link);
+    assert_int_eq=
ual(link->nested, SUB_POLICY);
+    free(query=2Elinks);
+}
+
+/* an attrib=
ute id only means something inside its own policy, so the same
+ * number e=
lsewhere says nothing about our question: a command policy without
+ * the =
container is a no, whatever comes after it */
+static void
+test_ignores_ne=
sted_attribute_elsewhere(void **state)
+{
+    struct ovpn_cap_query query =
=3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_P=
OLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_IFINDEX, NL_P=
OLICY_TYPE_ATTR_TYPE,
+                                 NL_ATTR_TYPE_U32));=

+    feed(&query, msg_policy_attr(OTHER_POLICY, OVPN_A_PEER, NL_POLICY_TYP=
E_ATTR_POLICY_IDX,
+                                 SUB_POLICY));
+    fee=
d(&query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr, NL_POLICY_TYP=
E_ATTR_TYPE,
+                                 NL_ATTR_TYPE_U32));
+    ass=
ert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+=
    free(query=2Elinks);
+}
+
+/* the type of the target attribute is read =
in the sub-policy */
+static void
+test_reads_target_type(void **state)
+{
=
+    struct ovpn_cap_query query =3D new_query();
+
+    feed_full_chain(&q=
uery);
+    const struct ovpn_cap_link *link =3D ovpn_cap_find(&query, SUB_=
POLICY, test_req=2Etarget_attr);
+    assert_non_null(link);
+    assert_in=
t_equal(link->type, NL_ATTR_TYPE_U32);
+    free(query=2Elinks);
+}
+
+/* a=
nd the same holds for the target attribute: a type read off some other
+ * =
policy is not an answer to what we asked */
+static void
+test_ignores_targ=
et_attribute_elsewhere(void **state)
+{
+    struct ovpn_cap_query query =
=3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_P=
OLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLI=
CY_TYPE_ATTR_POLICY_IDX,
+                                 SUB_POLICY));
+ =
   feed(&query, msg_policy_attr(OTHER_POLICY, test_req=2Etarget_attr, NL_PO=
LICY_TYPE_ATTR_TYPE,
+                                 NL_ATTR_TYPE_U32));
=
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPO=
RTED);
+    free(query=2Elinks);
+}
+
+/* the command's own policy does get=
 read, so the target attribute has to be
+ * turned away there too: the sam=
e id there is a different attribute */
+static void
+test_ignores_target_at=
tribute_in_command_policy(void **state)
+{
+    struct ovpn_cap_query query=
 =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_=
POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POL=
ICY_TYPE_ATTR_POLICY_IDX,
+                                 SUB_POLICY));
+=
    feed(&query, msg_policy_attr(CMD_POLICY, test_req=2Etarget_attr, NL_POL=
ICY_TYPE_ATTR_TYPE,
+                                 NL_ATTR_TYPE_U32));
+=
    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPOR=
TED);
+    free(query=2Elinks);
+}
+
+/* the sub-policy is read too, so the=
 nested attribute has to be turned away
+ * there as well */
+static void
+=
test_ignores_nested_attribute_in_sub_policy(void **state)
+{
+    struct ov=
pn_cap_query query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_=
CMD_PEER_NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, O=
VPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                              =
   SUB_POLICY));
+    feed(&query, msg_policy_attr(SUB_POLICY, OVPN_A_PEER,=
 NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                                 OTHER_PO=
LICY));
+    feed(&query, msg_policy_attr(OTHER_POLICY, test_req=2Etarget_a=
ttr, NL_POLICY_TYPE_ATTR_TYPE,
+                                 NL_ATTR_TY=
PE_U32));
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_C=
AP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* an attribute that is th=
ere but not as a nest has nothing to follow */
+static void
+test_nested_at=
tribute_without_policy_idx(void **state)
+{
+    struct ovpn_cap_query quer=
y =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD=
_POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_PO=
LICY_TYPE_ATTR_TYPE,
+                                 NL_ATTR_TYPE_U32));
=
+    feed(&query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr, NL_PO=
LICY_TYPE_ATTR_TYPE,
+                                 NL_ATTR_TYPE_U32));
=
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPO=
RTED);
+    free(query=2Elinks);
+}
+
+/* and one that is a nest says nothi=
ng about the type we are after */
+static void
+test_target_attribute_witho=
ut_type(void **state)
+{
+    struct ovpn_cap_query query =3D new_query();
=
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    fee=
d(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLI=
CY_IDX,
+                                 SUB_POLICY));
+    feed(&query, m=
sg_policy_attr(SUB_POLICY, test_req=2Etarget_attr,
+                       =
          NL_POLICY_TYPE_ATTR_POLICY_IDX, OTHER_POLICY));
+    assert_int_e=
qual(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+    free(=
query=2Elinks);
+}
+
+/* a flat requirement needs no hop: the command's pol=
icy is where to look */
+static void
+test_flat_requirement_reads_command_p=
olicy(void **state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
=
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(=
&query, msg_policy_attr(CMD_POLICY, flat_req=2Etarget_attr, NL_POLICY_TYPE_=
ATTR_TYPE,
+                                 NL_ATTR_TYPE_U32));
+    asser=
t_int_equal(ovpn_cap_resolve(&query, &flat_req), OVPN_CAP_SUPPORTED);
+    =
free(query=2Elinks);
+}
+
+/* and an absent one is a plain no */
+static vo=
id
+test_flat_requirement_absent_is_unsupported(void **state)
+{
+    struc=
t ovpn_cap_query query =3D new_query();
+
+    feed(&query, msg_op_policy(O=
VPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr(OTHER_POL=
ICY, flat_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                   =
              NL_ATTR_TYPE_U32));
+    assert_int_equal(ovpn_cap_resolve(&q=
uery, &flat_req), OVPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/*=
 a message we cannot parse stops the pass with an error, rather than
+ * le=
aving a hole that would read as a no */
+static void
+test_malformed_messag=
e_stops(void **state)
+{
+    struct ovpn_cap_query query =3D new_query();
=
+    struct nl_msg *msg =3D nlmsg_alloc();
+    struct nlattr *ops, *op;
+
=
+    assert_non_null(msg);
+    assert_non_null(genlmsg_put(msg, NL_AUTO_PO=
RT, NL_AUTO_SEQ, 0, 0, 0, CTRL_CMD_GETPOLICY, 0));
+    ops =3D nla_nest_st=
art(msg, CTRL_ATTR_OP_POLICY);
+    op =3D nla_nest_start(msg, OVPN_CMD_PEE=
R_NEW);
+    assert_int_equal(nla_put_u16(msg, CTRL_ATTR_POLICY_DO, CMD_POL=
ICY), 0);
+    nla_nest_end(msg, op);
+    nla_nest_end(msg, ops);
+
+    a=
ssert_int_equal(ovpn_cap_query_cb(msg, &query), NL_STOP);
+    assert_true(=
query=2Eerr < 0);
+    assert_int_equal(query=2En_links, 0);
+    nlmsg_fre=
e(msg);
+    free(query=2Elinks);
+}
+
+/* nothing to read an answer out of=
 is not the same as a "no" */
+static void
+test_resolve_without_command_po=
licy(void **state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+=
    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNKNOWN)=
;
+}
+
+/* a kernel that does not nest the attribute simply never mentions =
it */
+static void
+test_resolve_nested_absent(void **state)
+{
+    struct=
 ovpn_cap_query query =3D new_query();
+
+    feed(&query, msg_op_policy(OV=
PN_CMD_PEER_NEW, CMD_POLICY));
+    assert_int_equal(ovpn_cap_resolve(&quer=
y, &test_req), OVPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* th=
e sub-policy is there but does not define the attribute: the ordinary no */=

+static void
+test_resolve_target_absent(void **state)
+{
+    struct ovpn=
_cap_query query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CM=
D_PEER_NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVP=
N_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                                =
 SUB_POLICY));
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), O=
VPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* right name, wrong =
type: not the attribute we would be writing */
+static void
+test_resolve_w=
rong_type(void **state)
+{
+    struct ovpn_cap_query query =3D new_query()=
;
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    f=
eed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_PO=
LICY_IDX,
+                                 SUB_POLICY));
+    feed(&query,=
 msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TY=
PE,
+                                 NL_ATTR_TYPE_U8));
+    assert_int_eq=
ual(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+    free(q=
uery=2Elinks);
+}
+
+/* and the whole chain, from a dump to a yes */
+stati=
c void
+test_resolve_complete_chain(void **state)
+{
+    struct ovpn_cap_q=
uery query =3D new_query();
+
+    feed_full_chain(&query);
+    assert_int=
_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_SUPPORTED);
+    free(=
query=2Elinks);
+}
+
+/* the kernel's order is not relied upon */
+static v=
oid
+test_resolve_any_order(void **state)
+{
+    struct ovpn_cap_query que=
ry =3D new_query();
+
+    feed(&query, msg_policy_attr(SUB_POLICY, test_re=
q=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                               =
  NL_ATTR_TYPE_U32));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_=
PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                                 SUB=
_POLICY));
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));=

+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_SUPPOR=
TED);
+    free(query=2Elinks);
+}
+
+/* a dump larger than the first alloc=
ation */
+static void
+test_resolve_large_dump(void **state)
+{
+    struct=
 ovpn_cap_query query =3D new_query();
+
+    for (uint16_t attr_id =3D 1; =
attr_id <=3D 3 * OVPN_CAP_INITIAL_LINKS; attr_id++)
+    {
+        feed(&q=
uery, msg_policy_attr(OTHER_POLICY, attr_id, NL_POLICY_TYPE_ATTR_TYPE,
+   =
                                  NL_ATTR_TYPE_U32));
+    }
+    feed_full=
_chain(&query);
+    assert_true(query=2En_links <=3D query=2Emax_links);
+=
    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_SUPPORTE=
D);
+    free(query=2Elinks);
+}
+
+int
+main(void)
+{
+    const struct CM=
UnitTest tests[] =3D {
+        cmocka_unit_test(test_reads_command_policy)=
,
+        cmocka_unit_test(test_ignores_other_command),
+        cmocka_un=
it_test(test_follows_nested_attribute),
+        cmocka_unit_test(test_igno=
res_nested_attribute_elsewhere),
+        cmocka_unit_test(test_reads_targe=
t_type),
+        cmocka_unit_test(test_ignores_target_attribute_elsewhere)=
,
+        cmocka_unit_test(test_ignores_target_attribute_in_command_policy=
),
+        cmocka_unit_test(test_ignores_nested_attribute_in_sub_policy),
=
+        cmocka_unit_test(test_nested_attribute_without_policy_idx),
+     =
   cmocka_unit_test(test_target_attribute_without_type),
+        cmocka_un=
it_test(test_flat_requirement_reads_command_policy),
+        cmocka_unit_t=
est(test_flat_requirement_absent_is_unsupported),
+        cmocka_unit_test=
(test_malformed_message_stops),
+        cmocka_unit_test(test_resolve_with=
out_command_policy),
+        cmocka_unit_test(test_resolve_nested_absent),=

+        cmocka_unit_test(test_resolve_target_absent),
+        cmocka_uni=
t_test(test_resolve_wrong_type),
+        cmocka_unit_test(test_resolve_com=
plete_chain),
+        cmocka_unit_test(test_resolve_any_order),
+        c=
mocka_unit_test(test_resolve_large_dump),
+    };
+
+    return cmocka_run_=
group_tests_name("dco", tests, NULL, NULL);
+}

-- 
To view, visit https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/1981?usp=3Demail
To unsubscribe, or for =
help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-B=
ranch: master
Gerrit-Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6
G=
errit-Change-Number: 1981
Gerrit-PatchSet: 5
Gerrit-Owner: Gianmarco De Gre=
gori <gianmarco@mandelbit=2Ecom>
Gerrit-Reviewer: Antonio Quartulli <antoni=
o@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-dev=
el <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <r=
alf@mandelbit=2Ecom>
Gerrit-Attention: Antonio Quartulli <antonio@mandelbit=
=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Attention: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>

--Zpgr6bzyP5Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Antonio Quartulli, Arne Schwabe, Gianmarco De Gregori=
, Ralf Lici=2E </p>
<p>Gianmarco De Gregori <strong>uploaded patch set #5</=
strong> to this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/1981?usp=3Demail">View Change</a></p><p>The following approvals =
got outdated and were removed:
Code-Review+2 by Antonio Quartulli, Code-Rev=
iew+2 by Ralf Lici</p><p>The change is no longer submittable: Code-Review a=
nd checks~ChecksSubmitRule are unsatisfied now=2E</p><pre class=3D"blocks" =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;">dco: det=
ect local kernel capabilities through netlink policies<br><br>The ovpn modu=
le lives in the kernel, so the attributes it accepts may<br>differ from wha=
t we were built against=2E CTRL_CMD_GETPOLICY dumps the<br>validation polic=
y of a family: which attributes each command takes, of<br>what type, and fo=
r a nested one the sub-policy that validates it=2E<br><br>Add a helper to q=
uery it, wrapped in dco_probe_capabilities() so the<br>rest of the tree nev=
er talks to netlink itself=2E Answering a requirement<br>means following a =
chain - which policy validates the command, where its<br>nested attribute p=
oints if it has one, what type the target attribute<br>has there=2E One dum=
p of the whole family answers every requirement: it is<br>recorded as it ar=
rives and the chains are followed once it is complete=2E<br><br>The answer =
has three values rather than two: without &quot;could not ask&quot;, a<br>n=
etlink error would look the same as a kernel without the feature=2E<br><br>=
The query needs uapi headers from 5=2E10 or later=2E Built against older<br=
>ones, it is left out and dco_probe_capabilities() reports no capability=2E=
<br><br>No capability is defined yet, so the bitmap comes back empty; the r=
ows<br>that fill it arrive with the features that need them=2E The unit tes=
t<br>feeds hand-built dumps to the pass and checks what each requirement<br=
>resolves to=2E<br><br>Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6=
<br>Signed-off-by: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt;<b=
r>---<br>M CMakeLists=2Etxt<br>M config=2Eh=2Ecmake=2Ein<br>M configure=2Ea=
c<br>M src/openvpn/dco=2Eh<br>M src/openvpn/dco_freebsd=2Ec<br>M src/openvp=
n/dco_linux=2Ec<br>M src/openvpn/dco_win=2Ec<br>M tests/unit_tests/openvpn/=
Makefile=2Eam<br>A tests/unit_tests/openvpn/mock_dco_dependencies=2Ec<br>A =
tests/unit_tests/openvpn/test_dco=2Ec<br>10 files changed, 1,006 insertions=
(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family=
: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopen=
vpn=2Enet:29418/openvpn refs/changes/81/1981/5</pre><pre style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/CMakeLi=
sts=2Etxt b/CMakeLists=2Etxt</span><br><span>index c6dcf65=2E=2Ef365b44 100=
644</span><br><span>--- a/CMakeLists=2Etxt</span><br><span>+++ b/CMakeLists=
=2Etxt</span><br><span>@@ -19,6 +19,7 @@</span><br><span> include(CheckLink=
erFlag OPTIONAL)</span><br><span> include(CheckTypeSize)</span><br><span> i=
nclude(CheckStructHasMember)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+include(CheckCSourceCompiles)</span><br><span> include(CTest)</spa=
n><br><span> </span><br><span> option(UNSUPPORTED_BUILDS &quot;Allow unsupp=
orted builds&quot; OFF)</span><br><span>@@ -205,6 +206,11 @@</span><br><spa=
n>     check_symbol_exists(getpeereid &quot;unistd=2Eh;sys/socket=2Eh&quot;=
 HAVE_GETPEEREID)</span><br><span> endif()</span><br><span> </span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+if (ENABLE_LINUXDCO)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    check_c_source_compiles(&quot=
;#include &lt;linux/genetlink=2Eh&gt;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+int main(void) { return CTRL_ATTR_OP_POLICY; }&quot; HAVE=
_DECL_CTRL_ATTR_OP_POLICY)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+endif ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span> check_include_files(grp=2Eh HAVE_GRP_H)</span><br><span> if (=
HAVE_GRP_H)</span><br><span>     check_symbol_exists(getgrnam grp=2Eh HAVE_=
GETGRNAM)</span><br><span>@@ -730,6 +736,12 @@</span><br><span>            =
 )</span><br><span>     endif ()</span><br><span> </span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    if (ENABLE_LINUXDCO AND HAVE_DECL_CTRL_A=
TTR_OP_POLICY)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   list(APPEND unit_tests</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            &quot;test_dco&quot;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            )</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    endif ()</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span>     if (NOT WIN32 AND ${ENABLE_PKCS11})</span><br><=
span>         set(_HAVE_SOFTHSM2 YES)</span><br><span>         find_program=
(P11TOOL p11tool)</span><br><span>@@ -973,6 +985,14 @@</span><br><span>    =
         )</span><br><span>     endif ()</span><br><span> </span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (TARGET test_dco)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        target_sources(test_dco=
 PRIVATE</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 tests/unit_tests/openvpn/mock_dco_dependencies=2Ec</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            tests/unit_tests/openvpn/mock=
_get_random=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        src/openvpn/fdmisc=2Ec</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            )</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    endif ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span>     target_compile_definitions(test_dhcp PRIVATE DHCP_UNIT_=
TEST)</span><br><span>     target_sources(test_dhcp PRIVATE</span><br><span=
>         tests/unit_tests/openvpn/mock_get_random=2Ec</span><br><span>diff=
 --git a/config=2Eh=2Ecmake=2Ein b/config=2Eh=2Ecmake=2Ein</span><br><span>=
index f7818cf=2E=2Eaa21532 100644</span><br><span>--- a/config=2Eh=2Ecmake=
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
n/dco_freebsd=2Ec b/src/openvpn/dco_freebsd=2Ec</span><br><span>index 11b8d=
ff=2E=2E9613c63 100644</span><br><span>--- a/src/openvpn/dco_freebsd=2Ec</s=
pan><br><span>+++ b/src/openvpn/dco_freebsd=2Ec</span><br><span>@@ -707,6 +=
707,12 @@</span><br><span>     return 0;</span><br><span> }</span><br><span=
> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+unsigned int</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+dco_probe_capabilities(v=
oid)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span> bool</span><br><span> dco_available(msg=
lvl_t msglevel)</span><br><span> {</span><br><span>diff --git a/src/openvpn=
/dco_linux=2Ec b/src/openvpn/dco_linux=2Ec</span><br><span>index 3a55b6e=2E=
=2Efefc517 100644</span><br><span>--- a/src/openvpn/dco_linux=2Ec</span><br=
><span>+++ b/src/openvpn/dco_linux=2Ec</span><br><span>@@ -103,6 +103,361 @=
@</span><br><span>     return ret;</span><br><span> }</span><br><span> </sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+/* What the local kerne=
l supports=2E It cannot change while we run, so the first</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * caller resolves it and the rest ju=
st read it=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sta=
tic unsigned int dco_caps =3D 0;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+static bool dco_caps_resolved =3D false;</span><br><span style=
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
>+    unsigned int cap;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    uint16_t cmd;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    uint16_t nested_attr; /* 0 if target_attr is not nested */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    uint16_t target_attr;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    int expected_type;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+/** the outcome of resolving one capability requirement *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+enum ovpn_cap_stat=
us</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    OVPN_CAP_UNKNOWN,     /**&lt; t=
he question could not be asked */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    OVPN_CAP_SUPPORTED,   /**&lt; the kernel accepts the attr=
ibute */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    OVPN_CA=
P_UNSUPPORTED, /**&lt; the kernel answered, and does not accept it */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* The command map is kept with the policies under this inde=
x: there `id` is a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* command and `nested` the policy of its doit=2E -1 means &quot;not reporte=
d&quot;=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#defin=
e OVPN_CAP_CMD_MAP (-2)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* ovpn on Linu=
x 7=2E3 reports 77 links */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#define OVPN_CAP_INITIAL_LINKS 128</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/* inside `policy`, attribute `id` has type `type` and, if nested, is</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * validated by polic=
y `nested` */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct=
 ovpn_cap_link</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    int policy;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    uint16_t id;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    int type;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    int nested;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
truct ovpn_cap_query</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_c=
ap_link *links;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
size_t n_links;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
size_t max_links;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool cmd_map; /* =
the dump carried a command map */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    int err;      /* a message we could not parse, or no memo=
ry to record it */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+static struct nla_policy ovpn_cap_ctr=
l_policy[CTRL_ATTR_MAX + 1] =3D {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    [CTRL_ATTR_POLICY] =3D { =2Etype =3D NLA_NESTED },</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    [CTRL_ATTR_OP_POLICY] =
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
00%, 40%);">+    static const struct ovpn_cap_req self_test =3D { 0, OVPN_C=
MD_PEER_NEW, OVPN_A_PEER,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                                                   OVPN_A_PEER_ID, NL=
_ATTR_TYPE_U32 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct ovpn_cap_query query;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    CLEAR(query);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    int err =3D ovpn_cap_ask(&amp;query);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    enum ovpn_cap_status status =3D err ? OV=
PN_CAP_UNKNOWN : ovpn_cap_resolve(&amp;query, &amp;self_test);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    msg(D_DCO_DEBUG, &quot;%s: policy introspe=
ction self-test: %s (status %d, err %d)&quot;, __func__,</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        status =3D=3D OVPN_CAP_SUPPORT=
ED ? &quot;ok&quot; : &quot;unexpected&quot;, (int)status, err);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    dco_caps_resolved =3D true;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    msg(D_DCO_DEBUG, &quot;%s: DCO lo=
cal capabilities: 0x%x&quot;, __func__, dco_caps);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    return dco_caps;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#else  /* if HAVE_DECL_C=
TRL_ATTR_OP_POLICY */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+unsigned int</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+dco_probe_capabilities(v=
oid)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    if (!dco_caps_resolved)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        msg(D_DCO_DEBUG,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            &quot;%s: built withou=
t netlink policy introspection, no DCO capability can be detected&quot;,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            __func__);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        dco_caps_re=
solved =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    return dco_caps;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#endif /* if HAVE_DECL_CTRL_ATTR_OP_POLICY */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span> static struct nl_msg *</span=
><br><span> ovpn_dco_nlmsg_create(const dco_context_t *dco, uint8_t cmd)</s=
pan><br><span> {</span><br><span>@@ -428,6 +783,12 @@</span><br><span> {</s=
pan><br><span>     dco-&gt;ovpn_dco_id =3D resolve_ovpn_netlink_id(M_FATAL)=
;</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    /* nothing consumes the bitmap yet; resolve it here to exercise the pat=
h */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (check_d=
ebug_level(D_DCO_DEBUG))</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        d=
co_probe_capabilities();</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span>     dco-&gt;nl_sock =3D nl_socket_alloc();</span><br><span> </span=
><br><span>     if (!dco-&gt;nl_sock)</span><br><span>diff --git a/src/open=
vpn/dco_win=2Ec b/src/openvpn/dco_win=2Ec</span><br><span>index 6074552=2E=
=2E0f2b9eb 100644</span><br><span>--- a/src/openvpn/dco_win=2Ec</span><br><=
span>+++ b/src/openvpn/dco_win=2Ec</span><br><span>@@ -612,6 +612,12 @@</sp=
an><br><span>     return 0;</span><br><span> }</span><br><span> </span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+unsigned int</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+dco_probe_capabilities(void)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    return 0;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span> bool</span><br><span> dco_available(msglvl_t msgleve=
l)</span><br><span> {</span><br><span>diff --git a/tests/unit_tests/openvpn=
/Makefile=2Eam b/tests/unit_tests/openvpn/Makefile=2Eam</span><br><span>ind=
ex b06ae5e=2E=2Ede498d2 100644</span><br><span>--- a/tests/unit_tests/openv=
pn/Makefile=2Eam</span><br><span>+++ b/tests/unit_tests/openvpn/Makefile=2E=
am</span><br><span>@@ -40,6 +40,12 @@</span><br><span> endif</span><br><spa=
n> endif</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+if HAVE_SITNL</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+if DCO_UNIT_TESTS</span><br><span style=3D"color: hsl(120, 100%, 40%);">+t=
est_binaries +=3D dco_testdriver</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+e=
ndif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n> if !CROSS_COMPILING</span><br><span> TESTS =3D $(test_binaries)</span><b=
r><span> endif</span><br><span>@@ -454,4 +460,16 @@</span><br><span> 	$(top=
_srcdir)/src/openvpn/run_command=2Ec \</span><br><span> 	$(top_srcdir)/src/=
openvpn/socket_util=2Ec</span><br><span> </span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+dco_testdriver_CFLAGS  =3D \</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+	-I$(top_srcdir)/include -I$(top_srcdir)/src=
/compat -I$(top_srcdir)/src/openvpn \</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+	@TEST_CFLAGS@ $(OPTIONAL_CRYPTO_CFLAGS)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+dco_testdriver_LDFLAGS =3D @TEST_LDF=
LAGS@ $(OPTIONAL_CRYPTO_LIBS)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+dco_testdriver_SOURCES =3D test_dco=2Ec \</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+	mock_msg=2Ec mock_msg=2Eh mock_dco_depen=
dencies=2Ec mock_get_random=2Ec test_common=2Eh \</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/compat/compat-strlcpy=2Ec =
\</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src=
/openvpn/buffer=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+	$(top_srcdir)/src/openvpn/fdmisc=2Ec \</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/platform=2Ec \</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/win3=
2-util=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span> build-tests-local: $(check_PROGRAMS)</span><br><span>diff --git a/=
tests/unit_tests/openvpn/mock_dco_dependencies=2Ec b/tests/unit_tests/openv=
pn/mock_dco_dependencies=2Ec</span><br><span>new file mode 100644</span><br=
><span>index 0000000=2E=2Ee7f20f5</span><br><span>--- /dev/null</span><br><=
span>+++ b/tests/unit_tests/openvpn/mock_dco_dependencies=2Ec</span><br><sp=
an>@@ -0,0 +1,80 @@</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN -- An=
 application to securely tunnel IP networks</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *             over a single UDP port, with support=
 for SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*             session authentication and key exchange,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ *             packet encryption, packet=
 authentication, and</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ *             packet compression=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ *  Copyright (C) 2002-2026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Copyright (C) 2026 Gia=
nmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *  This program is free software; you can redistribute it=
 and/or modify</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  i=
t under the terms of the GNU General Public License version 2</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *  as published by the Free Soft=
ware Foundation=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This program i=
s distributed in the hope that it will be useful,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; without even th=
e implied warranty of</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  GNU General Public Li=
cense for more details=2E</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  You sho=
uld have received a copy of the GNU General Public License along</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *  with this program; if not,=
 see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Stubs for what dco=
_linux=2Ec drags in but capability probing never reaches:</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *  the data path, the event loop and=
 the signal machinery=2E</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;config=2Eh&quo=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#include &quot;syshead=2Eh&quot;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#include &quot;dco=2Eh&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;crypto_backe=
nd=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#includ=
e &quot;forward=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#include &quot;multi=2Eh&quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#include &quot;networking=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &quot;socket_util=2Eh&quot;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+multi_process_incoming_dco(dco_context_t *dco)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+process_incoming_dco(dco=
_context_t *dco)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+register_signal(struct signal_info *si, int signum, const char *signal_te=
xt)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+net_iface_ne=
w(const openvpn_net_ctx_t *ctx, const openvpn_net_iface_t *iface, const cha=
r *type,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
   const void *arg)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return 0;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+n=
et_iface_del(const openvpn_net_ctx_t *ctx, const openvpn_net_iface_t *iface=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+uns=
igned int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+cipher_kt_=
key_size(const char *ciphername)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r=
eturn 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+const char *</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+print_sockaddr_ex(const struct sockaddr *addr, const ch=
ar *separator, const unsigned int flags,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                  struct gc_arena *gc)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    return &quot;[mock]&quot;;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/tests/unit=
_tests/openvpn/test_dco=2Ec b/tests/unit_tests/openvpn/test_dco=2Ec</span><=
br><span>new file mode 100644</span><br><span>index 0000000=2E=2E42a52cd</s=
pan><br><span>--- /dev/null</span><br><span>+++ b/tests/unit_tests/openvpn/=
test_dco=2Ec</span><br><span>@@ -0,0 +1,487 @@</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *  OpenVPN -- An application to securely tunnel IP networks</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *             over a si=
ngle UDP port, with support for SSL/TLS-based</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *             session authentication and key exc=
hange,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *           =
  packet encryption, packet authentication, and</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *             packet compression=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *  Copyright (C) 2002-2026 OpenVPN Inc &lt;sal=
es@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ *  Copyright (C) 2026 Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&=
gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *  This program is free software=
; you can redistribute it and/or modify</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *  it under the terms of the GNU General Public Licens=
e version 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as p=
ublished by the Free Software Foundation=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *  This program is distributed in the hope that it will be useful,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY =
WARRANTY; without even the implied warranty of</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR =
PURPOSE=2E  See the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *  GNU General Public License for more details=2E</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ *  You should have received a copy of the GNU General Public=
 License along</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  w=
ith this program; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *  Unit tests for the DCO capability queries=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *  Resolving a requirement is a pass over a policy dump t=
hat records what it</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *  reports, followed by a walk along what the pass recorded=2E The pass is=
 fed</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  dumps built=
 by hand, which cover what would otherwise need a particular</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *  kernel=2E</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#ifdef HAVE_CONFIG_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#include &quot;config=2Eh&quot;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;sysh=
ead=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;stdarg=2Eh&g=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;setj=
mp=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&lt;cmocka=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;dco_l=
inux=2Ec&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#define CMD_POLICY   4</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define SUB_POLICY   =
9</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define OTHER_POLI=
CY 7</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+/* the bit is never read here, onl=
y the chain that would set it */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+static const struct ovpn_cap_req test_req =3D { =2Ecap =3D 1u,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
                           =2Ecmd =3D OVPN_CMD_PEER_NEW,</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                                      =
        =2Enested_attr =3D OVPN_A_PEER,</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                                              =2Etarget=
_attr =3D OVPN_A_PEER_KEEPALIVE_INTERVAL,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                                              =2Eexpe=
cted_type =3D NL_ATTR_TYPE_U32 };</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* th=
e same requirement without a container: the target sits in the command&#39;=
s</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * own policy */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+static const struct o=
vpn_cap_req flat_req =3D { =2Ecap =3D 1u,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                                              =2Ecmd =
=3D OVPN_CMD_PEER_NEW,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                                              =2Enested_attr =3D 0,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                        =
                      =2Etarget_attr =3D OVPN_A_IFINDEX,</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                                      =
        =2Eexpected_type =3D NL_ATTR_TYPE_U32 };</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+static struct ovpn_cap_query</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+new_query(void)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct ovpn_cap_query query;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR=
(query);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return =
query;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+/* a CTRL_ATTR_OP_POLICY message saying which poli=
cy validates `cmd` */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+static struct nl_msg *</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+msg_op_policy(uint16_t cmd, uint32_t do_policy)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct nl_msg *msg =3D nlmsg_alloc();</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    struct nlattr *ops, *op;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_non_null(msg);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(genlmsg_put(msg, NL_A=
UTO_PORT, NL_AUTO_SEQ, 0, 0, 0, CTRL_CMD_GETPOLICY, 0));</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    ops =3D nla_nest_start(msg, CTRL_ATTR_OP_POLICY);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    op =3D nla_nest_sta=
rt(msg, cmd);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_int_equal(nla_put_u32(msg, CTRL_ATTR_POLICY_DO, do_policy), 0);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    nla_nest_end(msg, op);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    nla_nest_end(ms=
g, ops);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    return msg;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/* one attribute of a policy: its id, which field of its descriptor to =
set,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * and the valu=
e to put there */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
ruct attr_desc</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint16_t attr_id;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int field;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    uint32_t value;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* a CTRL_ATTR_POLICY message describing `n` attributes of o=
ne policy */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
struct nl_msg *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+msg_=
policy_attrs(uint16_t policy_id, const struct attr_desc *descs, size_t n)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct nl_msg *msg =3D nlmsg_alloc(=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct nlattr=
 *policies, *policy;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_nul=
l(msg);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_n=
on_null(genlmsg_put(msg, NL_AUTO_PORT, NL_AUTO_SEQ, 0, 0, 0, CTRL_CMD_GETPO=
LICY, 0));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    policies =3D nla_nest_st=
art(msg, CTRL_ATTR_POLICY);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    policy =3D nla_nest_start(msg, policy_id);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0; i &lt; n; i++)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        struct nlattr *attr =3D nl=
a_nest_start(msg, descs[i]=2Eattr_id);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        assert_int_equal(nla_put_u32(msg, descs[i]=2Efie=
ld, descs[i]=2Evalue), 0);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        nla_nest_end(msg, attr);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    nla_nest_end(msg, policy);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    nla_nest_end(msg, policies);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    return msg;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+/* the shape the kernel actual=
ly sends: one attribute per message */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+static struct nl_msg *</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+msg_policy_attr(uint16_t policy_id, uint16_t attr_id,=
 int field, uint32_t value)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const =
struct attr_desc one =3D { attr_id, field, value };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    return msg_policy_attrs(policy_id, &amp;one, 1);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+feed(struct ovpn_cap_query *query, struct nl_msg *msg)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_query_cb(msg, query), NL_=
OK);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    nlmsg_free(=
msg);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+/* Walk the whole chain, with both policies carryin=
g attributes we are not</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * after and the ones we are neither first nor last, so that the pass h=
as to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * skip past t=
hem rather than stop at the first mismatch=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+feed_full_chain(struct ovpn_cap_query *query)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    const struct attr_desc cmd_attrs[] =3D {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { OVPN_A_IFIN=
DEX, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 },</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        { OVPN_A_PEER, NL_POLICY_TYPE_ATTR_P=
OLICY_IDX, SUB_POLICY },</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        { OVPN_A_KEYCONF, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_NESTE=
D },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    const struct attr_desc s=
ub_attrs[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     { OVPN_A_PEER_ID, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 },</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        { OVPN_A_PEER_REMO=
TE_PORT, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U16 },</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        { test_req=2Etarget_attr, NL_POL=
ICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 },</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        { OVPN_A_PEER_LOCAL_PORT, NL_POLICY_TYPE_ATTR_T=
YPE, NL_ATTR_TYPE_U16 },</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(query, msg_op_poli=
cy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    feed(query, msg_policy_attrs(CMD_POLICY, cmd_attrs, SIZ=
E(cmd_attrs)));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
feed(query, msg_policy_attrs(SUB_POLICY, sub_attrs, SIZE(sub_attrs)));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* the map tells us which policy validates the command we as=
ked about */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_reads_comm=
and_policy(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ov=
pn_cap_query query =3D new_query();</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    const struct ovpn_cap_link=
 *link =3D ovpn_cap_find(&amp;query, OVPN_CAP_CMD_MAP, OVPN_CMD_PEER_NEW);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(=
link);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_in=
t_equal(link-&gt;nested, CMD_POLICY);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    free(query=2Elinks);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* and not abo=
ut another one */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
atic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_ignor=
es_other_command(void **state)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct ovpn_cap_query query =3D new_query();</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_DEL, CMD_POLICY));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg=
_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                         =
        SUB_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    feed(&amp;query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr, =
NL_POLICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                                 NL_ATTR_TYPE_U32));</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolv=
e(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+/* the nested attribute of that policy points at the sub-policy */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+test_follows_nested_attribute(void=
 **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_query qu=
ery =3D new_query();</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;quer=
y, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(CMD_POLI=
CY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                                 SUB_POLICY));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct ov=
pn_cap_link *link =3D ovpn_cap_find(&amp;query, CMD_POLICY, OVPN_A_PEER);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(l=
ink);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int=
_equal(link-&gt;nested, SUB_POLICY);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    free(query=2Elinks);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* an attribute=
 id only means something inside its own policy, so the same</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * number elsewhere says nothing ab=
out our question: a command policy without</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * the container is a no, whatever comes after it */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+test_ignores_nested_attribu=
te_elsewhere(void **state)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
ovpn_cap_query query =3D new_query();</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_pol=
icy_attr(CMD_POLICY, OVPN_A_IFINDEX, NL_POLICY_TYPE_ATTR_TYPE,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                                =
 NL_ATTR_TYPE_U32));</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    feed(&amp;query, msg_policy_attr(OTHER_POLICY, OVPN_A_PEER, NL_POLICY_=
TYPE_ATTR_POLICY_IDX,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                                 SUB_POLICY));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(SUB_POLIC=
Y, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                 NL_ATTR_=
TYPE_U32));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_int_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPOR=
TED);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(query=
=2Elinks);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+/* the type of the target attribute is read in=
 the sub-policy */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
tatic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_read=
s_target_type(void **state)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 ovpn_cap_query query =3D new_query();</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    feed_full_chain(&amp;query);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    const struct ovpn_cap_link *link =3D ovpn_cap_find(&amp;qu=
ery, SUB_POLICY, test_req=2Etarget_attr);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_non_null(link);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_int_equal(link-&gt;type, NL_ATTR_TY=
PE_U32);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(qu=
ery=2Elinks);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* and the same holds for the target attr=
ibute: a type read off some other</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * policy is not an answer to what we asked */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_ignores_target_attribute_elsewhere(v=
oid **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_query=
 query =3D new_query();</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;q=
uery, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(CMD_=
POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                 SUB_POLI=
CY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;=
query, msg_policy_attr(OTHER_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE=
_ATTR_TYPE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
                         NL_ATTR_TYPE_U32));</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolve(&amp;query, =
&amp;test_req), OVPN_CAP_UNSUPPORTED);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    free(query=2Elinks);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* the comman=
d&#39;s own policy does get read, so the target attribute has to be</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * turned away there too: t=
he same id there is a different attribute */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+test_ignores_target_attribute_in_command_policy(void **sta=
te)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_query query =
=3D new_query();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, m=
sg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(CMD_POLICY, =
OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                                 SUB_POLICY));</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, ms=
g_policy_attr(CMD_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
              NL_ATTR_TYPE_U32));</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_int_equal(ovpn_cap_resolve(&amp;query, &amp;test_r=
eq), OVPN_CAP_UNSUPPORTED);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    free(query=2Elinks);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* the sub-policy is rea=
d too, so the nested attribute has to be turned away</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * there as well */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+test_ignores_nested_attribute_in_sub_policy(void =
**state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_query que=
ry =3D new_query();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query=
, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(CMD_POLIC=
Y, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                                 SUB_POLICY));<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query,=
 msg_policy_attr(SUB_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                     =
            OTHER_POLICY));</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    feed(&amp;query, msg_policy_attr(OTHER_POLICY, test_req=2Etarge=
t_attr, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                                 NL_ATTR_TYPE_U32));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_ca=
p_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+/* an attribute that is there but not as a nest has nothing to fol=
low */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_nested_attribute=
_without_policy_idx(void **state)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct ovpn_cap_query query =3D new_query();</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, =
msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_TYPE,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                            =
     NL_ATTR_TYPE_U32));</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    feed(&amp;query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_att=
r, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                                 NL_ATTR_TYPE_U32));</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_res=
olve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/* and one that is a nest says nothing about the type we are after */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+test_target_attribute_without=
_type(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_ca=
p_query query =3D new_query();</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed=
(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_att=
r(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                                 SUB=
_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(=
&amp;query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                               =
  NL_POLICY_TYPE_ATTR_POLICY_IDX, OTHER_POLICY));</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolve(&amp;qu=
ery, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* a fla=
t requirement needs no hop: the command&#39;s policy is where to look */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+test_flat_requirement_reads_co=
mmand_policy(void **state)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
ovpn_cap_query query =3D new_query();</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_pol=
icy_attr(CMD_POLICY, flat_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                        =
         NL_ATTR_TYPE_U32));</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_int_equal(ovpn_cap_resolve(&amp;query, &amp;flat_req), =
OVPN_CAP_SUPPORTED);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    free(query=2Elinks);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+/* and an absent one is a plain=
 no */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_flat_requirement=
_absent_is_unsupported(void **state)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct ovpn_cap_query query =3D new_query();</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY))=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;quer=
y, msg_policy_attr(OTHER_POLICY, flat_req=2Etarget_attr, NL_POLICY_TYPE_ATT=
R_TYPE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
                     NL_ATTR_TYPE_U32));</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolve(&amp;query, &amp=
;flat_req), OVPN_CAP_UNSUPPORTED);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    free(query=2Elinks);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* a message we c=
annot parse stops the pass with an error, rather than</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * leaving a hole that would read as a no=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+test_malformed_message_s=
tops(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap=
_query query =3D new_query();</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct nl_msg *msg =3D nlmsg_alloc();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct nlattr *ops, *op;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_non_null(msg);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_non_null(genlmsg_put(msg, NL_AUTO_=
PORT, NL_AUTO_SEQ, 0, 0, 0, CTRL_CMD_GETPOLICY, 0));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ops =3D nla_nest_start(msg, CTRL_ATTR=
_OP_POLICY);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    op =
=3D nla_nest_start(msg, OVPN_CMD_PEER_NEW);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_int_equal(nla_put_u16(msg, CTRL_ATTR_POL=
ICY_DO, CMD_POLICY), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    nla_nest_end(msg, op);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    nla_nest_end(msg, ops);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_int_equal(ovpn_cap_query_cb(msg, &amp;query), NL_STOP);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(query=2Eerr=
 &lt; 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_int_equal(query=2En_links, 0);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    nlmsg_free(msg);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    free(query=2Elinks);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* nothing to read =
an answer out of is not the same as a &quot;no&quot; */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+test_resolve_without_command_policy(void **stat=
e)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_query query =3D=
 new_query();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn=
_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNKNOWN);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+/* a kernel that does not nest the attribute simply never mentions it */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+test_resolve_nested_absent(=
void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_quer=
y query =3D new_query();</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;=
query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolve(&am=
p;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
the sub-policy is there but does not define the attribute: the ordinary no =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+test_resolve_target_absen=
t(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_qu=
ery query =3D new_query();</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&am=
p;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(CM=
D_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                                 SUB_POL=
ICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_in=
t_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Eli=
nks);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+/* right name, wrong type: not the attribute we wou=
ld be writing */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sta=
tic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_resolv=
e_wrong_type(void **state)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
ovpn_cap_query query =3D new_query();</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_pol=
icy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                             =
    SUB_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  feed(&amp;query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr, NL_P=
OLICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                                 NL_ATTR_TYPE_U8));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolve(&am=
p;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
and the whole chain, from a dump to a yes */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+test_resolve_complete_chain(void **state)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    struct ovpn_cap_query query =3D new_query();</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    feed_full_chain(&amp;query);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_r=
esolve(&amp;query, &amp;test_req), OVPN_CAP_SUPPORTED);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/* the kernel&#39;s order is not relied upon */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+test_resolve_any_order(void **state)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct ovpn_cap_query query =3D new_query();</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(SUB=
_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                                 NL_=
ATTR_TYPE_U32));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 feed(&amp;query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_A=
TTR_POLICY_IDX,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
                             SUB_POLICY));</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW=
, CMD_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_int_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_SUPP=
ORTED);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(que=
ry=2Elinks);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+/* a dump larger than the first allocation *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+test_resolve_large_dump(vo=
id **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_query =
query =3D new_query();</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (uint16_=
t attr_id =3D 1; attr_id &lt;=3D 3 * OVPN_CAP_INITIAL_LINKS; attr_id++)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        feed(&amp;query, msg_policy_a=
ttr(OTHER_POLICY, attr_id, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                     NL_A=
TTR_TYPE_U32));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed_full_chai=
n(&amp;query);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_true(query=2En_links &lt;=3D query=2Emax_links);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolve(&a=
mp;query, &amp;test_req), OVPN_CAP_SUPPORTED);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+main(void)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    const struct CMUnitTest tests[] =3D {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test=
(test_reads_command_policy),</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        cmocka_unit_test(test_ignores_other_command),</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_fo=
llows_nested_attribute),</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        cmocka_unit_test(test_ignores_nested_attribute_elsewhere),</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_tes=
t(test_reads_target_type),</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        cmocka_unit_test(test_ignores_target_attribute_elsewhere),</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_t=
est(test_ignores_target_attribute_in_command_policy),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_ignores_nes=
ted_attribute_in_sub_policy),</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        cmocka_unit_test(test_nested_attribute_without_policy_idx=
),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_un=
it_test(test_target_attribute_without_type),</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_flat_requirement_rea=
ds_command_policy),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        cmocka_unit_test(test_flat_requirement_absent_is_unsupported),</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test=
(test_malformed_message_stops),</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        cmocka_unit_test(test_resolve_without_command_policy),<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_=
test(test_resolve_nested_absent),</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        cmocka_unit_test(test_resolve_target_absent),</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(te=
st_resolve_wrong_type),</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        cmocka_unit_test(test_resolve_complete_chain),</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_resolv=
e_any_order),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  cmocka_unit_test(test_resolve_large_dump),</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ret=
urn cmocka_run_group_tests_name(&quot;dco&quot;, tests, NULL, NULL);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br></pre><p>To vi=
ew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1981?usp=3D=
email">change 1981</a>=2E To unsubscribe, or for help writing mail filters,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">sett=
ings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"=
><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAct=
ion"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1981?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></d=
iv></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </d=
iv>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 1981 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 5 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Antonio Quartulli &lt;antonio@mandelb=
it=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf=
 Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gianm=
arco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div>

</body></html>
--Zpgr6bzyP5Y=--


--===============8747170018614437786==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8747170018614437786==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8747170018614437786==--

