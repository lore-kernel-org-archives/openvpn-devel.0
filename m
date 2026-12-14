Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83762606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EOerTmG7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=I2htmCQu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Vy02YlxV;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=flJthf6Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1PoYGnCiTPzgN7HvHZ7Fo0hZvDceA3T1735p6yVn3Kk=; b=EOerTmG77j0WRtIyryNWu/n/6C
	ns7Ghld064Aa3zBrVWDSLM2nIetz2CiJm7ZpIVxErKhwBBN2an28Di2KNLD3yeKzYhw1Jlt6c8E7l
	wvGwr7A8AMxqeeDshHasvpwuYVYVCL/eIGWfx5231NAF+TJCEBce3l7i+toUWiSNpi1I=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd6zc-0000000008T-39UG;
	Mon, 14 Dec 2026 14:25:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd6za-0000000008L-1wjZ
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 14:25:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=byYfgqsNcQK5Aq8WSZ1iOW7PUFDrp7fUqa47zDUyk6c=; b=I2htmCQui7c4arwswBQRs+l2S4
 16zLEEEJPQfp+ZvIb9ut+RYcWJe1WFMOoneCfSFNJiqPtcZKGugk3zBaF4f6URjWuVbPnXg+vLKlD
 RoYPE8Yq46+sfHKTNZ5dDsekFttDrF5XHPO96b+b1ne5sYH5ja27tR+mffAePl8MacKE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=byYfgqsNcQK5Aq8WSZ1iOW7PUFDrp7fUqa47zDUyk6c=; b=Vy02YlxVhbR6llSRXZN+YMXuZS
 +WN8MIvtFtSvRI6CimW3g/aJ1zA/OBgmlJPeIJ+w5xAug2jXTZQWKiPT8M6G+DA3dapYQ6cCO2tjU
 yT13oCs9rDYs03QtTRr0kysck70MTGL7pwqudD7QmgGtilYQZ9ZMuSrdLa70FdeLjp34=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd6zY-000000004iE-3mSl for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 14:25:30 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo69530f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 06:25:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797258322; x=1797863122; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=byYfgqsNcQK5Aq8WSZ1iOW7PUFDrp7fUqa47zDUyk6c=;
 b=flJthf6QMkGJb8QFTE8JoH+LWu+31QmN5Xu0BlNZSxr2u+AjuyCfnHx4Qt5q4piBDr
 j+x9kZeluazkAgxc2/ri9wEKE9DRd+Om83Hnad6aKGmdIJ9lyn4V01KLOaoACITQ7yyk
 SY4Z2xelumLxUN8lRf5loIgsAha41v/7P1CHiXHKCQ/FaAl05O2yjlPY4npiKRKDoBIT
 yA231VTiT++eWcmT/mocJIt8Vde4Gbafs1hjTLjHaISNuxq61HuHNDOeztu9ENfzvLxl
 5UEvafEte5pmv+8+uqNmCOTy6hlnllh0fp9Fv/yQkzYtm1MrpSmqMFtzy6l3DQYZEesJ
 /gAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797258322; x=1797863122;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=byYfgqsNcQK5Aq8WSZ1iOW7PUFDrp7fUqa47zDUyk6c=;
 b=u4Lxl8WSVeq5x6p/m4dVXBJTaFXZWV5aa7lBQIiiZDzba0A+uu4DbN5zX8doGE7Oaa
 B/lpCUiLEpJNowDdxnmwM/+zLM6h3yZi13mVhYX3lFfv5JNR+IrdIeB5P4JTxuWyUpHn
 7uiwanygm7ur6pnriRBGDlNhmPVP1N0RWFOtz8h/RexrOtcZzIwkMJO8Nfwy5bRMnnH4
 GVkn31REQEonuXIS8DvrLrowW4esugAGVPM4+BbphLkz4wbKKV1kczx45I8I1la0YbDy
 oPj92pdu8pfmdJcmvLCoaGJvkW+OVTrd9N6rD0FQZuVW/d+UBGQOYUsKR4keZW4tXGI6
 qfeg==
X-Forwarded-Encrypted: i=1;
 AL+hErGy4F1SwQrZFnoMLgmiYJNOAYzAjete9xXxeycGCdAOH7lXLoSR8Zi9dALEBv6cuDtTyNOvzZWSPun0R/hZ@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHYa7xXZJMvSrnahpDir6D85ompIIIvTBh11XgCmj8TIImKDnC1
 HWM7mMG5az1NArHPZx6dPaIMvca9u/H8d05TwemZuLthsDbjOFCPo8Th3fv2jvdRqF9TBJfwVOD
 VhLeQs3e5MpGZ3/ssyrgKYP+dEWMk4S8SFs+/uokkSDiramLxVoL/mKYqzkdGjb+Cidu92iKS08
 UXZmyRng==
X-Gm-Gg: AZFdTZeCWd9e+iLFahZ6VJP70NkNnIKhY4Ju+5vHIwEVeCOzftDw7GOaYveZVyZYeBE
 /9v1QuKDEv9xca0VpRB5PycvXgwCcRH/dAe2T8lWs2YEfwrpAiees3+7rkwIEJlKYTk2WxmfMpq
 MKP744iZP9YQH1H7lIVxjZmwjTlrui6r+CZhj2CHJVhLh2kjSiTNgnekyjf4Yde8Z6Sj7g3/H+r
 Fqt7Qmy6QEA7vHPXTx6aOZu/kejdfwE0DBIXpkWHF01FZ5PS7VHa6NQv8xalVpT+q+6bzDBpGkb
 7X8IBvWTvIpx4GhR1gwlLkpQs1MPL+riR7qdC4DGCMcTLkKnbUBMqe2g13E/ZWBfaTun/wbMgGQ
 DEtjsAKsE+5zKiK/MuRTmRyo8CA6U8pvgDdFuTL7ZN9zE+z8uEE747rMNQjuhI0g/eU1T8icD7x
 Qu4fkCfNUytaAAFUmhgwDPvADcRmmyrwEUfTTmuayTsWpX36ZrgO0wU7Rk1W2HUJafyfCqQm/+g
 6XmTQaHen4BxSX1Cfe5yZeMNOlp1MdGiPs+2VPVBWjYODQLlBCkTLaMdw4sUoh3vinJTJSTjW8N
 pgwCw/BJFcbp4QVAGNyjCSBEWvr/ApoLAYK+zKTFE8+kCbKlwZO6Sy8ODtlL76BHOOkkbp2yEVU
 t4NfJMaE9ukVcLcQG47oVWuN6aA2aL6MLf9RQpTyDvsFSz0/jTewxt4ejS502o24CIOq4VErGfd
 DOocm3qy20yVuytQObFwf/syDCfIysGo+z1/lNcQ==
X-Received: by 2002:a05:6000:4a0d:b0:4a7:1fca:e537 with SMTP id
 ffacd0b85a97d-4e8a51ce93amr430617f8f.9.1797258321518; 
 Mon, 14 Dec 2026 06:25:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d73add5sm10900417f8f.57.2026.12.14.06.25.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 06:25:21 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 14:25:20 +0000
To: Pouria Mousavizadeh Tehrani <pouria@freebsd.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb34
X-Gerrit-Change-Number: 2411
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2411?usp=email>
X-Gerrit-Commit: 9510d4e2d7dcb1e0bc90105420f54f77b0229b98
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 14:25:20 +0000
In-Reply-To: <gerrit.1796581540000.I6ec47cdccada46e7886632fdd5ae23d0bab0fb34@gerrit.openvpn.net>
References: <gerrit.1796581540000.I6ec47cdccada46e7886632fdd5ae23d0bab0fb34@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTgxNTQwMDAwLkk2ZWM0N2NkY2NhZGE0NmU3ODg2NjMyZmRkNWFlMjNkMGJhYjBmYjM0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <04ac51522c1e50a3314d688db35251d483bdbd63-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd6zY-000000004iE-3mSl
Subject: [Openvpn-devel] [S] Change in openvpn[master]: [PATCH] metric:
 Enable support for route metric on FreeBSD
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, pouria@freebsd.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6222358048230180330=="
X-Spam-Status: No, score=-1.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	LOTS_OF_MONEY,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6222358048230180330==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="WyamSszy5Uw="; charset=UTF-8

--WyamSszy5Uw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Pouria Mousavizadeh Teh=
rani=2E

Gert Doering has posted comments on this change by Pouria Mousaviz=
adeh Tehrani=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2411?usp=3Dema=
il )

Change subject: [PATCH] metric: Enable support for route metric on Fr=
eeBSD
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 1: Code-Review+2

(1 comment)

Patchset:

PS1: 
So the code itself work=
s, and for IPv4, FreeBSD is also well-behaved=2E=2E=2E

```
/sbin/route add=
 -net 10=2E194=2E0=2E0/24 192=2E168=2E228=2E254 -metric 10
add net 10=2E194=
=2E0=2E0: gateway 192=2E168=2E228=2E254
/sbin/route add -net 10=2E194=2E0=
=2E0/24 10=2E194=2E3=2E1 -metric 1
add net 10=2E194=2E0=2E0: gateway 10=2E1=
94=2E3=2E1
$ netstat -rnW |grep 10=2E194
10=2E194=2E0=2E0/24      10=2E194=
=2E3=2E1         UGS         0   1500             tun0       1 
10=2E194=2E=
0=2E0/24      192=2E168=2E228=2E254    UGS         0   1500           vtnet=
0      10 
```

but for IPv6, it accepts the `metric` bit, but then still r=
efuses the route "because already exists"=2E=2E=2E

```
$ /sbin/route add -=
inet6 fd00:abcd:194::/48 -iface tun0 -metric 10
$ netstat -rnW |grep 194::/=
48
fd00:abcd:194::/48                link#4                        US      =
   10   1500             tun0      10

$ /sbin/route add -inet6 fd00:abcd:1=
94::/48 2001:608:4:b00b::2 -metric 1
route: message indicates error: File e=
xists
add net fd00:abcd:194::/48: gateway 2001:608:4:b00b::2 fib 0: route a=
lready in table
```

now this is not a bug in this patch, but documenting i=
t here so people can find it when they wonder why things are only working r=
ight for legacy IP=2E
```



-- 
To view, visit https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2411?usp=3Demail
To unsubscribe, or for help writing mail f=
ilters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-M=
essageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Ch=
ange-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb34
Gerrit-Change-Number: 24=
11
Gerrit-PatchSet: 1
Gerrit-Owner: Pouria Mousavizadeh Tehrani <pouria@fre=
ebsd=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-deve=
l <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Pouria Mousav=
izadeh Tehrani <pouria@freebsd=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-=
openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 14 Dec 2026 14:25:20 +0000=

Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--WyamSszy5Uw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Pouria Mousavizadeh Tehrani=2E </p>
<p>=
Gert Doering has posted comments on this change by Pouria Mousavizadeh Tehr=
ani=2E</p><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline=
-block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review=
 +2</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2411=
?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: =
none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul=
 style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0=
 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2411?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:<=
/a> </p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: brea=
k-word;">So the code itself works, and for IPv4, FreeBSD is also well-behav=
ed=2E=2E=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wra=
p: break-word;">```<br>/sbin/route add -net 10=2E194=2E0=2E0/24 192=2E168=
=2E228=2E254 -metric 10<br>add net 10=2E194=2E0=2E0: gateway 192=2E168=2E22=
8=2E254<br>/sbin/route add -net 10=2E194=2E0=2E0/24 10=2E194=2E3=2E1 -metri=
c 1<br>add net 10=2E194=2E0=2E0: gateway 10=2E194=2E3=2E1<br>$ netstat -rnW=
 |grep 10=2E194<br>10=2E194=2E0=2E0/24      10=2E194=2E3=2E1         UGS   =
      0   1500             tun0       1 <br>10=2E194=2E0=2E0/24      192=2E=
168=2E228=2E254    UGS         0   1500           vtnet0      10 <br>```</p=
><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;=
">but for IPv6, it accepts the `metric` bit, but then still refuses the rou=
te &quot;because already exists&quot;=2E=2E=2E</p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">```<br>$ /sbin/route add=
 -inet6 fd00:abcd:194::/48 -iface tun0 -metric 10<br>$ netstat -rnW |grep 1=
94::/48<br>fd00:abcd:194::/48                link#4                        =
US         10   1500             tun0      10</p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">$ /sbin/route add -inet6=
 fd00:abcd:194::/48 2001:608:4:b00b::2 -metric 1<br>route: message indicate=
s error: File exists<br>add net fd00:abcd:194::/48: gateway 2001:608:4:b00b=
::2 fib 0: route already in table<br>```</p><p class=3D"blocks" style=3D"wh=
ite-space: pre-wrap; word-wrap: break-word;">now this is not a bug in this =
patch, but documenting it here so people can find it when they wonder why t=
hings are only working right for legacy IP=2E<br>```</p></li></ul></li></ul=
><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
11?usp=3Demail">change 2411</a>=2E To unsubscribe, or for help writing mail=
 filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Emai=
lMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eor=
g/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2411?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Cha=
nge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: commen=
t </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div s=
tyle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:n=
one"> Gerrit-Change-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb34 </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Number: 2411 </div>
<div style=3D"=
display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerri=
t-Owner: Pouria Mousavizadeh Tehrani &lt;pouria@freebsd=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert =
Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Pouria Mousavizadeh Te=
hrani &lt;pouria@freebsd=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 14:25:20 +0000=
 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div st=
yle=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--WyamSszy5Uw=--


--===============6222358048230180330==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6222358048230180330==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6222358048230180330==--

