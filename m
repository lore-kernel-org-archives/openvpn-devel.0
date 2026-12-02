Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EB0606A329
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IMpVKygh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Pbzkr6NH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iqgjthFn;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dGlaijBq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oS8+vzggHJIPqICm/hzDMUdttSKtDuyq3QmhrWy6ohE=; b=IMpVKygh7f9LQ0RItX048nc754
	zwXvYBgFENHQofjOD90ubiPs1liCLSXRKU7rnjg1KDlS7DhqUpr1+Q2RUJ/ol4sST2RqgYySIekb5
	nQXcLcWhEtVFzMMgHTke4NE7a9d3n4xBcvnBWCuJ7VUxZGcADaFNjuHHoQVG7zrZaMjk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYjpj-00000000763-2ArL;
	Wed, 02 Dec 2026 12:53:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYjpi-0000000075w-0qIj
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 12:53:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5mmchAEaMD8wTRZEVfE/LkEbyBhhPJ4OeWdhsr+tmVg=; b=Pbzkr6NHLsnHHqUeQ3sfTFMtmD
 r/9Hk9bdd/yARXTeUQlq/AuLyhrNn1vF03RTbnajveXap41Z9eMIf1gV4oYJ1Cp8TYur7QSy5EEkr
 LTVYiHTUvCXojFtEfUxZB9GXKV6+W4sF691i7TGiNCEs8I1+yr6Tm1rPNzsvpjBBDaCc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5mmchAEaMD8wTRZEVfE/LkEbyBhhPJ4OeWdhsr+tmVg=; b=iqgjthFnqfGH87+H2rFzC4VOKi
 pd5v1r4rR5xFwM+OC9hMkcjLge0qLTnyIxN1tAtdKT0YlPMus61fiFfVLJUAvZ6pubgXI34nMWZU0
 TFBKMThs7dkb7pjzJd3pOGPoQR1Ym2M1IylzRb5DJO2TM+pqwaxTfR0a3/qo97uEP84Y=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYjpf-000000001zj-0fMu for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 12:53:14 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso10084870f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 04:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796215984; x=1796820784; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5mmchAEaMD8wTRZEVfE/LkEbyBhhPJ4OeWdhsr+tmVg=;
 b=dGlaijBqL6S5j5ytuz3axBlrWeY9rJfsd9qb8v4CRXhIb3HVE9yCD4dhVPo8TZ4ivi
 YvlrXHs8IIskV3lzkWOsW/a2DX8orQjwAJPPmSrT90THGa0gMBC3yQdQKIJXxCakMDT0
 EAImF3ggIFOZYSMMtHcWwhIGqGUHgPFuL1XAQl+Otxnz4+V8KdtGs7OhXRTzkGlNTUqm
 1tAa+fTlun1+nFiXAfb3Gs0pNjc9UGPXFfqj05x5Wy7Vdk1vOOZrZ1k/Kd0EuC94CT40
 zdjdezG532pgOqJd7dKZqYwHyqzPrQblYho7t/iB9nRLHRtkCRcKzq9kA3uIlL1T9Nwl
 sUeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796215984; x=1796820784;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5mmchAEaMD8wTRZEVfE/LkEbyBhhPJ4OeWdhsr+tmVg=;
 b=UE7a6haHmHqQVJlDfCGGdDG7JHp8Hd3SyMbrlPPCEi0opqKxOSBJ9VxkCbPhEi4THP
 HQnfJHWhKOwBIXAd6F5SUQKueMqIlj4GATYt0pQN2NSNx4xtVgr+79Fis1AXwEHpVzik
 ZugGO1pYmrA4HIsgaw6NGCirVaqhkpd77P19XgdDkkJXUGFQr2KHnKAiDSemRGkO/mMS
 PjwzIH9xlUJ1imuOteMMW+6110y7zo8NYeN2MJbnvqtxSYxVOLLSsoV2DIadBLklmuZ2
 /rXut8a7gmEtK91iJH5t/ANoAWkzgCSt3xCYxxtsVe//jf8+sAXyNI2lSP0VJElV5Qk0
 +DvA==
X-Forwarded-Encrypted: i=1;
 AL+hErHEObok/kF8EhDgoNhLyp2/5GK0Nb17wC0B2ytTTWWBwYpAWY9Vy8oQOqqAOSXrCJvyvUMQiH0XtKBqnoDj@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8ZZEiA4dEHoweEXC3TY5Yb6oINRe8ldaHFmkd07WOEPp9BZzvS
 Xzl80r8oCXTlsm/Kgvttba6m1PD50C/4v9zwFujS3tr19NEIt9ZI3vvmk1px2zmqd6UigXTkw+f
 VK++RNc2N4bSeRahGwdN44Z6iTebXo7GuLpGKkq9G5LC4ZqIDJTIY221TTI7YJU136zLPzFNjzN
 gu05JE2g==
X-Gm-Gg: AZFdTZe6+aszwOSYgkdHji9t2Nk3AHwFuacSL3VxQDT1GZMdNSegjLwaXEN/klpss4O
 nYfabOQ96QtLyj2oMD4f/iMfaJA2MhSaXHdiIWDUj9Cm+h4FJwTO7KvLDYtE/apOpme2eOm3ZKd
 wSPm/5BrEP75ZRmwf3DjbKvPIXA0m3pMNFrl9fF5JpJv03MMotu3nJ8iivmor5lD9gMhfqN/P+s
 x/h3jHCA8fjHroCnzi4PIcxsLpArNRTcp73CMOXhe765j54dIoA8uJ7nHEvs+rzdV/8w3QvDtRR
 vbQ8cX1AzfXsPHkCH1Bkod1M1tUrfgug0W84Uk5TLvDjRXScgMX1ICLTHmsndGSQv3Bt6MD2S59
 NyF2g+fbo+YUBMfGLd8iBvSJikJNWro8kODY26LZpgROcsKYk9RVzjAp0L7tUodNQIksl9ph/XH
 tehx36Mqpi0f5WcsFI31CAbzFaBwu5r3AMnOCwwl15+7rojKIbg2LcB+dlnL0A6blLkuoWXHlcG
 X8oqPe0yXDFaQbqHVrUTBHZ2Q33kezV2LbxR7JyWs1M6daNf/VY1Owl/MwZefQR0Ak/hQUEGQZd
 EPRk6ydmh0S1jIGDMJmWRTP2NCoEJgQ8/yQTzfDX3bM7BnMLRjhas2ZThi8GS5tIeg3RWziH44Z
 A6L///yihSGuV5xMKcFYhjq9fgSfr1+pxqz61656lGW2wIuASa3lu7UTkgLKClbyQzlX/zMeN50
 Ep/daH/AjsHJQnjw==
X-Received: by 2002:adf:e744:0:b0:4aa:2afc:e63c with SMTP id
 ffacd0b85a97d-4abb400a6bbmr63822120f8f.38.1796215983897; 
 Wed, 02 Dec 2026 04:53:03 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2c8csm78258706f8f.2.2026.12.02.04.53.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 04:53:03 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 12:53:02 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 27
X-Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
X-Gerrit-Change-Number: 1742
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1742?usp=email>
X-Gerrit-Commit: 23ccdfa593bb7c0810c842f8d4387c664a1fd49b
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 12:53:02 +0000
In-Reply-To: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
References: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklhZmE5ZWZjMWMxNTY5NzRhZDlmNTc1MmU5ZGU4MTBhOGMyZjY4YzMwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <968d99c1131ce2a7cc5bf13d5fd58d3b94cbacf9-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYjpf-000000001zj-0fMu
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add probe
 request lookup and the probe-reply decision
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 ralf@mandelbit.com, frank@lichtenheld.com, lstipakov@gmail.com
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3054496951616510928=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3054496951616510928==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="GowY+JVnhNU="; charset=UTF-8

--GowY+JVnhNU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Frank Lichtenheld, Ralf Lici=2E

Arne=
 Schwabe has posted comments on this change by Lev Stipakov=2E ( https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail )

Change subject: probe:=
 Add probe request lookup and the probe-reply decision
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 27: -Code-Review


-=
- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Dema=
il
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iafa9efc1c156974ad9=
f5752e9de810a8c2f68c30
Gerrit-Change-Number: 1742
Gerrit-PatchSet: 27
Gerri=
t-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lic=
htenheld=2Ecom>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC=
: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention:=
 Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Frank Lichtenheld <fran=
k@lichtenheld=2Ecom>
Gerrit-Comment-Date: Wed, 02 Dec 2026 12:53:02 +0000
G=
errit-HasComments: No
Gerrit-Has-Labels: Yes

--GowY+JVnhNU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Frank Lichtenheld, Ralf Lici=2E </p>
<p>Arne Schwabe =
has posted comments on this change by Lev Stipakov=2E</p><p>Patch set 27:<s=
pan style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padd=
ing: 4px;background-color: #ddd;">-Code-Review</span></p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail">View Change</a></p=
><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail">change 174=
2</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia=
fa9efc1c156974ad9f5752e9de810a8c2f68c30 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 1742 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 27 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt=
;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ra=
lf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openv=
pn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &l=
t;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Co=
mment-Date: Wed, 02 Dec 2026 12:53:02 +0000 </div>
<div style=3D"display:no=
ne"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-=
Labels: Yes </div>

</body></html>
--GowY+JVnhNU=--


--===============3054496951616510928==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3054496951616510928==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3054496951616510928==--

