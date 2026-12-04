Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB28B606A32C
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bZj9xFU9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fnqkaXdg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FHgpTbX4;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gxIQC5Ml
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UnytlerjxL1PfEdTtxn36GexqW71812Bk6wKlC+soo4=; b=bZj9xFU9Xmotj83R0M5TJywE4g
	PlHyUMnqCDOBssECdbVzVWxyjaqP1USFkSjNIq6FwRQElb/Dk0PMkXBguvsQtq6Tu0DlmxsdPHxRV
	l2KqXnJiouJEzDiG8M8Ea4QRhpXW5ZE0xWSBSq/2bKYaFkIvFG+ZV1cXwVPTUpKeBXf0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZXIk-0000000012c-3GWf;
	Fri, 04 Dec 2026 17:42:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZXIk-0000000012W-0wzl
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 17:42:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EBH08AeRr9IFolOqiTPsZm//UIoyDQ3CnMJpSdSP69Q=; b=fnqkaXdgT8S9fylGAtmVUPGrLq
 DLqIEyi1NH2Ms6SLkNxZCF0cltHa5I3LfzuuaP/K78+ACloQVHqQUgFhpxSoKMtvHVYADeXZUKJo2
 Oxhhtp1v8R4V8cuS9I8iuznw9avwwEzgq2EEqO22e39aZpBuYEzkqchge00EZU6YTiqk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EBH08AeRr9IFolOqiTPsZm//UIoyDQ3CnMJpSdSP69Q=; b=FHgpTbX4o0052+khVQyf/Tj2Iz
 Rcyy9Q7i1DjB/0Qucht95A8d2dma8V8nTI5KJAdLC4JCzKgc50PLvdBgf9JuCLtu6BI9Hs7e18akb
 BCd0enBANtgoy79Y869G766cVehjCJhqar1ZEuXcOZDusBx1rjlMm+/N4pdNvllYR/U8=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZXIi-000000007eu-3g2i for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 17:42:30 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso12311045e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 09:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796406142; x=1797010942; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=EBH08AeRr9IFolOqiTPsZm//UIoyDQ3CnMJpSdSP69Q=;
 b=gxIQC5Ml5XXegyLppiO2le2Yu4gczI0Qr97LUhgx61wrd7xi94+wP7bYJgA4BiDCAa
 IR0g52yVYI/ngwfhw+rxLxaXKn4nPilzJA7/34YbEfTGLhgKIQuExHJCU4DaN61Q/PqN
 3AA0VeETuuYKkLSKbjZUQScpPHFcPK5Xum/zLei8sAxl2D5EHQVtnKX3e6YQwctW73s8
 rPUwrXQ3yYb5Pw8Azf7LJ7/YSAzlG8rcN8fWcFkriS8zE5UGqphn4GcFbtDoxBjJNPAF
 hpByxs5nkDM6vtByDP1E87pDf8KMLI+YMJt+V9sLdixlYs11+sfpDX4LnPQLIb/oywF6
 ub3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796406142; x=1797010942;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=EBH08AeRr9IFolOqiTPsZm//UIoyDQ3CnMJpSdSP69Q=;
 b=olhR3riTi8xoxpUXyZHtgXqSYtbrXjOspPrrdOq7TVf3Qxz4W8xCWPKn3o0bSH4xw+
 wX6yP3WnJ/xOYEqfnHrVHv7I0bxuCJrgYOxM62hme0cH+h3JGl6z0zcUdur9AKMGByck
 WB+1SdJogwE1OrJa6A9FHP6QVuxWA1sDpDEcxiSyGmAl8u89k6jg6mC3mWK+2jGlEJGj
 gLgUf1KmCUAOVZ9TAc44LoWzjN+IwRKmsIvneXSwv8AzgZQ5hkKTahnin0yMV5wapSjx
 aJkJ52QFGQollZeoQrLoflWv17LTLAkqpPi6tkqPiKQ2V+NKD+rxplQKbYh0eqOhA89N
 aeCg==
X-Forwarded-Encrypted: i=1;
 AL+hErGJU4Tk7d+E+wkPbzWxKwFNN11vYfxZhcxjzNaFDQifdPnRsf3Mjh1igJHGPFGrNKB4AnYhPUcq82EMns/f@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/uuNYPb3u+YurnNXPIh9Tx3O7fUNxKwP3AT6QGWDqq1DP1t89P
 mIpgXDMH1kBR3o63HFThp6gC9f2cx1yTrbTqnpfTKebAO/5QPKSjswQVtfIv70Yxqp5hG8giBqE
 YwBsa+YeyFrsVH1HT457gXacCoeAgxACp6mOAavI19PFUse1xqJofPI5Y0SBlLRVgtEcD
X-Gm-Gg: AZFdTZeDMWyKEENgpdtDvaHKyrQ7GBeCWLkzkrQl9IiHrdNmAw8Rt+U7tvu1t7GntTc
 CVKvGZxbjDE6UFgG0RGFzhErwZrB6yMKO0auTD5guL58H0JPyrUVao4W4Ip/CIMoEbP8OYlPQz2
 GDPtdDcfu8BX18EmD/ByINq2brt9ye+K0sdEEGtQP3mKNPFUoLwEtIru4+7+rMU9brhCbJIXDpu
 Qv5Gcji6TaxNL6kcAbFWlBAXTZPWH5RURHyGx37dWBI/k2tJ6LItgkRQzekL7C1UPNtF//yLRje
 w72Uy1FiO9BxUQZbKK8SN0lydn11nAKLlBJkUbbNT/y1PsM9KHUBmU9BRqBRXf4YuO3bQt33SjA
 6uwW8fbs2A8UDXUPD9RTwpceRTmwHngTM3tKIDnTXvt3uHREXJq/tXs6jcEcQtkznuVaMGP54s2
 YAfo2aglB9yGf01pWrTnKzU8OcnT46LQtm9wgnZAA76vYGXqc3jy4igjjdfN6b9QOofLAIy9PHJ
 cIFcVVUjvkMP7+kg3YbdGbVgg+Y1/zig29WarlnsezU8ospS4z+0WgJl7szPGGd2uSooZomtitM
 VvG3tN0vwhAh3tg5fSa0ZXMFYgcoKdM8395mPkrIJjzg2vDQZasK1dSkEpqoPL+h7sDIuwJjsSd
 uStE9deK6w4x77Smr16Px6ct9X/7pOZBuesOQhBlr6W7xzkTrlxWaFvon6M6BiZ7jyj54W3xp2a
 MSp8XoFKJ9hHQiYI9pLzz9reaot/Rf0PNrpAQ=
X-Received: by 2002:a05:600c:670d:b0:4a2:5ca:767f with SMTP id
 5b1f17b1804b1-4bbeb6ef3a8mr53962765e9.4.1796406142051; 
 Fri, 04 Dec 2026 09:42:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2d6aa8sm57322535e9.15.2026.12.04.09.42.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:42:21 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 17:42:20 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 2c818dcdcf93aae892568fcc86df6d93bf837342
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 17:42:20 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ff5aad7b01e84f6f753abdd7e80e896a0d523d1e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZXIi-000000007eu-3g2i
Subject: [Openvpn-devel] [M] Change in openvpn[master]: configure: add
 compiler and linker hardening flags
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
Reply-To: frank@lichtenheld.com, aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1317022867517967754=="
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1317022867517967754==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="j8WdVb4mPig="; charset=UTF-8

--j8WdVb4mPig=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe=2E

Frank L=
ichtenheld has posted comments on this change by Aravind O R=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail )

Change subject: confi=
gure: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 6: Build-Request+1 Code-Revie=
w+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?us=
p=3Demail
To unsubscribe, or for help writing mail filters, visit https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ger=
rit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8fe2cbeadde3b=
ad2185c4cee824ed2fe307e29e2
Gerrit-Change-Number: 2213
Gerrit-PatchSet: 6
G=
errit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@=
lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefo=
rge=2Enet>
Gerrit-Attention: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Att=
ention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri,=
 04 Dec 2026 17:42:20 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--j8WdVb4mPig=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe=2E </p>
<p>Frank Lichtenhel=
d has posted comments on this change by Aravind O R=2E</p><p>Patch set 6:<s=
pan style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padd=
ing: 4px;background-color: #d4ffd4;">Code-Review +2</span><span style=3D"bo=
rder-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;backgr=
ound-color: #d4ffd4;">Build-Request +1</span></p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">View Change</a></p><ul sty=
le=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">change 2213</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:no=
ne"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bra=
nch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I8fe2cbea=
dde3bad2185c4cee824ed2fe307e29e2 </div>
<div style=3D"display:none"> Gerrit=
-Change-Number: 2213 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 6=
 </div>
<div style=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravindo=
r@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel=
@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-A=
ttention: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Fri, 04 Dec 20=
26 17:42:20 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: N=
o </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body=
></html>
--j8WdVb4mPig=--


--===============1317022867517967754==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1317022867517967754==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1317022867517967754==--

