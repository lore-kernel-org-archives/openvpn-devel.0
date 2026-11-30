Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FE1606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aGbVTPSq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=R4dkJZZo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EZoRN6lq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=K4YNmVCb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4eiv+Cn8jEiN3E5dTxzMZcgvno26185+nyXiEPkG03Y=; b=aGbVTPSqJ2Z4ka4erDkQ805nLD
	79Lc1U+zm5Rj7xrvKCU8KTrdSFp1oCHUQapkGmiMPjWEagqsafHsKbDYRNIQjPUtsKKWhv9I9suPD
	ZLaULw2MIEawqgQr3FBX90pBQ7rTeW8mASu0NpP1b6g3Sf2ai/iYFc5AFvxyIDRzFydU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXyHy-0000000079x-34qY;
	Mon, 30 Nov 2026 10:07:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXyHw-0000000079h-3JuG
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 10:07:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=phajoMx0F7VisqoH/9+qk8KIC0nUYO/msl2E0onuQ5Q=; b=R4dkJZZoYhxiN1E7opMwxH5OFn
 VY8KPk/v6E1vzzt8p0hp8KK6gByOHzg1RY7uAG1Crb78QWuBXALT5JTCyCKevNtjEN06jyb4zF1bl
 MWt/KqIc42+/5IUf5FrwnQ34I4KBZ3yKjvvQ+52cGeGuN4wL6PD06iRvdmLgRqHG/2to=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=phajoMx0F7VisqoH/9+qk8KIC0nUYO/msl2E0onuQ5Q=; b=EZoRN6lqZDmrk+8kcy8DVqvWad
 rsbWi1vS3QgDLmt0/ZAtU4nNcID9A7sjfYH7xcR/kK3luj1dbw8fk+qGJVCzpPlsZiRAPlS+5+E+Z
 6ABsxpw+A4NHT90ydcFuSqqpNwgCjApGITeGFAUdgRrII1P6bNd1S0qanFBY9cCOVR38=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXyHv-000000001bR-1aoZ for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 10:07:12 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4a2d6d01ecbso54016535e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 02:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796033225; x=1796638025; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=phajoMx0F7VisqoH/9+qk8KIC0nUYO/msl2E0onuQ5Q=;
 b=K4YNmVCbxvwD9pgxwmXPCn/jiGYWKe+PXT7TLAjRZbQH/zHRRSNwEZz2ixS0h+TzXb
 gL30KNC+ts5YBs5clIe2a96ayYcBWr87rmByfuS1THUsvzTCj1eGanjZZ/tCfjBREAsn
 +x3Kq+1zRb8Guv6VYRr3QEF4xoUqerrJBu/JStSlz0Iq7/zmkkfxMHJFqkp59yT+lW4e
 PqHLjfGhUkGJq354FR+8fuZfBxU6zCw/kPhrcFUXj1mg/oN9hQU6qyWcaHzQZGDfPgu6
 kuBKl4jAMIU3zJ/tKAYOVQjKo8I9NVsvKUk9jmPNvUeSkx78BzYxyhwAjN9WmRUj2bwr
 ebMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033225; x=1796638025;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=phajoMx0F7VisqoH/9+qk8KIC0nUYO/msl2E0onuQ5Q=;
 b=oQ85dowSqg1eFlILM6LRlqxsKl3nWjkir9UmCi20ZrJq++6viebhL2WZDTcchmM83m
 up/9/0yRRNRyRmY3udoG/JK3OaXzEsrWBN0uZsWq5FMpR6LQ1CkQdtdoHr/EtghM7fPs
 blLhdNMbI9jXKWPPO5fZBV5BLgbFRPQzkyvtDf0SidR2OAwbMGM8aLi1UY3qo8Bux1px
 4qY+r7hncIsAcr4Ph2JAxHxRUy0oHE++joY6iTBjvi8Cz4+iCmexFFRZiueI1J+bfQsk
 CDvVJpeRloicjeF+CNBRMU3Xars49FdcaUeKG1gyTJjztom2Ksv7hnOWAjfVT6BB1hmP
 YHPw==
X-Forwarded-Encrypted: i=1;
 AL+hErE7UXwvFvp7VPIBeEqYne05mCrZqz1wb1IbDv9ysoXQ5D31yUCcfmJ0iJgSCJEO7Nr9hWnQExvWKws+JNXv@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9t6qsHXHEuztEU/umhhl7OfJCbsgZEkXDcldhcBgf/5ity+BnC
 OnEyjxLsURG9r5PAgIq3+WXLnF4URnmd0JUJuvDztlUdWbKyT/Pe4aqlKC8P6Y6t7kTdcmI8FIZ
 X9A+tRzqlsrNtgXmU1g8PSUjYXgiXdt+bEB/B4jbNfJqkpiwfU36VY/8zbDjodamoVFoP
X-Gm-Gg: AZFdTZcQpH4khIk3mlzlDIUR+KIrg8YXRyCgCwY2hiAACOEBCoJ7O3Fc2lQSre6nPWc
 T504hO8vQxmv+Zsc0Zen+XkrHjkaleFNmwl+KH5QEZaUuVkLOLTxA9DCs0qwtGGVB4yVv5P7udW
 FRBr0dv1bTE1kZ5mGH+jxSWEBDTI98N70r1/Av5wfRKollXrzH7uAuYjNiHbYCBBVo+54Y6HIrt
 Xt7ffsSDvQwpYoJZBK4TVibJRUNKYY7U2thm+VMuhbWJ+wZ3DdtefJuOA37c4MHxYTO/khVtsKT
 JK6y+pmBqn3vC/gnIp7DrjS67H1XzOBIiXxUESvh/qTPOaIYG6WcmG1Nnl52Et6MFz4NBIW1Ahf
 nlXVRy7EwTLReUpKvb7LeJ3V4nMOQRbaEaPoWqbqYJ/8Pm6QXQV76N2WKKQZD2/ccbI1oNvGG4T
 GHa4YJjC+Dk5BbGnYHoRLGvYM0rPFn4GczfeSJfYeI/j//71/wLj8oBUCQJcU4i2cOb3Oq/SQe0
 c2//zOYA0Axovgcxd3Gt0TvxNB/+uU/EF4JNM3nh74BM8fEXvpnFPTPfqmKirozZYpVDCvhVfqc
 Ytz7QX3NzkxrKfsWBatYl2E7aUDkvPpNvUZyRrAmD/7tjFJfoqbKSMVW3rj8GB7Y0tsZDTQseNj
 mvgyuenuv5A9cQbAi8i5CyZb+hm0/sEBJIHqHq61gKCVRM6Q7LsYDi34RO8EARklUKpiRDkqBsV
 KAGOSb9/B3Tq6rP4IV
X-Received: by 2002:a05:600c:8486:b0:4ac:aae6:6401 with SMTP id
 5b1f17b1804b1-4bb8880606fmr664285335e9.12.1796033224557; 
 Mon, 30 Nov 2026 02:07:04 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9846sm1063063385e9.11.2026.11.30.02.07.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:07:04 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 10:07:02 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835
X-Gerrit-Change-Number: 2372
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2372?usp=email>
X-Gerrit-Commit: b31c3815de535b14747aa401bbb02acd91a63ee0
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 10:07:02 +0000
In-Reply-To: <gerrit.1795979787000.Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835@gerrit.openvpn.net>
References: <gerrit.1795979787000.Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTc5Nzg3MDAwLkllNjIyMjFlYjgyNTZhNjY5MWU0ZmNjYWVmMmUxZWIwZThmNDljODM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7dc39e9111ba9efec97f63a540d3d34bc287b1b4-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xXyHv-000000001bR-1aoZ
Subject: [Openvpn-devel] [S] Change in openvpn[master]: t_client: don't
 abort the script on a stuck tentative state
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
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1660554237266266050=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1660554237266266050==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="FRI/PaX4f/g="; charset=UTF-8

--FRI/PaX4f/g=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372?usp=3Demail )

Change=
 subject: t_client: don't abort the script on a stuck tentative state
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(=
2 comments)

Patchset:

PS2: 
Simplified=2E

The post-openvpn check is gone=
=2E The pre-openvpn check skips the run (with cleanup, because test_prep ha=
s already run), and the one while openvpn runs just records the failure=2E
=

Let me know if you want further changes=2E


File tests/t_client=2Esh=2Ein=
:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372/comment/6ae44cfa_b845076=
b?usp=3Demail :
PS1, Line 576:     fi
> I'm not sure this makes sense=2E [=
=E2=80=A6]
Dropped the post-openvpn check entirely=2E



-- 
To view, visit=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372?usp=3Demail
To unsubscribe=
, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Ger=
rit-Branch: master
Gerrit-Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c=
835
Gerrit-Change-Number: 2372
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan=
 Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
G=
errit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-At=
tention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert D=
oering <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Mon, 30 Nov 2026 10:0=
7:02 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-T=
o: Gert Doering <gert@greenie=2Emuc=2Ede>

--FRI/PaX4f/g=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>R=C4=83zvan Coj=
ocaru has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372?usp=3Demail">View=
 Change</a></p><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;=
"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-st=
yle: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p st=
yle=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2372?tab=3Dcomments&amp;usp=3Demail">Patch Set #2:</a> </p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Simplif=
ied=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: br=
eak-word;">The post-openvpn check is gone=2E The pre-openvpn check skips th=
e run (with cleanup, because test_prep has already run), and the one while =
openvpn runs just records the failure=2E</p><p class=3D"blocks" style=3D"wh=
ite-space: pre-wrap; word-wrap: break-word;">Let me know if you want furthe=
r changes=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File=
 tests/t_client=2Esh=2Ein:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px=
;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372/comment/6ae44=
cfa_b845076b?usp=3Demail">Patch Set #1, Line 576:</a> <code style=3D"font-f=
amily:monospace,monospace">    fi</code></p><p><blockquote style=3D"border-=
left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">I&#39;m not sure th=
is makes sense=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"=
white-space: pre-wrap; word-wrap: break-word;">Dropped the post-openvpn che=
ck entirely=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372?usp=3Demail">change 2372</a>=2E To =
unsubscribe, or for help writing mail filters, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope=
 itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"a=
ction" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372?usp=3Demail"/><meta =
itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"disp=
lay:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> =
Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: =
master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ie62221eb8256a=
6691e4fccaef2e1eb0e8f49c835 </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Number: 2372 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </di=
v>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razv=
anc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </di=
v>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@=
lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2E=
de&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 30 Nov=
 2026 10:07:02 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments=
: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div=
 style=3D"display:none"> Comment-In-Reply-To: Gert Doering &lt;gert@greenie=
=2Emuc=2Ede&gt; </div>

</body></html>
--FRI/PaX4f/g=--


--===============1660554237266266050==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1660554237266266050==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1660554237266266050==--

