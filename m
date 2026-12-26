Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27EF606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RursaZah;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fO1bEQTf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ldt2WqvK;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Wh1y+iFV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OzK+IDC/+PiZfcwDiaL56wD4joo+9hxNAbM9NprIuQ4=; b=RursaZah7aJ4S4F4hVQZzYr3Cg
	INjca5pulPlyvxVdJzDLNoe+1rm6ui6yTnALhpO3RhVMvcobMZx4OfLv7KLAC2pugnMJfMb1L6fCi
	RF2CJCiLKPzuJB1DxM5D0DZ81nUDZpxcW3GW+0gLSIl7y5PFDPtJittgV+vh3pfjpYpw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhQwT-000000006pt-0MLo;
	Sat, 26 Dec 2026 12:32:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhQwR-000000006pm-2JPh
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:32:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5a8b2/unMurekk2pXFcmZ3fIlbxsNDg9tkrCO5WV0sA=; b=fO1bEQTfuuiFpecB/FZkLOmlFU
 0yUHqfnsEKzr3dZ3qa0+8G5NgDg41pvacxVv+tCWZzxLQiRKoluBDIbfZ+9GddzFgXnFOoWF7a5Vx
 mRUpY6sLh1oVtLQrFT1t35F7a9dXsv8E19c0/K/RMfVWKJ/VhRicaj8F2ThRQAQpQydY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5a8b2/unMurekk2pXFcmZ3fIlbxsNDg9tkrCO5WV0sA=; b=ldt2WqvKNnGCDRd6E7CTUtbccj
 Hnw2Nq8xtCfIELwnRQbMPwnfzKHmQ6Gr0afK28cGGCVmB/2zbFxWJEQoW3pKJuJmiY2UXz1P+qfQH
 gNGB6e9YLCe4MdR/QtQ+JB1L9PsI/aF5OPAai46/wCko2LaMGZHXN2ZhTNmoFzuvRm6c=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhQwR-000000006gW-00mI for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:32:07 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so2645271f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 04:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798288320; x=1798893120; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5a8b2/unMurekk2pXFcmZ3fIlbxsNDg9tkrCO5WV0sA=;
 b=Wh1y+iFVfx+msGJJaXCts0XFWoi9A4FTg8rWepSKMxKx1pnoeP7W5gaL9h2NPsmeVS
 hFmSxekk5mUaR92DCESrpJ3Wexk92hZIop+uKvEoPkzTH7ujyhox/na+nM2Ixax4Hksh
 W6q47ffVAKtYKfl1BHgJI2NHe9EJOgtISAJF8iq8UuILtdpWHvk9uKob7V/cPpj5GMn3
 0ePQqTuD2CYsK89M3UMu8Qk/wvzAJk77/c9Zou4e2MztaJ2HhZQENAARWOcW6IUh5rMD
 XvM8ZDVe9beLZWpS77AC4kPLrXD1yWVCm/69bmxAV/bpwC8655m+zhzfP+qQPONamo3E
 lOYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798288320; x=1798893120;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5a8b2/unMurekk2pXFcmZ3fIlbxsNDg9tkrCO5WV0sA=;
 b=kOatJdVQIPolFPfhwrtW5Kmn1DkaaOszbMOeluRIYuHbDSyqCaNimU17tPN7YYBNG1
 8VeqQSHQia7D7D6Oqkv6NinYHUXddSgTwuHVpjGG7t3cDBWT9EdDefcXsgTRaga4Ld/J
 5gN4sfW9OWz5NzCHBBRQlGJxqk9XyeAFrXcKgEDpw9CbZQX2qUzgy91GaD9Zbv2QfVVv
 DyFEazUZu5Ad0veMySzqwxvI5fwt8zkW9xCIObydhJWEmI9FzuGHKe9LhB0V2/2GSMS6
 D5/c3akZtgnPj11ajTZB9K6esxahN7+w3PWne/Er5UnS2Z+lOZPW8PmhxA1bR0sCmEj6
 j4Bg==
X-Gm-Message-State: AB4q+uHNEfCymSnmu2YO5b0Jmf/bCr4xKvtPK/fgNzTFu3Rdb0hqnQ50
 ldBOtSV+XGD5ujCJZ+ccGXKjwL8+D1+QFon0PWTz6JRLibtP9EGuZo2Lyk/ByMFWkdlYexFJRcL
 UrH59UX3fEW6O1w1gsLAFiebuCSEaF1RQ8rE2gsIv1iinn3EJFgSNnKgUDw+wdQ4pBmfoUPK2Ao
 FTaXGzaw==
X-Gm-Gg: AZFdTZcRy9O2DDjihAsmwvinah+CfXqTBKxQk11wTsXMesdvj67Ag7/xCEDGDM+JkEr
 9K6Nw9nBGmG0J1nc3843I3aoJ35mZpVTuBZMlYjBy56FNyKFw3Ug2HqxW7VhUuDABVklk6qMtV4
 79nMpFf/O+ZjBvDnAXEy+Zw9sLq6nxo/CK1PqvGNE/nHobE6aIMI/p6M1tfPvkOSflnxDdDs/Dy
 +nG+jRUatIKkN8nzrweRo9C3dkKKFCwsvbatXzkuHSOpKRfvpS8ZW1/MhSK47vdgmOA8/YgtOTI
 hWsCgZaPciI5yfTnWIz69lM4wHqIgMpymvUJnWxbNmtlNuwB/5BlPV3+AF5ZlmKQQxgEAbViomc
 E0hsKlmvmkYOQJXm+xzanMm+DFGPmJWoIpD5WROZ+IyT2pCEChVS60XfpIhkkgyFBnzD4ch664y
 tYXIfCUZCXZk0LMPAJx/L3O2eObhWzrsAc4eRKvesZxVCg0YENq7Fx20EmBli9nuDKF3DmouPk5
 KTcn+jwwC/v6x1RjMQaQbNIUZAgL9fkn8fzTsmY9cZb2UanUHXGdBf/9ZSCq1j42jmvGAJzqyKg
 6Udp8BjOrqGxh23iVdCrLUpWTi3gPQSNdgZ4tIsk+kAuErm6ESFvMa5vunp4ffjtXrqbJktaSQm
 R3+N8NXa/NdPGmYKXg51zvl+67vVQ2S1YQCHySI/P7oLTsfbbk6bsTsUPrW2mbZsY2Nme6s7lAS
 ulimv7L2/yT/zec7JF3jipHqw64rqFizZhk4YgdA==
X-Received: by 2002:a05:6000:200f:b0:4ec:a5aa:87f2 with SMTP id
 ffacd0b85a97d-4f14f74de26mr11842681f8f.17.1798288320193; 
 Sat, 26 Dec 2026 04:32:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff4c22bf5sm32530293f8f.54.2026.12.26.04.31.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:31:59 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 12:31:58 +0000
To: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava?= <camilomendoza.dev@outlook.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I81a38a85f558485c70efd80ccd0cfa2ebe3f249b
X-Gerrit-Change-Number: 2494
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2494?usp=email>
X-Gerrit-Commit: e19bacaeb0cc96c13c2834cbffd5ecfc8001a374
X-Gerrit-Comment-Date: Sat, 26 Dec 2026 12:31:58 +0000
In-Reply-To: <gerrit.1798288149000.I81a38a85f558485c70efd80ccd0cfa2ebe3f249b@gerrit.openvpn.net>
References: <gerrit.1798288149000.I81a38a85f558485c70efd80ccd0cfa2ebe3f249b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTQ5MDAwLkk4MWEzOGE4NWY1NTg0ODVjNzBlZmQ4MGNjZDBjZmEyZWJlM2YyNDliQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a2e37ac4b131de1c39a3636e0a05686880f3fc2f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhQwR-000000006gW-00mI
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
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, camilomendoza.dev@outlook.com,
 openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5236840173094119263=="
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5236840173094119263==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="H3EtA7QfGww="; charset=UTF-8

--H3EtA7QfGww=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Camilo Andr=C3=A9s Mendoza Pava=2E

A=
rne Schwabe has posted comments on this change by Camilo Andr=C3=A9s Mendoz=
a Pava=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2494?usp=3Demail )

=
Change subject: options: check that pkcs11-private-mode is parsed correctly=

=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set=
 1: Code-Review-2

(1 comment)

Patchset:

PS1: 
We have helper function to=
 restrict integer and ensure correct parsing for options=2Ec=2E Please use =
those instead of adding a lot of extra code here=2E



-- 
To view, visit h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2494?usp=3Demail
To unsubscribe, =
or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerri=
t-Branch: master
Gerrit-Change-Id: I81a38a85f558485c70efd80ccd0cfa2ebe3f249=
b
Gerrit-Change-Number: 2494
Gerrit-PatchSet: 1
Gerrit-Owner: Camilo Andr=
=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-=
devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Camilo Andr=C3=A9s Mendo=
za Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Comment-Date: Sat, 26 De=
c 2026 12:31:58 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--H3EtA7QfGww=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Camilo Andr=C3=A9s Mendoza Pava=2E </p>
<p>Arne Schwa=
be has posted comments on this change by Camilo Andr=C3=A9s Mendoza Pava=2E=
</p><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block=
; margin: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -2</s=
pan></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2494?usp=
=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none=
; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul sty=
le=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0=
 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2494?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> =
</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wo=
rd;">We have helper function to restrict integer and ensure correct parsing=
 for options=2Ec=2E Please use those instead of adding a lot of extra code =
here=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2494?usp=3Demail">change 2494</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2494?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I81a38a85f558485c70e=
fd80ccd0cfa2ebe3f249b </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 2494 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt=
;camilomendoza=2Edev@outlook=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&g=
t; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sat, 26 Dec 202=
6 12:31:58 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Ye=
s </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body=
></html>
--H3EtA7QfGww=--


--===============5236840173094119263==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5236840173094119263==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5236840173094119263==--

