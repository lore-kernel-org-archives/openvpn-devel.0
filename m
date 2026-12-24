Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4338606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F3dodhiz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OkK65Aut;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bQwO863u;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GKba8XVN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+Mt/e6TFlGKG+nRREXt9K8dppo6QUsXzM+DDP3tIy20=; b=F3dodhizu1QqaxkL4mOwqMNGjR
	8WWchTLCYWybuqqlq6qimaPl4BPB0PNWzcYuDmZnEwPLveIxGXKH3ryW/LeUjR98w2DxnMUhidBJX
	VP80epXn2lJUdfPCVN5RQPEG/oNUQm4dpaZtyEAz04iAiI29wP0pP00Ww60jTNyU7hNk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xglUC-000000002A6-1GOR;
	Thu, 24 Dec 2026 16:16:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xglUA-0000000029y-2n3i
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 16:16:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zUDH1k988Jqr4a85TvB1rCm8zu2Wls0MiSTNJymGEOA=; b=OkK65AutGl3EvOr61JNmtzOCsQ
 8h3IiVEzInO5weyv366jAS87rMQIaHGZyWna13bdnCXNjlWIEI2TiOwumGRaqXMwfmgLD8xO/zcM/
 YRq9d3LhlLqy2XNVUd1lYaPV2DepiY0OAwlK5BcerumhMD7lJ0foihYWArpPRy9FhP3E=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zUDH1k988Jqr4a85TvB1rCm8zu2Wls0MiSTNJymGEOA=; b=bQwO863ux+vGpTg8pzQr8ih8zS
 Zr0lOf7MUHkAVneI3HVy4xURCvEphXxWgVK3EGX17JfMORs2EEkAZazdqnwYEwfewqu6322igZtL7
 2eYX+4SU3gpDwiCx+5uOhc8eYK8j3JHUOS3LpI9NAaHMRmzRIgx11j1iNJPQXN2p4qkw=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xglU9-0000000063N-150j for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 16:16:10 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso21976145e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 08:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798128963; x=1798733763; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zUDH1k988Jqr4a85TvB1rCm8zu2Wls0MiSTNJymGEOA=;
 b=GKba8XVNnRfhd92u4ZxL5l+ajkaV90e5cvK4Cm1UGuk6bTH0aqmRnszzGtOXe0d6Md
 WCLv0ZDDoQlCrRlr6wxSqVdfYAERHUJwybDSxUXq5obBmf4src9lEPFK3UMfXMD1+mCW
 L17q+sikgap2mGm3dcAeHX5SDhQGSCc/epd0gneec6Ok3C/uKJk8iHAVrLUNc6Da/dfL
 87nKzUqc3i3HQ9G4UtBoRnDMi+1KKO+0ZEpl+1q4uczZhHEjyrJh808bpF10e5o2cmq+
 ojmRndzBB//S43S4/4ERzx1crA6AcxIu48upDT+iVxvrpIyiuvWcJDqwEoezJdnYrfk5
 KGFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798128963; x=1798733763;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zUDH1k988Jqr4a85TvB1rCm8zu2Wls0MiSTNJymGEOA=;
 b=BFfTLjAVCr9k4UbCQziZnJ2Z8l8tkT9KZJGWJrzVjOR7sV7xr6D2M0BNwW3ZGIqQZe
 jvhLHRQx3Kk/MjC45rkOZBhzgdxISsEt7A3K8CKJLvL+rDPy19PnCklLMo3Td/X/8yYY
 04FkxnB65vYq2MWCehRKNsfIPZBIyoaA6b6kpmUieObydTf7w/8GUn5NCBkdyftf9kq/
 vCsa+dKk31Ew/Ka3VXAERU/FjHZPymQvBEpfigLkT3d7TNAuYS1KAT0oPpiuE9AN82xJ
 C+vdMiRG6IzDpRJ2LhtNAhT9TfL+gs/cbQohymb5TSt4gF5AjlxsjMhus0WyN3LHkQPq
 NYXw==
X-Forwarded-Encrypted: i=1;
 AL+hErFcMiT+jJBnz4EkphXlWLGoQLI4/pbXhnvVWYB3mQfDB70wJb2dU74aO5txT+EgoGoGUgj+L2h8vdV9REN4@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFthLWogogsVcuy4kopWWC/TIqj1xV36hvZHBfg7P+KYoauXYjQ
 KE2or3e6HDZLmpdhohzO3EDGAZW1gZOgO6AtPcdoBOiVLf7FZxEeuDnnUcjC99WH/wUjcbKEgUF
 cdd/7kwwzJM6aPZNrpg0r7i2oDQLxcAFft+EzJk9qXSq12yiwG2PFOM0F7r6NuDx/9x+5
X-Gm-Gg: AZFdTZf1xflIAUFDohyI8PPd6NQ9FVT6kHsSVnIjU310Wnocnc6vNMfgeipsaWfvw1Q
 kXju+YmV3IGoHq9E/KAjNoII8gBZ1m2U3atH9WgVTfx9k28RO7+HUAxpfRRcl0zA8a5jdnZKSmf
 B/3GSomVgDcmdxKFyZlu/u3xqeNisAQLtP8KOP5tW5WNo3XixrMWFF+t6XdaXgzYkZb+0PT4Pnt
 mrABkPZEJwfp+OUTNwfH5smuKP52rybx407WYFVxapCiHN+d+s3GaHznL35TPH7nvGcFMG0uTcg
 UeZxZLgnusn4Oq9F6mZN9gvSTjsRXmX7a1ICxx66chGkTOVF9J/WwpWaB5OopkjIMeoTzOY/CDe
 P2reoQHRZXMj3eh1ouE40dyRazvAy7Lg5AjMHyKxxhWyC9L7B0eslft4+tK6sCg9HaaNvhqfSj8
 la/THmE3fGYX1eyDN2bHGku+vS5MyXT9HFGB+PuKLqDnDwfhmuzkSIGBXtreSjYrQG/9nncqkN3
 YrlvODpS3j+4tY1GzEZcxtOxChEn64s9qd1kuFoa2ST6vgq7PRGd+fevOGC79GZ3H7uA4DQqXOt
 4slGd0CKFnXK9vbedHVrpETpZYIfGdpR97z1/MEAmERZX8c3OXAtvKObrWZ7i/drTGnsGFuiulA
 Ul99GxlQWUgEkfFUf1oGExjDoRBzLCAK+jk1wes0PwuCu1cDxQkxZwX3j2snAIg+mVPCmf8NPPx
 kP56nE1ND8l8AuLkcm6m64A1xj81bxLUnXn9NKi7EvqleRSawhXLDUNZN/hLY=
X-Received: by 2002:a05:600d:82e4:b0:4bd:a1a5:ec5e with SMTP id
 5b1f17b1804b1-4bdcf8de21cmr159769825e9.29.1798128962519; 
 Thu, 24 Dec 2026 08:16:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef8425c812sm32432982f8f.24.2026.12.24.08.16.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:16:02 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 24 Dec 2026 16:16:01 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664
X-Gerrit-Change-Number: 2451
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2451?usp=email>
X-Gerrit-Commit: bd8e96841bcfac789250ff5da854c1d398601ca3
X-Gerrit-Comment-Date: Thu, 24 Dec 2026 16:16:01 +0000
In-Reply-To: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
References: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NzUwOTg0MDAwLklkNzVlNjBmZDhkNmQ4MGRmNzU3MjZhN2NkMWU0MTkzMDhlNmQyNjY0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bfdb51d22171d85eec29a762ada18ea661ec7274-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xglU9-0000000063N-150j
Subject: [Openvpn-devel] [S] Change in openvpn[master]: test_user_pass:
 Don't rely on symbolization to ignore fatal error leaks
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5073369366844708489=="
X-Spam-Status: No, score=-3.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5073369366844708489==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="fbqY7BAaE9M="; charset=UTF-8

--fbqY7BAaE9M=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Gert=
 Doering=2E

R=C4=83zvan Cojocaru has posted comments on this change by R=
=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?us=
p=3Demail )

Change subject: test_user_pass: Don't rely on symbolization to=
 ignore fatal error leaks
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E


Patch Set 6:

(1 comment)

File tests/unit_tests/openvpn/tes=
t_user_pass=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451/comment/0=
71fd6c5_0ebd0f04?usp=3Demail :
PS4, Line 256: static void
> I think this ne=
eds another round - the comment about `expect_assert_failure()` is moot now=
, as the c [=E2=80=A6]
Done



-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2451?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit=
-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664
Gerrit-Change-Number:=
 2451
Gerrit-PatchSet: 6
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbo=
x=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: Gert Doeri=
ng <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Att=
ention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Th=
u, 24 Dec 2026 16:16:01 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No=

Comment-In-Reply-To: Gert Doering <gert@greenie=2Emuc=2Ede>

--fbqY7BAaE9M=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Gert Doering=2E </p>=

<p>R=C4=83zvan Cojocaru has posted comments on this change by R=C4=83zvan =
Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/245=
1?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-style:=
 none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File tests/unit=
_tests/openvpn/test_user_pass=2Ec:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bot=
tom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451/comme=
nt/071fd6c5_0ebd0f04?usp=3Demail">Patch Set #4, Line 256:</a> <code style=
=3D"font-family:monospace,monospace">static void</code></p><p><blockquote s=
tyle=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">I th=
ink this needs another round - the comment about `expect_assert_failure()` =
is moot now, as the c [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></ul></li><=
/ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2451?usp=3Demail">change 2451</a>=2E To unsubscribe, or for help writing m=
ail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2451?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664 </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2451 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 6 </div>
<div style=3D"display:none">=
 Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-CC: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;fr=
ank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Commen=
t-Date: Thu, 24 Dec 2026 16:16:01 +0000 </div>
<div style=3D"display:none">=
 Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Lab=
els: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Gert Doeri=
ng &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--fbqY7BAaE9M=--


--===============5073369366844708489==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5073369366844708489==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5073369366844708489==--

