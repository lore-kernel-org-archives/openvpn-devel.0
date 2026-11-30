Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C11606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NQtjNS/5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Gk8SnaOM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Mk6wn+hG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=T1MjQZ9V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v1nC6UXWDt02tiMr8XxzbSBlsOJc1bBYyOfS+pvbr+8=; b=NQtjNS/5kWIEr4cD7hHbYTlDX9
	Fc6hCkQqokzd1k/pYzd74cGH3DzG1h/w8Fr4WalFi55A98zzje6Bp3suLM2g0PGRN2Uzafj+A9M4J
	E9NitvioNr92W9xaCbO/1Aa8xoky32cXcWwnrYMxE2OIoq7QWojv53nefDHDDMBwqNH4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY1hy-000000005yg-2oqk;
	Mon, 30 Nov 2026 13:46:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY1hw-000000005yU-2llH
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:46:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Uy1mMP7/mtYQol1tf3nlK2jYECEXv6BaFQF3vm3vQ5s=; b=Gk8SnaOMnzs67wlFrLMNp+SrNn
 R8OcEw9yYnSsYGWXy0TeRbk03ojvbQJ/3nBUPIt7nlgRb48L4pskD9huEQ9vbl9MeciV50gz6rqeo
 mcxfj48+eEw2tbhJdUDbpuX7RuE8iIrEN+2v/qXZlnGudC+cyYFkqf5IX8GZz/gfuYZ4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Uy1mMP7/mtYQol1tf3nlK2jYECEXv6BaFQF3vm3vQ5s=; b=Mk6wn+hGbMfq7LxQPkasDhd/yT
 jyY5Z3r/49oMl8qxrsVel80REYdJoHO4EZ+4kELcCweDzvl/P2HeTmJ4t6hIWtFHqwPcKzZ4dtulg
 lSa7rzS6wLKm3J5Y3tircTOEt1s4JNMKMCAkL5ivxPaYB4nBNVXeYgWYUd0H3+pL8Y0c=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY1ho-000000004Y6-3cwN for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:46:09 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so72143845e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 05:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796046362; x=1796651162; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Uy1mMP7/mtYQol1tf3nlK2jYECEXv6BaFQF3vm3vQ5s=;
 b=T1MjQZ9Vz88hPQhOA0WiM43ZwT0/YlPLe07cn0wRJG0WcKxZcPzULP8Bgsd+V06T/Y
 32uivPfaSIOYgya9detACKjz9L/KJeUygEv2r/8Grvsxjofslx6m42033F+dB5uBU+mN
 yvk0fGatUBymDUOB8PZbJ4V6nhjlrSl3gv4bZtti2nLun4Uo+tDzWRL6xqQVF/rqZ8jb
 KrwQdTIiKU+DM2CfyoM76ZqNqE0UEaX8X0AWPavbquwWX6iHhXtciXVcvhCTcS5FUps/
 vsa8OGVGz0p1ZxqKfu+DznWVeW7HNLhzFRIhGOWO54R8p4liIP/DoekMAo+481ZGtHzd
 8zow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796046362; x=1796651162;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Uy1mMP7/mtYQol1tf3nlK2jYECEXv6BaFQF3vm3vQ5s=;
 b=OuvJ7RAnPECfWWq5ojetDjHnxOrtithH4CIz4VVBU9NGuwvj3+dskr2RpNGIXzCCa8
 KlGucOqVPF1ht2il2Eq6z3K4NpAfN6JoUC7P5LEWfOlzYFv2wtIPgEI715V1EBmwJLZc
 n7YCprIZ54plF2EhZP1ME2YfXVv4+L3SQNNmwWlTcY6heUzRie+3wGzypV3yTJFZnHFS
 OZwQSQ6S/ucemsoQJGQSkNT74nHFoWe3jw1KjN2BLSaKb6JL1NAIGj5qO4eUs6H/ZSNh
 W+OmY2Pz1f+VloBVI49QrBbP15BTSFgCq7YrU8jya1e18wDD4r9BRcjj5kpMsl0/dt7f
 gKZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGsdtVKO0V6bzf9cnPTF2IjuxaEHzoVbXVXUkUSE4MdDHCCbFCyigsteS+RXHuMLkGKg8I3DAXS6p8Lacwj@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/Bpf/TxU5fO0n+PW3fGXOUDOzdUjOGOFAi7lEU7UQilU3ePNBX
 TE9eepfMHTOlVnzMbQmbwRwpzlVHwQ3zfXVOtQRM2hI+vu7pDIN4USEEgKVCAHcwSy/VxANe4Eb
 8qCgaJOtZSaGCKTdkf2tut4BFTIDmP1RRKHhvIrFiDVGi7ohFe2ZF2319TV8ZXCSroUMGuOZTS8
 gRrJXVJQ==
X-Gm-Gg: AZFdTZdRPb1pelGBDF8jQ553o4/fK8ZYJ/eCWTgfHjf3D45gBAw/Zr12D6iW0XSoaWi
 ZeACJWcJ90Tfjh3Qb44hL31wyr730fC8vR9BIDrCirFePrCM0Lrb229iCv6/5wJGfbeSKenBqGr
 sMxmOGPUS4UvIJSqs+0QdF66eRvsjCucz4n/l1vUP8P6+1wq9JqNN3F4SvXttSzNW8aHJjzOUUg
 a0jFjYjf689NsjeobS2q0ekRHS/AmNOtHzWXtQduBgJJovlltiTwwfY+ny5oaEs/G3g8IUADvfn
 nQSUIX4ZPsZtZ8r4V2jJUYyvkWhBOx+rZejbwpd/XpOi6wIPx/CF4gQHB32pp+AvswFVWjWZwPW
 0YQ6Em7HoOYkrLYgn0MLsUeb7d2qwrNv7Mv2QyH5xD7y+ZxKPS1qxY324nNSa84AMLWQ7B80n6G
 oT1RBZKlx5OqYF0wIglWVjhn2oA/3Wukuhnt88IGu418LDkAuDx4jUe0mdStlW/c87YfT+PnAlA
 GGhJjM5SCs+PJt6HOdV5W9N54rjBd6u0aSGZzI2y7E5QucqI0xiBhbaOl7CY3SQPeFcERe/nf95
 N/vV7jJpQi9P1enWYA+LJBkziH/WZxCE6fDv6rw2f6yIm4HR13X4wvLsBbFZIYX2JbC8l3t8VyI
 JjY3rUwOo3s9K3HdUti/+k9/ZqqA/02KlfXZ1A4t9bRBr5HXiLn9NSmU/YhkGMwqkrnnJwCtQ/d
 JXQHbhh0NZKucCXZ0=
X-Received: by 2002:a05:600c:1547:b0:4a2:397:73f6 with SMTP id
 5b1f17b1804b1-4bb8880974amr728789685e9.8.1796046362034; 
 Mon, 30 Nov 2026 05:46:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a680483sm65607167f8f.28.2026.11.30.05.46.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:46:01 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 13:46:00 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b
X-Gerrit-Change-Number: 2369
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2369?usp=email>
X-Gerrit-Commit: bae72170a757a58ca7e352a869732a2ff525a06a
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 13:46:00 +0000
In-Reply-To: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
References: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTY0MTk1MDAwLkk0NTliY2QwMTkzMzQ3Njk4YjI3NGIwZDc5YjhmMTg3Mjg5ZDQ1ODliQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <67398dd759bbc97d7cf10e1e63334759ee06b453-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xY1ho-000000004Y6-3cwN
Subject: [Openvpn-devel] [S] Change in openvpn[master]: mroute: remove
 leftovers of the PF removal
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
Content-Type: multipart/mixed; boundary="===============7180119879471764913=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7180119879471764913==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Uzi5ep1nqTQ="; charset=UTF-8

--Uzi5ep1nqTQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail )

Cha=
nge subject: mroute: remove leftovers of the PF removal
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: -Code-Review


--=
 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demai=
l
To unsubscribe, or for help writing mail filters, visit https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Proj=
ect: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I459bcd0193347698b274b=
0d79b8f187289d4589b
Gerrit-Change-Number: 2369
Gerrit-PatchSet: 2
Gerrit-Ow=
ner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank=
@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
=
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attentio=
n: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Mon, 30=
 Nov 2026 13:46:00 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--Uzi5ep1nqTQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #ddd;">-Code-Review</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail">=
View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=
=3Demail">change 2369</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2369?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2369 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lis=
ts=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Atten=
tion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 30 No=
v 2026 13:46:00 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComment=
s: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</=
body></html>
--Uzi5ep1nqTQ=--


--===============7180119879471764913==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7180119879471764913==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7180119879471764913==--

