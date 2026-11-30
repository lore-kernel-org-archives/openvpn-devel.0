Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EDE606A33A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=egZkpXSl;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RKVLjhNy;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=U01fuSv5;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ENv5+Vzi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=BxTa33Su4xZtoEvOWHySDI3TykrmBT/dcD7hwN2Ohro=; b=egZkpXSlJbCbI4UqDyLVlUitnG
	epVXpRhE18P4bq9f/qR5T4VWKp3GxWdDL4cO/Osiu051XXlPYxUEL5Ku4D10AI0r+NQqZVd7GxVPU
	iXLSwsGUtBxMaRMr9Jz+qiI1HnIrgHAu/zPI+mJCYVryygPh6EBb4z9t5W2DOvjCyyeI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY0CO-000000004uN-02YH;
	Mon, 30 Nov 2026 12:09:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY0CN-000000004uF-1Xn0
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 12:09:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zwIDr+W9GXCrXHPyFD8rcD7PNvyeYDXQ8L5lN1ZHPAw=; b=RKVLjhNydWOtbQkuTJHo3pI5T6
 yVCTeviKDhdjuvQQiwclrTL0NPB4wva3dERp3CBg8woDzu9DVqajs5Hks171XADvn6OwUCKCh3lz6
 1tml+zbyqMr/nxMqIlpwv3qE5MMjszwHF4EdPAp3kkk8+gcLIBcSfxGfs1bJMEp8t4Rc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zwIDr+W9GXCrXHPyFD8rcD7PNvyeYDXQ8L5lN1ZHPAw=; b=U01fuSv5mCw025ncL1L/HzCTJ7
 dxpAo0pRhZdtC/K9kjBs02UGXqg4rf1cvs7MWVd1GpBA237XAy0c2Q0JLl19PGdbfixJoQ56DA+i2
 TTly2TOhwtcH6VFpGJm6sNq7nFfbihFYWWZTdQ5usdhq6kZqeeguYXHMXcTgQJe5fSYA=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY0CL-000000004kB-2gv4 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 12:09:35 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso79596435e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 04:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796040567; x=1796645367; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zwIDr+W9GXCrXHPyFD8rcD7PNvyeYDXQ8L5lN1ZHPAw=;
 b=ENv5+VziDroHZpgOGp+imbpZvpXJFXITF9v/f9tHm46I/sEGW338UeTEP273t5n9Lp
 OdRpbhayV1Bgtn3RMlZqtoZBBV/6ezilGEBnRnLxd1JsvV7wfnzLKhP2TsomTa5ossYo
 PGXMoPhzEQ8fgCAViTR1cCvr2ADN63R0dxg3+Wdu/PV49dWQr5w564rpQRIbjPrjZRZQ
 jduQ2T6jxxhkidIL4JpWhKpY1LzHorbpWquF9rkgN6MY8p+Kk79gEDMxf1DwubUbFiPR
 MMz6Qs2ZRq2pRh1J8mMofyiSyAMIaQl6VjokDg8tVVtpI9D+iBmLHCfms/Y1JvcYT6GA
 bx3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796040567; x=1796645367;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zwIDr+W9GXCrXHPyFD8rcD7PNvyeYDXQ8L5lN1ZHPAw=;
 b=NjRynYGdWMJv47UKxEtvDdm7OyCWhD4Q9nqvH8aQRy7LsHMjWzEkBNdmyCt3Tm7MsL
 Lt5RPUOijXHI6+uhvMx5JMkZi/HDnpPEsFtgBwFRE8W+V1fUbDS1A2ZLPfm2dCSrW123
 Y/SktNLgRbyWgUQzq/7Q2oqHYW2eqsM+U3nH7M3bz+WutxJ8gARaRSpdwH2RiQsAFqDs
 wfCWJfyVVxsMAnuhbQSzhmOqXUx57JHrK8KmYcsKO3L04csB0IgtqniXDYWak/RNwAV6
 R6vZxh5hzsUexg76sN9MQvfszMgfVbSs/PlrIRUDFyV2wbF/iz3GccZZL3E6P33opbTM
 FiKQ==
X-Gm-Message-State: APuU4Z/ovH17gG/ibvASzIeiRKphf80uvW6Rzp1kFTBexs98GwJfEmcS
 sVM24qNND/8Ua9EZq5WinmlyvjMgfsYU5/o85jxe6s+PiU6k9LcIKKhG9Tvm8XMOqri/uuuC42n
 /p/labsWd74Dors7G05m/VFQac19jEFQfxnO/SfeIZeG3mjsbRQalnfNxsW/fSH7H6j9LqQJ5hg
 aKa4udSA==
X-Gm-Gg: AZFdTZdusYxPA3T4ZlsR4KhXlRYTm75yaxt8fGHTzEoFW7F6vvBLhrnrO0bBgdGdn68
 tKu4weCWcfzB54+7NzmXfo/vkMUV0VtuOwn+jV54vyS7l97ZczaD4kkvWQMGcxgwI1Lo/lyKRKf
 87exENLBLZfLXclgh1mu2wsx6HMUIBn1OWWXtPEfq3SF7zExmDWAr2CqwUNw8VWDHkQ7i8FjmF9
 JjBDV3S6e8jdCvSWgwG93sKlUnufJAYxlDqoO8ZwR85O7v+TF22f2htUsufSpeRoj+cSQixeA05
 Es3xglykeunPTQggjbD0tAsBHBUSL84Rnx5xeaCPywMEezeQxoDXVeNDhAZ3/4bSj4P+14HZ4DJ
 rHhjco7206rw39FjPvK8JjdLhttm0XflBDRJ6prxEzYFQGEpWokk6gN/f/OrMTfCyGE44BGAHaA
 MeJIccux/6Zodlxb6mU+C3RzRhs9Qg4tE/MCzuK2KAPdXlDFn3Bgw0TWkhdnLr/KpZ2QvI2AmO/
 emDiJuLkFsWZVxKiCPLrYwgmEx3F4RUfrgp6Dv/9Riaoh/IJJsuAO0LarSJ9ERZxse0Xs54IF0x
 WLH7pJldYyt87X1Z2eJHF8GTsJN7JK5IEjzSQHJjy0aYChXdV48ybSI/lGuu4Fe0yYFRL8hE3v8
 G/zizdw3vNGqVe2Otxldhw9znWbmM5gMBgjCELbzDD+qJtMY1r4tPZxk0UNqDAlUFrHSgLsHTl5
 T+FaNWyk6fHMDOT/m4
X-Received: by 2002:a05:600d:6510:10b0:4a1:811c:8078 with SMTP id
 5b1f17b1804b1-4bb8881de57mr466208515e9.26.1796040566754; 
 Mon, 30 Nov 2026 04:09:26 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbb39dd4e7sm252892345e9.0.2026.11.30.04.09.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 04:09:26 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 12:09:26 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I9b0ea680539846b287d5a5b77f981437f7dc7835
X-Gerrit-Change-Number: 2374
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2374?usp=email>
X-Gerrit-Commit: 23a67a145a341b166ca75267d2157f1dee330c14
References: <gerrit.1796040564000.I9b0ea680539846b287d5a5b77f981437f7dc7835@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQwNTY0MDAwLkk5YjBlYTY4MDUzOTg0NmIyODdkNWE1Yjc3Zjk4MTQzN2Y3ZGM3ODM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9fdb9708c694ef3cfc2cdb542c044199505b228f-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY0CL-000000004kB-2gv4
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
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5055377359100242870=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5055377359100242870==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="azSIuTYE+co="; charset=UTF-8

--azSIuTYE+co=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2374?usp=3Demail

to review the following change=2E
=


Change subject: auth-pam: keep the text after the last match in searchand=
replace()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

a=
uth-pam: keep the text after the last match in searchandreplace()

The text=
 following the last occurrence of the search string was never
copied, so a =
name/value like "USERNAME@example=2Ecom" was answered with
the bare usernam=
e=2E

Copy the rest of the string after the loop and add a test for it=2E

=
Change-Id: I9b0ea680539846b287d5a5b77f981437f7dc7835
Signed-off-by: Razvan =
Cojocaru <razvanc@mailbox=2Eorg>
---
M src/plugins/auth-pam/utils=2Ec
M tes=
ts/unit_tests/plugins/auth-pam/test_search_and_replace=2Ec
2 files changed,=
 13 insertions(+), 0 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Ene=
t:29418/openvpn refs/changes/74/2374/1

diff --git a/src/plugins/auth-pam/u=
tils=2Ec b/src/plugins/auth-pam/utils=2Ec
index 01cc4de=2E=2E22c4eea 100644=

--- a/src/plugins/auth-pam/utils=2Ec
+++ b/src/plugins/auth-pam/utils=2Ec
=
@@ -88,6 +88,7 @@
         searching =3D scratch + searchforlen;
         s=
cratch =3D strstr(searching, searchfor);
     }
+    memcpy(target, searchi=
ng, strlen(searching));
     return strdup(temp);
 }
 
diff --git a/tests/u=
nit_tests/plugins/auth-pam/test_search_and_replace=2Ec b/tests/unit_tests/p=
lugins/auth-pam/test_search_and_replace=2Ec
index 89f0642=2E=2Ecee8ebc 1006=
44
--- a/tests/unit_tests/plugins/auth-pam/test_search_and_replace=2Ec
+++ =
b/tests/unit_tests/plugins/auth-pam/test_search_and_replace=2Ec
@@ -64,6 +6=
4,17 @@
 }
 
 static void
+replace_with_trailing_text__trailing_text_is_kep=
t(void **state)
+{
+    char *replaced =3D searchandreplace("aXbXcd", "X", =
"YY");
+
+    assert_non_null(replaced);
+    assert_string_equal("aYYbYYcd=
", replaced);
+
+    free(replaced);
+}
+
+static void
 pattern_not_found__=
returns_original(void **state)
 {
     char *replaced =3D searchandreplace(=
"abc", "X", "Y");
@@ -84,6 +95,7 @@
         cmocka_unit_test(replace_singl=
e_char__one_time__match_is_replaced),
         cmocka_unit_test(replace_sin=
gle_char__multiple_times__match_all_matches_are_replaced),
         cmocka_=
unit_test(replace_longer_text__multiple_times__match_all_matches_are_replac=
ed),
+        cmocka_unit_test(replace_with_trailing_text__trailing_text_is=
_kept),
         cmocka_unit_test(pattern_not_found__returns_original),
   =
  };
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2374?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange=

Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I9b0ea6805=
39846b287d5a5b77f981437f7dc7835
Gerrit-Change-Number: 2374
Gerrit-PatchSet:=
 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <ope=
nvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-=
openvpn@rfc2549=2Eorg>

--azSIuTYE+co=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2374?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">auth-pam: keep the text after the last match in searcha=
ndreplace()<br><br>The text following the last occurrence of the search str=
ing was never<br>copied, so a name/value like &quot;USERNAME@example=2Ecom&=
quot; was answered with<br>the bare username=2E<br><br>Copy the rest of the=
 string after the loop and add a test for it=2E<br><br>Change-Id: I9b0ea680=
539846b287d5a5b77f981437f7dc7835<br>Signed-off-by: Razvan Cojocaru &lt;razv=
anc@mailbox=2Eorg&gt;<br>---<br>M src/plugins/auth-pam/utils=2Ec<br>M tests=
/unit_tests/plugins/auth-pam/test_search_and_replace=2Ec<br>2 files changed=
, 13 insertions(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/74/2374/1</pre><pre sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff =
--git a/src/plugins/auth-pam/utils=2Ec b/src/plugins/auth-pam/utils=2Ec</sp=
an><br><span>index 01cc4de=2E=2E22c4eea 100644</span><br><span>--- a/src/pl=
ugins/auth-pam/utils=2Ec</span><br><span>+++ b/src/plugins/auth-pam/utils=
=2Ec</span><br><span>@@ -88,6 +88,7 @@</span><br><span>         searching =
=3D scratch + searchforlen;</span><br><span>         scratch =3D strstr(sea=
rching, searchfor);</span><br><span>     }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    memcpy(target, searching, strlen(searching));</s=
pan><br><span>     return strdup(temp);</span><br><span> }</span><br><span>=
 </span><br><span>diff --git a/tests/unit_tests/plugins/auth-pam/test_searc=
h_and_replace=2Ec b/tests/unit_tests/plugins/auth-pam/test_search_and_repla=
ce=2Ec</span><br><span>index 89f0642=2E=2Ecee8ebc 100644</span><br><span>--=
- a/tests/unit_tests/plugins/auth-pam/test_search_and_replace=2Ec</span><br=
><span>+++ b/tests/unit_tests/plugins/auth-pam/test_search_and_replace=2Ec<=
/span><br><span>@@ -64,6 +64,17 @@</span><br><span> }</span><br><span> </sp=
an><br><span> static void</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+replace_with_trailing_text__trailing_text_is_kept(void **state)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    char *replaced =3D searchandreplace(&=
quot;aXbXcd&quot;, &quot;X&quot;, &quot;YY&quot;);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    assert_non_null(replaced);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_string_equal(&quot;aYYbYYcd&quot;, replac=
ed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    free(replaced);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+static void</span><br><span> pattern_not_found__returns_original(void *=
*state)</span><br><span> {</span><br><span>     char *replaced =3D searchan=
dreplace(&quot;abc&quot;, &quot;X&quot;, &quot;Y&quot;);</span><br><span>@@=
 -84,6 +95,7 @@</span><br><span>         cmocka_unit_test(replace_single_ch=
ar__one_time__match_is_replaced),</span><br><span>         cmocka_unit_test=
(replace_single_char__multiple_times__match_all_matches_are_replaced),</spa=
n><br><span>         cmocka_unit_test(replace_longer_text__multiple_times__=
match_all_matches_are_replaced),</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        cmocka_unit_test(replace_with_trailing_text__trailing_=
text_is_kept),</span><br><span>         cmocka_unit_test(pattern_not_found_=
_returns_original),</span><br><span>     };</span><br></pre><p>To view, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2374?usp=3Demail">=
change 2374</a>=2E To unsubscribe, or for help writing mail filters, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a=
>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div i=
temscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><l=
ink itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/237=
4?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></di=
v>

<div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<div =
style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displa=
y:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-C=
hange-Id: I9b0ea680539846b287d5a5b77f981437f7dc7835 </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Number: 2374 </div>
<div style=3D"display:none">=
 Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-deve=
l@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body><=
/html>
--azSIuTYE+co=--


--===============5055377359100242870==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5055377359100242870==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5055377359100242870==--

