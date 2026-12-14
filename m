Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B0D606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hnc1QwyX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JXdZ2TJ6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FSwgi+6W;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=H+fJN85w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tG3OJiEnlbpkt8+I6QV/58k3LKDWo3DvZ/4TMcIbsu0=; b=hnc1QwyX6TNKsETu0dnIDDDFPl
	DvbtZyJ8ioTH2VKhjuWsiS2i5Seqs4rzLTujCkdOOG75bviiM9OLkQ7ekXVu3DePGhB4hPf2Ylphh
	V9fVMrahnsQJPSm2HlZdONYhgxWN4eNQCyr1bNwm/cYabSVs6FZxNCCjefNHCc8tkv8k=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd313-000000008SC-2KwF;
	Mon, 14 Dec 2026 10:10:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd312-000000008S6-1AJT
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:10:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=C+nx4yCVlDG8qWTIhekFsXklMSfKcvXryqwsgC5D1xM=; b=JXdZ2TJ6GJVz5wHBKp2hRy+ph1
 Ii2yScateta6IG5viuLbvOW7LTfJ++BI8hajYr2DVd8bMOp1wZcwdecbzDLr0cjBbFAHp6kX+eA05
 CF3ol0DH4w2jcZqbS3yOyyDiqxqLqzD6RLb7LTPRU/DZS/pZY8+wXDp32HDMGfTV1gxo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=C+nx4yCVlDG8qWTIhekFsXklMSfKcvXryqwsgC5D1xM=; b=FSwgi+6WSsMLbZhfEIqj1rURMK
 ZS+kJ0BsEb+kNRJgjkT2FFTvkBLzQiqDjHOwE4yvNoGQ91uqE1YwnZTjX26SEdYzHS41r1SCEGLyQ
 yMkwYU09ylLB8zW5BnTHREobgQWSFaGEGrnro2IjjyHIaSVZkPEGkcNwERIMsnlCNJJI=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd310-000000007dq-3nPl for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:10:44 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso2619745e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 02:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797243036; x=1797847836; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=C+nx4yCVlDG8qWTIhekFsXklMSfKcvXryqwsgC5D1xM=;
 b=H+fJN85wvrzVNhzxL4phkjYyuwLBU6+GuaOgysPPTMUZL9acgPEpMyj9oZK9Gghg9p
 RGmKrHR+YwfK14w4mNvmAych9fhX1o/S0yaQ3H+P3cDX0K6CfLAJTfKolwZA6s+aVHo/
 zmFPxLBDQMozng+YowD0fHJuH/95BWR6v3+49LIfZTjLM7BX2NF4oxv7SGP32lbm8Hom
 QhFmNZ2bgApZgTAfoPkgAN8ek4JSBu+0f3ZMnUUswyPntEpt2Elq8CH1HJBZ312PY+aK
 wHm6vBClZonJ/F84GIIJF8xNe9tVYlvQT/mXG2I6ng3mgeD63/VDAO7zioAuaFUEFsMF
 6p8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797243036; x=1797847836;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=C+nx4yCVlDG8qWTIhekFsXklMSfKcvXryqwsgC5D1xM=;
 b=uv9lXEGrSHvZKiksrZ1zwUNeQJhtETL7r90Vz2MvXeGUFym2d7w5ewN/ivJV4hzPdz
 ovKMDUa2cJzH2m21XQHiRgsQcGtni6373rTiwBs1/Rpd89sTiDkLFS/XUHfn9jhrREnk
 jv25Cvn+EeMB1/abtBlRPUxhOur/JGdaXpmHESNc39U1+7BzZ2FPZEzTjnFRZupwM9My
 mZYo4xEqB8RZXV53QnANyHPliViyeRdKacegbAtysHQJLpy6/VtIeJlJIxCX6TKqeV2q
 Jny4v6IqKLCF9GQClpOPgIeFkKjrBUYDM22qcn6ghB6OpV9DUCgooQAtgRTRaEUx9KkM
 FidQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFGTATZagwWU516DwTcUInN7fjPUapaIfVvGQIunRvxPS2bpL58cw6wPgeqShoYhHfxB8vT1plBlTSSmSGa@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9REqQM9SfGSTU3h8/FDIoF/tUZ9x4y0WU97WOVn5CpsgZAlnzR
 p48ycuKO/iEXy4Bu4y30RV2KafL0o23Pk9gr+2LJvXSNf5/LOU9F6oaNEDLPaVGi+wfIAsJOchl
 e+6EefCnDW3n698EdyjoCVX1utCF61Qte7lnGqxqv6VbRCOeVTHEoOsbFlemHPGMoO7u5
X-Gm-Gg: AZFdTZf8XZfjDpbGfttFutwhnVWhxqtaZtIQM/U+x5BveSDpL69ZrPvMOmQZFyxQoF4
 KBg+WRCXCtwLAgy3ipzm4gK/wuZt6SKFUFdyQ7kUSRDeXZsKgUoDtX0/lvm7S8xjTNEPq9CF6/o
 Jbc3Dk4EfxBkIxlYFlFrgiKs73N4ODbZOUxVbyWVJJ3/z3ngDvERpACUAVMoLbzt+j/rRfZgK/s
 f8X8Rz+qeJ/B6y9iZlIDidLI3F4e14FfFv7vuGAyYH5yjJptBE6iJFbrX1B9Fbq+grwAaiPYU8c
 5jt6b/6ZZI6amzqLE43yvdyhIc1KOYToGeG4iPXKg+K2gWVFtGK4fWwMW1ZZXG1piGAt1c3i5aC
 XQYaTsG1LgO10A3exU6kc+sTdHKTgvSNpnjNnKIX8OMR/qwzEplJlL2VKyECoTFoewr/tiVTzEP
 3yZ4LQGeiKp0npfwNkGYqZEw65n+WnfuhwYeH6P27iBaaHeJmuzKuchOsKOkoBFrldjUeT7wVqS
 TFeb5Jt2g1CdtvhKyjFyH+ALaTaNfMU2rgbkttZvVg458iyhJopxLtUT53xnLZtgFq1/CXufYQf
 Qkv5n1XBRu4lbcfdLQrLgIX1FNAbvrhIcnpLI7+2XVJuD/qLt9q7kzPmvEaK3f6wH33EgYRyttp
 ESx9wCwuCNkkW5iqi+FUkGdTa36zMa9kzxfbWWh+e08NUflHinOjaeYmsgc238zPLe2E5MbRvnw
 RN40qSNzoCw+ukkDUJKvPn0b6MUiw82zVbMWcWDg==
X-Received: by 2002:a05:600c:83c8:b0:4bc:1c3e:c345 with SMTP id
 5b1f17b1804b1-4bc34d3574amr112501215e9.22.1797243035819; 
 Mon, 14 Dec 2026 02:10:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd819962f1sm65742955e9.4.2026.12.14.02.10.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:10:35 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 10:10:33 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535
X-Gerrit-Change-Number: 2150
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2150?usp=email>
X-Gerrit-Commit: 018c5b85800d8c11d29933e9b38996cbd7f6af42
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 10:10:33 +0000
In-Reply-To: <gerrit.1794064436000.Ie9b2723486214232aad33991b267dc0ff4d1c535@gerrit.openvpn.net>
References: <gerrit.1794064436000.Ie9b2723486214232aad33991b267dc0ff4d1c535@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDY0NDM2MDAwLkllOWIyNzIzNDg2MjE0MjMyYWFkMzM5OTFiMjY3ZGMwZmY0ZDFjNTM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <12c1cd596864ef38f2c62e4b2f3e2438f1cddfd9-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd310-000000007dq-3nPl
Subject: [Openvpn-devel] [M] Change in openvpn[master]: route: add
 route_exec() for the per-OS route commands
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4367676505712012113=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4367676505712012113==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1Sh9QBQ7BCM="; charset=UTF-8

--1Sh9QBQ7BCM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2150?usp=3Demail )

Change=
 subject: route: add route_exec() for the per-OS route commands
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: Code-Rev=
iew+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2150?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
G=
errit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie9b27234862=
14232aad33991b267dc0ff4d1c535
Gerrit-Change-Number: 2150
Gerrit-PatchSet: 3=

Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <=
gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Com=
ment-Date: Mon, 14 Dec 2026 10:10:33 +0000
Gerrit-HasComments: No
Gerrit-Ha=
s-Labels: Yes

--1Sh9QBQ7BCM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>P=
atch set 3:<span style=3D"border-radius: 3px; display: inline-block; margin=
: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2150?usp=3Demail">=
View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2150?usp=
=3Demail">change 2150</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2150?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2150 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 10:10:33 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--1Sh9QBQ7BCM=--


--===============4367676505712012113==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4367676505712012113==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4367676505712012113==--

