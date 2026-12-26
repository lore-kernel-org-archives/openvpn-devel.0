Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A845606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=f40nq/8e;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=W4Bc6byQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HHVGEEy5;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=UFH79NNz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=FLF0wzO73UAbB0Z10arA3//5Rxg+n6PeyKBWVw2rF34=; b=f40nq/8e5e7Mh+ZuHyzvjowj9b
	RAI/GoT7C2nbjk2PiVmOZfGL/oM2SMmAIw/tA1fMeY1QlQlxwuW4OEEmOKauq3C+RvF0E2789QnII
	BAdTCWgBR3W/QkF5tFWfm3361cAbPXpbhxZuKmfozOpq7FECKsvwgNovO1KSHxPtM5wM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhQso-000000005JQ-2yPz;
	Sat, 26 Dec 2026 12:28:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhQsm-000000005JB-3pfF
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:28:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f7HpiydlXrA2kEMHIQXH7ppiHb3LvxIm7Pxdolq7QHE=; b=W4Bc6byQG9B00cls/gw0EuiDBg
 bw8HH8twffe47zYTit2TH+Ah/0VDkUEOGlJhxdbM+5Vm+j7c8Qxz5/SiE/tZTsxOvZU91H2MYno1P
 hCDjcclgZ5dAza133ECIjCMID9iPjJtDkpK5/RHZR8Lber9FRkdBfzg0zaOuCPGu4m2U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f7HpiydlXrA2kEMHIQXH7ppiHb3LvxIm7Pxdolq7QHE=; b=HHVGEEy5SmarkMb+0k5beYepUG
 Aa/vMCrtjWYlB6R+4cY+9hHi3ZAhCf6jG5DRTl3TMMwxv/viBpr1gZUGRQUd43Vxy+v2H5zh7SS7Q
 ZxhT+ElAdPSsunDn762h8WkycrERlM+//m/3yuYD7dN7YdRPyiLWGE+2X1evGHrSWBRw=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhQsl-000000006bH-0RB6 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:28:20 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4f137ad46d4so1593922f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 04:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798288092; x=1798892892; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=f7HpiydlXrA2kEMHIQXH7ppiHb3LvxIm7Pxdolq7QHE=;
 b=UFH79NNzPFtE1D6zb9CMSp418Ho8v3tdD5QIoxrAn2Z/FiglFBDxsqzEfKkaDkrWPT
 BoH1Cg/eBnlMrY8UYD+R+7MioJL5VU//p4nr1pGpyx/ID35b/Regc1hJLeMXOUsmVOYo
 jfE6DbVVTIbDy1oXG7I1CN0k3mA7PFXsHLL6g1mj+TpNisEtDkr58m9yKvsRJHJITvFe
 zDyRbuJqDH5ahpCMsxMl7EU2m4+fdiAUcM6TbWzStx/boP3QRyLt25d8cywQWYQ57vBi
 Bmt1TEBJi9x6JLodCS8DvYI+/Kz5Dm7psTdL0SUdJ3rFU3HeNMZ6EVlYlCwcbFy8SfAL
 +Yrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798288092; x=1798892892;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f7HpiydlXrA2kEMHIQXH7ppiHb3LvxIm7Pxdolq7QHE=;
 b=HKfmZWo++JF7iatyZRD/NBP19s/2vkhW37a0+nGLOihGjYhsKhybGSQ66cICtk6Nol
 ig84BpM1P9umG4mQSeKFQTyyUmjDULDDgEUNCNcxMe0xxtqwUzwThhVb2CErM0X7fVy5
 caWgKPdW7LC4JH7owV4aTJZElfxpTM/8w2nxj/CMcbz5KsOLAfaJ32SclaxauYk0l/Ny
 YWGmEmZXT4osxBGFU8YJmnSrFrSiIvNSnIZNu+oJB2lUiL49MQXZvRdotF7YnK6AejdW
 FoXRvTXgl6Wu6UcB/gGOXvJDfQ6r4EWXeoFsNIeiZWZdqHGXfnuvmD/tqBw1WcB6M445
 Q4mQ==
X-Gm-Message-State: AB4q+uHMrgylp1ZsEunZpmvHr0p1HcJCZoi8KTRVyrikauH4/biVoq2r
 quUh/XWbOyhg2lCSElZ7j13WdJam7FKPR4eDlHrZKVwoWsofuNDff62UnN09GwUtzeXrsW6XlKB
 0Eqzl4Td15qq83GwXr2syCxPYLnocMiCTVRROXPFO7+71EqJ4q/bJVzXLJHCNJs8vobXvNQ6U5R
 huFVjQqg==
X-Gm-Gg: AZFdTZeC1f4b3hUtV/nTQMMsjF0S7ngOgQkCHQFLQP/lUcxYVnIDljRhzSHbJjKUxGO
 jvrzTLXGJmCjB8jXtozJrY1UKMn3VECCHCs8fjkLk6o8MyhayrIwCE3qweZxYA+AyDiJCycxFx3
 S7WvH7aCLegUW4QTcEaKw2rwepjxUYU8M4uNLB1kmyTGv3K/IIqCQAsuBQnTD2ZtiQMxp8YJZjr
 l0Wpzp0CO1OOGGy1jeN5T5ULaPwi6hEuXcW9APklDLEqSAIwpyDs+ffGyUFB3OZ16GrmeQG0X+g
 K+2jdqlD7EaW4DmTmm2ih3W2nAaN3SDuobu1OMGhtJzs3S7gvvQSDOKTAqcTjSt3s2lsvRtKarb
 VHaeTwzrpXUatbEaVb0/oopZdJl40HDK4jxlySU2Hw985Rt2d6R8zQNDs7pW4fcVxA9fHAaE5xP
 amrarOzpFFKpPjcIsH6jHZfZzfY0z2ZPhmDsWfbP1mZZWGCQBt9YldbW5vC0xKv/Zy1JG2NbxmA
 XzroWEyN8BzISm9Z78WG6vXK2Psg7CHH6wSkKL2ncnmzFxtwzINWyCwideq1riATub4HQ+h9Xda
 NjGpxrHftOJLojmtPewXoDlteYVwDQR145P1HEFkSe8YBWpj0aLBEyEyxwkMfFVwkXzgNdxxNF8
 hsrY/NWkMVmkzon3lQWUiCoeL+HbR2WB/KxOCO7JyMWj56vaQSi8ry0jQaPHrNf+TzKlma/SO40
 ++zzs9+dEjPqipqGITkPmlKqOTrOWu/xb2uIiXYvUyFaDurrxQ5lXt4Pu9Jr8=
X-Received: by 2002:a5d:5887:0:b0:4f1:5b9e:9234 with SMTP id
 ffacd0b85a97d-4f15b9e988fmr5811863f8f.13.1798288092245; 
 Sat, 26 Dec 2026 04:28:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa7a9f11sm28057982f8f.15.2026.12.26.04.28.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:28:11 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 12:28:11 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I2d514f3078278eb224e3ba7cef1889ddc5b837ab
X-Gerrit-Change-Number: 2485
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2485?usp=email>
X-Gerrit-Commit: 87e75ee870c2d5d07138ce5d1f20c90bb4e9ca0b
References: <gerrit.1798288090000.I2d514f3078278eb224e3ba7cef1889ddc5b837ab@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MDkwMDAwLkkyZDUxNGYzMDc4Mjc4ZWIyMjRlM2JhN2NlZjE4ODlkZGM1YjgzN2FiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <31a51d8c60f3ce25ec2061a8d0de2002b23e598c-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhQsl-000000006bH-0RB6
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options_util: do not
 accept an empty string as integer
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?= via
 Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: camilomendoza.dev@outlook.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3226665010765159256=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3226665010765159256==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="UaWKcjcXu70="; charset=UTF-8

--UaWKcjcXu70=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2485?usp=3Demail

to review the following change=2E
=


Change subject: options_util: do not accept an empty string as integer
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options_util:=
 do not accept an empty string as integer

strtoll() returns 0 and leaves t=
he end pointer at the start of the
string when there is nothing to convert=
=2E To detect trailing characters
the integer helpers check that the end po=
inter is at a '\0', which is
also true for an empty string=2E So 'verb ""' =
or 'route-delay ""' were
read as 0 without any message, and valid_integer("=
") returned true=2E

Refuse it with the message that is already used for ot=
her input that
cannot be parsed=2E

A configuration file with such an empty=
 number does not start any
more=2E If the server pushes it, the client logs=
 the error and stays
connected=2E 'auth-gen-token 0 "" external-auth' is re=
fused as well,
the empty renewal time was handled like a missing one=2E

Te=
sted by starting a client with correct, empty and malformed numbers in
seve=
ral options: 5 of 9 checks failed before, none with the change=2E The
unit =
test covers each helper=2E

Assisted-by: Claude Code:claude-opus-5-6
Change=
-Id: I2d514f3078278eb224e3ba7cef1889ddc5b837ab
Signed-off-by: Camilo Andr=
=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Co-Authored-By: Cl=
aude Opus 5=2E6 <noreply@anthropic=2Ecom>
Claude-Session: https://claude=2E=
ai/code/session_0194Lx4Qj2w4EgeFxwakRVsr
---
M src/openvpn/options_util=2Ec=

M tests/unit_tests/openvpn/test_misc=2Ec
2 files changed, 33 insertions(+)=
, 5 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn r=
efs/changes/85/2485/1

diff --git a/src/openvpn/options_util=2Ec b/src/open=
vpn/options_util=2Ec
index fbf2bed=2E=2Eeb1e864 100644
--- a/src/openvpn/op=
tions_util=2Ec
+++ b/src/openvpn/options_util=2Ec
@@ -107,7 +107,7 @@
     =
char *endptr;
     long long i =3D strtoll(str, &endptr, 10);
 
-    if (i =
< INT_MIN || (positive && i < 0) || *endptr !=3D '\0' || i > INT_MAX)
+    =
if (i < INT_MIN || (positive && i < 0) || endptr =3D=3D str || *endptr !=3D=
 '\0' || i > INT_MAX)
     {
         return false;
     }
@@ -123,7 +123,7=
 @@
     char *endptr;
     long long i =3D strtoll(str, &endptr, 10);
 
- =
   if (i < 0 || *endptr !=3D '\0' || i > INT_MAX)
+    if (i < 0 || endptr =
=3D=3D str || *endptr !=3D '\0' || i > INT_MAX)
     {
         msg(msgleve=
l, "Cannot parse argument '%s' as non-negative integer", str);
         i =
=3D 0;
@@ -138,7 +138,7 @@
     char *endptr;
     long long ll =3D strtoll=
(str, &endptr, 10);
 
-    if (ll < 0 || *endptr !=3D '\0')
+    if (ll < 0=
 || endptr =3D=3D str || *endptr !=3D '\0')
     {
         msg(msglevel, "=
%s: Cannot parse '%s' as non-negative integer", name, str);
         return=
 false;
@@ -154,7 +154,7 @@
     char *endptr;
     long long i =3D strtoll=
(str, &endptr, 10);
 
-    if (i < INT_MIN || *endptr !=3D '\0' || i > INT_=
MAX)
+    if (i < INT_MIN || endptr =3D=3D str || *endptr !=3D '\0' || i > =
INT_MAX)
     {
         msg(msglevel, "Cannot parse argument '%s' as integ=
er", str);
         i =3D 0;
@@ -170,7 +170,7 @@
 
     char *endptr;
     =
long long i =3D strtoll(str, &endptr, 10);
-    if (i < INT_MIN || *endptr =
!=3D '\0' || i > INT_MAX)
+    if (i < INT_MIN || endptr =3D=3D str || *end=
ptr !=3D '\0' || i > INT_MAX)
     {
         msg(msglevel, "%s: Cannot par=
se '%s' as integer", name, str);
         return false;
diff --git a/tests/=
unit_tests/openvpn/test_misc=2Ec b/tests/unit_tests/openvpn/test_misc=2Ec
i=
ndex aea40f0=2E=2E854362a 100644
--- a/tests/unit_tests/openvpn/test_misc=
=2Ec
+++ b/tests/unit_tests/openvpn/test_misc=2Ec
@@ -337,6 +337,9 @@
     =
assert_false(valid_integer("-2147483653", true));
     assert_false(valid_i=
nteger("-2147483653", false));
 
+    /* an empty string is not a number */=

+    assert_false(valid_integer("", true));
+    assert_false(valid_intege=
r("", false));
 
     msglvl_t msglevel =3D D_LOW;
     msglvl_t saved_log_=
level =3D mock_get_debug_level();
@@ -416,6 +419,27 @@
     assert_int_equa=
l(atoi_warn("77foo", msglevel), 0);
     assert_string_equal(mock_msg_buf, =
"Cannot parse argument '77foo' as integer");
 
+    /* an empty string is n=
ot a number */
+    CLEAR(mock_msg_buf);
+    assert_int_equal(positive_ato=
i("", msglevel), 0);
+    assert_string_equal(mock_msg_buf, "Cannot parse a=
rgument '' as non-negative integer");
+
+    CLEAR(mock_msg_buf);
+    asse=
rt_int_equal(atoi_warn("", msglevel), 0);
+    assert_string_equal(mock_msg=
_buf, "Cannot parse argument '' as integer");
+
+    CLEAR(mock_msg_buf);
+=
    parameter64 =3D -42;
+    assert_false(positive_atoll("", &parameter64,=
 "test", msglevel));
+    assert_string_equal(mock_msg_buf, "test: Cannot p=
arse '' as non-negative integer");
+    assert_int_equal(parameter64, -42);=

+
+    CLEAR(mock_msg_buf);
+    parameter =3D -42;
+    assert_false(atoi=
_constrained("", &parameter, "test", 0, INT_MAX, msglevel));
+    assert_st=
ring_equal(mock_msg_buf, "test: Cannot parse '' as integer");
+    assert_i=
nt_equal(parameter, -42);
+
     /* special tests for _constrained */
     =
CLEAR(mock_msg_buf);
     parameter =3D -42;
@@ -450,6 +474,10 @@
     asse=
rt_string_equal(mock_msg_buf, "test: Cannot parse 'foo77' as integer");
 
 =
    CLEAR(mock_msg_buf);
+    assert_false(boolean_flag("", "test", msgleve=
l));
+    assert_string_equal(mock_msg_buf, "test: Cannot parse '' as integ=
er");
+
+    CLEAR(mock_msg_buf);
     assert_false(boolean_flag("-77", "te=
st", msglevel));
     assert_string_equal(mock_msg_buf, "test: Must be an i=
nteger between 0 and 1, not -77");
 

-- 
To view, visit https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2485?usp=3Demail
To unsubscribe, or for help writi=
ng mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail
=

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: maste=
r
Gerrit-Change-Id: I2d514f3078278eb224e3ba7cef1889ddc5b837ab
Gerrit-Change=
-Number: 2485
Gerrit-PatchSet: 1
Gerrit-Owner: Camilo Andr=C3=A9s Mendoza P=
ava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esou=
rceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=


--UaWKcjcXu70=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Camilo Andr=C3=A9s Mendoza Pa=
va would like Arne Schwabe to <strong>review</strong> this change=2E
</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2485?usp=3Demail">Vi=
ew Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">options_util: do not accept an empty string =
as integer<br><br>strtoll() returns 0 and leaves the end pointer at the sta=
rt of the<br>string when there is nothing to convert=2E To detect trailing =
characters<br>the integer helpers check that the end pointer is at a &#39;\=
0&#39;, which is<br>also true for an empty string=2E So &#39;verb &quot;&qu=
ot;&#39; or &#39;route-delay &quot;&quot;&#39; were<br>read as 0 without an=
y message, and valid_integer(&quot;&quot;) returned true=2E<br><br>Refuse i=
t with the message that is already used for other input that<br>cannot be p=
arsed=2E<br><br>A configuration file with such an empty number does not sta=
rt any<br>more=2E If the server pushes it, the client logs the error and st=
ays<br>connected=2E &#39;auth-gen-token 0 &quot;&quot; external-auth&#39; i=
s refused as well,<br>the empty renewal time was handled like a missing one=
=2E<br><br>Tested by starting a client with correct, empty and malformed nu=
mbers in<br>several options: 5 of 9 checks failed before, none with the cha=
nge=2E The<br>unit test covers each helper=2E<br><br>Assisted-by: Claude Co=
de:claude-opus-5-6<br>Change-Id: I2d514f3078278eb224e3ba7cef1889ddc5b837ab<=
br>Signed-off-by: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@o=
utlook=2Ecom&gt;<br>Co-Authored-By: Claude Opus 5=2E6 &lt;noreply@anthropic=
=2Ecom&gt;<br>Claude-Session: https://claude=2Eai/code/session_0194Lx4Qj2w4=
EgeFxwakRVsr<br>---<br>M src/openvpn/options_util=2Ec<br>M tests/unit_tests=
/openvpn/test_misc=2Ec<br>2 files changed, 33 insertions(+), 5 deletions(-)=
<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/ope=
nvpn refs/changes/85/2485/1</pre><pre style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/options_util=
=2Ec b/src/openvpn/options_util=2Ec</span><br><span>index fbf2bed=2E=2Eeb1e=
864 100644</span><br><span>--- a/src/openvpn/options_util=2Ec</span><br><sp=
an>+++ b/src/openvpn/options_util=2Ec</span><br><span>@@ -107,7 +107,7 @@</=
span><br><span>     char *endptr;</span><br><span>     long long i =3D strt=
oll(str, &amp;endptr, 10);</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    if (i &lt; INT_MIN || (positive &amp;&amp; i &lt=
; 0) || *endptr !=3D &#39;\0&#39; || i &gt; INT_MAX)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (i &lt; INT_MIN || (positive &amp;=
&amp; i &lt; 0) || endptr =3D=3D str || *endptr !=3D &#39;\0&#39; || i &gt;=
 INT_MAX)</span><br><span>     {</span><br><span>         return false;</sp=
an><br><span>     }</span><br><span>@@ -123,7 +123,7 @@</span><br><span>   =
  char *endptr;</span><br><span>     long long i =3D strtoll(str, &amp;endp=
tr, 10);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    if (i &lt; 0 || *endptr !=3D &#39;\0&#39; || i &gt; INT_MAX)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (i &lt; 0 || endpt=
r =3D=3D str || *endptr !=3D &#39;\0&#39; || i &gt; INT_MAX)</span><br><spa=
n>     {</span><br><span>         msg(msglevel, &quot;Cannot parse argument=
 &#39;%s&#39; as non-negative integer&quot;, str);</span><br><span>        =
 i =3D 0;</span><br><span>@@ -138,7 +138,7 @@</span><br><span>     char *en=
dptr;</span><br><span>     long long ll =3D strtoll(str, &amp;endptr, 10);<=
/span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
if (ll &lt; 0 || *endptr !=3D &#39;\0&#39;)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (ll &lt; 0 || endptr =3D=3D str || *endptr !=
=3D &#39;\0&#39;)</span><br><span>     {</span><br><span>         msg(msgle=
vel, &quot;%s: Cannot parse &#39;%s&#39; as non-negative integer&quot;, nam=
e, str);</span><br><span>         return false;</span><br><span>@@ -154,7 +=
154,7 @@</span><br><span>     char *endptr;</span><br><span>     long long =
i =3D strtoll(str, &amp;endptr, 10);</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    if (i &lt; INT_MIN || *endptr !=3D &#3=
9;\0&#39; || i &gt; INT_MAX)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    if (i &lt; INT_MIN || endptr =3D=3D str || *endptr !=3D &#39;\=
0&#39; || i &gt; INT_MAX)</span><br><span>     {</span><br><span>         m=
sg(msglevel, &quot;Cannot parse argument &#39;%s&#39; as integer&quot;, str=
);</span><br><span>         i =3D 0;</span><br><span>@@ -170,7 +170,7 @@</s=
pan><br><span> </span><br><span>     char *endptr;</span><br><span>     lon=
g long i =3D strtoll(str, &amp;endptr, 10);</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    if (i &lt; INT_MIN || *endptr !=3D &#39;\0&#39; |=
| i &gt; INT_MAX)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  if (i &lt; INT_MIN || endptr =3D=3D str || *endptr !=3D &#39;\0&#39; || i=
 &gt; INT_MAX)</span><br><span>     {</span><br><span>         msg(msglevel=
, &quot;%s: Cannot parse &#39;%s&#39; as integer&quot;, name, str);</span><=
br><span>         return false;</span><br><span>diff --git a/tests/unit_tes=
ts/openvpn/test_misc=2Ec b/tests/unit_tests/openvpn/test_misc=2Ec</span><br=
><span>index aea40f0=2E=2E854362a 100644</span><br><span>--- a/tests/unit_t=
ests/openvpn/test_misc=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/t=
est_misc=2Ec</span><br><span>@@ -337,6 +337,9 @@</span><br><span>     asser=
t_false(valid_integer(&quot;-2147483653&quot;, true));</span><br><span>    =
 assert_false(valid_integer(&quot;-2147483653&quot;, false));</span><br><sp=
an> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* an empty=
 string is not a number */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_false(valid_integer(&quot;&quot;, true));</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_false(valid_integer(&quo=
t;&quot;, false));</span><br><span> </span><br><span>     msglvl_t msglevel=
 =3D D_LOW;</span><br><span>     msglvl_t saved_log_level =3D mock_get_debu=
g_level();</span><br><span>@@ -416,6 +419,27 @@</span><br><span>     assert=
_int_equal(atoi_warn(&quot;77foo&quot;, msglevel), 0);</span><br><span>    =
 assert_string_equal(mock_msg_buf, &quot;Cannot parse argument &#39;77foo&#=
39; as integer&quot;);</span><br><span> </span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* an empty string is not a number */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(mock_msg_buf);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(positi=
ve_atoi(&quot;&quot;, msglevel), 0);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_string_equal(mock_msg_buf, &quot;Cannot parse a=
rgument &#39;&#39; as non-negative integer&quot;);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    CLEAR(mock_msg_buf);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_int_equal(atoi_warn(&quot;&quot;, msglevel), 0)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_=
equal(mock_msg_buf, &quot;Cannot parse argument &#39;&#39; as integer&quot;=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(mock_msg_buf);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    parameter64 =3D -42;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(positive_=
atoll(&quot;&quot;, &amp;parameter64, &quot;test&quot;, msglevel));</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(moc=
k_msg_buf, &quot;test: Cannot parse &#39;&#39; as non-negative integer&quot=
;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_e=
qual(parameter64, -42);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(mock_=
msg_buf);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    parame=
ter =3D -42;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ass=
ert_false(atoi_constrained(&quot;&quot;, &amp;parameter, &quot;test&quot;, =
0, INT_MAX, msglevel));</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_string_equal(mock_msg_buf, &quot;test: Cannot parse &#39;&#3=
9; as integer&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_int_equal(parameter, -42);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span>     /* special tests for _constrained=
 */</span><br><span>     CLEAR(mock_msg_buf);</span><br><span>     paramete=
r =3D -42;</span><br><span>@@ -450,6 +474,10 @@</span><br><span>     assert=
_string_equal(mock_msg_buf, &quot;test: Cannot parse &#39;foo77&#39; as int=
eger&quot;);</span><br><span> </span><br><span>     CLEAR(mock_msg_buf);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(boole=
an_flag(&quot;&quot;, &quot;test&quot;, msglevel));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(mock_msg_buf, &qu=
ot;test: Cannot parse &#39;&#39; as integer&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    CLEAR(mock_msg_buf);</span><br><span>     assert_false(b=
oolean_flag(&quot;-77&quot;, &quot;test&quot;, msglevel));</span><br><span>=
     assert_string_equal(mock_msg_buf, &quot;test: Must be an integer betwe=
en 0 and 1, not -77&quot;);</span><br></pre><p>To view, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2485?usp=3Demail">change 2485</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2485?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I2d5=
14f3078278eb224e3ba7cef1889ddc5b837ab </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2485 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Camilo Andr=C3=A9s =
Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;open=
vpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none">=
 Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

=
</body></html>
--UaWKcjcXu70=--


--===============3226665010765159256==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3226665010765159256==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3226665010765159256==--

