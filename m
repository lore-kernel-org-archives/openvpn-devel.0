Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D9F606A31F
	for <openvpn-devel@archiver.kernel.org>; Fri,  1 Jan 2027 03:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=R5x/zz52;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=F9V6yn7B;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=md791YbV;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LWiIcb18
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=UAVCG5wIRr/7ZhewTw9ndHF00h/mQfWGWi9VkxK0sgs=; b=R5x/zz52KHKJcvJ2QVXyZUlfth
	qbCnCezIprDy42uWHMmZs8tQ4dGb76YrP8LgZ3/b27HxO5noocT8hpPe28krlpAtCZttPmI9d63UG
	qetjIBz4hGSxdQfJxbQR3Z+wwmL4H8cKgjXpQyRxIaYx50f2g7XWiJslAu3q7fDhZgjY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjTex-00000000540-2em0;
	Fri, 01 Jan 2027 03:50:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjTew-0000000053t-0Mk3
 for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 03:50:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IzSAKaUBSj74pM9hcLlET9Tiz5lvjjgCFzCCr/sx3c8=; b=F9V6yn7BSI4sMpWL+nKeO40dgB
 SHEovNXBILdMZgv6iV8ndersBYX1TjjQgw9HSQ/DFNLYemAdVeiLkap1Dal5iTdPvkGELDMwXST9Q
 fYs1rOZb8mO+rx8JL2YYxaYL0fg4V+qmFPoXKLloZMxrG4CIrw4KYw4ZF6cAG5NWpZHE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IzSAKaUBSj74pM9hcLlET9Tiz5lvjjgCFzCCr/sx3c8=; b=md791YbVW04VZdUMQ3c1c047Yk
 a3uEfILH/bRvx8s848/CjcUx04ASczilZdLXwtYYh2kQipqQ/rV9UGGvoJBrno6UQlR8CCNcyXAOF
 wqJKdmLI29lGYRgovyU/cxLE6Ww1ILhfhHY3jHHghY7sFL644W3mmP67MCNNmLwTuc9s=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjTet-000000001mh-40YB for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 03:50:30 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4f15bc78cabso3621756f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 31 Dec 2026 19:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798775421; x=1799380221; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IzSAKaUBSj74pM9hcLlET9Tiz5lvjjgCFzCCr/sx3c8=;
 b=LWiIcb18YA/m/pbQ2iBJM/cYrshXydLf8ddxrnUE+ila3mq5IigGUXTC+VhRCv92jh
 cgLfVFEn1FQQfTrm4em/Mkw33Q3ZNwdZI62O8rd23XMBhYJv/oK1UMAJ6pySdd1/c7Pp
 j83N54+ao+YgCMQgBi9DD9M348kJ297hTD/ACONrTOP82Eyqxs7X3182l32EjO+TYSJv
 Pbaksk3/d1mT6p4RIB0tkUCzZKRggYOztMT+b2ITP5XdQSLyf0LwEXGjaPCzutXfxUE0
 smronVqvvMXmmp6CYDnZbZKbNLKfGPN30wJGUreAF2ZTW85fC+eqkJoPwZ41dr59IuXM
 dDEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798775421; x=1799380221;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IzSAKaUBSj74pM9hcLlET9Tiz5lvjjgCFzCCr/sx3c8=;
 b=UvD18GwuZoHWjhp3NW3/9KokqW4lIn+8hVHqoBsao80XK5++tOt9UHHtc+h1we8NQp
 mJUS0w2jo11h/76LS8/8rMXpd2w9kLFsNEzzDAsa4rbta2bszw1QK8Xm1kIPx10yHUH+
 fgTMl8wzZxFZ1oRYnQjNEZbnc+RO3BUvhFckVH/gqMMCrO7dH1owYOr/6ankwh6uhQXW
 AMGdq/tSK8BJxX9zvdPya2TlFyYiYu7/rBvSi0cXtZBT4hQQtP2AQN+YA4eJAUEZH8gl
 J17/Byd/E+KpdjqfkuoSKpSsIUVH9lrfFqo9yeq/qg4OOWbB0wVo4H1OxAbpEkNHcERQ
 NSqA==
X-Gm-Message-State: AB4q+uHhF90QnuDdBEvckIfPNXIhTsZdpkowedYbK7kiVXiU7S9ZPzEB
 23due4HREBzJ0EYN7Uwwr6HvqJkVsqf1Rmt9UZqE8MCBm3icoRZ4/lBu4uNL3FQgfwqdGXYRV46
 kWJ8vi4UhxHYztmrNPcxsiCqJSBL9noaMgX2/gCfab5IjBOhXY9iuaQJF9upk4anAhZEp6A87wj
 jNBmtOBQ==
X-Gm-Gg: AZFdTZf58hIrnspCsS2RVl8073KRsMZBtbbFKWwdCLYIpzyaNn1Rokag/0N33rFEGz9
 HqepLxplHgrzaLkCA2F4wRNOqlVhQDlQkdWNdvqgM2j/kWuHXhrFy99JT/rDKcjy8iH78E2Dgp3
 EfvoE50zpFBwP4gCCGRb4ABzSK6pcgk3yKumyryDx4FyEjcRWbhW+SqhZ49NvK4f3YdgmOQNpd9
 wyvm1y7/4o24dtcscEgA0h8A/i5hbywKJ6Fv7fdkWQ7N4s8G3sy3+u6tgLTumlOSkIJG8hd//F8
 UNRk/ZwnCco+UrdxwLQR69Z0XwGCF5zKLd/iuM+SbVmmMmak1eVDLz8v7CUUuEAtSWuzqKr5yE0
 FbOc2RBRqmB+QnWdEkYw0ffD5kvgJBslrhep4zd8M8Hb5TiRfGC9IH/WAwCElU9Ey326C3mLKYe
 cPjgANFaAvyTpiStAUhwrWKCjNhd7xdImY3jaGYRR8wUrZbRZwsXM3yWehaRs7caiHpAC5TLqJh
 Z2Mh9h6kJBa/vqdrVlj6tGPa9UBxgK8XnZ/2qUNbM0DzRlY1MAfBRk8coXOsDqSquY3CBjmd1U7
 1oPezRuZ0MWryKqft9oGrKZkfd2Z9UV3DQbGTxR5Z7Twxko4orgbT7upVU9dbCVy45uYuVWTbsr
 OQr4gy2BUR/me6r96LLtOP2BXhQLZNRavHYXI2H5CFoXGNNSuklipMAH//ws5A77N/H0e2O57f9
 cPUVZr/1WPfKyTfYpbunsO/KyHMN4IlxzlecO+hg==
X-Received: by 2002:a05:6000:454e:b0:4f1:5911:a30 with SMTP id
 ffacd0b85a97d-4f17854fa13mr8335495f8f.31.1798775421236; 
 Thu, 31 Dec 2026 19:50:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1cceeb6sm78442967f8f.49.2026.12.31.19.50.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 19:50:20 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 1 Jan 2027 03:50:20 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I5303ae20ba0e36f001baa1e294673856343c9e38
X-Gerrit-Change-Number: 2521
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2521?usp=email>
X-Gerrit-Commit: 8087b249ef78bdec58d3f8fc1dafcc8961c084f3
References: <gerrit.1798775419000.I5303ae20ba0e36f001baa1e294673856343c9e38@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Nzc1NDE5MDAwLkk1MzAzYWUyMGJhMGUzNmYwMDFiYWExZTI5NDY3Mzg1NjM0M2M5ZTM4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f190e73a3c2859159e7718086cba99edc4db51ab-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjTet-000000001mh-40YB
Subject: [Openvpn-devel] [L] Change in openvpn[master]: PUSH_UPDATE: reset
 option state after each message sequence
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
Content-Type: multipart/mixed; boundary="===============4631659419051053723=="
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4631659419051053723==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="7+JRakQx45U="; charset=UTF-8

--7+JRakQx45U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2521?usp=3Demail

to review the following change=2E
=


Change subject: PUSH_UPDATE: reset option state after each message sequen=
ce
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

PUSH_UPDAT=
E: reset option state after each message sequence

Commit 309c2332c ("PUSH_=
UPDATE: fix option reset logic in continuation
messages") made push_option_=
types_found accumulate across continuation
messages, but left it set after =
PUSH_REPLY, completed PUSH_UPDATE, and
errors=2E As a result, an update who=
se routes were disabled by
route-nopull or pull-filter ignore could still c=
all do_update() using
option bits from the initial PUSH_REPLY, reopening TU=
N unnecessarily=2E
push_continuation could likewise remain 2 so a later sta=
ndalone update
was treated as another continuation=2E

Reset push_continuat=
ion before parsing each message=2E Once a message
sequence ends in PUSH_REP=
LY, PUSH_UPDATE, or an error, clear both pieces
of state; retain them only =
while waiting for a continuation=2E

The extended push_update_msg test pass=
es 29/29 on each of 3 runs with
this change=2E Reverting only push=2Ec prod=
uces the same 4 failures on each
of 3 runs=2E make check reports PASS 21, S=
KIP 3, FAIL 0 before and after
the change and with --enable-werror=2E clang=
-format reports no changes=2E

Change-Id: I5303ae20ba0e36f001baa1e294673856=
343c9e38
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
Assisted-by: Kimi=
 Code:kimi-k3=2E1-pro
Assisted-by: Claude Code:claude-opus-5-5
---
M src/op=
envpn/push=2Ec
M tests/unit_tests/openvpn/Makefile=2Eam
M tests/unit_tests/=
openvpn/mock_push_dependencies=2Ec
M tests/unit_tests/openvpn/test_push_upd=
ate_msg=2Ec
4 files changed, 240 insertions(+), 26 deletions(-)



  git pu=
ll ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/21/2521/1

diff =
--git a/src/openvpn/push=2Ec b/src/openvpn/push=2Ec
index 99cf4e0=2E=2E072a=
77c 100644
--- a/src/openvpn/push=2Ec
+++ b/src/openvpn/push=2Ec
@@ -569,6 =
+569,7 @@
     msg(D_PUSH, "PUSH: Received control message: '%s'",
        =
 sanitize_control_message(CBSTR(buffer), &gc));
 
+    c->options=2Epush_co=
ntinuation =3D 0;
     int status =3D process_incoming_push_msg(c, buffer, =
c->options=2Epull, pull_permission_mask(c),
                               =
             &option_types_found);
 
@@ -623,6 +624,11 @@
 error:
     regi=
ster_signal(c->sig, SIGUSR1, "process-push-msg-failed");
 cleanup:
+    if =
(status !=3D PUSH_MSG_CONTINUATION)
+    {
+        c->options=2Epush_optio=
n_types_found =3D 0;
+        c->options=2Epush_continuation =3D 0;
+    }
=
     gc_free(&gc);
 }
 
diff --git a/tests/unit_tests/openvpn/Makefile=2Eam=
 b/tests/unit_tests/openvpn/Makefile=2Eam
index de498d2=2E=2E12ef3cb 100644=

--- a/tests/unit_tests/openvpn/Makefile=2Eam
+++ b/tests/unit_tests/openvp=
n/Makefile=2Eam
@@ -424,10 +424,12 @@
 push_update_msg_testdriver_CFLAGS =
=3D -I$(top_srcdir)/src/openvpn \
 	-I$(top_srcdir)/src/compat \
 	-I$(top_=
srcdir)/tests/unit_tests/openvpn \
+	-ffunction-sections -fdata-sections \
=
 	@TEST_CFLAGS@
 
 push_update_msg_testdriver_LDFLAGS =3D \
 	@TEST_LDFLAGS=
@ \
+	-Wl,--gc-sections \
 	-L$(top_srcdir)/src/openvpn
 
 push_update_msg_=
testdriver_SOURCES =3D test_push_update_msg=2Ec \
diff --git a/tests/unit_t=
ests/openvpn/mock_push_dependencies=2Ec b/tests/unit_tests/openvpn/mock_pus=
h_dependencies=2Ec
index f083f89=2E=2E8dcc278 100644
--- a/tests/unit_tests=
/openvpn/mock_push_dependencies=2Ec
+++ b/tests/unit_tests/openvpn/mock_pus=
h_dependencies=2Ec
@@ -30,6 +30,7 @@
 
 #include "error=2Eh"
 #include "opt=
ions=2Eh"
+#include "openvpn=2Eh"
 
 void
 throw_signal_soft(const int sign=
um, const char *signal_text)
@@ -43,8 +44,11 @@
     uint64_t flags =3D OPT=
_P_UP | OPT_P_ROUTE_EXTRAS | OPT_P_SOCKBUF | OPT_P_SOCKFLAGS
              =
        | OPT_P_SETENV | OPT_P_SHAPER | OPT_P_TIMER | OPT_P_COMP | OPT_P_PE=
RSIST
                      | OPT_P_MESSAGES | OPT_P_EXPLICIT_NOTIFY | OPT_=
P_ECHO | OPT_P_PULL_MODE
-                     | OPT_P_PEER_ID | OPT_P_NCP =
| OPT_P_PUSH_MTU | OPT_P_ROUTE | OPT_P_DHCPDNS
-                     | OPT_=
P_ACC;
+                     | OPT_P_PEER_ID | OPT_P_NCP | OPT_P_PUSH_MTU |=
 OPT_P_ACC;
+    if (!c->options=2Eroute_nopull)
+    {
+        flags |=3D=
 OPT_P_ROUTE | OPT_P_DHCPDNS;
+    }
     return flags;
 }
 
diff --git a/t=
ests/unit_tests/openvpn/test_push_update_msg=2Ec b/tests/unit_tests/openvpn=
/test_push_update_msg=2Ec
index 08e007d=2E=2E36823b0 100644
--- a/tests/uni=
t_tests/openvpn/test_push_update_msg=2Ec
+++ b/tests/unit_tests/openvpn/tes=
t_push_update_msg=2Ec
@@ -11,6 +11,7 @@
 #include "multi=2Eh"
 
 #include "=
push_util=2Ec"
+#include "=2E=2E/=2E=2E/=2E=2E/src/openvpn/push=2Ec"
 
 /*
=
  * Counters to track route accumulation across continuation messages=2E
@@=
 -63,9 +64,25 @@
             }
         }
 
-        /* Simulate route han=
dling from update_option() in options=2Ec */
-        if (strncmp(&line[i],=
 "route ", 6) =3D=3D 0)
+        if (!line[i])
         {
+            cont=
inue;
+        }
+        /* Simulate the relevant permission and option ha=
ndling from options=2Ec=2E */
+        if (!strncmp(&line[i], "keepalive ",=
 10))
+        {
+            if (permission_mask & OPT_P_TIMER)
+         =
   {
+                *option_types_found |=3D OPT_P_TIMER;
+            }
=
+        }
+        else if (strncmp(&line[i], "route ", 6) =3D=3D 0)
+    =
    {
+            if (!(permission_mask & OPT_P_ROUTE))
+            {
+  =
              continue;
+            }
+            *option_types_found |=
=3D OPT_P_ROUTE;
             if (!(options->push_update_options_found & OP=
T_P_U_ROUTE))
             {
                 /* First route in entire PUSH=
_UPDATE sequence - reset routes once */
@@ -77,39 +94,132 @@
         /* Si=
mulate add_option() push-continuation logic */
         else if (!strcmp(&l=
ine[i], "push-continuation 2"))
         {
+            *option_types_found=
 |=3D OPT_P_PULL_MODE;
             options->push_continuation =3D 2;
     =
    }
         else if (!strcmp(&line[i], "push-continuation 1"))
         =
{
+            *option_types_found |=3D OPT_P_PULL_MODE;
             optio=
ns->push_continuation =3D 1;
         }
     }
     return true;
 }
 
-int
=
-process_incoming_push_msg(struct context *c, const struct buffer *buffer,
=
-                          bool honor_received_options, uint64_t permission=
_mask,
-                          uint64_t *option_types_found)
-{
-    str=
uct buffer buf =3D *buffer;
+static int do_up_count =3D 0;
+static int do_u=
pdate_count =3D 0;
 
-    if (buf_string_compare_advance(&buf, "PUSH_REQUES=
T"))
-    {
-        return PUSH_MSG_REQUEST;
-    }
-    else if (honor_re=
ceived_options && buf_string_compare_advance(&buf, push_reply_cmd))
-    {
=
-        return PUSH_MSG_REPLY;
-    }
-    else if (honor_received_options=
 && buf_string_compare_advance(&buf, push_update_cmd))
-    {
-        retu=
rn process_push_update(c, &c->options, permission_mask, option_types_found,=
 &buf, false);
-    }
-    else
-    {
-        return PUSH_MSG_ERROR;
-   =
 }
+bool
+schedule_exit(struct context *c)
+{
+    return true;
+}
+
+bool
=
+send_control_channel_string_dowork(struct tls_session *session, const char=
 *str, msglvl_t msglevel)
+{
+    return true;
+}
+
+void
+reschedule_multi=
_process(struct context *c)
+{
+}
+
+int
+openvpn_base64_encode(const void =
*data, int size, char **str)
+{
+    return 0;
+}
+
+enum tls_auth_status
+=
tls_authentication_status(struct tls_multi *multi)
+{
+    return TLS_AUTHE=
NTICATION_FAILED;
+}
+
+const char *
+print_in_addr_t(in_addr_t addr, unsig=
ned int flags, struct gc_arena *gc)
+{
+    return "";
+}
+
+const char *
+=
print_in6_addr(struct in6_addr addr6, unsigned int flags, struct gc_arena *=
gc)
+{
+    return "";
+}
+
+bool
+tls_peer_supports_ncp(const char *peer_i=
nfo)
+{
+    return false;
+}
+
+const char *
+sanitize_control_message(con=
st char *src, struct gc_arena *gc)
+{
+    return src;
+}
+
+bool
+do_up(st=
ruct context *c, bool pulled_options, uint64_t option_types_found)
+{
+    =
do_up_count++;
+    return true;
+}
+
+bool
+do_update(struct context *c, u=
int64_t option_types_found)
+{
+    do_update_count++;
+    return true;
+}=

+
+void
+register_signal(struct signal_info *si, int sig, const char *text=
)
+{
+}
+
+md_ctx_t *
+md_ctx_new(void)
+{
+    return (md_ctx_t *)calloc(1=
, 1);
+}
+
+void
+md_ctx_free(md_ctx_t *ctx)
+{
+    free(ctx);
+}
+
+void
=
+md_ctx_init(md_ctx_t *ctx, const char *mdname)
+{
+}
+
+void
+md_ctx_clean=
up(md_ctx_t *ctx)
+{
+}
+
+void
+md_ctx_update(md_ctx_t *ctx, const uint8_t=
 *src, size_t src_len)
+{
+}
+
+void
+md_ctx_final(md_ctx_t *ctx, uint8_t *=
dst)
+{
+}
+
+static void
+receive_push_message(struct context *c, const ch=
ar *msg)
+{
+    struct buffer buf =3D alloc_buf(256);
+    buf_write(&buf,=
 msg, strlen(msg));
+    incoming_push_message(c, &buf);
+    free_buf(&buf=
);
 }
 
 const char *
@@ -340,6 +450,88 @@
     assert_int_equal(route_rese=
t_count, 1);
 }
 
+static void
+test_incoming_push_update_applies_option(vo=
id **state)
+{
+    struct context *c =3D *state;
+    do_up_count =3D 0;
+=
    do_update_count =3D 0;
+
+    receive_push_message(c, "PUSH_REPLY,keepa=
live 10 60");
+    receive_push_message(c, "PUSH_UPDATE,route 10=2E99=2E0=
=2E0 255=2E255=2E0=2E0");
+
+    assert_int_equal(do_up_count, 1);
+    ass=
ert_int_equal(do_update_count, 1);
+}
+
+static void
+test_incoming_push_up=
date_route_nopull_skips_reopen(void **state)
+{
+    struct context *c =3D =
*state;
+    c->options=2Eroute_nopull =3D true;
+    do_up_count =3D 0;
+ =
   do_update_count =3D 0;
+
+    receive_push_message(c, "PUSH_REPLY,keepal=
ive 10 60");
+    receive_push_message(c, "PUSH_UPDATE,route 10=2E99=2E0=2E=
0 255=2E255=2E0=2E0");
+
+    assert_int_equal(do_up_count, 1);
+    assert=
_int_equal(do_update_count, 0);
+    assert_int_equal(c->options=2Epush_opt=
ion_types_found, 0);
+}
+
+static void
+test_incoming_push_update_pull_filt=
er_skips_reopen(void **state)
+{
+    struct context *c =3D *state;
+    st=
ruct pull_filter filter =3D {
+        =2Etype =3D PUF_TYPE_IGNORE,
+      =
  =2Esize =3D 5,
+        =2Epattern =3D "route",
+    };
+    struct pull_=
filter_list filters =3D {
+        =2Ehead =3D &filter,
+        =2Etail =
=3D &filter,
+    };
+    c->options=2Epull_filter_list =3D &filters;
+    =
do_up_count =3D 0;
+    do_update_count =3D 0;
+
+    receive_push_message(=
c, "PUSH_REPLY,keepalive 10 60");
+    receive_push_message(c, "PUSH_UPDATE=
,route 10=2E99=2E0=2E0 255=2E255=2E0=2E0");
+
+    assert_int_equal(do_up_c=
ount, 1);
+    assert_int_equal(do_update_count, 0);
+    assert_int_equal(=
c->options=2Epush_option_types_found, 0);
+}
+
+static void
+test_incoming_=
push_update_after_error_starts_fresh(void **state)
+{
+    struct context *=
c =3D *state;
+    do_update_count =3D 0;
+
+    receive_push_message(c, "P=
USH_UPDATE,route 10=2E1=2E0=2E0 255=2E255=2E0=2E0,push-continuation 2");
+ =
   receive_push_message(c, "PUSH_UPDATEerr,route 10=2E2=2E0=2E0 255=2E255=
=2E0=2E0");
+    receive_push_message(c, "PUSH_UPDATE,route 10=2E3=2E0=2E0 =
255=2E255=2E0=2E0");
+
+    assert_int_equal(do_update_count, 1);
+    asse=
rt_int_equal(c->options=2Epush_continuation, 0);
+}
+
+static void
+test_in=
coming_push_update_after_continuation_accepts_final(void **state)
+{
+    s=
truct context *c =3D *state;
+    do_update_count =3D 0;
+
+    receive_pus=
h_message(c, "PUSH_UPDATE,route 10=2E1=2E0=2E0 255=2E255=2E0=2E0,push-conti=
nuation 2");
+    receive_push_message(c, "PUSH_UPDATE,route 10=2E3=2E0=2E0=
 255=2E255=2E0=2E0");
+
+    assert_int_equal(do_update_count, 1);
+    ass=
ert_int_equal(c->options=2Epush_continuation, 0);
+}
+
 #ifdef ENABLE_MANAG=
EMENT
 char *r0[] =3D {
     "PUSH_UPDATE,redirect-gateway local,route 192=
=2E168=2E1=2E0 255=2E255=2E255=2E0",
@@ -626,6 +818,7 @@
 {
     struct con=
text *c =3D calloc(1, sizeof(struct context));
     c->options=2Epull =3D t=
rue;
+    c->options=2Edisable_dco =3D true;
     c->options=2Eroute_nopull=
 =3D false;
     *state =3D c;
     return 0;
@@ -654,6 +847,15 @@
        =
 cmocka_unit_test_setup_teardown(test_incoming_push_message_mix2, setup, te=
ardown),
         cmocka_unit_test_setup_teardown(test_incoming_push_contin=
uation_route_accumulation, setup,
                                         =
teardown),
+        cmocka_unit_test_setup_teardown(test_incoming_push_upda=
te_applies_option, setup, teardown),
+        cmocka_unit_test_setup_teardo=
wn(test_incoming_push_update_route_nopull_skips_reopen, setup,
+           =
                             teardown),
+        cmocka_unit_test_setup_tea=
rdown(test_incoming_push_update_pull_filter_skips_reopen, setup,
+         =
                               teardown),
+        cmocka_unit_test_setup_t=
eardown(test_incoming_push_update_after_error_starts_fresh, setup,
+       =
                                 teardown),
+        cmocka_unit_test_setup=
_teardown(test_incoming_push_update_after_continuation_accepts_final,
+    =
                                    setup, teardown),
 #ifdef ENABLE_MANAGE=
MENT
 
         cmocka_unit_test_setup_teardown(test_send_push_msg0, setup2=
, teardown2),

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2521?usp=3Demail
To unsubscribe, or for help writing mail filters, visit =
https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: ne=
wchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I53=
03ae20ba0e36f001baa1e294673856343c9e38
Gerrit-Change-Number: 2521
Gerrit-Pa=
tchSet: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn=
-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>

--7+JRakQx45U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2521?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">PUSH_UPDATE: reset option state after each message sequence<br><b=
r>Commit 309c2332c (&quot;PUSH_UPDATE: fix option reset logic in continuati=
on<br>messages&quot;) made push_option_types_found accumulate across contin=
uation<br>messages, but left it set after PUSH_REPLY, completed PUSH_UPDATE=
, and<br>errors=2E As a result, an update whose routes were disabled by<br>=
route-nopull or pull-filter ignore could still call do_update() using<br>op=
tion bits from the initial PUSH_REPLY, reopening TUN unnecessarily=2E<br>pu=
sh_continuation could likewise remain 2 so a later standalone update<br>was=
 treated as another continuation=2E<br><br>Reset push_continuation before p=
arsing each message=2E Once a message<br>sequence ends in PUSH_REPLY, PUSH_=
UPDATE, or an error, clear both pieces<br>of state; retain them only while =
waiting for a continuation=2E<br><br>The extended push_update_msg test pass=
es 29/29 on each of 3 runs with<br>this change=2E Reverting only push=2Ec p=
roduces the same 4 failures on each<br>of 3 runs=2E make check reports PASS=
 21, SKIP 3, FAIL 0 before and after<br>the change and with --enable-werror=
=2E clang-format reports no changes=2E<br><br>Change-Id: I5303ae20ba0e36f00=
1baa1e294673856343c9e38<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ec=
om&gt;<br>Assisted-by: Kimi Code:kimi-k3=2E1-pro<br>Assisted-by: Claude Cod=
e:claude-opus-5-5<br>---<br>M src/openvpn/push=2Ec<br>M tests/unit_tests/op=
envpn/Makefile=2Eam<br>M tests/unit_tests/openvpn/mock_push_dependencies=2E=
c<br>M tests/unit_tests/openvpn/test_push_update_msg=2Ec<br>4 files changed=
, 240 insertions(+), 26 deletions(-)<br><br></pre><pre class=3D"blocks" sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ss=
h://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/21/2521/1</pre><pre s=
tyle=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>dif=
f --git a/src/openvpn/push=2Ec b/src/openvpn/push=2Ec</span><br><span>index=
 99cf4e0=2E=2E072a77c 100644</span><br><span>--- a/src/openvpn/push=2Ec</sp=
an><br><span>+++ b/src/openvpn/push=2Ec</span><br><span>@@ -569,6 +569,7 @@=
</span><br><span>     msg(D_PUSH, &quot;PUSH: Received control message: &#3=
9;%s&#39;&quot;,</span><br><span>         sanitize_control_message(CBSTR(bu=
ffer), &amp;gc));</span><br><span> </span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    c-&gt;options=2Epush_continuation =3D 0;</span><br><spa=
n>     int status =3D process_incoming_push_msg(c, buffer, c-&gt;options=2E=
pull, pull_permission_mask(c),</span><br><span>                            =
                &amp;option_types_found);</span><br><span> </span><br><span=
>@@ -623,6 +624,11 @@</span><br><span> error:</span><br><span>     register=
_signal(c-&gt;sig, SIGUSR1, &quot;process-push-msg-failed&quot;);</span><br=
><span> cleanup:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 if (status !=3D PUSH_MSG_CONTINUATION)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        c-&gt;options=2Epush_option_types_found =3D 0;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        c-&gt;options=2Epush_conti=
nuation =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span>     gc_free(&amp;gc);</span><br><span> }</span><br><span>=
 </span><br><span>diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tes=
ts/unit_tests/openvpn/Makefile=2Eam</span><br><span>index de498d2=2E=2E12ef=
3cb 100644</span><br><span>--- a/tests/unit_tests/openvpn/Makefile=2Eam</sp=
an><br><span>+++ b/tests/unit_tests/openvpn/Makefile=2Eam</span><br><span>@=
@ -424,10 +424,12 @@</span><br><span> push_update_msg_testdriver_CFLAGS =3D=
 -I$(top_srcdir)/src/openvpn \</span><br><span> 	-I$(top_srcdir)/src/compat=
 \</span><br><span> 	-I$(top_srcdir)/tests/unit_tests/openvpn \</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+	-ffunction-sections -fdata-sec=
tions \</span><br><span> 	@TEST_CFLAGS@</span><br><span> </span><br><span> =
push_update_msg_testdriver_LDFLAGS =3D \</span><br><span> 	@TEST_LDFLAGS@ \=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	-Wl,--gc-sections =
\</span><br><span> 	-L$(top_srcdir)/src/openvpn</span><br><span> </span><br=
><span> push_update_msg_testdriver_SOURCES =3D test_push_update_msg=2Ec \</=
span><br><span>diff --git a/tests/unit_tests/openvpn/mock_push_dependencies=
=2Ec b/tests/unit_tests/openvpn/mock_push_dependencies=2Ec</span><br><span>=
index f083f89=2E=2E8dcc278 100644</span><br><span>--- a/tests/unit_tests/op=
envpn/mock_push_dependencies=2Ec</span><br><span>+++ b/tests/unit_tests/ope=
nvpn/mock_push_dependencies=2Ec</span><br><span>@@ -30,6 +30,7 @@</span><br=
><span> </span><br><span> #include &quot;error=2Eh&quot;</span><br><span> #=
include &quot;options=2Eh&quot;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#include &quot;openvpn=2Eh&quot;</span><br><span> </span><br><s=
pan> void</span><br><span> throw_signal_soft(const int signum, const char *=
signal_text)</span><br><span>@@ -43,8 +44,11 @@</span><br><span>     uint64=
_t flags =3D OPT_P_UP | OPT_P_ROUTE_EXTRAS | OPT_P_SOCKBUF | OPT_P_SOCKFLAG=
S</span><br><span>                      | OPT_P_SETENV | OPT_P_SHAPER | OPT=
_P_TIMER | OPT_P_COMP | OPT_P_PERSIST</span><br><span>                     =
 | OPT_P_MESSAGES | OPT_P_EXPLICIT_NOTIFY | OPT_P_ECHO | OPT_P_PULL_MODE</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-                     | O=
PT_P_PEER_ID | OPT_P_NCP | OPT_P_PUSH_MTU | OPT_P_ROUTE | OPT_P_DHCPDNS</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-                     | OP=
T_P_ACC;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
          | OPT_P_PEER_ID | OPT_P_NCP | OPT_P_PUSH_MTU | OPT_P_ACC;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!c-&gt;options=2Ero=
ute_nopull)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        flags |=3D OPT=
_P_ROUTE | OPT_P_DHCPDNS;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span>     return flags;</span><br><span> }</span><br=
><span> </span><br><span>diff --git a/tests/unit_tests/openvpn/test_push_up=
date_msg=2Ec b/tests/unit_tests/openvpn/test_push_update_msg=2Ec</span><br>=
<span>index 08e007d=2E=2E36823b0 100644</span><br><span>--- a/tests/unit_te=
sts/openvpn/test_push_update_msg=2Ec</span><br><span>+++ b/tests/unit_tests=
/openvpn/test_push_update_msg=2Ec</span><br><span>@@ -11,6 +11,7 @@</span><=
br><span> #include &quot;multi=2Eh&quot;</span><br><span> </span><br><span>=
 #include &quot;push_util=2Ec&quot;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#include &quot;=2E=2E/=2E=2E/=2E=2E/src/openvpn/push=2Ec&qu=
ot;</span><br><span> </span><br><span> /*</span><br><span>  * Counters to t=
rack route accumulation across continuation messages=2E</span><br><span>@@ =
-63,9 +64,25 @@</span><br><span>             }</span><br><span>         }</=
span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   /* Simulate route handling from update_option() in options=2Ec */</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        if (strncmp(&amp;lin=
e[i], &quot;route &quot;, 6) =3D=3D 0)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        if (!line[i])</span><br><span>         {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            continue;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        /* Simulate the relevant pe=
rmission and option handling from options=2Ec=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (!strncmp(&amp;line[i], &quot;=
keepalive &quot;, 10))</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     if (permission_mask &amp; OPT_P_TIMER)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                *option_types_found |=3D OPT_P_TIMER;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        else if (strncmp(&amp;line[i], =
&quot;route &quot;, 6) =3D=3D 0)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            if (!(permission_mask &amp; OPT_P_ROUTE))</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                continue;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            *option_types_found |=3D OPT_P_R=
OUTE;</span><br><span>             if (!(options-&gt;push_update_options_fo=
und &amp; OPT_P_U_ROUTE))</span><br><span>             {</span><br><span>  =
               /* First route in entire PUSH_UPDATE sequence - reset routes=
 once */</span><br><span>@@ -77,39 +94,132 @@</span><br><span>         /* S=
imulate add_option() push-continuation logic */</span><br><span>         el=
se if (!strcmp(&amp;line[i], &quot;push-continuation 2&quot;))</span><br><s=
pan>         {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       *option_types_found |=3D OPT_P_PULL_MODE;</span><br><span>          =
   options-&gt;push_continuation =3D 2;</span><br><span>         }</span><b=
r><span>         else if (!strcmp(&amp;line[i], &quot;push-continuation 1&q=
uot;))</span><br><span>         {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            *option_types_found |=3D OPT_P_PULL_MODE;</span><=
br><span>             options-&gt;push_continuation =3D 1;</span><br><span>=
         }</span><br><span>     }</span><br><span>     return true;</span><=
br><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, =
40%);">-int</span><br><span style=3D"color: hsl(0, 100%, 40%);">-process_in=
coming_push_msg(struct context *c, const struct buffer *buffer,</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-                          bool ho=
nor_received_options, uint64_t permission_mask,</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                          uint64_t *option_types_=
found)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    struct buffer buf =3D *buffer;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int do_up_cou=
nt =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int=
 do_update_count =3D 0;</span><br><span> </span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    if (buf_string_compare_advance(&amp;buf, &quot;PUSH=
_REQUEST&quot;))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        return PUSH_M=
SG_REQUEST;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    else if (honor_receive=
d_options &amp;&amp; buf_string_compare_advance(&amp;buf, push_reply_cmd))<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-        return PUSH_MSG_REPLY;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    else if (honor_received_options &amp;&a=
mp; buf_string_compare_advance(&amp;buf, push_update_cmd))</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        return process_push_update(c, &amp;c-&gt;optio=
ns, permission_mask, option_types_found, &amp;buf, false);</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    else</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
return PUSH_MSG_ERROR;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+schedule_exit(struct context=
 *c)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    return true;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+send_control_=
channel_string_dowork(struct tls_session *session, const char *str, msglvl_=
t msglevel)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    return true;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+resche=
dule_multi_process(struct context *c)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+int</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+openvpn_base64_encode(const void *data, int size, cha=
r **str)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+enum tls_auth_status</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+tls_authentication_status(struct tls_multi *multi)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    return TLS_AUTHENTICATION_FAILED;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+co=
nst char *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+print_in_=
addr_t(in_addr_t addr, unsigned int flags, struct gc_arena *gc)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    return &quot;&quot;;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+const =
char *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+print_in6_add=
r(struct in6_addr addr6, unsigned int flags, struct gc_arena *gc)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    return &quot;&quot;;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+boo=
l</span><br><span style=3D"color: hsl(120, 100%, 40%);">+tls_peer_supports_=
ncp(const char *peer_info)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return =
false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+const char *</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+sanitize_control_message(const char *src, struct gc_arena=
 *gc)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    return src;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+do_up(struct =
context *c, bool pulled_options, uint64_t option_types_found)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    do_up_count++;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    return true;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+do_update(struct context *c, uin=
t64_t option_types_found)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    do_updat=
e_count++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    retur=
n true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+register_signal(struct signal_info *si, int sig, const char *tex=
t)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+md_ctx_t *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+md_ctx=
_new(void)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    return (md_ctx_t *)call=
oc(1, 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+md_ctx_free(md_ctx_t *ctx)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    free(ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+md_ctx_init(md_ctx_t *ctx, const char *mdname)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+md_ctx_cleanup(md_ctx_t=
 *ctx)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+md_ctx_u=
pdate(md_ctx_t *ctx, const uint8_t *src, size_t src_len)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+md_ctx_final(md_ctx_t *ctx, uint8=
_t *dst)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+receive_push_message(struct context *c, const char *msg)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf(256);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    buf_write(&amp;buf, msg, strl=
en(msg));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    incomi=
ng_push_message(c, &amp;buf);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    free_buf(&amp;buf);</span><br><span> }</span><br><span> </spa=
n><br><span> const char *</span><br><span>@@ -340,6 +450,88 @@</span><br><s=
pan>     assert_int_equal(route_reset_count, 1);</span><br><span> }</span><=
br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+static vo=
id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_incoming_pus=
h_update_applies_option(void **state)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct context *c =3D *state;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    do_up_count =3D 0;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    do_update_count =3D 0;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    receive_push_message(c, &quot;PUSH_REPLY,keepalive 10 60&quot;);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    receive_push_mess=
age(c, &quot;PUSH_UPDATE,route 10=2E99=2E0=2E0 255=2E255=2E0=2E0&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(do_up_count, 1);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(do=
_update_count, 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+test_incoming_push_update_route_nopull_skips_r=
eopen(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct context=
 *c =3D *state;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
c-&gt;options=2Eroute_nopull =3D true;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    do_up_count =3D 0;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    do_update_count =3D 0;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    receive_push_message(c, &quot;PUSH_REPLY,keepalive 10 60&quot=
;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    receive_push=
_message(c, &quot;PUSH_UPDATE,route 10=2E99=2E0=2E0 255=2E255=2E0=2E0&quot;=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(do_up_count, 1)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equ=
al(do_update_count, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_int_equal(c-&gt;options=2Epush_option_types_found, 0);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+test_incoming_push_update_pull_filter_skips_reopen(void **state)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct context *c =3D *state;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct pull_filter filt=
er =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2E=
type =3D PUF_TYPE_IGNORE,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        =2Esize =3D 5,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        =2Epattern =3D &quot;route&quot;,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    struct pull_filter_list filters =3D {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        =2Ehead =3D &amp;filter,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2Etail =3D &a=
mp;filter,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    c-&gt;options=2Epu=
ll_filter_list =3D &amp;filters;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    do_up_count =3D 0;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    do_update_count =3D 0;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    receive_push_message(c, &quot;PUSH_REPLY,keepalive 10 60&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    receive_push_messa=
ge(c, &quot;PUSH_UPDATE,route 10=2E99=2E0=2E0 255=2E255=2E0=2E0&quot;);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(do_up_count, 1);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(do=
_update_count, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_int_equal(c-&gt;options=2Epush_option_types_found, 0);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
test_incoming_push_update_after_error_starts_fresh(void **state)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    struct context *c =3D *state;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    do_update_count =3D 0;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    receive_push_message(c, &quot;PUSH_UPDATE,=
route 10=2E1=2E0=2E0 255=2E255=2E0=2E0,push-continuation 2&quot;);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    receive_push_message(c, =
&quot;PUSH_UPDATEerr,route 10=2E2=2E0=2E0 255=2E255=2E0=2E0&quot;);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    receive_push_message(c,=
 &quot;PUSH_UPDATE,route 10=2E3=2E0=2E0 255=2E255=2E0=2E0&quot;);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_int_equal(do_update_count, 1);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(c-&gt=
;options=2Epush_continuation, 0);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+test_incoming_push_update_after=
_continuation_accepts_final(void **state)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct context *c =3D *state;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    do_update_count =3D 0;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    receive_push_message(c, &quot;PUSH_UPDATE,route 10=2E1=2E0=2E0 25=
5=2E255=2E0=2E0,push-continuation 2&quot;);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    receive_push_message(c, &quot;PUSH_UPDATE,route=
 10=2E3=2E0=2E0 255=2E255=2E0=2E0&quot;);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_int_equal(do_update_count, 1);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_int_equal(c-&gt;options=2Epush_continua=
tion, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #ifdef ENA=
BLE_MANAGEMENT</span><br><span> char *r0[] =3D {</span><br><span>     &quot=
;PUSH_UPDATE,redirect-gateway local,route 192=2E168=2E1=2E0 255=2E255=2E255=
=2E0&quot;,</span><br><span>@@ -626,6 +818,7 @@</span><br><span> {</span><b=
r><span>     struct context *c =3D calloc(1, sizeof(struct context));</span=
><br><span>     c-&gt;options=2Epull =3D true;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    c-&gt;options=2Edisable_dco =3D true;</span>=
<br><span>     c-&gt;options=2Eroute_nopull =3D false;</span><br><span>    =
 *state =3D c;</span><br><span>     return 0;</span><br><span>@@ -654,6 +84=
7,15 @@</span><br><span>         cmocka_unit_test_setup_teardown(test_incom=
ing_push_message_mix2, setup, teardown),</span><br><span>         cmocka_un=
it_test_setup_teardown(test_incoming_push_continuation_route_accumulation, =
setup,</span><br><span>                                         teardown),<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_=
test_setup_teardown(test_incoming_push_update_applies_option, setup, teardo=
wn),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_=
unit_test_setup_teardown(test_incoming_push_update_route_nopull_skips_reope=
n, setup,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
                              teardown),</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        cmocka_unit_test_setup_teardown(test_incoming_=
push_update_pull_filter_skips_reopen, setup,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                                        teardown),=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit=
_test_setup_teardown(test_incoming_push_update_after_error_starts_fresh, se=
tup,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
                         teardown),</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        cmocka_unit_test_setup_teardown(test_incoming_push_=
update_after_continuation_accepts_final,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                                        setup, teardow=
n),</span><br><span> #ifdef ENABLE_MANAGEMENT</span><br><span> </span><br><=
span>         cmocka_unit_test_setup_teardown(test_send_push_msg0, setup2, =
teardown2),</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2521?usp=3Demail">change 2521</a>=2E To unsubscrib=
e, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2521?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5303ae20ba0e36f001b=
aa1e294673856343c9e38 </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 2521 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-C=
C: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>

</body></html>
--7+JRakQx45U=--


--===============4631659419051053723==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4631659419051053723==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4631659419051053723==--

