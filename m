Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3661606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gMTvDyXp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UET858sH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=f0IYkczJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=D9dFmAhM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3xIJUZ1MgvudO7vsW1d5t86agWHAXqWZeALQlDYUCt8=; b=gMTvDyXp0UUiPuJN0w2pQoQs46
	e1ZjHjc2zIcMJT2Y1cuxXlDZtf6+LBbmqSsuqZSd+LydUWLkiXtWDhg2xO/dWlJgNvO6yIsQ2+Zcv
	PSqZGsr7WQ/ftsg1L6jNPMzZhVCtakMTuYsbXPidPDcKfXIQ+6plubLcMIzTcerz11gI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY5Pb-0000000089L-3tVJ;
	Mon, 30 Nov 2026 17:43:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY5Pa-0000000089F-33uC
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:43:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7mbPOIcF5tKP3N22oyAr8w8Xo43tLH0IKBshJJqhF0I=; b=UET858sHYxUbvbar9iO42wkV/j
 7k1+xYQ+Hnq8RO8TBUftoSKGD04y5XZI7zTe3q1vX1UeKG1Iew2X72ubRqOdOPViXUJNe1NN/HzBs
 GkVherHYQ9m14tq5LW339ohk7kJtkzPA4JcweCJMSlknsKDZ5vVlL0FSGcwlpXqpi//g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7mbPOIcF5tKP3N22oyAr8w8Xo43tLH0IKBshJJqhF0I=; b=f0IYkczJdvRKRpU+3DXJrGfCp3
 VMepMCKFVnPttj4v+nLnGCwgP62tTrOefJyHfPH5xfwUJIpR7yiK8WrOKgkiQCffbc+eCfyoyOGpb
 iHDC8jdyHeYAyGjo7WVw0aSQdIi2W8GFOPgwGXqcmzDIZQD17g2/1ko44lSmDuV3Zlog=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY5PX-0000000061l-1VCa for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:43:34 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso108485595e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 09:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796060605; x=1796665405; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7mbPOIcF5tKP3N22oyAr8w8Xo43tLH0IKBshJJqhF0I=;
 b=D9dFmAhMWBXFcNKqP1f7P1f+Y7tZLymw9aKvgQABrGojg0bzYO3Xd1hLM3H3PJGIPf
 r/YomkQGk6A9MI4lLh6jKrgc0R58QSl0V64bMUKCbjeZLzeKnUZ7avjfkbWd/8MejXw1
 xy0g6Eg9O4gSnde+4TJGWPqrsZozdKQ2nawE9+i5281EWCZglzjjoWPfPbWcLHPZ7/PR
 vRRSe6AgpGjwpbQ31uJRk4z7gMGO3mw8OxK8XtPY5loByIvcihNnps7ttrcMhUX/2RBm
 S/vY1QEo41HtP63lz21P6G7Nhzz+0oGXjW0c58CVXH6ztIXBIkCE4o+JgzVMMK4S80l8
 6xNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060605; x=1796665405;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=7mbPOIcF5tKP3N22oyAr8w8Xo43tLH0IKBshJJqhF0I=;
 b=uOkktfVYzo+c1yuN23Icm/0PYFFTClkMKViiV1k/leexgZYgb+mtu1a27VK6caRAOQ
 6+fjtfmkre2rNelTDQBltm6PzDGUm1rFQhJ3aUNHahAPwQlThTSG62aR+a5ufrITRUGT
 6EWRNOV6RyGHWvL0AIkdnBMx5nTAZy/C8vELzYc1etSrZk8RJrKT7YFk1Mcs9BRJa7kD
 EdLsKOeX+17muB0BwiytkDyGYculX4WeFF+bbpObdTvRd6U3vNPJ1fTcFHuUkvbDI5RZ
 rBSu6nfNJOkME9Q9MqfY43RfIwZYZPh6d65klTsR7DqogYwSjBtFcZsQwVxupk+liu9S
 3G9Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHrIl9T+tZ7rKV9krskC2IyeImprHSOmf6QoK7Egaq+flCXufzn9/6I2dAuhci7leW5FKcA1VqFd0EiVYdR@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+Q28mcRybr1a2SwtixeREOWR5moA0MLeJHU5MPZ/jzIrsDqIJf
 3tY2SuECFjWQUqwdX9AXLgsA65Kh/4bMCn3zcwdgXjJop28Qa5HfFeHJ3Ip5YJ8VwCo4jyDKz3c
 5xDkPkUgI5b4LaQv1g30jxyAOjqfUF3oXp0DUqSIt2XJ9sfYN+uRStxNMyx6Fe32K+QPweelYdV
 6vkYZWxA==
X-Gm-Gg: AZFdTZdgirhdtJ1mdAxMq4nTY/UZbLH7LwtWDRkvJ+RmW9BUdFskrIPGPqPBK/86Ehl
 oNEibPxecVWLfikUxIUncOKqyU+2BLC7yuDg+20j6lMW/XETaluxFdgs/5IXzhSxODFHGyrcvrZ
 6/TE9ovF+ZTvn70O1qh7ZXXlue25KSFuFnLtl5cJrGQKboA1E0TNtJ7/mJ+pVhlD/BhSfM2naEJ
 F9o5LJFsOPN4pwP1AkHch+Uw4sP0G37IkLwRhlzWyryqNrGRSS9RPSskDMpX6UK/FY00cvpMtqz
 58YSrtZ8I84srNEgRUU08ZFdxGveyd4G6wKh8e+C+RcYpdB7pnXyw8eXc0EbFhBdDOCElUdZGn1
 eERc8YBGPdqCPMNP+YDzcb7cQcfn7CWqUERGLnWLfaqP1cOICdk4GIvWb3u5PrNuf+V3OLjiCy2
 UlqupAd0wYjA4uMzQqMoH8IcQcp8T9Z4+jc0Qf+LK30CgIXjztmMATwvlp3xwUhe1958jwgoM+z
 25cieTjsuz0zcTCihzl6LnmDWsfFVCvQayEQE4bgavdBvU4Zj+cMdVuti55+Jb+Cm1fNHdjqr1c
 i8DP5oUzSnxN1mf9ccJ1W2U19mGl0aHkb7vktOc0YCqO/lmZTpL3X5u1Jk7qbHOke4EY+HISOTP
 TN1jUmQwOznSzlOhzXvu9auX4Qt7uKrluoUihIbIFBH5dl/v7Yz3Wa9IQf/KZ5bkqa4jrx5kbY6
 3Hw7Ux90TEduwu/Vk=
X-Received: by 2002:a05:600c:828e:b0:4a1:e6a9:4086 with SMTP id
 5b1f17b1804b1-4bb88785a99mr648710095e9.0.1796060603665; 
 Mon, 30 Nov 2026 09:43:23 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884865b1sm966751195e9.5.2026.11.30.09.43.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:43:23 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 17:43:22 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f
X-Gerrit-Change-Number: 2380
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2380?usp=email>
X-Gerrit-Commit: 85c7e2c8f26aa6d9d85b524c190452fdf9d3e17f
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 17:43:22 +0000
In-Reply-To: <gerrit.1796058651000.Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f@gerrit.openvpn.net>
References: <gerrit.1796058651000.Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLklhMjNjZGZjMjczNmMyZWYxYmVmMDQ0YjZjMWFkMzFlNTY2MDljYThmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <914e8c681f493f5f34aedb7e6da394cea125862a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY5PX-0000000061l-1VCa
Subject: [Openvpn-devel] [M] Change in openvpn[master]: tapctl: Various code
 cleanups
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
Content-Type: multipart/mixed; boundary="===============5071095060914892385=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5071095060914892385==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4RQ9kh+cnsQ="; charset=UTF-8

--4RQ9kh+cnsQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2380?usp=3Demail )

Change=
 subject: tapctl: Various code cleanups
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2

(1 comment)

Comm=
it Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2380/comment/c64f1e=
c8_1e4103da?usp=3Demail :
PS1, Line 12: - Remove exessive comments about er=
ror handling for Reg*
Typo: "excessive"



-- 
To view, visit https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2380?usp=3Demail
To unsubscribe, or for help =
writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: ma=
ster
Gerrit-Change-Id: Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f
Gerrit-Cha=
nge-Number: 2380
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@=
lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC:=
 openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenhe=
ld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Mon, 30 Nov 2026 17:43:22=
 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--4RQ9kh+cnsQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2380?usp=3Demail=
">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2380/comment/c64f1ec8_1e4103da?usp=3Demail">Patch Set #1=
, Line 12:</a> <code style=3D"font-family:monospace,monospace">- Remove exe=
ssive comments about error handling for Reg*</code></p><p class=3D"blocks" =
style=3D"white-space: pre-wrap; word-wrap: break-word;">Typo: &quot;excessi=
ve&quot;</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2380?usp=3Demail">change 2380</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2380?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia23cdfc2736c2ef1bef=
044b6c1ad31e56609ca8f </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 2380 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichten=
held=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Sc=
hwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@l=
ists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Att=
ention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenhel=
d=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 3=
0 Nov 2026 17:43:22 +0000 </div>
<div style=3D"display:none"> Gerrit-HasCom=
ments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div=
>

</body></html>
--4RQ9kh+cnsQ=--


--===============5071095060914892385==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5071095060914892385==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5071095060914892385==--

