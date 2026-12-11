Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305C3606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=O+b9N8+q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=htrlogam;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ij0uIHTv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Gtx/9+rC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dnNI8J4FSvRb+9c6rfMslAhKwqDvg+6mJEea3LU7SLY=; b=O+b9N8+qQeivJiqIUqIbjPDmbe
	+T/b305wPMPGwz/Jc/g2/F8Qtp+TtQT/8xYQkDK/qnAsHgje1AhcXrZMGJMI5JMCF+1EsCmkDEuBS
	JDMEcInVjNt+uklSmxG0DhcHhRvq5NjsKKGbtaZLSVsShLS1QOWiv5qJ2petY3G86HvU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbvd1-00000000264-2DPk;
	Fri, 11 Dec 2026 08:05:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbvci-00000000236-01tI
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 08:05:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hfe9nBaKDYf19+lJLahmy6EyH+4wldhnXdp7nHW3hGM=; b=htrlogamEdTZqfDTdq0VFGaq/H
 w7omx+PVa2AQkxC8VhvdFR+dtcHA248N85AID+sobhymh8qkNT6TZOuxcPMHZcbht9dkKIcRheZCP
 h1G9wCnxu1BKKuHmVKGR0VvQausxg4RaKu6q1FeGdJZ2IxHJveScuSJc7t4yRVtJxaz4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hfe9nBaKDYf19+lJLahmy6EyH+4wldhnXdp7nHW3hGM=; b=Ij0uIHTvUySyGzEdE4ttY65HT1
 yZxb4zr7XGvoYwzn9TiO0SXj/vvnQo7dDq4WPEpazyblC+SD5ef9NX5APH2B2msNelxjcGWIwlmJd
 OSzcLI0jmFRvIDElmVQJn2pzGEY20acjdn6OpfxwIMTiz3ncwHRmwnzINJa4fsgR4Ax0=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbvce-000000004oN-0fYm for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 08:04:59 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so319106f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 00:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796976289; x=1797581089; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=hfe9nBaKDYf19+lJLahmy6EyH+4wldhnXdp7nHW3hGM=;
 b=Gtx/9+rCKDag3B4Rv3Iprjof4m47zdU9bmLgo458DMG7fZYPlPg1eTeRu/WR9WITuz
 gvViENhgelUMza/mnK9QdIgauoRPEhnblrCopP3O4/u8R/ufVxZpQJhQ+G1wK5BPkGB4
 bq/Ir6wCDppN/F6fR3hB3Zf38L7dwP4KfQMISDe1Sg7XJXh+9/CvFPWJZIuzo5yfnLp+
 0Jk8HffY6mrEYAAHiosVwVLo8NQZcL5JqbiB/y2O4vkfHyEw3yckms7ltbstnwZ8MdFT
 MiGxwMgxeBGS/KXYmNLWNXWkAoOr0UfLYcdmOj431PFM5/81DeoOn2C+O5+z8lNOkswy
 DjVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796976289; x=1797581089;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=hfe9nBaKDYf19+lJLahmy6EyH+4wldhnXdp7nHW3hGM=;
 b=EYx8+qCjMrzK6Au8wixaJ4I4GT4rCrxQs1L37Gm0tAZ2EwHy1Y1vBN0dV05kxPnWsN
 s3Jw2Br60+SYtxrVVmcr+Ozpx3OfqHxO58lnQy4ZqZmMwnKjSLZDlc7LqruUXkyQlfSJ
 Tpn3PgJ34shgyYtnhUrAytE4LbD0DGP6qYEA/pGquTZnGa76ZTbnLLDedGOKCUvuWjwK
 YJHozn/StBofhdvgtgB+NMoZIFtpmzx/mTnsm/uPacQv9FKUP0Njpdm6J5RD5N1T+hH5
 IPf397xuSj2wZ4Touv1IL01k40w4vsIBwotjwgWRuDsZeqFcaFqUMVQwEcfHMKPsI73Z
 ps3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE4XeeuiohQwf5nTl0N7ub8GGminHjDLm+Os57Xj6iASnqcDsQOV6wnWlb1dlaOAROkdGGwKfiWt56IVmjE@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+XQounsLda+/LS/SCZeUK+AxiJu15jgRpYgSIQhC1e/qbDSa7s
 YOw5M0oaNsuEuDiUgTAuUMBaUZYRsXScIzpFKgl2eIxZD2PhYh3C+nGsRdOIoH/m019I4+/tF94
 9xtTJXXoliG6vPvE2ZTOEAK8nSUyapgdeIfboFvDg+kX+1OBgAgLHqxl321OQWY1WRsMc
X-Gm-Gg: AZFdTZcGgRFD4DRTohU3UF+09xGjznJOiLVHIrBCKtPXxoXLNQi7ttnOPasvbkqCaOv
 My33IXnX9fNqa/esD/hB8Zd6ghsezW1xj3cjroxkJCYOKrxDhq9/IQTDT+0hmlebLpDqlY5Dcu9
 psiZyHHlHXodF8cdrU5IEi6D/zj2D5BoCeSJypke4f8svCrlz8QVy/5bcOqu11A/W0W7deZHVv6
 YJqKYxtbT0apYtD4CZISSSi400gD61ySwTONqJwIIG6QYTriLpu9o2610VJgSJwC+nRBFbKoCry
 y6mo31XUGfx9cKy3RvRjtJgPBGuLbmbUJa334VVu3jiQBn0Y/qFzEBj9kOCbCT+2bStRdQw+s15
 s0yJR16Yfl1+IcCA2YePAD258SbXycueycr6UtKcaKcA+qbV7/NhpGLtisFXTO2x0RHcW0kzaj7
 A6dEoWe5/zUzNSDkFqUzC6UbeR7R+Fw/urZwZxAcY2OO4Vu08hHmB574lbpKhS421TtF69LHNQu
 VGvvf8KXdlvZaFNZ1qWn+k9zsuPzx7HOPq2uEa7xfPYFMxSlqevtco3ovRdrF0bo5E9oGrimCZd
 rReBQKl728UhNwrC6DeS5J3hQflp2iW8uqBWBcApPGv0T8cH9vLxUp3ZB6dpULRvawOzHnVZIZM
 b81zgm1x8fLc6+YteB5NLchYeRZT6sxHx5hEKfqZmdWo4LccHsAZafvjhT4sRayUhaWOdzW+pjq
 aXAlIGbs77sYU+/SBs7GdZe4vXy96FqyA20ae9sWrq24E1zBobJDlOwi4+Bw==
X-Received: by 2002:a05:600c:8590:b0:4bb:6a5a:783d with SMTP id
 5b1f17b1804b1-4bc27a10931mr24517045e9.18.1796976288921; 
 Fri, 11 Dec 2026 00:04:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34290bd2esm4036389f8f.47.2026.12.11.00.04.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 00:04:48 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 08:04:46 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I915468068e24d0c8cba96926ac2257815f68d5a9
X-Gerrit-Change-Number: 2417
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2417?usp=email>
X-Gerrit-Commit: 8dee2e019da9ff12d9f695221bfce3e667cd86a6
X-Gerrit-Comment-Date: Fri, 11 Dec 2026 08:04:46 +0000
In-Reply-To: <gerrit.1796940890000.I915468068e24d0c8cba96926ac2257815f68d5a9@gerrit.openvpn.net>
References: <gerrit.1796940890000.I915468068e24d0c8cba96926ac2257815f68d5a9@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkk5MTU0NjgwNjhlMjRkMGM4Y2JhOTY5MjZhYzIyNTc4MTVmNjhkNWE5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b374b644d98e4f8d34e273cd20cfeff0dfcbff5f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbvce-000000004oN-0fYm
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tun_afunix: Use
 size_t for read/write to avoid warnings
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
Content-Type: multipart/mixed; boundary="===============7772371468846841332=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7772371468846841332==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="SoDiatz8x9c="; charset=UTF-8

--SoDiatz8x9c=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2417?usp=3Demail )

Change=
 subject: tun_afunix: Use size_t for read/write to avoid warnings
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Rev=
iew+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2417?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
G=
errit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I915468068e2=
4d0c8cba96926ac2257815f68d5a9
Gerrit-Change-Number: 2417
Gerrit-PatchSet: 1=

Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Coj=
ocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerri=
t-Comment-Date: Fri, 11 Dec 2026 08:04:46 +0000
Gerrit-HasComments: No
Gerr=
it-Has-Labels: Yes

--SoDiatz8x9c=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2417?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2417?usp=
=3Demail">change 2417</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2417?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I915468068e24d0c8cba96926ac2257815f68d5a9 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2417 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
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
lay:none"> Gerrit-Comment-Date: Fri, 11 Dec 2026 08:04:46 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--SoDiatz8x9c=--


--===============7772371468846841332==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7772371468846841332==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7772371468846841332==--

