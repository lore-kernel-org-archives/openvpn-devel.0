Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7EA606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nCbwx6k+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=E2Es7n5p;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=b07f5w6L;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=IKx4iXzl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sTZET5JTprhRpb65bvf3Kzq5ASj31DwQeML0WeY3D8k=; b=nCbwx6k+EUtTxmNLTsSMlP2O6Y
	kmzCVnToR9J1K2WmOIHBa4bh6lV+KP9bvvbAz78LoSJs4kGZFe3EV0nR98InMpxaGxs40/OtVKsW9
	37tEBHElt86DYodFIPlU29oyLtvkPhdY04h11P7aVVIoWZhYATlDbs1ygozljCNG20bo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfyoP-000000001dM-1eM9;
	Tue, 22 Dec 2026 12:17:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfyoN-000000001dG-3xUq
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:17:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=k0SdYjW0w1XX8Tf41usvL8iqAFP/N2If7EOzJ93ceoY=; b=E2Es7n5pL43PqbWxo6Scb1HwlV
 RCnG++noFEsKp0c7zqnlbnioLduSfe4Kch88EfMNyQfP3seTIlbvzUnGWuTCXD/in4LYciRDBdQCX
 OZy2KVG3oxMx0s6WWZBdMdcFRBPlkZmbjpfdbzHVPnHF77CcL/q3jC6TwR8jwmJTLZeY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=k0SdYjW0w1XX8Tf41usvL8iqAFP/N2If7EOzJ93ceoY=; b=b07f5w6LZ0H5qnAJQjmIkaDEIq
 oofi/o7cbBudw7Jzbx/Uu2Vh3LDXxw0GmwBlqtUSShYIHSeBrJcAm4+vqfJwj3h9GI6b3lPq6DLvQ
 WCk8ria5isE0I0Xnf0YqYT4cPYyteAkhW1kf/ahOr2Q1aiXYaCjNjnp1JLcfaQibOizA=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfyoM-000000001BJ-2IfL for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:17:47 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so7671795e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 04:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797941860; x=1798546660; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=k0SdYjW0w1XX8Tf41usvL8iqAFP/N2If7EOzJ93ceoY=;
 b=IKx4iXzlSEE9MVkXDvpj8QZ+QvPJsc86HZ6ZhjEoTOERpePuRjLAZ7Ome8bKLxXCtu
 NDZUhQVuuzhBMoTESU60I+7yyAQYTguNGZKwr8+m59GCDJgFpHa/cInJlW56fqtX17Hv
 G+v+KidzBhKCyK5pnqFC1XBxzzNFoX7Vx1vvCXDKgRtg8Afd63P8Zh33CFOURrPwmDiN
 BSCQKApZm6cLPpD7IezNQuQfZnBaFpEbLtlUI1l3JDn0cb294u8w+RTdqaebrkrDpSLU
 RwTqjyWRjxGF0PbhHZLWjv58FhE370GkGPg6a88ZMEguhxzJv0mHq+8NxVPPqm7JVdLr
 F6Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797941860; x=1798546660;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=k0SdYjW0w1XX8Tf41usvL8iqAFP/N2If7EOzJ93ceoY=;
 b=ASxJARYSun2J2AQ8NTSBPiz1+udR+2sMLB3MJpcNuv5zWtpcv1y+GVSMcvwoY6Frfs
 VaH1QU+Mm22ZCf1KyGlqDuDRBZxo5p6+Xn6GOBOsdn6ix87twbcArobdYKJxhsenTirz
 yWaJC18fe+jONRzg/XVZTQawHgCdBeWmKNARJt0ZPgQd7og+q4zGnKB5G3Ttq6bms88j
 3TWN2JHZme/8pm0zYSZy26OwIFePpxfcDT40YjgVDMB55in0skIEofRoCbhQxhTX//cc
 f8qAXWYDV+/muzHtiO1Z4DVooReKRD73+bdlUdkI/mFDdFJjXai7Z1dCna1fRID/74ud
 eGjA==
X-Forwarded-Encrypted: i=1;
 AL+hErH20YOJvgJoVDaAKPpbqRnhqN653M/NYI8SnLt/3Trn29T4o7AkLT+KNGDfllkfaJa/Gbb12s7bt4e14K3F@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGgNxm6UnzqzLaaDMAaR5GSti3MrIxsC4i+iJ2a0EO2ZemonDaH
 vr24YUHTuiVy0RYOhTx96x5BFUihQIrz4pwg90pPtL6IQGmzs5+YhRkdxGdtLl2duGjz3vfMjiy
 pWoXFXn5ZC5W7CD0kXD4FS7wUVReUWMNywwmlD/D/3zjVqkcFMtLicMgWTZtT5Ob28qjL+XpBnQ
 XF/Y83mQ==
X-Gm-Gg: AZFdTZe5YdetcM7xPCO+3GPndUUXHl1GGOYHJW0WVLkIvVI1IaZp/MvaSMWghQrlqA4
 V/6BBZIfqgca2oO0lfokJF1FsLh3X9RmiD5e40DwbtJQmA3q8ATvt+pQ53NozSYqZ7NGvdJrS8/
 oy2fgi91ZCYYNzH4jfKHiCVLUzzubbrpCBe6atIsOvHzp7317BNWEayWL2XjZhf2+KV594/sMvQ
 9lFiLjMO5o3/jGbHTWj1dMsGjYxWjYd4TwTQb9FzrxjqVHeyCeLaODlGf6I4v1nXLxobakyoe5O
 HkvJa0I05F4+GcwL4ZACVSBiRMFA5N4XN+/u3jUA6T8s6YL1PGwDR+PN7bGDuw+Kj52ZjrX22Sz
 nHeGlZmrenKiLspJ68xtEBD9xdDW+AXXAn5SB6KmdjkDnTXCYG1aLV742KFQSL36MNLcyveQyA/
 rCFrUny/UxoSjy4FBraChZ4DWNdAYlP3aP/2Aej0AJAb0q2BOXD0epqtdHOezkR+aH639qb6Jcj
 L1f87sn3sgM4cT/2mxWtjryK2IYwFLmcUuzCyMu34JiaP6li3Lrl0UZafe0Vfimyh3fGEV8bU9V
 oOxC9pY0d9KAK0BBNGYCFbpMtZtjeqee37CXoKnEx4NpqJIs5MqlsXObY+ojFxH0nWIQBknijFY
 Iyspg1ea9tHyIQ58yMGnRCvfV0L4eGWgbnsye99q1X8yT6VrDpBUFXPP4xV0dZpcW/Cc731rkHo
 vBg3LMYpMHb9Nx4z0f+PVAOGE1ILUN1wwXohySGp1ErRtNwcxSpzwpS8y0+P4=
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id
 5b1f17b1804b1-4bdcf8b5e12mr32373165e9.17.1797941859777; 
 Tue, 22 Dec 2026 04:17:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc3a3fc58sm123724835e9.13.2026.12.22.04.17.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:17:39 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 12:17:38 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: 59f08ee60c5a6587a9772fa023efa6a9183e3c9f
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 12:17:38 +0000
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0e99529a3654ac2cd815321e6e066dbb4fc5b6be-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfyoM-000000001BJ-2IfL
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Bind probe
 sockets like the connection socket
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5705916978992570180=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5705916978992570180==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="9O9+lW3QP9A="; charset=UTF-8

--9O9+lW3QP9A=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov=2E

Steffa=
n Karger has posted comments on this change by Lev Stipakov=2E ( https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail )

Change subject: probe:=
 Bind probe sockets like the connection socket
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 6: Code-Review+2


-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I4dded6a840882d7753d71abb399e=
7ee4b69a959c
Gerrit-Change-Number: 2420
Gerrit-PatchSet: 6
Gerrit-Owner: Le=
v Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Ge=
rrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Att=
ention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Tue, 22 Dec 2026 12:17:3=
8 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--9O9+lW3QP9A=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov=2E </p>
<p>Steffan Karger =
has posted comments on this change by Lev Stipakov=2E</p><p>Patch set 6:<sp=
an style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; paddi=
ng: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">View Change</a=
></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">change=
 2420</a>=2E To unsubscribe, or for help writing mail filters, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</=
p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsco=
pe itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link it=
emprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2420 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 6 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipak=
ov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme=
&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openv=
pn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> =
Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue, =
22 Dec 2026 12:17:38 +0000 </div>
<div style=3D"display:none"> Gerrit-HasCo=
mments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div=
>

</body></html>
--9O9+lW3QP9A=--


--===============5705916978992570180==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5705916978992570180==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5705916978992570180==--

