Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E52B606A693
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AIfBpf/d;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iGYymD1b;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fJGX7rlj;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=a0rJGLHw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b/t8NQntev8oWsVn072TmLjRI6vZO8ygpPhAwTqXNYM=; b=AIfBpf/d/GXR4yaLY+d8+kZs6s
	6avH4DZSvTewp8RKJKeO4WNo2oNBFbiNT4WGtl5XshTG/U0kZjAQ96loZeZcOtLNMS+iI922O/7EW
	BEk/STE5WX3dYNuTw+sojzqg+bd3gu9xzCu6hb132l3H/eNo8ufA8jRhHYrDLFeIW+kE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeXLU-000000002Yv-03xv;
	Fri, 18 Dec 2026 12:46:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeXLR-000000002Yl-0KCX
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 12:45:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xcIISLwbkyUbbwRlCMAA/3eMB61ZONKBeQ+mzsOhRJ0=; b=iGYymD1bmom054fm9gx1LiJ3pG
 fLJebdSpfBjFQ04USmVr2/axnsf/iT5hisneeuEURjxXraGrkpoJo1WLOowPjzlyNg4FVkdpXagjv
 vyUPD7Kbm3Ihn2UUxMgDZ4Otamem2JrxF22DsVxKDZW8UB6H4l+Rcah47beNXEEweQCc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xcIISLwbkyUbbwRlCMAA/3eMB61ZONKBeQ+mzsOhRJ0=; b=fJGX7rljavbOBdDMdrYLRS22QW
 HnuX+ZU7SraGMxKvYeLU1pl3MzR/rQkzbQqkik9GASWQL0dnviPTbPJx1W2CDGhM1L/syefUQomxD
 +yd/qlLkp5fQ9BoxbLQ3XYg2WHshMapoiJ/+J6+4U4ePogiaRhUhZSKom4S//eWf2iic=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeXLQ-000000003iH-1LPm for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 12:45:56 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso14351885e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 04:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797597950; x=1798202750; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xcIISLwbkyUbbwRlCMAA/3eMB61ZONKBeQ+mzsOhRJ0=;
 b=a0rJGLHwSmkoeNTCxHdfVqGC5iqEdInswBC+Er/e9lIRa807h0Mnh9QkhCwZb92v0N
 biuAU8iKeZtj5WgxagjFvIOsuv37FZvCl8g2y9IWJsGIED4O0THeL3gOO9Xs5zH7pdn3
 MzJuUKjWbd+pcKC51WIYBCs/9lfVAFbNSROo0IyEx/oNWIYr6hovfk3HgB8Y6XWLKdM0
 oox3lmVvIuudTVvFdV0oB+Sfq6JaxGqptF3pIsyV5f+TGmfeivAOxTBgbC3/x+cixOmA
 Q4daTTFDEPVWNQc7ax+IOkvC8r47gefc+VAK2+HM83/L37p7PkKLXYK/kxAyP0DCIoqi
 +Z8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797597950; x=1798202750;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=xcIISLwbkyUbbwRlCMAA/3eMB61ZONKBeQ+mzsOhRJ0=;
 b=0pF8kNqP+fU3UXH93cueutvQXfk4MZJ2bwCc4RXF4UKNGvwB5EVKPqfxFC4BnPoMWH
 OCbImFZbtrh0LkRpgF5WMgMuRXSwwyWAA2NOkktkxJNoE6G2UjT9Y3Tn6CsL3gts3BSt
 y5dUqBQOS8MP4rpFA6E9fWTXRLx94yol1CW50BjfYYVTeWspwqPRy+EOJXvaRyqlxmhj
 fRkj1OMfGypDDusLhZa8vlpPM50oqC6pO6cnZtMPeVGcZAp0gWmYim9esDONtpI39KNP
 8iKpNUQhMJzdv3f3QYwpENFsxxZwjbIhZpqvsF4FPAGgloV1NCjBvEQDn3MJs82RAlWG
 Yd2w==
X-Gm-Message-State: AB4q+uGnlX7We/J/7zT/8DpIy7iV5mfQi+qg5yk8anDBX0o/h0xn60X1
 iLDtCff4HedPRjrp2pxlqzdThzK1aX1LhlyqkZbPEaXeglceEWGgecTO1qICojW1uX7zbcZjr3r
 zG081bgtkAAu8oWBx8YTx6qvSqBpfoZFPLFNHujZ1hZWnnbgJevksGV/MpPZr1vBopI6KNrzuIf
 l3demM1Q==
X-Gm-Gg: AZFdTZe8cf3lH0yYH3KbfY5IMtG1/hj7F/Oc+CfPYpEk2Qkgal9+7alkh0GV24aDVyA
 MMmYxkgAJOnoO7jPlKn8GbVyKnVzuE5tJjAG9aLJXcuVpga9tpLkKtFERlfMg9ADP2OT56001qW
 rINmqRWls51OmaE8vxQcB/Kb7oH/cBNnyYPdcset0+VSnRmLk9karF4F8QUWPTIO+OGO9GAVHIX
 77odQnkg6/fqnJjTikqIv/DCz6bamrwNOGXMaMsXDJIDIAHPyKkwWhNkKpxLw7C/WMbzxWSV0rm
 WOjQ0+f9oDYPLvEKuySu6ztR0nDuQxQISnRn68VW/giWUC7NuX/FsYxtRw7sKUHFZXxN7E6qMgd
 ZmNzkGpV1oO7psZac2mVB+flhn8D4xA3SQI1WYs+aUDbW5PQDLJw6+obyDasC4TnV7UJ+aVEmEp
 GFeKrgrKtGnZRDT2q2j9XZbRzITKOf5PuEJ8a6H/DFP3Ewz8GU6Y688GJ6Ys/c2ATjn1FWsc59e
 P04kh/yCc4wmp8a4KoJtWtvF2ybn9QWNGsVOiIAreP4zdYuwve8imf9ahGZZ+v1UQ+n3OVJGFoT
 cksljnGHeUOjiobjJCo0xEdhumE09eQuPl7aTNKrljfB9ABD17WNLSsdZS/Vp89UPXFk3r5LWFT
 lcHokHecBA5Lq22R/+k74Gj+IW36P0hnZ7tmeCTzqDytfyLtDk0VZEKqLw7gX1nBAHkvXFUMHRo
 eKAGgL/v5QbbJdB/jFnjUQOTCOLpMUEQmWiJJE7Q==
X-Received: by 2002:a05:600c:34d5:b0:4bd:803c:837 with SMTP id
 5b1f17b1804b1-4bd9e0fde4emr94330315e9.17.1797597949540; 
 Fri, 18 Dec 2026 04:45:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e7f7sm19821104f8f.9.2026.12.18.04.45.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 04:45:48 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 12:45:47 +0000
To: Max Fillinger <max@max-fillinger.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I96aa3a680b3acdf53b28ee379a99570329650e35
X-Gerrit-Change-Number: 2442
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2442?usp=email>
X-Gerrit-Commit: 3f957a7326bfe7248593fe0cb7b0dd1d6e1045af
X-Gerrit-Comment-Date: Fri, 18 Dec 2026 12:45:47 +0000
In-Reply-To: <gerrit.1797424618000.I96aa3a680b3acdf53b28ee379a99570329650e35@gerrit.openvpn.net>
References: <gerrit.1797424618000.I96aa3a680b3acdf53b28ee379a99570329650e35@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NDI0NjE4MDAwLkk5NmFhM2E2ODBiM2FjZGY1M2IyOGVlMzc5YTk5NTcwMzI5NjUwZTM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e5da9ad123e145a35ce7d1ff202354d365477899-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeXLQ-000000003iH-1LPm
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Fix --show-tls
 output with Mbed TLS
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
 max@max-fillinger.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5704853388270570069=="
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5704853388270570069==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="DyhFr3TAkA0="; charset=UTF-8

--DyhFr3TAkA0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Max Fillinger=2E

Arne Schwabe has po=
sted comments on this change by Max Fillinger=2E ( https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2442?usp=3Demail )

Change subject: Fix --show-tls outpu=
t with Mbed TLS
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 1: Code-Review+2


-- 
To view, visit https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2442?usp=3Demail
To unsubscribe, or for help writing =
mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ge=
rrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Ger=
rit-Change-Id: I96aa3a680b3acdf53b28ee379a99570329650e35
Gerrit-Change-Numb=
er: 2442
Gerrit-PatchSet: 1
Gerrit-Owner: Max Fillinger <max@max-fillinger=
=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-C=
C: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention=
: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Comment-Date: Fri, 18 Dec =
2026 12:45:47 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--DyhFr3TAkA0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Max Fillinger=2E </p>
<p>Arne Schwabe has posted comm=
ents on this change by Max Fillinger=2E</p><p>Patch set 1:<span style=3D"bo=
rder-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;backgr=
ound-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2442?usp=3Demail">View Change</a></p><ul style=
=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2442?usp=3Demail">change 2442</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2442?usp=3Demail"/><met=
a itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"di=
splay:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"=
> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch=
: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I96aa3a680b3=
acdf53b28ee379a99570329650e35 </div>
<div style=3D"display:none"> Gerrit-Ch=
ange-Number: 2442 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </=
div>
<div style=3D"display:none"> Gerrit-Owner: Max Fillinger &lt;max@max-f=
illinger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:n=
one"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Max Fillinger &lt=
;max@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Com=
ment-Date: Fri, 18 Dec 2026 12:45:47 +0000 </div>
<div style=3D"display:non=
e"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-L=
abels: Yes </div>

</body></html>
--DyhFr3TAkA0=--


--===============5704853388270570069==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5704853388270570069==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5704853388270570069==--

