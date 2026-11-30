Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF442606A33A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Phdqb+vv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XfPpA57K;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=amnS/4xp;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=INt5KDZ9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KhGlPwSHxex4WUT2fmThGaVAdhKmHGW8QJ8mLmiE1Vg=; b=Phdqb+vv52B41yFo3z9uNqzJpR
	0xQaxeQNMcdUwP6mys89A8UEH3S2ba5/FHCdqlZvqd4ILp8n48mPmvDDbkCKgfqLRO/MCVpFvNkDP
	lYOvJ32S7iE9YBhI9LGAl3Nc72M/0ETdrOX48SEU6FjanSnOs32w2zF5QzsHYi/F44qU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXzct-000000006DL-2EUT;
	Mon, 30 Nov 2026 11:32:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXzcr-000000006D6-27h5
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:32:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Rq9VxmED0l+GLVmJPDw8M4ZRsU/60JIRnL9ZTD2iXek=; b=XfPpA57KpcoHW/XdEqH99NqT3F
 /LotU5I/FlUZa0/S0Wf6nlC0+xRoWbINhQBPsjdT6xwKeFtv/5zo5/UgUBf7k2RsN793izp1/HgUv
 vffMGr2n9n7am76kmLh/KicM1oC1+V1eDDbass+fUFfdtHtYjzB1SkndKE8KeZZf1JiQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Rq9VxmED0l+GLVmJPDw8M4ZRsU/60JIRnL9ZTD2iXek=; b=amnS/4xp9GIOHQ2ZnW1B/ncnek
 1GuG3DeZoXGmqDKY/pyZxrQp8RSwygORf9eySGIFpSkQhdiMRkv44Rj4nR54qEOquk8TeSads6fpq
 YCX/INwHhzY1j2m7LH2hJ/Mm4Z4OeOl9mb9kLztiKCveB2mPANELiihiYdEhqzcWD2lQ=;
Received: from mail-ej1-f44.google.com ([209.85.218.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXzcm-000000003qH-1AXm for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:32:53 +0000
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c4395d31228so1782208866b.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 03:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796038362; x=1796643162; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Rq9VxmED0l+GLVmJPDw8M4ZRsU/60JIRnL9ZTD2iXek=;
 b=INt5KDZ9f48v2tElGjgylXz5gYEAFiBhjGqCSrT3vTR7AHbPrQMkMTIGFz7OwEpF3M
 yciWi6jIB3VDMqRBMAJyL72VMQ4dPuXZdDIgGcF8mj4R+NOkKMJa3Q9BNDpBVAcmp94D
 1VCCgrrbNFAmZxBZ309qYlBGpQkx0jskQD/w+AMdPzTHPZMHKRpbz/BlyY9bGuwHQs+q
 36MDhZBgjrk5bXr0LNct5lEQInYh66e1968faoltP9hGSSXmseu9glGh9vbjl7pRkArt
 P+TSZthCMjQWlFVUiuEuRoUegpY//rAL0/Nqivz0XS+YmSITppAl4uA5DqebyVskwe0k
 5xJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038362; x=1796643162;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Rq9VxmED0l+GLVmJPDw8M4ZRsU/60JIRnL9ZTD2iXek=;
 b=1LmjEhasoSowGQCbMLQykT/Bx/gG5XQLb32qTeWFdgNpeyPv30vlo48PHBBevPMm8B
 mY5F5yNlRdRMZMqv+17XKPKTpi9zaKwC+Ps0wFd3IJpzFOPUAZIUzvOaij3WoQuCSuV2
 IhweXALW7q1Q1qwmgtEuN8yXCDGV4V7hJeWEt0QJDJaI7kz6OI6oQzPKFRVNpeIRf1v3
 bEX1b7hd9eOWrT9kmeQv2wFX0TaUkzmnLxYZxMp4scrGEM54VWXwX4f3lSvUIpxogzxL
 Wu1phFNFEZqWBYc9O8O+B3d05A1T4lzz91oeLYDgjirE+jI29GzMT8VKv2k+a+5rKrAm
 x16g==
X-Gm-Message-State: APuU4Z9ei3hwcQr8A7RqpjiwxtyDJLkyQYpPexxovuFhE/TjLFZJFbKK
 cHUf6DWpwF8PaanbciPZ9ZUwcHoGdrQI+ptfp6c50RHAwRUYXE8BMTLHXXx1R5ApkHRYldPd7Dk
 iMpzLA0ZSoXUaJvdXGtEwUXiz+ASvKz32pzh4iMYUCpl/+Pmv3bsQEuJaVIOeHv+Zku4J
X-Gm-Gg: AZFdTZdq3+pO9DJQZjeEzZWLzvqx9yjGB4iPYDlGius/YPSygJk3bD4/F2zxFxNw2Yx
 oGiqWmRjHhxyEwSCS6f7B3MtYS/tP7fatxVuqRAPvm+SAPTy21hkShK6FpSnRyP3t2CvQ0VxRtK
 zB6b0eXpup86d1izPEWL1C5Mu63KGhNggXOOT/z4EMeFCQ4EhrXBdBTyV9axBn+vWXMtpfg4FSu
 Hq8/cvVXj2XXgR7BLsqQQ67j2QE47mjzGjaQ2O0eRe0tfy8TBAsXsatmcc+dfQmMFpfVDVII7Hc
 d/Tu2y7yuFjhFWB73Oc6Kw00cvz/hTshKgTYBfTqKix51xvy63i6gattywGgFueIQa2/czT8X6N
 mwAnTXJTslIonCLv1ZvEOglwwht7YugUf5r77z0o428p94G2U3GgywaT2b/IA1GCsTB8cgBB/Ml
 ckq9ZhLjBn5dBIyBcPkPlPGC++ua8vQkCJYdR2ajJ+8NEyFxlJb5yrORQ0Qbs7iA2xAomtrxy7x
 WQSkg/s9JSxzSCOx2XrdAFLZNM/4OPekEZCdiYkraF1nM6r7ogkJd7Cf+kuAbCUlLyRLUGVj4xX
 WYyXQb0r0g94XKEBxaUzQNopVwW7wdpy/PaaBa6S837u5ThexuUQoM6lVkDAiyMNd+3KB8FtUQr
 uSh9DJVv0P71+i75U5A4mAAuQ6VmI5rudG0OO8a4raQoakKPB5gFPjJ5PoU9i4lrw+DnPxZXREW
 w8R5lCl2zqqDGCq90=
X-Received: by 2002:a17:907:940a:b0:c33:dbe8:291c with SMTP id
 a640c23a62f3a-c513a807be9mr3041686866b.20.1796038360842; 
 Mon, 30 Nov 2026 03:32:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f281sm61147149f8f.22.2026.11.30.03.32.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:32:40 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 11:32:39 +0000
To: Gianmarco De Gregori <gianmarco@mandelbit.com>,
 Ralf Lici <ralf@mandelbit.com>, Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6
X-Gerrit-Change-Number: 1981
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1981?usp=email>
X-Gerrit-Commit: f326046475476172cc84e4efc8662f6088d22c88
In-Reply-To: <gerrit.1791286452000.I0051effe7f0636e30557d9ce92c50c458002f9e6@gerrit.openvpn.net>
References: <gerrit.1791286452000.I0051effe7f0636e30557d9ce92c50c458002f9e6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkxMjg2NDUyMDAwLkkwMDUxZWZmZTdmMDYzNmUzMDU1N2Q5Y2U5MmM1MGM0NTgwMDJmOWU2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <dcbe7cb85429fcb5f21505622fd57f4de1e1db5c-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXzcm-000000003qH-1AXm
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3894199202671507720=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3894199202671507720==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="0xyFiQY+m7A="; charset=UTF-8

--0xyFiQY+m7A=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#7) to the change originally cre=
ated by Gianmarco De Gregori=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/1981?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Antonio Quartulli, Code-Review+2 by Ralf Lici


Change s=
ubject: dco: detect local kernel capabilities through netlink policies
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

dco: detect loca=
l kernel capabilities through netlink policies

The ovpn module lives in th=
e kernel, so the attributes it accepts may
differ from what we were built a=
gainst=2E CTRL_CMD_GETPOLICY dumps the
validation policy of a family: which=
 attributes each command takes, of
what type, and for a nested one the sub-=
policy that validates it=2E

Add a helper to query it, wrapped in dco_probe=
_capabilities() so the
rest of the tree never talks to netlink itself=2E An=
swering a requirement
means following a chain - which policy validates the =
command, where its
nested attribute points if it has one, what type the tar=
get attribute
has there=2E One dump of the whole family answers every requi=
rement: it is
recorded as it arrives and the chains are followed once it is=
 complete=2E

The answer has three values rather than two: without "could n=
ot ask", a
netlink error would look the same as a kernel without the featur=
e=2E

The query needs uapi headers from 5=2E10 or later=2E Built against ol=
der
ones, it is left out and dco_probe_capabilities() reports no capability=
=2E

No capability is defined yet, so the bitmap comes back empty; the rows=

that fill it arrive with the features that need them=2E The unit test
feed=
s hand-built dumps to the pass and checks what each requirement
resolves to=
=2E

Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6
Signed-off-by: Gi=
anmarco De Gregori <gianmarco@mandelbit=2Ecom>
Acked-by: Ralf Lici <ralf@ma=
ndelbit=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1981
=
Message-Id: <20261130090650=2E11956-1-gert@greenie=2Emuc=2Ede>
URL: https:/=
/www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42191=
=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M CMakeLi=
sts=2Etxt
M config=2Eh=2Ecmake=2Ein
M configure=2Eac
M src/openvpn/dco=2Eh
=
M src/openvpn/dco_freebsd=2Ec
M src/openvpn/dco_linux=2Ec
M src/openvpn/dco=
_win=2Ec
M tests/unit_tests/openvpn/Makefile=2Eam
A tests/unit_tests/openvp=
n/mock_dco_dependencies=2Ec
A tests/unit_tests/openvpn/test_dco=2Ec
10 file=
s changed, 1,002 insertions(+), 0 deletions(-)


  git pull ssh://gerrit=2E=
openvpn=2Enet:29418/openvpn refs/changes/81/1981/7

diff --git a/CMakeLists=
=2Etxt b/CMakeLists=2Etxt
index c6dcf65=2E=2Ef365b44 100644
--- a/CMakeList=
s=2Etxt
+++ b/CMakeLists=2Etxt
@@ -19,6 +19,7 @@
 include(CheckLinkerFlag O=
PTIONAL)
 include(CheckTypeSize)
 include(CheckStructHasMember)
+include(Ch=
eckCSourceCompiles)
 include(CTest)
 
 option(UNSUPPORTED_BUILDS "Allow uns=
upported builds" OFF)
@@ -205,6 +206,11 @@
     check_symbol_exists(getpeer=
eid "unistd=2Eh;sys/socket=2Eh" HAVE_GETPEEREID)
 endif()
 
+if (ENABLE_LIN=
UXDCO)
+    check_c_source_compiles("#include <linux/genetlink=2Eh>
+int ma=
in(void) { return CTRL_ATTR_OP_POLICY; }" HAVE_DECL_CTRL_ATTR_OP_POLICY)
+e=
ndif ()
+
 check_include_files(grp=2Eh HAVE_GRP_H)
 if (HAVE_GRP_H)
     ch=
eck_symbol_exists(getgrnam grp=2Eh HAVE_GETGRNAM)
@@ -730,6 +736,12 @@
    =
         )
     endif ()
 
+    if (ENABLE_LINUXDCO AND HAVE_DECL_CTRL_ATTR=
_OP_POLICY)
+        list(APPEND unit_tests
+            "test_dco"
+      =
      )
+    endif ()
+
     if (NOT WIN32 AND ${ENABLE_PKCS11})
         s=
et(_HAVE_SOFTHSM2 YES)
         find_program(P11TOOL p11tool)
@@ -973,6 +98=
5,14 @@
             )
     endif ()
 
+    if (TARGET test_dco)
+        t=
arget_sources(test_dco PRIVATE
+            tests/unit_tests/openvpn/mock_d=
co_dependencies=2Ec
+            tests/unit_tests/openvpn/mock_get_random=
=2Ec
+            src/openvpn/fdmisc=2Ec
+            )
+    endif ()
+
   =
  target_compile_definitions(test_dhcp PRIVATE DHCP_UNIT_TEST)
     target_=
sources(test_dhcp PRIVATE
         tests/unit_tests/openvpn/mock_get_random=
=2Ec
diff --git a/config=2Eh=2Ecmake=2Ein b/config=2Eh=2Ecmake=2Ein
index f=
7818cf=2E=2Eaa21532 100644
--- a/config=2Eh=2Ecmake=2Ein
+++ b/config=2Eh=
=2Ecmake=2Ein
@@ -87,6 +87,9 @@
 /* Define to 1 if you have the `daemon' fu=
nction=2E */
 #cmakedefine HAVE_DAEMON
 
+/* Define to 1 if linux/genetlink=
=2Eh has netlink policy introspection (5=2E10) */
+#cmakedefine01 HAVE_DECL=
_CTRL_ATTR_OP_POLICY
+
 /* Define to 1 if you have the <direct=2Eh> header =
file=2E */
 #cmakedefine HAVE_DIRECT_H
 
diff --git a/configure=2Eac b/conf=
igure=2Eac
index 05fa964=2E=2Eef05253 100644
--- a/configure=2Eac
+++ b/con=
figure=2Eac
@@ -664,6 +664,7 @@
 		;;
 esac
 
+dco_unit_tests=3D"no"
 if te=
st "$enable_dco" !=3D "no"; then
 	enable_dco_arg=3D"$enable_dco"
 	if test=
 "${enable_iproute2}" =3D "yes"; then
@@ -692,6 +693,12 @@
 				OPTIONAL_LI=
BNL_GENL_CFLAGS=3D"${LIBNL_GENL_CFLAGS}"
 				OPTIONAL_LIBNL_GENL_LIBS=3D"$=
{LIBNL_GENL_LIBS}"
 
+				dnl
+				dnl Netlink policy introspection needs u=
api headers from 5=2E10
+				dnl
+				AC_CHECK_DECLS([CTRL_ATTR_OP_POLICY],=
 , , [[#include <linux/genetlink=2Eh>]])
+				dco_unit_tests=3D"${ac_cv_hav=
e_decl_CTRL_ATTR_OP_POLICY}"
+
 				AC_DEFINE(ENABLE_DCO, 1, [Enable shared=
 data channel offload])
 				AC_MSG_NOTICE([Enabled ovpn-dco (via ovpn kern=
el module) support for Linux])
 			fi
@@ -1340,6 +1347,7 @@
 AC_SUBST([PLUG=
IN_AUTH_PAM_LIBS])
 
 AM_CONDITIONAL([WIN32], [test "${WIN32}" =3D "yes"])
=
+AM_CONDITIONAL([DCO_UNIT_TESTS], [test "${dco_unit_tests}" =3D "yes"])
 AM=
_CONDITIONAL([GIT_CHECKOUT], [test "${GIT_CHECKOUT}" =3D "yes"])
 AM_CONDIT=
IONAL([ENABLE_PLUGIN_AUTH_PAM], [test "${enable_plugin_auth_pam}" =3D "yes"=
])
 AM_CONDITIONAL([ENABLE_PLUGIN_DOWN_ROOT], [test "${enable_plugin_down_r=
oot}" =3D "yes"])
diff --git a/src/openvpn/dco=2Eh b/src/openvpn/dco=2Eh
in=
dex c435f8c=2E=2Eb0a8621 100644
--- a/src/openvpn/dco=2Eh
+++ b/src/openvpn=
/dco=2Eh
@@ -254,6 +254,17 @@
  */
 bool
 dco_supports_epoch_data(const str=
uct context *c);
+
+/**
+ * Return a bitmap of DCO_CAP_* bits describing th=
e negotiable features the
+ * local kernel supports=2E Everything DCO does =
without negotiating is available
+ * regardless=2E Resolved once and reused=
; platforms without capability probing
+ * return 0=2E
+ *
+ * @return  bit=
mask of DCO_CAP_* flags; 0 both when the kernel supports none
+ *          =
of them and when it could not be asked
+ */
+unsigned int dco_probe_capabil=
ities(void);
 #else  /* if defined(ENABLE_DCO) */
 
 typedef void *dco_cont=
ext_t;
@@ -388,5 +399,11 @@
 {
     return false;
 }
+
+static inline unsig=
ned int
+dco_probe_capabilities(void)
+{
+    return 0;
+}
 #endif /* defin=
ed(ENABLE_DCO) */
 #endif /* ifndef DCO_H */
diff --git a/src/openvpn/dco_f=
reebsd=2Ec b/src/openvpn/dco_freebsd=2Ec
index 6701d21=2E=2Eb85b32c 100644
=
--- a/src/openvpn/dco_freebsd=2Ec
+++ b/src/openvpn/dco_freebsd=2Ec
@@ -707=
,6 +707,12 @@
     return 0;
 }
 
+unsigned int
+dco_probe_capabilities(voi=
d)
+{
+    return 0;
+}
+
 bool
 dco_available(msglvl_t msglevel)
 {
diff -=
-git a/src/openvpn/dco_linux=2Ec b/src/openvpn/dco_linux=2Ec
index b1d191e=
=2E=2E87130cd 100644
--- a/src/openvpn/dco_linux=2Ec
+++ b/src/openvpn/dco_=
linux=2Ec
@@ -99,6 +99,360 @@
     return ret;
 }
 
+/* What the local kern=
el supports=2E It cannot change while we run, so the first
+ * caller resol=
ves it and the rest just read it=2E */
+static unsigned int dco_caps =3D 0;=

+static bool dco_caps_resolved =3D false;
+
+#if HAVE_DECL_CTRL_ATTR_OP_PO=
LICY
+/*
+ * Netlink policy introspection: the ovpn module lives in the ker=
nel, so the
+ * attributes it accepts may differ from what we were built ag=
ainst=2E
+ * CTRL_CMD_GETPOLICY says which attributes each command takes an=
d of what type=2E
+ */
+
+/* One row per capability, all resolved from the =
same dump=2E A row can
+ * only ask for an attribute the dump reports: UNSP=
EC and REJECT ones never
+ * appear, and before Linux 7=2E4 neither do BE16=
/BE32 ones (b785f5c56fb3)=2E */
+struct ovpn_cap_req
+{
+    uint16_t cmd;
=
+    uint16_t nested_attr; /* 0 if target_attr is not nested */
+    uint16=
_t target_attr;
+    int expected_type;
+};
+
+/** the outcome of resolving=
 one capability requirement */
+enum ovpn_cap_status
+{
+    OVPN_CAP_UNKNO=
WN,     /**< the question could not be asked */
+    OVPN_CAP_SUPPORTED,   =
/**< the kernel accepts the attribute */
+    OVPN_CAP_UNSUPPORTED, /**< th=
e kernel answered, and does not accept it */
+};
+
+/* The command map is k=
ept with the policies under this index: there `id` is a
+ * command and `ne=
sted` the policy of its doit=2E -1 means "not reported"=2E */
+#define OVPN=
_CAP_CMD_MAP (-2)
+
+/* ovpn on Linux 7=2E3 reports 77 links */
+#define OV=
PN_CAP_INITIAL_LINKS 128
+
+/* inside `policy`, attribute `id` has type `ty=
pe` and, if nested, is
+ * validated by policy `nested` */
+struct ovpn_cap=
_link
+{
+    int policy;
+    uint16_t id;
+    int type;
+    int nested;=

+};
+
+struct ovpn_cap_query
+{
+    struct ovpn_cap_link *links;
+    siz=
e_t n_links;
+    size_t max_links;
+
+    bool cmd_map; /* the dump carrie=
d a command map */
+    int err;      /* a message we could not parse, or n=
o memory to record it */
+};
+
+static struct nla_policy ovpn_cap_ctrl_poli=
cy[CTRL_ATTR_MAX + 1] =3D {
+    [CTRL_ATTR_POLICY] =3D { =2Etype =3D NLA_N=
ESTED },
+    [CTRL_ATTR_OP_POLICY] =3D { =2Etype =3D NLA_NESTED },
+};
+
+=
static struct nla_policy ovpn_cap_op_policy[CTRL_ATTR_POLICY_DUMP_MAX + 1] =
=3D {
+    [CTRL_ATTR_POLICY_DO] =3D { =2Etype =3D NLA_U32 },
+};
+
+static=
 struct nla_policy ovpn_cap_attr_policy[NL_POLICY_TYPE_ATTR_MAX + 1] =3D {
=
+    [NL_POLICY_TYPE_ATTR_TYPE] =3D { =2Etype =3D NLA_U32 },
+    [NL_POLIC=
Y_TYPE_ATTR_POLICY_IDX] =3D { =2Etype =3D NLA_U32 },
+};
+
+static int
+ovp=
n_cap_add_link(struct ovpn_cap_query *query, int policy, uint16_t id, int t=
ype, int nested)
+{
+    if (query->n_links =3D=3D query->max_links)
+    {=

+        size_t max_links =3D query->max_links ? 2 * query->max_links : OV=
PN_CAP_INITIAL_LINKS;
+        struct ovpn_cap_link *links =3D realloc(quer=
y->links, max_links * sizeof(*links));
+        if (!links)
+        {
+   =
         return -NLE_NOMEM;
+        }
+
+        query->links =3D links;
+=
        query->max_links =3D max_links;
+    }
+
+    query->links[query->n=
_links++] =3D (struct ovpn_cap_link){ policy, id, type, nested };
+
+    re=
turn 0;
+}
+
+static const struct ovpn_cap_link *
+ovpn_cap_find(const stru=
ct ovpn_cap_query *query, int policy, uint16_t id)
+{
+    for (size_t i =
=3D 0; i < query->n_links; i++)
+    {
+        if (query->links[i]=2Epolic=
y =3D=3D policy && query->links[i]=2Eid =3D=3D id)
+        {
+            =
return &query->links[i];
+        }
+    }
+
+    return NULL;
+}
+
+/*
+ *=
 One message of the dump carries either the command map or a slice of one
+=
 * policy=2E Everything is recorded and the chain is followed only once the=

+ * dump is complete, so the order of the messages does not matter=2E
+ */=

+static int
+ovpn_cap_query_cb(struct nl_msg *msg, void *arg)
+{
+    stru=
ct ovpn_cap_query *query =3D arg;
+    struct nlattr *tb[CTRL_ATTR_MAX + 1]=
;
+    const struct genlmsghdr *ghdr =3D nlmsg_data(nlmsg_hdr(msg));
+
+   =
 query->err =3D nla_parse(tb, CTRL_ATTR_MAX, genlmsg_attrdata(ghdr, 0),
+  =
                         genlmsg_attrlen(ghdr, 0), ovpn_cap_ctrl_policy);
+=
    if (query->err)
+    {
+        return NL_STOP;
+    }
+
+    /* CTRL_A=
TTR_OP_POLICY: which policy validates the doit of each command */
+    if (=
tb[CTRL_ATTR_OP_POLICY])
+    {
+        const struct nlattr *nla_cmd;
+   =
     int rem_cmd;
+
+        query->cmd_map =3D true;
+
+        nla_for_ea=
ch_nested(nla_cmd, tb[CTRL_ATTR_OP_POLICY], rem_cmd)
+        {
+          =
  struct nlattr *tb_cmd[CTRL_ATTR_POLICY_DUMP_MAX + 1];
+
+            quer=
y->err =3D nla_parse(tb_cmd, CTRL_ATTR_POLICY_DUMP_MAX, nla_data(nla_cmd),
=
+                                   nla_len(nla_cmd), ovpn_cap_op_policy);
=
+            if (query->err)
+            {
+                return NL_STOP=
;
+            }
+
+            if (tb_cmd[CTRL_ATTR_POLICY_DO])
+         =
   {
+                query->err =3D ovpn_cap_add_link(query, OVPN_CAP_CMD_=
MAP, (uint16_t)nla_type(nla_cmd),
+                                        =
       -1, (int)nla_get_u32(tb_cmd[CTRL_ATTR_POLICY_DO]));
+               =
 if (query->err)
+                {
+                    return NL_STOP;
+ =
               }
+            }
+        }
+    }
+
+    /* CTRL_ATTR_POLIC=
Y: which attributes each policy accepts */
+    if (!tb[CTRL_ATTR_POLICY])
=
+    {
+        return NL_OK;
+    }
+
+    const struct nlattr *nla_policy=
;
+    int rem_policy;
+
+    nla_for_each_nested(nla_policy, tb[CTRL_ATTR_=
POLICY], rem_policy)
+    {
+        struct nlattr *nla_attr;
+        int =
rem_attr;
+        int policy_id =3D nla_type(nla_policy);
+
+        nla_f=
or_each_nested(nla_attr, nla_policy, rem_attr)
+        {
+            stru=
ct nlattr *tb_attr[NL_POLICY_TYPE_ATTR_MAX + 1];
+            int attr_id =
=3D nla_type(nla_attr);
+            int type =3D -1;
+            int nest=
ed =3D -1;
+
+            query->err =3D nla_parse_nested(tb_attr, NL_POLIC=
Y_TYPE_ATTR_MAX, nla_attr,
+                                          ovpn_=
cap_attr_policy);
+            if (query->err)
+            {
+            =
    return NL_STOP;
+            }
+
+            if (tb_attr[NL_POLICY_TYP=
E_ATTR_TYPE])
+            {
+                type =3D (int)nla_get_u32(tb_=
attr[NL_POLICY_TYPE_ATTR_TYPE]);
+            }
+            if (tb_attr[NL=
_POLICY_TYPE_ATTR_POLICY_IDX])
+            {
+                nested =3D (=
int)nla_get_u32(tb_attr[NL_POLICY_TYPE_ATTR_POLICY_IDX]);
+            }
+
=
+            query->err =3D ovpn_cap_add_link(query, policy_id, (uint16_t)a=
ttr_id, type, nested);
+            if (query->err)
+            {
+       =
         return NL_STOP;
+            }
+        }
+    }
+
+    return NL_=
OK;
+}
+
+/* Dump the policies of the family into query->links=2E Returns 0=
, or the
+ * netlink error that kept us from reading it all=2E */
+static i=
nt
+ovpn_cap_ask(struct ovpn_cap_query *query)
+{
+    struct nl_msg *nl_ms=
g =3D NULL;
+    int ret =3D 0;
+
+    struct nl_sock *nl_sock =3D nl_socke=
t_alloc();
+    if (!nl_sock)
+    {
+        return -NLE_NOMEM;
+    }
+
+=
    ret =3D genl_connect(nl_sock);
+    if (ret < 0)
+    {
+        goto o=
ut;
+    }
+    set_cloexec(nl_socket_get_fd(nl_sock));
+
+    nl_msg =3D n=
lmsg_alloc();
+    if (!nl_msg)
+    {
+        ret =3D -NLE_NOMEM;
+      =
  goto out;
+    }
+
+    /* nlctrl has a fixed family id, so there is noth=
ing to resolve first=2E
+     * Unlike CTRL_CMD_GETFAMILY, CTRL_CMD_GETPOLI=
CY does not load the module:
+     * this relies on dco_available() having =
resolved the family already=2E */
+    if (!genlmsg_put(nl_msg, NL_AUTO_POR=
T, NL_AUTO_SEQ, GENL_ID_CTRL, 0, NLM_F_DUMP,
+                     CTRL_CMD=
_GETPOLICY, 0))
+    {
+        ret =3D -NLE_MSGSIZE;
+        goto out;
+ =
   }
+
+    ret =3D nla_put_string(nl_msg, CTRL_ATTR_FAMILY_NAME, OVPN_FAMI=
LY_NAME);
+    if (ret < 0)
+    {
+        goto out;
+    }
+
+    ret =3D=
 nl_socket_modify_cb(nl_sock, NL_CB_VALID, NL_CB_CUSTOM, ovpn_cap_query_cb,=
 query);
+    if (ret < 0)
+    {
+        goto out;
+    }
+
+    ret =3D =
nl_send_auto(nl_sock, nl_msg);
+    if (ret < 0)
+    {
+        goto out;
=
+    }
+
+    ret =3D nl_recvmsgs_default(nl_sock);
+    if (ret >=3D 0)
+ =
   {
+        ret =3D query->err;
+    }
+
+out:
+    nlmsg_free(nl_msg);
+=
    nl_socket_free(nl_sock);
+
+    return ret < 0 ? ret : 0;
+}
+
+/*
+ * =
Decide whether the kernel supports the requirement, from the links the pass=

+ * collected=2E A link the kernel never mentioned is a no=2E A dump witho=
ut a
+ * command map is not an answer either way, and is reported as such, =
but the
+ * capability stays off just the same=2E
+ */
+static enum ovpn_ca=
p_status
+ovpn_cap_resolve(const struct ovpn_cap_query *query, const struct=
 ovpn_cap_req *req)
+{
+    /* no command map: the dump cannot say which po=
licy validates the command */
+    if (!query->cmd_map)
+    {
+        ret=
urn OVPN_CAP_UNKNOWN;
+    }
+
+    /* a link is missing: the command, the =
container or the target is not there */
+    const struct ovpn_cap_link *li=
nk =3D ovpn_cap_find(query, OVPN_CAP_CMD_MAP, req->cmd);
+    if (link && r=
eq->nested_attr)
+    {
+        link =3D ovpn_cap_find(query, link->nested=
, req->nested_attr);
+    }
+    if (link)
+    {
+        link =3D ovpn_ca=
p_find(query, link->nested, req->target_attr);
+    }
+    if (!link)
+    =
{
+        return OVPN_CAP_UNSUPPORTED;
+    }
+
+    /* the whole chain is=
 there: a yes only if the attribute has the type we
+     * would be writin=
g into it */
+    return (link->type =3D=3D req->expected_type) ? OVPN_CAP_=
SUPPORTED : OVPN_CAP_UNSUPPORTED;
+}
+
+unsigned int
+dco_probe_capabilitie=
s(void)
+{
+    if (dco_caps_resolved)
+    {
+        return dco_caps;
+  =
  }
+
+    /* no capability is defined yet: resolve one whose answer we alr=
eady know */
+    static const struct ovpn_cap_req self_test =3D { OVPN_CMD=
_PEER_NEW, OVPN_A_PEER,
+                                                  =
 OVPN_A_PEER_ID, NL_ATTR_TYPE_U32 };
+    struct ovpn_cap_query query;
+   =
 CLEAR(query);
+    int err =3D ovpn_cap_ask(&query);
+    enum ovpn_cap_st=
atus status =3D err ? OVPN_CAP_UNKNOWN : ovpn_cap_resolve(&query, &self_tes=
t);
+    free(query=2Elinks);
+
+    msg(D_DCO_DEBUG, "%s: policy introspec=
tion self-test: %s (status %d, err %d)", __func__,
+        status =3D=3D O=
VPN_CAP_SUPPORTED ? "ok" : "unexpected", (int)status, err);
+
+    dco_caps=
_resolved =3D true;
+    msg(D_DCO_DEBUG, "%s: DCO local capabilities: 0x%x=
", __func__, dco_caps);
+
+    return dco_caps;
+}
+
+#else  /* if HAVE_DEC=
L_CTRL_ATTR_OP_POLICY */
+
+unsigned int
+dco_probe_capabilities(void)
+{
+=
    if (!dco_caps_resolved)
+    {
+        msg(D_DCO_DEBUG,
+            "=
%s: built without netlink policy introspection, no DCO capability can be de=
tected",
+            __func__);
+        dco_caps_resolved =3D true;
+    =
}
+
+    return dco_caps;
+}
+
+#endif /* if HAVE_DECL_CTRL_ATTR_OP_POLICY =
*/
+
 static struct nl_msg *
 ovpn_dco_nlmsg_create(const dco_context_t *dc=
o, uint8_t cmd)
 {
@@ -424,6 +778,12 @@
 {
     dco->ovpn_dco_id =3D resolv=
e_ovpn_netlink_id(M_FATAL);
 
+    /* nothing consumes the bitmap yet; reso=
lve it here to exercise the path */
+    if (check_debug_level(D_DCO_DEBUG)=
)
+    {
+        dco_probe_capabilities();
+    }
+
     dco->nl_sock =3D =
nl_socket_alloc();
 
     if (!dco->nl_sock)
diff --git a/src/openvpn/dco_w=
in=2Ec b/src/openvpn/dco_win=2Ec
index 8a896e8=2E=2Ef0a839c 100644
--- a/sr=
c/openvpn/dco_win=2Ec
+++ b/src/openvpn/dco_win=2Ec
@@ -612,6 +612,12 @@
  =
   return 0;
 }
 
+unsigned int
+dco_probe_capabilities(void)
+{
+    retur=
n 0;
+}
+
 bool
 dco_available(msglvl_t msglevel)
 {
diff --git a/tests/uni=
t_tests/openvpn/Makefile=2Eam b/tests/unit_tests/openvpn/Makefile=2Eam
inde=
x b06ae5e=2E=2Ede498d2 100644
--- a/tests/unit_tests/openvpn/Makefile=2Eam
=
+++ b/tests/unit_tests/openvpn/Makefile=2Eam
@@ -40,6 +40,12 @@
 endif
 end=
if
 
+if HAVE_SITNL
+if DCO_UNIT_TESTS
+test_binaries +=3D dco_testdriver
+=
endif
+endif
+
 if !CROSS_COMPILING
 TESTS =3D $(test_binaries)
 endif
@@ -=
454,4 +460,16 @@
 	$(top_srcdir)/src/openvpn/run_command=2Ec \
 	$(top_srcd=
ir)/src/openvpn/socket_util=2Ec
 
+dco_testdriver_CFLAGS  =3D \
+	-I$(top_s=
rcdir)/include -I$(top_srcdir)/src/compat -I$(top_srcdir)/src/openvpn \
+	@=
TEST_CFLAGS@ $(OPTIONAL_CRYPTO_CFLAGS)
+dco_testdriver_LDFLAGS =3D @TEST_LD=
FLAGS@ $(OPTIONAL_CRYPTO_LIBS)
+dco_testdriver_SOURCES =3D test_dco=2Ec \
+=
	mock_msg=2Ec mock_msg=2Eh mock_dco_dependencies=2Ec mock_get_random=2Ec te=
st_common=2Eh \
+	$(top_srcdir)/src/compat/compat-strlcpy=2Ec \
+	$(top_src=
dir)/src/openvpn/buffer=2Ec \
+	$(top_srcdir)/src/openvpn/fdmisc=2Ec \
+	$(=
top_srcdir)/src/openvpn/platform=2Ec \
+	$(top_srcdir)/src/openvpn/win32-ut=
il=2Ec
+
 build-tests-local: $(check_PROGRAMS)
diff --git a/tests/unit_test=
s/openvpn/mock_dco_dependencies=2Ec b/tests/unit_tests/openvpn/mock_dco_dep=
endencies=2Ec
new file mode 100644
index 0000000=2E=2Ee7f20f5
--- /dev/null=

+++ b/tests/unit_tests/openvpn/mock_dco_dependencies=2Ec
@@ -0,0 +1,80 @@
=
+/*
+ *  OpenVPN -- An application to securely tunnel IP networks
+ *      =
       over a single UDP port, with support for SSL/TLS-based
+ *          =
   session authentication and key exchange,
+ *             packet encrypti=
on, packet authentication, and
+ *             packet compression=2E
+ *
+ =
*  Copyright (C) 2002-2026 OpenVPN Inc <sales@openvpn=2Enet>
+ *  Copyright=
 (C) 2026 Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
+ *
+ *  This pr=
ogram is free software; you can redistribute it and/or modify
+ *  it under=
 the terms of the GNU General Public License version 2
+ *  as published by=
 the Free Software Foundation=2E
+ *
+ *  This program is distributed in th=
e hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even =
the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PU=
RPOSE=2E  See the
+ *  GNU General Public License for more details=2E
+ *
+=
 *  You should have received a copy of the GNU General Public License along=

+ *  with this program; if not, see <https://www=2Egnu=2Eorg/licenses/>=2E=

+ */
+
+/*
+ *  Stubs for what dco_linux=2Ec drags in but capability probi=
ng never reaches:
+ *  the data path, the event loop and the signal machine=
ry=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#include "config=2Eh"
+#endif
+
+#inclu=
de "syshead=2Eh"
+#include "dco=2Eh"
+#include "crypto_backend=2Eh"
+#inclu=
de "forward=2Eh"
+#include "multi=2Eh"
+#include "networking=2Eh"
+#include=
 "socket_util=2Eh"
+
+void
+multi_process_incoming_dco(dco_context_t *dco)
=
+{
+}
+
+void
+process_incoming_dco(dco_context_t *dco)
+{
+}
+
+void
+regi=
ster_signal(struct signal_info *si, int signum, const char *signal_text)
+{=

+}
+
+int
+net_iface_new(const openvpn_net_ctx_t *ctx, const openvpn_net_i=
face_t *iface, const char *type,
+              const void *arg)
+{
+    re=
turn 0;
+}
+
+int
+net_iface_del(const openvpn_net_ctx_t *ctx, const openvp=
n_net_iface_t *iface)
+{
+    return 0;
+}
+
+unsigned int
+cipher_kt_key_s=
ize(const char *ciphername)
+{
+    return 0;
+}
+
+const char *
+print_soc=
kaddr_ex(const struct sockaddr *addr, const char *separator, const unsigned=
 int flags,
+                  struct gc_arena *gc)
+{
+    return "[mock]"=
;
+}
diff --git a/tests/unit_tests/openvpn/test_dco=2Ec b/tests/unit_tests/=
openvpn/test_dco=2Ec
new file mode 100644
index 0000000=2E=2E1be7ffe
--- /d=
ev/null
+++ b/tests/unit_tests/openvpn/test_dco=2Ec
@@ -0,0 +1,484 @@
+/*
+=
 *  OpenVPN -- An application to securely tunnel IP networks
+ *           =
  over a single UDP port, with support for SSL/TLS-based
+ *             se=
ssion authentication and key exchange,
+ *             packet encryption, p=
acket authentication, and
+ *             packet compression=2E
+ *
+ *  Co=
pyright (C) 2002-2026 OpenVPN Inc <sales@openvpn=2Enet>
+ *  Copyright (C) =
2026 Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
+ *
+ *  This program=
 is free software; you can redistribute it and/or modify
+ *  it under the =
terms of the GNU General Public License version 2
+ *  as published by the =
Free Software Foundation=2E
+ *
+ *  This program is distributed in the hop=
e that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the i=
mplied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=
=2E  See the
+ *  GNU General Public License for more details=2E
+ *
+ *  Y=
ou should have received a copy of the GNU General Public License along
+ * =
 with this program; if not, see <https://www=2Egnu=2Eorg/licenses/>=2E
+ */=

+
+/*
+ *  Unit tests for the DCO capability queries=2E
+ *
+ *  Resolving=
 a requirement is a pass over a policy dump that records what it
+ *  repor=
ts, followed by a walk along what the pass recorded=2E The pass is fed
+ * =
 dumps built by hand, which cover what would otherwise need a particular
+ =
*  kernel=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#include "config=2Eh"
+#endif
+
=
+#include "syshead=2Eh"
+
+#include <stdarg=2Eh>
+#include <setjmp=2Eh>
+#i=
nclude <cmocka=2Eh>
+
+#include "dco_linux=2Ec"
+
+#define CMD_POLICY   4
+=
#define SUB_POLICY   9
+#define OTHER_POLICY 7
+
+static const struct ovpn_=
cap_req test_req =3D { =2Ecmd =3D OVPN_CMD_PEER_NEW,
+                     =
                         =2Enested_attr =3D OVPN_A_PEER,
+                 =
                             =2Etarget_attr =3D OVPN_A_PEER_KEEPALIVE_INTER=
VAL,
+                                              =2Eexpected_type =3D NL=
_ATTR_TYPE_U32 };
+
+/* the same requirement without a container: the targe=
t sits in the command's
+ * own policy */
+static const struct ovpn_cap_req=
 flat_req =3D { =2Ecmd =3D OVPN_CMD_PEER_NEW,
+                            =
                  =2Enested_attr =3D 0,
+                                  =
            =2Etarget_attr =3D OVPN_A_IFINDEX,
+                           =
                   =2Eexpected_type =3D NL_ATTR_TYPE_U32 };
+
+static struc=
t ovpn_cap_query
+new_query(void)
+{
+    struct ovpn_cap_query query;
+
+ =
   CLEAR(query);
+    return query;
+}
+
+/* a CTRL_ATTR_OP_POLICY message =
saying which policy validates `cmd` */
+static struct nl_msg *
+msg_op_poli=
cy(uint16_t cmd, uint32_t do_policy)
+{
+    struct nl_msg *msg =3D nlmsg_a=
lloc();
+    struct nlattr *ops, *op;
+
+    assert_non_null(msg);
+    ass=
ert_non_null(genlmsg_put(msg, NL_AUTO_PORT, NL_AUTO_SEQ, 0, 0, 0, CTRL_CMD_=
GETPOLICY, 0));
+
+    ops =3D nla_nest_start(msg, CTRL_ATTR_OP_POLICY);
+ =
   op =3D nla_nest_start(msg, cmd);
+    assert_int_equal(nla_put_u32(msg, =
CTRL_ATTR_POLICY_DO, do_policy), 0);
+    nla_nest_end(msg, op);
+    nla_n=
est_end(msg, ops);
+
+    return msg;
+}
+
+/* one attribute of a policy: i=
ts id, which field of its descriptor to set,
+ * and the value to put there=
 */
+struct attr_desc
+{
+    uint16_t attr_id;
+    int field;
+    uint32=
_t value;
+};
+
+/* a CTRL_ATTR_POLICY message describing `n` attributes of=
 one policy */
+static struct nl_msg *
+msg_policy_attrs(uint16_t policy_id=
, const struct attr_desc *descs, size_t n)
+{
+    struct nl_msg *msg =3D n=
lmsg_alloc();
+    struct nlattr *policies, *policy;
+
+    assert_non_null=
(msg);
+    assert_non_null(genlmsg_put(msg, NL_AUTO_PORT, NL_AUTO_SEQ, 0, =
0, 0, CTRL_CMD_GETPOLICY, 0));
+
+    policies =3D nla_nest_start(msg, CTRL=
_ATTR_POLICY);
+    policy =3D nla_nest_start(msg, policy_id);
+    for (si=
ze_t i =3D 0; i < n; i++)
+    {
+        struct nlattr *attr =3D nla_nest_=
start(msg, descs[i]=2Eattr_id);
+        assert_int_equal(nla_put_u32(msg, =
descs[i]=2Efield, descs[i]=2Evalue), 0);
+        nla_nest_end(msg, attr);
=
+    }
+    nla_nest_end(msg, policy);
+    nla_nest_end(msg, policies);
+
=
+    return msg;
+}
+
+/* the shape the kernel actually sends: one attribut=
e per message */
+static struct nl_msg *
+msg_policy_attr(uint16_t policy_i=
d, uint16_t attr_id, int field, uint32_t value)
+{
+    const struct attr_d=
esc one =3D { attr_id, field, value };
+
+    return msg_policy_attrs(polic=
y_id, &one, 1);
+}
+
+static void
+feed(struct ovpn_cap_query *query, struc=
t nl_msg *msg)
+{
+    assert_int_equal(ovpn_cap_query_cb(msg, query), NL_O=
K);
+    nlmsg_free(msg);
+}
+
+/* Walk the whole chain, with both policies=
 carrying attributes we are not
+ * after and the ones we are neither first=
 nor last, so that the pass has to
+ * skip past them rather than stop at t=
he first mismatch=2E */
+static void
+feed_full_chain(struct ovpn_cap_query=
 *query)
+{
+    const struct attr_desc cmd_attrs[] =3D {
+        { OVPN_A=
_IFINDEX, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 },
+        { OVPN_A_P=
EER, NL_POLICY_TYPE_ATTR_POLICY_IDX, SUB_POLICY },
+        { OVPN_A_KEYCON=
F, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_NESTED },
+    };
+    const stru=
ct attr_desc sub_attrs[] =3D {
+        { OVPN_A_PEER_ID, NL_POLICY_TYPE_AT=
TR_TYPE, NL_ATTR_TYPE_U32 },
+        { OVPN_A_PEER_REMOTE_PORT, NL_POLICY_=
TYPE_ATTR_TYPE, NL_ATTR_TYPE_U16 },
+        { test_req=2Etarget_attr, NL_P=
OLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 },
+        { OVPN_A_PEER_LOCAL_PORT=
, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U16 },
+    };
+
+    feed(query, =
msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(query, msg_policy_=
attrs(CMD_POLICY, cmd_attrs, SIZE(cmd_attrs)));
+    feed(query, msg_policy=
_attrs(SUB_POLICY, sub_attrs, SIZE(sub_attrs)));
+}
+
+/* the map tells us =
which policy validates the command we asked about */
+static void
+test_rea=
ds_command_policy(void **state)
+{
+    struct ovpn_cap_query query =3D new=
_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY))=
;
+    const struct ovpn_cap_link *link =3D ovpn_cap_find(&query, OVPN_CAP_=
CMD_MAP, OVPN_CMD_PEER_NEW);
+    assert_non_null(link);
+    assert_int_eq=
ual(link->nested, CMD_POLICY);
+    free(query=2Elinks);
+}
+
+/* and not a=
bout another one */
+static void
+test_ignores_other_command(void **state)
=
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    feed(&query, ms=
g_op_policy(OVPN_CMD_PEER_DEL, CMD_POLICY));
+    feed(&query, msg_policy_a=
ttr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+             =
                    SUB_POLICY));
+    feed(&query, msg_policy_attr(SUB_POL=
ICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                   =
              NL_ATTR_TYPE_U32));
+    assert_int_equal(ovpn_cap_resolve(&q=
uery, &test_req), OVPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/*=
 the nested attribute of that policy points at the sub-policy */
+static vo=
id
+test_follows_nested_attribute(void **state)
+{
+    struct ovpn_cap_que=
ry query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_N=
EW, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER=
, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                                 SUB_POL=
ICY));
+    const struct ovpn_cap_link *link =3D ovpn_cap_find(&query, CMD_=
POLICY, OVPN_A_PEER);
+    assert_non_null(link);
+    assert_int_equal(lin=
k->nested, SUB_POLICY);
+    free(query=2Elinks);
+}
+
+/* an attribute id =
only means something inside its own policy, so the same
+ * number elsewher=
e says nothing about our question: a command policy without
+ * the contain=
er is a no, whatever comes after it */
+static void
+test_ignores_nested_at=
tribute_elsewhere(void **state)
+{
+    struct ovpn_cap_query query =3D new=
_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY))=
;
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_IFINDEX, NL_POLICY_T=
YPE_ATTR_TYPE,
+                                 NL_ATTR_TYPE_U32));
+    f=
eed(&query, msg_policy_attr(OTHER_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_=
POLICY_IDX,
+                                 SUB_POLICY));
+    feed(&quer=
y, msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_=
TYPE,
+                                 NL_ATTR_TYPE_U32));
+    assert_int=
_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+    fre=
e(query=2Elinks);
+}
+
+/* the type of the target attribute is read in the =
sub-policy */
+static void
+test_reads_target_type(void **state)
+{
+    st=
ruct ovpn_cap_query query =3D new_query();
+
+    feed_full_chain(&query);
=
+    const struct ovpn_cap_link *link =3D ovpn_cap_find(&query, SUB_POLICY,=
 test_req=2Etarget_attr);
+    assert_non_null(link);
+    assert_int_equal=
(link->type, NL_ATTR_TYPE_U32);
+    free(query=2Elinks);
+}
+
+/* and the =
same holds for the target attribute: a type read off some other
+ * policy =
is not an answer to what we asked */
+static void
+test_ignores_target_attr=
ibute_elsewhere(void **state)
+{
+    struct ovpn_cap_query query =3D new_q=
uery();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
=
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_A=
TTR_POLICY_IDX,
+                                 SUB_POLICY));
+    feed(&=
query, msg_policy_attr(OTHER_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE=
_ATTR_TYPE,
+                                 NL_ATTR_TYPE_U32));
+    asse=
rt_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+ =
   free(query=2Elinks);
+}
+
+/* the command's own policy does get read, so=
 the target attribute has to be
+ * turned away there too: the same id ther=
e is a different attribute */
+static void
+test_ignores_target_attribute_i=
n_command_policy(void **state)
+{
+    struct ovpn_cap_query query =3D new_=
query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));=

+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_=
ATTR_POLICY_IDX,
+                                 SUB_POLICY));
+    feed(=
&query, msg_policy_attr(CMD_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_=
ATTR_TYPE,
+                                 NL_ATTR_TYPE_U32));
+    asser=
t_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+  =
  free(query=2Elinks);
+}
+
+/* the sub-policy is read too, so the nested a=
ttribute has to be turned away
+ * there as well */
+static void
+test_igno=
res_nested_attribute_in_sub_policy(void **state)
+{
+    struct ovpn_cap_qu=
ery query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_=
NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEE=
R, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                                 SUB_PO=
LICY));
+    feed(&query, msg_policy_attr(SUB_POLICY, OVPN_A_PEER, NL_POLIC=
Y_TYPE_ATTR_POLICY_IDX,
+                                 OTHER_POLICY));
+=
    feed(&query, msg_policy_attr(OTHER_POLICY, test_req=2Etarget_attr, NL_P=
OLICY_TYPE_ATTR_TYPE,
+                                 NL_ATTR_TYPE_U32));=

+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPP=
ORTED);
+    free(query=2Elinks);
+}
+
+/* an attribute that is there but n=
ot as a nest has nothing to follow */
+static void
+test_nested_attribute_w=
ithout_policy_idx(void **state)
+{
+    struct ovpn_cap_query query =3D new=
_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY))=
;
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE=
_ATTR_TYPE,
+                                 NL_ATTR_TYPE_U32));
+    feed=
(&query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE=
_ATTR_TYPE,
+                                 NL_ATTR_TYPE_U32));
+    asse=
rt_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+ =
   free(query=2Elinks);
+}
+
+/* and one that is a nest says nothing about =
the type we are after */
+static void
+test_target_attribute_without_type(v=
oid **state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    fe=
ed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&query,=
 msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+=
                                 SUB_POLICY));
+    feed(&query, msg_policy=
_attr(SUB_POLICY, test_req=2Etarget_attr,
+                                =
 NL_POLICY_TYPE_ATTR_POLICY_IDX, OTHER_POLICY));
+    assert_int_equal(ovpn=
_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+    free(query=2El=
inks);
+}
+
+/* a flat requirement needs no hop: the command's policy is wh=
ere to look */
+static void
+test_flat_requirement_reads_command_policy(voi=
d **state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    feed=
(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&query, m=
sg_policy_attr(CMD_POLICY, flat_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE=
,
+                                 NL_ATTR_TYPE_U32));
+    assert_int_equ=
al(ovpn_cap_resolve(&query, &flat_req), OVPN_CAP_SUPPORTED);
+    free(quer=
y=2Elinks);
+}
+
+/* and an absent one is a plain no */
+static void
+test_=
flat_requirement_absent_is_unsupported(void **state)
+{
+    struct ovpn_ca=
p_query query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_P=
EER_NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr(OTHER_POLICY, flat=
_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                            =
     NL_ATTR_TYPE_U32));
+    assert_int_equal(ovpn_cap_resolve(&query, &fl=
at_req), OVPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* a messag=
e we cannot parse stops the pass with an error, rather than
+ * leaving a h=
ole that would read as a no */
+static void
+test_malformed_message_stops(v=
oid **state)
+{
+    struct ovpn_cap_query query =3D new_query();
+    stru=
ct nl_msg *msg =3D nlmsg_alloc();
+    struct nlattr *ops, *op;
+
+    asse=
rt_non_null(msg);
+    assert_non_null(genlmsg_put(msg, NL_AUTO_PORT, NL_AU=
TO_SEQ, 0, 0, 0, CTRL_CMD_GETPOLICY, 0));
+    ops =3D nla_nest_start(msg, =
CTRL_ATTR_OP_POLICY);
+    op =3D nla_nest_start(msg, OVPN_CMD_PEER_NEW);
+=
    assert_int_equal(nla_put_u16(msg, CTRL_ATTR_POLICY_DO, CMD_POLICY), 0);=

+    nla_nest_end(msg, op);
+    nla_nest_end(msg, ops);
+
+    assert_int=
_equal(ovpn_cap_query_cb(msg, &query), NL_STOP);
+    assert_true(query=2Ee=
rr < 0);
+    assert_int_equal(query=2En_links, 0);
+    nlmsg_free(msg);
+=
    free(query=2Elinks);
+}
+
+/* nothing to read an answer out of is not t=
he same as a "no" */
+static void
+test_resolve_without_command_policy(void=
 **state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    asser=
t_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNKNOWN);
+}
+
+/=
* a kernel that does not nest the attribute simply never mentions it */
+st=
atic void
+test_resolve_nested_absent(void **state)
+{
+    struct ovpn_cap=
_query query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PE=
ER_NEW, CMD_POLICY));
+    assert_int_equal(ovpn_cap_resolve(&query, &test_=
req), OVPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* the sub-pol=
icy is there but does not define the attribute: the ordinary no */
+static =
void
+test_resolve_target_absent(void **state)
+{
+    struct ovpn_cap_quer=
y query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NE=
W, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER,=
 NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                                 SUB_POLI=
CY));
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_U=
NSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* right name, wrong type: not=
 the attribute we would be writing */
+static void
+test_resolve_wrong_type=
(void **state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    =
feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&quer=
y, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,=

+                                 SUB_POLICY));
+    feed(&query, msg_poli=
cy_attr(SUB_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+    =
                             NL_ATTR_TYPE_U8));
+    assert_int_equal(ovpn_=
cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+    free(query=2Eli=
nks);
+}
+
+/* and the whole chain, from a dump to a yes */
+static void
+t=
est_resolve_complete_chain(void **state)
+{
+    struct ovpn_cap_query quer=
y =3D new_query();
+
+    feed_full_chain(&query);
+    assert_int_equal(ov=
pn_cap_resolve(&query, &test_req), OVPN_CAP_SUPPORTED);
+    free(query=2El=
inks);
+}
+
+/* the kernel's order is not relied upon */
+static void
+test=
_resolve_any_order(void **state)
+{
+    struct ovpn_cap_query query =3D ne=
w_query();
+
+    feed(&query, msg_policy_attr(SUB_POLICY, test_req=2Etarge=
t_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                                 NL_ATTR=
_TYPE_U32));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_=
POLICY_TYPE_ATTR_POLICY_IDX,
+                                 SUB_POLICY))=
;
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    ass=
ert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_SUPPORTED);
+  =
  free(query=2Elinks);
+}
+
+/* a dump larger than the first allocation */
=
+static void
+test_resolve_large_dump(void **state)
+{
+    struct ovpn_cap=
_query query =3D new_query();
+
+    for (uint16_t attr_id =3D 1; attr_id <=
=3D 3 * OVPN_CAP_INITIAL_LINKS; attr_id++)
+    {
+        feed(&query, msg=
_policy_attr(OTHER_POLICY, attr_id, NL_POLICY_TYPE_ATTR_TYPE,
+            =
                         NL_ATTR_TYPE_U32));
+    }
+    feed_full_chain(&q=
uery);
+    assert_true(query=2En_links <=3D query=2Emax_links);
+    asser=
t_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_SUPPORTED);
+    =
free(query=2Elinks);
+}
+
+int
+main(void)
+{
+    const struct CMUnitTest =
tests[] =3D {
+        cmocka_unit_test(test_reads_command_policy),
+      =
  cmocka_unit_test(test_ignores_other_command),
+        cmocka_unit_test(t=
est_follows_nested_attribute),
+        cmocka_unit_test(test_ignores_neste=
d_attribute_elsewhere),
+        cmocka_unit_test(test_reads_target_type),
=
+        cmocka_unit_test(test_ignores_target_attribute_elsewhere),
+      =
  cmocka_unit_test(test_ignores_target_attribute_in_command_policy),
+     =
   cmocka_unit_test(test_ignores_nested_attribute_in_sub_policy),
+        =
cmocka_unit_test(test_nested_attribute_without_policy_idx),
+        cmocka=
_unit_test(test_target_attribute_without_type),
+        cmocka_unit_test(t=
est_flat_requirement_reads_command_policy),
+        cmocka_unit_test(test_=
flat_requirement_absent_is_unsupported),
+        cmocka_unit_test(test_mal=
formed_message_stops),
+        cmocka_unit_test(test_resolve_without_comma=
nd_policy),
+        cmocka_unit_test(test_resolve_nested_absent),
+       =
 cmocka_unit_test(test_resolve_target_absent),
+        cmocka_unit_test(te=
st_resolve_wrong_type),
+        cmocka_unit_test(test_resolve_complete_cha=
in),
+        cmocka_unit_test(test_resolve_any_order),
+        cmocka_uni=
t_test(test_resolve_large_dump),
+    };
+
+    return cmocka_run_group_tes=
ts_name("dco", tests, NULL, NULL);
+}

-- 
To view, visit https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/1981?usp=3Demail
To unsubscribe, or for help writ=
ing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=


Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: ma=
ster
Gerrit-Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6
Gerrit-Cha=
nge-Number: 1981
Gerrit-PatchSet: 7
Gerrit-Owner: Gianmarco De Gregori <gia=
nmarco@mandelbit=2Ecom>
Gerrit-Reviewer: Antonio Quartulli <antonio@mandelb=
it=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit=
-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openv=
pn-devel@lists=2Esourceforge=2Enet>

--0xyFiQY+m7A=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #7</strong> to the change originally created by Gian=
marco De Gregori=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1981?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Antonio Quartulli, Code-Review+2 =
by Ralf Lici</p><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">dco: detect local kernel capabilities through=
 netlink policies<br><br>The ovpn module lives in the kernel, so the attrib=
utes it accepts may<br>differ from what we were built against=2E CTRL_CMD_G=
ETPOLICY dumps the<br>validation policy of a family: which attributes each =
command takes, of<br>what type, and for a nested one the sub-policy that va=
lidates it=2E<br><br>Add a helper to query it, wrapped in dco_probe_capabil=
ities() so the<br>rest of the tree never talks to netlink itself=2E Answeri=
ng a requirement<br>means following a chain - which policy validates the co=
mmand, where its<br>nested attribute points if it has one, what type the ta=
rget attribute<br>has there=2E One dump of the whole family answers every r=
equirement: it is<br>recorded as it arrives and the chains are followed onc=
e it is complete=2E<br><br>The answer has three values rather than two: wit=
hout &quot;could not ask&quot;, a<br>netlink error would look the same as a=
 kernel without the feature=2E<br><br>The query needs uapi headers from 5=
=2E10 or later=2E Built against older<br>ones, it is left out and dco_probe=
_capabilities() reports no capability=2E<br><br>No capability is defined ye=
t, so the bitmap comes back empty; the rows<br>that fill it arrive with the=
 features that need them=2E The unit test<br>feeds hand-built dumps to the =
pass and checks what each requirement<br>resolves to=2E<br><br>Change-Id: I=
0051effe7f0636e30557d9ce92c50c458002f9e6<br>Signed-off-by: Gianmarco De Gre=
gori &lt;gianmarco@mandelbit=2Ecom&gt;<br>Acked-by: Ralf Lici &lt;ralf@mand=
elbit=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1=
981<br>Message-Id: &lt;20261130090650=2E11956-1-gert@greenie=2Emuc=2Ede&gt;=
<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=
=2Enet/msg42191=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emu=
c=2Ede&gt;<br>---<br>M CMakeLists=2Etxt<br>M config=2Eh=2Ecmake=2Ein<br>M c=
onfigure=2Eac<br>M src/openvpn/dco=2Eh<br>M src/openvpn/dco_freebsd=2Ec<br>=
M src/openvpn/dco_linux=2Ec<br>M src/openvpn/dco_win=2Ec<br>M tests/unit_te=
sts/openvpn/Makefile=2Eam<br>A tests/unit_tests/openvpn/mock_dco_dependenci=
es=2Ec<br>A tests/unit_tests/openvpn/test_dco=2Ec<br>10 files changed, 1,00=
2 insertions(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D=
"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://g=
errit=2Eopenvpn=2Enet:29418/openvpn refs/changes/81/1981/7</pre><pre style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --=
git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><br><span>index c6dcf65=2E=
=2Ef365b44 100644</span><br><span>--- a/CMakeLists=2Etxt</span><br><span>++=
+ b/CMakeLists=2Etxt</span><br><span>@@ -19,6 +19,7 @@</span><br><span> inc=
lude(CheckLinkerFlag OPTIONAL)</span><br><span> include(CheckTypeSize)</spa=
n><br><span> include(CheckStructHasMember)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+include(CheckCSourceCompiles)</span><br><span> inclu=
de(CTest)</span><br><span> </span><br><span> option(UNSUPPORTED_BUILDS &quo=
t;Allow unsupported builds&quot; OFF)</span><br><span>@@ -205,6 +206,11 @@<=
/span><br><span>     check_symbol_exists(getpeereid &quot;unistd=2Eh;sys/so=
cket=2Eh&quot; HAVE_GETPEEREID)</span><br><span> endif()</span><br><span> <=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+if (ENABLE_LINUXDCO)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_c_source_=
compiles(&quot;#include &lt;linux/genetlink=2Eh&gt;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+int main(void) { return CTRL_ATTR_OP_POLI=
CY; }&quot; HAVE_DECL_CTRL_ATTR_OP_POLICY)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+endif ()</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span> check_include_files(grp=2Eh HAVE_GRP_H)</span=
><br><span> if (HAVE_GRP_H)</span><br><span>     check_symbol_exists(getgrn=
am grp=2Eh HAVE_GETGRNAM)</span><br><span>@@ -730,6 +736,12 @@</span><br><s=
pan>             )</span><br><span>     endif ()</span><br><span> </span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (ENABLE_LINUXDCO AND =
HAVE_DECL_CTRL_ATTR_OP_POLICY)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        list(APPEND unit_tests</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            &quot;test_dco&quot;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            )</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    endif ()</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span>     if (NOT WIN32 AND ${ENABLE_PKCS=
11})</span><br><span>         set(_HAVE_SOFTHSM2 YES)</span><br><span>     =
    find_program(P11TOOL p11tool)</span><br><span>@@ -973,6 +985,14 @@</spa=
n><br><span>             )</span><br><span>     endif ()</span><br><span> <=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (TARGET test_=
dco)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        target_=
sources(test_dco PRIVATE</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            tests/unit_tests/openvpn/mock_dco_dependencies=2Ec</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            tests/unit_test=
s/openvpn/mock_get_random=2Ec</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            src/openvpn/fdmisc=2Ec</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            )</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    endif ()</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span>     target_compile_definitions(test_dhcp PRIV=
ATE DHCP_UNIT_TEST)</span><br><span>     target_sources(test_dhcp PRIVATE</=
span><br><span>         tests/unit_tests/openvpn/mock_get_random=2Ec</span>=
<br><span>diff --git a/config=2Eh=2Ecmake=2Ein b/config=2Eh=2Ecmake=2Ein</s=
pan><br><span>index f7818cf=2E=2Eaa21532 100644</span><br><span>--- a/confi=
g=2Eh=2Ecmake=2Ein</span><br><span>+++ b/config=2Eh=2Ecmake=2Ein</span><br>=
<span>@@ -87,6 +87,9 @@</span><br><span> /* Define to 1 if you have the `da=
emon&#39; function=2E */</span><br><span> #cmakedefine HAVE_DAEMON</span><b=
r><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Define =
to 1 if linux/genetlink=2Eh has netlink policy introspection (5=2E10) */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#cmakedefine01 HAVE_DE=
CL_CTRL_ATTR_OP_POLICY</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span> /* Define to 1 if you have the &lt;direct=2Eh&gt; head=
er file=2E */</span><br><span> #cmakedefine HAVE_DIRECT_H</span><br><span> =
</span><br><span>diff --git a/configure=2Eac b/configure=2Eac</span><br><sp=
an>index 05fa964=2E=2Eef05253 100644</span><br><span>--- a/configure=2Eac</=
span><br><span>+++ b/configure=2Eac</span><br><span>@@ -664,6 +664,7 @@</sp=
an><br><span> 		;;</span><br><span> esac</span><br><span> </span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+dco_unit_tests=3D&quot;no&quot;</spa=
n><br><span> if test &quot;$enable_dco&quot; !=3D &quot;no&quot;; then</spa=
n><br><span> 	enable_dco_arg=3D&quot;$enable_dco&quot;</span><br><span> 	if=
 test &quot;${enable_iproute2}&quot; =3D &quot;yes&quot;; then</span><br><s=
pan>@@ -692,6 +693,12 @@</span><br><span> 				OPTIONAL_LIBNL_GENL_CFLAGS=3D=
&quot;${LIBNL_GENL_CFLAGS}&quot;</span><br><span> 				OPTIONAL_LIBNL_GENL_L=
IBS=3D&quot;${LIBNL_GENL_LIBS}&quot;</span><br><span> </span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+				dnl</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+				dnl Netlink policy introspection needs uapi head=
ers from 5=2E10</span><br><span style=3D"color: hsl(120, 100%, 40%);">+				=
dnl</span><br><span style=3D"color: hsl(120, 100%, 40%);">+				AC_CHECK_DEC=
LS([CTRL_ATTR_OP_POLICY], , , [[#include &lt;linux/genetlink=2Eh&gt;]])</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+				dco_unit_tests=3D&q=
uot;${ac_cv_have_decl_CTRL_ATTR_OP_POLICY}&quot;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span> 				AC_DEFINE(ENABLE_DCO, 1,=
 [Enable shared data channel offload])</span><br><span> 				AC_MSG_NOTICE([=
Enabled ovpn-dco (via ovpn kernel module) support for Linux])</span><br><sp=
an> 			fi</span><br><span>@@ -1340,6 +1347,7 @@</span><br><span> AC_SUBST([=
PLUGIN_AUTH_PAM_LIBS])</span><br><span> </span><br><span> AM_CONDITIONAL([W=
IN32], [test &quot;${WIN32}&quot; =3D &quot;yes&quot;])</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+AM_CONDITIONAL([DCO_UNIT_TESTS], [test =
&quot;${dco_unit_tests}&quot; =3D &quot;yes&quot;])</span><br><span> AM_CON=
DITIONAL([GIT_CHECKOUT], [test &quot;${GIT_CHECKOUT}&quot; =3D &quot;yes&qu=
ot;])</span><br><span> AM_CONDITIONAL([ENABLE_PLUGIN_AUTH_PAM], [test &quot=
;${enable_plugin_auth_pam}&quot; =3D &quot;yes&quot;])</span><br><span> AM_=
CONDITIONAL([ENABLE_PLUGIN_DOWN_ROOT], [test &quot;${enable_plugin_down_roo=
t}&quot; =3D &quot;yes&quot;])</span><br><span>diff --git a/src/openvpn/dco=
=2Eh b/src/openvpn/dco=2Eh</span><br><span>index c435f8c=2E=2Eb0a8621 10064=
4</span><br><span>--- a/src/openvpn/dco=2Eh</span><br><span>+++ b/src/openv=
pn/dco=2Eh</span><br><span>@@ -254,6 +254,17 @@</span><br><span>  */</span>=
<br><span> bool</span><br><span> dco_supports_epoch_data(const struct conte=
xt *c);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * Return a bitmap of DCO_CAP_* bits describing=
 the negotiable features the</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * local kernel supports=2E Everything DCO does without negotiatin=
g is available</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * re=
gardless=2E Resolved once and reused; platforms without capability probing<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * return 0=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @return  bitmask of DCO_CAP_* flags; 0=
 both when the kernel supports none</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ *          of them and when it could not be asked</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+unsigned int dco_probe_capabilities(void);</=
span><br><span> #else  /* if defined(ENABLE_DCO) */</span><br><span> </span=
><br><span> typedef void *dco_context_t;</span><br><span>@@ -388,5 +399,11 =
@@</span><br><span> {</span><br><span>     return false;</span><br><span> }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+static inline unsigned int</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+dco_probe_capabilities(void)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+}</span><br><span> #endif /* defined(ENABLE_DC=
O) */</span><br><span> #endif /* ifndef DCO_H */</span><br><span>diff --git=
 a/src/openvpn/dco_freebsd=2Ec b/src/openvpn/dco_freebsd=2Ec</span><br><spa=
n>index 6701d21=2E=2Eb85b32c 100644</span><br><span>--- a/src/openvpn/dco_f=
reebsd=2Ec</span><br><span>+++ b/src/openvpn/dco_freebsd=2Ec</span><br><spa=
n>@@ -707,6 +707,12 @@</span><br><span>     return 0;</span><br><span> }</s=
pan><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+unsi=
gned int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+dco_probe_c=
apabilities(void)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return 0;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span> bool</span><br><span> dco_=
available(msglvl_t msglevel)</span><br><span> {</span><br><span>diff --git =
a/src/openvpn/dco_linux=2Ec b/src/openvpn/dco_linux=2Ec</span><br><span>ind=
ex b1d191e=2E=2E87130cd 100644</span><br><span>--- a/src/openvpn/dco_linux=
=2Ec</span><br><span>+++ b/src/openvpn/dco_linux=2Ec</span><br><span>@@ -99=
,6 +99,360 @@</span><br><span>     return ret;</span><br><span> }</span><br=
><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* What the=
 local kernel supports=2E It cannot change while we run, so the first</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * caller resolves it and=
 the rest just read it=2E */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static unsigned int dco_caps =3D 0;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+static bool dco_caps_resolved =3D false;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#if HAVE_DECL_CTRL_ATTR_OP_POLICY</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * Netlink policy introspection: the ovpn module li=
ves in the kernel, so the</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * attributes it accepts may differ from what we were built against=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * CTRL_CMD_GETP=
OLICY says which attributes each command takes and of what type=2E</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+/* One row per capability, all resolved from the same dump=2E A=
 row can</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * only ask=
 for an attribute the dump reports: UNSPEC and REJECT ones never</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * appear, and before Linux 7=
=2E4 neither do BE16/BE32 ones (b785f5c56fb3)=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+struct ovpn_cap_req</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    uint16_t cmd;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    uint16_t nested_attr; /* 0 if target_attr is not nested *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint16_t targe=
t_attr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int expe=
cted_type;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+/** the outcome of resolving one capability r=
equirement */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+enum o=
vpn_cap_status</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    OVPN_CAP_UNKNOWN,  =
   /**&lt; the question could not be asked */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    OVPN_CAP_SUPPORTED,   /**&lt; the kernel acce=
pts the attribute */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    OVPN_CAP_UNSUPPORTED, /**&lt; the kernel answered, and does not accept=
 it */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/* The command map is kept with the policies unde=
r this index: there `id` is a</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * command and `nested` the policy of its doit=2E -1 means &quot;=
not reported&quot;=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#define OVPN_CAP_CMD_MAP (-2)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* o=
vpn on Linux 7=2E3 reports 77 links */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#define OVPN_CAP_INITIAL_LINKS 128</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* inside `policy`, attribute `id` has type `type` and, if n=
ested, is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * validat=
ed by policy `nested` */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+struct ovpn_cap_link</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int poli=
cy;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint16_t id;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int type;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    int nested;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+struct ovpn_cap_query</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct ovpn_cap_link *links;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    size_t n_links;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    size_t max_links;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool c=
md_map; /* the dump carried a command map */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    int err;      /* a message we could not parse,=
 or no memory to record it */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+static struct nla_policy o=
vpn_cap_ctrl_policy[CTRL_ATTR_MAX + 1] =3D {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    [CTRL_ATTR_POLICY] =3D { =2Etype =3D NLA_NESTE=
D },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    [CTRL_ATTR_=
OP_POLICY] =3D { =2Etype =3D NLA_NESTED },</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static struct=
 nla_policy ovpn_cap_op_policy[CTRL_ATTR_POLICY_DUMP_MAX + 1] =3D {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    [CTRL_ATTR_POLICY_DO] =
=3D { =2Etype =3D NLA_U32 },</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static struct nla_policy ov=
pn_cap_attr_policy[NL_POLICY_TYPE_ATTR_MAX + 1] =3D {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    [NL_POLICY_TYPE_ATTR_TYPE] =3D { =2Et=
ype =3D NLA_U32 },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   [NL_POLICY_TYPE_ATTR_POLICY_IDX] =3D { =2Etype =3D NLA_U32 },</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
ovpn_cap_add_link(struct ovpn_cap_query *query, int policy, uint16_t id, in=
t type, int nested)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (query-&gt;=
n_links =3D=3D query-&gt;max_links)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        size_t max_links =3D query-&gt;max_links ? 2 * query-&gt;max_link=
s : OVPN_CAP_INITIAL_LINKS;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        struct ovpn_cap_link *links =3D realloc(query-&gt;links, ma=
x_links * sizeof(*links));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (!links)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         return -NLE_NOMEM;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        query-&gt;lin=
ks =3D links;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  query-&gt;max_links =3D max_links;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    query-&gt;li=
nks[query-&gt;n_links++] =3D (struct ovpn_cap_link){ policy, id, type, nest=
ed };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
tatic const struct ovpn_cap_link *</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ovpn_cap_find(const struct ovpn_cap_query *query, int policy=
, uint16_t id)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0=
; i &lt; query-&gt;n_links; i++)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       if (query-&gt;links[i]=2Epolicy =3D=3D policy &amp;&amp; query-&gt;l=
inks[i]=2Eid =3D=3D id)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      return &amp;query-&gt;links[i];</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    return NULL;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * One =
message of the dump carries either the command map or a slice of one</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * policy=2E Everything is=
 recorded and the chain is followed only once the</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * dump is complete, so the order of the mess=
ages does not matter=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ovpn_cap_query_cb(str=
uct nl_msg *msg, void *arg)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 ovpn_cap_query *query =3D arg;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    struct nlattr *tb[CTRL_ATTR_MAX + 1];</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    const struct genlmsghdr *ghdr =3D nlm=
sg_data(nlmsg_hdr(msg));</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    query-&gt;=
err =3D nla_parse(tb, CTRL_ATTR_MAX, genlmsg_attrdata(ghdr, 0),</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                           genl=
msg_attrlen(ghdr, 0), ovpn_cap_ctrl_policy);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    if (query-&gt;err)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        return NL_STOP;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* CTRL_ATT=
R_OP_POLICY: which policy validates the doit of each command */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (tb[CTRL_ATTR_OP_POLICY]=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        const struct nlattr *nla=
_cmd;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        int re=
m_cmd;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        query-&gt;cmd_map =3D tr=
ue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        nla_for_each_nested(nla_cmd=
, tb[CTRL_ATTR_OP_POLICY], rem_cmd)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            struct nlattr *tb_cmd[CTRL_ATTR_POLICY_DUMP_MAX + 1];</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            query-&gt;err =3D nla_parse(t=
b_cmd, CTRL_ATTR_POLICY_DUMP_MAX, nla_data(nla_cmd),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                   nla_le=
n(nla_cmd), ovpn_cap_op_policy);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            if (query-&gt;err)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                return NL_STOP;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            if (tb_cmd[CTRL_ATTR_POLICY_DO])</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                query-&gt;err =3D ovpn_cap_add_link=
(query, OVPN_CAP_CMD_MAP, (uint16_t)nla_type(nla_cmd),</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                                        =
       -1, (int)nla_get_u32(tb_cmd[CTRL_ATTR_POLICY_DO]));</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                if (query-&gt;err)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                    ret=
urn NL_STOP;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
         }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    /* CTRL_ATTR_POLICY: which attributes each policy acce=
pts */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!tb[C=
TRL_ATTR_POLICY])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return N=
L_OK;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    const struct nlattr *nla_policy;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    int rem_policy;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    nla_for_each_nested(nla_policy, tb[CTRL_ATTR_=
POLICY], rem_policy)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struc=
t nlattr *nla_attr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        int rem_attr;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        int policy_id =3D nla_type(nla_policy);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        nla_for_each_nested(nla_attr, nla_policy, rem_attr)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            struct nlattr *tb_attr=
[NL_POLICY_TYPE_ATTR_MAX + 1];</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            int attr_id =3D nla_type(nla_attr);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            int type =3D -1;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            int nested =3D =
-1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            query-&gt;err =3D nla_p=
arse_nested(tb_attr, NL_POLICY_TYPE_ATTR_MAX, nla_attr,</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                                       =
   ovpn_cap_attr_policy);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            if (query-&gt;err)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                return NL_STOP;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          if (tb_attr[NL_POLICY_TYPE_ATTR_TYPE])</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                type =3D (int)nla_get_u32(tb_attr[NL=
_POLICY_TYPE_ATTR_TYPE]);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            if (tb_attr[NL_POLICY_TYPE_ATTR_POLICY_IDX])</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                nested =3D (int)nla_get_u32(=
tb_attr[NL_POLICY_TYPE_ATTR_POLICY_IDX]);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         query-&gt;err =3D ovpn_cap_add_link(query, policy_id, (uint16_t)at=
tr_id, type, nested);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            if (query-&gt;err)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                return NL_STOP;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    return NL_OK;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+/* Dump the policies of the family into query-&gt;links=2E Returns 0,=
 or the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * netlink e=
rror that kept us from reading it all=2E */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static int</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ovpn_cap_ask(struct ovpn_cap_query *query)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct nl_msg *nl_msg =3D NULL;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    int ret =3D 0;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct nl_sock *nl_sock =3D nl_socket_alloc();</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (!nl_sock)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        return -NLE_NOMEM;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    ret =3D genl_connect(nl_sock);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (ret &lt; 0)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        goto out;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    set_cl=
oexec(nl_socket_get_fd(nl_sock));</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    n=
l_msg =3D nlmsg_alloc();</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    if (!nl_msg)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ret =
=3D -NLE_NOMEM;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    goto out;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    /* nlctrl has a fixed family id, so=
 there is nothing to resolve first=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+     * Unlike CTRL_CMD_GETFAMILY, CTRL_CMD_GETPOLICY does=
 not load the module:</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+     * this relies on dco_available() having resolved the family already=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!genl=
msg_put(nl_msg, NL_AUTO_PORT, NL_AUTO_SEQ, GENL_ID_CTRL, 0, NLM_F_DUMP,</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                     CT=
RL_CMD_GETPOLICY, 0))</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ret =
=3D -NLE_MSGSIZE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      goto out;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    ret =3D nla_put_string(nl_msg, CT=
RL_ATTR_FAMILY_NAME, OVPN_FAMILY_NAME);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (ret &lt; 0)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        goto out;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    ret =3D nl_socket_modify_=
cb(nl_sock, NL_CB_VALID, NL_CB_CUSTOM, ovpn_cap_query_cb, query);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    if (ret &lt; 0)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        goto out;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    ret =3D nl_send_auto(nl_sock, nl_msg);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (ret &lt; 0)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        goto out;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    ret =3D nl_recvmsgs_d=
efault(nl_sock);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 if (ret &gt;=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ret =
=3D query-&gt;err;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+out:</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    nlmsg_free(nl_msg);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    nl_socket_free(nl_sock);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return ret &lt; 0 ? ret : 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Decide whether th=
e kernel supports the requirement, from the links the pass</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * collected=2E A link the kernel ne=
ver mentioned is a no=2E A dump without a</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * command map is not an answer either way, and is re=
ported as such, but the</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * capability stays off just the same=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static enum ovpn_cap_status</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ovpn_cap_resolve(const struct ovpn_cap_query *query, const=
 struct ovpn_cap_req *req)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* no c=
ommand map: the dump cannot say which policy validates the command */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!query-&gt;cmd_ma=
p)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        return OVPN_CAP_UNKNOWN=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    /* a link is missing: the command, the containe=
r or the target is not there */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    const struct ovpn_cap_link *link =3D ovpn_cap_find(query, O=
VPN_CAP_CMD_MAP, req-&gt;cmd);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    if (link &amp;&amp; req-&gt;nested_attr)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        link =3D ovpn_cap_find(query, link-&gt;nested=
, req-&gt;nested_attr);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (li=
nk)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        link =3D ovpn_cap_find=
(query, link-&gt;nested, req-&gt;target_attr);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (!link)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  return OVPN_CAP_UNSUPPORTED;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the whole chain=
 is there: a yes only if the attribute has the type we</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     * would be writing into it */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    return (link-&gt;type=
 =3D=3D req-&gt;expected_type) ? OVPN_CAP_SUPPORTED : OVPN_CAP_UNSUPPORTED;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+unsigned int</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+dco_probe_capabilities(void)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    if (dco_caps_resolved)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    return dco_caps;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    /* no capability is defined =
yet: resolve one whose answer we already know */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    static const struct ovpn_cap_req self_test=
 =3D { OVPN_CMD_PEER_NEW, OVPN_A_PEER,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                                                   OVPN_=
A_PEER_ID, NL_ATTR_TYPE_U32 };</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct ovpn_cap_query query;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    CLEAR(query);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    int err =3D ovpn_cap_ask(&amp;query);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    enum ovpn_cap_status status=
 =3D err ? OVPN_CAP_UNKNOWN : ovpn_cap_resolve(&amp;query, &amp;self_test);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Eli=
nks);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    msg(D_DCO_DEBUG, &quot;%s: po=
licy introspection self-test: %s (status %d, err %d)&quot;, __func__,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        status =3D=3D OVP=
N_CAP_SUPPORTED ? &quot;ok&quot; : &quot;unexpected&quot;, (int)status, err=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    dco_caps_resolved =3D true;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    msg(D_DCO_DEBUG, &qu=
ot;%s: DCO local capabilities: 0x%x&quot;, __func__, dco_caps);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    return dco_caps;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else  /* i=
f HAVE_DECL_CTRL_ATTR_OP_POLICY */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+unsi=
gned int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+dco_probe_c=
apabilities(void)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!dco_caps_re=
solved)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_DCO_DEBUG,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            &quot;%s:=
 built without netlink policy introspection, no DCO capability can be detec=
ted&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   __func__);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  dco_caps_resolved =3D true;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    return dco_caps;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#endif /* if HAVE_DECL_CTRL_ATTR_OP_POLICY */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> static struct n=
l_msg *</span><br><span> ovpn_dco_nlmsg_create(const dco_context_t *dco, ui=
nt8_t cmd)</span><br><span> {</span><br><span>@@ -424,6 +778,12 @@</span><b=
r><span> {</span><br><span>     dco-&gt;ovpn_dco_id =3D resolve_ovpn_netlin=
k_id(M_FATAL);</span><br><span> </span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    /* nothing consumes the bitmap yet; resolve it here to exe=
rcise the path */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  if (check_debug_level(D_DCO_DEBUG))</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        dco_probe_capabilities();</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span>     dco-&gt;nl_sock =3D nl_socket_alloc();</span><br>=
<span> </span><br><span>     if (!dco-&gt;nl_sock)</span><br><span>diff --g=
it a/src/openvpn/dco_win=2Ec b/src/openvpn/dco_win=2Ec</span><br><span>inde=
x 8a896e8=2E=2Ef0a839c 100644</span><br><span>--- a/src/openvpn/dco_win=2Ec=
</span><br><span>+++ b/src/openvpn/dco_win=2Ec</span><br><span>@@ -612,6 +6=
12,12 @@</span><br><span>     return 0;</span><br><span> }</span><br><span>=
 </span><br><span style=3D"color: hsl(120, 100%, 40%);">+unsigned int</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+dco_probe_capabilities(vo=
id)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span> bool</span><br><span> dco_available(msgl=
vl_t msglevel)</span><br><span> {</span><br><span>diff --git a/tests/unit_t=
ests/openvpn/Makefile=2Eam b/tests/unit_tests/openvpn/Makefile=2Eam</span><=
br><span>index b06ae5e=2E=2Ede498d2 100644</span><br><span>--- a/tests/unit=
_tests/openvpn/Makefile=2Eam</span><br><span>+++ b/tests/unit_tests/openvpn=
/Makefile=2Eam</span><br><span>@@ -40,6 +40,12 @@</span><br><span> endif</s=
pan><br><span> endif</span><br><span> </span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+if HAVE_SITNL</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+if DCO_UNIT_TESTS</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+test_binaries +=3D dco_testdriver</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+endif</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span> if !CROSS_COMPILING</span><br><span> TESTS =3D $(test_binari=
es)</span><br><span> endif</span><br><span>@@ -454,4 +460,16 @@</span><br><=
span> 	$(top_srcdir)/src/openvpn/run_command=2Ec \</span><br><span> 	$(top_=
srcdir)/src/openvpn/socket_util=2Ec</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+dco_testdriver_CFLAGS  =3D \</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+	-I$(top_srcdir)/include -I$(top=
_srcdir)/src/compat -I$(top_srcdir)/src/openvpn \</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+	@TEST_CFLAGS@ $(OPTIONAL_CRYPTO_CFLAGS)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+dco_testdriver_LDFLAGS =
=3D @TEST_LDFLAGS@ $(OPTIONAL_CRYPTO_LIBS)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+dco_testdriver_SOURCES =3D test_dco=2Ec \</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+	mock_msg=2Ec mock_msg=2Eh moc=
k_dco_dependencies=2Ec mock_get_random=2Ec test_common=2Eh \</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/compat/compat-s=
trlcpy=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_=
srcdir)/src/openvpn/buffer=2Ec \</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+	$(top_srcdir)/src/openvpn/fdmisc=2Ec \</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/platform=2Ec \=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/=
openvpn/win32-util=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span> build-tests-local: $(check_PROGRAMS)</span><br><span>d=
iff --git a/tests/unit_tests/openvpn/mock_dco_dependencies=2Ec b/tests/unit=
_tests/openvpn/mock_dco_dependencies=2Ec</span><br><span>new file mode 1006=
44</span><br><span>index 0000000=2E=2Ee7f20f5</span><br><span>--- /dev/null=
</span><br><span>+++ b/tests/unit_tests/openvpn/mock_dco_dependencies=2Ec</=
span><br><span>@@ -0,0 +1,80 @@</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  O=
penVPN -- An application to securely tunnel IP networks</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ *             over a single UDP port, =
with support for SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *             session authentication and key exchange,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ *             packet encryp=
tion, packet authentication, and</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *             packet compression=2E</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *  Copyright (C) 2002-2026 OpenVPN Inc &lt;sales@openvpn=2Ene=
t&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Copyright =
(C) 2026 Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *  This program is free software; you can redis=
tribute it and/or modify</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ *  it under the terms of the GNU General Public License version 2</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as published by the=
 Free Software Foundation=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This=
 program is distributed in the hope that it will be useful,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; witho=
ut even the implied warranty of</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See=
 the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  GNU General=
 Public License for more details=2E</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*  You should have received a copy of the GNU General Public License along<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with this progra=
m; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Stubs fo=
r what dco_linux=2Ec drags in but capability probing never reaches:</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ *  the data path, the even=
t loop and the signal machinery=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;conf=
ig=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#include &quot;syshead=2Eh&quot;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;dco=2Eh&quo=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;cr=
ypto_backend=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#include &quot;forward=2Eh&quot;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#include &quot;multi=2Eh&quot;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#include &quot;networking=2Eh&quot;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#include &quot;socket_util=2Eh&q=
uot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+multi_process_incoming_dco(dco_context_t *dco)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+vo=
id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+process_incoming_=
dco(dco_context_t *dco)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+register_signal(struct signal_info *si, int signum, const char *si=
gnal_text)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+net_i=
face_new(const openvpn_net_ctx_t *ctx, const openvpn_net_iface_t *iface, co=
nst char *type,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
          const void *arg)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return =
0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+int</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+net_iface_del(const openvpn_net_ctx_t *ctx, const openvpn_net_iface_t =
*iface)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+unsigned int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ciphe=
r_kt_key_size(const char *ciphername)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    return 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+const char *</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+print_sockaddr_ex(const struct sockaddr *addr, c=
onst char *separator, const unsigned int flags,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                  struct gc_arena *gc)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    return &quot;[mock]&quot;;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/test=
s/unit_tests/openvpn/test_dco=2Ec b/tests/unit_tests/openvpn/test_dco=2Ec</=
span><br><span>new file mode 100644</span><br><span>index 0000000=2E=2E1be7=
ffe</span><br><span>--- /dev/null</span><br><span>+++ b/tests/unit_tests/op=
envpn/test_dco=2Ec</span><br><span>@@ -0,0 +1,484 @@</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *  OpenVPN -- An application to securely tunnel IP networ=
ks</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *             ov=
er a single UDP port, with support for SSL/TLS-based</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *             session authentication and=
 key exchange,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   =
          packet encryption, packet authentication, and</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ *             packet compression=2E</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ *  Copyright (C) 2002-2026 OpenVPN Inc=
 &lt;sales@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *  Copyright (C) 2026 Gianmarco De Gregori &lt;gianmarco@mandelbi=
t=2Ecom&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This program is free =
software; you can redistribute it and/or modify</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *  it under the terms of the GNU General Publi=
c License version 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *  as published by the Free Software Foundation=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *  This program is distributed in the hope that it will b=
e useful,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  but WI=
THOUT ANY WARRANTY; without even the implied warranty of</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A P=
ARTICULAR PURPOSE=2E  See the</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *  GNU General Public License for more details=2E</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *  You should have received a copy of the GNU Gene=
ral Public License along</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ *  with this program; if not, see &lt;https://www=2Egnu=2Eorg/license=
s/&gt;=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *  Unit tests for the DCO capability queries=2E</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ *  Resolving a requirement is a pass over a polic=
y dump that records what it</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *  reports, followed by a walk along what the pass recorded=2E The=
 pass is fed</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  dum=
ps built by hand, which cover what would otherwise need a particular</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *  kernel=2E</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#ifdef HAVE_CONFIG_H</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#include &quot;config=2Eh&quot;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &q=
uot;syshead=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;stda=
rg=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&lt;setjmp=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
include &lt;cmocka=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &qu=
ot;dco_linux=2Ec&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define CMD_POLI=
CY   4</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define SUB_P=
OLICY   9</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define OT=
HER_POLICY 7</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+static const struct ovpn_c=
ap_req test_req =3D { =2Ecmd =3D OVPN_CMD_PEER_NEW,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                         =
     =2Enested_attr =3D OVPN_A_PEER,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                                              =2Etarget_at=
tr =3D OVPN_A_PEER_KEEPALIVE_INTERVAL,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                                              =2Eexpecte=
d_type =3D NL_ATTR_TYPE_U32 };</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* the s=
ame requirement without a container: the target sits in the command&#39;s</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * own policy */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+static const struct ovpn=
_cap_req flat_req =3D { =2Ecmd =3D OVPN_CMD_PEER_NEW,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                         =
     =2Enested_attr =3D 0,</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                                              =2Etarget_attr =3D OVP=
N_A_IFINDEX,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
                                       =2Eexpected_type =3D NL_ATTR_TYPE_U3=
2 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+static struct ovpn_cap_query</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+new_query(void)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    struct ovpn_cap_query query;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    CLEAR(query);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return query;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* a CTRL_ATTR_OP_P=
OLICY message saying which policy validates `cmd` */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static struct nl_msg *</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+msg_op_policy(uint16_t cmd, uint32_t d=
o_policy)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct nl_msg *msg =3D n=
lmsg_alloc();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct nlattr *ops, *op;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_n=
ull(msg);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_non_null(genlmsg_put(msg, NL_AUTO_PORT, NL_AUTO_SEQ, 0, 0, 0, CTRL_CMD_GET=
POLICY, 0));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    ops =3D nla_nest_start=
(msg, CTRL_ATTR_OP_POLICY);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    op =3D nla_nest_start(msg, cmd);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_int_equal(nla_put_u32(msg, CTRL_ATTR_PO=
LICY_DO, do_policy), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    nla_nest_end(msg, op);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    nla_nest_end(msg, ops);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    return msg;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/* one attribute of a policy: its id, wh=
ich field of its descriptor to set,</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ * and the value to put there */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+struct attr_desc</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    uint16_t attr_id;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    int field;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    uint32_t value;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+/* a CTRL_ATTR_POLICY message d=
escribing `n` attributes of one policy */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+static struct nl_msg *</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+msg_policy_attrs(uint16_t policy_id, const struct =
attr_desc *descs, size_t n)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 nl_msg *msg =3D nlmsg_alloc();</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    struct nlattr *policies, *policy;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_non_null(msg);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_non_null(genlmsg_put(msg, NL_AUTO_PORT, NL_AUTO=
_SEQ, 0, 0, 0, CTRL_CMD_GETPOLICY, 0));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    policies =3D nla_nest_start(msg, CTRL_ATTR_POLICY);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    policy =3D nla_nest_start(msg, pol=
icy_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (si=
ze_t i =3D 0; i &lt; n; i++)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   struct nlattr *attr =3D nla_nest_start(msg, descs[i]=2Eattr_id);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(nl=
a_put_u32(msg, descs[i]=2Efield, descs[i]=2Evalue), 0);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        nla_nest_end(msg, attr);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    nla_nest_end(msg, policy);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    nla_nest_end(msg, policie=
s);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    return msg;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/=
* the shape the kernel actually sends: one attribute per message */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static struct nl_msg *</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+msg_policy_attr(uint16_t=
 policy_id, uint16_t attr_id, int field, uint32_t value)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    const struct attr_desc one =3D { attr_id, field, val=
ue };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    return msg_policy_attrs(polic=
y_id, &amp;one, 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+feed(struct ovpn_cap_query *query, struct nl_=
msg *msg)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_ca=
p_query_cb(msg, query), NL_OK);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    nlmsg_free(msg);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Walk the whole chain,=
 with both policies carrying attributes we are not</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * after and the ones we are neither first n=
or last, so that the pass has to</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * skip past them rather than stop at the first mismatch=2E */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+feed_full_chain(struct ovpn=
_cap_query *query)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct at=
tr_desc cmd_attrs[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        { OVPN_A_IFINDEX, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 =
},</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { OVPN_A_=
PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX, SUB_POLICY },</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        { OVPN_A_KEYCONF, NL_POLICY_TYPE_=
ATTR_TYPE, NL_ATTR_TYPE_NESTED },</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    const struct attr_desc sub_attrs[] =3D {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        { OVPN_A_PEER_ID, NL_POLICY_TYPE_ATTR_TYP=
E, NL_ATTR_TYPE_U32 },</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        { OVPN_A_PEER_REMOTE_PORT, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYP=
E_U16 },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { t=
est_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 },</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        { OVPN_A_PEER_LOCA=
L_PORT, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U16 },</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    feed(query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    feed(query, msg_policy_att=
rs(CMD_POLICY, cmd_attrs, SIZE(cmd_attrs)));</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    feed(query, msg_policy_attrs(SUB_POLICY, sub_a=
ttrs, SIZE(sub_attrs)));</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+/* the map tells us which policy=
 validates the command we asked about */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+test_reads_command_policy(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct ovpn_cap_query query =3D new_query();</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_=
NEW, CMD_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   const struct ovpn_cap_link *link =3D ovpn_cap_find(&amp;query, OVPN_CAP_=
CMD_MAP, OVPN_CMD_PEER_NEW);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_non_null(link);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_int_equal(link-&gt;nested, CMD_POLICY);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* and not about another one */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+test_ignores_other_command(void **state)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    struct ovpn_cap_query query =3D new_query();</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_C=
MD_PEER_DEL, CMD_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    feed(&amp;query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POL=
ICY_TYPE_ATTR_POLICY_IDX,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                                 SUB_POLICY));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(SUB_=
POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                                 NL_A=
TTR_TYPE_U32));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_int_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNSU=
PPORTED);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(q=
uery=2Elinks);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* the nested attribute of that policy po=
ints at the sub-policy */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+te=
st_follows_nested_attribute(void **state)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct ovpn_cap_query query =3D new_query();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_PO=
LICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&am=
p;query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLIC=
Y_IDX,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
                    SUB_POLICY));</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    const struct ovpn_cap_link *link =3D ovpn_cap_find(&amp;q=
uery, CMD_POLICY, OVPN_A_PEER);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    assert_non_null(link);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_int_equal(link-&gt;nested, SUB_POLICY);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+/* an attribute id only means something inside its own po=
licy, so the same</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 number elsewhere says nothing about our question: a command policy without=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * the container is=
 a no, whatever comes after it */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+test_ignores_nested_attribute_elsewhere(void **state)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    struct ovpn_cap_query query =3D new_query();</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_C=
MD_PEER_NEW, CMD_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    feed(&amp;query, msg_policy_attr(CMD_POLICY, OVPN_A_IFINDEX, NL_=
POLICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                                 NL_ATTR_TYPE_U32));</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(OT=
HER_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                                 SUB_P=
OLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&a=
mp;query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr, NL_POLICY_TYP=
E_ATTR_TYPE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
                          NL_ATTR_TYPE_U32));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolve(&amp;query,=
 &amp;test_req), OVPN_CAP_UNSUPPORTED);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* the type =
of the target attribute is read in the sub-policy */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+test_reads_target_type(void **state)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct ovpn_cap_query query =3D new_query();</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    feed_full_chain(&amp;query);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct ovpn_cap_l=
ink *link =3D ovpn_cap_find(&amp;query, SUB_POLICY, test_req=2Etarget_attr)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_nul=
l(link);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
int_equal(link-&gt;type, NL_ATTR_TYPE_U32);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* and t=
he same holds for the target attribute: a type read off some other</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * policy is not an answer t=
o what we asked */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
tatic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_igno=
res_target_attribute_elsewhere(void **state)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct ovpn_cap_query query =3D new_query();</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_=
POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&=
amp;query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POL=
ICY_IDX,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
                      SUB_POLICY));</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(OTHER_POLICY, test_req=
=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                                 NL_ATTR_TYPE_U32));<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal=
(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* the command&#39;s own policy does get read, so the targ=
et attribute has to be</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * turned away there too: the same id there is a different attribute */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+test_ignores_target_attribut=
e_in_command_policy(void **state)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct ovpn_cap_query query =3D new_query();</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, =
msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                      =
           SUB_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    feed(&amp;query, msg_policy_attr(CMD_POLICY, test_req=2Etarget_att=
r, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                                 NL_ATTR_TYPE_U32));</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_res=
olve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/* the sub-policy is read too, so the nested attribute has to be turned=
 away</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * there as we=
ll */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+test_ignores_nested_at=
tribute_in_sub_policy(void **state)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct ovpn_cap_query query =3D new_query();</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query=
, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    =
             SUB_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    feed(&amp;query, msg_policy_attr(SUB_POLICY, OVPN_A_PEER, NL_POL=
ICY_TYPE_ATTR_POLICY_IDX,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                                 OTHER_POLICY));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(OTH=
ER_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                                 N=
L_ATTR_TYPE_U32));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_int_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_U=
NSUPPORTED);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    fre=
e(query=2Elinks);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/* an attribute that is there but not a=
s a nest has nothing to follow */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+test_nested_attribute_without_policy_idx(void **state)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    struct ovpn_cap_query query =3D new_query();</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_C=
MD_PEER_NEW, CMD_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    feed(&amp;query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POL=
ICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                                 NL_ATTR_TYPE_U32));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(SUB_=
POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                                 NL_A=
TTR_TYPE_U32));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_int_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNSU=
PPORTED);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(q=
uery=2Elinks);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* and one that is a nest says nothing ab=
out the type we are after */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+test_target_attribute_without_type(void **state)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    struct ovpn_cap_query query =3D new_query();</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW,=
 CMD_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    f=
eed(&amp;query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATT=
R_POLICY_IDX,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
                           SUB_POLICY));</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(SUB_POLICY, test_=
req=2Etarget_attr,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                                NL_POLICY_TYPE_ATTR_POLICY_IDX, OTHER_POLIC=
Y));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_=
equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTED);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elink=
s);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* a flat requirement needs no hop: the command&#39;s=
 policy is where to look */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
test_flat_requirement_reads_command_policy(void **state)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    struct ovpn_cap_query query =3D new_query();</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PE=
ER_NEW, CMD_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    feed(&amp;query, msg_policy_attr(CMD_POLICY, flat_req=2Etarget_attr, =
NL_POLICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                                 NL_ATTR_TYPE_U32));</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolv=
e(&amp;query, &amp;flat_req), OVPN_CAP_SUPPORTED);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/=
* and an absent one is a plain no */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+test_flat_requirement_absent_is_unsupported(void **state)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct ovpn_cap_query query =3D new_query(=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_op_policy(O=
VPN_CMD_PEER_NEW, CMD_POLICY));</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    feed(&amp;query, msg_policy_attr(OTHER_POLICY, flat_req=2Et=
arget_attr, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                                 NL_ATTR_TYPE_U32));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ovp=
n_cap_resolve(&amp;query, &amp;flat_req), OVPN_CAP_UNSUPPORTED);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* a message we cannot parse stops the pass with an error, r=
ather than</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * leavin=
g a hole that would read as a no */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+test_malformed_message_stops(void **state)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    struct ovpn_cap_query query =3D new_query();</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    struct nl_msg *msg =3D nlmsg_=
alloc();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
nlattr *ops, *op;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(m=
sg);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_=
null(genlmsg_put(msg, NL_AUTO_PORT, NL_AUTO_SEQ, 0, 0, 0, CTRL_CMD_GETPOLIC=
Y, 0));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ops =3D =
nla_nest_start(msg, CTRL_ATTR_OP_POLICY);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    op =3D nla_nest_start(msg, OVPN_CMD_PEER_NEW);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(n=
la_put_u16(msg, CTRL_ATTR_POLICY_DO, CMD_POLICY), 0);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    nla_nest_end(msg, op);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    nla_nest_end(msg, ops);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_query_cb(msg, &=
amp;query), NL_STOP);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_true(query=2Eerr &lt; 0);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_int_equal(query=2En_links, 0);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    nlmsg_free(msg);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    free(query=2Elinks);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/* nothing to read an answer out of is not the same as a &quot;no=
&quot; */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static voi=
d</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_resolve_witho=
ut_command_policy(void **state)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct ovpn_cap_query query =3D new_query();</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_int_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_=
CAP_UNKNOWN);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* a kernel that does not nest the attrib=
ute simply never mentions it */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+test_resolve_nested_absent(void **state)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct ovpn_cap_query query =3D new_query();</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_=
POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_int_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORTE=
D);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(query=
=2Elinks);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+/* the sub-policy is there but does not define=
 the attribute: the ordinary no */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+test_resolve_target_absent(void **state)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct ovpn_cap_query query =3D new_query();</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_PEER_NEW, C=
MD_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    fee=
d(&amp;query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_=
POLICY_IDX,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
                         SUB_POLICY));</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolve(&amp;query, &amp;t=
est_req), OVPN_CAP_UNSUPPORTED);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    free(query=2Elinks);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* right name, wron=
g type: not the attribute we would be writing */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+test_resolve_wrong_type(void **state)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    struct ovpn_cap_query query =3D new_query();</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_op_policy(OVPN_CMD_=
PEER_NEW, CMD_POLICY));</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    feed(&amp;query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY=
_TYPE_ATTR_POLICY_IDX,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                                 SUB_POLICY));</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(SUB_POLI=
CY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                 NL_ATTR_=
TYPE_U8));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_int_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_UNSUPPORT=
ED);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(query=
=2Elinks);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+/* and the whole chain, from a dump to a yes *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+test_resolve_complete_chai=
n(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_qu=
ery query =3D new_query();</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed_ful=
l_chain(&amp;query);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_int_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP=
_SUPPORTED);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    fre=
e(query=2Elinks);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/* the kernel&#39;s order is not relied=
 upon */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_resolve_any_or=
der(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ovpn_cap_=
query query =3D new_query();</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&=
amp;query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr, NL_POLICY_TY=
PE_ATTR_TYPE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
                           NL_ATTR_TYPE_U32));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    feed(&amp;query, msg_policy_attr(CMD_POLICY,=
 OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                                 SUB_POLICY));</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    feed(&amp;query, m=
sg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_int_equal(ovpn_cap_resolve(&amp;query,=
 &amp;test_req), OVPN_CAP_SUPPORTED);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    free(query=2Elinks);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* a dump larg=
er than the first allocation */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+test_resolve_large_dump(void **state)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct ovpn_cap_query query =3D new_query();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    for (uint16_t attr_id =3D 1; attr_id &lt;=3D 3 * OVPN_CA=
P_INITIAL_LINKS; attr_id++)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  feed(&amp;query, msg_policy_attr(OTHER_POLICY, attr_id, NL_POLICY_TYPE_AT=
TR_TYPE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
                          NL_ATTR_TYPE_U32));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    feed_full_chain(&amp;query);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_true(query=2En_links &lt;=3D query=2Ema=
x_links);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_int_equal(ovpn_cap_resolve(&amp;query, &amp;test_req), OVPN_CAP_SUPPORTED)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(query=2El=
inks);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+int</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+main(void)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct C=
MUnitTest tests[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        cmocka_unit_test(test_reads_command_policy),</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_ignores_=
other_command),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    cmocka_unit_test(test_follows_nested_attribute),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_ignores_nes=
ted_attribute_elsewhere),</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        cmocka_unit_test(test_reads_target_type),</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_ignores_t=
arget_attribute_elsewhere),</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        cmocka_unit_test(test_ignores_target_attribute_in_command_p=
olicy),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmoc=
ka_unit_test(test_ignores_nested_attribute_in_sub_policy),</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_nested=
_attribute_without_policy_idx),</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        cmocka_unit_test(test_target_attribute_without_type),</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_t=
est(test_flat_requirement_reads_command_policy),</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_flat_requirement=
_absent_is_unsupported),</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        cmocka_unit_test(test_malformed_message_stops),</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_reso=
lve_without_command_policy),</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        cmocka_unit_test(test_resolve_nested_absent),</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_re=
solve_target_absent),</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        cmocka_unit_test(test_resolve_wrong_type),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_resolve_com=
plete_chain),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  cmocka_unit_test(test_resolve_any_order),</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        cmocka_unit_test(test_resolve_large_dump),<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    return cmocka_run_group_tests_name(&quot;dco&quo=
t;, tests, NULL, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+}</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1981?usp=3Demail">change 1981</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/1981?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: I0051effe7f0636e30557d9ce=
92c50c458002f9e6 </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
1981 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 7 </div>
<div sty=
le=3D"display:none"> Gerrit-Owner: Gianmarco De Gregori &lt;gianmarco@mande=
lbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Antonio=
 Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--0xyFiQY+m7A=--


--===============3894199202671507720==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3894199202671507720==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3894199202671507720==--

