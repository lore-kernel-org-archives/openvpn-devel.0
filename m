Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A17D606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UEkntbil;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VPJz5rjD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hsDJ2aOG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=c7Hb4xkB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KEfIpNjz7IYrFE9Uank8I4ItanJ+b2M/2NR8weutS50=; b=UEkntbilyO7MmlI1EO4lkMw/dz
	vbx8+807KdOKe1OOxt7bgPhHTz1de2KIdtKm+kBGXllnVVvwjGSDnpCLrvCewJkxWH1lVK3cftRa/
	JGFGbCC3GE18ho5ZiXleH32KUvQloABvCuIouZ5UDJiXTd9VhnPHFM6lOm1ZKbCMHFCw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd3id-0000000066k-3Y6F;
	Mon, 14 Dec 2026 10:55:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd3iN-0000000065G-3Zce
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:55:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=v2oQ3RLxwB49JJW+D6zomr9ocRWMzfLzcf6sVjRIIjM=; b=VPJz5rjD66urGGSBdaR+IVwEoW
 5axpCoFmKfM4WSvBbYpW+vLwWK1E/p8P8jRs20XToPe8Jj1B5SCNYE7MHduEi20ww11du2dzv3YHM
 W7Jjw6DgLmpbAIJXwLdD/uiGrhjQtxWYkuu6353RsPQrX3sFMreHmiTu/OSa2vJyzAUg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=v2oQ3RLxwB49JJW+D6zomr9ocRWMzfLzcf6sVjRIIjM=; b=hsDJ2aOGtyjuO1dPmCN7mptBze
 xqmzL/53wa/y3L0ajJbs6ixherwdWrElae5fD2rNdgYgG+V622aTq5oClBP2AkgVdQ6HPYDZ0NlJ4
 wivucWVnrIFXrT8hwo3txUtXcmnFWui3cdbfk6L4+Ho4K3anY3RqCxPoM2so+DZh2taQ=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd3iD-000000000Q2-0OcH for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:55:23 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so25858695e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 02:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797245714; x=1797850514; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=v2oQ3RLxwB49JJW+D6zomr9ocRWMzfLzcf6sVjRIIjM=;
 b=c7Hb4xkBq+m6R9TIVwOp5UAg/neOLusntht40pnyMkxhpKa87kpLz74Blt4sEjftns
 ixp+CDodlSEVh5MDjGiyFVqNUAi09hC/mv1GeYTxZ71e7dOHTR2wdvW9xi5+GG4rD+Cd
 XR9UFZN9mKD93naYDoYNGgpx0OAkwZLS2gvZvlLdwEYb3r19+QknhwfvYjeqQ5bM5YFp
 bz0VI2M1qaSxIzmOYbByeMZzLb4EwQaixZ04zY68Dp+xFFN+ABXmterY6W30FwmsNB+l
 KHsOuqGCEwxfEx/dcbJCwDlDZGyHLNn74MoFSa6SKsO7kTXhDiWDDXngyZJ1ZrENlU6p
 uDcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797245714; x=1797850514;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=v2oQ3RLxwB49JJW+D6zomr9ocRWMzfLzcf6sVjRIIjM=;
 b=vEazccCZtOoL0JGLZkB7HptLvP1Yfe4MY1zCiKV4liN/15Z0GO+/FhSreMZ5m6W+vg
 8HAthsgxQHKAxAtPxK4h1vZd2ft7/VP9A1nR40vALsu6+QXQy22vHBa8qlEEnCNioB0e
 CKrqcNDRAE/9JME2xxlEcei+TpJExk8C6AmeABQg5gOLxEoOFXrIQT/I1Wfb864774pq
 AV36gls6kEs3QoGmqJ3KAcirEQXzDHGkyxeMi/lvZ8x8t+CR7MCeZNzKOCzjHv6UEJiT
 tyfPPLI9hRchTlCV2Ic3Bp6sY3k4APqXzmL7QbshZXj2rUH6v4XI3DmdTccM2lqCMgar
 pvXw==
X-Forwarded-Encrypted: i=1;
 AL+hErEMYEzpjf+7ruoAxILbXchT8iI8t/BRcmX96B0XLl6rz70pBx+fJyKdvuQgpxMsdzX1MhoIJHNFaZa5LBF9@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+qp2Bq/3V0rX1w6sn2Vl6ThDKV4Vtf1HsdsbRLjgl0e0dKxugT
 gqW2YzXY0SneNyIjuC9kJpnbV/+B/30UQpQMIRg2jDSq5fJ2ym6oAr1B4MMzfUYxaC7NLpdgUTs
 zokY4MgnBSBorL7qYpKDIzGF8Lxynd3gUx9PwTv4k9vRfP0l9Ev/NDkLj14ZFOUQbPEiGI1xfoq
 yU9n2kXw==
X-Gm-Gg: AZFdTZczQAY7ftUb+u3Z6p4IDsydvirCGqK9zI7oCCRHRk6nrhwM7krMDoQRKELLCbT
 4ejwpEwIHKoMEY90mQUR8Sj3q+pwEnhtj8VCZ8ybU5Hy8fpjhjfPw1ZnYIwgaCfwqdRQQygUMe8
 1E3UXIctcbEfsZy56MfrtwC1J707A5IwnuEs9VS+M3BLF1LxUHGGTWVR3lDfl/pzhSH/eDArzCf
 RMHJmw1amxO3KHMjoKRtNKYA126FwFhM61ASJu2lDFd+CQeerwyA19PiSiGvzJul82dPqFv7MbL
 yDwQF0KC2JTmwVKCFcC9zhm1r3Q/ZYNL/XSL5mizXP7k5NFReJeUBKaTgoIGE/P5dnyPRkbeRIV
 8zim8HgmYhuDXFSX2J7TW3zcujRESi7JXPrWELbctGCXtjfUqcon2jECwn+fJ9J9gy90Vz2pWkO
 8sA6E+eFkXcdHv42AnEmqz5lvEBzoUDx98WcpaLsY1HHsypBQdAEiT487rLBVFS5+20nPOmUpdM
 fR2igPLgkn4HQLgj2txTnwKC5P6B/hDh0LWaViPcXzdJ9vv3ll7b78nATAngm/yaqXWwUih767+
 pI/WD4QmnqPkSt94IugGEUrs3GDZNhzPn1BjnepCi4m2eCiJBQAuNZ1xqCJ1UZSH2/3BQKmGQze
 6UQ6+kiwgW9vRHLgojsYxplNKEvznCtMXeg1CxglIjc15x7x7+0vtELBYsZ59bWuTo8bAdc+pZR
 bH9RD15sMfZQAxKQqJIvkv7EDi9eMEqXvNTyj/3A==
X-Received: by 2002:a05:600c:858b:b0:4bc:38f2:7015 with SMTP id
 5b1f17b1804b1-4bc38f2711fmr65372655e9.4.1797245714327; 
 Mon, 14 Dec 2026 02:55:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd83bdd7e7sm58637425e9.7.2026.12.14.02.55.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:55:13 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 10:55:12 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I47e133147b8ad74188fb226a8f200e05c0cedbe0
X-Gerrit-Change-Number: 2401
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2401?usp=email>
X-Gerrit-Commit: 09622d8b368b1e25b225c258f2a466bcdc9e8770
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 10:55:12 +0000
In-Reply-To: <gerrit.1796286338000.I47e133147b8ad74188fb226a8f200e05c0cedbe0@gerrit.openvpn.net>
References: <gerrit.1796286338000.I47e133147b8ad74188fb226a8f200e05c0cedbe0@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg2MzM4MDAwLkk0N2UxMzMxNDdiOGFkNzQxODhmYjIyNmE4ZjIwMGUwNWMwY2VkYmUwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <01f31e444811779206f91b56cbac4c41fe5c57bc-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd3iD-000000000Q2-0OcH
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: options: reject
 --hand-window 0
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3051427414050029102=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3051427414050029102==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="NfW812cBhrw="; charset=UTF-8

--NfW812cBhrw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2401?usp=3Demail )

Change=
 subject: options: reject --hand-window 0
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2

(1 comment)

Patc=
hset:

PS1: 
As discussed on signal, we progress this one ("fix crash") and=
 revisit the whole timer thing for master, possibly setting more useful low=
er bounds=2E  Or not=2E  Outside the scope of this one=2E



-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2401?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn=

Gerrit-Branch: master
Gerrit-Change-Id: I47e133147b8ad74188fb226a8f200e05c=
0cedbe0
Gerrit-Change-Number: 2401
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83=
zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ed=
e>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerri=
t-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 14 Dec=
 2026 10:55:12 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--NfW812cBhrw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>P=
atch set 1:<span style=3D"border-radius: 3px; display: inline-block; margin=
: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2401?usp=3Demail">=
View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list=
-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p=
 style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2401?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> </p><p cla=
ss=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">As di=
scussed on signal, we progress this one (&quot;fix crash&quot;) and revisit=
 the whole timer thing for master, possibly setting more useful lower bound=
s=2E  Or not=2E  Outside the scope of this one=2E</p></li></ul></li></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2401?=
usp=3Demail">change 2401</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2401?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I47e133147b8ad74188fb226a8f200e05c0cedbe0 </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2401 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-O=
wner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 10:55:12 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"displ=
ay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--NfW812cBhrw=--


--===============3051427414050029102==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3051427414050029102==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3051427414050029102==--

