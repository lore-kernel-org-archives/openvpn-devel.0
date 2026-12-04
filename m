Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A38606A336
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MOUAZ3/z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XKF0SGQH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QMWebYJp;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Klbabyug
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jUj1vmUhW8wjpXKKj7CS21dqBfgjYXcfffb+oR6+q1o=; b=MOUAZ3/zuhXWhhSckDqqmMSPEn
	CCH7/cbO3hP5trf/iQRZq1sWw8SszDGizq+NJ+ApuYEPyPhBjaxvWSSmbn8S/P4Cww1/+gozDnM78
	LZhdeHxC/L1mB2nxFx83iSOJL009nzUWGnlAMw2ZfgVX+DhmULAhLS6DQd4F3VF07Hqo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZSq4-000000007kt-45pK;
	Fri, 04 Dec 2026 12:56:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZSq4-000000007kn-0KmL
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 12:56:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JzT4tGlAV6r9y4DBRY7jLAwQWsNV8Gkzv3AU+jOqJIg=; b=XKF0SGQHgQ3mDqFDa5wK3520mS
 WWD49R2teCJIzSZkwN9X37UtE/7Unpan8wDqvbMBT6H5RLprW5c4Nb2lShsOdia03wF1P8FYHRUIe
 xG0MF3LqK3vBi76of0deztpoL1TwHvSmccv3NQo1xeQBWLAmrUo48x9WdsTTXvpd5foo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JzT4tGlAV6r9y4DBRY7jLAwQWsNV8Gkzv3AU+jOqJIg=; b=QMWebYJpl3LycjQyx83ojYGreL
 4M6VTuZymhqJ5MrQeAau06oC5UK2VNbBZxlyI7xYV+aPpQuYJxQ6aWMT3ayYLgDwLC3H35wCb67Ot
 cg8oXYCxyLSIDWSAjRxYpNtGbSRM1yf5AwcHEewGz2MyyiwntbzMCLIQv0EQiSncrNlM=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZSq2-000000001ZK-2o7o for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 12:56:36 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb61185057so5053935e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 04:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796388988; x=1796993788; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JzT4tGlAV6r9y4DBRY7jLAwQWsNV8Gkzv3AU+jOqJIg=;
 b=KlbabyugSL5XBqaGL2aOq1VFrzRyjse4jQqbrdUCOLc9K4IkF46D6uolQUeiAijF+V
 UQSlKG4o+5eqpOKdEM+vhMj1/X5N6u/AQzrrlF3HZHU2wDHzOVMLFzhyVWi+fDQlN8Wt
 fSC9bN4tdiGspQxPKV6keIXA4AmVx+mxHzyfhLOeLZGGAM/Xv3Llz0nhsacp822/PEVP
 G5axNY2RpHbgPqUQWc4sIAQ07/yFQAdcwdER1UqKkJKw3eqxxdU0G07CAvb+a3Otiftd
 QWL/3ozZgJr2CtCi7iNbQt+JUX2OLm4/RiHuZ+W107nOxV8kYrvjv4Yo2EKM/NmkYy1D
 wWUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796388988; x=1796993788;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=JzT4tGlAV6r9y4DBRY7jLAwQWsNV8Gkzv3AU+jOqJIg=;
 b=GEzay3kZ14Rg65wNOmxpznWHETCb1gTLRCoc6y6CcXp3i+aflNmqMWOX90bNs8Kafy
 cNZdT6XVT8dEVtGK9+jxb9/wZE6x4uYFIbkokSwU1a3iAG0HGlkV4p+D0e/YO9D/A0bf
 yCfXzRtWTKeziOy9llpgcLC390mHcnjLb9qsaQu1/tpGptmUKL0CF3Ud6kPfRKCCf502
 MUq4rNYV4frFTXAja7s4uns/aux9gDPkhi5R7onlMS3YeM7EffOwtxUivpJBiV0M5yHe
 vxxv5x+DhuotfNFdKOugCxn0eqNW+a8J/tA9c15UzXrb59o5pjUJLBeAbUd/r0Zyjrbb
 9Ilg==
X-Forwarded-Encrypted: i=1;
 AL+hErFArQDfxGCe4qyp7JZtrQDZ3bO6SgI/FNJa7tVs6SsW96s3QAVeNkgGfa7jQ1+bLfqas91f0fbvMacEYDlD@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8RTv+yxXtTXzq7jplgYCgpg8h17drTXdu0njlkBIa9W6BzXRW2
 x2vYLPOfih8FG1gkYgUuykCWzfdu5lDWmQOQEqRseKVW7SLNJhMOlMSIyL5GTd8S+SLD6Irif2P
 4UvVBpK5iuXP36JA1RnrpgQ+ceUFgKQQmXrQyp/qzYn+X/u/l+HOEF0VUAdhjLIaLJyOCND12v5
 grg+NCPw==
X-Gm-Gg: AZFdTZfhMe5SOFA46i4czHtSGPf9VXpyBw/mDk3XctMWJJ/uCphAdHxG620g+Fp3hT/
 8DneHK/vl+aUgLS7j6T2BZ+UNlT7QhURpV/tnvwI95woPiDhdHO8oOmY8yyuM78p8tFQBrlScsM
 Pt6vxUcisszYA36M1OjHNOwZXgQsHNrsh+H9yrOyWIVVpGXvUTSsPsi66VELqeA554M+YjdDPsz
 SeZeYcnBqDOJbBI+upPf7MFYxhCvSpJh71DScGAnTvOgwaGmcrnfW8+7TryuCOtUMHeM9ZBPTP5
 IFfZp/se7BNolFOSP5UeUfBLwCvOZpZjK/8l3akh1wk9bh9W1Of5Y3ISJEDpnRy1p7VG2GrA8DF
 FO21bw/86JB8cRqAK+1+HaYCs24pkkwc1N32GUwWdN7T2DUKxI/rlvjBhQShF8Bd+3f7a9T9mJZ
 z8YG878oNAnBO+yVefD6Nppel+4dx6xzPy/JjrC0tXITXWn1f5KwKpBguyYoPHo3m45/NcyY9DZ
 IefEqEV3inc9Vq2Yh00ZxcIFSxAZ5RxV5I9MtiKI0mxoOdphNrHU3JA5O7ZDXev3Kkgznj87nzS
 78GIfd5xyMGpnKOk3Iwxl9tOqNkTABKlInZD86ckEv7/Wdue72MAY4D8SX0eaX5IP2Vnoj0Zl9X
 k4G/x7TOD19IobQ1vfwMs2/IAWCZTIesX5C3tKS4ezo62l3p6fiSLxDwzPCwa1HxikmmxjQX3/s
 vPmxIET0mxtBY4qw==
X-Received: by 2002:a05:600c:8b4c:b0:4a1:df52:3e36 with SMTP id
 5b1f17b1804b1-4bbeb8cf4eemr37137835e9.27.1796388987794; 
 Fri, 04 Dec 2026 04:56:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00dafdfsm148898185e9.12.2026.12.04.04.56.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 04:56:27 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 12:56:26 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 3335c4043ec484bfb80908799045afde7b3bc80d
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 12:56:26 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <78e56365c287f45d360c7c16c5f2dd4c194b52a2-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZSq2-000000001ZK-2o7o
Subject: [Openvpn-devel] [M] Change in openvpn[master]: configure: add
 compiler and linker hardening flags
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
Reply-To: frank@lichtenheld.com, aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4262965017923999066=="
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4262965017923999066==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="khlznfNkiBk="; charset=UTF-8

--khlznfNkiBk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe=2E

Frank L=
ichtenheld has posted comments on this change by Aravind O R=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail )

Change subject: confi=
gure: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 5: Build-Request+1


-- 
To v=
iew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail
To u=
nsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: o=
penvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824=
ed2fe307e29e2
Gerrit-Change-Number: 2213
Gerrit-PatchSet: 5
Gerrit-Owner: A=
ravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2E=
com>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Ger=
rit-Attention: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Attention: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri, 04 Dec 2026 1=
2:56:26 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--khlznfNkiBk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe=2E </p>
<p>Frank Lichtenhel=
d has posted comments on this change by Aravind O R=2E</p><p>Patch set 5:<s=
pan style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padd=
ing: 4px;background-color: #d4ffd4;">Build-Request +1</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">ch=
ange 2213</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2213 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 5 </div>
<div style=3D"display:none"> Gerrit-Owner: Aravind =
O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenhe=
ld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date=
: Fri, 04 Dec 2026 12:56:26 +0000 </div>
<div style=3D"display:none"> Gerri=
t-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Ye=
s </div>

</body></html>
--khlznfNkiBk=--


--===============4262965017923999066==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4262965017923999066==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4262965017923999066==--

