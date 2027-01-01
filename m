Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86803606A31F
	for <openvpn-devel@archiver.kernel.org>; Fri,  1 Jan 2027 16:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VtvB04Nb;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Fd17ErYB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BVYneFqE;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=X+A6netO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+OhPEM3hlfu6XXx2ICPqtSN/zgL5xiOwsBGuWNhMNfw=; b=VtvB04NbuHZloaOX9Eg8TCYPEe
	hwqEIS/GTuLyG9KOSxxiMIHFxuWYAFwbOj7/B0MryXk2YJ+nimuQB/zvmbpNllbVEvtQB1EaT+UcY
	28VYK1/D8xr3nkYZ88lSaykfUtMt5o6lgAi17ag003C2nrD1J6iK+Y7cVR30xCzCk9jQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjfyG-000000004qV-0Uax;
	Fri, 01 Jan 2027 16:59:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjfyE-000000004qP-1Sfx
 for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 16:59:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mcAtcIpPy69VgwplLXODymWqORLqrACWcQi3H9CljTg=; b=Fd17ErYBysEWDgDhGZ/NtZRkHL
 gLaejK7ZGYbdaaB6NmM61HoZQhnA17l4Uj8ydjffZ3gSf596DV536g/XJbR+4BwBcAI+QS23KnPi9
 4KnOqBLFRNydPLg+wQrDQY2gC9ngHXOvEu51rB4xYd4AElFhe3+0y+fJ6F2Rg1Sb+sjI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mcAtcIpPy69VgwplLXODymWqORLqrACWcQi3H9CljTg=; b=BVYneFqEWgX1wliQKVjPY7SGi8
 b5f5Fyu6wTDMXagbF+ehpyc0YknwOKUm/GBjD/cM52JzOKg5VEIteL7n9jjhLDfpwbdxjqG35KP84
 fW/rx77rr0sgW9yKC4/hIHSvHLU0JIVz4yVwNveXT0pTM2ho3VV9+OXMnuVv0I7LPGn4=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjfyC-000000001e0-47ev for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 16:59:14 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so79376895e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 08:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798822746; x=1799427546; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mcAtcIpPy69VgwplLXODymWqORLqrACWcQi3H9CljTg=;
 b=X+A6netOJ1APCb0yZi3LbGhYxK8YBq5TfrQYiZZE2ln/7x0NHrjCNLzEwQN2XXqZzd
 i6ZM62gdjPwko+/fdH7O7WDj98mQCwm3pb8B6elBZpKlf9Dnhj5kxWBK0iC3lVvCl6ZG
 asqGSaI8Xt/mHdBfx7HQ3b7F2ZItbrvXzJC6ZkNR1PkIDVoQxa69/EfJlQIrEcZpn4dL
 wMGc/m4k01aLJNMJFhrFIAlPZE3dc1jsGqTvFTQs8S6ldsJutbTCRLLDcOHgnr/th/Wn
 aXkgw7K0x23d7w/oD4DUTEAr0rqXBooKuHTyh526UPZRD8vwd9qwvgixiKzgU6/FRSG3
 8Q6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798822746; x=1799427546;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mcAtcIpPy69VgwplLXODymWqORLqrACWcQi3H9CljTg=;
 b=nzGLVS0m8yTEuMTI+IMu/9W0IYPGVoAe/vh9dq/hepuhcSe3wOeUucidYuzIt7rgLq
 XBKPtWhIH+9FNWRSewGq4x6LqepgR7q2qGXbIEXz9oDd4Ake7hU8O8EEZudc7GSsYMcu
 0giB0abuGhtr4fQwfK3vZ2SIbTdUC25cM5cSsf9vpkZN9j3ZKNt+QWGNpfYDzx3qy7/X
 RZgcLgIZtD4TJsga77u7fnf+MqQosZS5XnmrUxZa9BbeFRreG0P+cQ1k/mMFwEWIYxuk
 1uEyYtK/bvCpiiq1K805zOKMnBs7gU0gZB5p0UB41iyylbIp9iFyyfWR/b/nNhIWALGP
 5/zg==
X-Forwarded-Encrypted: i=1;
 AL+hErHlpVJtp8J3t6elIciwRWc6TxXPiHA5La4XBpf4o8T6bXzgxUq6gd/zcIJVu6HLLQc4msE0r/wtfoHJ2ZkS@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEbHZExRsDy1Co+tb5fWTgSR0JhFzGS+sXRYoDof8JzgSRJy9HS
 ClSE5/24flfobVDENm89ZvvGTSei9HbJEhU8/S2XO0T7z76JZhCcefjFGuOs6uwZIPXqeHSHXs1
 abOSik88j8TtM3qHau2VUY0cBSb4q87owOTGLMYHTkKg2Yr3Q4bc/1Rb5nu/IEQtwVBKy
X-Gm-Gg: AZFdTZdl1XXVk+W7ImwWkAUky1oursBlltkUc+M2RVK1czgad+AUhaLYBBDUeALRjzS
 wKmwydXev4GXVOWL8BKeBLdYk7nRPdGYzUJke7SAZE08AW4Kv8WbfWGjXS7g7JgTRo9ivijP6my
 200Tqe63MXj49MOuFXIdSE9l8XUyh3TSrcLVqFbEO3NPkVhRZ3A2hhETaHPBQW2Rgu99VUxOAe/
 kCfx/79r7gGE+86jh8pPWd7rJb92YknN3WezbrtpN6fx/48xNonF6dbYvTMRoOwqF+U0I4eNcID
 lOxJGc7ldwAu603YfSwW11AiylJ+Cmf9vuSPvB8ouSBJyoxJvZGde868wN1L8byvdCH1ABW/3K5
 f2AaiKdZZmov2aTCk9WhAXtRDr1bvDQk2Jl1/wgHAxtDjwyJ0ZFi8t2ISkLhpiK6XjK2YocF+vv
 nakXs9qUU1FKsMlE0DUjIZv+k1cf9gDM5Y50lIxyG1RLBUwUztV0d8WWrm3s66iUwu5sv/6GuhZ
 tpAiSLbT61vGbrZ2a+6psmFdHOENIO6QE5UmsKn+PddhG0DaQrSBxoXd5MN8mPIhZahMIDDjMrI
 q4GfnFJtwk0CMDHtjmwRhWbhgeu9JSRwNxVtBntGl5VwvULZOrZq+YzT0BqWix0ISExniWFmmzb
 R4MZYDgM+QK+toK2C5rysDckpz/iosJ8maV4l6jrGTflOvEeME2mp1Ap3G8jG4rKtVYFsBDv+F5
 pMdXySII3IuguJ/b4qmf0mPUMW46oO/4b+v5fu8iRRgme5vW09dapCOfxVxg==
X-Received: by 2002:a05:600c:4ecd:b0:4bb:5c92:ce22 with SMTP id
 5b1f17b1804b1-4bdcf8b9332mr564363555e9.8.1798822746205; 
 Fri, 01 Jan 2027 08:59:06 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f8c51sm1056785265e9.6.2027.01.01.08.59.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 08:59:05 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 1 Jan 2027 16:59:05 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: If7c43f55a8eafceacbad79e7b073b30624a46afe
X-Gerrit-Change-Number: 2523
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2523?usp=email>
X-Gerrit-Commit: 276fc029f96ad317c2330c6c331249afbc154477
X-Gerrit-Comment-Date: Fri, 1 Jan 2027 16:59:05 +0000
In-Reply-To: <gerrit.1798810322000.If7c43f55a8eafceacbad79e7b073b30624a46afe@gerrit.openvpn.net>
References: <gerrit.1798810322000.If7c43f55a8eafceacbad79e7b073b30624a46afe@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4ODEwMzIyMDAwLklmN2M0M2Y1NWE4ZWFmY2VhY2JhZDc5ZTdiMDczYjMwNjI0YTQ2YWZlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4477cba599c27a9a4234d39347de88ad295e418a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjfyC-000000001e0-47ev
Subject: [Openvpn-devel] [M] Change in openvpn[master]: buffer: keep
 gc_malloc() and gc_realloc() within ALLOC_SIZE_MAX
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
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3017198330292259690=="
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3017198330292259690==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="3wu/lGfFQSo="; charset=UTF-8

--3wu/lGfFQSo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Gert Doe=
ring has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2523?usp=3Demail )

Change subject: buffer: ke=
ep gc_malloc() and gc_realloc() within ALLOC_SIZE_MAX
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review-1

(1 co=
mment)

Patchset:

PS1: 
Is this actually relevant, as in "are there any ca=
lls that could theoretically try to allocate so much memory"?  We're talkin=
g "close to 4 Gbytes", which would be the actual bug=2E



-- 
To view, vis=
it https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2523?usp=3Demail
To unsubscri=
be, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
G=
errit-Branch: master
Gerrit-Change-Id: If7c43f55a8eafceacbad79e7b073b30624a=
46afe
Gerrit-Change-Number: 2523
Gerrit-PatchSet: 1
Gerrit-Owner: Hansaem W=
i <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC:=
 openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: =
Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri, 01 Jan 2027 16:59:05 +0000
Ger=
rit-HasComments: Yes
Gerrit-Has-Labels: Yes

--3wu/lGfFQSo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Gert Doering has =
posted comments on this change by Hansaem Wi=2E</p><p>Patch set 1:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2523?usp=3Demail">View Change</a></p><=
p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"ma=
rgin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bot=
tom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2523?tab=
=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> </p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Is this actually releva=
nt, as in &quot;are there any calls that could theoretically try to allocat=
e so much memory&quot;?  We&#39;re talking &quot;close to 4 Gbytes&quot;, w=
hich would be the actual bug=2E</p></li></ul></li></ul><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2523?usp=3Demail">chang=
e 2523</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2523?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: If7c43f55a8eafceacbad79e7b073b30624a46afe </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2523 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi=
 &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ed=
e&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;open=
vpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none">=
 Gerrit-Attention: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Fri, 01=
 Jan 2027 16:59:05 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComm=
ents: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>=


</body></html>
--3wu/lGfFQSo=--


--===============3017198330292259690==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3017198330292259690==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3017198330292259690==--

