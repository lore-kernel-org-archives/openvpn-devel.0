Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09094606A682
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 19:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GMGIbI9i;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=L9d9By/d;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hHWN0+Z6;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WM02KSfH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eHRiHOzy46S99LNLwLLn+SkBMqhsV3dsh+d8ZJXqxiU=; b=GMGIbI9i1HBDmD3c4JIAkXv31r
	oy/az6alVVFWOA16NoyDBoc2Bso+FMH496kRvgiXVbCfWUxGUiWo2UVbHN8/3iVrlC0fhw8dW60Tf
	bfifw1bGspXE9h2HtrdKN4MPqVQfrpOXen0yqVwmVsPFqa7Rlx2nM32PLCkSnd34jOjE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg57v-000000002sC-3rEF;
	Tue, 22 Dec 2026 19:02:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg57S-000000002rf-1s9K
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 19:01:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eGkWY5frpsnbGoyeA4JLMXf6/TKjE3+HUer1U/iDDNM=; b=L9d9By/dg4tDgbrGniyRMClehF
 a4P5mKILZkPyW4itKIcG0KfxCF3NYQF1q5pmB4i/+/4Jgi62x/P1P7slToxaNGBf1L9hKNaffDGwr
 sOK02Uf80AhGEqMAy9HxTEr+O+O05Y6LdLysqgBHChDmTAY13uMk1ekuHvhrG+Xm/Rfg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eGkWY5frpsnbGoyeA4JLMXf6/TKjE3+HUer1U/iDDNM=; b=hHWN0+Z6nLN3bMLeqmOzBCDfSJ
 Hn1Gmt3nYOOmyi0FgesHk5vK4NGTfBS/ZO+UyiCw/7ai5O6U3MC00ifBjSH4EyDcbQAarOhGHYtw+
 nb/3HM5HdHgL1QXeE8drOF1mINwbpizR5valYuNokeJEBO19tWCfdtF9RTPY9qDGPtMQ=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg57Q-000000001XF-1Ojw for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 19:01:54 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4eeeb4fbd5aso680575f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 11:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797966106; x=1798570906; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=eGkWY5frpsnbGoyeA4JLMXf6/TKjE3+HUer1U/iDDNM=;
 b=WM02KSfHcbK5Z9sRBh9DPuawPlihRrTGhVvmIfYqP7MYdxh8LUdG2+EO5TcLzFhLJU
 NVFkVYh2gIhkGfqIPyXU74s5YZGRQNa+bRzKzsw1U6I5LzNXzQ3Bw8VuABcalw4pbM13
 6zSPl/jlm6BckDYlo8pkBvsUceZqKs/2JYkzueDkMLin3Qo8j4V6jmjJKC+Prh/szp8c
 7aVzYVz/SzUasa/9Trqh1Gq65Pa972zg9WfhZXQuc5ALiheXeQ2xJYgt1UxeXJDFrUPA
 FCK+BALbTXgEbVIDPg/Hrf0MYzlGM2JqHCB7ti0ZBMYTmN0mQJUJF7GGg7fUALCaperv
 4XtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797966106; x=1798570906;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=eGkWY5frpsnbGoyeA4JLMXf6/TKjE3+HUer1U/iDDNM=;
 b=DVVx711MQijBbsaSmJqN32EPXsNtDJ39pB2bf4f7/4hEPor8rHJXPq/L/q1rom8MYT
 Bsvy9d6WlX6tD59Y2O6/Rkj9hYpq2vtfnr2r2ULCHjHFw7DiVseWZZ2W6TzsKge3gLVA
 3hg1PjtTgLzEs2V/csgI9nTq6Rd082ykieM3eakRLYkcPRV9vFsLzq+R7ALgNB8PMVnq
 PQSSA/4kUF3LSSKei3JYBoIn3OFDHWeWxndm+4oTgtf8osj7LJNzAQUOPdOZdRXBF/vU
 txnYYFEzyWBAyiaLMMwqiUCrw+M+VXgTj3/4qi4bAagNSUbAZoUr4Iug47hRw9tuu+KW
 LDLw==
X-Forwarded-Encrypted: i=1;
 AL+hErG5y5du5sO6O+DYR3kuQ3MDt9DgPT0yKBfVdRXA699soco1LYZLypcb6/ltGvRm42gDOQedlkAOvq0zQk1j@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHrBbzrc+/ybdyJbUPpqH+PatXDYfIR23nsc6YHDBa04ytdfjsA
 BIviYC9QbQDNUr/A8O4xRHYhTIqdofbaUKVz0ZkZpLg876U69hKmdPaj36h/sUtEbRoavKh71+v
 EJmVauvRr29VKlv46OinplPcmv9ldzczFUeLh7D2MkOj7ZeqImgT1k8Wwm1wynqAAFW0x
X-Gm-Gg: AZFdTZcbSPptlY1/cjdU9CTqW9+Y3nP93XWgbC4hJj6YyztWPWKs0+v7GseTQUCcTpm
 N8DNidmQ3ljwoe4Gs840Yv7NdS9XvmvMOxv1gXnAua5qV97uDU7ZahzSQfkOi3LS0QnEK0oxSr8
 +a2DxmLUReB+pLGT3shj0SPA+3MwLgoKh9PvLF2YpJSnRGvsBD98hlaPWTkKSouG7UF/7MG8SMY
 XzoTHeLn35elazJT+JHRWM9qeYFKhgj3uYgDH1D0Epv5j2sCEUCb3v8kBUFWfSZzPuX5MXqCPQp
 HmoavUrE7RKw81AktFzLVMUV9SW0/aZ8yRShhTRs9spFsDsQKd9vkNjUvwC9C2eqpyKKl8PgYeM
 +ke8tot1RbkIqil2PBJK6uQwuhTB2tMTBLKD8/DwK1KZ8VoBE2Pey1BBTRE/fzPnFRy9R0zfd/o
 o6lypvenHkF/ie5BxYmS8WOZpZcY2dp+4eC441HgMfCone+1UaqR01ll/YFGpQfshsH/H4JbMDK
 EM2wWo8Qtk7iG7oLqzqxeylPwFi8YRK3tI39pXRyhXubAmDMyGPOGS/6gsm+AXj3nlYC5ywyrwL
 gPGkzRsYyXnHm+lprVP6qz1QAUR1dtrAQbNrZHf2izLfkXd5RhjJFQE++5MD8ahFLj/Uk0A0xxt
 DQjwzI4OURyX3SnR4+kUX+v8eFLmb9Wb8kUiIQXEVSfRrG6ZU38LGLaAW3uhoh9+8Cz7NIylwcE
 HC88ermrKgVsVZdBlN3k6YcciYyRQirPvLIgLCuQ==
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id
 5b1f17b1804b1-4bdcf8dc30bmr54025595e9.27.1797966105567; 
 Tue, 22 Dec 2026 11:01:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419895sm23877047f8f.22.2026.12.22.11.01.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 11:01:45 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 19:01:41 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ibefd744058dbda526527005e9e749cd8548bdf53
X-Gerrit-Change-Number: 2455
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2455?usp=email>
X-Gerrit-Commit: 95bb744d3d05f41d3961b7ccf3e1863b91d09559
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 19:01:41 +0000
In-Reply-To: <gerrit.1797861053000.Ibefd744058dbda526527005e9e749cd8548bdf53@gerrit.openvpn.net>
References: <gerrit.1797861053000.Ibefd744058dbda526527005e9e749cd8548bdf53@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODYxMDUzMDAwLkliZWZkNzQ0MDU4ZGJkYTUyNjUyNzAwNWU5ZTc0OWNkODU0OGJkZjUzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d19b38edf9df8c63668eac02b4071be0bc801db0-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg57Q-000000001XF-1Ojw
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
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1989156556599125370=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1989156556599125370==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="RTrcp64+Jqo="; charset=UTF-8

--RTrcp64+Jqo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2455?usp=3Demail )

Change=
 subject: options_parse: Change index parameter of check_push_update_option=
_flags to size_t
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 3: Code-Review+2


-- 
To view, visit https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2455?usp=3Demail
To unsubscribe, or for help writing =
mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ge=
rrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Ger=
rit-Change-Id: Ibefd744058dbda526527005e9e749cd8548bdf53
Gerrit-Change-Numb=
er: 2455
Gerrit-PatchSet: 3
Gerrit-Owner: Frank Lichtenheld <frank@lichtenh=
eld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn=
-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <fran=
k@lichtenheld=2Ecom>
Gerrit-Comment-Date: Tue, 22 Dec 2026 19:01:41 +0000
G=
errit-HasComments: No
Gerrit-Has-Labels: Yes

--RTrcp64+Jqo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 3:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2455?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2455?usp=
=3Demail">change 2455</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2455?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ibefd744058dbda526527005e9e749cd8548bdf53 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2455 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 19:01:41 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--RTrcp64+Jqo=--


--===============1989156556599125370==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1989156556599125370==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1989156556599125370==--

