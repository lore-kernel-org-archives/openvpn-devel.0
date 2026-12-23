Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA62D606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MbjhYscE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YxcN3GAU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kYIDGXx3;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fO+MXQPW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R0j8EOaFcF/dhBUrKe4I+t+mWstqhPPZhrObe/7Tejg=; b=MbjhYscEfki34IWHSrcCXbbZqw
	NELSKbb854ZdDrsjK2fd5IxbmkCiWScx7H486KIUIKtMjM34KsED3UHVuhNoFG4ncRkjxV/aW/rxs
	zqX5OREOwbp3+zZXA+poRlucDd1Tqti+lw9q+5PP962MkykbTjuUxw4OJMmZ7cyg9nRo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgKrY-000000007Eh-1tPG;
	Wed, 23 Dec 2026 11:50:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgKrI-000000007EO-3Cka
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:50:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l4kKN9GVTY7tVAnUAm3deI7VYkuM9y1q71RgSKpLhaE=; b=YxcN3GAUlR5jaBeCgQNg2skEcB
 n3lnLKnhSRKKJLNCSa5aX6chPf2A7v22KB11LVzdBDkuyFloyJzzoXhjbvHGVPAgbMJSnF4SIgpvB
 r/1ke/XvbD4gOObdFA43USQKMU+47rCGlGGKVGEj2/9U3ihR4mgCmJW+n8pOiG1ZSJic=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l4kKN9GVTY7tVAnUAm3deI7VYkuM9y1q71RgSKpLhaE=; b=kYIDGXx3NOjNG5WSt05mnyOItV
 XBTOYSbtX5o1YQkKoIJX3VYEZlgxhlan3IY/zPtUrhV2l4B2saUsuO8h/EQFrB229Jf+nAjmx9oHB
 dStDqiyPUeL3HtVbn314WaVWbSiscCVYN62t62n5kWZYn1a1knoKpq1GWnTDly8mnel4=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgKrA-000000004fR-14Ko for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:50:09 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso836538f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 03:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798026602; x=1798631402; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=l4kKN9GVTY7tVAnUAm3deI7VYkuM9y1q71RgSKpLhaE=;
 b=fO+MXQPWaGzW3pHq7SQl9rDta4KVn/oGxpSMwS7Flqnoh1DbetpeF7jlLxuEXf7Kle
 b/b73eI7lciZ71gPmYS6sHv0/BKSM5gixHGB+GO0+g+64rc/wJIAMnTBobZNl3PWcpJL
 RF/eoYpcgEfumh/9TfYIxmdMscWhBSUWvQl/qo7QA2GeJ2Yv0WA97E2k4YjpcQ2BtPrs
 3imtiUiTzQx8+z2rImnice4nVnO88L+xRu8i/3Pww+kX28hWtLsL+BkKS1VlCqwfrMVr
 BdUqLZv0BeAiVgx7YGpiIWK4zlC0OahN55L2Mz662XKKFr9lh/lbjTLQnLciY/raPFxE
 hIqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026602; x=1798631402;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=l4kKN9GVTY7tVAnUAm3deI7VYkuM9y1q71RgSKpLhaE=;
 b=vcYG43oYvk3YZFIgB6YliP0BT0+VZ+lbn+kvelqvphAQlR0kIC7iV73p/Sddb8li+B
 kaLIDVzjDrEKmVXtmJmOkHMI56KpCsZ2+6qOVj40ykGBtWJb8AuBGRGENibmgA6hs+AJ
 mV9XbtbkEflX3oleS47Glixfkh4reVPSCa5YXM2xh25JoBhs/98HbdjLpE/V5VT1W2mE
 hO0aIqIyGyX37p3dMQyTdckSECevRGAjuf6/PH0zM09mdM+jIPn1PjisqZrVhBdvul/H
 O7KmulLRNd/jJncMSE6KTdLbZHy2Gtdy4Mi2bcNf/AFj8M+6ZQYmfOH5T2sfRA2Q5FPJ
 sWFg==
X-Gm-Message-State: AB4q+uFsA46sV7f6bSQj3iFB5OGGM8hDGl4ZOIDG9472Gds3MAjau60H
 Dq3YTweUyL2SkpSFHGbYNcrzd6gMISzVsJ7Mp3aVIfddUmun9ecdwpEyzIfcpylzqh1k8obyVq4
 RGJGxt2Kgeao3A+3QN4+oLKuJ4ovaVOVPOTmpdq25MXtKITSlslLNMhKvWzAgDnq95R9/7TwvXQ
 jQW2qulg==
X-Gm-Gg: AZFdTZdA+QH1tab44bK9N6soxXVedAZlsjBXjIb/96h7eOZTkHo0RV+OCKlM/L/p6Y3
 8INkUlm6Tx9BJDHtA/6kl9lrtxRSaQ8xLuEOmvn/MVew47LNMvToAEAqLEvf0mEGF9aCR9e9EJD
 qYIcnkNtSCGD94FZYDWteZm8bfqABCTV7HgZuT8CHCjzUL7Le7osQewKRmdIyfnkzDWdRJOSgE0
 +Bh07Fsrw9tZROIBzhyO3ARa7/UUfvBpSI2+v/eU99diGSKPmOH+K1qfHDQ4a/odTqiVurRKKm3
 skdwZTPQIVERjU/7uifWBaT2zZm4RKbHSJQC4EZ1cXBQY7vgLK4CTrMKsV4o7m7YuBLVGeU9zw7
 I9foYW/l2h8zz3G9LsO7AMCnza/KirDWXlLap3LYcfhcYEQlrkuIHXJAy+GbyqnXwe97Whty6er
 QBQ12F6WapRkxD7buLee2TJpkXQHTtQySfmH2Q+tC0PDJ9Op6OayfydlxgXDS/W90rj6YShvuEv
 0y56fv71cd4g0xni7vCB+JtFPO3iNAGr09ZAqFfWSVItHvo5m1XHQXlWAJ44vxGp/Wxzl2O62or
 cN+/oJ9sr7/ApSc4gnpX65OVIPzEod2Dm8tU4rHloFPJCEqrxT+ED+koqy3/zKq7esJFrRGSCPj
 bfRzf0QiWUIp6dTXLXFyfcenqGn2BlZ6QYbP0j3VIoqHhPjFzQGMPK4UvNnr6pkx+FoG3F0RBpu
 baYhayILWkfFOkzGNXUqD46O5lUeRI7+o82xxEXehw
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id
 ffacd0b85a97d-4f042fa8e31mr9044772f8f.3.1798026601260; 
 Wed, 23 Dec 2026 03:50:01 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef510accc5sm31325111f8f.59.2026.12.23.03.50.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:50:00 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 11:49:59 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ibefd744058dbda526527005e9e749cd8548bdf53
X-Gerrit-Change-Number: 2455
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2455?usp=email>
X-Gerrit-Commit: 5a746331f7227a42997eeb6f08e42afe182f49a7
In-Reply-To: <gerrit.1797861053000.Ibefd744058dbda526527005e9e749cd8548bdf53@gerrit.openvpn.net>
References: <gerrit.1797861053000.Ibefd744058dbda526527005e9e749cd8548bdf53@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODYxMDUzMDAwLkliZWZkNzQ0MDU4ZGJkYTUyNjUyNzAwNWU5ZTc0OWNkODU0OGJkZjUzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <94aa909aad6c346049dbb0e9d37168307239922e-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgKrA-000000004fR-14Ko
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8775920987885743527=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8775920987885743527==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="BI/XJgcCRbA="; charset=UTF-8

--BI/XJgcCRbA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#4) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
455?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: options_parse: Chang=
e index parameter of check_push_update_option_flags to size_t
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options_parse: Change ind=
ex parameter of check_push_update_option_flags to size_t

This avoids sign =
conversion warnings=2E

Change-Id: Ibefd744058dbda526527005e9e749cd8548bdf5=
3
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razv=
an Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2455
Message-Id: <20261222220529=2E26086-1-gert@greenie=2Em=
uc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esource=
forge=2Enet/msg42885=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=
=2Ede>
---
M src/openvpn/options_parse=2Ec
M src/openvpn/options_util=2Ec
M=
 src/openvpn/options_util=2Eh
M tests/unit_tests/openvpn/test_push_update_m=
sg=2Ec
4 files changed, 4 insertions(+), 13 deletions(-)


  git pull ssh:/=
/gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/55/2455/4

diff --git a/=
src/openvpn/options_parse=2Ec b/src/openvpn/options_parse=2Ec
index 404f914=
=2E=2Ee0a8887 100644
--- a/src/openvpn/options_parse=2Ec
+++ b/src/openvpn/=
options_parse=2Ec
@@ -521,7 +521,7 @@
         CLEAR(p);
         ++line_nu=
m;
         uint64_t push_update_option_flags =3D 0;
-        int i =3D 0;
=
+        size_t i =3D 0;
 
         /* skip leading spaces matching the beh=
aviour of parse_line */
         while (isspace(line[i]))
diff --git a/src/=
openvpn/options_util=2Ec b/src/openvpn/options_util=2Ec
index 23fdac7=2E=2E=
fbf2bed 100644
--- a/src/openvpn/options_util=2Ec
+++ b/src/openvpn/options=
_util=2Ec
@@ -211,13 +211,8 @@
                                            =
"route-metric", "topology",
                                            "tu=
n-mtu", "keepalive" };
 
-#if defined(__GNUC__) || defined(__clang__)
-#pra=
gma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"=

-#endif
-
 bool
-check_push_update_option_flags(char *line, int *i, uint64=
_t *flags)
+check_push_update_option_flags(char *line, size_t *i, uint64_t =
*flags)
 {
     *flags =3D 0;
     bool opt_is_updatable =3D false;
@@ -278=
,10 +273,6 @@
     return true;
 }
 
-#if defined(__GNUC__) || defined(__cl=
ang__)
-#pragma GCC diagnostic pop
-#endif
-
 bool
 apply_pull_filter(const=
 struct options *o, char *line)
 {
diff --git a/src/openvpn/options_util=2E=
h b/src/openvpn/options_util=2Eh
index 5226a6f=2E=2Ee9c037d 100644
--- a/sr=
c/openvpn/options_util=2Eh
+++ b/src/openvpn/options_util=2Eh
@@ -112,6 +11=
2,6 @@
  *         - The `line` parameter is empty or `NULL`=2E
  *        =
 - The `?` flag is absent and the option is not updatable=2E
  */
-bool che=
ck_push_update_option_flags(char *line, int *i, uint64_t *flags);
+bool che=
ck_push_update_option_flags(char *line, size_t *i, uint64_t *flags);
 
 #en=
dif /* ifndef OPTIONS_UTIL_H_ */
diff --git a/tests/unit_tests/openvpn/test=
_push_update_msg=2Ec b/tests/unit_tests/openvpn/test_push_update_msg=2Ec
in=
dex a93f916=2E=2E08e007d 100644
--- a/tests/unit_tests/openvpn/test_push_up=
date_msg=2Ec
+++ b/tests/unit_tests/openvpn/test_push_update_msg=2Ec
@@ -42=
,7 +42,7 @@
     while (buf_parse(buf, ',', line, sizeof(line)))
     {
   =
      uint64_t push_update_option_flags =3D 0;
-        int i =3D 0;
+     =
   size_t i =3D 0;
 
         if (is_update || options->pull_filter_list)
 =
        {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
55?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpat=
chset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ibefd=
744058dbda526527005e9e749cd8548bdf53
Gerrit-Change-Number: 2455
Gerrit-Patc=
hSet: 4
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Re=
viewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83z=
van Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-deve=
l@lists=2Esourceforge=2Enet>

--BI/XJgcCRbA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #4</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2455?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">options_parse: Change index parameter of check_push_update_option_flags=
 to size_t<br><br>This avoids sign conversion warnings=2E<br><br>Change-Id:=
 Ibefd744058dbda526527005e9e749cd8548bdf53<br>Signed-off-by: Frank Lichtenh=
eld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2455<br>Message-Id: &lt;20261222220529=2E26086-1-gert@greenie=2Emuc=2Ede=
&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcef=
orge=2Enet/msg42885=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=
=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/options_parse=2Ec<br>M src/openvpn/=
options_util=2Ec<br>M src/openvpn/options_util=2Eh<br>M tests/unit_tests/op=
envpn/test_push_update_msg=2Ec<br>4 files changed, 4 insertions(+), 13 dele=
tions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace=
,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:2=
9418/openvpn refs/changes/55/2455/4</pre><pre style=3D"font-family: monospa=
ce,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/option=
s_parse=2Ec b/src/openvpn/options_parse=2Ec</span><br><span>index 404f914=
=2E=2Ee0a8887 100644</span><br><span>--- a/src/openvpn/options_parse=2Ec</s=
pan><br><span>+++ b/src/openvpn/options_parse=2Ec</span><br><span>@@ -521,7=
 +521,7 @@</span><br><span>         CLEAR(p);</span><br><span>         ++li=
ne_num;</span><br><span>         uint64_t push_update_option_flags =3D 0;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        int i =3D 0;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        size_t i =3D 0=
;</span><br><span> </span><br><span>         /* skip leading spaces matchin=
g the behaviour of parse_line */</span><br><span>         while (isspace(li=
ne[i]))</span><br><span>diff --git a/src/openvpn/options_util=2Ec b/src/ope=
nvpn/options_util=2Ec</span><br><span>index 23fdac7=2E=2Efbf2bed 100644</sp=
an><br><span>--- a/src/openvpn/options_util=2Ec</span><br><span>+++ b/src/o=
penvpn/options_util=2Ec</span><br><span>@@ -211,13 +211,8 @@</span><br><spa=
n>                                            &quot;route-metric&quot;, &qu=
ot;topology&quot;,</span><br><span>                                        =
    &quot;tun-mtu&quot;, &quot;keepalive&quot; };</span><br><span> </span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defi=
ned(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma=
 GCC diagnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#=
pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-</span><br><span> bool</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-check_push_update_option_flags(char *line, int *i, =
uint64_t *flags)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+che=
ck_push_update_option_flags(char *line, size_t *i, uint64_t *flags)</span><=
br><span> {</span><br><span>     *flags =3D 0;</span><br><span>     bool op=
t_is_updatable =3D false;</span><br><span>@@ -278,10 +273,6 @@</span><br><s=
pan>     return true;</span><br><span> }</span><br><span> </span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__cla=
ng__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diag=
nostic pop</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> bool</sp=
an><br><span> apply_pull_filter(const struct options *o, char *line)</span>=
<br><span> {</span><br><span>diff --git a/src/openvpn/options_util=2Eh b/sr=
c/openvpn/options_util=2Eh</span><br><span>index 5226a6f=2E=2Ee9c037d 10064=
4</span><br><span>--- a/src/openvpn/options_util=2Eh</span><br><span>+++ b/=
src/openvpn/options_util=2Eh</span><br><span>@@ -112,6 +112,6 @@</span><br>=
<span>  *         - The `line` parameter is empty or `NULL`=2E</span><br><s=
pan>  *         - The `?` flag is absent and the option is not updatable=2E=
</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
bool check_push_update_option_flags(char *line, int *i, uint64_t *flags);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool check_push_updat=
e_option_flags(char *line, size_t *i, uint64_t *flags);</span><br><span> </=
span><br><span> #endif /* ifndef OPTIONS_UTIL_H_ */</span><br><span>diff --=
git a/tests/unit_tests/openvpn/test_push_update_msg=2Ec b/tests/unit_tests/=
openvpn/test_push_update_msg=2Ec</span><br><span>index a93f916=2E=2E08e007d=
 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_push_update_msg=
=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_push_update_msg=2E=
c</span><br><span>@@ -42,7 +42,7 @@</span><br><span>     while (buf_parse(b=
uf, &#39;,&#39;, line, sizeof(line)))</span><br><span>     {</span><br><spa=
n>         uint64_t push_update_option_flags =3D 0;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        int i =3D 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        size_t i =3D 0;</span><br><span> =
</span><br><span>         if (is_update || options-&gt;pull_filter_list)</s=
pan><br><span>         {</span><br></pre><p>To view, visit <a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2455?usp=3Demail">change 2455</a>=2E =
To unsubscribe, or for help writing mail filters, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsc=
ope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2455?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"displa=
y:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit=
-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ibefd=
744058dbda526527005e9e749cd8548bdf53 </div>
<div style=3D"display:none"> Ge=
rrit-Change-Number: 2455 </div>
<div style=3D"display:none"> Gerrit-PatchSe=
t: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &l=
t;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--BI/XJgcCRbA=--


--===============8775920987885743527==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8775920987885743527==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8775920987885743527==--

