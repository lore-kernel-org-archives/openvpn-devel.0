Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF25606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 18:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=M6WQxQuU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JpmTinoP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CRVQRWnJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BQt5gNkg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bF3GgwDx/W5IGmT0NeZUz1XvpTIs2XM1PXPh0MKXNsw=; b=M6WQxQuULY6HniB/uPM5S/ZMaO
	leC6W4mvCv+c+Yng9Ftq1i8j62v3s2bKWlG+PBupkbApJF5O9dfs/4fTeC2g5L7BSlvtQtTNAilii
	BvrTjjlXG+6/AcxwkP4keuPXsZZ6lP5sk84kD9Gr3IEvbGMMK+Oa2VHHVPZ7q7QzolLU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZXml-000000004Bl-2eLZ;
	Fri, 04 Dec 2026 18:13:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZXmk-000000004Be-02Ys
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 18:13:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kooQPfFNjx8eSji6MkvoDSjSYZuHKkI3/z8M2lkjEU8=; b=JpmTinoPKcIUFqV5qYwSLKyXqN
 3SOwsOB6JiWcS2wxWsD5qbuhYoFq192KnKsoNX08cgB/xgGJUe02dBH0CffBvI/FgBgkov+68iBNq
 8f4Ya42kTDq4+s/P/Btm6PBB8YTju7ydLTsmzZo5zJrsY4G9jtPG9kOY+Mqacwmuq3ys=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kooQPfFNjx8eSji6MkvoDSjSYZuHKkI3/z8M2lkjEU8=; b=CRVQRWnJihv5sBKz9VdjVQv1yB
 H0Vms0MYy3u1rmc4ahHyfohUDaCnK28XVct3jW1fiSQVmIiDGIv44r7fB1P6ui4H+Mn+N8ZQ4mtY4
 1zNM3oMyVf9J2oMfRpNmDitieBjP1mXFkC9kLDo9HLurbwrgN+8nk2iQQS9HsBYxxQFc=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZXmi-000000000r4-2fom for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 18:13:29 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso11424795e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 10:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796408002; x=1797012802; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kooQPfFNjx8eSji6MkvoDSjSYZuHKkI3/z8M2lkjEU8=;
 b=BQt5gNkg0cKxcjjuGijY53zbFZJU8HXGRW95TDuBMt6eYU6sCYVpRytK161pxkDcQN
 tT9VHuoLEgZ2sp+9KwSzPtgM0AHDo3+UEj3xPs6eXyb7GMFIECnvj5nL3qfDHB24W0lL
 Pe//nJ5QvK0u31jXTuE3GElDLbHLH3tqdqLWppZwC0cmJ8nllb9yrCGRqQ04Px63iOOP
 gZr2KApt0/nZ0d7BUQlZaZUYG/yqAV3BifkFPvIBGSlzU7XzQ4HUOnY/q4HPk62qD+gb
 N3mO9bVtRWIKglWH5hmDCyco/ZJeLjQRhTNCOmo135VW9rodPt5FtdybyzU0zKJnEpGT
 16gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796408002; x=1797012802;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kooQPfFNjx8eSji6MkvoDSjSYZuHKkI3/z8M2lkjEU8=;
 b=o/UoPa19IuFzUHS0y2QbvUaAssM3F2lAWstsgHg9zrWNFKZ316EJV9OE43TijSczKy
 aaH/c+v2f9D7/9WLP+CAbwMqNVCSeXQTisQ/jdaYNrNjqzH5w1bV0N7er42mumcEh9lr
 3RLI6a4zKVwVqhHdT/L/X3ut8g17D+L84P/hecAObSgqadYs28415dPL3K1VFyyr/GM9
 /1ppWZFbMYU+tpuy4rkyyB+pLqh+AdsaE/8kbi0ah4UpLisDSIJdIQA4emuCt/XJclvC
 8K6HBdwsivV0m9j1wZh3wme50KLx7VJt01W7KoGQcn8taxMSgTQtqXwoi4auhrvn+yZS
 DJUw==
X-Forwarded-Encrypted: i=1;
 AL+hErFh5JjI9+FB5FblpYzxUETALkaIBpnPgKcBfo2qNbARZqACLALZcme0t28svfLpJIEVv597uKTBekJjiI3D@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9O0yZzuCLjJ+/pi0/Zyo6rCly01bJplLAWqGfqqUNJyoRaSf7a
 /rJmTtAgwkFR70sX3fK1RQg2NXL7WL8zJD7Xily4lmZrOQnwuA0nY8Mqj5cG25mVF1ZiH/KwsYF
 xLZpohrapB3umSHl/ogWgBz+AH8jyHieAMOlsWfH8PmkTNQRNpKaIXRJdzVNZ5fRTaKF7
X-Gm-Gg: AZFdTZe5Paluhxz35muSFWKYeHlVQUeVVnSv+SXn84g59jSyz84J2X9PDbsN+Ah16xO
 bxE0GhyTJnssbiflMc7Jkm+5BmeLZglaiiWm09Hog1D/VegwU3F+DD1CoDQ5AOHjz/zjvh1aTvF
 GAL5ZQ+TqhqFlGMpf9DCqmIqlp4NjxSxtZpQUx/BDek6xIFOHcKA0YM1J2alAnw/+o89xvrs/dL
 mplhl0g/SztKUGpWSUJj7Qd2ZrIFNKcI1p387Z2gONsMDXZWITpecRGjMZhinKdPIzRMSP5eXwu
 fgdZo+jf1hOMKNPbXfg8YyYWUammsMz0C9z8xgGQxWOdUo1m3U5oeggwYzGdaAMnmsNq9wKfHwV
 xRymVwyXp6YfKVPpp3AttnJGBFZlNYDl0Fg34ra8U5+4gGT4KXLsLXRaGkzi0BuLKPVDnemAG21
 avKgX4Y4yMNguW1OogYhqq2TzqOJsgVDODShcsnKVcfiM7E/sgLcJHbOARwPdLp+yczemLhE7qk
 QfE65NqcMj/OoXBib90qdT1iNi80PDrftFiNy19NafVUBx9GfMiCGXdXWXZg5mGPIB7qj5+ANbo
 4I91unlgWt9ZBHTfXMFwa60yVBI+NEm/e1ZHLFbj3ssraYxjuahonh3jyzGk1AgZtMcZEaBuq/T
 zOpRB6dUy0HaGfyQL/pYoQAt+J8DdvzwCGs3dFaBAoToOacWh/LNiza255QSPxLwSKMSu1D7DMA
 2udHSeNPhceG8lPA==
X-Received: by 2002:a05:600c:1d1d:b0:4bb:c0b7:6caa with SMTP id
 5b1f17b1804b1-4bbeb8bd6f5mr55246855e9.7.1796408001877; 
 Fri, 04 Dec 2026 10:13:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe003108asm164445075e9.1.2026.12.04.10.13.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 10:13:21 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 18:13:21 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I565d5c69e4082c8fb678597313708349a0abb7f6
X-Gerrit-Change-Number: 2396
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2396?usp=email>
X-Gerrit-Commit: d242e41a1b07c06deba734785453db45fa261df9
In-Reply-To: <gerrit.1796235286000.I565d5c69e4082c8fb678597313708349a0abb7f6@gerrit.openvpn.net>
References: <gerrit.1796235286000.I565d5c69e4082c8fb678597313708349a0abb7f6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjM1Mjg2MDAwLkk1NjVkNWM2OWU0MDgyYzhmYjY3ODU5NzMxMzcwODM0OWEwYWJiN2Y2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <23d1e0ddb75d9439e6a03f461c9197e8cdd1bd7a-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZXmi-000000000r4-2fom
Subject: [Openvpn-devel] [XS] Change in openvpn[release/2.6]: Backport
 extra_certs_file bugfix + MS bool workaround to 2.6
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7630358059699985842=="
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7630358059699985842==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="MGwzOP6uQVY="; charset=UTF-8

--MGwzOP6uQVY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2396?usp=3Demail )

Change subject: Backport extra_certs_file b=
ugfix + MS bool workaround to 2=2E6
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

Backport extra_certs_file bugfix + MS bool workaroun=
d to 2=2E6

2=2E6 currently does not build in GHA anymore because (newly ad=
ded)
microsoft warnings break -Werror builds=2E

Backport commit a1cd0cf8a9=
7b (which is a real bugfix for
check_file_access_inline(options->extra_cert=
s_file_inline=2E=2E=2E)
and commit d8e22c519190 (which is correct code that=
 triggers new
boolean related warnings)=2E

Both fixes originally written b=
y Razvan Cojocaru=2E

Change-Id: I565d5c69e4082c8fb678597313708349a0abb7f6
=
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
Acked-by: Frank Licht=
enheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2396
Message-Id: <20261204142711=2E10920-1-gert@greenie=2Emuc=
=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcefo=
rge=2Enet/msg42468=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=
=2Ede>
---
M src/openvpn/options=2Ec
M src/openvpn/ssl=2Ec
2 files changed,=
 2 insertions(+), 2 deletions(-)




diff --git a/src/openvpn/options=2Ec b=
/src/openvpn/options=2Ec
index 56041bb=2E=2E18efe41 100644
--- a/src/openvp=
n/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -4087,7 +4087,7 @@
     errs=
 |=3D check_file_access_inline(options->cert_file_inline, CHKACC_FILE,
    =
                                  options->cert_file, R_OK, "--cert");
 
- =
   errs |=3D check_file_access_inline(options->extra_certs_file, CHKACC_FIL=
E,
+    errs |=3D check_file_access_inline(options->extra_certs_file_inline=
, CHKACC_FILE,
                                      options->extra_certs_f=
ile, R_OK,
                                      "--extra-certs");
 
diff -=
-git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec
index 2f48af4=2E=2E5402463=
 100644
--- a/src/openvpn/ssl=2Ec
+++ b/src/openvpn/ssl=2Ec
@@ -2455,7 +245=
5,7 @@
     free(multi->remote_ciphername);
     multi->remote_ciphername =
=3D
         options_string_extract_option(options, "cipher", NULL);
-    m=
ulti->remote_usescomp =3D strstr(options, ",comp-lzo,");
+    multi->remote=
_usescomp =3D (strstr(options, ",comp-lzo,") !=3D NULL);
 
     /* In OCC w=
e send '[null-cipher]' instead 'none' */
     if (multi->remote_ciphername
=

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3De=
mail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Pr=
oject: openvpn
Gerrit-Branch: release/2=2E6
Gerrit-Change-Id: I565d5c69e408=
2c8fb678597313708349a0abb7f6
Gerrit-Change-Number: 2396
Gerrit-PatchSet: 3
=
Gerrit-Owner: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <fr=
ank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailb=
ox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet=
>

--MGwzOP6uQVY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2396?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Backport extra_certs_file bugfix +=
 MS bool workaround to 2=2E6<br><br>2=2E6 currently does not build in GHA a=
nymore because (newly added)<br>microsoft warnings break -Werror builds=2E<=
br><br>Backport commit a1cd0cf8a97b (which is a real bugfix for<br>check_fi=
le_access_inline(options-&gt;extra_certs_file_inline=2E=2E=2E)<br>and commi=
t d8e22c519190 (which is correct code that triggers new<br>boolean related =
warnings)=2E<br><br>Both fixes originally written by Razvan Cojocaru=2E<br>=
<br>Change-Id: I565d5c69e4082c8fb678597313708349a0abb7f6<br>Signed-off-by: =
Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Acked-by: Frank Lichtenheld=
 &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2396<br>Message-Id: &lt;20261204142711=2E10920-1-gert@green=
ie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@li=
sts=2Esourceforge=2Enet/msg42468=2Ehtml<br>Signed-off-by: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/options=2Ec<br>M src/op=
envpn/ssl=2Ec<br>2 files changed, 2 insertions(+), 2 deletions(-)<br><br></=
pre>
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;=
"><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</spa=
n><br><span>index 56041bb=2E=2E18efe41 100644</span><br><span>--- a/src/ope=
nvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><s=
pan>@@ -4087,7 +4087,7 @@</span><br><span>     errs |=3D check_file_access_=
inline(options-&gt;cert_file_inline, CHKACC_FILE,</span><br><span>         =
                             options-&gt;cert_file, R_OK, &quot;--cert&quot=
;);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    errs |=3D check_file_access_inline(options-&gt;extra_certs_file, CHKACC=
_FILE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    errs |=3D=
 check_file_access_inline(options-&gt;extra_certs_file_inline, CHKACC_FILE,=
</span><br><span>                                      options-&gt;extra_ce=
rts_file, R_OK,</span><br><span>                                      &quot=
;--extra-certs&quot;);</span><br><span> </span><br><span>diff --git a/src/o=
penvpn/ssl=2Ec b/src/openvpn/ssl=2Ec</span><br><span>index 2f48af4=2E=2E540=
2463 100644</span><br><span>--- a/src/openvpn/ssl=2Ec</span><br><span>+++ b=
/src/openvpn/ssl=2Ec</span><br><span>@@ -2455,7 +2455,7 @@</span><br><span>=
     free(multi-&gt;remote_ciphername);</span><br><span>     multi-&gt;remo=
te_ciphername =3D</span><br><span>         options_string_extract_option(op=
tions, &quot;cipher&quot;, NULL);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    multi-&gt;remote_usescomp =3D strstr(options, &quot;,comp-l=
zo,&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    mult=
i-&gt;remote_usescomp =3D (strstr(options, &quot;,comp-lzo,&quot;) !=3D NUL=
L);</span><br><span> </span><br><span>     /* In OCC we send &#39;[null-cip=
her]&#39; instead &#39;none&#39; */</span><br><span>     if (multi-&gt;remo=
te_ciphername</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3Demail">change 2396</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-=
Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: release=
/2=2E6 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I565d5c69e4082=
c8fb678597313708349a0abb7f6 </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Number: 2396 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </di=
v>
<div style=3D"display:none"> Gerrit-Owner: Gert Doering &lt;gert@greenie=
=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;ra=
zvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></=
html>
--MGwzOP6uQVY=--


--===============7630358059699985842==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7630358059699985842==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7630358059699985842==--

