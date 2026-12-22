Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32E3606A337
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=N63jRII+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dQMKb0d6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BT8xlYSS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PVepMkYP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f6hjmpDts2Gv4W85COwYFHw+zOL7w1mZsDucaoHtrhU=; b=N63jRII+Lnkk/ux4AQxrsIqHn3
	dQ0JTFt+gPFSZeNAAUadwgaqIKeYhAqdpz5dIaSyX/z7xiCTI8BlqdFB4W64+P2LzcQvV/IjULgxE
	nPZq5/+nAY+EpzUREAin1f6Bbk2Um69NnJWQ2MczEaMmMLohYqmd2cdA2KLWMNVtTQQ0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg1Lc-000000004XO-1NHV;
	Tue, 22 Dec 2026 15:00:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg1Lb-000000004XH-30Jq
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 15:00:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lPdyUG1lln0VVRoKxkRrJUP+NJOUS0iM61MwqybUzA8=; b=dQMKb0d6EUiRlNu+OOhJKHosY/
 Pv3d8IlPcQBUPGAEBLTDYMIIQdls8/GSbM70VySMDgbhVdgWLSsXW/hUt0pvai0FbbdUGth3BdTIV
 wPJ2DrN7FnKkveP3FlKfEBx+uuDNkydz5WKpdHHTpeiVcn7lLmNAqHQHsYWsd5DpDJxQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lPdyUG1lln0VVRoKxkRrJUP+NJOUS0iM61MwqybUzA8=; b=BT8xlYSSeCkR4M8w3Z3pVrjyFg
 8Ga2EC2XtcUBNjg8K27PVhYviHPvv3HzW/mQj94g33FOo/iEmMQr+qpfL59tM3SFT+vH/Cr6gzuqZ
 u0w+T7yrpzfYG+rNM9fJVGb3KEnhAPZYdHSOJYcAPNrvs9PThQzeyvfqj91nMQ0SU9lk=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg1La-000000005Nn-0C8h for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 15:00:15 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so6901355e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 07:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797951607; x=1798556407; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=lPdyUG1lln0VVRoKxkRrJUP+NJOUS0iM61MwqybUzA8=;
 b=PVepMkYP22xJb+u3Av3vTGgppFUYc/4KpuVOTRBb/ATPyEAUU4/XZZ2KCimyjuELRn
 W2jB3bWj6LzSRziMvCHdZpFfGlruKIpuD1Njf93oqzA77+5sL9zY1QLIhILLfNqCvlAw
 KkFBjeMReWGix9AgaPNnriWQiPPNjZyc4kb5f/rh6asLIcTGsO8+ekjApebpLTFjn3yV
 CwwanVuykpkBK0YuFWd0BcK/azhghAuR/pAuNGy9Pt5V6wizVyn52vmkOHoodEPtlNyR
 wev7vGeGhl2rbz1Ps4vhhUtvMhFb4DRJ2ro9vfkeIknNjdlFjl5wFtU3v1gxK573XX7r
 dAEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797951607; x=1798556407;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lPdyUG1lln0VVRoKxkRrJUP+NJOUS0iM61MwqybUzA8=;
 b=j34lsMpGbW/NsHXfhnwrE3QszOAzDys7wFrodh+Ft227SyqZeLfQzgw8boUSPgjyzk
 bSkYbQnTDNz6oGJfEiCB3j6n3Z2XwLvUB2Ho8qXRGvQZZ2t2nn7Dq/uDVCfxgrog4T8j
 gCHXtNdUiPNhSNLbCmIMZhYj+O/DF3bauOWAV8jJ+TLJoafRhs1HxYoYOOjbdiYVmhDM
 HGX4Kb5LzJVzodDoiTf4Nf/eR0ddra2nLQ1wXEmEEOJm0BS7RId2kde9KTJvnCYpSs+z
 vpQPPvm0YCINeGPZS8lsAlXwHxVdECU8KVAeHtcTnriHpX0Bqkt6Fjmma2Y4RVTK1x2h
 pd1A==
X-Forwarded-Encrypted: i=1;
 AL+hErH89Dm8EYIsTa0c+BFAyQGygyDqXBwiSuStLV0m9Bd/Tly806PCiaQ4hddUbgeOrESmYJDyfdUOjlJH3ooq@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEwgoTZj5c1iRBL4S/yq72lKYvXD3wkjTUadThyRX9HXEb9WQD6
 s/VMnlhiMAe25ds6bNvu4P2QrsI//eLNzCGH0ap8BDIAtcLaK9FJJXlIB/KNQQPo1H0nAGG9gnJ
 4pd5zXZTX/5vyikqSWMOFfjsWG+wkLtIHpx9GCd+QyO3rmgO5OBi+2MjAphDWoTFX3a4H
X-Gm-Gg: AZFdTZfVIq15X6OTtypMkppFyUTn+XDAlNAkRFfsmMN48uyjSrnBsdqNbO4fezPpq58
 djKxI2kRTeoDvblRzoDPjiWnKdeJZwmeL/2pRnA/w86zAeWJaiTsR2KcbumTMg8RS5IVlZEq0Q9
 094vKxLef8rkssEb7K6b2eDOdrvNnrBtDNpZgWUClpItMSXUkwm2R257nY++8YGlZG38xQ46fLq
 //6XxxSCc8LLh1hMhAU3Zk49EL6a9AKKuCA6egN9Kz4LOVLUAWVfWgCI0n9IBNsBGdEJwgZFOB9
 qTGfYF1Bn2NvxfiIwrWTBeV2A8AA0M5TJo/feZ/WYL8lM0zLmKSMj6sEBF0eUp4Pq+XTyaoDWPk
 cXICqHNjAyTDPNDvLOjMzNatjAtQJUXwYC3YUdyBljtg8c7Qq7dGkROj3lFZln2phlZ80qMzkEz
 9sSNqqrUrPWwFA4XicjY8x+/iBArRotLPXRkToZcwXi88w53f+jtiUWMWiQOI9p8vIBgykqSc8d
 5aV1v3b4e+fm2VQICqSvcNWgrdnaAXWzFHlTkY+MVVQ0jOCgNpCC0TfJbaMhx3Je+cQXSIq8Ggc
 8yqBFeCl1NrnjTluBph+E7iZmY4BCYUC6lG7X1yNUOvBZkuYP8EVZZZ3hH9/dL8l5rLtvYo9ZXN
 EANPlgANQcDCB+d1pYfLvLllAHvRHsRY48jljdz8VKlSU0wc0aY+rV7aFFaB0z8+foTStI+dXk1
 F+3tx+MqSn+2+uQe9ZNPt+nr44wf/9Zzol0+sLig==
X-Received: by 2002:a05:600c:4f4a:b0:4bd:b570:c596 with SMTP id
 5b1f17b1804b1-4bdcf8ba046mr46751025e9.11.1797951606238; 
 Tue, 22 Dec 2026 07:00:06 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb734a072sm222968305e9.8.2026.12.22.07.00.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 07:00:05 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 15:00:04 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87
X-Gerrit-Change-Number: 2457
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2457?usp=email>
X-Gerrit-Commit: ab0e87b56242cc218c5ef05472b2b9652b27b092
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 15:00:04 +0000
In-Reply-To: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
References: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLkk5ZmQ5ODIwMDQzMGQ1ZjNhYjAwNmE1MWQzODcwNGE0MTkxOTgzZDg3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c1373307f81c0887b00fe1a036ef4b26aab85731-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xg1La-000000005Nn-0C8h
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
Content-Type: multipart/mixed; boundary="===============5214373563860629200=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5214373563860629200==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Ok+q7jX+hsk="; charset=UTF-8

--Ok+q7jX+hsk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Frank =
Lichtenheld has posted comments on this change by Frank Lichtenheld=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail )

Change subject=
: pool: Fix sign conversion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 comment)

File src/openvpn/pool=
=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457/comment/e15bd289_5e1=
70c7e?usp=3Demail :
PS1, Line 377:     if (diff >=3D pool->size)
> This cha=
nges the behavior=2E [=E2=80=A6]
Done



-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87
Gerrit-Chan=
ge-Number: 2457
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@l=
ichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Revie=
wer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openv=
pn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ed=
e>
Gerrit-Comment-Date: Tue, 22 Dec 2026 15:00:04 +0000
Gerrit-HasComments:=
 Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Frank Lichtenheld <frank@li=
chtenheld=2Ecom>

--Ok+q7jX+hsk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Frank Lichtenhe=
ld has posted comments on this change by Frank Lichtenheld=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail">View Chang=
e</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0;"><p>File src/openvpn/pool=2Ec:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2457/comment/e15bd289_5e170c7e?usp=3Demail">Patch Set #1=
, Line 377:</a> <code style=3D"font-family:monospace,monospace">    if (dif=
f &gt;=3D pool-&gt;size)</code></p><p><blockquote style=3D"border-left: 1px=
 solid #aaa; margin: 10px 0; padding: 0 10px;">This changes the behavior=2E=
 [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-=
wrap; word-wrap: break-word;">Done</p></li></ul></li></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail">ch=
ange 2457</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I9fd98200430d5f3ab006a51d38704a4191983d87 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2457 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Li=
chtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@l=
ichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: G=
ert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&g=
t; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"=
display:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 15:00:04 +0000 </div>
=
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Com=
ment-In-Reply-To: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
=

</body></html>
--Ok+q7jX+hsk=--


--===============5214373563860629200==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5214373563860629200==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5214373563860629200==--

