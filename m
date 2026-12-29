Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCC7606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Sjdw9o0Z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BUig54n5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MR8s9khY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=hICX/kA4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C1VIYT+/dPg6EkIpNVSkTZ+YBlY6IOY2525mVKinbUs=; b=Sjdw9o0ZhqiYpHB2hqKSGfrJmo
	FedJKOngstXdp9anCwwZuZs4MIhC42AK5oWVOSwqRpofQPNej7khVvhLj4IJGwKE69Q5rljxRDjTl
	HlahmQGWiXGUPy9zPLkexx00mEDvDpTdeXb2Xwjqqyyi31jZF1mDEjr2hxDKFZzQW1AM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xifrI-00000000226-07KE;
	Tue, 29 Dec 2026 22:39:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xifrF-0000000021x-2HnH
 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 22:39:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Z2WkkJyuMI2ctWS3sCoccL5sUdo/KT0jJyOa3kdT42M=; b=BUig54n5KmUvq8TfW+yijTk7al
 BlIUMYBkYdbK9Xr8ro481TkOrHTCJ5YZBVZbfLHQV5U8TUOh1vf4Pb8zZ6nScaYhzFyHyhsRXz/iY
 8P/EXfjghd4Lh/CuOjVM6sFsSgqMqT36EYgZSPS6zH0hSIzSpHgdN8jNGfcb39Z8OYtI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Z2WkkJyuMI2ctWS3sCoccL5sUdo/KT0jJyOa3kdT42M=; b=MR8s9khYiDIpX1sDVKukWLFbnB
 990Zg8+K8Ero6VujqlgY3oG8SgSkSaLzVwTqxOgpV+dtzFlxRqaO0UyfIO2usCRJwc+6War1oS44l
 6gLX7QMx2UZiHbftgtAuEzRbMBDYJ9a8b23ZETAHGdIOFoNxSf29HY22rwZrFdWS2KJ0=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xifrE-000000007zY-3sHl for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 22:39:53 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so48376125e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 14:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798583986; x=1799188786; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Z2WkkJyuMI2ctWS3sCoccL5sUdo/KT0jJyOa3kdT42M=;
 b=hICX/kA4l7GcMxlvHBZkFHTkzzUbcm0T7G963IDETx90SXwworYCclCx390mt1WcBu
 ii0geleo2nQ7JkDDEVHIvOJ0k5Je1m6l7BqxGScM+hUkkfD5OmfwpOXJ4F99r01T3xHp
 JXZ5/qefsAYMGzucTxX0es2Mxt7zillDo1WPm2utKz0DtAlzlQiEncEbjECgtyfWyp+o
 I/TcI59Ra+9J5Qu9k6z2fSh5NQuC12TPxkJrV+zTm+x36kiAHygo/izdK69y3Kef0O9K
 WBs73XD0XJ1VTixpmEdcL9gaoIygKxkp2h83QVpstD83mlQeFxB43oecAW5FfAWJLzn6
 PPXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798583986; x=1799188786;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Z2WkkJyuMI2ctWS3sCoccL5sUdo/KT0jJyOa3kdT42M=;
 b=E/qn459RO/W5AVoE4PEMvuLk4Ot7WRXrPB+JGAG/ZcK075Dh+uqZnIs0UB1LfGkqY6
 q3ATb5xVoF3fWzKNINnsEhs8qFVuwkCiAiFZKdlS8Ax/UzYnFuqOS6OFKq4BT/VeL2LN
 YBtWedaZ0HT+nuX3w/h96ZGkkixO+1xkq2ov3tUr3qmabFjRIfysGAkumAWfmSXsPNNj
 l8IAGr2vcZodIy0K7NV7p4CzGMccINqE3LYJDt00185G0Q9ww6sdZfMHximvRzEnwi1j
 qJNK57eYwjO/TRxkn9NZuWYjfYJaz7u0ftoZXRyb09JKK8bucGustTYlYTngWyUppL+h
 Jr6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHfepleu0jCv5ZgwHLign2g3dbKr1yI2BFAziXq6TkVqVg2Pm1lqxM0q7xzWkXtYNPVB1icok/2mpYpWvmq@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE4XG+yP9TTl6AxOxqvHHoYmV4wyYnyZRGjyx32VyvlaZ1YO4Ja
 y3OhXAClXQy4iNR7TEjuRZTV++523v5Bx0ckAVeIGq3cH1KWcgh7DKfn5vPIewvCiphnH1m/aWM
 3nAU4V4tmKSnX5jKiEF26G59H3twykng28G12xH798eotnnhsz9CJ1tFmS0V/xrgh8QCWPUb45A
 oTfz5p6w==
X-Gm-Gg: AZFdTZctHd3EtzXzo3CBCiu9fuG9Fu87z1rvdHR2MY+dHH3dRacHzRdQPBp8ZjT2Of1
 RUWw2ZkCPD1MlpDgAkgTzFojHZ/eeHsKAjkpXZzQRBmxfa+Zz2uReAwiYXIK+5qfUx8BVqu7ORE
 8c4MdR/T4GiFTAfMF28wWpdUKoHb+B3fvod/vQeW0uM/Mz0Th4s+oBFBbFjc6fp80yVWIbCsIK6
 C8rI/a95ZKwcX9nICGCHRswNKtzpK4OIhqAR0D1ambVVorwtwRYHr8vdIpyfXBcln/gT3+NRwYh
 upghq+lbks9z6TR7jga5+qGNr7rRtedPDUU3WV4slfB6YisHOh1v7a8U03OjYPvfLTf1Z0iAOwf
 gc8B2Y//obY0F+UeDxyZgPRYgCJj2R4dPb225+B8CUEBDfQIejR6w2iPGuM6epSLQP/2BSALSdY
 FJJoeMM3PYtogmvH4gGaUVkpWAZqCm5fh2oimGanAZsb54hhKmLtfCkeBcENt+2dgQJENRLqFz6
 +EUeOIsCnSH+xXnltSETbUyT562wwRb6qbYsXI//vwmnFfNQkb/dsvYvcKRdHOuBC6IKYs6rXJp
 e2F5CBErFEwZlLyTARqB/wnDjDGpcU0PSOIjhPmCWi2J6cY12nRRHANBn3UqfTK5GbaTFaomv+k
 m7CPET3KQgs/iPn8mQh9YWS3bvCS3htX4yCtF74xRJin0a94MYH2UW+ytb63qHqpOH8ES0sMjb1
 XP3BTcgLQByiFw1dcM6BQibBVvIcfQ1o3zUXFimg==
X-Received: by 2002:a05:6000:4283:b0:4f1:384a:aea5 with SMTP id
 ffacd0b85a97d-4f1384ab018mr33998294f8f.31.1798583986207; 
 Tue, 29 Dec 2026 14:39:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm50731359f8f.33.2026.12.29.14.39.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:39:45 -0800 (PST)
X-Google-Original-From: "Samuel Tanase (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 29 Dec 2026 22:39:45 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d91074a1f6ce03d6081020f441a785ca2fab3c9
X-Gerrit-Change-Number: 2506
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2506?usp=email>
X-Gerrit-Commit: 5ddba55f786b226a356e1be1b7b9b1781f224912
X-Gerrit-Comment-Date: Tue, 29 Dec 2026 22:39:45 +0000
In-Reply-To: <gerrit.1798583978000.I3d91074a1f6ce03d6081020f441a785ca2fab3c9@gerrit.openvpn.net>
References: <gerrit.1798583978000.I3d91074a1f6ce03d6081020f441a785ca2fab3c9@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTgzOTc4MDAwLkkzZDkxMDc0YTFmNmNlMDNkNjA4MTAyMGY0NDFhNzg1Y2EyZmFiM2M5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d4194bfaed9e89432e29566f4bf0836a73b6116b-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xifrE-000000007zY-3sHl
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
From: "Samuel Tanase \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: tanase.samuel.00@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Samuel Tanase \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0358598942822978898=="
X-Spam-Status: No, score=-1.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HTML_MESSAGE,MAILING_LIST_MULTI,
	MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0358598942822978898==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="n/DM4s5XHVY="; charset=UTF-8

--n/DM4s5XHVY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Samuel Tanase has po=
sted comments on this change by Samuel Tanase=2E ( https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2506?usp=3Demail )

Change subject: ssl_openssl: Accept =
certificate lists of up to 256 KiB
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

This patch uses a fixed limit of 256 =
KiB=2E If you prefer, I can also add a normal OpenVPN option for it (like -=
-tls-cert-profile), so that users can set the limit in their own config fil=
e or on the command line, without recompiling=2E The default would be 256 K=
iB=2E


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2506?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
G=
errit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3d91074a1f6=
ce03d6081020f441a785ca2fab3c9
Gerrit-Change-Number: 2506
Gerrit-PatchSet: 1=

Gerrit-Owner: Samuel Tanase <tanase=2Esamuel=2E00@gmail=2Ecom>
Gerrit-Revi=
ewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <o=
penvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Tue, 29 Dec 2026 22:39:45 +00=
00
Gerrit-HasComments: No
Gerrit-Has-Labels: No

--n/DM4s5XHVY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Samuel Tanase has posted comm=
ents on this change by Samuel Tanase=2E</p><p class=3D"blocks" style=3D"whi=
te-space: pre-wrap; word-wrap: break-word;">This patch uses a fixed limit o=
f 256 KiB=2E If you prefer, I can also add a normal OpenVPN option for it (=
like --tls-cert-profile), so that users can set the limit in their own conf=
ig file or on the command line, without recompiling=2E The default would be=
 256 KiB=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/250=
6?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; padding: 0=
;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2506?usp=3Demail">change 2506</a>=2E To unsubscribe, or for help writi=
ng mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eo=
rg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sche=
ma=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2506?usp=3Demail"/><meta itemprop=3D"name" content=3D"V=
iew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType:=
 comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>=

<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Id: I3d91074a1f6ce03d6081020f441a785ca2fab3c9 </=
div>
<div style=3D"display:none"> Gerrit-Change-Number: 2506 </div>
<div st=
yle=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"=
> Gerrit-Owner: Samuel Tanase &lt;tanase=2Esamuel=2E00@gmail=2Ecom&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-open=
vpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvp=
n-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue, 29=
 Dec 2026 22:39:45 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComm=
ents: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

=
</body></html>
--n/DM4s5XHVY=--


--===============0358598942822978898==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0358598942822978898==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0358598942822978898==--

