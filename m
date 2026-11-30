Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C25606A334
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Kd2twzVO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YemejRGD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DKJLNP0q;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Ors+WUzg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mxZ0BhNXNrD9TmjBTBjoEx9hGo7AGCi+I3SKz/F2xjc=; b=Kd2twzVOfW6fpW74IP7JoM+pKg
	Qv1+7WnS2b6S3XIv8grjQJj8sWMEUMSNPKbBfYfD3sE7HE47hwRC50Ghhm1Dg4kPyCgB9spKMNqYh
	DZM8XppKbM+TEtGxIrTWLcN813mS0sN+dXoV9qlGqM7oY3BfTUZGnyORaBArQOPzCcvA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY5HV-000000003Af-1NzJ;
	Mon, 30 Nov 2026 17:35:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY5HT-000000003AY-3VuC
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:35:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0/CO0QYN4NC4VBTZvXW7qRbZAFv5a4aZEhc4jJ0IYGI=; b=YemejRGDl99QiYpDX5wm9j+t8o
 uanM5CBKIxiF1CouuVKyWVLNk8ovCnhu4reDY2jucm5SWQdN/q9DTR9f/KBSpjFFCpzL4JauPOexF
 SGRRdAgX21EFvQflrPOBNwWF340PMOBPcJXATHHy1Oq58gMUet87fvI8h2lDvvidjgp0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0/CO0QYN4NC4VBTZvXW7qRbZAFv5a4aZEhc4jJ0IYGI=; b=DKJLNP0qNYkdZFWLQPeS6SqlT7
 oNx+sCy0YozqApAX5sIBQAqYrmd+pojTuw6RxkDQmI3q2dLfkr8Pcuc5vENfLgQ/TQ0EEqwplgfdu
 da8b5UnxEONjMhsQKi5G++eITxRYhZJBkRHkp8lB/nugZPupxw+qx13epUQCte/rY7eI=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY5HS-000000005oN-1pGC for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:35:11 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso76678575e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 09:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796060104; x=1796664904; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0/CO0QYN4NC4VBTZvXW7qRbZAFv5a4aZEhc4jJ0IYGI=;
 b=Ors+WUzgaU9GPPR88hu+32RAd7jmYk25EByvMJjCNhkjNqccIOnysN+hKMP29OAP0s
 gwZ5N4LN2YwLyNlm8Qj3+dxlInPYjXISYdYJjOETEDTGcJl0/i2DSB8kvhNK9YUUBB3M
 E2zMHyDsgDWQspbePbtjDeNoOI8xo0m5HgIWxPQQ5sYk6ODy0QTOeu/99resnPrDegY7
 BzrhhqgD8bXsF1vdtGctabd5F1d/Ys+QDDoF2gCtSn5YrpkNxDZXNhuPyHmtoPRMl6HX
 f2NSrOgJEF2UdEj6SIq7xzLVynotikRiqd6JIsBodIY5wCuFOkCu1jq1G3+Ne1EAnfzp
 pVhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060104; x=1796664904;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=0/CO0QYN4NC4VBTZvXW7qRbZAFv5a4aZEhc4jJ0IYGI=;
 b=hHOqMkahWiYAFALJzKeED1pUP0nUfcpcdumJ0I2eI0pUTtk+4PebwErrtZ5SGlNjuz
 DA3hflRr6qOpjXGaa6301eiXqu/AUMXVoJhknKD43CoF2AM7m3zt2OwCSq8FR584d/rx
 HVvXoBSB1+dyVSdz+xkDehTRKkknYM1laqsouIl4ZPOoSa2ssZcPGXHTCahoWvx3dHpO
 FH6RwJdB5TzJQ1SlvUeAjfAWocmK7HaBa1ZijYf3V8T4NH3aJRvGxRSNSvT/uJllgFqt
 K21eoTx0kD02Gf4iB/CrZCDnK6N+jjv+QbQAVgVHdRuSe8lYADHFM5LU5XLzo2PZh/w5
 1/kg==
X-Forwarded-Encrypted: i=1;
 AL+hErEGPcH8P2mnTnFptfZlO/Yxv+k9+wcIOPdN0hrlcTV1DrLjEm2XhwvhkUYXYegxhNhfWJ+Tas28iiN7AiIU@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+7kTwzs2CEO3zU6yRu8ISFDqjCXlfw1vQ5fwJhE9R35FM97dgE
 ahn2pSPkkNDwxzB6Pi5rhqtyCfNXlCNRYOIjlnZHrixB15bnW2Tz8g/F1kWrWZEVsjHOj843T0l
 eW0LSRbUA9tduu5D0MavxM8nkzFL67U5UxIE+T7nRA0+3mqbhJJlfqJ3j45Kf0RstPHsh5HCAwb
 rLOOTZVg==
X-Gm-Gg: AZFdTZdgKZWFrQjDDmJkfFOTIxlcRLg2looBM9l2AAiWHIFH7wTtxZrAK8j0cENn/MV
 hmrQqXO6w+BJmSLMbe4wD4zc7Bo43UGwxTR44BMVBdV6jDQ/Dp/Negphf7ze79iK7X1pro/557I
 rC4+UAi3HrupvoMOcRYWNpkaNO7VFrsDNQCxoSP0BWTZUuU68nvA6VuNGiaxKpkN/xk58LCeVws
 s5ukS8v+oUg6A61R/HUWs82JH6IbOgXFMRE8d0BpOmbygRvXJ64rXhcjdiqt007WTrfiy+oallS
 S2SUgLMWnv4hF/ns1rpFd2lB/j3hb3VHBjC64R30oz+fxAYyuorZ2/H6xnKxrzdyRrXrXOhAPpW
 /SeFtT/vZPZoyq/wakOUh44ohlzte7rLGidN9sT1CNS6qFMsSYuw7q5Tn7Dp7xOWiYM+P9bV08u
 yOpMoqaKgz+gQoezui3v1j58oCLZ3dmxkG2pEOrOB3Dq+Qdphvl03LMuUIGK9SnmdpxR5wiVTYQ
 LcQrQrZH7mCnoArFZqlDLJC4acLKRV6Kh+HznJ+J8RdYw/395QwSsxnufb+ZI07xrNKnLfSQqio
 R720aXe8Ga5XWMKikjNzIsNKs4c4ov9ShDIcxcRv7rE429gfXljsYSpBt4DzIb9tWEvVf1Y/mwU
 7hQoYhgp+yt8Yum9ZIUk7xtpcbNK5qdv4roEafh/vH9wvS/gNSBANnTFpLmJdqYeONsfJYS2RFV
 GcctW/azYjciFLcZU=
X-Received: by 2002:a05:600c:a55:b0:49f:ce78:356d with SMTP id
 5b1f17b1804b1-4bb88827db0mr734527795e9.30.1796060103642; 
 Mon, 30 Nov 2026 09:35:03 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbc98e876asm46276235e9.7.2026.11.30.09.35.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:35:03 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 17:35:02 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I86381c949009cf6195255509bd3a9130cfe715ba
X-Gerrit-Change-Number: 2378
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2378?usp=email>
X-Gerrit-Commit: 94c3516613b04a8a36e29e0472acf167e093fdaa
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 17:35:02 +0000
In-Reply-To: <gerrit.1796058651000.I86381c949009cf6195255509bd3a9130cfe715ba@gerrit.openvpn.net>
References: <gerrit.1796058651000.I86381c949009cf6195255509bd3a9130cfe715ba@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkk4NjM4MWM5NDkwMDljZjYxOTUyNTU1MDliZDNhOTEzMGNmZTcxNWJhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <04f8673a133aead6a4f096b68f1a159ee21531a7-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY5HS-000000005oN-1pGC
Subject: [Openvpn-devel] [S] Change in openvpn[master]: vlan: Avoid sign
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
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0886352503938527380=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0886352503938527380==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="oMR7UALy3go="; charset=UTF-8

--oMR7UALy3go=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2378?usp=3Demail )

Change=
 subject: vlan: Avoid sign conversion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2378?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I86381c949009cf6195255509bd3a=
9130cfe715ba
Gerrit-Change-Number: 2378
Gerrit-PatchSet: 1
Gerrit-Owner: Fr=
ank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Att=
ention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Mo=
n, 30 Nov 2026 17:35:02 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes=


--oMR7UALy3go=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2378?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2378?usp=
=3Demail">change 2378</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2378?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I86381c949009cf6195255509bd3a9130cfe715ba </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2378 </div>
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
lay:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 17:35:02 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--oMR7UALy3go=--


--===============0886352503938527380==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0886352503938527380==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0886352503938527380==--

