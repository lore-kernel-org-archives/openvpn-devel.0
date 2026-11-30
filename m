Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624B2606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DMUZ8rlT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hSfejKpW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AqQ7c0vj;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XHNYEPy+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KkPEwa+vbS+xF4gWK07+VstmEBdoz+63NlLgWlxI8YU=; b=DMUZ8rlT/a/5EJQ7CO9VsJkvKD
	zy/yoc9svnGD0GoFyC3f3udWJYDNd/FXUGCWFVyiJMXHIkr/jPGja/YaB2dzFajbXuFe9lZmNic42
	w9z+zDK/evd5ASMN1Sc58Ipg4jBVCUUCmj8ppp4tQUSgCqnK6xw2aL94DDaGgDj6Uf7I=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYA6l-000000004ff-1hdm;
	Mon, 30 Nov 2026 22:44:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYA6k-000000004fX-00Jm
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:44:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZlqYNigx7max/J1LmR9R3tpVTtuX2JJSh/+5TYCdyxs=; b=hSfejKpW0xdD0QZ2ru5VAl+ruf
 bCnqL+109PJxmi/Gbq0CL4qwutc1Q5aRDPKb7+t8DdN4GTObNVDBRuMYSpTkYVzCmXO63ijuZniXG
 uezCDf1gpByPnH8IKnAHDXKOQ1F+oXFiLANX5Ckzj3H+jaRQ92+g9SA8JYD8sYqS5OiQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZlqYNigx7max/J1LmR9R3tpVTtuX2JJSh/+5TYCdyxs=; b=AqQ7c0vj7zIefQGmcH1ZZLZpyf
 qjFzaehMX/brEYbALE5qSG1g24eajIv7bEkuT5/dMsZhmjPTlGm9R4cWGJQ972of4MGpRND99IbJr
 Eoj33dNa+FbEjPoD6emZ0oon7IL5LqefMlDRC2akJ2YOcARDECde0LN2EImVyc0lDs4U=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYA6i-0000000025j-2DyN for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:44:25 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so107813925e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 14:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796078656; x=1796683456; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZlqYNigx7max/J1LmR9R3tpVTtuX2JJSh/+5TYCdyxs=;
 b=XHNYEPy++PtplqMT6cagrQHK8VCILky8FivsLp2gasZb9HNn2tEtKbVXyI3FFsfZXD
 xaavphxCLm7R40HMg9KOuVI9vwrgm3hV+9BL4Brl2TsQjYWjfZPzx9Q/yhN0MDgxJfBe
 phzEfJZy/4h86OFphG+kjAQJeA1TVi+QCfAFjP/nYm9THDICJ7tlNPMzFV6K6CJkCvd3
 W4EGn67sGgw1a/LDiC3sk3wJacjm0c8NZ9oD9KLkwWltoQM9CoJg727eMmuniY8/kikb
 2XwXuoOfAtJDyzJ3iZidrIQProJF0mV+0k0n0TDP177qQX4CnWHhC/Nf1hml21YutXUa
 U8lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796078656; x=1796683456;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZlqYNigx7max/J1LmR9R3tpVTtuX2JJSh/+5TYCdyxs=;
 b=IepHwq+oJCVLnAjnRuMEBt2hpiSSs86edUd0kXUdT2Kfjvg0u2Oo3Byg+QQ4V/XehJ
 FhPgmvDdokY6B6R+A3OnC/R5W0THZXvu6cplpjc1o15I6Tp+EuH6aXsdJZkSl2FKXeSI
 MfGYD9gTB9+x6ex+kGBt0VoR6QHwuykdHKRrvhfu6kF1N4Z9wuUOW64GPJl3ql2KrkXK
 uKzKimowpM0YiDHEvXbp3F1Q1hkawqxhfBpSQ6AAPV82iqOXtihN0YofVWUcwHdem18l
 6z+dDh3W6pcTGuuELBRAQeCgG1mKTrn5YRHUdGEwVU+Ap8BaawkUsycxvdMFUf84omJ0
 6EYA==
X-Forwarded-Encrypted: i=1;
 AL+hErEXQqWt3RcO2Pr8HDY3XadjZdbiLjKvuv/nAfneHTE0bU258cqIwiiNM5lh6vIa0e1rzFDRpxQU0X8AG2+d@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+yXqH1vmdJOGP1R3bpCueJLHVDJjuWK4xJj4qCeJN0ktdwfwzY
 clLXZRvLlG3LQ1Nf4xsVpxnrPSYv1JzofXHbx9RBc5S5ibVjp9re6SV3E66SHm6bAvs7nrbKxgo
 KBZmhJfnc1h8U1qQ/KFnb/a7GsEc55uIRorN7iSqZnIT4/Z1wf4sLXF3hurJQs26dfq3Q
X-Gm-Gg: AZFdTZf42cumk6MMUNMxSMHMTma5BC4TnA+xWlD55SI4RtWyNHqFoklvzuf1cNU3CgV
 rRhLOJfaNH3j6+/yB0BiOt+O6Io+TySfMEhdMlD0dNFbFWzCeYaP0dYbsIBls1ZcYCyFSnyU9s1
 twuVG2e3Wbgrn636H4am9PsHwgyKF73/MfLNHSHo/2H5zz5ysy6FKmwVEw5kQ3pg34jh32FQB8y
 J9eJ9L1W2QzWNFtijtH4kQ2fC9SbtljEVkqQYOxo7tYKAkMkN3BQXye5YsFxdRf6WNKd8IAtZUU
 jnEzQzpbC6af8TuZ52W0MK++4eidNlueCANmYufD0R26QCzCffSIkgxnV93Kw7DDGM0wdEMW1d0
 3DIlFCJd0J/0ZsxQ8/+hoa3qeDdQH+Fee5FrfHsrCsVSUL+H/Fb3CkM3gcWWvvirEzERwShAIfl
 jMagLOikcs24QZO2w+SXfT66pRgZydHOAmDX+6TX16GFx8zwkK6rgbbetvjYaUQ6jWhd6Ek3DD7
 oz/4eXq815oRHxfTASnQBa98k1kxXtkR9lLtl4TVWTL+wlwg4/D90q7O+O+K79tdKO5UaQKr5Bd
 8J3rdaBeL0SMy/xq3zR9rv4Svd5c5nhrBNKnymPZCaHG4LnkcLz9RgLs/RJIochwfxynk/HB8Cx
 jcwdkM/yH3XqzlWmi1vJ3ulz9npjoP4N/Z3f7hWs2g4M5vl+/nVtS3OTXQbGsx+m9ZIREjwAXme
 4MZ/ltxQmvDjNojUXh
X-Received: by 2002:a05:600c:5246:b0:4bb:60ba:49e0 with SMTP id
 5b1f17b1804b1-4bb88930707mr737714535e9.26.1796078656296; 
 Mon, 30 Nov 2026 14:44:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b09bsm1752308615e9.4.2026.11.30.14.44.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 14:44:15 -0800 (PST)
X-Google-Original-From: "Heiko Hund (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 22:44:14 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I5847d602a024044d9109f521de7885d55d28a968
X-Gerrit-Change-Number: 2349
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2349?usp=email>
X-Gerrit-Commit: 2c7a29678dda2b4d3d91415d2635c007b2cd2a44
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 22:44:14 +0000
In-Reply-To: <gerrit.1795675637000.I5847d602a024044d9109f521de7885d55d28a968@gerrit.openvpn.net>
References: <gerrit.1795675637000.I5847d602a024044d9109f521de7885d55d28a968@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Njc1NjM3MDAwLkk1ODQ3ZDYwMmEwMjQwNDRkOTEwOWY1MjFkZTc4ODVkNTVkMjhhOTY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5b548975a175a8f6d959efc58ee9d298025d70ab-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xYA6i-0000000025j-2DyN
Subject: [Openvpn-devel] [M] Change in openvpn[master]: dns: restrict dns
 var names and values in the updown runner
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Heiko Hund \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: heiko@ist.eigentlich.net, arne-openvpn@rfc2549.org,
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net,
 abcderyscreenprinting@gmail.com
Cc: "Heiko Hund \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Deri Haerudi <abcderyscreenprinting@gmail.com>
Content-Type: multipart/mixed; boundary="===============2309900202767281882=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2309900202767281882==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="wHksvHTA1gI="; charset=UTF-8

--wHksvHTA1gI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Deri Haerudi, R=C4=83zv=
an Cojocaru=2E

Heiko Hund has posted comments on this change by Heiko Hund=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349?usp=3Demail )

Change=
 subject: dns: restrict dns var names and values in the updown runner
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 6:

(=
1 comment)

File src/openvpn/dns=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2349/comment/466f2141_b647aed8?usp=3Demail :
PS4, Line 697: dns_var_=
dev_valid(const char *value, size_t size)
> `open_tun_generic()` builds the=
 device name with `sep =3D "/"` on Haiku, and `/` is not an allowed cha [=
=E2=80=A6]
Done



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2349?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
5847d602a024044d9109f521de7885d55d28a968
Gerrit-Change-Number: 2349
Gerrit-=
PatchSet: 6
Gerrit-Owner: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-=
Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Deri H=
aerudi <abcderyscreenprinting@gmail=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Coj=
ocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Deri Haerudi <abcderyscreenprinting=
@gmail=2Ecom>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg=
>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Commen=
t-Date: Mon, 30 Nov 2026 22:44:14 +0000
Gerrit-HasComments: Yes
Gerrit-Has-=
Labels: No
Comment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg=
>

--wHksvHTA1gI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Deri Haerudi, R=C4=83zvan Cojocaru=2E <=
/p>
<p>Heiko Hund has posted comments on this change by Heiko Hund=2E</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349?usp=3Demail">Vi=
ew Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/dns=2Ec:</p><ul=
 style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0=
 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2349/comment/466f2141_b647aed8?usp=3Demail">Patch S=
et #4, Line 697:</a> <code style=3D"font-family:monospace,monospace">dns_va=
r_dev_valid(const char *value, size_t size)</code></p><p><blockquote style=
=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">`open_tu=
n_generic()` builds the device name with `sep =3D &quot;/&quot;` on Haiku, =
and `/` is not an allowed cha [=E2=80=A6]</blockquote></p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></u=
l></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2349?usp=3Demail">change 2349</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2349?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I5847d602a024044d9109f521de7885d55d28a=
968 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2349 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 6 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: D=
eri Haerudi &lt;abcderyscreenprinting@gmail=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2E=
org&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;op=
envpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none=
"> Gerrit-Attention: Deri Haerudi &lt;abcderyscreenprinting@gmail=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru=
 &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-A=
ttention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 22:44:14 +0000 </d=
iv>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"=
> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; <=
/div>

</body></html>
--wHksvHTA1gI=--


--===============2309900202767281882==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2309900202767281882==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2309900202767281882==--

