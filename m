Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC58606A338
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=II8vtcRu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IAl6jVpW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ExbVWQ+X;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=g+GnES+1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qvtw3iIKQY3XKtr2xHxhetAfW+OF6bpuljiZXAA9ckQ=; b=II8vtcRu6Wx7WI3ooyYo91KVuf
	kxIYIXYR9CdF41b5xezB+qnPWgTQ5YvyMXcR/xLP/ySTdeMmS/+Q+ehufj4l3jJ6Fo/DNCRGQqFWy
	ArmltDXDle4WTg6A7hhpR2KYc6RWYiF82/0pcdz4L1oPCg7VhB3sOqbEVsV0JbcDkdfI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg3GB-000000000J9-0lXx;
	Tue, 22 Dec 2026 17:02:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg3GA-000000000J3-04o5
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:02:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Zc6HZjD19OWqGz9xWzOP8e3yHT0hdBSAXvQzm6I9px8=; b=IAl6jVpWeVPuqSpcOyBA+4+0Ah
 I25RObz7O2i3XH6LW4yrM4RslGhhrWqtLjY0UironrgnER6nLox4VEwTABj7jP0tMjOpe5SWjb9Kt
 ae+YDu4I1ZMloQ1rCJ8PZf/6nWBCX9G+30pVKUd+6VVQhoc2T7Y2zZbp0DRyEXO4B2Tc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Zc6HZjD19OWqGz9xWzOP8e3yHT0hdBSAXvQzm6I9px8=; b=ExbVWQ+XBgXoJX2N+z2nBjlj3l
 qonq40OKourwZqGn4RJ1v/1j9sYeDq0j/hk/6BSOwJcw7DkLqGowUjm+BIrBDR6y3fWetNpczGZr3
 eeHs1Jc3CCxDDDck5jNSZ+wAwicNtHDakP/Tu9kWGZGez9jITSomvcMSkz/ofUgyImmA=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg3G8-0000000075G-0MGX for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:02:45 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bdc22dc8efso10019645e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 09:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797958957; x=1798563757; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Zc6HZjD19OWqGz9xWzOP8e3yHT0hdBSAXvQzm6I9px8=;
 b=g+GnES+1HUg95xIm3ZtxPzZueMvhoopBNiln1l24UDlDgm5daA/26FKxDiwDJbIeth
 g5RHzD+UTdyql+OA001Su6IFLWWU+6W8K0GG6MEKHOBRfjXcrM3ZFdHYGwV8JVB0J1Ai
 Ma0viXLWXCDm8SP8hO5yiL4jACx1OArAcbBt5M/Ldy3jukZ7x6u2pFciW6Ym7qcPzEtM
 zBkOLH5F6vgNFzQrVu+/9a2lTwU3N7nv+WpZW3Hl1sWnUTCipwxrBPLXpCQfVwd0iFBI
 mp9KHvBN8F3mzoOY7RKVRiICF87pZJyAQrPaQPjbUBDzUVGrAzM575WVKDwRPGG+Wk2f
 IOsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797958957; x=1798563757;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Zc6HZjD19OWqGz9xWzOP8e3yHT0hdBSAXvQzm6I9px8=;
 b=Wbywoq2wsq/tIHBxn90vRsB7VK75oayr/nSfNoA7cASPP7+kfxZivtrrCueK6fJp5M
 NjURLK4WMWtXWjoylRRSztlwP9ZbQCODT7UTepcBYNE6v7CVbGtkPrjIVFxkd0RjH7bv
 YadiFBaCX39aKP0s89OBq17TyU1/BGFGX3C1M9ti88/ghqUpee55W8TRG5QhFkCGFEP+
 RVBwBETsBe+6ajoSpNWPi7oNH05pei/euqoglMHyNQMqUbs/SUd/gi5u1fWeBeWECJnd
 FtoMOyfqbkkBb+IXRaLBN16mIX0kxXnfCzCQLhxkm6CqXjPbkrn3h8r7knBxWUyexRxp
 hmQw==
X-Forwarded-Encrypted: i=1;
 AL+hErF521v4LdNx3o+PG8Weyn/rIOhTsPsE/9O/4wJ0mRzu2XYuJ2Pe/3h21bXqnDXAVpkDD9eozPq46Bjd6Vs3@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGkJ5CGn0foCe1L+EVA1/xdaCxtr80q5CT0H31g932ao6DlasKK
 JetgnvMFWv/tXzXcDtow7ymR91LAVnvRfEDFZfLADitMsXYQD0Q5lau+bqSiPCncIZo6Xq6hrUQ
 AaMVropACkX4lGWvQks/gTsnT0lHv/R68PQXZ/pESTSyHhh+IX54YyKA27RN7KDXTazT3
X-Gm-Gg: AZFdTZdc6GQ7Asys6bRhzA13CjVIzteILs9RH3a8w3E0NfgP9JiORbDuuOWf6n3xJrC
 TlsGgPxVrR9G47oqmbySjmm6Ub2xVvYoKom99ApSpGLUvLghyU8tUuB4CZR2Xutofqqalpb+2f6
 ur5UNqq3rzR9vTbt3GQvAVEdYcRih+X4muga5m8YfiXgUHv63ZNQAmciM049ucQGyx4rZjOnbaP
 YqToZu3aXNsLZmmhQG7wAh8+WNbKLpq5SgANkTuKkUlVgXzsLqq/nZKCwmvBO2d9rFuERHrvNO4
 gFIADevNDT9roH/7ZwFbQKwDMe0uOLXo93kMw/i5IJy0IjZhM4QAQ0G/TiGCQy4ZFaTI6mPPeMm
 93QZ2ah4g59HBZLUjPRcn6GiqtNQrTlrgsoHTfdnAfrH6nyZ7CaeIxfSymPcNBXhEPHWSl7fWpp
 kMOBWEvwGR+Mmo7fJrQMBip7Qo2JPKJA2yIKDcPXq1WX1VBiI+2alp1fgMsFguC3bUBPeH3WgGT
 T4rfwRh/cDGMw5LxpVeN4I6G2ursFTnfXkSjYcPixAPWTvkSs7cUQAVM9j870Is9wSmyNBlHuuU
 VIWipFGnpX+FAerKJDEVuHvASCaEh0VCRBFnVKXAJeaB2UHkIFykKMvX2djCtWBH1wAJ8RnwIz7
 oK0O1OLOT0xRl7occIiScfmxbUWIGA3gm7xwp2LdXIdWOF39aXzr1gqZJdl0W4uCQgwLls65Njl
 uaCkJuSY9GLVZEYzmGMIbrJDOGXeak6soMV6fLlA==
X-Received: by 2002:a05:600c:3e85:b0:4bb:56bb:1196 with SMTP id
 5b1f17b1804b1-4bdcf8cf2e5mr51264135e9.23.1797958957388; 
 Tue, 22 Dec 2026 09:02:37 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc9667de5sm82291545e9.3.2026.12.22.09.02.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:02:37 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 17:02:35 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87
X-Gerrit-Change-Number: 2457
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2457?usp=email>
X-Gerrit-Commit: ab0e87b56242cc218c5ef05472b2b9652b27b092
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 17:02:35 +0000
In-Reply-To: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
References: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLkk5ZmQ5ODIwMDQzMGQ1ZjNhYjAwNmE1MWQzODcwNGE0MTkxOTgzZDg3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e1202387412c6b6b65ed7ca7ee8f29350c93af61-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg3G8-0000000075G-0MGX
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
Content-Type: multipart/mixed; boundary="===============6867172310995681987=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6867172310995681987==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zXqPeHr2s64="; charset=UTF-8

--zXqPeHr2s64=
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


Patch Set 2: Code-Review+2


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
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichte=
nheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom=
>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvp=
n-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <fra=
nk@lichtenheld=2Ecom>
Gerrit-Comment-Date: Tue, 22 Dec 2026 17:02:35 +0000
=
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--zXqPeHr2s64=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Gert Doeri=
ng has posted comments on this change by Frank Lichtenheld=2E</p><p>Patch s=
et 2:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2p=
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
 Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;fran=
k@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 17:02:35 +0000=
 </div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div sty=
le=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--zXqPeHr2s64=--


--===============6867172310995681987==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6867172310995681987==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6867172310995681987==--

