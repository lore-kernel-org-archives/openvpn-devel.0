Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F0B606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PMuA5d89;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VPUao/AT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XvgUXzTm;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=V9kErTgM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PA/PVZvU36dVvgIysOKLhCZtF2baJwe/5zzO62RHTCo=; b=PMuA5d89BJ4al+I6wp0O/1dGGZ
	yl8uQw9v2yLDfi8uFb65DISOuDG3ABRLtoXaxjmCnnNkBJ7OHCMDsjBLLjaQBW2DkjIxML9pOIeLN
	hN5IprwOPAAstvETifGY4r9YFcexyXDt0B7lKvLBti46FqHASxDCCRIXqvxp5qMLGgcM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdZrK-000000007IH-3Zwj;
	Tue, 15 Dec 2026 21:14:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdZrJ-000000007IA-0I9Y
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 21:14:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sz0q1yTAg2gHQ+c4Fg6PZrCH/dGKzEERop7ljrbysD0=; b=VPUao/ATxPsbWJSrCkFqSDwCsU
 O15fUpd1KIg7V5HSRWMl/rOP9U40lKMGhcJ+WdAzobhbTa1vydIr29mpVCorz4PJCSFgfcXNmi/lm
 vjhOQzwx6yLk0v4Jj6jE1CFZuP2+/7V1ePRCG4psxvOv/AlXpOdcrZf1ybrexxw6/+Qw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sz0q1yTAg2gHQ+c4Fg6PZrCH/dGKzEERop7ljrbysD0=; b=XvgUXzTmriPLnrF5HaH+CMNJ2r
 M37iT1YY295CuSBvsd2QUNiTkYMKv1jeZPFTmw+wn8AfemWvqeYTv/FV8Mmu2Nk4t2dnDtQP7zNO5
 ZKvZ0nIvCFgUCbt0iCxM9EfwBCpAq9SDHtqIYaBjY50diEgJhVgY8povnLxaUajZkuvM=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdZrI-000000006aZ-1pZC for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 21:14:53 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so1133949f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 13:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797369286; x=1797974086; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=sz0q1yTAg2gHQ+c4Fg6PZrCH/dGKzEERop7ljrbysD0=;
 b=V9kErTgMz6Mbldp7LWHRKA89VQCFGViV1M9u9M3oBSdrUGxNHgCpiLL5onlDTaYFj+
 EKzYGppxmHudcDMNjrUMIaYTQFm2PUswZwdI8KMnL/vVyxqnKPxXKKxWLfxiYOg26UCf
 uY7aww1Zui1t3BeQd7X9UNPvGVuLUybda8ZD5Ayl02Yo6cRNiouen8oSR5wQlw04t+C7
 HdgP2gvMPBw6IrJukqW9r4KCPvfMkl1PPN5P70zsjDYjFzqOl8JE9af3xUaAZmxz3tdJ
 /PpZVSGcKabX8k38/NNor83HLEIphNAIea4Cs9GqNJrtjJKic+9K585aHFfGikBhdxMq
 A0Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797369286; x=1797974086;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=sz0q1yTAg2gHQ+c4Fg6PZrCH/dGKzEERop7ljrbysD0=;
 b=DBNw81ZOIvv7/y5n9GWw90Ym6Gw80y8LareEjb46H/AvLq9IaUyTC7U6ryiam+D8I+
 QGXl4mRMt/VUh/mFycYJ1bJYDrn1+49Nneu8bKiT85Bze5bRpEtFHDzCLChI3huutfzK
 CoIKNGjRsC41iwegND3qf3UJFosZkkgfuHvxZVHKipQGGcC0sFcJb7slnyCil/KaoFpE
 IYizpiA69F9bZd03U8P7+Sk3ya/gHalG0qiu6y3/SBbGE/n9K0AZCn3t4oeTM7oGV20p
 nQw/0UL0fGO/NJ3EcxbjhzPn4KxMBNS+qkBX1NlXmgiaJP/SSODVzHTRqKGU6GRydMYf
 kecA==
X-Forwarded-Encrypted: i=1;
 AL+hErHPgRa+1uxwGDEwfDNnEY2d3XWZeMoELuVTRxSwlLY/sv4L+mzaeyyHAaSxcTECJuSLuKYUTr3rP2cvoSr3@lists.sourceforge.net
X-Gm-Message-State: AB4q+uH2ds297v8eY+O+K7o5FyDz9baLntTPt64y1twp1y69GqDPbDtj
 QXexAiStFPelmEfu2eh1onwEI5vZCk0gEoBaXJugeVesq3v7J1D8IR1r7Lmn1v/r2Sc/2+f7atS
 uF9r9Kum8JL3UTCo2J6/U6jsASVmxSZLekbH2DD+kqk2Al5DgBf7flB8fiOClWkvSaFHA
X-Gm-Gg: AZFdTZcj7JeeCiResNujL7gclXSaLjA/Ew9u7KADqQAwGmh+5PAnUIQw6KjWgE9BZyp
 jv+ecJr1trTeNIGxt7/JtSc36oV3N64QUQkYztN9ByM8bP8jNwuitndg32/WayAaa+tlf0JtiY7
 wRYJyeEiYUe7pl7y/z7qLAlokmA2Gq06ZJbc7jM3nBEzRiYOv9T6afNq+WSvvdkpJoGwDvjd9j7
 HFDZRIz3Dg9Bvyk4uGDnj+wAZBA3br0JDAHcjlDUKpkZLO3J4NmK3zCgyX4K+jZkalIn7Ynr3PJ
 nLLWBoq6n2D6p5k0tw7PsgwQeOnjuLKHs1pzZf4pefSRTLhdllbq5BGnCBlr+GcrSuoa8AUjDIh
 9dmfPAOTgnsU8Bh2T/dxOFiWWlVjN7F/XWkjL+XD3sE/BbsujkLjhZPaXApqrT9HSg5SUHyKR0P
 71CbnSx5CuOX67N9wLauAJAx1vuZ0d7iva7M6nQGNN1WweDV15gUCDEtX98GBbuvfrP74saD3+6
 XNbxCE533uUfbrn9bqamLS/U61PZ9TCFKiwPZGrvksbNShFHZb0CDJOnP255hdy7n0DvY/4b19W
 keHRCidOpXTPzAFsClSVuZC4RlmYXPyOddLIPhdsOJbJD4ibpcIMmd8BAtLuZz/Vkq+A9w17V2u
 zCKntPGVm9C1lD/myYBaAHug0Vsdjaq+ipIv/vhkvoCxQ6jAAUJipDDLM71V/sPRhcTXhIPStdK
 iSh+r8IqIFwtSRsJgEAvVp8YcVhBFxKQzRjTRDfw==
X-Received: by 2002:a5d:5f52:0:b0:4e1:a75e:1fa8 with SMTP id
 ffacd0b85a97d-4ea7d7a97a5mr232778f8f.0.1797369285546; 
 Tue, 15 Dec 2026 13:14:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5848b205sm963197f8f.1.2026.12.15.13.14.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 13:14:45 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 21:14:44 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I166f7a97f21b7e6265957ce03bfc78b6fa4e51e3
X-Gerrit-Change-Number: 2438
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2438?usp=email>
X-Gerrit-Commit: 4d6072eaeaab6d0679ced5a05d6d999fcdeff8e5
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 21:14:44 +0000
In-Reply-To: <gerrit.1797367863000.I166f7a97f21b7e6265957ce03bfc78b6fa4e51e3@gerrit.openvpn.net>
References: <gerrit.1797367863000.I166f7a97f21b7e6265957ce03bfc78b6fa4e51e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzY3ODYzMDAwLkkxNjZmN2E5N2YyMWI3ZTYyNjU5NTdjZTAzYmZjNzhiNmZhNGU1MWUzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6688b430f75a0f8982db74cfb031cd187a619bf1-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xdZrI-000000006aZ-1pZC
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: remove
 every pulled dhcp-option from the script env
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8640292432685862959=="
X-Spam-Status: No, score=-3.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8640292432685862959==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="r8Ar/3HtUG0="; charset=UTF-8

--r8Ar/3HtUG0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Frank Lichtenheld ha=
s posted comments on this change by Frank Lichtenheld=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2438?usp=3Demail )

Change subject: options: r=
emove every pulled dhcp-option from the script env
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+1

(1 comme=
nt)

Patchset:

PS1: 
Code looks okay to me but maybe it would be a good id=
ea to add a unit test?



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2438?usp=3Demail
To unsubscribe, or for help writing mail filt=
ers, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mess=
ageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: I166f7a97f21b7e6265957ce03bfc78b6fa4e51e3
Gerrit-Change-Number: 2438
=
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom=
>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewe=
r: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@l=
ists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>
Gerrit-Comment-Date: Tue, 15 Dec 2026 21:14:44 +0000
Gerrit-HasC=
omments: Yes
Gerrit-Has-Labels: Yes

--r8Ar/3HtUG0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld has posted =
comments on this change by Frank Lichtenheld=2E</p><p>Patch set 1:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #d4ffd4;">Code-Review +1</span></p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2438?usp=3Demail">View Change</a></p><=
p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"ma=
rgin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bot=
tom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2438?tab=
=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> </p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Code looks okay to me b=
ut maybe it would be a good idea to add a unit test?</p></li></ul></li></ul=
><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
38?usp=3Demail">change 2438</a>=2E To unsubscribe, or for help writing mail=
 filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Emai=
lMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eor=
g/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2438?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Cha=
nge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: commen=
t </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div s=
tyle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:n=
one"> Gerrit-Change-Id: I166f7a97f21b7e6265957ce03bfc78b6fa4e51e3 </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Number: 2438 </div>
<div style=3D"=
display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerri=
t-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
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
display:none"> Gerrit-Comment-Date: Tue, 15 Dec 2026 21:14:44 +0000 </div>
=
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--r8Ar/3HtUG0=--


--===============8640292432685862959==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8640292432685862959==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8640292432685862959==--

