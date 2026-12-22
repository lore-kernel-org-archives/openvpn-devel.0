Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85057606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=i/QWW5Oa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d0USxf2o;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DbubmL2Y;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Kle9LYd0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OXhR1NkhWstOsNqbdCV077Cg7F7aRUGfwKkVcvY9Aww=; b=i/QWW5OaO5k+saccuOUUoVdrzp
	cqDTO8tbzDwOa8/Tek7ClMQvZGLu6lRwvw7M1i47RZ6FL3QpxVj2VZp1bXbror4B2ASaSyK675+Sd
	B+pShMGMqbpYYZRIxDZIfalsUAufjDFe0PJcxff5jvLiKWIW3xTfVaNf2GlslSPCDXBA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg2oN-0000000080i-0I5v;
	Tue, 22 Dec 2026 16:34:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg2oM-0000000080Z-0s7v
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:34:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=er9leFyASB/UL6cnK9LBUEwnP+M+IBjGwTi36XCCH9s=; b=d0USxf2o8Z5bc/b/AYoG3JZ2nY
 TbFQVlDl7n6B8rcl5lEpDXZKFLPFHs2OoNQuYOXLKGwcKRfQfY7dePFFAmzUKcIA32u8ESvAFYUQQ
 mZknTVGOkbVLfNVR2CfTLDRJryt8WLrgpUmfHb2pyY/N/t2ikf5BhsPI5/H2p+NYV4N8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=er9leFyASB/UL6cnK9LBUEwnP+M+IBjGwTi36XCCH9s=; b=DbubmL2YQHY+JlVGVFFm7GF6/B
 SKb5exaEQqMMavmXuVM7c7O5nxSy0P6SVT/doGEzYqcZWfR8sMrUSYs5Y0Lmaq/c+DL5CPeiM72vA
 7Z0lPJk6G/G4C5uR7L/iuQp3UH1LObXRCrp36LibdLqd+u6wO0Mutt/5PZglm8b3fB4E=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg2oK-000000007cx-3G1o for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:34:02 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so7395205e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 08:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797957234; x=1798562034; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=er9leFyASB/UL6cnK9LBUEwnP+M+IBjGwTi36XCCH9s=;
 b=Kle9LYd0oKwTA+/RlwvAesOINHS5vxU0PeU3LJQt9H3tkmxNuazyDLfZJTCwjyIapi
 UF2z58rLgEI4xdr5N8QoFC0mAHwpxHsAGFCIKKD5gDioa5U28tH0gdJmv20YGnoTRqXL
 GYAUniM8A+rZT4nBZIqvcao+FQY7EAMilFMN5u55NEc9VYopwL2nORxk2InxJ6a/se8s
 7eGZ9ghqGf/BYOtKVpoA6w/73+nVtEh4hJUxl85TYtMwNfldmMV33bHKsbkI7H/bzaWN
 Un8QRMJPQrcawQz+r2PJW61Uwqxpa6veQ63l5OHcsCSF3NjiScjj7DuqEw/wT4LUwyxV
 EIVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797957234; x=1798562034;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=er9leFyASB/UL6cnK9LBUEwnP+M+IBjGwTi36XCCH9s=;
 b=Xd8KRDv3TjHpurbK2FVIqtE7/3G9anp3cqfpfJQz3bh9afpOQCtUysnqFD34DKy1Cg
 qeu7Xj1ZKeFRZA0W8etMEyxCNvIpN7OqtIp+GJc8exEZE5bg9a4etS8KZ0Vepuml1/nY
 czgBoHixqgVQ+XdY7/DHbgFOEWp4ga18v3K/IqUHiTPt4vavF9B95vMfy5HpTZDpRQwl
 GcLAjgqcGF7A5pdxCRdcO3rO+CG52dO4ghqO4rIhU8WiVQnDyfc4wPcgSbbrOIbfq3BH
 u1xeLSAK54eIpnUacqaIm9wQYkm3KkT3l4NiHPu+5PCANoGY71ZxvUA1MorlqZNr3EA8
 RSvA==
X-Forwarded-Encrypted: i=1;
 AL+hErFG2uSYpaeE5NkLxlw1VmYiP6kv+MmYRvgSaYffMb9vNdY8JDLElcoVauimqHo5B8efD2O+sEIhSuAKVRth@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFT8XVsDjHB7F3SgCe2xRn7BNMFZoU1sv27+GM+0ykjcd3FPA4r
 xEULa8RKbYVpdXZfTJPpOqx0a1WUIh5dRv8lk5Y1sg6WBN+xfzHTAP88nlQIgho5dMMxAgIadty
 M8V+hgvZx91q6HHqxAAe4LktFMGJ5tARQ9+SU1QMCoQXsP7wm+OJaHGNMYe4ibQXIljjV19PNRC
 uNFWDAog==
X-Gm-Gg: AZFdTZc9MfxvHH3OQvKEgN1PKVIORnBm13r1EenGv8j4lePJArqllAsmMfWwaY8wrZZ
 YHixlaBZyD8hsgD4z76UZ/uoPh+TGm8Owc13l389pJfzXbx84xewLcPbrHkwykaeCaRj7i32OHj
 0yh1aEzzVB9Kx7n2MudXNWFD9hlGOANbwB5YFiKTKVi+xAidNjQkMlNDDTeD3PHRAr2ykw9UwIr
 soZEjSYE8gk1i6KeIweUwNTCJX0+eYHCsSNOFMicnb//IDX4yK1czfA01sqTGIo+5A2ZVDFc1hf
 GAxmr4tlpNTTLlegbORktBrEavkg2+4VDxH4I0ZQPP7ItfU0opn7DzuTkGWkN1vnsk+t1/mUmu0
 PFRi18knFyAXffhFGOEfTLaeTHO5an1b7TfH6/dO9pBbahAFeoT3Eg/h2q1pT3BJNzLZCap2H2K
 B4jLP+LlsFprPN+CH54VAW+/Esqs2lrOyLShaxWxdNXF9S+lAWqM2YxT+RWaDJY0hXSRwFuAADg
 FUQNNCmgreAj3Xp1OqVAfriSgT3t64zR9ZtSo7vClcwy3d9m2tcaiOAxpv5il0nF0edc3icKL4h
 VrjmH5678PUOIdhdhY0huAbm3rdXA+4BL7ZtpBwPPLWaTOHhLcib6CQwFfYP5pOB6CdZxBP0px1
 Ws5MJ6owU6QdY9v/3cu/EMvAt6FXt+Nv147j28asvyZXjIAp6q+//sj59BjAPNNHnY+Ty3q/3MG
 y4EIs1IVL6bgl36qvlettNTe7jkEwfwPMacIHy5A==
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id
 5b1f17b1804b1-4bdcf8bed1fmr51750215e9.31.1797957233964; 
 Tue, 22 Dec 2026 08:33:53 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda3a8ccb2sm241410315e9.1.2026.12.22.08.33.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:33:53 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 16:33:52 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
X-Gerrit-Change-Number: 2180
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2180?usp=email>
X-Gerrit-Commit: b8eb78fe4da0b2f8d40dcf38e8375f95161a5d04
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 16:33:52 +0000
In-Reply-To: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
References: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0NDg5MjE5MDAwLkk0YjA3ZGJjNmFkMWYyOTAyMWUxYmU0NzY2NTAwZjRkMjkxYmJhZGM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e615b583e072c884e4667097a44ca1441c3c096a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xg2oK-000000007cx-3G1o
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Free address lists
 by DNS cache ownership, not --preresolve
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
 openvpn-devel@lists.sourceforge.net, steffan@karger.me
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8267198515818670577=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8267198515818670577==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="pn5HJDCN+ks="; charset=UTF-8

--pn5HJDCN+ks=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Steffan Karger=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail )

Change=
 subject: Free address lists by DNS cache ownership, not --preresolve
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(=
1 comment)

File src/openvpn/resolve=2Ec:

https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2180/comment/580dbb2d_ea21cc04?usp=3Demail :
PS2, Line 538: }
> =
All users of this helper combine it with a free, should we not integrate th=
en, something like: [=E2=80=A6]
Good idea, done=2E Thanks!



-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d2=
91bbadc6
Gerrit-Change-Number: 2180
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2E=
me>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerr=
it-Attention: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Tue, 22 Dec 2026 1=
6:33:52 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Repl=
y-To: Steffan Karger <steffan@karger=2Eme>

--pn5HJDCN+ks=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Steffan Karger=2E </p>
<p>R=C4=83zvan C=
ojocaru has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail">Vi=
ew Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/resolve=2Ec:</p=
><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddin=
g: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2180/comment/580dbb2d_ea21cc04?usp=3Demail">Pa=
tch Set #2, Line 538:</a> <code style=3D"font-family:monospace,monospace">}=
</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10p=
x 0; padding: 0 10px;">All users of this helper combine it with a free, sho=
uld we not integrate then, something like: [=E2=80=A6]</blockquote></p><p c=
lass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Goo=
d idea, done=2E Thanks!</p></li></ul></li></ul><p>To view, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail">change 2180</=
a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div =
itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope item=
prop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=
=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demai=
l"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div sty=
le=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I4b0=
7dbc6ad1f29021e1be4766500f4d291bbadc6 </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2180 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocar=
u &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&=
gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvp=
n-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc254=
9=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue, 2=
2 Dec 2026 16:33:52 +0000 </div>
<div style=3D"display:none"> Gerrit-HasCom=
ments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>=

<div style=3D"display:none"> Comment-In-Reply-To: Steffan Karger &lt;steff=
an@karger=2Eme&gt; </div>

</body></html>
--pn5HJDCN+ks=--


--===============8267198515818670577==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8267198515818670577==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8267198515818670577==--

