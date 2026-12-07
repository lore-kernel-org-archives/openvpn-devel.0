Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192EB606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=G9E6cEan;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KsaRp+Pn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=di9+3OFm;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XR6RCeID
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W5Smn/1S8m1ThgTUotSikun0WIiDxAMtTb9NQdMIUwY=; b=G9E6cEanstrAAzzknPsKMxsqMI
	A1PL0ZFc1ipuR0RBTin0EHHUAM9FWAtdE9TLo9Bd7vci+1E6Vh+iSAI34EZqgrrzy+Le4lAl2gfu+
	Y60j6dbZlu2bqEgn8OjjECsrx5eOQBwLi5a2/GorpsjVbvi+GfGxR3w2HZyitZOxrxYY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xabeJ-000000007EM-0bgh;
	Mon, 07 Dec 2026 16:33:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xabeB-000000007EB-2Z7E
 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:33:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=j75EPqmnz9Q3Zqo+wGxOZrnO+xgrmx6XgqSjGrnYw3g=; b=KsaRp+PnMc/GXWZELvPeSOQxGD
 MPlAaoCAhLERTiX0IM5NWdds6KLcAQb1er58eFkTf7TiazxyD0RKnsZUUXoXCh9sw0tkgUmMNJY3q
 zRq24wyX+X6QTkOaHNWySmC4Ym681tXRrPV5gn3Moku5oxpvyne1EwfcF665rad3lPEA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=j75EPqmnz9Q3Zqo+wGxOZrnO+xgrmx6XgqSjGrnYw3g=; b=di9+3OFmBi3BU2D+sLTgMZHVml
 CIE31SJxNVBUUG0188zRUo/ch1mhTHXskD1UHvyqoi6zG5pb/Pm0Rn7Tut5eeLgf5IW5KEnruj3MO
 PXOz30cVIwcdqrAbpxo/LjxPZomLQF/deb3a9RBKZSYxSNaA3lQhUAelAbfJYyRiPNAA=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xabeA-000000000u6-0K0t for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:33:03 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso41074275e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 08:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796661175; x=1797265975; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=j75EPqmnz9Q3Zqo+wGxOZrnO+xgrmx6XgqSjGrnYw3g=;
 b=XR6RCeIDW3Oq7zXDVu0ePdHwV1MNNvSTmCwhaDkf/FGOsCvOEgwiR835/gc3DUerNO
 x2brNCYwbj0g73bjtKMaExek3cmJj5tBF2HREbNkdCydAG1YiYRgk44U90/+OFt6CUTr
 MVylSHwbCLAorxlSeIN+AXs1jrGKdD8hYLST6/Mm4BevrqsYcyB1cR+F1NzkKkfrAgek
 XULFzqe8m5QZ10QfHcf6NFYnpuIuyTlqOMQnj8dnsHY8+3v+UVK/5rzEnhW7rh0G4NpB
 gvn5nRtANDp9cGq7a/kMTdciLGn3GFkGqJE7MoJS5AHt+XDnLcJw5SQVi7xI+cy8sCP7
 qsBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796661175; x=1797265975;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=j75EPqmnz9Q3Zqo+wGxOZrnO+xgrmx6XgqSjGrnYw3g=;
 b=Yny0fBNEHU1k2uSjNTEMat7jHmdT0slvA01IlcJ27xmBp7DdTJiJISbh8QlS+NNyXq
 Apzu7q/0k9dm0Z2lxEOCEw1zv+uml0b+KYZ7jSs5w94nydtWluu3QiNf5ZyuOCFGIICW
 lJBJu/dU4PelOcxTJHyG3oTOjJQ1T4oEsItKtAyYlMgYh0WVb/EC97HEH9mOBB7hM5E2
 JAYCrlaWdXobIec+NquQt2HLCni53PUrJdukCUtdHiKAcyRaN2iKPEtdjKbRqouGDncV
 ib2qQvwx7LPJN2mx7SfEdsZ0Bqc1hNNM5aZShL5vD8JYCvppCpYyEHX+NqcVEk85iFXr
 qoXA==
X-Forwarded-Encrypted: i=1;
 AL+hErFqb5R7lPGQwyTStFZRb/GqX7RZ7L8hUv1BG76lP/b6EYTtT1k53QxG9cTYb6K2rwzXgRJrd46L68htK+tA@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8bLb8PZHR3hwCheHHP+5/fl8Qv6V02Ip+jTFprSpxQG4S1r12Q
 WKNquFCE38bDeFI26uGH+dqFLJcP7o8A3m3L+GU2hxIF77z3X9bGV20J8MIPWUBalDpiqaQSo81
 o6VduQYmqcaytXGoLHnpi/6gbfv4NGhHtdiY7xKRk1qM57GJMzz2tO+9SzHs3/Ca681mP
X-Gm-Gg: AZFdTZeLxcKcd1XKJzqUhAd0Qui8+NbOUyQsnQ7Oh4yU2/oPXBvg/FQ9bKUD2WZ8oz/
 g8Pud2yM181Z3ykSAIBPDRJItupSq1AFfwSe8Qzvl/E8CeO42Vq8Hxjc9xRYfxANqHr+sXfQbO+
 FRcgr/U8zoG7hfbNNhnkzwKDJxNzF8f+oP5y3nCrlOy0VxtH+xi1V7+pmh/tGXR1cSxSl10Vy7+
 C6Vkgv4HRLAmNNeyowVTHK2+ofyEFia6TsAF3Xe7q8AnOEo2tjfgxdkZBqEm8lKQ6abmXa7WlTm
 f0u5liEmXVILvmAtpvhGv0tXVwLC/vcHWT/qZQxab/AF53HboX6wKJ9Jz9vPva2pgN9VfHBWEGx
 ClTCggsXMett0+rOL7yNltKleoZd/po3u12Zr2ulDtHakCCqA79YXEd54V/XYxMpl83Bc4aHiB0
 lm32Dze0XJcST1LFhT+n8T2xRhs7J1cbpA3nAdvyfXX86DVIf4wZDjTO4W6A8pfXH6FZabakPDp
 WDgqPrJc2rJnvqiQRC9GaYvVwkGOdswVlUllEyXxEfmpLo49WUUnIGG83dBzo8l63G/pO0/55EC
 mZzRCWPAC0/+H/SwsFJU8f5ghGVxWRdCThNahzqpM9w/glbKwQZ9T/oi6EVC3GJTMijtW7I8wMP
 lYs6SO6/wrExmbyFn5InoWh3+oCU961gWXL1+9csexEVXa1CGA5QyCaf4KQhmtNd5MAVXDGzDfq
 lz6LrLZU5Vlh0FBQ==
X-Received: by 2002:a05:600c:4595:b0:4bb:68c4:2044 with SMTP id
 5b1f17b1804b1-4bbeb84ccb2mr209145645e9.11.1796661174421; 
 Mon, 07 Dec 2026 08:32:54 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06b4de3asm1204815e9.0.2026.12.07.08.32.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:32:54 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 7 Dec 2026 16:32:52 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id7bb50f7cdced3a73b930b124381405e59dbfbad
X-Gerrit-Change-Number: 2391
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2391?usp=email>
X-Gerrit-Commit: b243c51398bebd1619ccb6c09601b43c07dfb8d0
X-Gerrit-Comment-Date: Mon, 7 Dec 2026 16:32:52 +0000
In-Reply-To: <gerrit.1796223614000.Id7bb50f7cdced3a73b930b124381405e59dbfbad@gerrit.openvpn.net>
References: <gerrit.1796223614000.Id7bb50f7cdced3a73b930b124381405e59dbfbad@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLklkN2JiNTBmN2NkY2VkM2E3M2I5MzBiMTI0MzgxNDA1ZTU5ZGJmYmFkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2cda2c96cb2545a5e4c9a13e8126db9381474ee7-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xabeA-000000000u6-0K0t
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: test_pkcs11: Avoid
 sign conversion warnings with OpenSSL forks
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
Content-Type: multipart/mixed; boundary="===============5734813002902453446=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5734813002902453446==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="aj0m9po1Om4="; charset=UTF-8

--aj0m9po1Om4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2391?usp=3Demail )

Change=
 subject: test_pkcs11: Avoid sign conversion warnings with OpenSSL forks
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:=
 Code-Review+2

(1 comment)

Commit Message:

https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2391/comment/761bccd0_7fbb86ff?usp=3Demail :
PS1, Line 12: - =
Cast return value of EVP_MD_size like we do everwhere else
Typo: "everywher=
e"



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2391?us=
p=3Demail
To unsubscribe, or for help writing mail filters, visit https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ger=
rit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id7bb50f7cdced=
3a73b930b124381405e59dbfbad
Gerrit-Change-Number: 2391
Gerrit-PatchSet: 1
G=
errit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojoc=
aru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerri=
t-Comment-Date: Mon, 07 Dec 2026 16:32:52 +0000
Gerrit-HasComments: Yes
Ger=
rit-Has-Labels: Yes

--aj0m9po1Om4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2391?usp=3Demail=
">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2391/comment/761bccd0_7fbb86ff?usp=3Demail">Patch Set #1=
, Line 12:</a> <code style=3D"font-family:monospace,monospace">- Cast retur=
n value of EVP_MD_size like we do everwhere else</code></p><p class=3D"bloc=
ks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Typo: &quot;eve=
rywhere&quot;</p></li></ul></li></ul><p>To view, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2391?usp=3Demail">change 2391</a>=2E To u=
nsubscribe, or for help writing mail filters, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope =
itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"ac=
tion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2391?usp=3Demail"/><meta i=
temprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displ=
ay:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> G=
errit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: m=
aster </div>
<div style=3D"display:none"> Gerrit-Change-Id: Id7bb50f7cdced3=
a73b930b124381405e59dbfbad </div>
<div style=3D"display:none"> Gerrit-Chang=
e-Number: 2391 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div=
>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@li=
chtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-de=
vel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerri=
t-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichten=
held=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon=
, 07 Dec 2026 16:32:52 +0000 </div>
<div style=3D"display:none"> Gerrit-Has=
Comments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </=
div>

</body></html>
--aj0m9po1Om4=--


--===============5734813002902453446==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5734813002902453446==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5734813002902453446==--

