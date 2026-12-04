Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2CE606A32C
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 18:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=T1NsFpMd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ad5Pl/xL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gShnVcNX;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=b7KP6jf0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hIVsUaqFweaSZ5BuNsWi8EO/oyCy1jo6SkKWnSMm6iY=; b=T1NsFpMdzp12gBLM3nydBNK5eH
	rytFnotXCon6UhotwTTyTrxBxpEYaD0hyWPt9rIxj3B6LZI6tDQAu1KKsRwMfu6i1EM9Cav2ykhFZ
	afWdT2QmpLSpKRdOf8sVO0LcYxLQVqkZjPHlUHyvbXaaP2LufN01PMXaptANd5/kcUXA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZXmm-000000006V6-1iip;
	Fri, 04 Dec 2026 18:13:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZXmj-000000006Ur-3SFh
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 18:13:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=E4BliXghLjPmOMNSb526wH/hNFCrFmqQFfdL7hLPaBk=; b=Ad5Pl/xLcwI206qo30EDW1x0sn
 uQUSsjRsY/KVCbN7+IvVcAWA4OXxHuXm3hpq+bgz0FXeqyRo/p8tKppUXyJhOhIN5fO4qaNX/8hE0
 FPFuidrjRJ7lcgkHTYbo0cVaQpkeK3y7fBmebDZXjeomxNgsJ6f+zFAwQpI9eO18p/1U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=E4BliXghLjPmOMNSb526wH/hNFCrFmqQFfdL7hLPaBk=; b=gShnVcNXwep3cNelvOwGC/K3UN
 B9ZO47LUQWqkwWwAn9dO9+d/JpVlibKy+Uly8umXyImDEjVh9QISsSwDyG7zbP8LFuCoRrPOkNlRV
 FGUdxekSr1G3GbrCnGKx1mVAkbc7hXpr7VWMyARtBpzyOjuPqQD/FDFG+Xqz7BOyG6fA=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZXmh-000000008Pv-446f for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 18:13:29 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso11424675e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 10:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796408001; x=1797012801; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=E4BliXghLjPmOMNSb526wH/hNFCrFmqQFfdL7hLPaBk=;
 b=b7KP6jf0jNd8GYJAKu0B4sKZOO397jQ8HrqTh+ITWFEPwSObiVzyO+BEBeUmPTAT+G
 MhJmjs/R5Vfn0q/2lgoMqBdWzS2rg+6EvR53g9pE/RXsvB2Nb4e6+cUvticLm6xDbA94
 ZpKErk2JbEUVT31xA1UBKs41V+vDlKA6rZqNlmFcAtIf8HgRgxElHIhrn2sfi2Ey/YgD
 gxSY5ZTLhUJg8ke/+jWMq55XAptwu3TyCKqEuBN5TNJDlUCUD1icfISRj3Yjodpn1MQo
 22Zrb5AAce/Qqs2AR6P5ndAKdQdsbjuG5VgtE8LAdpoRhbS0CYTFTT1nQGWKwt6DtNgJ
 IfvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796408001; x=1797012801;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=E4BliXghLjPmOMNSb526wH/hNFCrFmqQFfdL7hLPaBk=;
 b=nmvNxyozc25c9iU9FnZd5U+SiyXKljkYGeMbamwFnaFJkr+RqXMI3MV3xtdmq36LpG
 bTuv1Fb2I7lIrmvtynUzGxPZ/YDG1DBWYlzlv18wsVcwOXhe5eBz+Qkvf5IV1UnsdyTG
 1VJQRxX/lU+AS5LOXQVXT1vjceVAMctBKM02arxf8s33NW+B6Fi62T2/SNukxcQ2Ou72
 iBPaYLCeLQhCeZocrSYMgxhT6GCU1fW3oOru5w2s+wZngnfa1jRdZkVPTH4Zh/48syHL
 VwOs6SGpnL8dtC0xVwg1XPT0UoYCttJPOF4yYQYspDHLcBT2usokcBp4OHU2UJzj7VIr
 3dzA==
X-Gm-Message-State: APuU4Z+WHRAUWrF9W2Mpft5JbgV49ejUoc45ixw45OHlo9p4xfoa8y+E
 KrL9Uv9mUWsygIOIT8uLLZX+aF1NbtIjtI/eAtgFCW9cc5foS5AZ2ZKcudfkUsi+y4QpywLy7cO
 DML41dAfNlft7nMe6uD6VViGk2+7RMS64OP0A3JUhhmmHMYaqp7DR740tbCp7Nu15jSoR
X-Gm-Gg: AZFdTZe+YC1ZQ+fcYbYJiQKWjHzhur/68JCWYWbJ6SQt+++wz0TzWOBRr4g8bX6GvAA
 57oyx5OVQ6IxK7RMcMUowhXoJB8ghI8Am3EdYn7xheIC8rkJOuOLwYXooKo36UKQ9IwPT4Y9sGV
 1dpB9F+c1fWl7EOA46uphGSFnB1t8QMRIp+SLQDLM6dCdsFW1XrNm2kACOxYIRHZbV2dHF3YjR1
 9hIVEMq+4tCas53iU0iVRywMB3h4O27qZtUqeijJ5EdDZXJcpsdwG1vQyIZm2Q/VIdq4CLCxd0c
 s1taHnkcdVDyqaDuBWexyD9FXWyBTSoUwuwc9Kjlw99qHaRjPD3skhS3ScmxIDW9dB9P/EF9gUs
 h5oPyStMR8nl1ORHgewTXso5OIUDJKnQRZRrOfBU61V3+CoPIA768Dl3YqJtJEQR8H8tLuQ3QpJ
 taLbK1Vrv5z1C8l5iQzuZpkjPJ8Np+Eo4QiMMOqU5hR9hkF62GjtfAt4fwoNPAm2QpMJDolMUvM
 fPakeNJgvcIuJgAz5GgKf1IHqCdX6BwnSNgGlHNfJueWQFdW8uHhF44tbWjsd4oofTTCYufvzpE
 KHNWbEP4HjOOVO9ggNXO3+wBwHwSYiE70RZUz1gTYfG8kjska6mmiIu2wkwvVwlpUQJ8XRd5iLL
 zyjADeCGiF/lETew3lmz1a4eyEt/QOKlN35WLTMP9RiKfnn+7vNUHHw96cxzxkvdV1mR+8v6T61
 tiSh7ks44pMj3tJA==
X-Received: by 2002:a05:600c:1f94:b0:4bb:5d39:95fa with SMTP id
 5b1f17b1804b1-4bbeb8c9d32mr57420825e9.12.1796408001209; 
 Fri, 04 Dec 2026 10:13:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea285924sm75340295e9.6.2026.12.04.10.13.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 10:13:20 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 18:13:19 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I565d5c69e4082c8fb678597313708349a0abb7f6
X-Gerrit-Change-Number: 2396
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2396?usp=email>
X-Gerrit-Commit: d242e41a1b07c06deba734785453db45fa261df9
In-Reply-To: <gerrit.1796235286000.I565d5c69e4082c8fb678597313708349a0abb7f6@gerrit.openvpn.net>
References: <gerrit.1796235286000.I565d5c69e4082c8fb678597313708349a0abb7f6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjM1Mjg2MDAwLkk1NjVkNWM2OWU0MDgyYzhmYjY3ODU5NzMxMzcwODM0OWEwYWJiN2Y2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <23d1e0ddb75d9439e6a03f461c9197e8cdd1bd7a-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZXmh-000000008Pv-446f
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7753820804694604049=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7753820804694604049==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="NXSg/lNd0eM="; charset=UTF-8

--NXSg/lNd0eM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru, 

I'd like you=
 to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2396?usp=3Demail

to look at the new patch set (#3)=2E

The fol=
lowing approvals got outdated and were removed:
Code-Review+2 by Frank Lich=
tenheld


Change subject: Backport extra_certs_file bugfix + MS bool workar=
ound to 2=2E6
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


Backport extra_certs_file bugfix + MS bool workaround to 2=2E6

2=2E6 cur=
rently does not build in GHA anymore because (newly added)
microsoft warnin=
gs break -Werror builds=2E

Backport commit a1cd0cf8a97b (which is a real b=
ugfix for
check_file_access_inline(options->extra_certs_file_inline=2E=2E=
=2E)
and commit d8e22c519190 (which is correct code that triggers new
boole=
an related warnings)=2E

Both fixes originally written by Razvan Cojocaru=
=2E

Change-Id: I565d5c69e4082c8fb678597313708349a0abb7f6
Signed-off-by: Ge=
rt Doering <gert@greenie=2Emuc=2Ede>
Acked-by: Frank Lichtenheld <frank@lic=
htenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2396=

Message-Id: <20261204142711=2E10920-1-gert@greenie=2Emuc=2Ede>
URL: https:=
//www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42468=
=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/ope=
nvpn/options=2Ec
M src/openvpn/ssl=2Ec
2 files changed, 2 insertions(+), 2 =
deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/c=
hanges/96/2396/3

diff --git a/src/openvpn/options=2Ec b/src/openvpn/option=
s=2Ec
index 56041bb=2E=2E18efe41 100644
--- a/src/openvpn/options=2Ec
+++ b=
/src/openvpn/options=2Ec
@@ -4087,7 +4087,7 @@
     errs |=3D check_file_ac=
cess_inline(options->cert_file_inline, CHKACC_FILE,
                       =
               options->cert_file, R_OK, "--cert");
 
-    errs |=3D check_=
file_access_inline(options->extra_certs_file, CHKACC_FILE,
+    errs |=3D c=
heck_file_access_inline(options->extra_certs_file_inline, CHKACC_FILE,
    =
                                  options->extra_certs_file, R_OK,
        =
                              "--extra-certs");
 
diff --git a/src/openvpn/=
ssl=2Ec b/src/openvpn/ssl=2Ec
index 2f48af4=2E=2E5402463 100644
--- a/src/o=
penvpn/ssl=2Ec
+++ b/src/openvpn/ssl=2Ec
@@ -2455,7 +2455,7 @@
     free(mu=
lti->remote_ciphername);
     multi->remote_ciphername =3D
         options=
_string_extract_option(options, "cipher", NULL);
-    multi->remote_usescom=
p =3D strstr(options, ",comp-lzo,");
+    multi->remote_usescomp =3D (strst=
r(options, ",comp-lzo,") !=3D NULL);
 
     /* In OCC we send '[null-cipher=
]' instead 'none' */
     if (multi->remote_ciphername

-- 
To view, visit =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3Demail
To unsubscribe,=
 or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
=
Gerrit-Branch: release/2=2E6
Gerrit-Change-Id: I565d5c69e4082c8fb6785973137=
08349a0abb7f6
Gerrit-Change-Number: 2396
Gerrit-PatchSet: 3
Gerrit-Owner: G=
ert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--NXSg/lNd0eM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to this change=2E</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3Demail">View Change</a></p>=
<p>The following approvals got outdated and were removed:
Code-Review+2 by =
Frank Lichtenheld</p><pre class=3D"blocks" style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;">Backport extra_certs_file bugfix + MS bo=
ol workaround to 2=2E6<br><br>2=2E6 currently does not build in GHA anymore=
 because (newly added)<br>microsoft warnings break -Werror builds=2E<br><br=
>Backport commit a1cd0cf8a97b (which is a real bugfix for<br>check_file_acc=
ess_inline(options-&gt;extra_certs_file_inline=2E=2E=2E)<br>and commit d8e2=
2c519190 (which is correct code that triggers new<br>boolean related warnin=
gs)=2E<br><br>Both fixes originally written by Razvan Cojocaru=2E<br><br>Ch=
ange-Id: I565d5c69e4082c8fb678597313708349a0abb7f6<br>Signed-off-by: Gert D=
oering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Acked-by: Frank Lichtenheld &lt;f=
rank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2396<br>Message-Id: &lt;20261204142711=2E10920-1-gert@greenie=2Em=
uc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2E=
sourceforge=2Enet/msg42468=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@g=
reenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/options=2Ec<br>M src/openvpn/=
ssl=2Ec<br>2 files changed, 2 insertions(+), 2 deletions(-)<br><br></pre><p=
re class=3D"blocks" style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/change=
s/96/2396/3</pre><pre style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;"><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/opti=
ons=2Ec</span><br><span>index 56041bb=2E=2E18efe41 100644</span><br><span>-=
-- a/src/openvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec<=
/span><br><span>@@ -4087,7 +4087,7 @@</span><br><span>     errs |=3D check_=
file_access_inline(options-&gt;cert_file_inline, CHKACC_FILE,</span><br><sp=
an>                                      options-&gt;cert_file, R_OK, &quot=
;--cert&quot;);</span><br><span> </span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    errs |=3D check_file_access_inline(options-&gt;extra_certs_=
file, CHKACC_FILE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   errs |=3D check_file_access_inline(options-&gt;extra_certs_file_inline, =
CHKACC_FILE,</span><br><span>                                      options-=
&gt;extra_certs_file, R_OK,</span><br><span>                               =
       &quot;--extra-certs&quot;);</span><br><span> </span><br><span>diff -=
-git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec</span><br><span>index 2f48=
af4=2E=2E5402463 100644</span><br><span>--- a/src/openvpn/ssl=2Ec</span><br=
><span>+++ b/src/openvpn/ssl=2Ec</span><br><span>@@ -2455,7 +2455,7 @@</spa=
n><br><span>     free(multi-&gt;remote_ciphername);</span><br><span>     mu=
lti-&gt;remote_ciphername =3D</span><br><span>         options_string_extra=
ct_option(options, &quot;cipher&quot;, NULL);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    multi-&gt;remote_usescomp =3D strstr(options, &=
quot;,comp-lzo,&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    multi-&gt;remote_usescomp =3D (strstr(options, &quot;,comp-lzo,&quo=
t;) !=3D NULL);</span><br><span> </span><br><span>     /* In OCC we send &#=
39;[null-cipher]&#39; instead &#39;none&#39; */</span><br><span>     if (mu=
lti-&gt;remote_ciphername</span><br></pre><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3Demail">change 2396</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"displa=
y:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit=
-Branch: release/2=2E6 </div>
<div style=3D"display:none"> Gerrit-Change-Id=
: I565d5c69e4082c8fb678597313708349a0abb7f6 </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Number: 2396 </div>
<div style=3D"display:none"> Gerrit-=
PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Gert Doering =
&lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>

</body></html>
--NXSg/lNd0eM=--


--===============7753820804694604049==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7753820804694604049==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7753820804694604049==--

