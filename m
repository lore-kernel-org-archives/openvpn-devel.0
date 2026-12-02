Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41E6606A68D
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kY5V8HRt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=A0iCORrv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=I9yItzG+;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=b+Vg6xIs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=Ju66Vt+Evl0JEzlHe9/e7pBoJ0Q6rwlZwHaShslOSF4=; b=kY5V8HRtwzYPvcrWvTnwzKvBvj
	I7G20+TI0K8MZji6t6d9qc57J9z35BuQ82UhRucICY6Tx9ezBgZPvgY1ndGOI+nj31o7EG6pCAczl
	/tryMpRVegv0vTXSqpaSi5AZdyg+idr50OR07+mMqDDz9vQJqpCShQLEd3Oa9sySCw+Y=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYpFJ-000000007JE-16HY;
	Wed, 02 Dec 2026 18:40:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYpFI-000000007J7-1ByL
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 18:40:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cs9Xvv31oPAPcpbPTaNHv59UTVaiv6leyQznK4VPInQ=; b=A0iCORrv2HKoK4cqE+PDOhX/Fj
 3Vg2b5xNDnm4T2NIDwC8qUA2OIOifg34dIk3H90nXwZ8SoAGldwE9YZJ/FUsEVsnV1kl1jjC2hIX7
 qIw9Dl3NMNF2bLw5ALmd1XWda6RqgBV5+BEYBeRdQcwdgY596EO57BBU1HttJD6apB4g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cs9Xvv31oPAPcpbPTaNHv59UTVaiv6leyQznK4VPInQ=; b=I9yItzG+i2QnHFYQ3HVYJp5mnB
 CfEBl0Fku0uzZ9K4TuBYZvAJQTx3fs2znbvzI/0rVzadqPhtWJguhLE19QFCjGqofGFCPPKEsQbws
 OhdaEcT6VqOOAIfO/ps/WBv9SCCh+OzssA3hANr5x2Wdy7nyBCsa6w+JohbgILSuqUYc=;
Received: from mail-ed1-f54.google.com ([209.85.208.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYpFF-000000006nf-30OV for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 18:40:00 +0000
Received: by mail-ed1-f54.google.com with SMTP id
 4fb4d7f45d1cf-6b887ca9f5cso19365871a12.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 10:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796236791; x=1796841591; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cs9Xvv31oPAPcpbPTaNHv59UTVaiv6leyQznK4VPInQ=;
 b=b+Vg6xIscdcLoUFURU0sBB/TsY+ezUpcZWeUewah6k4pYADf7fiNNwy6BsIAkkT7L2
 rSeEx7/UyaV1gGx/EwickmkAcVgv3Y+We5lQE5MzcZkM3S7VNBquNBDfuGD9K1OspPFG
 +P6k8f1OXOGgOTCOPKrEbTBdZmJumwPWccQ7w7xFvOm2WwkL5Jd7oUCSbGWzx7BiDptY
 XVR5azF2WCCoXO2fRhY+5EfkfLw8mnnjHz6BUujK2OUfWIBfpn+5cSMDxiLlVcBy1iYN
 80YLOja8DyZ2GooKQz7/A/cqx/eYd9mJWJFCDA2QdssGimqQ0/4qWMeLwnVQhLGwMbQY
 1Wvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796236791; x=1796841591;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cs9Xvv31oPAPcpbPTaNHv59UTVaiv6leyQznK4VPInQ=;
 b=FS1NbyyLAh/8C229cp7pa7nLuHvwKhGwGc8BJr1ic+Zhrj4+/r/ElU0nPApN6mcaaL
 IdwvkYvKjZvdvv/ITb7II4vl+xxbmB9rm7skYFwTy0rmS7P4zK1kUH0f9dqJLXVF0Zot
 WVGjBkxh4b29u+nJesjDiFlFj2VEnWeW+8zUp6pIc3vrQruELsFVPEUht7zeBYcBNoiU
 9xwREK69MvoLnFUpqDiuGT+KKddcgw81Hos8IXCenExXk/U6gKS7BJKG7DkzKnj1aSeQ
 Sm+1z3oTskkFFthRifjxvnwyyJ/zO0u7i/3roOnCj+vGCMwajPIuqgmkaWvLtAk75hBI
 YbCg==
X-Gm-Message-State: APuU4Z9bLocsw6pxehPDctsRFCR0Jm5jekaByjs5QxV6AtCZ8GAjtE+t
 P0iLiwkOqYXfuUiFX67HrSVg17mT2WMttM4Isaold1eW5h1yW77JrrRLTZJC57mVv9dP+pKqwF9
 QX1z+vADwJ0+ZGiv/8ktiaY5ZBsgT2cAgDc42mwO2iPIZ2G3khaqKVFoqUP1F2ueiljKPJuACO2
 Bp875HdA==
X-Gm-Gg: AZFdTZcNVHxia4HKhURp13ywEkX4VA3m6fJAY7bQtwcfyc7L6sI0RcY47ERuD6ixYN3
 z3ELUrzE8KxYxCS6jLPKRobwXKF9mL5br1cRCjV58Wma8FaKQ9KlfYp1ZYjirFevGgmGefvpHwV
 BsA5Q5CnOHDkzgjtZdHv7h2t0HovY78lnCtQGNkLnTJaecpQWYsV8lY5xuHj+YuDEusdvf+c7mf
 2nMesBoTVkaC5+EixX7TgMBozKvVOorJf8snG2RYd6Ic6RCfeHt5verUdb8dQQOjDMTV8cM8lom
 r+XVGoFKDT52DV1qM2DCpaaA6NXmIzH56AP3Ibthbs+4gt1OKjL00WNOEDr3eI1EpBSLEVRoC7h
 BCPRQGZQUJNgK+ev6RzLPKTuPuKdv+7XUX18gzaMmBNbeOCfCa8Huou5oIcH5mx+kemyxNcWa5w
 Gg+PpdKCtLC1uV55y+8QhlxSk7eI9+kAE5PRyzAFAcqgOAlTytvPK42sr+HZ6r2jdLR8CJhRvdk
 Dr9P9EO2I9NAz9QgnGpeuGsG3Fb857WRvCyo5+7NlPF0421FsMAMBtR4IlQ+z8KdkgNwFS4i/Co
 6GQB2018ukZ+zps0ewLewRERUajiGQp6+XySjY7Km+zgUIZUmWQ2ehD0sicEfEo1dlAZqsMPW2r
 rN8I6vkgzzWVEPRkdpNj1w7pojyJJdMnSz4+/EjWM6ZTv98NNgrf1dmEYRxma4AztWlvX1nkQsY
 dG6dSA1Y7/+QnBCA==
X-Received: by 2002:a05:600c:3b83:b0:4b7:6b96:e431 with SMTP id
 5b1f17b1804b1-4bb88822242mr939498135e9.28.1796235289866; 
 Wed, 02 Dec 2026 10:14:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm78765591f8f.10.2026.12.02.10.14.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 10:14:49 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 18:14:49 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I565d5c69e4082c8fb678597313708349a0abb7f6
X-Gerrit-Change-Number: 2396
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2396?usp=email>
X-Gerrit-Commit: a1a49e1363278b65d94701cf097423cbd8965b8d
References: <gerrit.1796235286000.I565d5c69e4082c8fb678597313708349a0abb7f6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjM1Mjg2MDAwLkk1NjVkNWM2OWU0MDgyYzhmYjY3ODU5NzMxMzcwODM0OWEwYWJiN2Y2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ec1b94f46f0d4e3d67397c724d55abe099b80e51-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYpFF-000000006nf-30OV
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1446032480396562885=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1446032480396562885==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/M1EVrPt4Rc="; charset=UTF-8

--/M1EVrPt4Rc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2396?usp=3Demail

to review the following change=2E
=


Change subject: Backport extra_certs_file bugfix + MS bool workaround to =
2=2E6
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Backpor=
t extra_certs_file bugfix + MS bool workaround to 2=2E6

2=2E6 currently do=
es not build in GHA anymore because (newly added)
microsoft warnings break =
-Werror builds=2E

Backport commit a1cd0cf8a97b (which is a real bugfix for=

check_file_access_inline(options->extra_certs_file_inline=2E=2E=2E)
and co=
mmit d8e22c519190 (which is correct code that triggers new
boolean related =
warnings)=2E

Both fixes originally written by Razvan Cojocaru=2E

Change-I=
d: I565d5c69e4082c8fb678597313708349a0abb7f6
Signed-off-by: Gert Doering <g=
ert@greenie=2Emuc=2Ede>
---
M src/openvpn/options=2Ec
M src/openvpn/ssl=2Ec=

2 files changed, 2 insertions(+), 2 deletions(-)



  git pull ssh://gerri=
t=2Eopenvpn=2Enet:29418/openvpn refs/changes/96/2396/1

diff --git a/src/op=
envpn/options=2Ec b/src/openvpn/options=2Ec
index 56041bb=2E=2E18efe41 1006=
44
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -4087,7 +=
4087,7 @@
     errs |=3D check_file_access_inline(options->cert_file_inline=
, CHKACC_FILE,
                                      options->cert_file, R_=
OK, "--cert");
 
-    errs |=3D check_file_access_inline(options->extra_cer=
ts_file, CHKACC_FILE,
+    errs |=3D check_file_access_inline(options->extr=
a_certs_file_inline, CHKACC_FILE,
                                      opt=
ions->extra_certs_file, R_OK,
                                      "--extr=
a-certs");
 
diff --git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec
index 2=
f48af4=2E=2E5402463 100644
--- a/src/openvpn/ssl=2Ec
+++ b/src/openvpn/ssl=
=2Ec
@@ -2455,7 +2455,7 @@
     free(multi->remote_ciphername);
     multi-=
>remote_ciphername =3D
         options_string_extract_option(options, "cip=
her", NULL);
-    multi->remote_usescomp =3D strstr(options, ",comp-lzo,");=

+    multi->remote_usescomp =3D (strstr(options, ",comp-lzo,") !=3D NULL);=

 
     /* In OCC we send '[null-cipher]' instead 'none' */
     if (multi-=
>remote_ciphername

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2396?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: newchange
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E6
Gerrit-Ch=
ange-Id: I565d5c69e4082c8fb678597313708349a0abb7f6
Gerrit-Change-Number: 23=
96
Gerrit-PatchSet: 1
Gerrit-Owner: Gert Doering <gert@greenie=2Emuc=2Ede>
=
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openv=
pn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>

--/M1EVrPt4Rc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Gert Doering would like Arne =
Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3Demail">View Change</a></p><p=
re class=3D"blocks" style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;">Backport extra_certs_file bugfix + MS bool workaround to 2=2E6<=
br><br>2=2E6 currently does not build in GHA anymore because (newly added)<=
br>microsoft warnings break -Werror builds=2E<br><br>Backport commit a1cd0c=
f8a97b (which is a real bugfix for<br>check_file_access_inline(options-&gt;=
extra_certs_file_inline=2E=2E=2E)<br>and commit d8e22c519190 (which is corr=
ect code that triggers new<br>boolean related warnings)=2E<br><br>Both fixe=
s originally written by Razvan Cojocaru=2E<br><br>Change-Id: I565d5c69e4082=
c8fb678597313708349a0abb7f6<br>Signed-off-by: Gert Doering &lt;gert@greenie=
=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/options=2Ec<br>M src/openvpn/ssl=2E=
c<br>2 files changed, 2 insertions(+), 2 deletions(-)<br><br></pre><pre cla=
ss=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/96/2=
396/1</pre><pre style=3D"font-family: monospace,monospace; white-space: pre=
-wrap;"><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2E=
c</span><br><span>index 56041bb=2E=2E18efe41 100644</span><br><span>--- a/s=
rc/openvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span>=
<br><span>@@ -4087,7 +4087,7 @@</span><br><span>     errs |=3D check_file_a=
ccess_inline(options-&gt;cert_file_inline, CHKACC_FILE,</span><br><span>   =
                                   options-&gt;cert_file, R_OK, &quot;--cer=
t&quot;);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    errs |=3D check_file_access_inline(options-&gt;extra_certs_file, =
CHKACC_FILE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    err=
s |=3D check_file_access_inline(options-&gt;extra_certs_file_inline, CHKACC=
_FILE,</span><br><span>                                      options-&gt;ex=
tra_certs_file, R_OK,</span><br><span>                                     =
 &quot;--extra-certs&quot;);</span><br><span> </span><br><span>diff --git a=
/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec</span><br><span>index 2f48af4=2E=
=2E5402463 100644</span><br><span>--- a/src/openvpn/ssl=2Ec</span><br><span=
>+++ b/src/openvpn/ssl=2Ec</span><br><span>@@ -2455,7 +2455,7 @@</span><br>=
<span>     free(multi-&gt;remote_ciphername);</span><br><span>     multi-&g=
t;remote_ciphername =3D</span><br><span>         options_string_extract_opt=
ion(options, &quot;cipher&quot;, NULL);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    multi-&gt;remote_usescomp =3D strstr(options, &quot;,=
comp-lzo,&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  multi-&gt;remote_usescomp =3D (strstr(options, &quot;,comp-lzo,&quot;) !=
=3D NULL);</span><br><span> </span><br><span>     /* In OCC we send &#39;[n=
ull-cipher]&#39; instead &#39;none&#39; */</span><br><span>     if (multi-&=
gt;remote_ciphername</span><br></pre><p>To view, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3Demail">change 2396</a>=2E To u=
nsubscribe, or for help writing mail filters, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope =
itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"ac=
tion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3Demail"/><meta i=
temprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displ=
ay:none"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 release/2=2E6 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I565d5=
c69e4082c8fb678597313708349a0abb7f6 </div>
<div style=3D"display:none"> Ger=
rit-Change-Number: 2396 </div>
<div style=3D"display:none"> Gerrit-PatchSet=
: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Gert Doering &lt;gert=
@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--/M1EVrPt4Rc=--


--===============1446032480396562885==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1446032480396562885==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1446032480396562885==--

