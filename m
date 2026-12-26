Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51616606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 13:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=A5nrEAm9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=b3qtR/qg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QiKJwrzD;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RNTKVGjP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dcHOib8f/NVsbb33u+R8fnuvIzlU22rjiGNdprvwQ3k=; b=A5nrEAm9hD6RPniB2acnGm158M
	CsUtSI8wypAbUorZ9IqGAMM8DAgT6qyBNNO5/eU9crO2sW6/yFFrjsY3d/AdfeRMyanPbf6OWpGRK
	z2q4uVKjjEYujVRH1wZZDRwj/1nr3gVjfJySNt8m4j3BzZOCguTRWuQIFIaUuLFGvTmY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhRgh-000000007vH-1w3x;
	Sat, 26 Dec 2026 13:19:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhRgg-000000007vB-2apr
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 13:19:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vnhyQrWcJmSjpmUYuIRZxNITjb18mv1RbJNMbRxLVl8=; b=b3qtR/qgZ4plKRVfW1ZBLuR5dR
 4n1Bkk7TMS+iNrFmlHKGcPeZCwOE/FU1mck7ZZX3NR2t/+mN4ol5D+t/oXZc41+Y4VBwp/KGjJXSo
 DNhpMWDl+KV8sx6wln/U2TKGNMa8g0gh5mKfY2VyAfekJvPA85Xi0gyr92etFpHNLq8c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vnhyQrWcJmSjpmUYuIRZxNITjb18mv1RbJNMbRxLVl8=; b=QiKJwrzDBWSd3BTfogzEh+4O9T
 MOlg22BS/I3SmOHoU+boCDNyCJax8lSCf5jkaOC6YQcZvqCVofow0/QzjxxGZqmh1Ex02pVjX0SDi
 Gm55QYewlxGMCkHxAe5yMM7FlN2oHsvDh4IsBML6OvQmzWuBzWbfjCETkLk28GR34UFY=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhRgf-000000005EA-38lV for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 13:19:54 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4f157907a7dso541411f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 05:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798291187; x=1798895987; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vnhyQrWcJmSjpmUYuIRZxNITjb18mv1RbJNMbRxLVl8=;
 b=RNTKVGjPFkoac0GtPCPrQTOqazsucGv17wf6dYEFLVTclE6glcWevchw4fi6tUqFM7
 +4W7dv/BqlyXLlUwrrZdaLf297DX4KFUmQ5tEDUhf+uoCCpfrhCYjG3lTxSxJ67XMbk+
 0STafcBJAKhicQ5E180ySI85n33qlBgiEF7T90HIMB0PQSlUoBUFXBX5hAjtDBnLyYGu
 23O8de1PSp1HwJVa7uRYLHaVUzAnbQ+kRAQdF0sGmBd8BdVShqBRRJrq3XySgmO6qGt0
 sqxbNd6qx5e2q1Xankjo6qS1/jikQajeDzw1EzSBN2Pr/uru8jdNAg1vDhyL17WXDdWR
 vYaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798291187; x=1798895987;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=vnhyQrWcJmSjpmUYuIRZxNITjb18mv1RbJNMbRxLVl8=;
 b=lU5BGmGRvpH0HQ9t6nm8YteuYJWBgIa3t/Y/vSISIc9ymgDYJyeh4eRl8drJmoVN/U
 vaxAqOi8nopuLgIG+z4C0QCL1WlzTteLqL+ce/t7D7qC8nQkIWfDv0/j7cisLLxCJXmn
 UQ05QxC7/oGEKuUnGtDF8BFkK4a6Cu58FRHah0GBXfRMnXEfem8XbqawDk49KD4tvGtl
 J6mXpPHccvatxzVCXShV8oskULT8Ww0ESNmkSUJktWhQKM8ZMUGHSpjkgtN9tfJfqyAW
 Mt7o08GUgyUqF460/1+1pwI6ZOa3Wl5MbIEke+JEUfAZVJ+ws+yb4bwtDy5raK7tWZnD
 C9UA==
X-Forwarded-Encrypted: i=1;
 AL+hErF3yR3qMXBb196TJ81tE4xdcd1Msh2kRjDNux/ePebFPgpbvSCqrAinehRaxZukVE2qNcTyFXB1Bf32RNpc@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFJnwe2okHEPuU3uDkMU2PZzwZPZHX0g9kBXWt3xhehOCwW5Fnm
 npoaML6PK7Vu4tGwoVbvh4yqAuxPmI6pETqkFsMognOczFOxVCaNBnnieJfFwyQfAJ63Rwg88AP
 blkwGdOhZ0nc9iSUmaKfh90M9RkV49SVM0So8GfD2E5XUJm97+997pAtYlMGcSOUYRA5N
X-Gm-Gg: AZFdTZfto2MuszQDV0EGzn/BlqByZ6Zc13EFuGAWQyJXJY3XqhXHf2Cywv8s0knaKk7
 CHqV7x0PLGGyoIuv0qqgsysmFzht3JWdP9Bn7JGnNTAanbsoYL0FQMM7oa+m3W0HPYCeoAkv1UL
 jyCaPppLdzPs3xl/FkOFH5go/J/rP7ixcKHXN2N9JGCm0w0A46dUD0235Epp21r0E/BrUI87ugv
 OFDqX+Gb4hoROknadRPqatDdONZNhQTfc2HNmdEn/KcNOQwStTlCOltpW4r3/iznYDIg5QkztOw
 +7KGrBzUBnWppor+ZKkSey5t5bLXf2Wxr6TApzdHPGUg5AkTcnreYw7fMU02UXlTmFOBFLh6Lq6
 1IFnnjSud8yUeYhM5luVh/+Y6g3G0IxkX3TtRNYnof5ibuVGnBMB8TbxkYrE2Q3CuCPViY1sRAb
 ZNA6axlmL6rvV70k1Eo6jBwukm+UCL0xPL7k0GRhY5y8Iiz2Ti3cWkZzBlNAd71MKqcL9/7Iipb
 mhN1mHGBZ7kLDPnGl4CHImVBe2WlPXeCyk354M9DQ1jIAzdIQufb5oL3evYAz4PmGedXHcbpC+D
 Mp8K2z85zkcqyS0UFUlRTzXLj+y/XIEM8axMUK1KgiIm0jHQW4UL9TQRGqWEOAVM2gAq6F6ir2h
 C4xpP96XkKNC3FoxFAa9Fo8PggcNeGvEV8NAZQ43W7JG/3MHGRcayQT/cCzS4wu/owogzZ0iAK+
 ku5Mcd05byVxMsZUPDfmVRZAOcetpEsGGccdG61g==
X-Received: by 2002:a05:6000:26ca:b0:4ef:a2fa:44ec with SMTP id
 ffacd0b85a97d-4f00e0e0c94mr23348898f8f.39.1798291186937; 
 Sat, 26 Dec 2026 05:19:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef1efc1999sm51302610f8f.53.2026.12.26.05.19.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 05:19:46 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 13:19:45 +0000
To: Marek Zarychta <zarychtam@plan-b.pwste.edu.pl>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 1a42ab9d9b90e32c2f658098083093577671f753
X-Gerrit-Comment-Date: Sat, 26 Dec 2026 13:19:45 +0000
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bfff5cce7bb23d914a5d6e60f627cd647384d9d8-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhRgf-000000005EA-38lV
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Add --ifconfig-table
 option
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
 zarychtam@plan-b.pwste.edu.pl, openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6135328547015397233=="
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6135328547015397233==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="WwLCKC2kGbY="; charset=UTF-8

--WwLCKC2kGbY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Marek Zarychta=2E

Gert=
 Doering has posted comments on this change by Marek Zarychta=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail )

Change subject: Add =
--ifconfig-table option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E


Patch Set 4: Build-Request+1


-- 
To view, visit https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail
To unsubscribe, or for help =
writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: ma=
ster
Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
Gerrit-Cha=
nge-Number: 2474
Gerrit-PatchSet: 4
Gerrit-Owner: Marek Zarychta <zarychtam=
@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc=
2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-=
Reviewer: Marek Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-CC: o=
penvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Marek Zarychta <z=
arychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-Comment-Date: Sat, 26 Dec 2026 1=
3:19:45 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--WwLCKC2kGbY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Marek Zarychta=2E </p>
<p>Gert Doering =
has posted comments on this change by Marek Zarychta=2E</p><p>Patch set 4:<=
span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pad=
ding: 4px;background-color: #d4ffd4;">Build-Request +1</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">ch=
ange 2474</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I28d8c43c6c343df6778236e7285826f033f103c2 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2474 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Marek Za=
rychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;ger=
t@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: Marek Zarychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: Marek Zarychta &lt;zarychtam@plan-b=2Epwste=2Eed=
u=2Epl&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sat, 26=
 Dec 2026 13:19:45 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComm=
ents: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>
=

</body></html>
--WwLCKC2kGbY=--


--===============6135328547015397233==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6135328547015397233==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6135328547015397233==--

