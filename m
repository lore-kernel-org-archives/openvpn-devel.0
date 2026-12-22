Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073EF606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Lle4dkT2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OIp4vPUK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RWW6aaln;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PKdNOick
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ABrCFv66GnQswG5Mje/jFFikJdUU6+FiAus2AE37Bqc=; b=Lle4dkT2mLR6Sk/5YeAX9GcYlD
	Nj4Fg90+u2DgDn+9i69IlKl11IypcGXrOTwOa5M2HZVTe1AEDNdKkQTa08f8PEHTWahkHwhe+m91v
	TP6iot0pZlZE1tOqa3KOfbtzG9KTdLjFAeYe/zhumFCQK+UGlN4TGaP4Okjih4p6zkDk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfz96-000000002jL-3TVZ;
	Tue, 22 Dec 2026 12:39:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfz95-000000002jD-07es
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:39:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qXsNwphTvNJoroFKScAk8suEfc8RlF5/ap6C5YFt+fY=; b=OIp4vPUKv1e9QkR2MB439WgyoA
 eTEwI8wMEMPFpgywukQ3VShGLTCmf/NAKaLRPk/79gnsTOKapHNR+S4vPRjXa0rUaXyr3rU3CaW7G
 krz1jCWCUJafbcVktfz65K4Kpe7qjg0up6MXR0zXtEvnrGYZpni+gDiMIxWujsm/e5bU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qXsNwphTvNJoroFKScAk8suEfc8RlF5/ap6C5YFt+fY=; b=RWW6aalnSS4+ZXYUDqL3jV0pvW
 SaBybgTa3V8JhpgD9WfI5abZCNXA3AGOHJNGwK4k4C46ovpnl6emO5SmQXJ6t94qX3fQjUeG8L25w
 GMyvd15BOE856Ysb7bucDZat0YZC0euOYWtNNhaNRTfsDSHbcZQJdQlKfmmOanreS42A=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfz92-000000000dJ-13jp for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:39:10 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ecce8cff9aso474718f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 04:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797943142; x=1798547942; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qXsNwphTvNJoroFKScAk8suEfc8RlF5/ap6C5YFt+fY=;
 b=PKdNOickJXpRxGdqPKtmuB2WCI8U7EPRJSitddijoTjDmU336flgUe6PFr9ZxRUe4j
 ymcdUVO1emGqoIXfN+rEzh1MwnVaPc5Ovfnyfwc6X2NKcVYg3IEMYmsP60N9cJqq93gG
 XZmwliw/f9ltl7lUqE6hKrZC7sdoxjCTa1ypv0Uat+4kbiIXDz+whRZLGvzhlLr8+2u2
 eI9pKCkCJsmu22Nlz7aqm6XIV+6VRfqxXoLMsoCfYWKivAU9Mm5bYWB6IezkpoTrsgL1
 kJ0h73naIVNstD6LpO/Z779OMShYSQ43gxD8U41DILMJFsuJO+GEnB//+08fi1Av2dpx
 /wXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797943142; x=1798547942;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qXsNwphTvNJoroFKScAk8suEfc8RlF5/ap6C5YFt+fY=;
 b=x3basuXVoyW22DpgBE+YERdl6bjHZdAaBCVIbGFbRCau3Yef6y3JORtUkvWJc0ncBw
 44ZSuYcylSNddXqEYEbH+/B/hM+DePr+xyLjBXwhzvlAf/fo2WZK426sruHJQE0qeCPb
 r0au/FvMfk8e4k2TqBMf4Fx3hXg/2N9hrDXacCiKr4eWFMn0iJrgfVGgLyYKBg68Kfeb
 NRLCW0aYJDgWDvoP02bBOmO5sC4GHK/OlVUjRi2COsa0+PtbdxZkY4gpzzeCikaAHTLN
 FCZktQwErlBDKWtAkdyUFqmpmEFFwMk1IVL7FAMY2ymlDYaejyZytPhLIAb43jWNm3us
 okqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG+fhKwC8ihul7FZw/kFQvInDJ35bwNKxY2Vdk+DgnpZygJfY9BYL61Izi8TA5YvXwD7FqFasGibMy0klrw@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHHbV+KZvfneJi9TRgc9gTSbx6BKMhKiT6W3x2YqqYDxLztuy0k
 BzGZN5ZNV3gABPC4SSoo4dUqns/v3VADjuFoofmOWNmwMBfy9RmSKsicJewviyexzTxMnnmOp8B
 H4nZVKZVEqifqtJpfMdZHIX7WYBCgG34h9i/rH/ex6Y9NmOKm978pY8jRxJq6I3+Uxg4Xr3x9Y2
 5eCrFKkQ==
X-Gm-Gg: AZFdTZc6hFKJKOFo2xkRYu5UCNTWFGdMFdsPFWjvZ0lvrJc7OpaRPw8sgFjBqysiiTO
 lk6a7WP3DbxBIcecGBl2fOdD4VbbGgey6cMp9/Xv/E/JoUH434lByVd04kQBTTBiWJm0jMWG91c
 9TGoRgqjBloNdpuAFYQLHCri+bTpoPBuOQFnplQe53TGmcs4wNl7w1JQClP37MK3ML1Jo4UwQCc
 Lb0a4qbaHs2LEZ1gUtZFpplZu4196P+auN6bdus2JqZy96mILIeioagAZ8yr/nwqc6o8are3OLL
 QvbWb5cl9xFXQ/9e5gfzyrg7bfjlgO1uyyNCz/eCEmJhThPDUdBx5ZFcbkAmYs+q2CZkhmLa/D6
 L+S3GDPlsUMzr4OXCLM2XoioV+4WYBL+g9rz1sBV2Q5zbwM2f3wQFDqEJQeUEKz7eCexC0P+fM6
 rLPl1Ag+Rki8lr/wkrCYRMszBaITcPd2ys7CCDK1f7j14tehlUFmUQyZqhlJTQccQYjN+2wbknE
 dR/uyk8RaqY1KeWfd9jTi/pUtSlbtvk0lrQFOcDvDftk2ZPLjW7N7E4Esjcvc+Bh5sQp1oAS9Js
 plrxRZIqZtkM20KyuaoqzJ5Ydui0WdaE4uhPy6yvjHGdhfrt2Y5VfGOpm0OdGOQRcfsJd39ab5k
 KBR7/JnF/omHwYtVrrCg9k/K3/F+zm6NHpXRnuaSwLwVvxz8bkQfBQo0noD5lMDm4aIZMiw1eSA
 7i/DQin0CU1stFk//b5i2m+lZHSNqcgOsi++qNDA==
X-Received: by 2002:a05:6000:268a:b0:4e2:157d:9ec with SMTP id
 ffacd0b85a97d-4f00e1d513dmr3547078f8f.43.1797943141350; 
 Tue, 22 Dec 2026 04:39:01 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef510accc5sm23800685f8f.59.2026.12.22.04.39.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:39:01 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 12:39:00 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87
X-Gerrit-Change-Number: 2457
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2457?usp=email>
X-Gerrit-Commit: 75b439aa1d8391e767c705a1f915220fc79523c3
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 12:39:00 +0000
In-Reply-To: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
References: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLkk5ZmQ5ODIwMDQzMGQ1ZjNhYjAwNmE1MWQzODcwNGE0MTkxOTgzZDg3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <80ab37163eaa19672a1393c3d6c52f45ce4a4393-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfz92-000000000dJ-13jp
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
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5044256585335278559=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5044256585335278559==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="gbjF6zII44U="; charset=UTF-8

--gbjF6zII44U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Frank Lichtenheld ha=
s posted comments on this change by Frank Lichtenheld=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail )

Change subject: pool: Fix =
sign conversion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E


Patch Set 1: Code-Review-2

(1 comment)

File src/openvpn/po=
ol=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457/comment/bd8e736a_1=
1a5c275?usp=3Demail :
PS1, Line 377:     if (diff >=3D pool->size)
This cha=
nges the behavior=2E Previously in case of IFCONFIG_POOL_30NET it tested `(=
diff >> 2) >=3D pool->size` which is obviously true much less often=2E



-=
- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Dema=
il
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I9fd98200430d5f3ab0=
06a51d38704a4191983d87
Gerrit-Change-Number: 2457
Gerrit-PatchSet: 1
Gerrit=
-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <fra=
nk@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ed=
e>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerri=
t-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date:=
 Tue, 22 Dec 2026 12:39:00 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels:=
 Yes

--gbjF6zII44U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld has posted =
comments on this change by Frank Lichtenheld=2E</p><p>Patch set 1:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #ffd4d4;">Code-Review -2</span></p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail">View Change</a></p><=
p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"ma=
rgin: 0; padding: 0;"><p>File src/openvpn/pool=2Ec:</p><ul style=3D"list-st=
yle: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p st=
yle=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2457/comment/bd8e736a_11a5c275?usp=3Demail">Patch Set #1, Line 377:<=
/a> <code style=3D"font-family:monospace,monospace">    if (diff &gt;=3D po=
ol-&gt;size)</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; =
word-wrap: break-word;">This changes the behavior=2E Previously in case of =
IFCONFIG_POOL_30NET it tested `(diff &gt;&gt; 2) &gt;=3D pool-&gt;size` whi=
ch is obviously true much less often=2E</p></li></ul></li></ul><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demai=
l">change 2457</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2457?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87 </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 2457 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Fran=
k Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;fra=
nk@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2En=
et&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Comment-Date: Tue, 22 Dec 2026 12:39:00 +0000 </div>
<div style=3D"displa=
y:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit=
-Has-Labels: Yes </div>

</body></html>
--gbjF6zII44U=--


--===============5044256585335278559==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5044256585335278559==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5044256585335278559==--

