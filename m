Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF309606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=O45CLw0k;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WPT9y+GG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JoIoMo95;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=CgKIUqdZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=JPD1Rbn8M7SzotqKEznTrWMiPvzA9rrA29/c9hGXNEU=; b=O45CLw0kELMkiDw054UuN1H0WN
	pBQTeK4857JIeNyTbZp85yxIABB3VrVJ/pIo+SZXub/yctPGi0BAeYLHDK+YWsIb8H2eN6G5SowHs
	0UvBaaNMZy4r28lFQ49JDE5rYq4YYpjwgX3+2seKVuLFkLlL0VrVTCoZ1S3GPfyPNqsE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiYtO-000000006pP-2Yy8;
	Tue, 29 Dec 2026 15:13:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiYtN-000000006pH-0rdQ
 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 15:13:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1yeYeuCsooweNA3lCDBaUOABAuDm+MxKPGe5AUF/dPE=; b=WPT9y+GGnVrSDjEPk3vfjaz/j3
 SI+EvvZMiKLdw+EnXjq/1rxcM3ZC5FbRTLUfmBX4ciOsLld2HaFwy0IiyQS9fKKjpbmJT4vtzY+IP
 vngHQlli/oqVjlBqQQxuEs4j7G5nNuz+E8DW1LGXWsEEERukwZRHkUSOhyortIZQWJLM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1yeYeuCsooweNA3lCDBaUOABAuDm+MxKPGe5AUF/dPE=; b=JoIoMo95K41/BkeaTgF3hWi0Nf
 8rm4g7smuEGCMnS+Mn0c3oGUiwj35eRi+inrEKLpf9zQzW7ZB/qUgtEDD3PdScj1UXJLDtiTCY8Th
 TC+3qsbwPvuwb69jiE5FLk5mJzVQSRCw5IdhJlxXbKwd+MyadwEgrUXduPEXtpi8hDqs=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiYtL-000000006Js-1N0l for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 15:13:37 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso52585855e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 07:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798557209; x=1799162009; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1yeYeuCsooweNA3lCDBaUOABAuDm+MxKPGe5AUF/dPE=;
 b=CgKIUqdZVpZxhWS9JzOt65TJWkKjtP08mgf/9P3p/BNhQ1q4WJRlykpR6NABSG72NP
 8sqgSoy+OVNYHXYDN9bW6PZ0ZX6Kx4TILX2jKELBrZYvn79/NUnEiD1CIV665oJqefxE
 X4BfqASCCpZkdyO+vPone8tBA4Bmzfd+4pJwPiiPb9Y8c4GhC14RequYhWtDNLBkCPqT
 kE5wSx4EX/Jj6STAKQNSPrzQ1TlTibSDmAa6o5A5Durp/1WCdzYv6W6l2sDzb1fSH+uX
 7a+ZwFVq94+VFbLlVulFCMNtDPTEkKfh+B4GW8+wu6Zg0Ygg32hD2ax/eGocKbam/lyH
 CKHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798557209; x=1799162009;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1yeYeuCsooweNA3lCDBaUOABAuDm+MxKPGe5AUF/dPE=;
 b=BwASNNC+wLltHGC6GieFFJr/fl2FAImXXaR1S62gWD13peUSPqG2OolZfXbdzVHuJ1
 iTdMmfVr8dv26n/wTf/Fyo/R6o4SyxQTFAAfpJd16P1+87lhpbIiOchYWlKz5toOrf9K
 lT7IkIpgzok8KExounw4Xf50dHOO+o1VLw59kl5Gm0R6dg2e037bEoHpzFx+EtHDnONr
 eDPTNlgy9OHRPuht5188X7iZk74Xy4pNlK6jTEFDgn0gkj2C41boCj3YxF4l3ypBp7vx
 2tLTgaxv9DIz1XGdSWktHWWXQnyZRDZ2JaTgMlevwUFuoXJjnFam9MJehGq3PlYJt/Ku
 6qHw==
X-Gm-Message-State: AB4q+uHj/cFSlyWW1msdDx+0cxfDT6lptBzpzgfH9jWrzvsfUm+Iglan
 NVLI2V3H+cpJS6r8XW+XAAscAX9gvbaQhjg/WYhyaCFeMUvxB/iDOI/qBthWx6c70EG6edmtssC
 S+hoMDzgJ/Dqaj0Ow9XzPTcUiKdkCZYZIuNwjuHVSG2GiVrFwsS1dOsrR86Q/f7dkn8WtL9PMu7
 RufXSrYw==
X-Gm-Gg: AZFdTZdkYbUhnrdogweUpskoYxXGmKHDXYqes8Jq0ce3QrbZ/Rdecj0Kal0Ir+he0y6
 zC5/J1wwWhku+LHGAPpl21Yp8/zbSSJ7mV3AlnccLbIWGlCOXZq3Ae623jbN/i9sR/e/QHD9abv
 mKHjVy4rUTds8wllhF+HPfNjavBu8QPt7DEPap7In6xC4amTiONAfVXxDyWXd7NM5/8P/1CrNsZ
 u9dzrHIenL55fPZyzh3kvLz1j7xMtTahPGIjtPzBKtFX41YGQdOyJCwGNNvixmIdkzVAgnVn6iO
 CGj5O25EtCrUzwViqnHXOKqDBWlZ5IKBX0nstZGdGeuuTeuwEFO06nqmKIQDQ6pF8x8dpuK9om/
 gKm7H8g3ZB/AaglArON+fTNMKpTJIG5d8xqRGB02t1MBOKGMgzAY5dOothxVFRyqyXB2NloaeIW
 PMJalk+wjJ7Lo9kqaKsrc6JRildGAbMdIu3wrgUQHhBdzRrsTj3A1ewQQbn6mR9cdqul2F5ju52
 PsX4SIxQjiDMDNBMjvGOwsktCuzhqyQlq1mXpShoAMXUcSTE2ZYQURULiheJFyexUKxIrcca5bH
 2B+g2RlPsvPl1ZqCXuIykdsyvNLVUacy8k6+S3mib1nj8k+jisnhuQ9Y5BErzzOmQaO0qTu1CVF
 crOFktupweNNTjP4Dj8uvNjDAskuNVV1lGA47JovQ3WYj08sBhjVdsdiPMcaKlHWblh/TDQQGGc
 IeLxvHkl4SKxgPMs5DhNFHN/FhtpWQX1T9kHMG3Q==
X-Received: by 2002:a05:600c:4616:b0:4bd:8206:e828 with SMTP id
 5b1f17b1804b1-4bdccf5d191mr285849765e9.12.1798557208422; 
 Tue, 29 Dec 2026 07:13:28 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef86d7efacsm59718037f8f.38.2026.12.29.07.13.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:13:28 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 29 Dec 2026 15:13:27 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I658b7d06c69f8e8bc4fcdd16305e7e6cfeda11a2
X-Gerrit-Change-Number: 2504
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2504?usp=email>
X-Gerrit-Commit: 7f43c1e7a7940ada8caf275956356d1fa25229a7
References: <gerrit.1798557206000.I658b7d06c69f8e8bc4fcdd16305e7e6cfeda11a2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTU3MjA2MDAwLkk2NThiN2QwNmM2OWY4ZThiYzRmY2RkMTYzMDVlN2U2Y2ZlZGExMWEyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b05d6065b0a6ff47b2e124f25823f1bc83da68bc-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiYtL-000000006Js-1N0l
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: constrain
 the backoff a server pushes in AUTH_FAILED, TEMP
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
Content-Type: multipart/mixed; boundary="===============6075555556351301728=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6075555556351301728==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="VJf7gN3Y6xs="; charset=UTF-8

--VJf7gN3Y6xs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2504?usp=3Demail

to review the following change=2E
=


Change subject: options: constrain the backoff a server pushes in AUTH_FA=
ILED,TEMP
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

o=
ptions: constrain the backoff a server pushes in AUTH_FAILED,TEMP

The back=
off value in AUTH_FAILED,TEMP[backoff N] comes from the server=2E
It was re=
ad with sscanf(token, "backoff %d", =2E=2E=2E), and that call returns
1 for=
 values the conversion cannot hold: glibc wraps them modulo 2^32
and still =
reports a successful conversion, so the "!=3D 1" guard never
fires and pars=
e_auth_failed_temp() stores the wrapped number=2E

Measured with the parser=
 from this file on aarch64 glibc:

  "backoff 2147483647"            ->  21=
47483647
  "backoff 2147483648"            -> -2147483648
  "backoff 429496=
7296"            ->           0
  "backoff 999999999999999999999" ->       =
   -1

A negative server_backoff_time then reaches the max_int() in init=2E=
c
(2779-2787), where it loses to the computed delay, so the server cannot
h=
old the client back for the time it asked for; 0 removes the extra
delay al=
together=2E  Neither is worse than the server simply not sending
a backoff,=
 but the parser reports success for input it did not parse,
and the number =
it stores is not the number the server wrote=2E

atoi_constrained() is alre=
ady in this file and already used for pushed
values elsewhere=2E  It reject=
s trailing garbage and anything outside the
range instead of wrapping it, s=
o use it here with 0 to INT_MAX, which is
what the field can hold=2E  The m=
essage on a bad value stays the same=2E

The test drives the boundary cases=
 above plus "-1", "12x", "abc" and an
empty value, and checks that 0 and IN=
T_MAX still go through unchanged=2E
Reverting the one-line change in option=
s_util=2Ec makes it fail=2E

Change-Id: I658b7d06c69f8e8bc4fcdd16305e7e6cfe=
da11a2
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
Assisted-by: Claude=
 Code:claude-opus-5
---
M src/openvpn/options_util=2Ec
M tests/unit_tests/o=
penvpn/test_misc=2Ec
2 files changed, 39 insertions(+), 1 deletion(-)



  =
git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/04/2504/1
=

diff --git a/src/openvpn/options_util=2Ec b/src/openvpn/options_util=2Ec
i=
ndex fbf2bed=2E=2E5acff79 100644
--- a/src/openvpn/options_util=2Ec
+++ b/s=
rc/openvpn/options_util=2Ec
@@ -54,7 +54,8 @@
         {
             if (!=
strncmp(token, "backoff ", strlen("backoff ")))
             {
-           =
     if (sscanf(token, "backoff %d", &o->server_backoff_time) !=3D 1)
+    =
            if (!atoi_constrained(token + strlen("backoff "), &o->server_ba=
ckoff_time,
+                                      "AUTH_FAILED,TEMP backof=
f", 0, INT_MAX, D_PUSH))
                 {
                     msg(D_PUSH=
, "invalid AUTH_FAIL,TEMP flag: %s", token);
                     o->server=
_backoff_time =3D 0;
diff --git a/tests/unit_tests/openvpn/test_misc=2Ec b/=
tests/unit_tests/openvpn/test_misc=2Ec
index aea40f0=2E=2E1cdd623 100644
--=
- a/tests/unit_tests/openvpn/test_misc=2Ec
+++ b/tests/unit_tests/openvpn/t=
est_misc=2Ec
@@ -112,6 +112,42 @@
 }
 
 static void
+test_auth_fail_temp_ba=
ckoff_range(void **state)
+{
+    struct options o;
+
+    /* The backoff v=
alue comes straight from the server=2E  Anything that is not
+     * a plai=
n non-negative integer has to be turned down, not wrapped into
+     * some=
thing that looks like a sensible delay=2E */
+    static const char *const =
rejected[] =3D {
+        "[backoff 2147483648]",            /* INT_MAX + 1=
 */
+        "[backoff 4294967296]",            /* 2^32, wraps to 0 with %d=
/%u */
+        "[backoff 999999999999999999999]", /* past long long */
+  =
      "[backoff -1]",                    /* a delay cannot be negative */
+=
        "[backoff 12x]",                   /* trailing garbage */
+        =
"[backoff abc]",                   /* not a number at all */
+        "[bac=
koff ]",                      /* no value */
+    };
+
+    for (size_t i =
=3D 0; i < SIZE(rejected); i++)
+    {
+        o=2Eserver_backoff_time =3D=
 4711;
+        const char *msg =3D parse_auth_failed_temp(&o, rejected[i])=
;
+        assert_string_equal(msg, "");
+        assert_int_equal(o=2Eserv=
er_backoff_time, 0);
+    }
+
+    /* The whole accepted range still goes t=
hrough unchanged=2E */
+    o=2Eserver_backoff_time =3D 4711;
+    assert_s=
tring_equal(parse_auth_failed_temp(&o, "[backoff 0]"), "");
+    assert_int=
_equal(o=2Eserver_backoff_time, 0);
+
+    o=2Eserver_backoff_time =3D 4711=
;
+    assert_string_equal(parse_auth_failed_temp(&o, "[backoff 2147483647]=
"), "");
+    assert_int_equal(o=2Eserver_backoff_time, INT_MAX);
+}
+
+sta=
tic void
 test_auth_fail_temp_flags_msg(void **state)
 {
     struct option=
s o;
@@ -557,6 +593,7 @@
     cmocka_unit_test(test_compat_lzo_string),
   =
  cmocka_unit_test(test_auth_fail_temp_no_flags),
     cmocka_unit_test(tes=
t_auth_fail_temp_flags),
+    cmocka_unit_test(test_auth_fail_temp_backoff_=
range),
     cmocka_unit_test(test_auth_fail_temp_flags_msg),
     cmocka_u=
nit_test(test_list),
     cmocka_unit_test(test_atoi_variants),

-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2504?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I658b7d06c69f8e8bc4fcdd1630=
5e7e6cfeda11a2
Gerrit-Change-Number: 2504
Gerrit-PatchSet: 1
Gerrit-Owner: =
Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--VJf7gN3Y6xs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2504?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">options: constrain the backoff a server pushes in AUTH_FAILED,TEM=
P<br><br>The backoff value in AUTH_FAILED,TEMP[backoff N] comes from the se=
rver=2E<br>It was read with sscanf(token, &quot;backoff %d&quot;, =2E=2E=2E=
), and that call returns<br>1 for values the conversion cannot hold: glibc =
wraps them modulo 2^32<br>and still reports a successful conversion, so the=
 &quot;!=3D 1&quot; guard never<br>fires and parse_auth_failed_temp() store=
s the wrapped number=2E<br><br>Measured with the parser from this file on a=
arch64 glibc:<br><br>  &quot;backoff 2147483647&quot;            -&gt;  214=
7483647<br>  &quot;backoff 2147483648&quot;            -&gt; -2147483648<br=
>  &quot;backoff 4294967296&quot;            -&gt;           0<br>  &quot;b=
ackoff 999999999999999999999&quot; -&gt;          -1<br><br>A negative serv=
er_backoff_time then reaches the max_int() in init=2Ec<br>(2779-2787), wher=
e it loses to the computed delay, so the server cannot<br>hold the client b=
ack for the time it asked for; 0 removes the extra<br>delay altogether=2E  =
Neither is worse than the server simply not sending<br>a backoff, but the p=
arser reports success for input it did not parse,<br>and the number it stor=
es is not the number the server wrote=2E<br><br>atoi_constrained() is alrea=
dy in this file and already used for pushed<br>values elsewhere=2E  It reje=
cts trailing garbage and anything outside the<br>range instead of wrapping =
it, so use it here with 0 to INT_MAX, which is<br>what the field can hold=
=2E  The message on a bad value stays the same=2E<br><br>The test drives th=
e boundary cases above plus &quot;-1&quot;, &quot;12x&quot;, &quot;abc&quot=
; and an<br>empty value, and checks that 0 and INT_MAX still go through unc=
hanged=2E<br>Reverting the one-line change in options_util=2Ec makes it fai=
l=2E<br><br>Change-Id: I658b7d06c69f8e8bc4fcdd16305e7e6cfeda11a2<br>Signed-=
off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>Assisted-by: Claude Code=
:claude-opus-5<br>---<br>M src/openvpn/options_util=2Ec<br>M tests/unit_tes=
ts/openvpn/test_misc=2Ec<br>2 files changed, 39 insertions(+), 1 deletion(-=
)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monosp=
ace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/op=
envpn refs/changes/04/2504/1</pre><pre style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;"><span>diff --git a/src/openvpn/options_util=
=2Ec b/src/openvpn/options_util=2Ec</span><br><span>index fbf2bed=2E=2E5acf=
f79 100644</span><br><span>--- a/src/openvpn/options_util=2Ec</span><br><sp=
an>+++ b/src/openvpn/options_util=2Ec</span><br><span>@@ -54,7 +54,8 @@</sp=
an><br><span>         {</span><br><span>             if (!strncmp(token, &q=
uot;backoff &quot;, strlen(&quot;backoff &quot;)))</span><br><span>        =
     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-               =
 if (sscanf(token, &quot;backoff %d&quot;, &amp;o-&gt;server_backoff_time) =
!=3D 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
    if (!atoi_constrained(token + strlen(&quot;backoff &quot;), &amp;o-&gt;=
server_backoff_time,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                                      &quot;AUTH_FAILED,TEMP backoff&quot;=
, 0, INT_MAX, D_PUSH))</span><br><span>                 {</span><br><span> =
                    msg(D_PUSH, &quot;invalid AUTH_FAIL,TEMP flag: %s&quot;=
, token);</span><br><span>                     o-&gt;server_backoff_time =
=3D 0;</span><br><span>diff --git a/tests/unit_tests/openvpn/test_misc=2Ec =
b/tests/unit_tests/openvpn/test_misc=2Ec</span><br><span>index aea40f0=2E=
=2E1cdd623 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_misc=
=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_misc=2Ec</span><br=
><span>@@ -112,6 +112,42 @@</span><br><span> }</span><br><span> </span><br>=
<span> static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+t=
est_auth_fail_temp_backoff_range(void **state)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    struct options o;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* T=
he backoff value comes straight from the server=2E  Anything that is not</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+     * a plain non-neg=
ative integer has to be turned down, not wrapped into</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * something that looks like a sensib=
le delay=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
tatic const char *const rejected[] =3D {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        &quot;[backoff 2147483648]&quot;,            /=
* INT_MAX + 1 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     &quot;[backoff 4294967296]&quot;,            /* 2^32, wraps to 0 with =
%d/%u */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &qu=
ot;[backoff 999999999999999999999]&quot;, /* past long long */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        &quot;[backoff -1]&quot;=
,                    /* a delay cannot be negative */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        &quot;[backoff 12x]&quot;,       =
            /* trailing garbage */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        &quot;[backoff abc]&quot;,                   /* not =
a number at all */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       &quot;[backoff ]&quot;,                      /* no value */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    for (size_t i =3D 0; i &lt; SIZE(rejected); i++)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        o=2Eserver_backoff_time =3D 4711;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const char =
*msg =3D parse_auth_failed_temp(&amp;o, rejected[i]);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        assert_string_equal(msg, &quot;&q=
uot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        asser=
t_int_equal(o=2Eserver_backoff_time, 0);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* The w=
hole accepted range still goes through unchanged=2E */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    o=2Eserver_backoff_time =3D 4711;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equa=
l(parse_auth_failed_temp(&amp;o, &quot;[backoff 0]&quot;), &quot;&quot;);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
o=2Eserver_backoff_time, 0);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    o=2Ese=
rver_backoff_time =3D 4711;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_string_equal(parse_auth_failed_temp(&amp;o, &quot;[backo=
ff 2147483647]&quot;), &quot;&quot;);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_int_equal(o=2Eserver_backoff_time, INT_MAX);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+static void</span><br><span> test_auth_fail_temp_flags_msg=
(void **state)</span><br><span> {</span><br><span>     struct options o;</s=
pan><br><span>@@ -557,6 +593,7 @@</span><br><span>     cmocka_unit_test(tes=
t_compat_lzo_string),</span><br><span>     cmocka_unit_test(test_auth_fail_=
temp_no_flags),</span><br><span>     cmocka_unit_test(test_auth_fail_temp_f=
lags),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cmocka_un=
it_test(test_auth_fail_temp_backoff_range),</span><br><span>     cmocka_uni=
t_test(test_auth_fail_temp_flags_msg),</span><br><span>     cmocka_unit_tes=
t(test_list),</span><br><span>     cmocka_unit_test(test_atoi_variants),</s=
pan><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2504?usp=3Demail">change 2504</a>=2E To unsubscribe, or for help=
 writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sche=
ma=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:=
//schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2504?usp=3Demail"/><meta itemprop=3D"name" conten=
t=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Messag=
eType: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvp=
n </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div sty=
le=3D"display:none"> Gerrit-Change-Id: I658b7d06c69f8e8bc4fcdd16305e7e6cfed=
a11a2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2504 </div>=

<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"displ=
ay:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>

</body></html>
--VJf7gN3Y6xs=--


--===============6075555556351301728==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6075555556351301728==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6075555556351301728==--

