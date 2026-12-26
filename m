Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188FB606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 14:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lS+qe1Bj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Oi5yWjbh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OpgxLe6R;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fMgStDKy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OtDIGhq3+zliQJou5B7K7pvlUYGhGGqW0ghGBR6QAcQ=; b=lS+qe1Bj/AIYwE78t+HXd3jWhq
	sWJXofe8D6TtoXAxM9LtMthAw/a1Wjt2qQXxj3r1wWZ7GI+OB5sdigIVgmLdDIAzaqywil7qfuBwk
	1SGDB383s8aVQjeVYlkpaZQmgNcL2A+B420js+fyFmdu9RPhs0OnKBZmPInPqCzqshZk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhSJt-000000000MZ-3Ksl;
	Sat, 26 Dec 2026 14:00:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhSJs-000000000MR-2CG9
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:00:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cHZ5v8oS5YHo8bnID6ufHsGqXmp3zX5+uArIW8F3D3k=; b=Oi5yWjbh3dDU5Jcb8ij07Pu2i/
 b5yZTPIslmJ+UdIT1CCFOOCgmAvnPTFfBNr8l/p1EGG86Up9VP/Kgq813csj40cFQJhkbHFW1aHal
 5Vh9KPJjKWK/0jVASvKM9psxIgQL7DR98RDjMimJl6059pkmmpKsD8J/x/UdeDaPGP5I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cHZ5v8oS5YHo8bnID6ufHsGqXmp3zX5+uArIW8F3D3k=; b=OpgxLe6RoIUFA0ROz2lJkGmyKM
 dX/Bd8jZO0tZc932nPxqvjkmZR/4msU3mZPTK3KpJedNJ5AwCCUA9dCoMo0riRT2ud5iOgtr1jiPQ
 TYh3xL0SoVj+0yuRzJYaAcH22uwPsZGOLaXCnw45xWDuOvrrVdx15Op+tIlx/0XxAnn0=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhSJq-000000000Pg-3wfM for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:00:24 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso28525615e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 06:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798293616; x=1798898416; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cHZ5v8oS5YHo8bnID6ufHsGqXmp3zX5+uArIW8F3D3k=;
 b=fMgStDKyXZXoqldfG2rGEimXPY2BC1V7fMToV8qNlGTGjvOkgH6a5h/qco+jfEhXdy
 OqC+rJxQUm9Nzsi+umxurUMeyvb0Br1STfCbI2/UfDbewASMnnIqB2/mpxmxVmYzf7K+
 sI7YHV4Fg7vOzbAfSoN6CmP2GRNgtA3U1YoleuVcC/CT/w0xdSj5gHfq/fCSJ+r4mhQ9
 sELee/4agLcDa3xGzopU+GDB6jCXfzlotK/OR5JvtaRcK+mJq3gf/WTRioUsh6A23ERC
 yqKwludAfZNOs9N1O7SpP58tU3Pw3LehUxssAbJGYqkvplgicmXr2qnyMhHBaQ3/W5Uf
 BJBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798293616; x=1798898416;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=cHZ5v8oS5YHo8bnID6ufHsGqXmp3zX5+uArIW8F3D3k=;
 b=wBqeDGlIxEcKQJXdKGw6DWcpSvGtKPEYDRiwyldea03lenaKZGEe3y8BnaBYhkxsHw
 /taa3WfhZu+Sotj7FQ2Ho09JfWsGkS1URFiBTWNqu0mHXdkOi6/vlMmDE5DQa4aa4l3j
 LdgMkFxx9Iqa+b6l5lSigOtfONtAVrmG+7u6kVf9Lbt/E+DLP8/I3GbICINq/z9O7NEJ
 bXq98fIZMpVqQHmB6emy/Guo+jr5SpeQgmKVkO+LR/o81rS+HFEk/Fyf7/J2vCOpIEpX
 TqvBOsE8apnQHulwRxqqahwNj8EbOJRB3kY6PtHkjsgyB9vBCpXWpDuDS3wMlj8O12+t
 TNnA==
X-Forwarded-Encrypted: i=1;
 AL+hErFOKwp/r7VWLcu36sTLl3g7cQffpZPs64865+ZnAs/y+gLaAG8hjSzBNFxd+S5VcG9hHC9YSmFGj017vr9L@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFO4KZYA2HtRF1+3fN4R5HAyHyCnW6dlq9a8nrTtMicu4rjrY1z
 uZK5nvcPs/Px47F1F9ehr41zcBoJC/fxW1mDs35cmonLzOXQsZiXpENi9KmBuBKiEXGObFqQ+rR
 NeSau81BkBlk5mECpI2CnpLFIIQYovTkh/xu6pAdXEZkF3CLXrdTFx+sMHLpaXrTpeWz5
X-Gm-Gg: AZFdTZf4NvdC3DmIPl+AQDTrc5Su89/1DeLcJxMhlDNES7HREv1PGpUPlt17KgO3e8Q
 DNSJN9gDkcjdzBJNcmTgOYhp324lQW78Vzb6ExVBO95pIfSASnPC29ESIns46xzG87XItEDYCk5
 dzrmP/jZZlY5abgEpwAUQYDP+h7z43yuJX6CygeLLoeIomGOWHyZwoQzjyfkoyXXHtO0ldHrNta
 0t1QpiBepJ+ZYx9L9FPWu+TTIbAYhGqalJMWaUdlRO00t5pSyRA+FOcoMnuWgUxdSH3SVd/vQJe
 x7v8GscyhOKlEC15JUfdw+mX1e/VquQYV79qo77roirWXKU4H60xxXL6Z9M+6sapJt9u6r7VEZW
 AYaFHzxu1y8ug2y/Zd8t/XqHpQ5sxJdDEXnviH1jpboB3yiYt4jaXtmRMEBODpR/xByU4LR5W+P
 m8L9HRGZ8UEeyGszZv1By92jsyWF6NRnkoKCyr/ZL/hYkqbKdk38ajaOsYO8B7iR0vLb1BiE7DD
 Yh7l9oancAy68JEY7PPbZR0nyqpTcovBrRPpU2whSXtNqPR91uT4Z4faJ2aRYizRfPJwJo/Qrc2
 9mrhdP6TCFN24a7GW3EK0z5+wpgSNm0uDYBfLm2/2o5AyTHAsZB6bYOUad+eMPD+ExnnWBGi1mr
 pIU/Vien6Zt64wx04sfy9MD7kpPdf3ylXP3hT6Yfqz8AUwCRMoMkym0OFfz1YWfjHglhb4TloM9
 BXCGGlSngoq9ch4NrO9aZ4uRUY4ASuqd8LAZljD04=
X-Received: by 2002:a05:600c:4e41:b0:4bd:8bd5:f38a with SMTP id
 5b1f17b1804b1-4bdcf892644mr227588005e9.10.1798293616265; 
 Sat, 26 Dec 2026 06:00:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm555317545e9.14.2026.12.26.06.00.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 06:00:15 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 14:00:15 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I81a38a85f558485c70efd80ccd0cfa2ebe3f249b
X-Gerrit-Change-Number: 2494
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2494?usp=email>
X-Gerrit-Commit: e19bacaeb0cc96c13c2834cbffd5ecfc8001a374
In-Reply-To: <gerrit.1798288149000.I81a38a85f558485c70efd80ccd0cfa2ebe3f249b@gerrit.openvpn.net>
References: <gerrit.1798288149000.I81a38a85f558485c70efd80ccd0cfa2ebe3f249b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTQ5MDAwLkk4MWEzOGE4NWY1NTg0ODVjNzBlZmQ4MGNjZDBjZmEyZWJlM2YyNDliQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e3496862cea19f9e42b11601bd8d49526995965f-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhSJq-000000000Pg-3wfM
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: check that
 pkcs11-private-mode is parsed correctly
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
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7192172806949261394=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7192172806949261394==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="lqQyo3Paak0="; charset=UTF-8

--lqQyo3Paak0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Camilo Andr=C3=A9s Mendoza Pava has abandoned this change=2E ( https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2494?usp=3Demail )

Change subject: options:=
 check that pkcs11-private-mode is parsed correctly
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Abandoned

Thanks for the reviews=
=2E Abandoned, together with the rest of the topic (see 2485)=2E From now o=
n the commit messages have a single line about Claude=2E
-- 
To view, visit=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2494?usp=3Demail
To unsubscribe=
, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail

Gerrit-MessageType: abandon
Gerrit-Project: openvpn
Ger=
rit-Branch: master
Gerrit-Change-Id: I81a38a85f558485c70efd80ccd0cfa2ebe3f2=
49b
Gerrit-Change-Number: 2494
Gerrit-PatchSet: 1
Gerrit-Owner: Camilo Andr=
=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <ger=
t@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>

--lqQyo3Paak0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Camilo Andr=C3=A9=
s Mendoza Pava <strong>abandoned</strong> this change=2E</p><p><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2494?usp=3Demail">View Change</a>=
</p><div style=3D"white-space:pre-wrap">Abandoned

Thanks for the reviews=
=2E Abandoned, together with the rest of the topic (see 2485)=2E From now o=
n the commit messages have a single line about Claude=2E</div><p>To view, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2494?usp=3Demail=
">change 2494</a>=2E To unsubscribe, or for help writing mail filters, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings<=
/a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div=
 itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction">=
<link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
494?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></=
div>

<div style=3D"display:none"> Gerrit-MessageType: abandon </div>
<div =
style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displa=
y:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-C=
hange-Id: I81a38a85f558485c70efd80ccd0cfa2ebe3f249b </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Number: 2494 </div>
<div style=3D"display:none">=
 Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Camil=
o Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ge=
rt Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:non=
e"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt=
; </div>

</body></html>
--lqQyo3Paak0=--


--===============7192172806949261394==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7192172806949261394==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7192172806949261394==--

