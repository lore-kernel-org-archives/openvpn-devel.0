Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E956A606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 14:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=muU8iaO9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EsVKEpk2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Bh7l+nOM;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VqsV08uX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7lWMMaj/I0w/LKKEPMbQvo4ITxY7KT3yGnOaNNBqmpo=; b=muU8iaO9PiWLH8afXU5HrfqQSP
	EX2KrXm6AA/6o3uOTQR3Pp6EKZoCNG7dFZXXnZWONidZKdaAOZzoKxaBYx0Ha0Q2YzT1HYaqRq5ol
	7eTDnIRanT7hgsh9EE2Gk+uDesRszvJ+jKfp7QPumrrTWSvMLu+ExUlSxLu9cqR1e3TM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhSLD-000000005DQ-0O6P;
	Sat, 26 Dec 2026 14:01:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhSLB-000000005DI-2Gpr
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:01:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dGY3wb5lo2PFeN1nMzBm5cb6b6mQYKiBUPp0YB8jbmc=; b=EsVKEpk2pZAIoHCfK9PsL6290n
 cInWX6d8VIch9mTQCDidAsppoVsYDGnYekYfdFHB5tKLX+UUiMYPaBDQPmdpHNuRJ4/xjFQrTiH/B
 PlNf33HqoKFN9AmxteZwQMVTAwtenWUuGXZBABaHBObQ04TitZphmE9B5enyG5sUWNGY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dGY3wb5lo2PFeN1nMzBm5cb6b6mQYKiBUPp0YB8jbmc=; b=Bh7l+nOMhSXxVH0p91RNAdOJ69
 fyWJf0RoKulkaP7ceQOv+p5Ha8zTCfGP0FLW6W/uDuAsFVuGZ70tn1jg/ysOutvRbf9ZCk5ronEhx
 LFn/7N43lnefzDzxCuR6xBjxIyznU43Ruvk8BQD0ZVXDuXugOZ7wSRUeY8uX7zFgH8do=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhSL9-000000000TE-1xUX for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:01:44 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4efee1d20d1so1986162f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 06:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798293697; x=1798898497; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dGY3wb5lo2PFeN1nMzBm5cb6b6mQYKiBUPp0YB8jbmc=;
 b=VqsV08uXDzWHM4zZqrlJWTmb3Bwc87fbfBr7/Cb+S1eehfk9ZcsM8GLBDsD+ycoNH7
 RoV5njW6ik6LB5tobmF04xloN+x1E8HOpqaI29cxWFHS7ifUFZdWFYnpHCyYFfvZF4op
 dabEc9Of/4jWGRbadYNwZuQcjmwzJDf4XotpaiN6hw+Ue8d2xt9i5OOJEitR12EeHfj6
 USxLNUR3lJaIPWB4EyAks2/qgXoM4qPbhQH56byaPlePi2RsQmhkPIr4F1BvfsoAVC2w
 fYQG1+ziQBlZHzGVt1ngqGE44bs4WYUQSO9Whtll0mGuSZIcj0J2svWNxr1MF2l5hlqG
 dvTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798293697; x=1798898497;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dGY3wb5lo2PFeN1nMzBm5cb6b6mQYKiBUPp0YB8jbmc=;
 b=a4fzqSlxp1W/mx0f0sZH7vYOoj0yKMhEkyEK1VwMpVwwxRegy6+hn9Tl0GIqw65nSp
 Ogi4FKFafEAjspGaY1XmZgm6p449Q/DQbsYF7ZfhK5AXCD4LUssf4mJboEGhdxw9LH/w
 GZM9csjaTct2XvzH7t0lvJNa/DXPUhMuJfYzhoIScMDUbpO9177gyhe8yzyAdHROgXoo
 3V6RTEIwTMn/7Ly9unJq2KrJITuzKzXjqtg8fgYfkcNfFREZos/kuu5TEUvc7CNM5dVX
 +TLEaieN18GeUUAzcQyQSmVpFeeJKruBEP5ilFeHEZPpQukh4YQjbOoNnSnb7xQTDDJR
 HKjA==
X-Forwarded-Encrypted: i=1;
 AL+hErE/yjYDPT5FBALwXPkYIIyU3xwcFA5/V9ddxW/gR6rBJ/JOBzflN0GhBXJFTIV27DP54tdlFF8bDXj3kOHP@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEeJPZZqVL6ZrG+arAjpr7ANqWoI8uqAG6zBBSJ3SPIC2Q+uLk0
 Vq/At9fV8gfRyyRzcXWjJTfOobcZo2aAwVuJeEgLARnHW3ZjPCbCpgLLPfa1q6nrqyNfi2DYZYj
 wgKNn1FhF0NfJpuxv5xYzevdFIHpCIBDn4oD3FsDKvKZo6wcLdlrzpVCXRPxNTBly4w0UU2HfAm
 md2PtuLg==
X-Gm-Gg: AZFdTZcHQPDGZdOlCrl5GWJ1uSN4rMOx3Mu0kExm9Wo2sFxp8YxWRwVm7J2j8x6Rt3F
 4DN8Xy1uPf6as9YjfQkfgIx1HZoXJ3NNDQ0Hf7vCpksdTjqD73TGgh2odIAgaG2Zu+vG/Rf5WvD
 5UyQi1XONud8xXjrufJOHksabomdr4Mwc68WogQrbY7A0/mA9inNlO6wHP6MP0zIJ6AahV7gE17
 GfoOp6FCbgTfISvJsH408qDLawprS1vaErt7qAhknWjkGgzb6kJ2f67OjOjREj14HCvoxp7ShNl
 xqXxhhMC6O7ZWi4q1KwApl8+vtvCQ23wzB0L8CBZQBE1jLNLuEWZPGd/n/LlEOXfHW2A9khQjww
 dQiPGcr2AIXFoiK3D1Z84IFAfSkNTkjvLDw3VB1j1bfPIvp6/4TWx5x4cI84Viv/hE4FaCuLfAm
 6emf6n38stDXeuWOT45i+wu/dwbnWNNBy++77B2FMwiJLZjd06YAgkFPOOgKzQbyRxPDQhkIVVm
 HEf1o4oRZEqivAFEXlMheuN766A1JI1T7TXlHi/+Y80W2U03dS9Y9vrsN1ZVB1xKKmH9wlAjgwu
 nVZBRbQI0F2kK7qh9BTI08J29LGUfZiV6dbd53QAX3OT1/A8rN4A4ISj29kkdplmueCv+qSLUSD
 3tDFQalrFDxZ/xqvbhDXFhnobg99xsGwi8P9T4qKf1te4+bQf+72TgfOqgowd3PvOCFyDVDkJb6
 1YU1aGmKBwJRdOG4Gep23xXyBTgvTkzE+/g9TZzQ==
X-Received: by 2002:a05:6000:25c3:b0:4f1:5b9e:926d with SMTP id
 ffacd0b85a97d-4f15b9e9a5amr5477616f8f.44.1798293696185; 
 Sat, 26 Dec 2026 06:01:36 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efc12e8f12sm40744118f8f.37.2026.12.26.06.01.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 06:01:35 -0800 (PST)
X-Google-Original-From: "Nexory (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 14:01:35 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d0f15a55bb8e8467b75a5cea7e5787e528df131
X-Gerrit-Change-Number: 2483
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2483?usp=email>
X-Gerrit-Commit: 8c108a1bde98da8e07e6aa5b610dda6e99ec20c7
X-Gerrit-Comment-Date: Sat, 26 Dec 2026 14:01:35 +0000
In-Reply-To: <gerrit.1798239500000.I3d0f15a55bb8e8467b75a5cea7e5787e528df131@gerrit.openvpn.net>
References: <gerrit.1798239500000.I3d0f15a55bb8e8467b75a5cea7e5787e528df131@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjM5NTAwMDAwLkkzZDBmMTVhNTViYjhlODQ2N2I3NWE1Y2VhN2U1Nzg3ZTUyOGRmMTMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b49606643a3e157f55a48eca9ae29500e2a1abd4-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhSL9-000000000TE-1xUX
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl_openssl: don't
 use a partially loaded CRL file
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Nexory \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: NexoryOSS@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Nexory \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0694353604092881284=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0694353604092881284==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="+DRqZ5eG8A8="; charset=UTF-8

--+DRqZ5eG8A8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Nexory has posted co=
mments on this change by Nexory=2E ( https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2483?usp=3Demail )

Change subject: ssl_openssl: don't use a partially=
 loaded CRL file
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 1:

(1 comment)

Patchset:

PS1: 
> I am not sure about thi=
s approach=2E [=E2=80=A6]
Yes=2E It catches a CRL that can't be parsed and =
a read that stops before the end of the file=2E Today, master goes on with =
the CRLs before that point, so certificates revoked in the rest of the file=
 can be accepted=2E With this change, all certificates are rejected, as wit=
h Mbed TLS=2E

It can't see that a complete CRL is missing, because the fil=
e looks like a valid shorter one=2E To catch that, OpenVPN would have to re=
ject certificates without a matching CRL, but the man page says these conne=
ctions are allowed=2E

An invalid BEGIN or END line can also make OpenSSL s=
kip a CRL without an error=2E I could catch this by comparing the number of=
 `BEGIN X509 CRL` and `END X509 CRL` lines with the number of CRLs loaded=
=2E I tried it with OpenSSL, LibreSSL and AWS-LC: it catches one invalid BE=
GIN or END line, but not always two=2E Should I add that, or would you pref=
er a different approach?



-- 
To view, visit https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2483?usp=3Demail
To unsubscribe, or for help writing mail fi=
lters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Me=
ssageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Cha=
nge-Id: I3d0f15a55bb8e8467b75a5cea7e5787e528df131
Gerrit-Change-Number: 248=
3
Gerrit-PatchSet: 1
Gerrit-Owner: Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Re=
viewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel =
<openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <a=
rne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sat, 26 Dec 2026 14:01:35 +=
0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>

--+DRqZ5eG8A8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Nexory has posted comments on=
 this change by Nexory=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2483?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>=
Patchset:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margi=
n: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483?tab=3Dcomments&amp;usp=3Demail=
">Patch Set #1:</a> </p><p><blockquote style=3D"border-left: 1px solid #aaa=
; margin: 10px 0; padding: 0 10px;">I am not sure about this approach=2E [=
=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wr=
ap; word-wrap: break-word;">Yes=2E It catches a CRL that can&#39;t be parse=
d and a read that stops before the end of the file=2E Today, master goes on=
 with the CRLs before that point, so certificates revoked in the rest of th=
e file can be accepted=2E With this change, all certificates are rejected, =
as with Mbed TLS=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; =
word-wrap: break-word;">It can&#39;t see that a complete CRL is missing, be=
cause the file looks like a valid shorter one=2E To catch that, OpenVPN wou=
ld have to reject certificates without a matching CRL, but the man page say=
s these connections are allowed=2E</p><p class=3D"blocks" style=3D"white-sp=
ace: pre-wrap; word-wrap: break-word;">An invalid BEGIN or END line can als=
o make OpenSSL skip a CRL without an error=2E I could catch this by compari=
ng the number of `BEGIN X509 CRL` and `END X509 CRL` lines with the number =
of CRLs loaded=2E I tried it with OpenSSL, LibreSSL and AWS-LC: it catches =
one invalid BEGIN or END line, but not always two=2E Should I add that, or =
would you prefer a different approach?<br></p></li></ul></li></ul><p>To vie=
w, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483?usp=3De=
mail">change 2483</a>=2E To unsubscribe, or for help writing mail filters, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setti=
ngs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage">=
<div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActi=
on"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2483?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></di=
v></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<=
div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"di=
splay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerr=
it-Change-Id: I3d0f15a55bb8e8467b75a5cea7e5787e528df131 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2483 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 Nexory &lt;NexoryOSS@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Comment-Date: Sat, 26 Dec 2026 14:01:35 +0000 </div>
<d=
iv style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"dis=
play:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Comme=
nt-In-Reply-To: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</b=
ody></html>
--+DRqZ5eG8A8=--


--===============0694353604092881284==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0694353604092881284==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0694353604092881284==--

