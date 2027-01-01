Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EA1606A31F
	for <openvpn-devel@archiver.kernel.org>; Fri,  1 Jan 2027 05:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RBbXd699;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VpUHoOSd;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=G1iOzDRa;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Yq1RtTI8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=SnEQI/se2eihk8PtlGBVYuNXmuWKnanBlc3Ckw0rob8=; b=RBbXd699sUJObbfB9pksC2rSiD
	QLK6pv54SD5AN1tgF2jCy58dvpMc+A2nyaxXrG3E+9Y1leB21WTyibqFaOmtDCtX3ePJ+ooiJL6Z2
	+xQqNi9l6Zb68K5lqjYHwXWDZittdj8PvxAKJXG7Ncd/KWWgc57UJfa4VqkSazri6lwc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjVRS-000000005DI-3v7f;
	Fri, 01 Jan 2027 05:44:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjVRQ-000000005Cw-378g
 for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 05:44:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4qqmJvg5JyQG8Qgr/zS4vJtT0Ik4pc3ojh8mrfoOlEI=; b=VpUHoOSd7ZNfxUUTi7KMIpWkhY
 1xRqzpWrD+8P+ezrKf7FxHEuq2jTn4VXUZMtGaEUP0jZE1XiwP9KO2PW1sQRAKl2UCr2AVEaqkHeZ
 jn+ReP3jpUwMc7LBrFazZf/UATKBd3cqnV1YSvQbAO3F9ktNExmWGgBVjUx/UOsd751g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4qqmJvg5JyQG8Qgr/zS4vJtT0Ik4pc3ojh8mrfoOlEI=; b=G1iOzDRaQiiN/B4NQdmfCe8E6g
 owMrgG5qnTx9y7kKdS/ZeDE7dq3K3KLqnYccoI7x02lADefHqqHTH2qlYKrrgOPaRsYEHlFPc2mfo
 cw4s3rTyihUO1/OPmCzkmxvbTr/DeWs9e5w8tMZQu4blqukTGjhJJRdBy2XPa0B3a3tM=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjVRN-0000000031d-3jdi for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 05:44:40 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca78bso55963345e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 31 Dec 2026 21:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798782271; x=1799387071; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4qqmJvg5JyQG8Qgr/zS4vJtT0Ik4pc3ojh8mrfoOlEI=;
 b=Yq1RtTI8vwWYqhMYjrZer73+TD9djIEe334mGolOmnk7F5WKodlHWBKj9ynsAxwyIu
 62lDYLZoU84s70W1hQZJrcmlS2wvEexuC7dDqAAcAfe21wbZ1BY4Vu5rKslqpjf49mao
 Tyz60uVezBmDJ/emcTng+Kfpa1ucSSPPvdU5q4uulSFDUZGLtyeJLlNSVX86+Ni7/bP3
 ljWQu6oJVm9dAUD0IVr35jksVRBN9a3vSTkXWQnIetLzl4gtU4N19lcnTJn/Rc8UTIP+
 cjsc16U6ebuMhYXmelV7V2hKkXa7+BwZGBktPYNlND90u2ziw7qRKvaUteJxmg7CuPHh
 xUiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798782271; x=1799387071;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4qqmJvg5JyQG8Qgr/zS4vJtT0Ik4pc3ojh8mrfoOlEI=;
 b=wUvi0bkYrI/TI9bdRsMSbWvaadGSWE5n74QLL39Lh58e5Qlhvj30jliRXwVChC+y2/
 shaiCAbriDZJofdAKZG03/AQV3mexeBbpDi0Z38f39rgHFy0qua3BTOhO7dWeXV3lCWc
 mVkGDgFywUNfJKFpOPw4raBPIodWKxM27tVHnNi55GbqxtgJpmMnORp2qc8uUXG7WHC4
 HsCYVmpe/0W44eMoUVRUHd9RF+xFC4J7oXDRupm2qqaUtFk1W6Hi+Sw8534ExnHOCkgG
 qUYf7oVag0kvZQv/CUjhXMokWWj7OyXij6RqVW9ZeCItz2NXpBEib80knNCFf/fBYQmz
 TlaA==
X-Gm-Message-State: AB4q+uEN3dJDp/9x75Onme2h/m5lOlDmi5iSHbEGDaKa33fpd8vq5ZLG
 LoJH3aaIMxYd7YsMlEdrFvKvxcKPar0lwEbdbiyi1UmVmxuJFN3W0DlsEvHllptGIACMdBsCdw1
 VRqlKQEttO8d7YpZ3kkLk3rmJb+rFQqocMNR7uA/l0Zn6MKubaj7cN1R2A529e3zSZbzewdNsyA
 ze/5wLww==
X-Gm-Gg: AZFdTZdRSYZjuc2rmtxwJq4MyPMXuPas6f+2c+Ba3QYuFeUBmajMv53aKlENI/yaoMo
 bvOJi8q7EywaFHHVL1MaHLgkhdF3WSfr8t4Pq7Hh7FlHmBLp0/Te5dQwBB4Dv6/ofNPuSD/Wlx4
 5fQKZt2PI4lKc9PdaLFfjTu0wmzPxxbi705YfuFm6IFMz5q1IsRiFlu44K7PAwaENLL3tgoPI3u
 K3Zq/ILXO4hANysVwWOB1TCzj5Ed8q5mWuQbfJD3Pi7bQsKoal/E49naH1GIeni/PnLX5LHkfW0
 Q+Qh7rIUw+FNsdIrdRp6feAzHzjzF22c8/aD1LAD/dLrY8PYZWJi6V2uPVzpRdDHTNZXuyLehLj
 Z9zsq7KqSVdy7Gnjj+QUVU/ZLt6LzgaCWcAiUuVPlo4diK/KV4AN8H+wZXeQG7T5MNVtfe0k0dk
 KFZMFAoB1zMV8sCkT+DwErzpK4pnO+jNBJz1f7EwDAD5+BJ5wFjzyqtrb0b9UkBpeXOSir42IIQ
 aBx7aVQGKuVjegWxbhS2mzXoDV/XfqFsja4bbe61/q+P0t34r5jnrAhqzByEz1rYvptgZAVf6hD
 hkheBzna8EDoV5Vid8Jtu/aL894qC+Pw29k2R4Lq03QsNvvJgOMO42rQyXGY5ivvIGYdqfw7YVu
 Jyt/ffX3PG8YIJBuyBca0IASQa5WHqtAYuQ8/lnfh/JmBpKFq9Ot3goCCis6YAIvq6cHtkRfaKr
 eGVmhldtlDffpFfbklLrac3tMTzqXjsbsyir4G
X-Received: by 2002:a05:600c:1381:b0:4bf:3b66:7039 with SMTP id
 5b1f17b1804b1-4bf3b6671a1mr198093235e9.10.1798782271041; 
 Thu, 31 Dec 2026 21:44:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bddfe1fc2fsm449116395e9.0.2026.12.31.21.44.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 21:44:30 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 1 Jan 2027 05:44:30 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Idfefcabe657290dfafcaaeda2fe066be48d7d210
X-Gerrit-Change-Number: 2522
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2522?usp=email>
X-Gerrit-Commit: 052d40fe2ffe76af2bfb32cf0fed42b083ab6024
References: <gerrit.1798782269000.Idfefcabe657290dfafcaaeda2fe066be48d7d210@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NzgyMjY5MDAwLklkZmVmY2FiZTY1NzI5MGRmYWZjYWFlZGEyZmUwNjZiZTQ4ZDdkMjEwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0415267a4505f87f2cb29546169d408cff099128-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjVRN-0000000031d-3jdi
Subject: [Openvpn-devel] [L] Change in openvpn[master]: multi: keep failed
 client sessions out of established state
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
Content-Type: multipart/mixed; boundary="===============0081364266304437556=="
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0081364266304437556==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="DH2RWmA+Xzs="; charset=UTF-8

--DH2RWmA+Xzs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2522?usp=3Demail

to review the following change=2E
=


Change subject: multi: keep failed client sessions out of established sta=
te
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

multi: kee=
p failed client sessions out of established state

Internal client-connect =
handlers also set CAS_PENDING_DEFERRED_PARTIAL
when they return CC_RET_SUCC=
EEDED=2E A later rejection then ran the
client-disconnect handlers even whe=
n no external client-connect plugin
or script had succeeded=2E multi_connec=
tion_established() also incremented
n_clients and emitted >CLIENT:ESTABLISH=
ED after CAS_FAILED=2E

Keep the late_setup accounting from 730aacbb5 intac=
t=2E In the common
success branch, set did_client_connect only for plugin v=
1/v2 and script
handlers, so deferred failure does not mark a session as co=
nnected=2E
Clear the flag after early disconnect handling to avoid a second=
 call
during teardown=2E Update n_clients and emit ESTABLISHED only when th=
e
final state is not CAS_FAILED=2E

The new t_client_connect_failure=2Esh l=
oopback test covers immediate
failure, disable after script success, deferr=
ed v1/v2 success and
failure, and management client authentication=2E The o=
riginal
implementation fails the test; the patched implementation passes=2E=
 Nine
scenarios were also measured three times each with matching results=
=2E
make check with --enable-werror reports PASS 22, SKIP 3, FAIL 0, ERROR
=
0=2E clang-format reports no changes=2E

Change-Id: Idfefcabe657290dfafcaae=
da2fe066be48d7d210
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
Assiste=
d-by: Kimi Code:kimi-k3=2E1-pro
Assisted-by: Claude Code:claude-opus-5-5
--=
-
M src/openvpn/multi=2Ec
M tests/Makefile=2Eam
A tests/t_client_connect_ca=
se=2Esh
A tests/t_client_connect_failure=2Esh
4 files changed, 282 insertio=
ns(+), 10 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/ope=
nvpn refs/changes/22/2522/1

diff --git a/src/openvpn/multi=2Ec b/src/openv=
pn/multi=2Ec
index 43916a2=2E=2Ebcc4663 100644
--- a/src/openvpn/multi=2Ec
=
+++ b/src/openvpn/multi=2Ec
@@ -2792,6 +2792,12 @@
                  * retu=
rning a result should we go to into deferred state
                  */
   =
              mi->context=2Ec2=2Etls_multi->multi_state =3D CAS_PENDING_DEF=
ERRED_PARTIAL;
+                if (client_connect_handlers[*cur_handler_in=
dex] =3D=3D multi_client_connect_call_plugin_v1
+                    || cli=
ent_connect_handlers[*cur_handler_index] =3D=3D multi_client_connect_call_p=
lugin_v2
+                    || client_connect_handlers[*cur_handler_index=
] =3D=3D multi_client_connect_call_script)
+                {
+            =
        mi->did_client_connect =3D true;
+                }
               =
  break;
 
             case CC_RET_SKIPPED:
@@ -2865,25 +2871,28 @@
     {=

         /* run the disconnect script if we had a connect script that
    =
      * did not fail */
-        if (mi->context=2Ec2=2Etls_multi->multi_st=
ate =3D=3D CAS_PENDING_DEFERRED_PARTIAL)
+        if (mi->did_client_connec=
t)
         {
             multi_client_disconnect_script(mi);
+           =
 mi->did_client_connect =3D false;
         }
 
         mi->context=2Ec2=
=2Etls_multi->multi_state =3D CAS_FAILED;
     }
 
-    /* increment number=
 of current authenticated clients */
-    ++m->n_clients;
-    --mi->n_clie=
nts_delta;
+    if (mi->context=2Ec2=2Etls_multi->multi_state !=3D CAS_FAIL=
ED)
+    {
+        ++m->n_clients;
+        --mi->n_clients_delta;
 
 #ifd=
ef ENABLE_MANAGEMENT
-    if (management)
-    {
-        management_connec=
tion_established(management, &mi->context=2Ec2=2Emda_context,
-            =
                              mi->context=2Ec2=2Ees);
-    }
+        if (m=
anagement)
+        {
+            management_connection_established(manage=
ment, &mi->context=2Ec2=2Emda_context,
+                                   =
           mi->context=2Ec2=2Ees);
+        }
 #endif
+    }
 }
 
 #ifdef E=
NABLE_ASYNC_PUSH
diff --git a/tests/Makefile=2Eam b/tests/Makefile=2Eam
ind=
ex 3907965=2E=2Ead254cc 100644
--- a/tests/Makefile=2Eam
+++ b/tests/Makefi=
le=2Eam
@@ -18,7 +18,8 @@
 SH_LOG_DRIVER =3D $(SHELL) $(top_srcdir)/forked-=
test-driver
 
 if !WIN32
-test_scripts =3D t_client=2Esh t_lpback=2Esh t_cl=
tsrv=2Esh t_server_null=2Esh
+test_scripts =3D t_client=2Esh t_lpback=2Esh =
t_cltsrv=2Esh t_server_null=2Esh \
+	t_client_connect_failure=2Esh
 
 check=
_PROGRAMS =3D ntlm_support
 if HAVE_SITNL
@@ -32,6 +33,8 @@
 
 dist_noinst_=
SCRIPTS =3D \
 	t_cltsrv=2Esh \
+	t_client_connect_case=2Esh \
+	t_client_c=
onnect_failure=2Esh \
 	t_cltsrv-down=2Esh \
 	t_lpback=2Esh \
 	t_net=2Esh=
 \
diff --git a/tests/t_client_connect_case=2Esh b/tests/t_client_connect_c=
ase=2Esh
new file mode 100755
index 0000000=2E=2E6a8cbbf
--- /dev/null
+++ =
b/tests/t_client_connect_case=2Esh
@@ -0,0 +1,174 @@
+#!/bin/bash
+set -eu
=
+
+src=3D$1
+scenario=3D$2
+out=3D$3
+run_id=3D$4
+mkdir -p "$out"
+out=3D$=
(cd "$out" && pwd)
+vpn_port=3D$((25000 + run_id * 2))
+mgmt_port=3D$((vpn_=
port + 1))
+keys=3D"${SAMPLE_KEYS:-$src/sample/sample-keys}"
+openvpn_bin=
=3D"${OPENVPN_BIN:-$src/src/openvpn/openvpn}"
+plugin_so=3D"${SAMPLE_CC_PLU=
GIN:-$src/sample/sample-plugins/client-connect/sample-client-connect=2Eso}"=

+keys=3D$(cd "$keys" && pwd)
+openvpn_bin=3D$(cd "$(dirname "$openvpn_bin"=
)" && pwd)/$(basename "$openvpn_bin")
+plugin_so=3D$(cd "$(dirname "$plugin=
_so")" && pwd)/$(basename "$plugin_so")
+client_pid=3D
+server_pid=3D
+read=
er_pid=3D
+
+cleanup() {
+    for pid in "$client_pid" "$server_pid"; do
+ =
       if [ -n "$pid" ]; then
+            kill "$pid" 2>/dev/null || true
=
+            wait "$pid" 2>/dev/null || true
+        fi
+    done
+    if =
[ -n "$reader_pid" ]; then
+        wait "$reader_pid" 2>/dev/null || true
=
+    fi
+}
+trap cleanup EXIT
+
+server_extra=3D()
+client_extra=3D()
+MGMT=
_AUTH=3D0
+case "$scenario" in
+    success)
+        connect=3D/bin/true
+=
        ;;
+    failure)
+        connect=3D/usr/bin/false
+        ;;
+   =
 disable)
+        connect=3D"$out/connect-disable=2Esh"
+        printf '#=
!/bin/sh\necho disable > "$1"\nexit 0\n' > "$connect"
+        chmod +x "$c=
onnect"
+        ;;
+    plugin-v1-success|plugin-v1-fail|plugin-v2-success=
|plugin-v2-fail)
+        connect=3D/bin/true
+        server_extra=3D(--pl=
ugin "$plugin_so")
+        if [[ $scenario =3D=3D plugin-v1-* ]]; then
+  =
          server_extra+=3D(--setenv UV_WANT_CC_ASYNC 1)
+            if [[ =
$scenario =3D=3D *-fail ]]; then
+                server_extra+=3D(--setenv=
 UV_WANT_CC_FAIL 1)
+            fi
+        else
+            if [[ $scena=
rio =3D=3D plugin-v2-fail ]]; then
+                sed '/OPENVPN_PLUGIN_MA=
SK(OPENVPN_PLUGIN_CLIENT_CONNECT)$/d' \
+                    "${SAMPLE_CC_S=
OURCE:-$src/sample/sample-plugins/client-connect/sample-client-connect=2Ec}=
" > "$out/sample-v2-only=2Ec"
+                ${CC:-cc} $(pkg-config --cfl=
ags openssl) -I"$src" -I"$src/include" -fPIC -shared \
+                   =
 -o "$out/sample-v2-only=2Eso" "$out/sample-v2-only=2Ec"
+                p=
lugin_so=3D"$out/sample-v2-only=2Eso"
+                server_extra=3D(--pl=
ugin "$plugin_so")
+            fi
+            server_extra+=3D(--setenv U=
V_WANT_CC2_ASYNC 1)
+            if [[ $scenario =3D=3D *-fail ]]; then
+  =
              server_extra+=3D(--setenv UV_WANT_CC2_FAIL 1)
+            fi=

+        fi
+        ;;
+    mgmt-auth-success|mgmt-auth-fail)
+        co=
nnect=3D/bin/true
+        MGMT_AUTH=3D1
+        server_extra=3D(--managem=
ent-client-auth --plugin "$plugin_so")
+        if [[ $scenario =3D=3D *-fa=
il ]]; then
+            server_extra+=3D(--setenv UV_WANT_CC_ASYNC 1 --set=
env UV_WANT_CC_FAIL 1)
+        fi
+        printf 'foo\nbar\n' > "$out/aut=
h=2Etxt"
+        client_extra=3D(--auth-user-pass "$out/auth=2Etxt")
+    =
    ;;
+    *)
+        exit 64
+        ;;
+esac
+export MGMT_AUTH
+
+prin=
tf '#!/bin/sh\necho "$script_type" >> "%s/disconnect-calls=2Etxt"\n' "$out"=
 > "$out/disconnect=2Esh"
+chmod +x "$out/disconnect=2Esh"
+
+mgmt_read() {=

+    local port=3D$1
+    local output=3D$2
+    local fd line
+    local =
deadline=3D$((SECONDS + 8))
+    while ((SECONDS < deadline)); do
+        =
if exec {fd}<>"/dev/tcp/127=2E0=2E0=2E1/$port"; then
+            break
+  =
      fi
+        sleep 0=2E1
+    done
+    if [[ -z ${fd:-} ]]; then
+   =
     return 1
+    fi
+    while ((SECONDS < deadline)); do
+        if IFS=
=3D read -r -t 0=2E5 line <&"$fd"; then
+            printf '%s\n' "$line" =
>> "$output"
+            if [[ $MGMT_AUTH =3D=3D 1 && ( $line =3D=3D '>CLI=
ENT:AUTH,'* || $line =3D=3D '>CLIENT:CONNECT,'* ) ]]; then
+               =
 ids=3D${line#>CLIENT:AUTH,}
+                ids=3D${ids#>CLIENT:CONNECT,}=

+                cid=3D${ids%%,*}
+                kid=3D${ids#*,}
+      =
          kid=3D${kid%%,*}
+                printf 'client-auth-nt %s %s\n'=
 "$cid" "$kid" >&"$fd"
+            fi
+        fi
+    done
+    exec {fd}=
<&-
+}
+mgmt_read "$mgmt_port" "$out/management=2Etxt" &
+reader_pid=3D$!
+=

+"$openvpn_bin" \
+    --dev null --ifconfig-noexec --server 10=2E99=2E0=
=2E0 255=2E255=2E255=2E0 \
+    --proto udp --local 127=2E0=2E0=2E1 --lport=
 "$vpn_port" \
+    --ca "$keys/ca=2Ecrt" --cert "$keys/server=2Ecrt" --key=
 "$keys/server=2Ekey" \
+    --tls-auth "$keys/ta=2Ekey" 0 --dh none \
+   =
 --management 127=2E0=2E0=2E1 "$mgmt_port" \
+    --client-connect "$connec=
t" --client-disconnect "$out/disconnect=2Esh" \
+    --script-security 2 --=
verb 3 "${server_extra[@]}" > "$out/server=2Elog" 2>&1 &
+server_pid=3D$!
+=

+sleep 0=2E5
+"$openvpn_bin" \
+    --client --dev null --ifconfig-noexec =
--nobind \
+    --remote 127=2E0=2E0=2E1 "$vpn_port" udp \
+    --ca "$keys=
/ca=2Ecrt" --cert "$keys/client=2Ecrt" --key "$keys/client=2Ekey" \
+    --=
tls-auth "$keys/ta=2Ekey" 1 --remote-cert-tls server \
+    --connect-retry=
 1 1 --connect-retry-max 1 --hand-window 5 \
+    --script-security 2 --ver=
b 3 "${client_extra[@]}" > "$out/client=2Elog" 2>&1 &
+client_pid=3D$!
+
+s=
leep 6
+if [ -n "$client_pid" ]; then
+    kill "$client_pid" 2>/dev/null |=
| true
+    wait "$client_pid" 2>/dev/null || true
+    client_pid=3D
+fi
+=
if [ -n "$server_pid" ]; then
+    kill "$server_pid" 2>/dev/null || true
+=
    wait "$server_pid" 2>/dev/null || true
+    server_pid=3D
+fi
+wait "$r=
eader_pid"
+reader_pid=3D
+
+established=3D$(grep -c '>CLIENT:ESTABLISHED' =
"$out/management=2Etxt" || true)
+management_disconnect=3D$(grep -c '>CLIEN=
T:DISCONNECT' "$out/management=2Etxt" || true)
+if [[ -f $out/disconnect-ca=
lls=2Etxt ]]; then
+    disconnect_script_calls=3D$(wc -l < "$out/disconnec=
t-calls=2Etxt" | tr -d ' ')
+else
+    disconnect_script_calls=3D0
+fi
+cli=
ent_completed=3D0
+if grep -q 'Initialization Sequence Completed' "$out/cli=
ent=2Elog"; then
+    client_completed=3D1
+fi
+server_rejected=3D0
+if gre=
p -q 'client-connect' "$out/server=2Elog" && grep -Eiq 'Failed running comm=
and|client-connect=2E*failed|client has been rejected' "$out/server=2Elog";=
 then
+    server_rejected=3D1
+fi
+printf 'established=3D%s management_dis=
connect=3D%s disconnect_script_calls=3D%s client_completed=3D%s server_reje=
cted=3D%s\n' \
+    "$established" "$management_disconnect" "$disconnect_sc=
ript_calls" "$client_completed" "$server_rejected"
diff --git a/tests/t_cli=
ent_connect_failure=2Esh b/tests/t_client_connect_failure=2Esh
new file mod=
e 100755
index 0000000=2E=2E4c77589
--- /dev/null
+++ b/tests/t_client_conn=
ect_failure=2Esh
@@ -0,0 +1,86 @@
+#!/bin/bash
+set -eu
+
+: "${top_srcdir=
=3D=2E=2E}"
+: "${top_builddir=3D=2E=2E}"
+: "${srcdir=3D=2E}"
+
+work=3Dt_=
client_connect_failure=2Ed
+rm -rf "$work"
+mkdir "$work"
+trap 'rm -rf "$w=
ork"' EXIT
+
+make -C "$top_builddir/sample/sample-plugins" client-connect/=
sample-client-connect=2Eso > "$work/plugin-build=2Elog"
+export OPENVPN_BIN=
=3D"$top_builddir/src/openvpn/openvpn"
+export SAMPLE_KEYS=3D"$top_srcdir/s=
ample/sample-keys"
+export SAMPLE_CC_SOURCE=3D"$top_srcdir/sample/sample-pl=
ugins/client-connect/sample-client-connect=2Ec"
+export SAMPLE_CC_PLUGIN=3D=
"$top_builddir/sample/sample-plugins/client-connect/sample-client-connect=
=2Eso"
+case_script=3D"$top_srcdir/tests/t_client_connect_case=2Esh"
+
+fie=
ld() {
+    printf '%s\n' "$1" | tr ' ' '\n' | sed -n "s/^$2=3D//p"
+}
+
+c=
heck() {
+    local actual
+    actual=3D$(field "$2" "$1")
+    if [[ $act=
ual !=3D "$3" ]]; then
+        printf 'FAIL %s: got %s=3D%s, expected %s; =
%s\n' "$4" "$1" "$actual" "$3" "$2" >&2
+        return 1
+    fi
+}
+
+run=
_case() {
+    local scenario=3D$1
+    local run_id=3D$2
+    local result=

+    result=3D$(bash "$case_script" "$top_builddir" "$scenario" "$work/$sc=
enario" "$run_id")
+    printf '%s %s\n' "$scenario" "$result"
+}
+
+failur=
e=3D$(run_case failure 11)
+check established "$failure" 0 immediate-failur=
e
+check disconnect_script_calls "$failure" 0 immediate-failure
+check clie=
nt_completed "$failure" 0 immediate-failure
+
+disable=3D$(run_case disable=
 12)
+check established "$disable" 0 disable-after-success
+check disconnec=
t_script_calls "$disable" 1 disable-after-success
+check client_completed "=
$disable" 0 disable-after-success
+
+success=3D$(run_case success 13)
+chec=
k established "$success" 1 normal-success
+check disconnect_script_calls "$=
success" 1 normal-success
+check client_completed "$success" 1 normal-succe=
ss
+
+v1_success=3D$(run_case plugin-v1-success 14)
+check established "$v1=
_success" 1 deferred-v1-success
+check disconnect_script_calls "$v1_success=
" 1 deferred-v1-success
+check client_completed "$v1_success" 1 deferred-v1=
-success
+
+v1_fail=3D$(run_case plugin-v1-fail 15)
+check established "$v1=
_fail" 0 deferred-v1-failure
+check disconnect_script_calls "$v1_fail" 0 de=
ferred-v1-failure
+check client_completed "$v1_fail" 0 deferred-v1-failure
=
+
+v2_success=3D$(run_case plugin-v2-success 16)
+check established "$v2_su=
ccess" 1 deferred-v2-success
+check disconnect_script_calls "$v2_success" 1=
 deferred-v2-success
+check client_completed "$v2_success" 1 deferred-v2-su=
ccess
+
+v2_fail=3D$(run_case plugin-v2-fail 17)
+check established "$v2_fa=
il" 0 deferred-v2-failure
+check disconnect_script_calls "$v2_fail" 0 defer=
red-v2-failure
+check client_completed "$v2_fail" 0 deferred-v2-failure
+
+=
auth_success=3D$(run_case mgmt-auth-success 18)
+check established "$auth_s=
uccess" 1 management-auth-success
+check management_disconnect "$auth_succe=
ss" 1 management-auth-success
+check disconnect_script_calls "$auth_success=
" 1 management-auth-success
+check client_completed "$auth_success" 1 manag=
ement-auth-success
+
+auth_fail=3D$(run_case mgmt-auth-fail 19)
+check esta=
blished "$auth_fail" 0 management-auth-failure
+check management_disconnect=
 "$auth_fail" 1 management-auth-failure
+check disconnect_script_calls "$au=
th_fail" 0 management-auth-failure
+check client_completed "$auth_fail" 0 m=
anagement-auth-failure

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2522?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: Idfefcabe657290dfafcaaeda2fe066be48d7d210
Gerrit-Change-Number: 2522
=
Gerrit-PatchSet: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-R=
eviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel=
 <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>

--DH2RWmA+Xzs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2522?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">multi: keep failed client sessions out of established state<br><b=
r>Internal client-connect handlers also set CAS_PENDING_DEFERRED_PARTIAL<br=
>when they return CC_RET_SUCCEEDED=2E A later rejection then ran the<br>cli=
ent-disconnect handlers even when no external client-connect plugin<br>or s=
cript had succeeded=2E multi_connection_established() also incremented<br>n=
_clients and emitted &gt;CLIENT:ESTABLISHED after CAS_FAILED=2E<br><br>Keep=
 the late_setup accounting from 730aacbb5 intact=2E In the common<br>succes=
s branch, set did_client_connect only for plugin v1/v2 and script<br>handle=
rs, so deferred failure does not mark a session as connected=2E<br>Clear th=
e flag after early disconnect handling to avoid a second call<br>during tea=
rdown=2E Update n_clients and emit ESTABLISHED only when the<br>final state=
 is not CAS_FAILED=2E<br><br>The new t_client_connect_failure=2Esh loopback=
 test covers immediate<br>failure, disable after script success, deferred v=
1/v2 success and<br>failure, and management client authentication=2E The or=
iginal<br>implementation fails the test; the patched implementation passes=
=2E Nine<br>scenarios were also measured three times each with matching res=
ults=2E<br>make check with --enable-werror reports PASS 22, SKIP 3, FAIL 0,=
 ERROR<br>0=2E clang-format reports no changes=2E<br><br>Change-Id: Idfefca=
be657290dfafcaaeda2fe066be48d7d210<br>Signed-off-by: Hansaem Wi &lt;hansaem=
w@gmail=2Ecom&gt;<br>Assisted-by: Kimi Code:kimi-k3=2E1-pro<br>Assisted-by:=
 Claude Code:claude-opus-5-5<br>---<br>M src/openvpn/multi=2Ec<br>M tests/M=
akefile=2Eam<br>A tests/t_client_connect_case=2Esh<br>A tests/t_client_conn=
ect_failure=2Esh<br>4 files changed, 282 insertions(+), 10 deletions(-)<br>=
<br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn=
 refs/changes/22/2522/1</pre><pre style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;"><span>diff --git a/src/openvpn/multi=2Ec b/src/op=
envpn/multi=2Ec</span><br><span>index 43916a2=2E=2Ebcc4663 100644</span><br=
><span>--- a/src/openvpn/multi=2Ec</span><br><span>+++ b/src/openvpn/multi=
=2Ec</span><br><span>@@ -2792,6 +2792,12 @@</span><br><span>               =
   * returning a result should we go to into deferred state</span><br><span=
>                  */</span><br><span>                 mi-&gt;context=2Ec2=
=2Etls_multi-&gt;multi_state =3D CAS_PENDING_DEFERRED_PARTIAL;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                if (client_conne=
ct_handlers[*cur_handler_index] =3D=3D multi_client_connect_call_plugin_v1<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    =
|| client_connect_handlers[*cur_handler_index] =3D=3D multi_client_connect_=
call_plugin_v2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
               || client_connect_handlers[*cur_handler_index] =3D=3D multi_=
client_connect_call_script)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                    mi-&gt;did_client_connect =3D true;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                }</span><br><span=
>                 break;</span><br><span> </span><br><span>             cas=
e CC_RET_SKIPPED:</span><br><span>@@ -2865,25 +2871,28 @@</span><br><span> =
    {</span><br><span>         /* run the disconnect script if we had a con=
nect script that</span><br><span>          * did not fail */</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        if (mi-&gt;context=2Ec2=2Etl=
s_multi-&gt;multi_state =3D=3D CAS_PENDING_DEFERRED_PARTIAL)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        if (mi-&gt;did_client_conn=
ect)</span><br><span>         {</span><br><span>             multi_client_d=
isconnect_script(mi);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            mi-&gt;did_client_connect =3D false;</span><br><span>        =
 }</span><br><span> </span><br><span>         mi-&gt;context=2Ec2=2Etls_mul=
ti-&gt;multi_state =3D CAS_FAILED;</span><br><span>     }</span><br><span> =
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* increment numb=
er of current authenticated clients */</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    ++m-&gt;n_clients;</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    --mi-&gt;n_clients_delta;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    if (mi-&gt;context=2Ec2=2Etls_multi-&gt;mul=
ti_state !=3D CAS_FAILED)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
++m-&gt;n_clients;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       --mi-&gt;n_clients_delta;</span><br><span> </span><br><span> #ifdef =
ENABLE_MANAGEMENT</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
if (management)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        management_con=
nection_established(management, &amp;mi-&gt;context=2Ec2=2Emda_context,</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-                         =
                 mi-&gt;context=2Ec2=2Ees);</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        if (management)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            management_connection_established(management, &amp;mi-&gt;con=
text=2Ec2=2Emda_context,</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                                              mi-&gt;context=2Ec2=2Ees=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><=
br><span> #endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span> }</span><br><span> </span><br><span> #ifdef ENABLE_ASYN=
C_PUSH</span><br><span>diff --git a/tests/Makefile=2Eam b/tests/Makefile=2E=
am</span><br><span>index 3907965=2E=2Ead254cc 100644</span><br><span>--- a/=
tests/Makefile=2Eam</span><br><span>+++ b/tests/Makefile=2Eam</span><br><sp=
an>@@ -18,7 +18,8 @@</span><br><span> SH_LOG_DRIVER =3D $(SHELL) $(top_srcd=
ir)/forked-test-driver</span><br><span> </span><br><span> if !WIN32</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-test_scripts =3D t_client=2Es=
h t_lpback=2Esh t_cltsrv=2Esh t_server_null=2Esh</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+test_scripts =3D t_client=2Esh t_lpback=2Esh t=
_cltsrv=2Esh t_server_null=2Esh \</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+	t_client_connect_failure=2Esh</span><br><span> </span><br><s=
pan> check_PROGRAMS =3D ntlm_support</span><br><span> if HAVE_SITNL</span><=
br><span>@@ -32,6 +33,8 @@</span><br><span> </span><br><span> dist_noinst_S=
CRIPTS =3D \</span><br><span> 	t_cltsrv=2Esh \</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+	t_client_connect_case=2Esh \</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+	t_client_connect_failure=2Esh \</span=
><br><span> 	t_cltsrv-down=2Esh \</span><br><span> 	t_lpback=2Esh \</span><=
br><span> 	t_net=2Esh \</span><br><span>diff --git a/tests/t_client_connect=
_case=2Esh b/tests/t_client_connect_case=2Esh</span><br><span>new file mode=
 100755</span><br><span>index 0000000=2E=2E6a8cbbf</span><br><span>--- /dev=
/null</span><br><span>+++ b/tests/t_client_connect_case=2Esh</span><br><spa=
n>@@ -0,0 +1,174 @@</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#!/bin/bash</span><br><span style=3D"color: hsl(120, 100%, 40%);">+set -eu<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+src=3D$1</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+scenario=3D$2</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+out=3D$3</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+run_id=3D$4</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
mkdir -p &quot;$out&quot;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+out=3D$(cd &quot;$out&quot; &amp;&amp; pwd)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+vpn_port=3D$((25000 + run_id * 2))</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+mgmt_port=3D$((vpn_port + 1))<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+keys=3D&quot;${SAMPL=
E_KEYS:-$src/sample/sample-keys}&quot;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+openvpn_bin=3D&quot;${OPENVPN_BIN:-$src/src/openvpn/open=
vpn}&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+plugin_so=
=3D&quot;${SAMPLE_CC_PLUGIN:-$src/sample/sample-plugins/client-connect/samp=
le-client-connect=2Eso}&quot;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+keys=3D$(cd &quot;$keys&quot; &amp;&amp; pwd)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+openvpn_bin=3D$(cd &quot;$(dirname &quo=
t;$openvpn_bin&quot;)&quot; &amp;&amp; pwd)/$(basename &quot;$openvpn_bin&q=
uot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+plugin_so=3D$(=
cd &quot;$(dirname &quot;$plugin_so&quot;)&quot; &amp;&amp; pwd)/$(basename=
 &quot;$plugin_so&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+client_pid=3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
erver_pid=3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+reader_=
pid=3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+cleanup() {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    for pid in &quot;$client_pid&quot; &=
quot;$server_pid&quot;; do</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if [ -n &quot;$pid&quot; ]; then</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            kill &quot;$pid&quot; 2&gt;/dev/nul=
l || true</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  wait &quot;$pid&quot; 2&gt;/dev/null || true</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        fi</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    done</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    if [ -n &quot;$reader_pid&quot; ]; then</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        wait &quot;$reader_pid&quot; 2&gt;/d=
ev/null || true</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
fi</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+trap cleanup EXIT</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+server_extra=3D()</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+client_extra=3D()</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+MGMT_AUTH=3D0</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+case &quot;$scenario&quot; in</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    success)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        connect=3D/bin/true</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        ;;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    failure)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        connect=3D/usr/bin/false</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        ;;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    disable)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        connect=3D&quot;$out/connect-disable=2Esh&quot;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        printf &#39;#!/bin/sh\necho di=
sable &gt; &quot;$1&quot;\nexit 0\n&#39; &gt; &quot;$connect&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        chmod +x &quot;$conn=
ect&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ;;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    plugin-v1-succe=
ss|plugin-v1-fail|plugin-v2-success|plugin-v2-fail)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        connect=3D/bin/true</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        server_extra=3D(--plugin =
&quot;$plugin_so&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        if [[ $scenario =3D=3D plugin-v1-* ]]; then</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            server_extra+=3D(--setenv U=
V_WANT_CC_ASYNC 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           if [[ $scenario =3D=3D *-fail ]]; then</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                server_extra+=3D(--setenv UV_=
WANT_CC_FAIL 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        fi</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        e=
lse</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if [=
[ $scenario =3D=3D plugin-v2-fail ]]; then</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                sed &#39;/OPENVPN_PLUGIN_MASK(OPENVP=
N_PLUGIN_CLIENT_CONNECT)$/d&#39; \</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                    &quot;${SAMPLE_CC_SOURCE:-$src/sample/sa=
mple-plugins/client-connect/sample-client-connect=2Ec}&quot; &gt; &quot;$ou=
t/sample-v2-only=2Ec&quot;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                ${CC:-cc} $(pkg-config --cflags openssl) -I&quot;$sr=
c&quot; -I&quot;$src/include&quot; -fPIC -shared \</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                    -o &quot;$out/sample-v2-=
only=2Eso&quot; &quot;$out/sample-v2-only=2Ec&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                plugin_so=3D&quot;$out/sa=
mple-v2-only=2Eso&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                server_extra=3D(--plugin &quot;$plugin_so&quot;)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            fi</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            server_extra+=3D(--=
setenv UV_WANT_CC2_ASYNC 1)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            if [[ $scenario =3D=3D *-fail ]]; then</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                server_extra+=3D(--s=
etenv UV_WANT_CC2_FAIL 1)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            fi</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        fi</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    mgmt-auth-suc=
cess|mgmt-auth-fail)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        connect=3D/bin/true</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        MGMT_AUTH=3D1</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        server_extra=3D(--management-client-auth --plugin &quot;=
$plugin_so&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if [[ $scenario =3D=3D *-fail ]]; then</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            server_extra+=3D(--setenv UV_WANT_CC_A=
SYNC 1 --setenv UV_WANT_CC_FAIL 1)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        fi</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        printf &#39;foo\nbar\n&#39; &gt; &quot;$out/auth=2Etxt&quot;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        client_extra=
=3D(--auth-user-pass &quot;$out/auth=2Etxt&quot;)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        ;;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    *)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        exit 64</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        ;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+esac<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+export MGMT_AUTH</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+printf &#39;#!/bin/sh\necho &quot;$script=
_type&quot; &gt;&gt; &quot;%s/disconnect-calls=2Etxt&quot;\n&#39; &quot;$ou=
t&quot; &gt; &quot;$out/disconnect=2Esh&quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+chmod +x &quot;$out/disconnect=2Esh&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+mgmt_read() {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    local port=3D$1</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    local output=3D$2</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    local fd line</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    local deadline=3D$((SECONDS + 8))</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    while ((SECONDS &lt; deadline)=
); do</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if exe=
c {fd}&lt;&gt;&quot;/dev/tcp/127=2E0=2E0=2E1/$port&quot;; then</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            break</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        fi</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        sleep 0=2E1</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    done</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    if [[ -z ${fd:-} ]]; then</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return 1</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    fi</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    while ((SECONDS &lt; deadline)); do</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        if IFS=3D read -r -t 0=2E5 li=
ne &lt;&amp;&quot;$fd&quot;; then</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            printf &#39;%s\n&#39; &quot;$line&quot; &gt;&gt; =
&quot;$output&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            if [[ $MGMT_AUTH =3D=3D 1 &amp;&amp; ( $line =3D=3D &#39;&gt;CL=
IENT:AUTH,&#39;* || $line =3D=3D &#39;&gt;CLIENT:CONNECT,&#39;* ) ]]; then<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                ids=
=3D${line#&gt;CLIENT:AUTH,}</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                ids=3D${ids#&gt;CLIENT:CONNECT,}</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                cid=3D${ids%%,*}</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                kid=3D${i=
ds#*,}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
   kid=3D${kid%%,*}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                printf &#39;client-auth-nt %s %s\n&#39; &quot;$cid&quot; &q=
uot;$kid&quot; &gt;&amp;&quot;$fd&quot;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            fi</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        fi</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    done</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    e=
xec {fd}&lt;&amp;-</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+mgmt_read &quot;$mg=
mt_port&quot; &quot;$out/management=2Etxt&quot; &amp;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+reader_pid=3D$!</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+&quot;$openvpn_bin&quot; \</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    --dev null --ifconfig-noexec --server 10=2E99=2E0=2E0=
 255=2E255=2E255=2E0 \</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    --proto udp --local 127=2E0=2E0=2E1 --lport &quot;$vpn_port&quot; \<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    --ca &quot;$keys=
/ca=2Ecrt&quot; --cert &quot;$keys/server=2Ecrt&quot; --key &quot;$keys/ser=
ver=2Ekey&quot; \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  --tls-auth &quot;$keys/ta=2Ekey&quot; 0 --dh none \</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    --management 127=2E0=2E0=2E1 &quot;$m=
gmt_port&quot; \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 --client-connect &quot;$connect&quot; --client-disconnect &quot;$out/disco=
nnect=2Esh&quot; \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   --script-security 2 --verb 3 &quot;${server_extra[@]}&quot; &gt; &quot;$=
out/server=2Elog&quot; 2&gt;&amp;1 &amp;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+server_pid=3D$!</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sl=
eep 0=2E5</span><br><span style=3D"color: hsl(120, 100%, 40%);">+&quot;$ope=
nvpn_bin&quot; \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 --client --dev null --ifconfig-noexec --nobind \</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    --remote 127=2E0=2E0=2E1 &quot;$vpn_port&=
quot; udp \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    --ca=
 &quot;$keys/ca=2Ecrt&quot; --cert &quot;$keys/client=2Ecrt&quot; --key &qu=
ot;$keys/client=2Ekey&quot; \</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    --tls-auth &quot;$keys/ta=2Ekey&quot; 1 --remote-cert-tls ser=
ver \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    --connect-=
retry 1 1 --connect-retry-max 1 --hand-window 5 \</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    --script-security 2 --verb 3 &quot;${clie=
nt_extra[@]}&quot; &gt; &quot;$out/client=2Elog&quot; 2&gt;&amp;1 &amp;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+client_pid=3D$!</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+sleep 6</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+if [ -n &quot;$client_pid&quot; ]; then</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    kill &quot;$client_pid&quot; 2&gt;=
/dev/null || true</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  wait &quot;$client_pid&quot; 2&gt;/dev/null || true</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    client_pid=3D</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+fi</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+if [ -n &quot;$server_pid&quot; ]; then</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    kill &quot;$server_pid&quot; 2&gt;=
/dev/null || true</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  wait &quot;$server_pid&quot; 2&gt;/dev/null || true</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    server_pid=3D</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+fi</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+wait &quot;$reader_pid&quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+reader_pid=3D</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+established=3D$(grep -c &#39;&gt;CLIENT:ESTABLISHED&#39; &quot;$out/manage=
ment=2Etxt&quot; || true)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+management_disconnect=3D$(grep -c &#39;&gt;CLIENT:DISCONNECT&#39; &qu=
ot;$out/management=2Etxt&quot; || true)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+if [[ -f $out/disconnect-calls=2Etxt ]]; then</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    disconnect_script_calls=
=3D$(wc -l &lt; &quot;$out/disconnect-calls=2Etxt&quot; | tr -d &#39; &#39;=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+else</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    disconnect_script_calls=3D0</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+fi</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+client_completed=3D0</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+if grep -q &#39;Initialization Sequen=
ce Completed&#39; &quot;$out/client=2Elog&quot;; then</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    client_completed=3D1</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+fi</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+server_rejected=3D0</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+if grep -q &#39;client-connect&#39; &quot;$out/server=
=2Elog&quot; &amp;&amp; grep -Eiq &#39;Failed running command|client-connec=
t=2E*failed|client has been rejected&#39; &quot;$out/server=2Elog&quot;; th=
en</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    server_reject=
ed=3D1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+fi</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+printf &#39;established=3D%s m=
anagement_disconnect=3D%s disconnect_script_calls=3D%s client_completed=3D%=
s server_rejected=3D%s\n&#39; \</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    &quot;$established&quot; &quot;$management_disconnect&quot;=
 &quot;$disconnect_script_calls&quot; &quot;$client_completed&quot; &quot;$=
server_rejected&quot;</span><br><span>diff --git a/tests/t_client_connect_f=
ailure=2Esh b/tests/t_client_connect_failure=2Esh</span><br><span>new file =
mode 100755</span><br><span>index 0000000=2E=2E4c77589</span><br><span>--- =
/dev/null</span><br><span>+++ b/tests/t_client_connect_failure=2Esh</span><=
br><span>@@ -0,0 +1,86 @@</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#!/bin/bash</span><br><span style=3D"color: hsl(120, 100%, 40%);">+se=
t -eu</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+: &quot;${top_srcdir=3D=2E=2E}&qu=
ot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+: &quot;${top_bu=
ilddir=3D=2E=2E}&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+: &quot;${srcdir=3D=2E}&quot;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+work=
=3Dt_client_connect_failure=2Ed</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+rm -rf &quot;$work&quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+mkdir &quot;$work&quot;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+trap &#39;rm -rf &quot;$work&quot;&#39; EXIT</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+make -C &quot;$top_builddir/sample/sample-plugin=
s&quot; client-connect/sample-client-connect=2Eso &gt; &quot;$work/plugin-b=
uild=2Elog&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+exp=
ort OPENVPN_BIN=3D&quot;$top_builddir/src/openvpn/openvpn&quot;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+export SAMPLE_KEYS=3D&quot;$top=
_srcdir/sample/sample-keys&quot;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+export SAMPLE_CC_SOURCE=3D&quot;$top_srcdir/sample/sample-plug=
ins/client-connect/sample-client-connect=2Ec&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+export SAMPLE_CC_PLUGIN=3D&quot;$top_builddi=
r/sample/sample-plugins/client-connect/sample-client-connect=2Eso&quot;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+case_script=3D&quot;$to=
p_srcdir/tests/t_client_connect_case=2Esh&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+field() {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   printf &#39;%s\n&#39; &quot;$1&quot; | tr &#39; &#39; &#39;\n&#39; | sed=
 -n &quot;s/^$2=3D//p&quot;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+check() {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    local actual</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    actual=3D$(field &quot;$2&quot; &quot=
;$1&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if [[=
 $actual !=3D &quot;$3&quot; ]]; then</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        printf &#39;FAIL %s: got %s=3D%s, expected %s; %s=
\n&#39; &quot;$4&quot; &quot;$1&quot; &quot;$actual&quot; &quot;$3&quot; &q=
uot;$2&quot; &gt;&amp;2</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        return 1</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    fi</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+run_case() {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    local scenario=3D$1</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    local run_id=3D$2</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    local result</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    result=3D$(bash &quot;$case_script&quot; &quot;$t=
op_builddir&quot; &quot;$scenario&quot; &quot;$work/$scenario&quot; &quot;$=
run_id&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pr=
intf &#39;%s %s\n&#39; &quot;$scenario&quot; &quot;$result&quot;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+failure=3D$(run_case failure 11)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+check established &quot;$failure&quot; 0 immediate-fai=
lure</span><br><span style=3D"color: hsl(120, 100%, 40%);">+check disconnec=
t_script_calls &quot;$failure&quot; 0 immediate-failure</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+check client_completed &quot;$failure&q=
uot; 0 immediate-failure</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+disable=3D$(ru=
n_case disable 12)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+c=
heck established &quot;$disable&quot; 0 disable-after-success</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+check disconnect_script_calls &qu=
ot;$disable&quot; 1 disable-after-success</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+check client_completed &quot;$disable&quot; 0 disable=
-after-success</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+success=3D$(run_case suc=
cess 13)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+check estab=
lished &quot;$success&quot; 1 normal-success</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+check disconnect_script_calls &quot;$success&quot;=
 1 normal-success</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ch=
eck client_completed &quot;$success&quot; 1 normal-success</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+v1_success=3D$(run_case plugin-v1-success 14)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+check established &quot;$v1_s=
uccess&quot; 1 deferred-v1-success</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+check disconnect_script_calls &quot;$v1_success&quot; 1 defe=
rred-v1-success</span><br><span style=3D"color: hsl(120, 100%, 40%);">+chec=
k client_completed &quot;$v1_success&quot; 1 deferred-v1-success</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+v1_fail=3D$(run_case plugin-v1-fail 15)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+check established &quot;$v1_f=
ail&quot; 0 deferred-v1-failure</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+check disconnect_script_calls &quot;$v1_fail&quot; 0 deferred-v=
1-failure</span><br><span style=3D"color: hsl(120, 100%, 40%);">+check clie=
nt_completed &quot;$v1_fail&quot; 0 deferred-v1-failure</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+v2_success=3D$(run_case plugin-v2-success 16)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+check established &quot;$v2_succ=
ess&quot; 1 deferred-v2-success</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+check disconnect_script_calls &quot;$v2_success&quot; 1 deferre=
d-v2-success</span><br><span style=3D"color: hsl(120, 100%, 40%);">+check c=
lient_completed &quot;$v2_success&quot; 1 deferred-v2-success</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+v2_fail=3D$(run_case plugin-v2-fail 17)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+check established &quot;$v2_fail=
&quot; 0 deferred-v2-failure</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+check disconnect_script_calls &quot;$v2_fail&quot; 0 deferred-v2-f=
ailure</span><br><span style=3D"color: hsl(120, 100%, 40%);">+check client_=
completed &quot;$v2_fail&quot; 0 deferred-v2-failure</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+auth_success=3D$(run_case mgmt-auth-success 18)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+check established &quot;$auth_su=
ccess&quot; 1 management-auth-success</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+check management_disconnect &quot;$auth_success&quot; 1 m=
anagement-auth-success</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+check disconnect_script_calls &quot;$auth_success&quot; 1 management-aut=
h-success</span><br><span style=3D"color: hsl(120, 100%, 40%);">+check clie=
nt_completed &quot;$auth_success&quot; 1 management-auth-success</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+auth_fail=3D$(run_case mgmt-auth-fail 19)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+check established &quot;$au=
th_fail&quot; 0 management-auth-failure</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+check management_disconnect &quot;$auth_fail&quot; 1 ma=
nagement-auth-failure</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+check disconnect_script_calls &quot;$auth_fail&quot; 0 management-auth-fa=
ilure</span><br><span style=3D"color: hsl(120, 100%, 40%);">+check client_c=
ompleted &quot;$auth_fail&quot; 0 management-auth-failure</span><br></pre><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2522=
?usp=3Demail">change 2522</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2522?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchang=
e </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div s=
tyle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:n=
one"> Gerrit-Change-Id: Idfefcabe657290dfafcaaeda2fe066be48d7d210 </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Number: 2522 </div>
<div style=3D"=
display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerri=
t-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-de=
vel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerri=
t-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body=
></html>
--DH2RWmA+Xzs=--


--===============0081364266304437556==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0081364266304437556==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0081364266304437556==--

