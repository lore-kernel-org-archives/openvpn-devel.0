Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CF8606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 00:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PBxzR+lX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PMTj3/yf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TIMCU+SL;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZdPcwsyT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3C0yk5kbufDE8NRYi6NlspjH3ANln05gKC/dNUi144E=; b=PBxzR+lX5M2hfKQBGxE48k6Wj/
	56WG7IDXSh5NlEvadqorEd2i0Tn/Bft/jHp4m7XqkBjr7BI8IJKP5E0g0weUnnxAQ1K9/Yj40STys
	Ypq59qNbGnMyHydWYOlav4E3SX022CphVjqin5VdCs05soW8iPNZTD6JadWh3J4rZIAg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xihU1-000000001jJ-1cCi;
	Wed, 30 Dec 2026 00:24:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xihU0-000000001j3-3lUk
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 00:24:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4RpeJ3CWCFKMBcpMtH3o8wioYgZBmaEoB3Ilww9dNtk=; b=PMTj3/yftQoZPoRifQYVw5JVxz
 nsSh1mFzQVQdKLJvEkNDyUcTICIzlk28uF2YrJa4Mza02BWXACUtzufiQmzGVV7eU9oS+TpNv6EvC
 sZigBrHyw1pfEjZ52d0BO5Tojvd2VojH+sy3P6l7svvSok7bKYRyvz/NM2Izzuw6w7ug=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4RpeJ3CWCFKMBcpMtH3o8wioYgZBmaEoB3Ilww9dNtk=; b=TIMCU+SL7SGFX7I5dNKZTARkaG
 pyTUBqcYBfyNOWgtFtY6+0qSxkSmtSDtSfk5DxcrvuUek13al9vNnXd6y/eiTNWR/mSBDhn5c3+V1
 MGiLL6SFaX3orFZxT9YhDm/x9D/Ov3JzRAL2HMlBMNggPyTGDXJ54zKNpnndAd6/rESE=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xihU0-000000001Y0-0EXC for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 00:24:00 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so60959985e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 16:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798590233; x=1799195033; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4RpeJ3CWCFKMBcpMtH3o8wioYgZBmaEoB3Ilww9dNtk=;
 b=ZdPcwsyTPSgZwtGQVGGpDnzah4teneaqvwL0PiiW43OFTcQxxYh+f/bYPh3wj8IlTf
 7vmUkmgzT5Wc7luc7yetbJ4IJD5v1+MmqsQe+odGYx0lwzYIn5MBlup0FIEvfERKa9FD
 4UQKUEBHu40WGmugLAfnJZJnJrOwQbMGk4F1mxkh8ucbjaxURILbV2PVYmAR7eFwFSBO
 ek+nCpeH2kJqa3OXyBsajelW58XD2V9yztwUSMqED5BLGSKc1NBr4yVlGj2HV9SHIM7q
 8n48jSZi3Q+ivnDdRP4TjaPlKjl/O5YxvtS7HvlvRZs/WKvlBkKNDhZyL91l+KyGy7rB
 uLrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798590233; x=1799195033;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=4RpeJ3CWCFKMBcpMtH3o8wioYgZBmaEoB3Ilww9dNtk=;
 b=ltam3cgWP7mfvVX+ngTM0xE5ztBDHQZ8/9Kva6n++690gMB0YzwM8nHUbI/3EeEtAI
 NzMkw7RlFXV6ap/fEO+LTLnN1G7uqr+XYozVPFDOQA+bIvXMPSj92TuFRTY4/oP88Nkc
 drOmcjRu4zCrc3paYmab7GXDRfUoJLl+/XLaRJOkqv/5I+HRf17glw2Uhn+D5hyeq3RD
 14LtMoOPnU43s1ZVc+xCmNbdQNDioNE0qbEIN3D4/ZNSACkJ246nwFrzQKL+mFWLRo1b
 Mo59fZcWnm4GWFikK80H9kfkEq9roFODT+cxw9TQWonQFhqCzctr3soHExyz5+WIvGcI
 4UCQ==
X-Gm-Message-State: AB4q+uEE5IAnFXng43VhCaF/BNX8/bYJuVvPnQ3FpggtETsvCHECfNvc
 jUp1/8ZJQp9NL3USwYrcX8XqOWqVOU0ZLC1wJQVjq4FPiHuY4oU/6lKKiDqwH/zmFVmy1Qp9Re2
 gBzZkhvMBd9DWDclCNnAOp0GpENP5Ja1bvXh5Ctpz0r2sJLbSPTLdaJhfrUCvqfOfk0liPMVaCP
 0O1X4XRA==
X-Gm-Gg: AZFdTZfN+Z9N+FBaB0OinmkUTEATm3ga4zXgJqDe4QWTDfWrOvnPOcho3eAUWOVJVuR
 q1loEbEAQnB+9pEd0aenJNC9ku/SmMMVpFlqirnCBd7OcN717iVYqG6LM0uaX+AOslEHnVAAkLF
 uxUboGMz8u5IMPQ4MaWQ0xR07C7lXXDUc9+yTQV/T9hqQhJtt7uFsELDOF/f2Vuxbt/5P3ZWQPb
 Z7lo5faXQrriasm2zu9aZF7kZ7owtfF4DFf22nggWoWkNL/XVjLpNUkBIbbgkUpPq+dW/aqkkYM
 AmuTYz+RNQvqrB3IOW+VmHR8r/nQOAGuZH1QiNuVxPWxohwEtF9wzT/Dupt5rZ794glYCiF5HBt
 CNlAFR+9xoJsFxoi/IAl1wIYoiwWiZ9qd8PCEE+BwJp5AlVLY/wIyI68jqu7r0DkVA2nRUF5qeY
 7RpnkqyFcWH9iSAsV5qZf0e938KA4tirKqN/FtHDkOljdt8P7eriPbHtp3FdsF3Gk/kAkC0U/Xw
 qPRUV0a9Rg5nvlHNRaxXUdvNfls15x1g/tL2+TIB91K89fph2c6saZOecDdMw1tt/MlmMVtPI/f
 yNoYnBjRH5THgkzCp20Lq066BTEfG8mAAm4tScmKEM2cBhN7VMG6eWHVW0bg76nSfncGX71xwBs
 iAUt09i2ppLafZKsjnDYQ+SW/0h+lqYbV42Iv1eLuhjzE309dXrU7KHdcxgoUXt0KA6ceUsWFG9
 mog866m4u7NbHfPMzDfqby8zh38g8qlsofXHfw0Q==
X-Received: by 2002:a05:600c:354a:b0:4bf:3357:2f1b with SMTP id
 5b1f17b1804b1-4bf335732f7mr158310525e9.22.1798590233368; 
 Tue, 29 Dec 2026 16:23:53 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad9a82sm546886325e9.3.2026.12.29.16.23.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 16:23:53 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 00:23:52 +0000
To: Samuel Tanase <tanase.samuel.00@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d91074a1f6ce03d6081020f441a785ca2fab3c9
X-Gerrit-Change-Number: 2506
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2506?usp=email>
X-Gerrit-Commit: 5ddba55f786b226a356e1be1b7b9b1781f224912
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 00:23:52 +0000
In-Reply-To: <gerrit.1798583978000.I3d91074a1f6ce03d6081020f441a785ca2fab3c9@gerrit.openvpn.net>
References: <gerrit.1798583978000.I3d91074a1f6ce03d6081020f441a785ca2fab3c9@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTgzOTc4MDAwLkkzZDkxMDc0YTFmNmNlMDNkNjA4MTAyMGY0NDFhNzg1Y2EyZmFiM2M5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a2dcc694b9daa5989ebce36030cdc2c0e3a7bdde-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xihU0-000000001Y0-0EXC
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl_openssl: Accept
 certificate lists of up to 256 KiB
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
Reply-To: arne-openvpn@rfc2549.org, tanase.samuel.00@gmail.com,
 openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2681911664220932616=="
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2681911664220932616==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="WUy+j+8L8qg="; charset=UTF-8

--WUy+j+8L8qg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Samuel Tanase=2E

Arne Schwabe has po=
sted comments on this change by Samuel Tanase=2E ( https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2506?usp=3Demail )

Change subject: ssl_openssl: Accept =
certificate lists of up to 256 KiB
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(1 comment)

Patchset:

PS1: 
I think=
 it would be good if this patch could be based on https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2466 that also implements a handshake in memory to not d=
uplicate the code=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2506?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-=
Id: I3d91074a1f6ce03d6081020f441a785ca2fab3c9
Gerrit-Change-Number: 2506
Ge=
rrit-PatchSet: 1
Gerrit-Owner: Samuel Tanase <tanase=2Esamuel=2E00@gmail=2E=
com>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: =
openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: S=
amuel Tanase <tanase=2Esamuel=2E00@gmail=2Ecom>
Gerrit-Comment-Date: Wed, 3=
0 Dec 2026 00:23:52 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No

--WUy+j+8L8qg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Samuel Tanase=2E </p>
<p>Arne Schwabe has posted comm=
ents on this change by Samuel Tanase=2E</p><p><a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2506?usp=3Demail">View Change</a></p><p>1 comment:=
</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pad=
ding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2506?tab=3Dcomments&am=
p;usp=3Demail">Patch Set #1:</a> </p><p class=3D"blocks" style=3D"white-spa=
ce: pre-wrap; word-wrap: break-word;">I think it would be good if this patc=
h could be based on https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2466 that al=
so implements a handshake in memory to not duplicate the code=2E</p></li></=
ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2506?usp=3Demail">change 2506</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2506?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I3d91074a1f6ce03d6081020f441a785ca2fab=
3c9 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2506 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Samuel Tanase &lt;tanase=2Esamuel=2E00@gmail=2Ecom&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arn=
e-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: =
openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: Samuel Tanase &lt;tanase=2Esamuel=
=2E00@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Da=
te: Wed, 30 Dec 2026 00:23:52 +0000 </div>
<div style=3D"display:none"> Ger=
rit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels:=
 No </div>

</body></html>
--WUy+j+8L8qg=--


--===============2681911664220932616==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2681911664220932616==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2681911664220932616==--

