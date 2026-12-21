Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1492E606A333
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PDPtPbl8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AYd0/X/g;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=e9OvPzxA;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aEhxvCtq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=Uxq70+RTk8eyUwisHE0f/ORAylV7C3JSuwXYLMtPaKk=; b=PDPtPbl8x1vLKNcFskjvu2qvXg
	n6GhrMb72gbW4oRRp44DExW8rfN/8iC7FvGiT/9hIfNSdID0HS8TquN6Z1i94DzFHcgEWecjEQl6y
	D9WVEnt78FfiMJCM9mo/TOM9++n9DUajK9LCAK8/9+7DLObRqbULFdRH64W+yflDjEbg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfdnC-000000005dB-2Gcz;
	Mon, 21 Dec 2026 13:51:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfdnA-000000005d3-0VIN
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 13:51:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=csf8aJf2U/22F2cKY0CkHLf4CcV4gabDk1tqL0Ma2yk=; b=AYd0/X/gj2Q3QgDNjMoP8wWz49
 dD5RxUxrxiVeqEtNes9BMEPNsCEfTR/Qbh5wrpvDp6Yy32VZgPXZfACKKGbNI1pSMp+uy0N4ZHWzi
 63cwkzbWhsGYi7o0COfTDU+KcZabk9nk2tsIWpXlknB4ZqTMfjvTHXz5b93GHJrJ0G0k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=csf8aJf2U/22F2cKY0CkHLf4CcV4gabDk1tqL0Ma2yk=; b=e9OvPzxAWGaXWvmzwoyJ16e3yv
 xuDA5zib3631xkbpgua6e5aZetylBigr9OHlT+Cg6AL/xQ+kQFCVJR3PFtJ+YO2uqyi/Q/3Z/NK3f
 55PsIFwN7Qlwaev5wfc2u+v8wd7elz8tkBhYjj7U25S6jNT8GEU9R1KyNJ79gjgA6bdA=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfdn7-000000003Nt-3qYx for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 13:51:08 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ee2f54783bso1804345f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 05:51:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797861059; x=1798465859; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=csf8aJf2U/22F2cKY0CkHLf4CcV4gabDk1tqL0Ma2yk=;
 b=aEhxvCtqvQTdOT7Jof6daaWrbNzK8QxjRCi2jAjYbsShPsMCCMV6m+sZZyIJnpOBlU
 rNTJAzQqsHfffROjnRF96PtEqCT8q+1Nm4oanEDab3gwV1mdwyqGiXKnJEGL7r/a0oHQ
 qJFf8iBhJv3GfgpNuiqTG06IqgY0ViwqZB0YhoUCHThLhBT9YSIbZl/bZblaaLVWQ5Zd
 FYYM/+TyGR/gTI1paGjhySe1zNwyA2QUQLjFbxUMNx/jqZ5Pd3J6a7lDQk2qMfrTq/Fu
 tYT1KmGH3cYYv7lAVA4DE6N3TftStxFtuqbtzS31f9mhDakToBFoiT+NVdqjJo8vLzlj
 OVUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861059; x=1798465859;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=csf8aJf2U/22F2cKY0CkHLf4CcV4gabDk1tqL0Ma2yk=;
 b=JwzaWoLNGlAhk7LzUBKICpncsdWALZ0vMdEZNvL80/Cj6Z7Eg18b7i5brOP15eZV2O
 0feaWlDD/Nr7sCDQvlm3muWiF1+cEK7dyegR283C8Xi5I2SOuoeUhTcMq47OOmTL58Aa
 axSReWEAa3JzbDHmsmDGLQo5QazEwUycPDRR0VM1NGs9vAXMN4H7eWfMyQ0nQsX9Bo+l
 wSOLuX1dV55ilRfwOnfx/2+oUXUut45g7JXlsjJxYHEQ5U+1jgDx4wD+0Gtx5FMXJtgt
 Qch2tFm07LbA3EIVzet1sYcBZ+FuK/R8teytZ3A3duU7yK7jMqAAp7BHH+fOaYarMeDG
 2ePA==
X-Gm-Message-State: AB4q+uHGswmXc1nBG238WmlPxmqZynXIa1MIrdvXAapeW03G2xscewnt
 psiAvDBBlAdpxI3i3TAstULKRhecrHeGqDPo3OweefDs1APfEij4W/bOzhpdmlm9KozhKuW2wLZ
 GJ2G+HIschRAmk2jdq6IDoLGJAlZA9IQNRs7YxCol+jP6HFkI4VJQb2CYGAKdUN3WaddAhGsOJO
 Av1/OESA==
X-Gm-Gg: AZFdTZdQ78QedIbXMBqFRw1+CHvm/d9WFk1OPdH3iAZi+tkAqLSrzWpuTZucnID9PAf
 lhdYXaAXxFPXFT9frQV3DJ4MZumxQR/1fA9UVNRf3VoI4/FPVKhkAtx08xPks63s9gR72dygW+r
 XuOjkMPaPc2dmGZhTrYFOZ/FAO0dvAf/4rn+lQ3yZ6sOsvh0nmBJzT+AS+vV6BZN4vnmm9PIEX3
 /DypeOpAQ2Z4pxrIgydrypYsJ57IUk038/Y57SJ87LWKjU5sZIuVXxrBJBfRMgGL5u8EHM+Ie11
 cR0Qva2iIBf7mZMmbgLx7APBjQe17+5Es/lY1HSTspPb9cQUjEW0G8Rt1jz+OHlioebnktpLkZU
 sYqnfZQuQDwThh+M/EwQ5XFnMpflvnoAHt6QBzS47TyljeMl+QwV/FZkcjcorg4MXLqJRARVk70
 rjsphHassChMgnQndBjyO+iMY2sWljWT4F+TjTQGyzrF5XicGDoWB1P2YMd/gI+KUoc/yJLC7jh
 m+0r5ka8cbk5cVo3n/vZSI707aV+1SWppUn7Tm6BIN0IH6GZlbDp4LcUF4ggWOdtmTvKHRZRZLJ
 6p0QfDxB90gdLGmGlOKRXxiL5TfmOYCt3/s6vVGsIPxwMr/YKqjYqhVAWthjJ7wKKr1IwCnVfXK
 9NmN/YzynZD7rJT2wvUuwXc932xmsNZNozssoubAawZQnqNk3V6P6WgI0o2y9u78MxtgvooSiIV
 jRHV/LWhO1V/kL2HJ17Z+WHga3L8eE850w50UlMg==
X-Received: by 2002:a5d:5847:0:b0:4ef:9836:2790 with SMTP id
 ffacd0b85a97d-4ef98362b13mr8897186f8f.35.1797861059137; 
 Mon, 21 Dec 2026 05:50:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe04844c1sm6514946f8f.6.2026.12.21.05.50.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 05:50:58 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 13:50:58 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ibefd744058dbda526527005e9e749cd8548bdf53
X-Gerrit-Change-Number: 2455
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2455?usp=email>
X-Gerrit-Commit: 81b90bd71b659202ac762ea9dbb1bbc19fc1e91a
References: <gerrit.1797861053000.Ibefd744058dbda526527005e9e749cd8548bdf53@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODYxMDUzMDAwLkliZWZkNzQ0MDU4ZGJkYTUyNjUyNzAwNWU5ZTc0OWNkODU0OGJkZjUzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e655e455d0cd1c5342396350edd811205a7387a0-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfdn7-000000003Nt-3qYx
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options_parse:
 Change index parameter of check_push_update_option_fla...
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3282702282301022675=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3282702282301022675==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zbNUESrtafk="; charset=UTF-8

--zbNUESrtafk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2455?usp=3Demail

to review the following change=2E
=


Change subject: options_parse: Change index parameter of check_push_updat=
e_option_flags to size_t
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

options_parse: Change index parameter of check_push_update_op=
tion_flags to size_t

This avoids sign conversion warnings=2E

Change-Id: I=
befd744058dbda526527005e9e749cd8548bdf53
Signed-off-by: Frank Lichtenheld <=
frank@lichtenheld=2Ecom>
---
M src/openvpn/options_parse=2Ec
M src/openvpn/=
options_util=2Ec
M src/openvpn/options_util=2Eh
M tests/unit_tests/openvpn/=
test_push_update_msg=2Ec
4 files changed, 4 insertions(+), 13 deletions(-)
=



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/55/24=
55/1

diff --git a/src/openvpn/options_parse=2Ec b/src/openvpn/options_pars=
e=2Ec
index 404f914=2E=2Ee0a8887 100644
--- a/src/openvpn/options_parse=2Ec=

+++ b/src/openvpn/options_parse=2Ec
@@ -521,7 +521,7 @@
         CLEAR(p);=

         ++line_num;
         uint64_t push_update_option_flags =3D 0;
-  =
      int i =3D 0;
+        size_t i =3D 0;
 
         /* skip leading spac=
es matching the behaviour of parse_line */
         while (isspace(line[i])=
)
diff --git a/src/openvpn/options_util=2Ec b/src/openvpn/options_util=2Ec
=
index 23fdac7=2E=2Efbf2bed 100644
--- a/src/openvpn/options_util=2Ec
+++ b/=
src/openvpn/options_util=2Ec
@@ -211,13 +211,8 @@
                         =
                   "route-metric", "topology",
                            =
                "tun-mtu", "keepalive" };
 
-#if defined(__GNUC__) || defin=
ed(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored =
"-Wsign-conversion"
-#endif
-
 bool
-check_push_update_option_flags(char *l=
ine, int *i, uint64_t *flags)
+check_push_update_option_flags(char *line, s=
ize_t *i, uint64_t *flags)
 {
     *flags =3D 0;
     bool opt_is_updatable=
 =3D false;
@@ -278,10 +273,6 @@
     return true;
 }
 
-#if defined(__GNUC=
__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 bool
 appl=
y_pull_filter(const struct options *o, char *line)
 {
diff --git a/src/open=
vpn/options_util=2Eh b/src/openvpn/options_util=2Eh
index 5226a6f=2E=2Ee9c0=
37d 100644
--- a/src/openvpn/options_util=2Eh
+++ b/src/openvpn/options_uti=
l=2Eh
@@ -112,6 +112,6 @@
  *         - The `line` parameter is empty or `N=
ULL`=2E
  *         - The `?` flag is absent and the option is not updatabl=
e=2E
  */
-bool check_push_update_option_flags(char *line, int *i, uint64_t=
 *flags);
+bool check_push_update_option_flags(char *line, size_t *i, uint6=
4_t *flags);
 
 #endif /* ifndef OPTIONS_UTIL_H_ */
diff --git a/tests/unit=
_tests/openvpn/test_push_update_msg=2Ec b/tests/unit_tests/openvpn/test_pus=
h_update_msg=2Ec
index a93f916=2E=2E08e007d 100644
--- a/tests/unit_tests/o=
penvpn/test_push_update_msg=2Ec
+++ b/tests/unit_tests/openvpn/test_push_up=
date_msg=2Ec
@@ -42,7 +42,7 @@
     while (buf_parse(buf, ',', line, sizeof=
(line)))
     {
         uint64_t push_update_option_flags =3D 0;
-        =
int i =3D 0;
+        size_t i =3D 0;
 
         if (is_update || options->=
pull_filter_list)
         {

-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2455?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerr=
it-Change-Id: Ibefd744058dbda526527005e9e749cd8548bdf53
Gerrit-Change-Numbe=
r: 2455
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenhe=
ld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--zbNUESrtafk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2455?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">options_parse: Change index parameter of check_push_update=
_option_flags to size_t<br><br>This avoids sign conversion warnings=2E<br><=
br>Change-Id: Ibefd744058dbda526527005e9e749cd8548bdf53<br>Signed-off-by: F=
rank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/op=
tions_parse=2Ec<br>M src/openvpn/options_util=2Ec<br>M src/openvpn/options_=
util=2Eh<br>M tests/unit_tests/openvpn/test_push_update_msg=2Ec<br>4 files =
changed, 4 insertions(+), 13 deletions(-)<br><br></pre><pre class=3D"blocks=
" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pu=
ll ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/55/2455/1</pre><=
pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><spa=
n>diff --git a/src/openvpn/options_parse=2Ec b/src/openvpn/options_parse=2E=
c</span><br><span>index 404f914=2E=2Ee0a8887 100644</span><br><span>--- a/s=
rc/openvpn/options_parse=2Ec</span><br><span>+++ b/src/openvpn/options_pars=
e=2Ec</span><br><span>@@ -521,7 +521,7 @@</span><br><span>         CLEAR(p)=
;</span><br><span>         ++line_num;</span><br><span>         uint64_t pu=
sh_update_option_flags =3D 0;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        int i =3D 0;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        size_t i =3D 0;</span><br><span> </span><br><span>        =
 /* skip leading spaces matching the behaviour of parse_line */</span><br><=
span>         while (isspace(line[i]))</span><br><span>diff --git a/src/ope=
nvpn/options_util=2Ec b/src/openvpn/options_util=2Ec</span><br><span>index =
23fdac7=2E=2Efbf2bed 100644</span><br><span>--- a/src/openvpn/options_util=
=2Ec</span><br><span>+++ b/src/openvpn/options_util=2Ec</span><br><span>@@ =
-211,13 +211,8 @@</span><br><span>                                         =
   &quot;route-metric&quot;, &quot;topology&quot;,</span><br><span>        =
                                    &quot;tun-mtu&quot;, &quot;keepalive&qu=
ot; };</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-#if defined(__GNUC__) || defined(__clang__)</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign=
-conversion&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#end=
if</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> b=
ool</span><br><span style=3D"color: hsl(0, 100%, 40%);">-check_push_update_=
option_flags(char *line, int *i, uint64_t *flags)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+check_push_update_option_flags(char *line, si=
ze_t *i, uint64_t *flags)</span><br><span> {</span><br><span>     *flags =
=3D 0;</span><br><span>     bool opt_is_updatable =3D false;</span><br><spa=
n>@@ -278,10 +273,6 @@</span><br><span>     return true;</span><br><span> }=
</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if=
 defined(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-</span><br><span> bool</span><br><span> apply_pull_filter(const st=
ruct options *o, char *line)</span><br><span> {</span><br><span>diff --git =
a/src/openvpn/options_util=2Eh b/src/openvpn/options_util=2Eh</span><br><sp=
an>index 5226a6f=2E=2Ee9c037d 100644</span><br><span>--- a/src/openvpn/opti=
ons_util=2Eh</span><br><span>+++ b/src/openvpn/options_util=2Eh</span><br><=
span>@@ -112,6 +112,6 @@</span><br><span>  *         - The `line` parameter=
 is empty or `NULL`=2E</span><br><span>  *         - The `?` flag is absent=
 and the option is not updatable=2E</span><br><span>  */</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-bool check_push_update_option_flags(char=
 *line, int *i, uint64_t *flags);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+bool check_push_update_option_flags(char *line, size_t *i, ui=
nt64_t *flags);</span><br><span> </span><br><span> #endif /* ifndef OPTIONS=
_UTIL_H_ */</span><br><span>diff --git a/tests/unit_tests/openvpn/test_push=
_update_msg=2Ec b/tests/unit_tests/openvpn/test_push_update_msg=2Ec</span><=
br><span>index a93f916=2E=2E08e007d 100644</span><br><span>--- a/tests/unit=
_tests/openvpn/test_push_update_msg=2Ec</span><br><span>+++ b/tests/unit_te=
sts/openvpn/test_push_update_msg=2Ec</span><br><span>@@ -42,7 +42,7 @@</spa=
n><br><span>     while (buf_parse(buf, &#39;,&#39;, line, sizeof(line)))</s=
pan><br><span>     {</span><br><span>         uint64_t push_update_option_f=
lags =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        in=
t i =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        s=
ize_t i =3D 0;</span><br><span> </span><br><span>         if (is_update || =
options-&gt;pull_filter_list)</span><br><span>         {</span><br></pre><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2455?=
usp=3Demail">change 2455</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2455?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange=
 </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div st=
yle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Id: Ibefd744058dbda526527005e9e749cd8548bdf53 </div>
<di=
v style=3D"display:none"> Gerrit-Change-Number: 2455 </div>
<div style=3D"d=
isplay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit=
-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--zbNUESrtafk=--


--===============3282702282301022675==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3282702282301022675==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3282702282301022675==--

