Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A08606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NCLtfPBN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mczqUCyX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SU23bKpT;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=TaB724Fi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N73WeO/Kfe+CKdf778St0rlZBibTmEnIY3ZhkTgyBWI=; b=NCLtfPBNbQdqEJRoZVMR+P/4lA
	WMPLpuMoRWH+Mh+5BoG6rviUlSBj1FAF7xC3obJ1f+EHTsK2mOIFvNS5/0vYJeXaQMM8Wem9mfU1N
	hsFHij5mdQqVak4Szeu660QXQyXURJBymx+fu+ivg8yN/tm6uRHVCILpCcd821tFUhFI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeYNR-000000006jg-3HXJ;
	Fri, 18 Dec 2026 13:52:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeYNR-000000006jZ-01IN
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:52:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RBdpjGm0q9t54jiXeDORirCiToNmRYJgSInVWKQBKDQ=; b=mczqUCyXVM+ijpnQ8R6oQB+WBm
 VGf9rXax+JwZhUUOVEnJi0DKbLTn8v7dJ2Yt4bmsFFexzkPxiuSwUUxc1FmBJmzBOvYTON5BJSCBc
 9OsXmsTifd6I4y6LMc3z9e4+wRXf0z0pRNz1NsSOlhScOqcu/HeMJ2HM0kEFKarbPzMU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RBdpjGm0q9t54jiXeDORirCiToNmRYJgSInVWKQBKDQ=; b=SU23bKpTlBN/zdy6aj08KJ+F3E
 iffMHa2u5kOexLZnUoV7OEh7jb8okjmXpO6lf1fNY/KzRxTvn9BRipTLje4mie72lJbV+CC8soPqF
 eUBZCl/ggr8dT7lezjXz6do+bUKyDj0kTE0UYzSvZajQ5UVTCXjeRmTSdxR3VzpJT7WE=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeYNO-000000005NH-1atR for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:52:04 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4eb2bb4c578so1400151f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 05:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797601916; x=1798206716; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RBdpjGm0q9t54jiXeDORirCiToNmRYJgSInVWKQBKDQ=;
 b=TaB724FiFcQ4YkyK5lr1pbQgu4S72UsKxe5LqrkLLJPN8+kWLX77sY+/ls6xaPtbIb
 eLJ7SAlXKZ+oJgfZVKetqonRPwZ+MWR9kTiKA0fG2j6CWIB9GRRT9OuuwU/jdRZlVFSs
 QTTSd4+IiJ+Hxs02u8V+y/k2TG63dnk6cLumtdSSHA+jd09bClOFI+IGud9irRNhwLsZ
 NyLY5Y3OgAfHAg9oQGqMSxHth01DRJxEvUpG9qn+9PRi4d3n0UG5D02vxXcEvvPb7NZw
 7q+1pjOCnBhe3i9wJv7xDT6xtiX5HokS9eIk4d9p/WPjcvy1cRe4d9auji8//QdemDDL
 ASdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797601916; x=1798206716;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=RBdpjGm0q9t54jiXeDORirCiToNmRYJgSInVWKQBKDQ=;
 b=vLckQRymm8CT1H+rBNOII5JRaVCCdCB/XqB6NDYYveoabB6BLjnroKQMeefHjnz4zC
 TJ397gFjluCX2jicJm7uoNnyOo/SZh7ZoZYCl6OpAP0o1TrhXLOhG5y1S5IKuODyCIiw
 CgfnuDAmCNjLnaYBrmHdHH2YfhMwVWaUf7BGr4c0sQt0eL0Tmro4gICVYtBnbbUDdjda
 7P4Q7Cv+zgYJFUPOFXH1KTlF7dlLgDl5QI9AePGhwSw9Us3z9BJwk18nQtnSF+g3YM8e
 YqabPhW66cEYawi+tfUA7KaQhzzDgFSsxl7ZFpCSuBYknrP09+SA4YMwb1qzSONIbg/w
 tB4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFQD/ziq09DJDXJftpxlg/kFjSj/W7VWAEyEHTtvq1q9CWXCbNaphz0IpFy7txaOP61YJv3FPaa4VXko2rN@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFGDzmPxtGDaMqYZGCIPETjsPa3Mz3MhHHjuluQ8u19FObpBZUV
 L1bxV2Ng+lVxEIxSClH/n/xjraRDySqi3KUrf8dxSalqO4xGBO1vgb5lTkCGLlW7crZ67TDhOsR
 3iAoGv54jAfbBxEG4/T9gQelKKTrL95xwM/O9Snb7MesZLhGZG5hVoCk+BWr5nAGSi23r7Ge1jY
 Tbieb4og==
X-Gm-Gg: AZFdTZftdMBdMUpgPRoZ4Q6z593FBAsIt0vvsz35bBy8kMixq3R2yz5GFrFANZwbVc7
 PjZnZQQgRPpA2rz6XOfE1BXvDfoCUXgmzwB3cqkBA5vMCEsIo3IwBERqcAJ8dJxEoSgAtQXg2vo
 yZxPckhhqIGcenAONbAwNIu39IKDYzpCvAKkTVpprzs4Ndi7I9sItPNuee3oFd8xujviM4A1jso
 wkH6IyuOCdv516pgSzgQJ8cTENgonLxB5uf1UFEVzlWMRUoziXz92G6TJ3CwajTs9ir8Q9VnxLl
 V9Y4DsD1Ec+TzyfMQcbpgFwrncPOaVdW8rhJVdJxRUbkyV5oA8PBk25hNGO0pywmFIbcv+ptTD2
 VfkMJ8cAkznZ2jPVhqhTO+M3yQdawaNtSvieCcgB0EdN+Wo124dk58NMDa3U4IsJCPtY9fP/J+x
 OZmWiNpD822yEWdITYu1wS7GktVTmKR6nQvclYfjRMz/+XJFBqJpPVeblLpUKT+7YvFHeTxZmei
 DJGLGJJH8ju8mNbk1D3bFhL1f1GQWE232BS44HEo2cWyn46RaDh6Y0A1q/YDWfIi9zc3zX7DXKZ
 iJgXQ+L0URSbbDwROx2uT+shs8yrhJMaWF3lcqCKYIuazK4znHJgBSe3XjXzNj9MMSBkvWxR1Km
 r2we42TkKA0j7d7QkuwD5lvu0sH/ZxneW8MwGSkhmIUyXmFyVst3YsAASNih1be945i++4v9j3V
 uc+rS2vOZBruHJzGo+JbPls8P+2vchxjKyYy1WBtuCWkE92k+hrdLlhIbbcPE=
X-Received: by 2002:a05:6000:2997:20b0:4ed:fd2c:fe06 with SMTP id
 ffacd0b85a97d-4edfd2cffa4mr1867392f8f.6.1797601915634; 
 Fri, 18 Dec 2026 05:51:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327725sm20070584f8f.33.2026.12.18.05.51.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:51:55 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 13:51:54 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43
X-Gerrit-Change-Number: 2373
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2373?usp=email>
X-Gerrit-Commit: 6b35b7267a563bff103776c45e4947c1db18fc52
X-Gerrit-Comment-Date: Fri, 18 Dec 2026 13:51:54 +0000
In-Reply-To: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
References: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDM5NTA3MDAwLkk3M2RjNTJkY2MxMTk2YjU3ZDY3MmZmMjMwMzM4MGY1ZWM5MjE1YTQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <acd3820fde1cb7f79afc503d802e37410c53d258-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xeYNO-000000005NH-1atR
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: read
 the whole SearchList in HasValidSearchList()
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 heiko@ist.eigentlich.net, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7381709346875648229=="
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7381709346875648229==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="P0vADmt4Qz0="; charset=UTF-8

--P0vADmt4Qz0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Heiko Hund=2E

R=C4=83z=
van Cojocaru has posted comments on this change by R=C4=83zvan Cojocaru=2E =
( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Demail )

Change sub=
ject: openvpnserv: read the whole SearchList in HasValidSearchList()
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 4:

(1 c=
omment)

Patchset:

PS3: 
> From the `RegGetValueA()` docs: [=E2=80=A6]
Alo=
ng with the minimal example above, I have also modified the commit message =
to (I hope) be clearer about the problem we're solving here=2E

I hope that=
 makes sense=2E Please let me know if I need to do more / something else=2E=
 Thank you!



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2373?usp=3Demail
To unsubscribe, or for help writing mail filters, visit =
https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: co=
mment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I73dc=
52dcc1196b57d672ff2303380f5ec9215a43
Gerrit-Change-Number: 2373
Gerrit-Patc=
hSet: 4
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-R=
eviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank L=
ichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Heiko Hund <heiko@ist=
=2Eeigentlich=2Enet>
Gerrit-CC: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atten=
tion: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Attention: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri, 18 Dec 2026 13:5=
1:54 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-T=
o: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Comment-In-Reply-To: R=C4=83zv=
an Cojocaru <razvanc@mailbox=2Eorg>

--P0vADmt4Qz0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Heiko Hund=2E </p>
<p>R=C4=83zvan Cojoc=
aru has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p><a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Demail">View C=
hange</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style=
: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2373?tab=3Dcomments&amp;usp=3Demail">Patch Set #3:</a> </p><p><blockquo=
te style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">=
From the `RegGetValueA()` docs: [=E2=80=A6]</blockquote></p><p class=3D"blo=
cks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Along with the=
 minimal example above, I have also modified the commit message to (I hope)=
 be clearer about the problem we&#39;re solving here=2E</p><p class=3D"bloc=
ks" style=3D"white-space: pre-wrap; word-wrap: break-word;">I hope that mak=
es sense=2E Please let me know if I need to do more / something else=2E Tha=
nk you!</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Demail">change 2373</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I73dc52dcc1196b57d67=
2ff2303380f5ec9215a43 </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 2373 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@ma=
ilbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Heiko Hund &lt;heiko@ist=2E=
eigentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Gert Do=
ering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> G=
errit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Attention: Heiko Hund &lt;heiko@ist=
=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attentio=
n: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Comment-Date: Fri, 18 Dec 2026 13:51:54 +0000 </div>
<di=
v style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"disp=
lay:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Commen=
t-In-Reply-To: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div =
style=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razva=
nc@mailbox=2Eorg&gt; </div>

</body></html>
--P0vADmt4Qz0=--


--===============7381709346875648229==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7381709346875648229==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7381709346875648229==--

