Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF74E606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=C5Xu27Ca;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Om9rRn7k;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EbJ+K/R9;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=N/d6vCX8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NLFD/RKhsjyEEyu/sj2cVSqW7O8P7SthIAaofC4BybM=; b=C5Xu27CaT3VUPM7JuOOJCDpHg9
	VEOx109P7YKfFfMXg3oLNOZ5lspYY3LWU2vDG7wJg2zER4ONFWFK8WpJeN0ExBxA0qR0aS3TByx/l
	hSPTbArSWupMEKg3oCpEGtJOmBeiSc47BQJTDvQk2tubfmLuD+HKF7UGZt0PHX3V4nBM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfz3R-000000002bI-33N2;
	Tue, 22 Dec 2026 12:33:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfz3Q-000000002bB-2UaY
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:33:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dmtceubCkC4oYy7a/OLFIWrKUqwfxPR/pEfthex7oc0=; b=Om9rRn7kOC3Ch13uZETOwVX2P7
 Z5FyIM8SW91lALFFzuBZAPEwcO2N/NtvPx5thAivWQ9+XYMoESvvA1hY08FkNkqZ6mpc8fU56hrFu
 Yt1HZyap7gXeYmWgiuXFRgI9Neswnynht5iUCDgOQh0EeCvGXQA3/R8UlIwL+P1kUXaM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dmtceubCkC4oYy7a/OLFIWrKUqwfxPR/pEfthex7oc0=; b=EbJ+K/R90kzCFVrcRDngo3YLn3
 LjS98D0kykQxWMsR83d0Ic7dV46EPqznXlTMxObKV4FvIGfVxfTlZNlgUwEL8NY7dmJRbVjjz3Fda
 97F2yMM5ySB8XEQVZmzzPLRmU4YeJWNTDCYu4mN6mVPTrdLO93/zXAFv2SZRmGbx3Jt0=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfz3P-000000000SO-07Lg for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:33:20 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so7171425e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 04:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797942792; x=1798547592; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dmtceubCkC4oYy7a/OLFIWrKUqwfxPR/pEfthex7oc0=;
 b=N/d6vCX8tkzLYm/sUrXS/m80pxH/zaop6OxP1UD3w1E0WAV83vSVlga8aYuSBtoFQ2
 47iNzymuR/+fPN5ON7tTxFH/2647dNmn3hUJMugIyqhOSuCqyq0GBhSIlCLkx9M+mjLW
 1DEseiPmlK6G4V05GuFkQspfLqdKgMtjL++yVlzbzdqKanPSnPHgxPfKyBQ/SlQocwb5
 xAGAdfOw5zavr0yNSiu5Up55wFGWUVu0QYj8PbrrXZvgGsveIeICnQ2BV87vmkTJx4Ca
 YDIo5wJI95Uio89i7zzYvv8BDwseSRc/ZhssUcPq48kek9vjB5vADyt7tu5aAQdUtyhx
 lCkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797942792; x=1798547592;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=dmtceubCkC4oYy7a/OLFIWrKUqwfxPR/pEfthex7oc0=;
 b=gyALTa6/YGnOnNlHQSGGK6QqrbSVQYv2XL4CkynH0ah4q+6+uu4Jiw8ekAixy2rjoC
 l9muBP9tpvHR5zGrLeUFXFGLK7egpwP8tQkfNgV79qXg7rfR4/M8ZWbSkB6eWyLAkqFj
 nLBiYZ5EBdbUvw3Nnt+xX9xoTglP5dt3yPZCkY6gpzKaXdVYoNb3pg3tc43CaFs+Vr3q
 xyt97dFpeFNUkBeiYB+44ZSkqVp2U2mmMADQigUmXwIsFprjljer5+ORBXxc1qzrEIP3
 twrfgXKdXXuLpWjhJGHJ5NiyKnarEZjxlAQ3mp/5iPyUlBHalOdCYiCDLaW5b9i/NztG
 zb2A==
X-Forwarded-Encrypted: i=1;
 AL+hErFemZufBHOsgImigCnJvU2AxKC30sXBYnGX02ahVrIrnBK7J4VG9JeEybrEhn4kaYuj6NMYmwf2b3P//TpR@lists.sourceforge.net
X-Gm-Message-State: AB4q+uET66koS42/lIdMqduaenlQ6uLQVaUR7FXWfz88SyeusqJehwCi
 AQyrMNkE3SaEOG6F0e/u3CgsW/uER+CHGxtDvBo77nGgxjGHv0e5Snto954UeiFceqyOSEqhT2l
 fT6MhEOyniG1xPA9E/9m8XSVqfOEd9cNjC+Tb2O1S/vxy4QBmXxfGmDcmh7KaZEFKDCACkbnU2J
 Pcs4RW5w==
X-Gm-Gg: AZFdTZenhJYDSHUD6ZY1MPI7vOJiVFEZyoStshzHnvbUNiVuH3GbI0A/uXbjGzvqMXW
 wnhrGGLXt2lVv2jY9MMhi1tVKAuFx33TujmkBbzTBl7d44MXjrgS6zHPjYPNR1uL4oxYnflVNzh
 cfFJXlrU7v+J9PtpKlCjsTYev+bU/vWhhBwCJf8xQNPQOpFHFzTbNSw0hx9M9WgT0gcEFTKj9gW
 dc9EpbMdQoYcrYMmTUoD5ZZdNshGvMTBixlkcMlIeZdmXWo+FgMDegYlCO3iC4XXZrjGkKJ0pow
 Sz2OGvTnna9MrffoClyN2FIOC5JGcbfeFXSYap+LGz/qRoehu4l67cpGY+bgwuE4pJh82jiYfRq
 UHkqEMWZIWHAjKsqxMc2+VDNsGHT7aajfvPnlNiyVeDEPLEDti/YD7WB8aMzOkNVXpUTuYoP711
 3grLk1p5IZwHzWlzios1a1ssGTr7bS5rCcp0th2HqOWZJ/gFHu03qct7x4C5/eEFq/sPpwStTS6
 YMXYIV+44FaYj0Hs8PIG+8PHzFrrT8FKLP/6GWH+iT0r050KFEKIodlG/5HQulT7S7/UGlXkt7a
 1jO7iXm/u/oC+NsBiAuyPvqg8STv3l3E78Bc5sAmywBe6EU8ypB2rvh1+j46SfpiwubC66FVjZu
 h2GOvGO/AddBkcU0XUP5NTi96M//Q7o4XpTR7itEJ4u3vS1cUCOA/WgaOU+jh45MEH4O+4uYGZV
 pXmWESed6C3y8PNimAHRAIDPcqzGVY3KkkHzanVw==
X-Received: by 2002:a05:600d:1c:b0:4bd:c31d:ba4a with SMTP id
 5b1f17b1804b1-4bdcf85c60dmr25761735e9.2.1797942792189; 
 Tue, 22 Dec 2026 04:33:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm285823625e9.14.2026.12.22.04.33.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:33:11 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 12:33:11 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87
X-Gerrit-Change-Number: 2457
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2457?usp=email>
X-Gerrit-Commit: 75b439aa1d8391e767c705a1f915220fc79523c3
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 12:33:11 +0000
In-Reply-To: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
References: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLkk5ZmQ5ODIwMDQzMGQ1ZjNhYjAwNmE1MWQzODcwNGE0MTkxOTgzZDg3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9c06b077d607bd17b754ef1c3d0210963a01b39d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfz3P-000000000SO-07Lg
Subject: [Openvpn-devel] [M] Change in openvpn[master]: pool: Fix sign
 conversion warnings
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1791663930456231407=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1791663930456231407==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="aZtmNK4sd3Y="; charset=UTF-8

--aZtmNK4sd3Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

G=
ert Doering has posted comments on this change by Frank Lichtenheld=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail )

Change subject=
: pool: Fix sign conversion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
To view, visit =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail
To unsubscribe,=
 or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerr=
it-Branch: master
Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d=
87
Gerrit-Change-Number: 2457
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lichte=
nheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Ger=
rit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atte=
ntion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Li=
chtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Tue, 22 Dec 2026 1=
2:33:11 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--aZtmNK4sd3Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Gert Doeri=
ng has posted comments on this change by Frank Lichtenheld=2E</p><p>Patch s=
et 1:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2p=
x; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail">View C=
hange</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail=
">change 2457</a>=2E To unsubscribe, or for help writing mail filters, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings<=
/a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div=
 itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction">=
<link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
457?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></=
div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div =
style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displa=
y:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-C=
hange-Id: I9fd98200430d5f3ab006a51d38704a4191983d87 </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Number: 2457 </div>
<div style=3D"display:none">=
 Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-d=
evel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg=
&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenhel=
d &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Comment-Date: Tue, 22 Dec 2026 12:33:11 +0000 </div>
<div style=3D"displa=
y:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-=
Has-Labels: Yes </div>

</body></html>
--aZtmNK4sd3Y=--


--===============1791663930456231407==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1791663930456231407==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1791663930456231407==--

