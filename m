Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0389606A32E
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Vo3ej2CC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HskMGylh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AbJo+kIc;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=H4hxe+hL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KzdGTwnNKUBej/V93XnnN2Qo1zq3ay6Y3MGJe7Vf04E=; b=Vo3ej2CCmfDnMptL9g0YHvoyfR
	xucGMA5ldETrXOxDyuzffeT11+lRR54+vZ1j6YN1xDNmRu+GtVYT+BbGMK/HF3oXhyeIoVwmLILV9
	LWPkRhjiygz+C93FFy3XnRfe6OYo1dt61CUNGDvW+n9Wf1SWu1tTSRLoPgAnnMYbGXq8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeZ8c-000000007vq-07ie;
	Fri, 18 Dec 2026 14:40:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeZ8a-000000007vk-1tah
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:40:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HSry7sOsgpHSzmWT57LgLyycq8jMwf+d/G6OD9HB+Zk=; b=HskMGylhM2ox8d3ykH91Vrdlw/
 ws2j84Muu1F6dTQ/i0uQWBR6h9yPw2HabJt2vVggnefy1KxtmpUfgZH2mZXPeHPCyo8vr6LQ+4r+V
 bb7LsIEtNFm0bJV20yTf5WcFqN6E+THAaqJuu43CtAUC8JPWpfW/ZBvFsxb5eeAqvnjU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HSry7sOsgpHSzmWT57LgLyycq8jMwf+d/G6OD9HB+Zk=; b=AbJo+kIcOf09Sl+XTntGa54Ats
 qOvNR8PVw4T6b/EWRGZiLSfdXyUlKAja43DkRo1xMaTplVJNyD/OQzacS2PYnRdS3DYFCXYBd5i38
 n/tHuTD5y1xQ0v3pxogJTC9v3/AVoDlvKJNBX8xWjMVTDx/nT5CmBPFTesciM7jRomSc=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeZ8Y-000000006dy-3RW5 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:40:48 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4ed8035ab61so531140f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 06:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797604840; x=1798209640; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HSry7sOsgpHSzmWT57LgLyycq8jMwf+d/G6OD9HB+Zk=;
 b=H4hxe+hL/++O/YMDEbZrGUvvAvTRNsvF4ymErpAMzGtQNSXFnlu9OH9zUP4aX68Cjc
 NqpSwBIzYeJjkIfU+Dp3pKMoBcSQsVbk7qWuOg3BSt+/F5Vs8EZEdNQil/OydTP2YFR5
 jCHBYwAR4PVXyhY2XCtgT/lYw5AJ+S8zQmWYjZ6Mn242gqxOZlAvAsDAIUtdoT9Zxyug
 CWGMDo30QWi4vk3aq016U6zu0Iam/+uFTikZOgPhV40MsiZ6X9K9/ejkRPIab6iUA3sz
 hDeBjGNQflTVDCapqTPmfnpxlPvzKm8DvA6l7ZvPwxRWZ4mOVw6uYxSdIFU50cf8yldd
 skKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797604840; x=1798209640;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=HSry7sOsgpHSzmWT57LgLyycq8jMwf+d/G6OD9HB+Zk=;
 b=xnIAfmA2JicJ9Di037B1yrwV09/TDf2vVFk69w62SQYgFzwxcwlXCMA23yKqbZEorv
 +C5Div2/+oIcIR35KJbfG/4HPEWBdZCROT4kFjizQ/ZYH9A9AZI8AJyFD2caZ7mPIwRy
 i1lP2YvL4dBeGiyaa0AKvuQzC4Mz9DuZIYP5kc275LGBpt2GdWk9fVMYeaohvSXKYrAl
 1ZuoEbqD5wgsFBpQSUTCvGLnpRbJ02Z0qz6LPP4BkOzamxqS4wkGvAwDjEI3bm1kB8W/
 83Ch5ee5s5p1jXKbUO1RGaOkWHgAANo3DeXEJj2JVjdYRam8sRa/UgqWS1rPPz37XHVQ
 JWIg==
X-Gm-Message-State: AB4q+uEgHKPMPi5KV+K13VkVTIzJaKxVWdx1+eMro0yMAy0o6eLBxSZY
 GgpfGNwxsbWiXUdL2og2kNuihxHmcOu0W2KjEQw5paXsifN6kht0GiOQrbC2jPhAUUPEG3FVHER
 2RKPsKlCcxbsROquKCpKK4DyylswVZ/lJbLpym8d2ZcWXxVUHwXCg1PeLalQAdsB6LGUpronveM
 Jdcndrcg==
X-Gm-Gg: AZFdTZfoaLNV6ZhTe/ShkQFxNd/JTY9a5dS1F+pyA++796FkxXB8GJ9DrLerO9V4rl2
 JcUtEXtgBhqDrOUrkmbcmnJJM808l8cZO0ltpmxxmZVPqnwWhSKRfVj2j9z67F0P71o/gbVlXTp
 g6zniV8AmrvDWZ0fkYfqTqLPtx7qjfQfS3sgHHHCPIei3oGvxlkApnWU7oLe79uorSEl+N0NrV8
 OKMH9RlNvAKlHsAIbaRGg6S3GC3wnMxopt7eLhkh9ms7700AVe62he6+kkvg0wg1kcz87PHuMdI
 HKVMW3Ksn89HhYhxpmsufkADkAeLu570OojAZ3fOx/FZMz21yCMSWdX9U3sQAYZZPW3yZ4N4igs
 EMbmj6cW3ZKVKSJC56hJpJvbfJz/Pv/IQebo4Unc2C1eite4HExcSjD7ZU8Hu6N34WKMoiq+U2h
 IZii3vk/Qr8GRoQwmjX3qUcsHq9/T/Ywe0fNpZQ5Lu6T7zBQ0MHZTHCJC+tUTx4pUZiGgyqXoBx
 ii/3JTEnIXqQX8v1jPPjKMFZQnhSXD2SzbdKzjqUi2T1YmSpspJE7992IvqJYhEq4EwSIErfVw7
 iRmNfs934uHxHtWvyv/sH/VWt0WauY2c8KN6qRY6SbqsvCJW1W0dHgY38/rjMVN3nb6Kw/mfHRa
 3Yx1CMXFMr7CsSq2zUaL4GBhBBjnMuR0fx4ArTFoL2CEZ2Au3hcP9Bf15U3lg77ka/bFuI4AVEi
 uoAYIf/bwNa4kEreV/33dnXoKwt4jZs9EtYVGjxQ==
X-Received: by 2002:a05:6000:1789:b0:48e:60a7:e0bd with SMTP id
 ffacd0b85a97d-4ee512aa80emr230175f8f.17.1797604839950; 
 Fri, 18 Dec 2026 06:40:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5bf52882sm20124782f8f.32.2026.12.18.06.40.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:40:39 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 14:40:38 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5
X-Gerrit-Change-Number: 2433
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2433?usp=email>
X-Gerrit-Commit: b8a361eca90dcdfc398f653145163a1ba31afce3
X-Gerrit-Comment-Date: Fri, 18 Dec 2026 14:40:38 +0000
In-Reply-To: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
References: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzU5OTcwMDAwLkkzNTQwYWQ2ODI2M2Y3MzlmOGNjYmNkOTE5YmYyZjk2MjE1YWIzNWE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <44cb3d6db4898be8b0a80e3f0a8e9955073cd6ef-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeZ8Y-000000006dy-3RW5
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: warn if
 --hand-window is not larger than --tls-timeout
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
Reply-To: arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5177160231654386733=="
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5177160231654386733==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="a3LFPhRkfl4="; charset=UTF-8

--a3LFPhRkfl4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: R=C4=83zvan Cojocaru=2E

Arne Schwabe=
 has posted comments on this change by R=C4=83zvan Cojocaru=2E ( https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail )

Change subject: option=
s: warn if --hand-window is not larger than --tls-timeout
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2
=

(1 comment)

File src/openvpn/options=2Ec:

https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2433/comment/a7622492_037f8b6b?usp=3Demail :
PS1, Line 2558:  =
           "a lost control packet will fail the handshake",
better:

a sing=
le lost control packet will cause the handshake to fail=2E



-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f962=
15ab35a5
Gerrit-Change-Number: 2433
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-Comment-Date: Fri, 18 Dec 2026 14:40:38 +0000
Gerrit-HasComment=
s: Yes
Gerrit-Has-Labels: Yes

--a3LFPhRkfl4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: R=C4=83zvan Cojocaru=2E </p>
<p>Arne Schwabe has post=
ed comments on this change by R=C4=83zvan Cojocaru=2E</p><p>Patch set 1:<sp=
an style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; paddi=
ng: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail">View Change</a=
></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0;"><p>File src/openvpn/options=2Ec:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2433/comment/a7622492_037f8b6b?usp=3Demail">Patch Set #1=
, Line 2558:</a> <code style=3D"font-family:monospace,monospace">          =
  &quot;a lost control packet will fail the handshake&quot;,</code></p><p c=
lass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">bet=
ter:</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: brea=
k-word;">a single lost control packet will cause the handshake to fail=2E</=
p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2433?usp=3Demail">change 2433</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2=
f96215ab35a5 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2433=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=
=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Commen=
t-Date: Fri, 18 Dec 2026 14:40:38 +0000 </div>
<div style=3D"display:none">=
 Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Lab=
els: Yes </div>

</body></html>
--a3LFPhRkfl4=--


--===============5177160231654386733==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5177160231654386733==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5177160231654386733==--

