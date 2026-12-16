Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB33606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bYsdapz0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mlUX4NFU;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Gcu+vD8p;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Rpdv43TF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Utfo99Hj/IKhVkyT7VHgBBPNtjm+qilkxl9d9/lEMg8=; b=bYsdapz0cus4ZCNRhMHmjqbu6j
	m0ayia3bGNYKnay+rhBSLpwQtJf3i+wKRGa1qPVFq55Nvf97EtYpvVBPsFI76QUd6UJrGREUPiBj5
	M7uAX1RyzbB3iGRyk2o1b0IS3hX0F4wiVNBac4SsQbbQxLbjcaArJbb6i6PPUY54UlPk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdyb2-000000000fN-0lgw;
	Wed, 16 Dec 2026 23:39:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdyb0-000000000f7-2x40
 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 23:39:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ts6P5UG3SZi5JNnJ9gEp/aty+z3+4oPWFnYJF2jFxuA=; b=mlUX4NFUtmGOrnRiouk2V+CJuH
 k1uHDhZBsGMGa9LKiZvvr0fhbpqQE3pSHMJC6MxtNy3PaAd1SSlYwPIzr1IuTejOk0EEa8UixdinM
 S+xuvtuOMpKOAMx4d1lbZWMstKpjajGk0Fva1VLQfeBGXMNZpW5st+1rllXyPMWEVvsM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ts6P5UG3SZi5JNnJ9gEp/aty+z3+4oPWFnYJF2jFxuA=; b=Gcu+vD8p/JiLAusflXIvR8ircC
 Bx86nQU9ihSawfYcVdn3InzKkeB/7CJjew1yy4zAZkbou34OjXnoza3LHlnYbehN/JFniGsEUPPCS
 zJPRMPAdDb9R8tok1PI26DJyWm0EeWH4ZVhUvWOa+Q9L9H8NwpBfN2GSz+f3LlA7GRVg=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdyaz-000000006rB-1MpO for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 23:39:42 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso1301445e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 15:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797464375; x=1798069175; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ts6P5UG3SZi5JNnJ9gEp/aty+z3+4oPWFnYJF2jFxuA=;
 b=Rpdv43TFFCeoinXnHTDZbqZ2vLEbXHevmAPCjNdQoNrDzIjaRrYW+Hk3X7El+j4h4q
 cTUbUgaaa5YrQ/qpSSBTQm8G7bhMXs/swE3mHq+StwxGSgLZ+lvtoi/iQZFtycijMCOk
 TEsTJwX5dwkjsiSHLw+pRa3hS2x7qdtkty9E/6p8iJkGzwBfxYVuAKlDLCk+x1LeJtLm
 RSrdTSkDiqxQidYTDxnXU6aiC9yXSwLhDDUQn67y4q6MXsWlUHFLow6HuIPZVqBwdSO3
 2s9FYbGa3NEUjezBo28H3VMEV5+OW2LsOTsT0e+vsxXkP2DtrYPhulHucqnlub8NDuhF
 RTpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797464375; x=1798069175;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ts6P5UG3SZi5JNnJ9gEp/aty+z3+4oPWFnYJF2jFxuA=;
 b=cI6VQLd8x668zmfypf4wTwj7UoUD92jPIH7b2vxWsaIIKkXXtSgwCZlJrG3P3vVjKQ
 eQv2Kmylw8ibX5itzp1QrivsAETLrVTnPWMxoXJ8AGLQH/8KEjeixEvVZhXz0wjAldTV
 +ynwOMVLfAjWWzV3ovX322b9bND0NIi8B87BT4Q+G2Rj/g2V+gdSHcliHhfCEqtNkK2U
 9bFAMzsFlB8VHaHqb68iaBVFbHxrwn8L0ni/c+zKIhRiX4cFKRAFXBqFvCdeaenLR0Yr
 5/ZFrzJrcn4oimiDBD7R7vG4Twfwg/jLOZr6rzR7DtVmlEizMn9peLwOzZ/GaAGL4ELm
 67Wg==
X-Forwarded-Encrypted: i=1;
 AL+hErFJ4KIElhs1r28lkrN1IUu3BrtLxktNPqS4zUgxmUeT+7K23m/dXbMPugxVeIp3c1wTOQW5SmT+tDp2uwsK@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFhbSMq+MEUnZsc/SVQAhhe0+dExH7J5FVaTtl/ag9Z1h2jf+1n
 Xr1yw2sCTzkcN4zjj+6yny6UP+5DsNhXAdkS5oapaG+bcIZeTlY10uQBgsx1J605Zks4ZABx25w
 +QJHTp6EmACf5feeKsAuZcZiKt8y6Hp1YJry4Oehu3BaYtKfopLnSsXUt/jDfn+0EI3JL
X-Gm-Gg: AZFdTZeloPRHGZrwqCoNP1STLTehqKqAz1cOO9LE/9Wz+PqkMEpsdnyRYT70XL85KLC
 ovqg20BsHvNk+I0jKKgK1tH1pipfAowrjAn9FfFD/1Y/c1mDtyNLs08G5Wd9Bluv1x3p5xMDMDG
 OXDaKfDMqbqJrO/iXXtwm5HbpLHKwC3loX6L13H5Gf6eMRhI0Ft3oMQbkr0LOiOY0/HJULPuTe8
 KgMyOJGFswZTr4BEIHqSeYZpOeg/FaRD539HGmvhkfhatwoxeSuILjt1Ti9qR+PVpvK2qUrRmmU
 D+IZjvw80O5YT5HTvCswjnmB5he++TaaFb8kcbAweqkxyp/uh+i9+6iJ6MHImOEzf/NXve26S46
 IN0AjRV00nyLCN+Gvs3HwH2jkuxyXRAOwPCLO+5LVb9IBYKyuLfzA3qC8UGl1aDq6utXu9LKyuT
 awl2wL2eFJx3sITntnIkZpDTOdciWnQGLFdUle7PejGO0dHCknjyxjHosochnxBp3x5gxNOyviA
 z/j4G2j1tu3kXNqEUyPBoNTLstOvk+vUpz4cCGhtnFiaZi4bRVgG81R7ziPaRkwR9+KaPVqAJvi
 o2kXXcpE/84ftYnCaD5OE5u8HKlkE1BFfgzPWTfdDMhuflK/NwHrWLXXvZJcGA7hGmevVUWZz2J
 U0n49VtL+9S+phldSJGzPlPVze6eIrzqeJWU+9sPu6vf/FtlEwBNGW8eL7Z3amm0RSMyXXWr+SI
 PG6zpjYfo7xmcjaQbwq3fhCeq4lp5+Lu8FjrhD6g==
X-Received: by 2002:a05:600c:4e15:b0:4bd:8449:790b with SMTP id
 5b1f17b1804b1-4bd9e0efb50mr538445e9.5.1797464374607; 
 Wed, 16 Dec 2026 15:39:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd7dbb6sm157334205e9.1.2026.12.16.15.39.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:39:34 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 16 Dec 2026 23:39:32 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I0d722f3673e017645e6db887d829b8976cb7f59f
X-Gerrit-Change-Number: 2437
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2437?usp=email>
X-Gerrit-Commit: e10ef02c66357e3d97d5570b0ce61e4d1bebb200
X-Gerrit-Comment-Date: Wed, 16 Dec 2026 23:39:32 +0000
In-Reply-To: <gerrit.1797362048000.I0d722f3673e017645e6db887d829b8976cb7f59f@gerrit.openvpn.net>
References: <gerrit.1797362048000.I0d722f3673e017645e6db887d829b8976cb7f59f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzYyMDQ4MDAwLkkwZDcyMmYzNjczZTAxNzY0NWU2ZGI4ODdkODI5Yjg5NzZjYjdmNTlmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7a0ce1af05f8f94c549260a244cadf570aa26dfb-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdyaz-000000006rB-1MpO
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: forward: don't read
 the opcode of a dropped packet
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Max Fillinger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: max@max-fillinger.net, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Max Fillinger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5921350562448676981=="
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5921350562448676981==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="XylA4jHI9ww="; charset=UTF-8

--XylA4jHI9ww=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Max Fillinger has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2437?usp=3Demail )

Change=
 subject: forward: don't read the opcode of a dropped packet
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review=
+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2437?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I0d722f3673e017=
645e6db887d829b8976cb7f59f
Gerrit-Change-Number: 2437
Gerrit-PatchSet: 2
Ge=
rrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Max Fillinger <ma=
x@max-fillinger=2Enet>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esour=
ceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eor=
g>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comme=
nt-Date: Wed, 16 Dec 2026 23:39:32 +0000
Gerrit-HasComments: No
Gerrit-Has-=
Labels: Yes

--XylA4jHI9ww=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Max Fil=
linger has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>=
Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; margi=
n: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p=
><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2437?usp=3Demail"=
>View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To =
view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2437?usp=
=3Demail">change 2437</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2437?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I0d722f3673e017645e6db887d829b8976cb7f59f </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2437 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Max Filling=
er &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;ra=
zvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attentio=
n: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Comment-Date: Wed, 16 Dec 2026 23:39:32 +0000 </div>
<di=
v style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displ=
ay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--XylA4jHI9ww=--


--===============5921350562448676981==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5921350562448676981==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5921350562448676981==--

