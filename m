Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717E1606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 18:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=X2g52Iju;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ydd3zBRZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=emZ+TJPw;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RM+2+k2+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yRmr8EWYmXCUZ+HVxBZ8cRbPJha0X/SUfWeU3oOZ8uc=; b=X2g52IjuU9aLM+gwyQGaSLtpQ6
	ykxBzFuFIviZbp2x1eUbcs1khGmSGXwjf9kCy4tvls8d0kyYZXyUeXaoRBYIw+8DDXthfwWwt7Bmh
	DhVImUQN7sCOkqr0CzhUUjA6DFKGXsTFYQkzX9GsQo4RQOk2skAA9S0LVk57ch8TipqM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaH4G-000000003e2-0hpm;
	Sun, 06 Dec 2026 18:34:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaH4E-000000003dw-3qdE
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:34:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/0HvA68c6xCkHPsgzkMJbjEicAB48AXY7DB4vYuVUmA=; b=Ydd3zBRZEk/MeN/q3cBnmmpAAM
 XAFAaWFaHnVOg1w9OhFWgNAKs6H2xAikYT54Ll54Obzyy7Ohg5F2WgS9Uq+Rtfk4HYoYZZB8fl5w8
 1ojoKaKLPym8lFshXwUGN3OTWZX80C1aegwJhLC666DuTC6OcDGpeXO1+nZVadihP1xQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/0HvA68c6xCkHPsgzkMJbjEicAB48AXY7DB4vYuVUmA=; b=emZ+TJPw9l52GutYpy1F4AG3dt
 038QWfPfIOih48EKUrv+2a6lO77lET3RIJIvcwIfl08wVKaCWTTlE49Sg0DpBOkUye3kKHLPCL2ap
 jZQmqMHRlesRWDmMWjeTN4JeCeeq0Mmrfm2m0pECys20yQW6wahUKvOdhHQwK4MG8DXU=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaH4D-000000001lS-3Jzp for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:34:34 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-48e47347279so1797339f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 10:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796582067; x=1797186867; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/0HvA68c6xCkHPsgzkMJbjEicAB48AXY7DB4vYuVUmA=;
 b=RM+2+k2+vuV0VvJHf3nfJzPhizx3CbIjjQz4oFBpn7dkx8Ubf+jmC17SEuiNHoxw2e
 6h9Ft3IoXH9Ldy/p4ujLVQhfEEyD1ywMkEKDMkaQA/cBXoaHlUhdc2HLiWPdiOH2LjsJ
 RMzqsNDKTOvCyRUdDDdV2njImBk1fmvq2RzeDNL+U6SadcTA2SbJPMrIOJZ9EgT1ZJ2G
 +GRYOTgbeHD8tPP8ySoko8urQh3bAXKyICXB9MEbruZ44IazE7XgfszoYFNF6nqZq8Bl
 Dfl/+06xQ5t8IczKOLYBMALIWdIhiYxukUUrpGhf4/6BHIfBZOow76Zx94hXiKTv6wdk
 y57g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796582067; x=1797186867;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/0HvA68c6xCkHPsgzkMJbjEicAB48AXY7DB4vYuVUmA=;
 b=nCPFuHQQa8aSiBVU7XlDFBKXyHH6BEBvwqrFiu3E4+3khT8rfQ1GIsfthZwQI4ufIc
 S3qQRE3MYZs9T7L+GHSxDcjX9uPYQJrCRsIf3TANFG05t3R79lF3SKonQegsjzvftyy+
 OpoAjaTPHu3NzlwQAEL8iyGKy/oWUNv55DwJrAJF9q9lnCYCv/Mmrls4AchcSgDkJplY
 N05qFbbbniwfRvmpfjuWVHVSn/tEsjxcoUKQHNHc6d1M5vqJJ3o3Gy+l+KyK/1JXZnFW
 y4Ni3YJeuWvBIzuoAODjoSV+eQD0VxBofB0xXKe+TfQpBxtJT3fn2EPlxaD0afqYIyE1
 pr3Q==
X-Gm-Message-State: AB4q+uFnBc2fjzirSeN5iIhhjtynEyCvx7Kk1XQPDT3VM0QdyWERlqvy
 Yvo2tuwX6ySwDwNkdd+qb/RtyoF2uh40NHsJpv7gPEVu1vHVmh6Uwt6lBvxFtGbvAlN78zuwxSY
 JYceQxNWbqNPUj6Fyx0dyzZvkl1trKq8uMA6mH+bE1KO+41dzBOBlKcGFtH0/nr0cRvhd
X-Gm-Gg: AZFdTZfhXCrhekDl94pKr+3Q5sdD0Yzk9TKytUZvOZvqHSJe9+CjgZez5hlhfhYQ3z9
 jsWwtgvU5XIrJIn3Q7ra4kvKfMfPl/j1cuYNMvTc01tRzVDElu4B0u/AgkLf5oTJ2xiU7VXx2Nr
 QmTbv+WxMKSrTJCnngtDSrV/Ylwyc2FxmV737pX0LsdB569OySSSgauW05s+NMkXMCyp/m/pQv6
 hgJszwDxUJcEIgHSU7QyAGo/3D665Urbg9AtylPstttMqe3hw56sNL1hJbMvlub46iSPmFNofjy
 UbubiOQe5GpPaIqMJlufgwY8kn/09Q5R+Ek2+BNdMYCjv6iZJZVMEevmgKhHHeK0SRvWf9Rv0ij
 gSvqHyn+h3LSWQP59WQtqxJ3GWF1Or7I9w/Czw9xvw6cMx2woOfaLQkvxQyrq9vUNP+qsWha/Ly
 ceDiDpXiIQQ5i0E3bXEFXXElw8hK/j2quTeD6fxnne6yhgFibM33n7dbZyELWJUS3qkzlOFXU4l
 f2JTTKnEq7nauhzp3JC5EWJO82xH6o6sD+k6ykKVWrUnF7UcytVDdHCpSu0FKQXSX4dc4gILW96
 1hUp5S0Wj0zXwohc22Vp/xbYYZr8dzDK6BhNlRPb5t8GPHLMt/VWgf8gyaA/Q8ENzWCd/nB7pig
 wAX8ejmeyffaj/aa/0FBIwWvh9uFNVBwG55Rt7liXoQj6uacVkyOHvuQTzIGOoZ0Jqgs99AShFa
 CyXAgT0Qn9JPJKCw==
X-Received: by 2002:a5d:5c05:0:b0:49d:78ad:a2ec with SMTP id
 ffacd0b85a97d-4d1e8612008mr18241176f8f.25.1796582067033; 
 Sun, 06 Dec 2026 10:34:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8a92sm18561305f8f.19.2026.12.06.10.34.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 10:34:26 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 18:34:25 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I9b0ea680539846b287d5a5b77f981437f7dc7835
X-Gerrit-Change-Number: 2374
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2374?usp=email>
X-Gerrit-Commit: f3d1564d17ecab73ed01ed076704915d275f29be
In-Reply-To: <gerrit.1796040564000.I9b0ea680539846b287d5a5b77f981437f7dc7835@gerrit.openvpn.net>
References: <gerrit.1796040564000.I9b0ea680539846b287d5a5b77f981437f7dc7835@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQwNTY0MDAwLkk5YjBlYTY4MDUzOTg0NmIyODdkNWE1Yjc3Zjk4MTQzN2Y3ZGM3ODM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b1ea7aba6a028dadb8c42a21ec0c5068fe2b15ec-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaH4D-000000001lS-3Jzp
Subject: [Openvpn-devel] [S] Change in openvpn[master]: auth-pam: keep the
 text after the last match in searchandreplace()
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8687020202550004693=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8687020202550004693==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="QPJVVzfh040="; charset=UTF-8

--QPJVVzfh040=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2374?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Frank Lichtenheld


Change subject: auth-pam: keep the t=
ext after the last match in searchandreplace()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

auth-pam: keep the text after the last m=
atch in searchandreplace()

The text following the last occurrence of the s=
earch string was never
copied, so a name/value like "USERNAME@example=2Ecom=
" was answered with
the bare username=2E

Copy the rest of the string after=
 the loop and add a test for it=2E

Change-Id: I9b0ea680539846b287d5a5b77f9=
81437f7dc7835
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-=
by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2374
Message-Id: <20261130172552=2E29874-1-ger=
t@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@l=
ists=2Esourceforge=2Enet/msg42230=2Ehtml
Signed-off-by: Gert Doering <gert@=
greenie=2Emuc=2Ede>
---
M src/plugins/auth-pam/utils=2Ec
M tests/unit_tests=
/plugins/auth-pam/test_search_and_replace=2Ec
2 files changed, 13 insertion=
s(+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/74/2374/3

diff --git a/src/plugins/auth-pam/utils=2Ec b/src=
/plugins/auth-pam/utils=2Ec
index 01cc4de=2E=2E22c4eea 100644
--- a/src/plu=
gins/auth-pam/utils=2Ec
+++ b/src/plugins/auth-pam/utils=2Ec
@@ -88,6 +88,7=
 @@
         searching =3D scratch + searchforlen;
         scratch =3D str=
str(searching, searchfor);
     }
+    memcpy(target, searching, strlen(sea=
rching));
     return strdup(temp);
 }
 
diff --git a/tests/unit_tests/plug=
ins/auth-pam/test_search_and_replace=2Ec b/tests/unit_tests/plugins/auth-pa=
m/test_search_and_replace=2Ec
index 89f0642=2E=2Ecee8ebc 100644
--- a/tests=
/unit_tests/plugins/auth-pam/test_search_and_replace=2Ec
+++ b/tests/unit_t=
ests/plugins/auth-pam/test_search_and_replace=2Ec
@@ -64,6 +64,17 @@
 }
 
 =
static void
+replace_with_trailing_text__trailing_text_is_kept(void **state=
)
+{
+    char *replaced =3D searchandreplace("aXbXcd", "X", "YY");
+
+    =
assert_non_null(replaced);
+    assert_string_equal("aYYbYYcd", replaced);
=
+
+    free(replaced);
+}
+
+static void
 pattern_not_found__returns_origin=
al(void **state)
 {
     char *replaced =3D searchandreplace("abc", "X", "Y=
");
@@ -84,6 +95,7 @@
         cmocka_unit_test(replace_single_char__one_ti=
me__match_is_replaced),
         cmocka_unit_test(replace_single_char__mult=
iple_times__match_all_matches_are_replaced),
         cmocka_unit_test(repl=
ace_longer_text__multiple_times__match_all_matches_are_replaced),
+        =
cmocka_unit_test(replace_with_trailing_text__trailing_text_is_kept),
      =
   cmocka_unit_test(pattern_not_found__returns_original),
     };
 

-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2374?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Proj=
ect: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I9b0ea680539846b287d5a=
5b77f981437f7dc7835
Gerrit-Change-Number: 2374
Gerrit-PatchSet: 3
Gerrit-Ow=
ner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank=
@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>

--QPJVVzfh040=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2374?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Frank Lichtenheld</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">auth-pam: keep the text after the last match in searchandreplace()<br><=
br>The text following the last occurrence of the search string was never<br=
>copied, so a name/value like &quot;USERNAME@example=2Ecom&quot; was answer=
ed with<br>the bare username=2E<br><br>Copy the rest of the string after th=
e loop and add a test for it=2E<br><br>Change-Id: I9b0ea680539846b287d5a5b7=
7f981437f7dc7835<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eor=
g&gt;<br>Acked-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Ger=
rit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2374<br>Message-Id: &lt=
;20261130172552=2E29874-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42230=2Eht=
ml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br=
>M src/plugins/auth-pam/utils=2Ec<br>M tests/unit_tests/plugins/auth-pam/te=
st_search_and_replace=2Ec<br>2 files changed, 13 insertions(+), 0 deletions=
(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/=
openvpn refs/changes/74/2374/3</pre><pre style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;"><span>diff --git a/src/plugins/auth-pam/ut=
ils=2Ec b/src/plugins/auth-pam/utils=2Ec</span><br><span>index 01cc4de=2E=
=2E22c4eea 100644</span><br><span>--- a/src/plugins/auth-pam/utils=2Ec</spa=
n><br><span>+++ b/src/plugins/auth-pam/utils=2Ec</span><br><span>@@ -88,6 +=
88,7 @@</span><br><span>         searching =3D scratch + searchforlen;</spa=
n><br><span>         scratch =3D strstr(searching, searchfor);</span><br><s=
pan>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    memcp=
y(target, searching, strlen(searching));</span><br><span>     return strdup=
(temp);</span><br><span> }</span><br><span> </span><br><span>diff --git a/t=
ests/unit_tests/plugins/auth-pam/test_search_and_replace=2Ec b/tests/unit_t=
ests/plugins/auth-pam/test_search_and_replace=2Ec</span><br><span>index 89f=
0642=2E=2Ecee8ebc 100644</span><br><span>--- a/tests/unit_tests/plugins/aut=
h-pam/test_search_and_replace=2Ec</span><br><span>+++ b/tests/unit_tests/pl=
ugins/auth-pam/test_search_and_replace=2Ec</span><br><span>@@ -64,6 +64,17 =
@@</span><br><span> }</span><br><span> </span><br><span> static void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+replace_with_trailing_text=
__trailing_text_is_kept(void **state)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    char *replaced =3D searchandreplace(&quot;aXbXcd&quot;, &quot;X&quot;, =
&quot;YY&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(re=
placed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
string_equal(&quot;aYYbYYcd&quot;, replaced);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    free(replaced);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span> p=
attern_not_found__returns_original(void **state)</span><br><span> {</span><=
br><span>     char *replaced =3D searchandreplace(&quot;abc&quot;, &quot;X&=
quot;, &quot;Y&quot;);</span><br><span>@@ -84,6 +95,7 @@</span><br><span>  =
       cmocka_unit_test(replace_single_char__one_time__match_is_replaced),<=
/span><br><span>         cmocka_unit_test(replace_single_char__multiple_tim=
es__match_all_matches_are_replaced),</span><br><span>         cmocka_unit_t=
est(replace_longer_text__multiple_times__match_all_matches_are_replaced),</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_t=
est(replace_with_trailing_text__trailing_text_is_kept),</span><br><span>   =
      cmocka_unit_test(pattern_not_found__returns_original),</span><br><spa=
n>     };</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2374?usp=3Demail">change 2374</a>=2E To unsubscribe,=
 or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D=
"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemt=
ype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2374?usp=3Demail"/><meta itemprop=3D"=
name" content=3D"View Change"/></div></div>

<div style=3D"display:none"> G=
errit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: I9b0ea680539846b287d5a=
5b77f981437f7dc7835 </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 2374 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div =
style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mail=
box=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
=
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lis=
ts=2Esourceforge=2Enet&gt; </div>

</body></html>
--QPJVVzfh040=--


--===============8687020202550004693==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8687020202550004693==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8687020202550004693==--

