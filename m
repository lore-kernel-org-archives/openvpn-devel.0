Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F40D606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EvifMRmB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YUnqP+dx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iaQuqmZJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gKzuN92F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WL1Kd3wg+ci4xa3U5+jqEcul16TgucUaWNqvXCXXyQk=; b=EvifMRmB4+aoXCFlnBgBzjO/+A
	JcAPp40jJI4e9uuFUm2EnG5++Rn3pMb08MITaynLLKiefqJzhvVdipQuXGgwQlen9ISSFQbT5GEg+
	IEA5CoNDTxKcTyzaRxexXFs3rtr4zQGA6JeXBrPO/koRy9bkMI5gSV4Bos0DYo5Z8xrE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY22s-000000007Nu-2NKs;
	Mon, 30 Nov 2026 14:07:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY22r-000000007Nm-0G1G
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 14:07:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oOiSppHJbuCZVDtd1IPFY64ncdAbzcKJIpwMQRzIGb0=; b=YUnqP+dxCWdVSYpiJ7sjU2ag5f
 pTInrBDbJM97/+B4AeZjcBe25dtNEsgbJc025B90jAT4tbxKbWGemraJfhx8TjOLXh4wagBnH3uWu
 ihL3t9emlhUehYuKWv6CemNqwSIsiARKFc2/39ugpB18kuxNg0249k5KPPBtLy5J2DeM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oOiSppHJbuCZVDtd1IPFY64ncdAbzcKJIpwMQRzIGb0=; b=iaQuqmZJQPogcRCGOXM5LhtNmB
 XxPpp8MiSUEErNag0cylrYq18QyGPYhx8FO4EhA9AGq1sHO7z2jpq6AZQumDULYFVdZoC6Tfnw0cK
 ouS4e8kvkVwy5RG+LsJqFvWJNA1uAM0JJqdlU6W8d1O8YOS0tFKkHm3YkSJwW3g3CMfw=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY22n-000000005Lo-10mw for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 14:07:52 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so9037544f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 06:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796047663; x=1796652463; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oOiSppHJbuCZVDtd1IPFY64ncdAbzcKJIpwMQRzIGb0=;
 b=gKzuN92FJS/OWRWpn9jg9U8US3hfZz8gkoT+3TissWFKcRNm8nf9bNTfJbnivEOFH9
 BbUI3Z+4Z4XH9LHN5XrH25hPy/hWlRtCwVeIUt5tzB5/DAMQ0EUfAGfHD0o9fZL8PoUG
 YOeYfreKFdJXfYU3Ngm47bPCqWk6Kn6r7fxTLc6wXzNMMR0QR0W5upyhu3saK/YXGJ/F
 VqqAXWzQTZFZmtROXNuIgx6O+a49FQabfoxLDIAoo3K1OYwPjn214jL0YV0zS/egCEkL
 53OHhD5IurQmJBTpyJBpdT9SWArdQgJlvfxdaOxcaos4AfL8zti9uq/S01nylwP1OcnX
 oacw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047663; x=1796652463;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=oOiSppHJbuCZVDtd1IPFY64ncdAbzcKJIpwMQRzIGb0=;
 b=EZNva2vX+TEN44rG99u5yeeRV17NVW46QTvmumTj8Bf9NDLhrH3529X7zrJBHckKqA
 7FwSKTML2mBuhx1BCzP1qVTyKAGDZYBd1nt++bY8CglcIQNDPo7us8oBUByMaydIVuTT
 Qy11Db/Ugvh7e78EzA6UwWmxOqXT5Lt8sFEhXReJ+mkO5sWLzoDbD4aN3kOGHhy35Zcv
 Hzow9Rof5uS1utV0Pl15gAV6dY/kW3buyyB/KmFM4xsBY0iBv2wtGKARWFR3Saw4nye1
 utGrr+5EAAKDBX5a7MdnSF5So9dz/BeROop2HDVdK7URaiaeafblAG12ceyYigy//hft
 sFaw==
X-Forwarded-Encrypted: i=1;
 AL+hErGBXhUzq5I1B8RuyCnikD/tfwnmg3/nrArznZVeKWq20nxK7+yzX9c++eS64huTIYoisWUoc1f3lp4iHFuZ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9VFmFSsSHnMTkzbwWexqk5Nr0NWU3vvUdUtUcu0DxO68QTGzl8
 4kT8VqHlsxOaKQU2izkGwbXfzSaczNYZyvmPmpkyDY5i1APfT03SLbudFHN2USmkkF73/pQC/0H
 uxQspNT2dZxxpAAYG4XzdHkQ1e4OIjBQlQ25yrWdB7xAmCH51da0UYJuJYqe0ugYtVG1IW/T73D
 oQYG5zDA==
X-Gm-Gg: AZFdTZfKasidU5AhBV+XJBv6O/SLOPDX57WLSvupLfzOBJJnSn0J+FJ4RDPZs2o8L9D
 bJNcAIhLbCjVJCH1z2R79TGB725nZ8+8CoRidR/MSdyqwY6O5cdskjsm6uaHzqfmhmh3J55VZlR
 BxUbJQ1kTtXcBinQ8ttGdFIgRp2JjZaLLnhVru3kHEMaySI4OXrgZ3K87rDgEF7a0eppKG/5TyZ
 mS2ggZLeIkTjFJbCDnhz3J9zkZSmwE4j4wrHJxcEfUwhF/HV0Vv0aw1DmlH2PG4hw70vapVU1lZ
 g7nnzC6qwt31TT0t9nI11Fduq/gx6py00HKYxM1hqApurCV1ab+m3XavHBWt2NDav3n+YVAin9D
 f9sjrN8Pg6FMNNXQY5IdWXLz9Cn4JMe+7vd/Gs83w90e65Jvg+sru2jfaDJfUc2zZnWPhTvymrj
 qC+ee5/dZpz0tRWCF2wPgHOl+NCqqKxnt10sRWaP/PcplbuSZWMm4GlEBMtMXNNBSQigVUOCEbY
 bnPC7nmueoYBPnewi0M2hG+Bq/A5m/EPW2FKamn3srlNTx/WkoE6keVSRYcj5hHmur/ZFYS+6Mc
 OsfhJmU+F15044m32HdAbZ56J/snD/nzhFhNut2tpGhojRC3Cn0fQdvDVQ9EpmZO81OBPF4RNg8
 UIStSFGWaX1iPYexzBrsVpY+BXqfK5EXVfskpU5aSZl/nJ4i+iiIHo5lIr5y/FqV8TekYwKM06X
 +tFFNwk+LfzVNeeEQ=
X-Received: by 2002:a5d:5888:0:b0:487:1ac0:32af with SMTP id
 ffacd0b85a97d-4abb47b0fb1mr63028926f8f.51.1796047662160; 
 Mon, 30 Nov 2026 06:07:42 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c340df4sm74104676f8f.55.2026.11.30.06.07.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:07:41 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 14:07:40 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 9cbbf819dcc352e59843110c3bb0ceae5378245d
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 14:07:40 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5dd67395372e282534f20591818a86418d434c12-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY22n-000000005Lo-10mw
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
Content-Type: multipart/mixed; boundary="===============1667896452068384219=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1667896452068384219==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="L8FL/FBg1FY="; charset=UTF-8

--L8FL/FBg1FY=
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


Patch Set 3: Build-Request+1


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
Gerrit-PatchSet: 3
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
Gerrit-Comment-Date: Mon, 30 Nov 2026 1=
4:07:40 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--L8FL/FBg1FY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe=2E </p>
<p>Frank Lichtenhel=
d has posted comments on this change by Aravind O R=2E</p><p>Patch set 3:<s=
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
rrit-PatchSet: 3 </div>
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
: Mon, 30 Nov 2026 14:07:40 +0000 </div>
<div style=3D"display:none"> Gerri=
t-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Ye=
s </div>

</body></html>
--L8FL/FBg1FY=--


--===============1667896452068384219==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1667896452068384219==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1667896452068384219==--

