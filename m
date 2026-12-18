Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F25606A32E
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FfCz9aGX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=I6krw2k0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=P6SGpUq8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=TFx+dnrK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dODlX8/tAnaUhQJXr6SULVKidzF1myCKSkaoJO23yJ0=; b=FfCz9aGXWdPhu5ZsrhhIH5RUPs
	K7JBPfmzDBEsONf3GxP0C44emR9e60JsziNjHHMmmEOTRVVqp9rfgU0v8UJuAnNUao/kO/VmpUUcW
	vGVrsfaKX7gWfaxbGz6mMb71u4Hdk18HCGWgqQZFitbWenUVd+dwYq9Igusb60/e15gg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeVQA-000000002YG-41N7;
	Fri, 18 Dec 2026 10:42:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeVQ9-000000002YA-2BFp
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 10:42:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=a7kTyk1COsIzhWeRii/auvKRh1V7Bmtu1Wm2OgAFAgs=; b=I6krw2k0xIErne9+ytfRXechCO
 znwADrPv72u6vAAu6BVlx5zwEwzyo01NnQ8E/L0eLi04ldun0RTXWfBlGPIzgDQQOTYpfLPk0B9/c
 Xtn+Nrzdb0oblUP1GUX84gIcFYsOi0COLpEB5ZmgAiey2MLDHS7UqlvpEqZx6skvmq24=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=a7kTyk1COsIzhWeRii/auvKRh1V7Bmtu1Wm2OgAFAgs=; b=P6SGpUq8PavpmFAkvKIWuEKFNk
 8wYmqmMRnNRGBiIKTuQHPJnzx7DSFggNkPhWmgFHOCiBgnRBsE5xmf9z6xToPpZQpf4JcCgaFBvYb
 u+/82sR5hq1anofUaNKrO0da1pE4oUEArO6urpbjyAoqTePQ5fsVI1jmB1FgC9+t0fLE=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeVQ8-000000003OX-3RCL for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 10:42:41 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso4306845e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 02:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797590554; x=1798195354; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=a7kTyk1COsIzhWeRii/auvKRh1V7Bmtu1Wm2OgAFAgs=;
 b=TFx+dnrK1LGJLzRcVRKiO4ruhuee5pjopay8z14ADZmvPBK72SKI0BOq6WEEsj8OSx
 Pa8gZBIVZgbWbFXk/4Gxy5MoZCxVlk3slvFZ9RB+5ccm6wfKdOwyuuJWBoYvhHaBLQ40
 zrt/37duPvO6uypASSF+XpykfLMHKpsdHx4+RK35TsmeF1c/AYahL5bH3iXoMxXNTC2H
 +UABKL/LypP5HinZGvUA/jFEimgFyLJMqTfNq8A5BIde7Mj3A5SkVEA5u6arIgOtIka0
 oHGyWXrx8/7itM5fS2YDfHwSd+6nJmeGpuK4ynRicrCiS9xwNeiy29qufH+QrGH0hTKt
 NqMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797590554; x=1798195354;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=a7kTyk1COsIzhWeRii/auvKRh1V7Bmtu1Wm2OgAFAgs=;
 b=sXanSZjBkpZJkkFIVOVAslpPCfFbePA8ECjQ87e9iOAz0ADsI2oumGbTF/4LZAuok7
 fPjcB2lGb6XzxhXdMot/4MG7XFq8DKM02frodnLJWIfBVSgEMX2vDBOeG+N/zlS9eI/A
 JK000sXa3kPw8daFEo34jvocibXhBO2UdqavPI6oX/VTZxszc04dMDh8s5Png073n1Tl
 7+q0Kf3FuFQ2WldbFHaKJwM+pAZnPaSRvuK7gwgJKtuBWtADJ/lhmjF8Xi8KNjcTW9FM
 raLIO0UjQyrwx5rNLpWfvllEPp+EPvCT0btqQkJb7/uOjL46NSI37Y/sSy7g9fqGJr8S
 kMtA==
X-Forwarded-Encrypted: i=1;
 AL+hErGfZ3V8emvtQHUV3gs8vbusQAkth272mEZTvfoBXk7nDFzykx61lXwBunL+YGDykF0tEVuUnOh91jd0v+Ba@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFJ0m5sA6K5HlVgTSgLpQM9icRp1lEcJcfDIinHa3JBSa7+XxDF
 A/z7lQYQ8JyjNnRMgI2VeZcQDrRn9Z1fGnEfxFyUZyTgzzJJlAMQWCLYHChoZSyW+aabFrltjmk
 nLcEGx7AiF8Vh999nraIFa/QC4uWvjC1lw2oO0PncTgMJASDED7P7oGX4eNbGMg1PfJv7
X-Gm-Gg: AZFdTZdN+siAaoMAQ/rlCe95sMhxvoepD3i+jHSozX5hwWNCBh8BBQxwNFJzgBKFdae
 muQkKywcfManzkIwiCPEwYXK8gVL3l1Kf4Pgmn0pMz4TDdRJHt5boLq1aJNZ38ueKvA9v6WTrwr
 2X+lplJw28S37mb8Xq3xfNAMJCywtzGox1yCnqrCulzE922fB3CzidRMWiTrb9Av2poV3A///X7
 4rSUDAIN6WhXYXDUpf2rH87wDCwWEPeeA/EHtrrMENG14cFKdGZ0OvTj+ObyaF6pBsgy1a1FvQ/
 9zJMoZFymOO2IsK6OCsPAfedytzb10ocuoCuOC6DD+bbEYTFp48CUcT8BDJNk256pGsouxD0cxJ
 IJKDvtNWJOq3ePZFqxyCp5p1AA5g6+CtTrWPtFe1+7OHvGApBUHPhLs32zcZDi19nqocbomc6z6
 aumAFScmwFc//mI6CU9DkbkK62kJnirhGlZg9Lkl1mN9FzjxCFZCOKznP6zX+LSugfWGHxLXy44
 SUK43jJSLfsOi9cpWB1Y9ZwmvxUwyHNDg60eM5XUphRspqV2/unaBfG/KufONS2eCr00Jk5BpWz
 ZZmfw3XSY1XFMT/vesFk68MTpQ5vdx/H3HOYA1O05IjYlpLDAA3WDNspoa+IIa99o9Wmgv2Nsvr
 UR/KlVht3pVijMnx61Rxr7UXpcwhnRDnYvpe2cRsQbwF77R+AutDRCg/sviYqMt7LTw97FMOBgQ
 IwnkO6ec4QfHConRT1+ClsDZTQzf6xldu1iGH17g==
X-Received: by 2002:a05:600c:8283:b0:4bd:8348:62c1 with SMTP id
 5b1f17b1804b1-4bd9e12966amr77975635e9.15.1797590554046; 
 Fri, 18 Dec 2026 02:42:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4aee05fsm30710625e9.4.2026.12.18.02.42.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:42:33 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 10:42:33 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id18f39e6310a85b372c638d982f6dfb79d697760
X-Gerrit-Change-Number: 2439
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2439?usp=email>
X-Gerrit-Commit: 992462beaa7acd739da6bc0d63b5c1426e56c0e1
In-Reply-To: <gerrit.1797367928000.Id18f39e6310a85b372c638d982f6dfb79d697760@gerrit.openvpn.net>
References: <gerrit.1797367928000.Id18f39e6310a85b372c638d982f6dfb79d697760@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzY3OTI4MDAwLklkMThmMzllNjMxMGE4NWIzNzJjNjM4ZDk4MmY2ZGZiNzlkNjk3NzYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c28537e9362bc8d96d5668a83650c995a10b04e8-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeVQ8-000000003OX-3RCL
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: options: let a
 later --crl-verify reset directory mode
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
Content-Type: multipart/mixed; boundary="===============3463114525565384879=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3463114525565384879==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="GfSoLnqk/oY="; charset=UTF-8

--GfSoLnqk/oY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2439?usp=3Demail )

Change subject: options: let a later --crl-=
verify reset directory mode
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

options: let a later --crl-verify reset directory mode

"c=
rl-verify <dir> dir" sets SSLF_CRL_VERIFY_DIR, but a later
"crl-verify <fil=
e>" only replaced the path and kept the flag=2E OpenVPN
then treated the CR=
L file as a CRL directory: the file was never
loaded, and the per-certifica=
te lookup of "<file>/<serial>" always
fails, which verify_check_crl_dir() t=
akes as "not revoked"=2E

In most setups the startup access check catches t=
his, because it
wants the "directory" to be executable, so OpenVPN refuses =
to start
with a confusing error=2E If the CRL file happens to have an execu=
te
bit, OpenVPN starts and accepts revoked certificates=2E

Clear the flag =
for every --crl-verify, so the last one wins, mode
included=2E

Tested with=
 a p2p TLS server and client (--dev null) and a revoked
client certificate:=
 with "crl-verify <dir> dir" followed by
"crl-verify crl=2Epem", OpenVPN us=
ed to refuse to start, or, with
crl=2Epem made executable, accepted the rev=
oked client=2E Now it starts,
loads crl=2Epem and rejects the revoked clien=
t while still accepting a
valid one=2E A single --crl-verify, and file foll=
owed by dir, behave as
before=2E

GitHub: closes OpenVPN/openvpn#1177
Assis=
ted-by: Claude Code:claude-opus-5-5
Change-Id: Id18f39e6310a85b372c638d982f=
6dfb79d697760
Signed-off-by: Robson Pereira <robsonapwork@gmail=2Ecom>
Acke=
d-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2439
Message-Id: <20261215221028=2E20848-1-gert@g=
reenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@list=
s=2Esourceforge=2Enet/msg42735=2Ehtml
Signed-off-by: Gert Doering <gert@gre=
enie=2Emuc=2Ede>
---
M src/openvpn/options=2Ec
1 file changed, 2 insertions=
(+), 0 deletions(-)




diff --git a/src/openvpn/options=2Ec b/src/openvpn/=
options=2Ec
index c8441f1=2E=2E8d0169d 100644
--- a/src/openvpn/options=2Ec=

+++ b/src/openvpn/options=2Ec
@@ -7307,6 +7307,8 @@
     else if (streq(p[=
0], "crl-verify") && p[1] && ((p[2] && streq(p[2], "dir")) || !p[2]))
     =
{
         VERIFY_PERMISSION(OPT_P_GENERAL | OPT_P_INLINE);
+        /* the=
 last --crl-verify wins, including its mode */
+        options->ssl_flags =
&=3D ~SSLF_CRL_VERIFY_DIR;
         if (p[2] && streq(p[2], "dir"))
       =
  {
             options->ssl_flags |=3D SSLF_CRL_VERIFY_DIR;

-- 
To view,=
 visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2439?usp=3Demail
To unsub=
scribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: Id18f39e6310a85b372c638d982f6dfb7=
9d697760
Gerrit-Change-Number: 2439
Gerrit-PatchSet: 2
Gerrit-Owner: Frank =
Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbo=
x=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>=


--GfSoLnqk/oY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2439?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">options: let a later --crl-verify =
reset directory mode<br><br>&quot;crl-verify &lt;dir&gt; dir&quot; sets SSL=
F_CRL_VERIFY_DIR, but a later<br>&quot;crl-verify &lt;file&gt;&quot; only r=
eplaced the path and kept the flag=2E OpenVPN<br>then treated the CRL file =
as a CRL directory: the file was never<br>loaded, and the per-certificate l=
ookup of &quot;&lt;file&gt;/&lt;serial&gt;&quot; always<br>fails, which ver=
ify_check_crl_dir() takes as &quot;not revoked&quot;=2E<br><br>In most setu=
ps the startup access check catches this, because it<br>wants the &quot;dir=
ectory&quot; to be executable, so OpenVPN refuses to start<br>with a confus=
ing error=2E If the CRL file happens to have an execute<br>bit, OpenVPN sta=
rts and accepts revoked certificates=2E<br><br>Clear the flag for every --c=
rl-verify, so the last one wins, mode<br>included=2E<br><br>Tested with a p=
2p TLS server and client (--dev null) and a revoked<br>client certificate: =
with &quot;crl-verify &lt;dir&gt; dir&quot; followed by<br>&quot;crl-verify=
 crl=2Epem&quot;, OpenVPN used to refuse to start, or, with<br>crl=2Epem ma=
de executable, accepted the revoked client=2E Now it starts,<br>loads crl=
=2Epem and rejects the revoked client while still accepting a<br>valid one=
=2E A single --crl-verify, and file followed by dir, behave as<br>before=2E=
<br><br>GitHub: closes OpenVPN/openvpn#1177<br>Assisted-by: Claude Code:cla=
ude-opus-5-5<br>Change-Id: Id18f39e6310a85b372c638d982f6dfb79d697760<br>Sig=
ned-off-by: Robson Pereira &lt;robsonapwork@gmail=2Ecom&gt;<br>Acked-by: Ra=
zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2439<br>Message-Id: &lt;20261215221028=2E20848=
-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/ope=
nvpn-devel@lists=2Esourceforge=2Enet/msg42735=2Ehtml<br>Signed-off-by: Gert=
 Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/options=2E=
c<br>1 file changed, 2 insertions(+), 0 deletions(-)<br><br></pre>
<pre sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff =
--git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>i=
ndex c8441f1=2E=2E8d0169d 100644</span><br><span>--- a/src/openvpn/options=
=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -7307=
,6 +7307,8 @@</span><br><span>     else if (streq(p[0], &quot;crl-verify&qu=
ot;) &amp;&amp; p[1] &amp;&amp; ((p[2] &amp;&amp; streq(p[2], &quot;dir&quo=
t;)) || !p[2]))</span><br><span>     {</span><br><span>         VERIFY_PERM=
ISSION(OPT_P_GENERAL | OPT_P_INLINE);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        /* the last --crl-verify wins, including its mode=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        options-=
&gt;ssl_flags &amp;=3D ~SSLF_CRL_VERIFY_DIR;</span><br><span>         if (p=
[2] &amp;&amp; streq(p[2], &quot;dir&quot;))</span><br><span>         {</sp=
an><br><span>             options-&gt;ssl_flags |=3D SSLF_CRL_VERIFY_DIR;</=
span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2439?usp=3Demail">change 2439</a>=2E To unsubscribe, or for hel=
p writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sch=
ema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http=
://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2439?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvp=
n </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div sty=
le=3D"display:none"> Gerrit-Change-Id: Id18f39e6310a85b372c638d982f6dfb79d6=
97760 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2439 </div>=

<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"displ=
ay:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"=
display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefor=
ge=2Enet&gt; </div>

</body></html>
--GfSoLnqk/oY=--


--===============3463114525565384879==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3463114525565384879==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3463114525565384879==--

