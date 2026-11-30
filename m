Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7003606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=K53MC6GG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iLDJkOP6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lVfzAGCF;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DhibfRdw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bRFpwOga2/rz3lwNkIQZM8DC7sb0qXAJJRqwVskuyS0=; b=K53MC6GGa+J6bJv4vdV65YFyFw
	rPLGFN4UJCBQtzdy5rYam0nMic3bVcX1GGH53wuZPA8nG+4UK5GHEpKjE7WfYtqS32K3hxLsOW7F8
	Hw9rOVp1+YlydQgUKLI4MxCaNEE8YycW/uWvm2EruwTNfEBLsrh9iOr0c0C+PI6FQnwM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXx5n-000000008Hd-12V2;
	Mon, 30 Nov 2026 08:50:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXx5m-000000008HX-2nNr
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:50:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CMUiblxtfIFShHR/pmbj7xpYCWEBCAXp92sj2UhwPb8=; b=iLDJkOP6kbC1C9cfBUP4BUJaSq
 Xw/hJ4iXppLbcR0wrQFYC4DGrFPDZhovBkphICF4bD6uiqpoVSuY1amKC4T+La7X69bt/uoWFkGUo
 cVDqItEeHtnELz6Xfo8QUeoiXaP3fGtVKlLQ45ODDGBURTiZzx+x3nMofhR+8wYk6fSU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CMUiblxtfIFShHR/pmbj7xpYCWEBCAXp92sj2UhwPb8=; b=lVfzAGCFoe4HTN1jLmgnwsmJzP
 xSHZHMzca9S2PEOwEI1VuVfXTIcBx16q6kp5h0s3FMy4UMC+wzCPJPPpi1cNtRnYHNfivnFDyY1xV
 O2/2g9JeYGo7O3geW08jc92Ibp1n68eInIn+ip8hECbCX0+bGTTamhwftan5xd5y1C5I=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXx5J-000000004nK-3DGN for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:50:34 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so5955063f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 00:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796028599; x=1796633399; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CMUiblxtfIFShHR/pmbj7xpYCWEBCAXp92sj2UhwPb8=;
 b=DhibfRdw7T36SH9m6rlJr9sM/jWaffSKtFl5eodcN6ouDKSuJt3/oUF6+xGHMkHIXi
 ktOLOpzz8e4PyR1fG9zZWkZilSRlcLCaz2YgKWGS0rkEM2nlbW3K3VpPRY897JO+27uk
 BxLAoK9feRKBHBEIzEjmjj5dem+MCIwrGjx6EKCVPecnikXI7vbneXQDI0ESE9z/VC3N
 D+s911zJ6RRKfmQUuHKyZWKOVr1WcM0CBMHRHHfIjNIqEcR0trE7thfQBKXn8ANMPz0R
 hWDhkN8Zqq1lYyzqVxc8DONArSW4BEnH7aw8IocP1CaBTHCeEdfGcEXyUoY8eeOiO32p
 krYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028599; x=1796633399;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=CMUiblxtfIFShHR/pmbj7xpYCWEBCAXp92sj2UhwPb8=;
 b=0Bb9lDOeWCCOrXfbEim9ZI7XJczzeqUifQyMxcW/9xfSwwT7/jI0+waPGwFeeIvagS
 jCKr9O0EZRN3WZJVeZxMVdTZmHj6ZALlmg005mKtoawZKW2vMK3Bc1mmK1JPnBjYiBKy
 JP8wKS00cfdqRBhbkwRNENOAm2/fs1a3z+bnfHl30va6cqXGCFdjMQhgqGqqLFwQdjVx
 nEzc+/1G22IcRDDsgzotmp13roGwbzpL7s3w4JolXrQg0j1karqWPohtkW7ESVdZWwRY
 RY7lrbOd5nPOAd1uUtWsoMw2MoxtJtB+hQV075tGxTAgt+eClanFZINq1VaDSJ+vBIxU
 /4TA==
X-Gm-Message-State: APuU4Z85IACfanHi1DGNqh2iVMCEhrGG8IKQ/wpQHODR08Q566PC6ed5
 ilzCMsCZcFvCN+F1I+Tew6YmpzTzU8W8MHuSUnnBAHW4GNfcBLAhpTHrDVO6snA40ngjiICPez0
 UVOnsMBUgE+7rhTvubYAIWNOPq4GI7npvvJRFuZwnZuUqx77ACSbwcPE6LlMC3znF5Exi4rxfKV
 EAwQ9YsA==
X-Gm-Gg: AZFdTZfWYUwF/nlyZyRjLV1yaPgrOjB7lH0slVX5QDgTjSble6DUBOA0kk+XBFHv/Kn
 Al7oBztOT60F2hfUKO9WpgSGfVokv6oPINcGbCiHCf8Y7XyEZ8JXTpOTqY3KxghLGXwQYOEcV2G
 Ha4bEyCsP8fZoRjTE32htY2StDXFvYHmhRbpJE2vGGIiBGn4VNYclFL37fI+WY8YCTL2QZF3DKl
 vNWt2osfkRiJX9JDEVznXUbhD5j02J0SBW7uvfAQgye0NRqLAmPlZNm1663Ltktl5hQcbksHFjN
 OOUU2/xys06w0eE9zi1CUtw0tMgtiMWpyJT50fpapCXQG+jaW+yF/VdUgBWK0NzjF7obuxzE7vQ
 MKXVT51cXD8Kt2j65HVOOPVYRitWX6pOVcuO0WMgKwq3RBniW9zFK5pDxXuZ4wagFbNkbuqbQ2h
 b+iuKrhn/bM4+so0deIwElCtxJ53snE6EwfIO/QwS3jHynYBbHEDMx4VE3rpyJZnru3TPOZ7Eku
 Q6DMOGCI7NTciR7ak4hTcAfjof+tnAhJwcfgbcPTUuyHf9xJXMiWOqDlbmV/Oz1wL9ucKnbhO8H
 pDlZs7bpdvVsTtQ8Q2AGweGss9l7dZgLpS9PFsIYY+u1cqK8RZJs5Ylu7qLWvC02iEpQ7A1+xwq
 6uvoq9H0yazFNOrB+wjvSr2R0Hk4K/Hu9QdiDdZCzQI5DtXj9OlgEXkom+I1u5fb2LMYCttoHsU
 hif76aDc3GE+nJl3I=
X-Received: by 2002:a05:6000:248a:b0:487:b50:101c with SMTP id
 ffacd0b85a97d-4abaa97702bmr61192699f8f.5.1796028598572; 
 Mon, 30 Nov 2026 00:49:58 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d1bsm65360135f8f.8.2026.11.30.00.49.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:49:58 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 08:49:54 +0000
To: Ralf Lici <ralf@mandelbit.com>,
	Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6
X-Gerrit-Change-Number: 1981
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1981?usp=email>
X-Gerrit-Commit: 3903a3627c5e0f3a929ffc83b4cff414c093973e
In-Reply-To: <gerrit.1791286452000.I0051effe7f0636e30557d9ce92c50c458002f9e6@gerrit.openvpn.net>
References: <gerrit.1791286452000.I0051effe7f0636e30557d9ce92c50c458002f9e6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkxMjg2NDUyMDAwLkkwMDUxZWZmZTdmMDYzNmUzMDU1N2Q5Y2U5MmM1MGM0NTgwMDJmOWU2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <af418fd7fbf88af1deb216b1d0c3955184dd1b1b-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXx5J-000000004nK-3DGN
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
Content-Type: multipart/mixed; boundary="===============6457490325749577403=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6457490325749577403==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="YLsXHD27dSg="; charset=UTF-8

--YLsXHD27dSg=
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
 set (#6)=2E

The following approvals got outdated and were removed:
Code-R=
eview+2 by Ralf Lici


Change subject: dco: detect local kernel capabilitie=
s through netlink policies
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

dco: detect local kernel capabilities through netlink policie=
s

The ovpn module lives in the kernel, so the attributes it accepts may
di=
ffer from what we were built against=2E CTRL_CMD_GETPOLICY dumps the
valida=
tion policy of a family: which attributes each command takes, of
what type,=
 and for a nested one the sub-policy that validates it=2E

Add a helper to =
query it, wrapped in dco_probe_capabilities() so the
rest of the tree never=
 talks to netlink itself=2E Answering a requirement
means following a chain=
 - which policy validates the command, where its
nested attribute points if=
 it has one, what type the target attribute
has there=2E One dump of the wh=
ole family answers every requirement: it is
recorded as it arrives and the =
chains are followed once it is complete=2E

The answer has three values rat=
her than two: without "could not ask", a
netlink error would look the same =
as a kernel without the feature=2E

The query needs uapi headers from 5=2E1=
0 or later=2E Built against older
ones, it is left out and dco_probe_capabi=
lities() reports no capability=2E

No capability is defined yet, so the bit=
map comes back empty; the rows
that fill it arrive with the features that n=
eed them=2E The unit test
feeds hand-built dumps to the pass and checks wha=
t each requirement
resolves to=2E

Change-Id: I0051effe7f0636e30557d9ce92c5=
0c458002f9e6
Signed-off-by: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom=
>
---
M CMakeLists=2Etxt
M config=2Eh=2Ecmake=2Ein
M configure=2Eac
M src/o=
penvpn/dco=2Eh
M src/openvpn/dco_freebsd=2Ec
M src/openvpn/dco_linux=2Ec
M =
src/openvpn/dco_win=2Ec
M tests/unit_tests/openvpn/Makefile=2Eam
A tests/un=
it_tests/openvpn/mock_dco_dependencies=2Ec
A tests/unit_tests/openvpn/test_=
dco=2Ec
10 files changed, 1,002 insertions(+), 0 deletions(-)


  git pull =
ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/81/1981/6

diff --g=
it a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index c6dcf65=2E=2Ef365b44 100644
=
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -19,6 +19,7 @@
 include(Ch=
eckLinkerFlag OPTIONAL)
 include(CheckTypeSize)
 include(CheckStructHasMemb=
er)
+include(CheckCSourceCompiles)
 include(CTest)
 
 option(UNSUPPORTED_BU=
ILDS "Allow unsupported builds" OFF)
@@ -205,6 +206,11 @@
     check_symbol=
_exists(getpeereid "unistd=2Eh;sys/socket=2Eh" HAVE_GETPEEREID)
 endif()
 
=
+if (ENABLE_LINUXDCO)
+    check_c_source_compiles("#include <linux/genetli=
nk=2Eh>
+int main(void) { return CTRL_ATTR_OP_POLICY; }" HAVE_DECL_CTRL_ATT=
R_OP_POLICY)
+endif ()
+
 check_include_files(grp=2Eh HAVE_GRP_H)
 if (HAVE=
_GRP_H)
     check_symbol_exists(getgrnam grp=2Eh HAVE_GETGRNAM)
@@ -730,6 =
+736,12 @@
             )
     endif ()
 
+    if (ENABLE_LINUXDCO AND HAVE=
_DECL_CTRL_ATTR_OP_POLICY)
+        list(APPEND unit_tests
+            "te=
st_dco"
+            )
+    endif ()
+
     if (NOT WIN32 AND ${ENABLE_PKCS=
11})
         set(_HAVE_SOFTHSM2 YES)
         find_program(P11TOOL p11tool=
)
@@ -973,6 +985,14 @@
             )
     endif ()
 
+    if (TARGET test_=
dco)
+        target_sources(test_dco PRIVATE
+            tests/unit_tests=
/openvpn/mock_dco_dependencies=2Ec
+            tests/unit_tests/openvpn/mo=
ck_get_random=2Ec
+            src/openvpn/fdmisc=2Ec
+            )
+    e=
ndif ()
+
     target_compile_definitions(test_dhcp PRIVATE DHCP_UNIT_TEST)=

     target_sources(test_dhcp PRIVATE
         tests/unit_tests/openvpn/mo=
ck_get_random=2Ec
diff --git a/config=2Eh=2Ecmake=2Ein b/config=2Eh=2Ecmake=
=2Ein
index f7818cf=2E=2Eaa21532 100644
--- a/config=2Eh=2Ecmake=2Ein
+++ b=
/config=2Eh=2Ecmake=2Ein
@@ -87,6 +87,9 @@
 /* Define to 1 if you have the =
`daemon' function=2E */
 #cmakedefine HAVE_DAEMON
 
+/* Define to 1 if linu=
x/genetlink=2Eh has netlink policy introspection (5=2E10) */
+#cmakedefine0=
1 HAVE_DECL_CTRL_ATTR_OP_POLICY
+
 /* Define to 1 if you have the <direct=
=2Eh> header file=2E */
 #cmakedefine HAVE_DIRECT_H
 
diff --git a/configur=
e=2Eac b/configure=2Eac
index 05fa964=2E=2Eef05253 100644
--- a/configure=
=2Eac
+++ b/configure=2Eac
@@ -664,6 +664,7 @@
 		;;
 esac
 
+dco_unit_test=
s=3D"no"
 if test "$enable_dco" !=3D "no"; then
 	enable_dco_arg=3D"$enable=
_dco"
 	if test "${enable_iproute2}" =3D "yes"; then
@@ -692,6 +693,12 @@
 =
				OPTIONAL_LIBNL_GENL_CFLAGS=3D"${LIBNL_GENL_CFLAGS}"
 				OPTIONAL_LIBNL=
_GENL_LIBS=3D"${LIBNL_GENL_LIBS}"
 
+				dnl
+				dnl Netlink policy intros=
pection needs uapi headers from 5=2E10
+				dnl
+				AC_CHECK_DECLS([CTRL_A=
TTR_OP_POLICY], , , [[#include <linux/genetlink=2Eh>]])
+				dco_unit_tests=
=3D"${ac_cv_have_decl_CTRL_ATTR_OP_POLICY}"
+
 				AC_DEFINE(ENABLE_DCO, 1,=
 [Enable shared data channel offload])
 				AC_MSG_NOTICE([Enabled ovpn-dco=
 (via ovpn kernel module) support for Linux])
 			fi
@@ -1340,6 +1347,7 @@
=
 AC_SUBST([PLUGIN_AUTH_PAM_LIBS])
 
 AM_CONDITIONAL([WIN32], [test "${WIN32=
}" =3D "yes"])
+AM_CONDITIONAL([DCO_UNIT_TESTS], [test "${dco_unit_tests}" =
=3D "yes"])
 AM_CONDITIONAL([GIT_CHECKOUT], [test "${GIT_CHECKOUT}" =3D "ye=
s"])
 AM_CONDITIONAL([ENABLE_PLUGIN_AUTH_PAM], [test "${enable_plugin_auth_=
pam}" =3D "yes"])
 AM_CONDITIONAL([ENABLE_PLUGIN_DOWN_ROOT], [test "${enabl=
e_plugin_down_root}" =3D "yes"])
diff --git a/src/openvpn/dco=2Eh b/src/ope=
nvpn/dco=2Eh
index c435f8c=2E=2Eb0a8621 100644
--- a/src/openvpn/dco=2Eh
++=
+ b/src/openvpn/dco=2Eh
@@ -254,6 +254,17 @@
  */
 bool
 dco_supports_epoch=
_data(const struct context *c);
+
+/**
+ * Return a bitmap of DCO_CAP_* bit=
s describing the negotiable features the
+ * local kernel supports=2E Every=
thing DCO does without negotiating is available
+ * regardless=2E Resolved =
once and reused; platforms without capability probing
+ * return 0=2E
+ *
+=
 * @return  bitmask of DCO_CAP_* flags; 0 both when the kernel supports non=
e
+ *          of them and when it could not be asked
+ */
+unsigned int dc=
o_probe_capabilities(void);
 #else  /* if defined(ENABLE_DCO) */
 
 typedef=
 void *dco_context_t;
@@ -388,5 +399,11 @@
 {
     return false;
 }
+
+stat=
ic inline unsigned int
+dco_probe_capabilities(void)
+{
+    return 0;
+}
 =
#endif /* defined(ENABLE_DCO) */
 #endif /* ifndef DCO_H */
diff --git a/sr=
c/openvpn/dco_freebsd=2Ec b/src/openvpn/dco_freebsd=2Ec
index 11b8dff=2E=2E=
9613c63 100644
--- a/src/openvpn/dco_freebsd=2Ec
+++ b/src/openvpn/dco_free=
bsd=2Ec
@@ -707,6 +707,12 @@
     return 0;
 }
 
+unsigned int
+dco_probe_c=
apabilities(void)
+{
+    return 0;
+}
+
 bool
 dco_available(msglvl_t msgl=
evel)
 {
diff --git a/src/openvpn/dco_linux=2Ec b/src/openvpn/dco_linux=2Ec=

index 3a55b6e=2E=2E5d11d9d 100644
--- a/src/openvpn/dco_linux=2Ec
+++ b/sr=
c/openvpn/dco_linux=2Ec
@@ -103,6 +103,360 @@
     return ret;
 }
 
+/* Wha=
t the local kernel supports=2E It cannot change while we run, so the first
=
+ * caller resolves it and the rest just read it=2E */
+static unsigned int=
 dco_caps =3D 0;
+static bool dco_caps_resolved =3D false;
+
+#if HAVE_DECL=
_CTRL_ATTR_OP_POLICY
+/*
+ * Netlink policy introspection: the ovpn module =
lives in the kernel, so the
+ * attributes it accepts may differ from what =
we were built against=2E
+ * CTRL_CMD_GETPOLICY says which attributes each =
command takes and of what type=2E
+ */
+
+/* One row per capability, all re=
solved from the same dump=2E A row can
+ * only ask for an attribute the du=
mp reports: UNSPEC and REJECT ones never
+ * appear, and before Linux 7=2E4=
 neither do BE16/BE32 ones (b785f5c56fb3)=2E */
+struct ovpn_cap_req
+{
+  =
  uint16_t cmd;
+    uint16_t nested_attr; /* 0 if target_attr is not neste=
d */
+    uint16_t target_attr;
+    int expected_type;
+};
+
+/** the outc=
ome of resolving one capability requirement */
+enum ovpn_cap_status
+{
+  =
  OVPN_CAP_UNKNOWN,     /**< the question could not be asked */
+    OVPN_C=
AP_SUPPORTED,   /**< the kernel accepts the attribute */
+    OVPN_CAP_UNSU=
PPORTED, /**< the kernel answered, and does not accept it */
+};
+
+/* The =
command map is kept with the policies under this index: there `id` is a
+ *=
 command and `nested` the policy of its doit=2E -1 means "not reported"=2E =
*/
+#define OVPN_CAP_CMD_MAP (-2)
+
+/* ovpn on Linux 7=2E3 reports 77 link=
s */
+#define OVPN_CAP_INITIAL_LINKS 128
+
+/* inside `policy`, attribute `=
id` has type `type` and, if nested, is
+ * validated by policy `nested` */
=
+struct ovpn_cap_link
+{
+    int policy;
+    uint16_t id;
+    int type;
=
+    int nested;
+};
+
+struct ovpn_cap_query
+{
+    struct ovpn_cap_link =
*links;
+    size_t n_links;
+    size_t max_links;
+
+    bool cmd_map; /*=
 the dump carried a command map */
+    int err;      /* a message we could=
 not parse, or no memory to record it */
+};
+
+static struct nla_policy ov=
pn_cap_ctrl_policy[CTRL_ATTR_MAX + 1] =3D {
+    [CTRL_ATTR_POLICY] =3D { =
=2Etype =3D NLA_NESTED },
+    [CTRL_ATTR_OP_POLICY] =3D { =2Etype =3D NLA_=
NESTED },
+};
+
+static struct nla_policy ovpn_cap_op_policy[CTRL_ATTR_POLI=
CY_DUMP_MAX + 1] =3D {
+    [CTRL_ATTR_POLICY_DO] =3D { =2Etype =3D NLA_U32=
 },
+};
+
+static struct nla_policy ovpn_cap_attr_policy[NL_POLICY_TYPE_ATT=
R_MAX + 1] =3D {
+    [NL_POLICY_TYPE_ATTR_TYPE] =3D { =2Etype =3D NLA_U32 =
},
+    [NL_POLICY_TYPE_ATTR_POLICY_IDX] =3D { =2Etype =3D NLA_U32 },
+};
+=

+static int
+ovpn_cap_add_link(struct ovpn_cap_query *query, int policy, u=
int16_t id, int type, int nested)
+{
+    if (query->n_links =3D=3D query->=
max_links)
+    {
+        size_t max_links =3D query->max_links ? 2 * quer=
y->max_links : OVPN_CAP_INITIAL_LINKS;
+        struct ovpn_cap_link *links=
 =3D realloc(query->links, max_links * sizeof(*links));
+        if (!links=
)
+        {
+            return -NLE_NOMEM;
+        }
+
+        query->l=
inks =3D links;
+        query->max_links =3D max_links;
+    }
+
+    quer=
y->links[query->n_links++] =3D (struct ovpn_cap_link){ policy, id, type, ne=
sted };
+
+    return 0;
+}
+
+static const struct ovpn_cap_link *
+ovpn_ca=
p_find(const struct ovpn_cap_query *query, int policy, uint16_t id)
+{
+   =
 for (size_t i =3D 0; i < query->n_links; i++)
+    {
+        if (query->l=
inks[i]=2Epolicy =3D=3D policy && query->links[i]=2Eid =3D=3D id)
+        =
{
+            return &query->links[i];
+        }
+    }
+
+    return NUL=
L;
+}
+
+/*
+ * One message of the dump carries either the command map or a=
 slice of one
+ * policy=2E Everything is recorded and the chain is followe=
d only once the
+ * dump is complete, so the order of the messages does not=
 matter=2E
+ */
+static int
+ovpn_cap_query_cb(struct nl_msg *msg, void *ar=
g)
+{
+    struct ovpn_cap_query *query =3D arg;
+    struct nlattr *tb[CTR=
L_ATTR_MAX + 1];
+    const struct genlmsghdr *ghdr =3D nlmsg_data(nlmsg_hd=
r(msg));
+
+    query->err =3D nla_parse(tb, CTRL_ATTR_MAX, genlmsg_attrdat=
a(ghdr, 0),
+                           genlmsg_attrlen(ghdr, 0), ovpn_cap_=
ctrl_policy);
+    if (query->err)
+    {
+        return NL_STOP;
+    }
+=

+    /* CTRL_ATTR_OP_POLICY: which policy validates the doit of each comma=
nd */
+    if (tb[CTRL_ATTR_OP_POLICY])
+    {
+        const struct nlattr=
 *nla_cmd;
+        int rem_cmd;
+
+        query->cmd_map =3D true;
+
+   =
     nla_for_each_nested(nla_cmd, tb[CTRL_ATTR_OP_POLICY], rem_cmd)
+      =
  {
+            struct nlattr *tb_cmd[CTRL_ATTR_POLICY_DUMP_MAX + 1];
+
+ =
           query->err =3D nla_parse(tb_cmd, CTRL_ATTR_POLICY_DUMP_MAX, nla_=
data(nla_cmd),
+                                   nla_len(nla_cmd), ovpn_c=
ap_op_policy);
+            if (query->err)
+            {
+               =
 return NL_STOP;
+            }
+
+            if (tb_cmd[CTRL_ATTR_POLICY_=
DO])
+            {
+                query->err =3D ovpn_cap_add_link(query=
, OVPN_CAP_CMD_MAP, (uint16_t)nla_type(nla_cmd),
+                         =
                      -1, (int)nla_get_u32(tb_cmd[CTRL_ATTR_POLICY_DO]));
+=
                if (query->err)
+                {
+                    ret=
urn NL_STOP;
+                }
+            }
+        }
+    }
+
+    /* =
CTRL_ATTR_POLICY: which attributes each policy accepts */
+    if (!tb[CTRL=
_ATTR_POLICY])
+    {
+        return NL_OK;
+    }
+
+    const struct nla=
ttr *nla_policy;
+    int rem_policy;
+
+    nla_for_each_nested(nla_policy=
, tb[CTRL_ATTR_POLICY], rem_policy)
+    {
+        struct nlattr *nla_attr=
;
+        int rem_attr;
+        int policy_id =3D nla_type(nla_policy);
+=

+        nla_for_each_nested(nla_attr, nla_policy, rem_attr)
+        {
+ =
           struct nlattr *tb_attr[NL_POLICY_TYPE_ATTR_MAX + 1];
+          =
  int attr_id =3D nla_type(nla_attr);
+            int type =3D -1;
+      =
      int nested =3D -1;
+
+            query->err =3D nla_parse_nested(tb_=
attr, NL_POLICY_TYPE_ATTR_MAX, nla_attr,
+                                 =
         ovpn_cap_attr_policy);
+            if (query->err)
+            {=

+                return NL_STOP;
+            }
+
+            if (tb_attr=
[NL_POLICY_TYPE_ATTR_TYPE])
+            {
+                type =3D (int)n=
la_get_u32(tb_attr[NL_POLICY_TYPE_ATTR_TYPE]);
+            }
+            =
if (tb_attr[NL_POLICY_TYPE_ATTR_POLICY_IDX])
+            {
+              =
  nested =3D (int)nla_get_u32(tb_attr[NL_POLICY_TYPE_ATTR_POLICY_IDX]);
+  =
          }
+
+            query->err =3D ovpn_cap_add_link(query, policy_i=
d, (uint16_t)attr_id, type, nested);
+            if (query->err)
+        =
    {
+                return NL_STOP;
+            }
+        }
+    }
+
+=
    return NL_OK;
+}
+
+/* Dump the policies of the family into query->link=
s=2E Returns 0, or the
+ * netlink error that kept us from reading it all=
=2E */
+static int
+ovpn_cap_ask(struct ovpn_cap_query *query)
+{
+    stru=
ct nl_msg *nl_msg =3D NULL;
+    int ret =3D 0;
+
+    struct nl_sock *nl_s=
ock =3D nl_socket_alloc();
+    if (!nl_sock)
+    {
+        return -NLE_N=
OMEM;
+    }
+
+    ret =3D genl_connect(nl_sock);
+    if (ret < 0)
+    {=

+        goto out;
+    }
+    set_cloexec(nl_socket_get_fd(nl_sock));
+
+=
    nl_msg =3D nlmsg_alloc();
+    if (!nl_msg)
+    {
+        ret =3D -NL=
E_NOMEM;
+        goto out;
+    }
+
+    /* nlctrl has a fixed family id, =
so there is nothing to resolve first=2E
+     * Unlike CTRL_CMD_GETFAMILY, =
CTRL_CMD_GETPOLICY does not load the module:
+     * this relies on dco_ava=
ilable() having resolved the family already=2E */
+    if (!genlmsg_put(nl_=
msg, NL_AUTO_PORT, NL_AUTO_SEQ, GENL_ID_CTRL, 0, NLM_F_DUMP,
+             =
        CTRL_CMD_GETPOLICY, 0))
+    {
+        ret =3D -NLE_MSGSIZE;
+    =
    goto out;
+    }
+
+    ret =3D nla_put_string(nl_msg, CTRL_ATTR_FAMILY=
_NAME, OVPN_FAMILY_NAME);
+    if (ret < 0)
+    {
+        goto out;
+    =
}
+
+    ret =3D nl_socket_modify_cb(nl_sock, NL_CB_VALID, NL_CB_CUSTOM, ov=
pn_cap_query_cb, query);
+    if (ret < 0)
+    {
+        goto out;
+    }=

+
+    ret =3D nl_send_auto(nl_sock, nl_msg);
+    if (ret < 0)
+    {
+  =
      goto out;
+    }
+
+    ret =3D nl_recvmsgs_default(nl_sock);
+    if=
 (ret >=3D 0)
+    {
+        ret =3D query->err;
+    }
+
+out:
+    nlmsg=
_free(nl_msg);
+    nl_socket_free(nl_sock);
+
+    return ret < 0 ? ret : =
0;
+}
+
+/*
+ * Decide whether the kernel supports the requirement, from th=
e links the pass
+ * collected=2E A link the kernel never mentioned is a no=
=2E A dump without a
+ * command map is not an answer either way, and is re=
ported as such, but the
+ * capability stays off just the same=2E
+ */
+sta=
tic enum ovpn_cap_status
+ovpn_cap_resolve(const struct ovpn_cap_query *que=
ry, const struct ovpn_cap_req *req)
+{
+    /* no command map: the dump can=
not say which policy validates the command */
+    if (!query->cmd_map)
+  =
  {
+        return OVPN_CAP_UNKNOWN;
+    }
+
+    /* a link is missing: t=
he command, the container or the target is not there */
+    const struct o=
vpn_cap_link *link =3D ovpn_cap_find(query, OVPN_CAP_CMD_MAP, req->cmd);
+ =
   if (link && req->nested_attr)
+    {
+        link =3D ovpn_cap_find(que=
ry, link->nested, req->nested_attr);
+    }
+    if (link)
+    {
+        =
link =3D ovpn_cap_find(query, link->nested, req->target_attr);
+    }
+    =
if (!link)
+    {
+        return OVPN_CAP_UNSUPPORTED;
+    }
+
+    /* th=
e whole chain is there: a yes only if the attribute has the type we
+     *=
 would be writing into it */
+    return (link->type =3D=3D req->expected_t=
ype) ? OVPN_CAP_SUPPORTED : OVPN_CAP_UNSUPPORTED;
+}
+
+unsigned int
+dco_p=
robe_capabilities(void)
+{
+    if (dco_caps_resolved)
+    {
+        retu=
rn dco_caps;
+    }
+
+    /* no capability is defined yet: resolve one who=
se answer we already know */
+    static const struct ovpn_cap_req self_tes=
t =3D { OVPN_CMD_PEER_NEW, OVPN_A_PEER,
+                                  =
                 OVPN_A_PEER_ID, NL_ATTR_TYPE_U32 };
+    struct ovpn_cap_q=
uery query;
+    CLEAR(query);
+    int err =3D ovpn_cap_ask(&query);
+    =
enum ovpn_cap_status status =3D err ? OVPN_CAP_UNKNOWN : ovpn_cap_resolve(&=
query, &self_test);
+    free(query=2Elinks);
+
+    msg(D_DCO_DEBUG, "%s: =
policy introspection self-test: %s (status %d, err %d)", __func__,
+       =
 status =3D=3D OVPN_CAP_SUPPORTED ? "ok" : "unexpected", (int)status, err);=

+
+    dco_caps_resolved =3D true;
+    msg(D_DCO_DEBUG, "%s: DCO local ca=
pabilities: 0x%x", __func__, dco_caps);
+
+    return dco_caps;
+}
+
+#else=
  /* if HAVE_DECL_CTRL_ATTR_OP_POLICY */
+
+unsigned int
+dco_probe_capabil=
ities(void)
+{
+    if (!dco_caps_resolved)
+    {
+        msg(D_DCO_DEBUG=
,
+            "%s: built without netlink policy introspection, no DCO capa=
bility can be detected",
+            __func__);
+        dco_caps_resolved=
 =3D true;
+    }
+
+    return dco_caps;
+}
+
+#endif /* if HAVE_DECL_CTRL=
_ATTR_OP_POLICY */
+
 static struct nl_msg *
 ovpn_dco_nlmsg_create(const d=
co_context_t *dco, uint8_t cmd)
 {
@@ -428,6 +782,12 @@
 {
     dco->ovpn_d=
co_id =3D resolve_ovpn_netlink_id(M_FATAL);
 
+    /* nothing consumes the =
bitmap yet; resolve it here to exercise the path */
+    if (check_debug_le=
vel(D_DCO_DEBUG))
+    {
+        dco_probe_capabilities();
+    }
+
     d=
co->nl_sock =3D nl_socket_alloc();
 
     if (!dco->nl_sock)
diff --git a/s=
rc/openvpn/dco_win=2Ec b/src/openvpn/dco_win=2Ec
index 6074552=2E=2E0f2b9eb=
 100644
--- a/src/openvpn/dco_win=2Ec
+++ b/src/openvpn/dco_win=2Ec
@@ -612=
,6 +612,12 @@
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
-git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/unit_tests/openvpn/Ma=
kefile=2Eam
index b06ae5e=2E=2Ede498d2 100644
--- a/tests/unit_tests/openvp=
n/Makefile=2Eam
+++ b/tests/unit_tests/openvpn/Makefile=2Eam
@@ -40,6 +40,1=
2 @@
 endif
 endif
 
+if HAVE_SITNL
+if DCO_UNIT_TESTS
+test_binaries +=3D =
dco_testdriver
+endif
+endif
+
 if !CROSS_COMPILING
 TESTS =3D $(test_binar=
ies)
 endif
@@ -454,4 +460,16 @@
 	$(top_srcdir)/src/openvpn/run_command=2E=
c \
 	$(top_srcdir)/src/openvpn/socket_util=2Ec
 
+dco_testdriver_CFLAGS  =
=3D \
+	-I$(top_srcdir)/include -I$(top_srcdir)/src/compat -I$(top_srcdir)/=
src/openvpn \
+	@TEST_CFLAGS@ $(OPTIONAL_CRYPTO_CFLAGS)
+dco_testdriver_LDF=
LAGS =3D @TEST_LDFLAGS@ $(OPTIONAL_CRYPTO_LIBS)
+dco_testdriver_SOURCES =3D=
 test_dco=2Ec \
+	mock_msg=2Ec mock_msg=2Eh mock_dco_dependencies=2Ec mock_=
get_random=2Ec test_common=2Eh \
+	$(top_srcdir)/src/compat/compat-strlcpy=
=2Ec \
+	$(top_srcdir)/src/openvpn/buffer=2Ec \
+	$(top_srcdir)/src/openvpn=
/fdmisc=2Ec \
+	$(top_srcdir)/src/openvpn/platform=2Ec \
+	$(top_srcdir)/sr=
c/openvpn/win32-util=2Ec
+
 build-tests-local: $(check_PROGRAMS)
diff --git=
 a/tests/unit_tests/openvpn/mock_dco_dependencies=2Ec b/tests/unit_tests/op=
envpn/mock_dco_dependencies=2Ec
new file mode 100644
index 0000000=2E=2Ee7f=
20f5
--- /dev/null
+++ b/tests/unit_tests/openvpn/mock_dco_dependencies=2Ec=

@@ -0,0 +1,80 @@
+/*
+ *  OpenVPN -- An application to securely tunnel IP =
networks
+ *             over a single UDP port, with support for SSL/TLS-b=
ased
+ *             session authentication and key exchange,
+ *          =
   packet encryption, packet authentication, and
+ *             packet com=
pression=2E
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sales@openvpn=2En=
et>
+ *  Copyright (C) 2026 Gianmarco De Gregori <gianmarco@mandelbit=2Ecom=
>
+ *
+ *  This program is free software; you can redistribute it and/or mo=
dify
+ *  it under the terms of the GNU General Public License version 2
+ =
*  as published by the Free Software Foundation=2E
+ *
+ *  This program is=
 distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRA=
NTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS F=
OR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Public License for mor=
e details=2E
+ *
+ *  You should have received a copy of the GNU General Pu=
blic License along
+ *  with this program; if not, see <https://www=2Egnu=
=2Eorg/licenses/>=2E
+ */
+
+/*
+ *  Stubs for what dco_linux=2Ec drags in =
but capability probing never reaches:
+ *  the data path, the event loop an=
d the signal machinery=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#include "config=2E=
h"
+#endif
+
+#include "syshead=2Eh"
+#include "dco=2Eh"
+#include "crypto_=
backend=2Eh"
+#include "forward=2Eh"
+#include "multi=2Eh"
+#include "netwo=
rking=2Eh"
+#include "socket_util=2Eh"
+
+void
+multi_process_incoming_dco(=
dco_context_t *dco)
+{
+}
+
+void
+process_incoming_dco(dco_context_t *dco)=

+{
+}
+
+void
+register_signal(struct signal_info *si, int signum, const c=
har *signal_text)
+{
+}
+
+int
+net_iface_new(const openvpn_net_ctx_t *ctx,=
 const openvpn_net_iface_t *iface, const char *type,
+              const v=
oid *arg)
+{
+    return 0;
+}
+
+int
+net_iface_del(const openvpn_net_ctx_=
t *ctx, const openvpn_net_iface_t *iface)
+{
+    return 0;
+}
+
+unsigned =
int
+cipher_kt_key_size(const char *ciphername)
+{
+    return 0;
+}
+
+con=
st char *
+print_sockaddr_ex(const struct sockaddr *addr, const char *separ=
ator, const unsigned int flags,
+                  struct gc_arena *gc)
+{
=
+    return "[mock]";
+}
diff --git a/tests/unit_tests/openvpn/test_dco=2Ec=
 b/tests/unit_tests/openvpn/test_dco=2Ec
new file mode 100644
index 0000000=
=2E=2E1be7ffe
--- /dev/null
+++ b/tests/unit_tests/openvpn/test_dco=2Ec
@@ =
-0,0 +1,484 @@
+/*
+ *  OpenVPN -- An application to securely tunnel IP net=
works
+ *             over a single UDP port, with support for SSL/TLS-base=
d
+ *             session authentication and key exchange,
+ *             =
packet encryption, packet authentication, and
+ *             packet compre=
ssion=2E
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sales@openvpn=2Enet>=

+ *  Copyright (C) 2026 Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
+=
 *
+ *  This program is free software; you can redistribute it and/or modif=
y
+ *  it under the terms of the GNU General Public License version 2
+ *  =
as published by the Free Software Foundation=2E
+ *
+ *  This program is di=
stributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY=
; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR =
A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Public License for more d=
etails=2E
+ *
+ *  You should have received a copy of the GNU General Publi=
c License along
+ *  with this program; if not, see <https://www=2Egnu=2Eor=
g/licenses/>=2E
+ */
+
+/*
+ *  Unit tests for the DCO capability queries=
=2E
+ *
+ *  Resolving a requirement is a pass over a policy dump that reco=
rds what it
+ *  reports, followed by a walk along what the pass recorded=
=2E The pass is fed
+ *  dumps built by hand, which cover what would otherw=
ise need a particular
+ *  kernel=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#include=
 "config=2Eh"
+#endif
+
+#include "syshead=2Eh"
+
+#include <stdarg=2Eh>
+#=
include <setjmp=2Eh>
+#include <cmocka=2Eh>
+
+#include "dco_linux=2Ec"
+
+=
#define CMD_POLICY   4
+#define SUB_POLICY   9
+#define OTHER_POLICY 7
+
+s=
tatic const struct ovpn_cap_req test_req =3D { =2Ecmd =3D OVPN_CMD_PEER_NEW=
,
+                                              =2Enested_attr =3D OVPN_A_=
PEER,
+                                              =2Etarget_attr =3D OVP=
N_A_PEER_KEEPALIVE_INTERVAL,
+                                             =
 =2Eexpected_type =3D NL_ATTR_TYPE_U32 };
+
+/* the same requirement withou=
t a container: the target sits in the command's
+ * own policy */
+static c=
onst struct ovpn_cap_req flat_req =3D { =2Ecmd =3D OVPN_CMD_PEER_NEW,
+    =
                                          =2Enested_attr =3D 0,
+          =
                                    =2Etarget_attr =3D OVPN_A_IFINDEX,
+   =
                                           =2Eexpected_type =3D NL_ATTR_TYP=
E_U32 };
+
+static struct ovpn_cap_query
+new_query(void)
+{
+    struct ov=
pn_cap_query query;
+
+    CLEAR(query);
+    return query;
+}
+
+/* a CTRL=
_ATTR_OP_POLICY message saying which policy validates `cmd` */
+static stru=
ct nl_msg *
+msg_op_policy(uint16_t cmd, uint32_t do_policy)
+{
+    struct=
 nl_msg *msg =3D nlmsg_alloc();
+    struct nlattr *ops, *op;
+
+    assert=
_non_null(msg);
+    assert_non_null(genlmsg_put(msg, NL_AUTO_PORT, NL_AUTO=
_SEQ, 0, 0, 0, CTRL_CMD_GETPOLICY, 0));
+
+    ops =3D nla_nest_start(msg, =
CTRL_ATTR_OP_POLICY);
+    op =3D nla_nest_start(msg, cmd);
+    assert_int=
_equal(nla_put_u32(msg, CTRL_ATTR_POLICY_DO, do_policy), 0);
+    nla_nest_=
end(msg, op);
+    nla_nest_end(msg, ops);
+
+    return msg;
+}
+
+/* one =
attribute of a policy: its id, which field of its descriptor to set,
+ * an=
d the value to put there */
+struct attr_desc
+{
+    uint16_t attr_id;
+  =
  int field;
+    uint32_t value;
+};
+
+/* a CTRL_ATTR_POLICY message desc=
ribing `n` attributes of one policy */
+static struct nl_msg *
+msg_policy_=
attrs(uint16_t policy_id, const struct attr_desc *descs, size_t n)
+{
+    =
struct nl_msg *msg =3D nlmsg_alloc();
+    struct nlattr *policies, *policy=
;
+
+    assert_non_null(msg);
+    assert_non_null(genlmsg_put(msg, NL_AUT=
O_PORT, NL_AUTO_SEQ, 0, 0, 0, CTRL_CMD_GETPOLICY, 0));
+
+    policies =3D =
nla_nest_start(msg, CTRL_ATTR_POLICY);
+    policy =3D nla_nest_start(msg, =
policy_id);
+    for (size_t i =3D 0; i < n; i++)
+    {
+        struct nl=
attr *attr =3D nla_nest_start(msg, descs[i]=2Eattr_id);
+        assert_int=
_equal(nla_put_u32(msg, descs[i]=2Efield, descs[i]=2Evalue), 0);
+        n=
la_nest_end(msg, attr);
+    }
+    nla_nest_end(msg, policy);
+    nla_nes=
t_end(msg, policies);
+
+    return msg;
+}
+
+/* the shape the kernel actu=
ally sends: one attribute per message */
+static struct nl_msg *
+msg_polic=
y_attr(uint16_t policy_id, uint16_t attr_id, int field, uint32_t value)
+{
=
+    const struct attr_desc one =3D { attr_id, field, value };
+
+    retur=
n msg_policy_attrs(policy_id, &one, 1);
+}
+
+static void
+feed(struct ovpn=
_cap_query *query, struct nl_msg *msg)
+{
+    assert_int_equal(ovpn_cap_qu=
ery_cb(msg, query), NL_OK);
+    nlmsg_free(msg);
+}
+
+/* Walk the whole c=
hain, with both policies carrying attributes we are not
+ * after and the o=
nes we are neither first nor last, so that the pass has to
+ * skip past th=
em rather than stop at the first mismatch=2E */
+static void
+feed_full_cha=
in(struct ovpn_cap_query *query)
+{
+    const struct attr_desc cmd_attrs[]=
 =3D {
+        { OVPN_A_IFINDEX, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U3=
2 },
+        { OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX, SUB_POLICY },
=
+        { OVPN_A_KEYCONF, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_NESTED },=

+    };
+    const struct attr_desc sub_attrs[] =3D {
+        { OVPN_A_PE=
ER_ID, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 },
+        { OVPN_A_PEER=
_REMOTE_PORT, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U16 },
+        { test=
_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U32 },
+        =
{ OVPN_A_PEER_LOCAL_PORT, NL_POLICY_TYPE_ATTR_TYPE, NL_ATTR_TYPE_U16 },
+  =
  };
+
+    feed(query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+   =
 feed(query, msg_policy_attrs(CMD_POLICY, cmd_attrs, SIZE(cmd_attrs)));
+  =
  feed(query, msg_policy_attrs(SUB_POLICY, sub_attrs, SIZE(sub_attrs)));
+}=

+
+/* the map tells us which policy validates the command we asked about *=
/
+static void
+test_reads_command_policy(void **state)
+{
+    struct ovpn=
_cap_query query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CM=
D_PEER_NEW, CMD_POLICY));
+    const struct ovpn_cap_link *link =3D ovpn_ca=
p_find(&query, OVPN_CAP_CMD_MAP, OVPN_CMD_PEER_NEW);
+    assert_non_null(l=
ink);
+    assert_int_equal(link->nested, CMD_POLICY);
+    free(query=2Eli=
nks);
+}
+
+/* and not about another one */
+static void
+test_ignores_othe=
r_command(void **state)
+{
+    struct ovpn_cap_query query =3D new_query()=
;
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_DEL, CMD_POLICY));
+    f=
eed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_PO=
LICY_IDX,
+                                 SUB_POLICY));
+    feed(&query,=
 msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TY=
PE,
+                                 NL_ATTR_TYPE_U32));
+    assert_int_e=
qual(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+    free(=
query=2Elinks);
+}
+
+/* the nested attribute of that policy points at the =
sub-policy */
+static void
+test_follows_nested_attribute(void **state)
+{
=
+    struct ovpn_cap_query query =3D new_query();
+
+    feed(&query, msg_o=
p_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr=
(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                =
                 SUB_POLICY));
+    const struct ovpn_cap_link *link =3D ov=
pn_cap_find(&query, CMD_POLICY, OVPN_A_PEER);
+    assert_non_null(link);
+=
    assert_int_equal(link->nested, SUB_POLICY);
+    free(query=2Elinks);
+=
}
+
+/* an attribute id only means something inside its own policy, so the =
same
+ * number elsewhere says nothing about our question: a command policy=
 without
+ * the container is a no, whatever comes after it */
+static void=

+test_ignores_nested_attribute_elsewhere(void **state)
+{
+    struct ovpn=
_cap_query query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CM=
D_PEER_NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVP=
N_A_IFINDEX, NL_POLICY_TYPE_ATTR_TYPE,
+                                 NL=
_ATTR_TYPE_U32));
+    feed(&query, msg_policy_attr(OTHER_POLICY, OVPN_A_PE=
ER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                                 SUB_P=
OLICY));
+    feed(&query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_at=
tr, NL_POLICY_TYPE_ATTR_TYPE,
+                                 NL_ATTR_TYP=
E_U32));
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CA=
P_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* the type of the target a=
ttribute is read in the sub-policy */
+static void
+test_reads_target_type(=
void **state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    f=
eed_full_chain(&query);
+    const struct ovpn_cap_link *link =3D ovpn_cap_=
find(&query, SUB_POLICY, test_req=2Etarget_attr);
+    assert_non_null(link=
);
+    assert_int_equal(link->type, NL_ATTR_TYPE_U32);
+    free(query=2El=
inks);
+}
+
+/* and the same holds for the target attribute: a type read of=
f some other
+ * policy is not an answer to what we asked */
+static void
+=
test_ignores_target_attribute_elsewhere(void **state)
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
+    feed(&query, msg_policy_attr(OTHER_POLICY, test_req=2Etar=
get_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                                 NL_AT=
TR_TYPE_U32));
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), O=
VPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* the command's own =
policy does get read, so the target attribute has to be
+ * turned away the=
re too: the same id there is a different attribute */
+static void
+test_ig=
nores_target_attribute_in_command_policy(void **state)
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
+    feed(&query, msg_policy_attr(CMD_POLICY, test_req=2Etarg=
et_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                                 NL_ATT=
R_TYPE_U32));
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OV=
PN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* the sub-policy is r=
ead too, so the nested attribute has to be turned away
+ * there as well */=

+static void
+test_ignores_nested_attribute_in_sub_policy(void **state)
+{=

+    struct ovpn_cap_query query =3D new_query();
+
+    feed(&query, msg_=
op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&query, msg_policy_att=
r(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+               =
                  SUB_POLICY));
+    feed(&query, msg_policy_attr(SUB_POLIC=
Y, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                          =
       OTHER_POLICY));
+    feed(&query, msg_policy_attr(OTHER_POLICY, test=
_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                            =
     NL_ATTR_TYPE_U32));
+    assert_int_equal(ovpn_cap_resolve(&query, &te=
st_req), OVPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* an attri=
bute that is there but not as a nest has nothing to follow */
+static void
=
+test_nested_attribute_without_policy_idx(void **state)
+{
+    struct ovpn=
_cap_query query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CM=
D_PEER_NEW, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVP=
N_A_PEER, NL_POLICY_TYPE_ATTR_TYPE,
+                                 NL_AT=
TR_TYPE_U32));
+    feed(&query, msg_policy_attr(SUB_POLICY, test_req=2Etar=
get_attr, NL_POLICY_TYPE_ATTR_TYPE,
+                                 NL_AT=
TR_TYPE_U32));
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), O=
VPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
+/* and one that is a =
nest says nothing about the type we are after */
+static void
+test_target_=
attribute_without_type(void **state)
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
   feed(&query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr,
+      =
                           NL_POLICY_TYPE_ATTR_POLICY_IDX, OTHER_POLICY));
=
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPO=
RTED);
+    free(query=2Elinks);
+}
+
+/* a flat requirement needs no hop: =
the command's policy is where to look */
+static void
+test_flat_requiremen=
t_reads_command_policy(void **state)
+{
+    struct ovpn_cap_query query =
=3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_P=
OLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, flat_req=2Etarget_at=
tr, NL_POLICY_TYPE_ATTR_TYPE,
+                                 NL_ATTR_TYP=
E_U32));
+    assert_int_equal(ovpn_cap_resolve(&query, &flat_req), OVPN_CA=
P_SUPPORTED);
+    free(query=2Elinks);
+}
+
+/* and an absent one is a pla=
in no */
+static void
+test_flat_requirement_absent_is_unsupported(void **s=
tate)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    feed(&que=
ry, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&query, msg_po=
licy_attr(OTHER_POLICY, flat_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+=
                                 NL_ATTR_TYPE_U32));
+    assert_int_equal(=
ovpn_cap_resolve(&query, &flat_req), OVPN_CAP_UNSUPPORTED);
+    free(query=
=2Elinks);
+}
+
+/* a message we cannot parse stops the pass with an error,=
 rather than
+ * leaving a hole that would read as a no */
+static void
+te=
st_malformed_message_stops(void **state)
+{
+    struct ovpn_cap_query quer=
y =3D new_query();
+    struct nl_msg *msg =3D nlmsg_alloc();
+    struct n=
lattr *ops, *op;
+
+    assert_non_null(msg);
+    assert_non_null(genlmsg_=
put(msg, NL_AUTO_PORT, NL_AUTO_SEQ, 0, 0, 0, CTRL_CMD_GETPOLICY, 0));
+    =
ops =3D nla_nest_start(msg, CTRL_ATTR_OP_POLICY);
+    op =3D nla_nest_star=
t(msg, OVPN_CMD_PEER_NEW);
+    assert_int_equal(nla_put_u16(msg, CTRL_ATTR=
_POLICY_DO, CMD_POLICY), 0);
+    nla_nest_end(msg, op);
+    nla_nest_end(=
msg, ops);
+
+    assert_int_equal(ovpn_cap_query_cb(msg, &query), NL_STOP)=
;
+    assert_true(query=2Eerr < 0);
+    assert_int_equal(query=2En_links,=
 0);
+    nlmsg_free(msg);
+    free(query=2Elinks);
+}
+
+/* nothing to re=
ad an answer out of is not the same as a "no" */
+static void
+test_resolve=
_without_command_policy(void **state)
+{
+    struct ovpn_cap_query query =
=3D new_query();
+
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req=
), OVPN_CAP_UNKNOWN);
+}
+
+/* a kernel that does not nest the attribute si=
mply never mentions it */
+static void
+test_resolve_nested_absent(void **s=
tate)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    feed(&que=
ry, msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    assert_int_equal(ov=
pn_cap_resolve(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+    free(query=
=2Elinks);
+}
+
+/* the sub-policy is there but does not define the attribu=
te: the ordinary no */
+static void
+test_resolve_target_absent(void **stat=
e)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    feed(&query,=
 msg_op_policy(OVPN_CMD_PEER_NEW, CMD_POLICY));
+    feed(&query, msg_polic=
y_attr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+          =
                       SUB_POLICY));
+    assert_int_equal(ovpn_cap_resolve=
(&query, &test_req), OVPN_CAP_UNSUPPORTED);
+    free(query=2Elinks);
+}
+
=
+/* right name, wrong type: not the attribute we would be writing */
+stati=
c void
+test_resolve_wrong_type(void **state)
+{
+    struct ovpn_cap_query=
 query =3D new_query();
+
+    feed(&query, msg_op_policy(OVPN_CMD_PEER_NEW=
, CMD_POLICY));
+    feed(&query, msg_policy_attr(CMD_POLICY, OVPN_A_PEER, =
NL_POLICY_TYPE_ATTR_POLICY_IDX,
+                                 SUB_POLIC=
Y));
+    feed(&query, msg_policy_attr(SUB_POLICY, test_req=2Etarget_attr, =
NL_POLICY_TYPE_ATTR_TYPE,
+                                 NL_ATTR_TYPE_U8=
));
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_UNS=
UPPORTED);
+    free(query=2Elinks);
+}
+
+/* and the whole chain, from a d=
ump to a yes */
+static void
+test_resolve_complete_chain(void **state)
+{
=
+    struct ovpn_cap_query query =3D new_query();
+
+    feed_full_chain(&q=
uery);
+    assert_int_equal(ovpn_cap_resolve(&query, &test_req), OVPN_CAP_=
SUPPORTED);
+    free(query=2Elinks);
+}
+
+/* the kernel's order is not re=
lied upon */
+static void
+test_resolve_any_order(void **state)
+{
+    str=
uct ovpn_cap_query query =3D new_query();
+
+    feed(&query, msg_policy_at=
tr(SUB_POLICY, test_req=2Etarget_attr, NL_POLICY_TYPE_ATTR_TYPE,
+         =
                        NL_ATTR_TYPE_U32));
+    feed(&query, msg_policy_at=
tr(CMD_POLICY, OVPN_A_PEER, NL_POLICY_TYPE_ATTR_POLICY_IDX,
+              =
                   SUB_POLICY));
+    feed(&query, msg_op_policy(OVPN_CMD_P=
EER_NEW, CMD_POLICY));
+    assert_int_equal(ovpn_cap_resolve(&query, &test=
_req), OVPN_CAP_SUPPORTED);
+    free(query=2Elinks);
+}
+
+/* a dump large=
r than the first allocation */
+static void
+test_resolve_large_dump(void *=
*state)
+{
+    struct ovpn_cap_query query =3D new_query();
+
+    for (ui=
nt16_t attr_id =3D 1; attr_id <=3D 3 * OVPN_CAP_INITIAL_LINKS; attr_id++)
+=
    {
+        feed(&query, msg_policy_attr(OTHER_POLICY, attr_id, NL_POLIC=
Y_TYPE_ATTR_TYPE,
+                                     NL_ATTR_TYPE_U32));=

+    }
+    feed_full_chain(&query);
+    assert_true(query=2En_links <=3D=
 query=2Emax_links);
+    assert_int_equal(ovpn_cap_resolve(&query, &test_r=
eq), OVPN_CAP_SUPPORTED);
+    free(query=2Elinks);
+}
+
+int
+main(void)
+=
{
+    const struct CMUnitTest tests[] =3D {
+        cmocka_unit_test(test=
_reads_command_policy),
+        cmocka_unit_test(test_ignores_other_comman=
d),
+        cmocka_unit_test(test_follows_nested_attribute),
+        cmoc=
ka_unit_test(test_ignores_nested_attribute_elsewhere),
+        cmocka_unit=
_test(test_reads_target_type),
+        cmocka_unit_test(test_ignores_targe=
t_attribute_elsewhere),
+        cmocka_unit_test(test_ignores_target_attri=
bute_in_command_policy),
+        cmocka_unit_test(test_ignores_nested_attr=
ibute_in_sub_policy),
+        cmocka_unit_test(test_nested_attribute_witho=
ut_policy_idx),
+        cmocka_unit_test(test_target_attribute_without_typ=
e),
+        cmocka_unit_test(test_flat_requirement_reads_command_policy),
=
+        cmocka_unit_test(test_flat_requirement_absent_is_unsupported),
+  =
      cmocka_unit_test(test_malformed_message_stops),
+        cmocka_unit_=
test(test_resolve_without_command_policy),
+        cmocka_unit_test(test_r=
esolve_nested_absent),
+        cmocka_unit_test(test_resolve_target_absent=
),
+        cmocka_unit_test(test_resolve_wrong_type),
+        cmocka_unit=
_test(test_resolve_complete_chain),
+        cmocka_unit_test(test_resolve_=
any_order),
+        cmocka_unit_test(test_resolve_large_dump),
+    };
+
+=
    return cmocka_run_group_tests_name("dco", tests, NULL, NULL);
+}

-- 
T=
o view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1981?usp=3Demail
T=
o unsubscribe, or for help writing mail filters, visit https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Pro=
ject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I0051effe7f0636e30557=
d9ce92c50c458002f9e6
Gerrit-Change-Number: 1981
Gerrit-PatchSet: 6
Gerrit-O=
wner: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
Gerrit-Reviewer: Ant=
onio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-A=
ttention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Antonio Quartu=
lli <antonio@mandelbit=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Attention: Gianmarco De Gregori <gianmarco@mandelbit=
=2Ecom>

--YLsXHD27dSg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Antonio Quartulli, Arne Schwabe, Gianmarco De Gregori=
, Ralf Lici=2E </p>
<p>Gianmarco De Gregori <strong>uploaded patch set #6</=
strong> to this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/1981?usp=3Demail">View Change</a></p><p>The following approvals =
got outdated and were removed:
Code-Review+2 by Ralf Lici</p><pre class=3D"=
blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
dco: detect local kernel capabilities through netlink policies<br><br>The o=
vpn module lives in the kernel, so the attributes it accepts may<br>differ =
from what we were built against=2E CTRL_CMD_GETPOLICY dumps the<br>validati=
on policy of a family: which attributes each command takes, of<br>what type=
, and for a nested one the sub-policy that validates it=2E<br><br>Add a hel=
per to query it, wrapped in dco_probe_capabilities() so the<br>rest of the =
tree never talks to netlink itself=2E Answering a requirement<br>means foll=
owing a chain - which policy validates the command, where its<br>nested att=
ribute points if it has one, what type the target attribute<br>has there=2E=
 One dump of the whole family answers every requirement: it is<br>recorded =
as it arrives and the chains are followed once it is complete=2E<br><br>The=
 answer has three values rather than two: without &quot;could not ask&quot;=
, a<br>netlink error would look the same as a kernel without the feature=2E=
<br><br>The query needs uapi headers from 5=2E10 or later=2E Built against =
older<br>ones, it is left out and dco_probe_capabilities() reports no capab=
ility=2E<br><br>No capability is defined yet, so the bitmap comes back empt=
y; the rows<br>that fill it arrive with the features that need them=2E The =
unit test<br>feeds hand-built dumps to the pass and checks what each requir=
ement<br>resolves to=2E<br><br>Change-Id: I0051effe7f0636e30557d9ce92c50c45=
8002f9e6<br>Signed-off-by: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ec=
om&gt;<br>---<br>M CMakeLists=2Etxt<br>M config=2Eh=2Ecmake=2Ein<br>M confi=
gure=2Eac<br>M src/openvpn/dco=2Eh<br>M src/openvpn/dco_freebsd=2Ec<br>M sr=
c/openvpn/dco_linux=2Ec<br>M src/openvpn/dco_win=2Ec<br>M tests/unit_tests/=
openvpn/Makefile=2Eam<br>A tests/unit_tests/openvpn/mock_dco_dependencies=
=2Ec<br>A tests/unit_tests/openvpn/test_dco=2Ec<br>10 files changed, 1,002 =
insertions(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"f=
ont-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://ger=
rit=2Eopenvpn=2Enet:29418/openvpn refs/changes/81/1981/6</pre><pre style=3D=
"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git=
 a/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><br><span>index c6dcf65=2E=2Ef=
365b44 100644</span><br><span>--- a/CMakeLists=2Etxt</span><br><span>+++ b/=
CMakeLists=2Etxt</span><br><span>@@ -19,6 +19,7 @@</span><br><span> include=
(CheckLinkerFlag OPTIONAL)</span><br><span> include(CheckTypeSize)</span><b=
r><span> include(CheckStructHasMember)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+include(CheckCSourceCompiles)</span><br><span> include(C=
Test)</span><br><span> </span><br><span> option(UNSUPPORTED_BUILDS &quot;Al=
low unsupported builds&quot; OFF)</span><br><span>@@ -205,6 +206,11 @@</spa=
n><br><span>     check_symbol_exists(getpeereid &quot;unistd=2Eh;sys/socket=
=2Eh&quot; HAVE_GETPEEREID)</span><br><span> endif()</span><br><span> </spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+if (ENABLE_LINUXDCO)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_c_source_comp=
iles(&quot;#include &lt;linux/genetlink=2Eh&gt;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+int main(void) { return CTRL_ATTR_OP_POLICY; }&=
quot; HAVE_DECL_CTRL_ATTR_OP_POLICY)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+endif ()</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span> check_include_files(grp=2Eh HAVE_GRP_H)</span><br><=
span> if (HAVE_GRP_H)</span><br><span>     check_symbol_exists(getgrnam grp=
=2Eh HAVE_GETGRNAM)</span><br><span>@@ -730,6 +736,12 @@</span><br><span>  =
           )</span><br><span>     endif ()</span><br><span> </span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (ENABLE_LINUXDCO AND HAVE_D=
ECL_CTRL_ATTR_OP_POLICY)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        list(APPEND unit_tests</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            &quot;test_dco&quot;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            )</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    endif ()</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span>     if (NOT WIN32 AND ${ENABLE_PKCS11})</=
span><br><span>         set(_HAVE_SOFTHSM2 YES)</span><br><span>         fi=
nd_program(P11TOOL p11tool)</span><br><span>@@ -973,6 +985,14 @@</span><br>=
<span>             )</span><br><span>     endif ()</span><br><span> </span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    if (TARGET test_dco)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        target_source=
s(test_dco PRIVATE</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           tests/unit_tests/openvpn/mock_dco_dependencies=2Ec</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            tests/unit_tests/open=
vpn/mock_get_random=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            src/openvpn/fdmisc=2Ec</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            )</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    endif ()</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span>     target_compile_definitions(test_dhcp PRIVATE DH=
CP_UNIT_TEST)</span><br><span>     target_sources(test_dhcp PRIVATE</span><=
br><span>         tests/unit_tests/openvpn/mock_get_random=2Ec</span><br><s=
pan>diff --git a/config=2Eh=2Ecmake=2Ein b/config=2Eh=2Ecmake=2Ein</span><b=
r><span>index f7818cf=2E=2Eaa21532 100644</span><br><span>--- a/config=2Eh=
=2Ecmake=2Ein</span><br><span>+++ b/config=2Eh=2Ecmake=2Ein</span><br><span=
>@@ -87,6 +87,9 @@</span><br><span> /* Define to 1 if you have the `daemon&=
#39; function=2E */</span><br><span> #cmakedefine HAVE_DAEMON</span><br><sp=
an> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Define to 1 =
if linux/genetlink=2Eh has netlink policy introspection (5=2E10) */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#cmakedefine01 HAVE_DECL_CT=
RL_ATTR_OP_POLICY</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span> /* Define to 1 if you have the &lt;direct=2Eh&gt; header fi=
le=2E */</span><br><span> #cmakedefine HAVE_DIRECT_H</span><br><span> </spa=
n><br><span>diff --git a/configure=2Eac b/configure=2Eac</span><br><span>in=
dex 05fa964=2E=2Eef05253 100644</span><br><span>--- a/configure=2Eac</span>=
<br><span>+++ b/configure=2Eac</span><br><span>@@ -664,6 +664,7 @@</span><b=
r><span> 		;;</span><br><span> esac</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+dco_unit_tests=3D&quot;no&quot;</span><br=
><span> if test &quot;$enable_dco&quot; !=3D &quot;no&quot;; then</span><br=
><span> 	enable_dco_arg=3D&quot;$enable_dco&quot;</span><br><span> 	if test=
 &quot;${enable_iproute2}&quot; =3D &quot;yes&quot;; then</span><br><span>@=
@ -692,6 +693,12 @@</span><br><span> 				OPTIONAL_LIBNL_GENL_CFLAGS=3D&quot=
;${LIBNL_GENL_CFLAGS}&quot;</span><br><span> 				OPTIONAL_LIBNL_GENL_LIBS=
=3D&quot;${LIBNL_GENL_LIBS}&quot;</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+				dnl</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+				dnl Netlink policy introspection needs uapi heade=
rs from 5=2E10</span><br><span style=3D"color: hsl(120, 100%, 40%);">+				d=
nl</span><br><span style=3D"color: hsl(120, 100%, 40%);">+				AC_CHECK_DECL=
S([CTRL_ATTR_OP_POLICY], , , [[#include &lt;linux/genetlink=2Eh&gt;]])</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+				dco_unit_tests=3D&qu=
ot;${ac_cv_have_decl_CTRL_ATTR_OP_POLICY}&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span> 				AC_DEFINE(ENABLE_DCO, 1, =
[Enable shared data channel offload])</span><br><span> 				AC_MSG_NOTICE([E=
nabled ovpn-dco (via ovpn kernel module) support for Linux])</span><br><spa=
n> 			fi</span><br><span>@@ -1340,6 +1347,7 @@</span><br><span> AC_SUBST([P=
LUGIN_AUTH_PAM_LIBS])</span><br><span> </span><br><span> AM_CONDITIONAL([WI=
N32], [test &quot;${WIN32}&quot; =3D &quot;yes&quot;])</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+AM_CONDITIONAL([DCO_UNIT_TESTS], [test &=
quot;${dco_unit_tests}&quot; =3D &quot;yes&quot;])</span><br><span> AM_COND=
ITIONAL([GIT_CHECKOUT], [test &quot;${GIT_CHECKOUT}&quot; =3D &quot;yes&quo=
t;])</span><br><span> AM_CONDITIONAL([ENABLE_PLUGIN_AUTH_PAM], [test &quot;=
${enable_plugin_auth_pam}&quot; =3D &quot;yes&quot;])</span><br><span> AM_C=
ONDITIONAL([ENABLE_PLUGIN_DOWN_ROOT], [test &quot;${enable_plugin_down_root=
}&quot; =3D &quot;yes&quot;])</span><br><span>diff --git a/src/openvpn/dco=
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
n>index 11b8dff=2E=2E9613c63 100644</span><br><span>--- a/src/openvpn/dco_f=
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
ex 3a55b6e=2E=2E5d11d9d 100644</span><br><span>--- a/src/openvpn/dco_linux=
=2Ec</span><br><span>+++ b/src/openvpn/dco_linux=2Ec</span><br><span>@@ -10=
3,6 +103,360 @@</span><br><span>     return ret;</span><br><span> }</span><=
br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* What t=
he local kernel supports=2E It cannot change while we run, so the first</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * caller resolves it a=
nd the rest just read it=2E */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+static unsigned int dco_caps =3D 0;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+static bool dco_caps_resolved =3D false;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#if HAVE_DECL_CTRL_ATTR_OP_POLICY</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * Netlink policy introspection: the ovpn module =
lives in the kernel, so the</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * attributes it accepts may differ from what we were built against=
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
nt8_t cmd)</span><br><span> {</span><br><span>@@ -428,6 +782,12 @@</span><b=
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
x 6074552=2E=2E0f2b9eb 100644</span><br><span>--- a/src/openvpn/dco_win=2Ec=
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
<div style=3D"display:none"> Gerrit-PatchSet: 6 </div>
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
<div style=3D"display:n=
one"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: Antonio Quartulli &lt;antonio@man=
delbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&g=
t; </div>

</body></html>
--YLsXHD27dSg=--


--===============6457490325749577403==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6457490325749577403==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6457490325749577403==--

