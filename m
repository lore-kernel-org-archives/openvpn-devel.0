Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C9D606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 02:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LJM14SMd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cnUyhUDr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bK4ZXbG9;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NyGI6Cnf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=usAtV8jlQaBMZWh1JZZK4HBc9YUCOUs+YdosdWK/HfI=; b=LJM14SMdNOjsRRTjqteLp45jNI
	COXJTPuJoinuXHWXSE+WcRmcjViaf6W0g1WUmDH4LM34+TS6RnQTIKVYFxjycDQIx9Uyx/yXT+U/G
	abGC5hCmooyNtdUQ3qPutM+M2u+TF0T/B7iGnXSHVpPvhT6//z8gA6ozusu3rYY3Tlbc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xheSw-0000000012e-1HCa;
	Sun, 27 Dec 2026 02:58:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xheSu-0000000012Y-0PFO
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 02:58:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aolTcZVTVEMrg5FAtiaCm5wQZC05V6t26LPfuExPTPw=; b=cnUyhUDrvEBR6NpmRAXW0af6dK
 ipLtxwUpcv/CweJOPP6v+k08bHvCo4Cpis47jGmMnHD7+UAf3Tm8fasVHrScSoYF4Og01hhoCoxdq
 2MNHhGGkOKniL3tlMtblHEm7vsSR1DvS1Lhy8yR6dLevL6+4zaTWSEv7Plq8eRvyn7co=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aolTcZVTVEMrg5FAtiaCm5wQZC05V6t26LPfuExPTPw=; b=bK4ZXbG9IUKT2Xtq8pZ5NLezEp
 kvmBKFs/kBZwRh7Kaa8+Udi3Tbnr7qIq9CIu366Rrdzg2EzMj9Y5WzWSQgndAiYoJ95M0e9rBZkcb
 pt58y5te/ZGHU1iLg2O0RRKWCW7zkbpVZElvrGp/ixvsHUtcFUckcKMejRVhUHBLcO6Q=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xheSt-000000005U4-1Dx4 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 02:58:32 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so29655465e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 18:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798340305; x=1798945105; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=aolTcZVTVEMrg5FAtiaCm5wQZC05V6t26LPfuExPTPw=;
 b=NyGI6CnfILSiSL+a5DBRFmVjBNARuaKRuHyt6pBibr4pX4OrP5DeGcAqtMeM75SAlK
 F+oeOFMHkQ3gOpMzve0w0kfh7dvLlR400dLLEtquaxUtkZNclwspz00tZkTWFaMjIYui
 BzhodIf3lvC57hcVGpzlNanbhXaJYOGaCfT7pRYNrhQycb6F/d/yt/X6aAzb9qquGihH
 S2Oe4nT2b5z1ztyrIkrD0328/DYUbUFxrNjEYNBUoKY7iera7dzNIblijDy8EPDcBp0f
 SzA3lxGgeaC/4hJbJawoG0aKxkI5FzPl5agYMdFm3m358dcaUTTFrGV/bPGJo89F9zpA
 27Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798340305; x=1798945105;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=aolTcZVTVEMrg5FAtiaCm5wQZC05V6t26LPfuExPTPw=;
 b=XiDtoMRfzVMGKscndH9cxiPwafxuF/Qx5cPPiR8swsET8+Bo9Ziz/U5NTY8yrZ9E8u
 QFekAUwLbkxDwvPlsjRX8tIvwhqoAYWjRoq/MCWbwJH4E4+ckE3OYiwwLdaRENi8PoPv
 khRWi352RykYnpBKWGLbZAvZOJM3Ogl/1kcyU1tW86qjKt8d5IPbv8b6m00DUy7ZDHMT
 T0NPW4lUmt6zoy2E4dBEcQyYkr9KmFEC7bIxK0crht7A0mBJr4aWZUMGjs/eqgpgx/v8
 fgskfLc6+htgyDH51245Fy9Xr8kfTHHrSmRI8PP3bMwt+cbTt02gCxQ9yJWJ4CowOPR3
 tqRw==
X-Forwarded-Encrypted: i=1;
 AL+hErG+gs/Bj8fesVIdCvaQSCP6104OReAJ7wACv/vcFLArVupHDWrF9iFtykgBc+kGR0cYdWe1viKwLtonaaxH@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGmdNCUAH52P1lgQiZzNzmQIvwkI5XKX07oveZxlf6RhEfJanMQ
 iefiEkab3nl6lXKDsZueuO2iixPBXXdgGWyH0Zyt9mhub69GfAexrbMVXk3QFCcKpK0JB+K+TCM
 wjFu8Bsh9PipGfz87Qvta475Lf85ITChWBONDyjZAEdksnWuVTV5G144ikBt39h3kRu6P
X-Gm-Gg: AZFdTZcw+sR1Tq8KFmbR61AjI74G0tavI4XkE3bvcsSvQYjTSwNili0les9bqVPijkK
 KlGk6q9+BMNFYVhhdp7y/Bxj5Tra/oEVFYcFXknBgmn2XXqQt6SkTycWhYfRFIh31blE8HRcUd1
 nfYkI50vr/G2XNM0zOfKACIQb0/YmH6IEEZURYbBy0T9Pha7YyxgyJHuqNvWHXNWoEsEJLSM53w
 bxYVb6r4jAfH2TpREmqGJfaUf8lmF882MzikZobH2UffQlEFIpAuWLqTNhCk/knmCvrhpgLTyb7
 tLhl8iZayJwCiKBq4Lkh/jboGs/c0c0hhAeMfTxo1ymWQG8Imp8+kzMrAlJ40fcaHFScu3bA6Ib
 ZAPCzy7WXYIkNvy2JSiWchaR2e48b9Upz8Yy8grwPVY2rxYxkcjQPNfsHQ/6xjci+qgP1PKcfwx
 RdSdCLjA9IDQjXi7/vuSJxJrr6wF8u9I1b97CMBUVbSPg7h87DX2a74/LSlQ7nCWQTMT1otUP2P
 T5Aa7WxF9wr2/u1mvpk7jaCzs2HKMHwflqbusfwzRZJ/iFlHmop/K6t3LWoL5WwOqrmYJBuok+e
 Q7CSIb3DPObv5rXecUAc5ZWT593otLQ7L0BwNGS5qi0hr3jpANJp6U+UWwemX6ZCzfoBXu020Wj
 smDW0U1tIWK0WzCmwnESu1xXt9XJKhl6RCpAbHMeWjCXA92MLaOoDTocKAYKxoyqrXipusI6K7l
 2H1Cl5dysHiEmfBw5h68Sy7eocUNMwyU2No9HWmQ==
X-Received: by 2002:a05:600c:8b17:b0:4bd:a1a5:d500 with SMTP id
 5b1f17b1804b1-4bdcf8b02camr260641835e9.21.1798340304627; 
 Sat, 26 Dec 2026 18:58:24 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm432357005e9.1.2026.12.26.18.58.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 18:58:24 -0800 (PST)
X-Google-Original-From: "Selva Nair (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 02:58:23 +0000
To: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava?= <camilomendoza.dev@outlook.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
X-Gerrit-Change-Number: 2493
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2493?usp=email>
X-Gerrit-Commit: f4de514121b53cdce4b5b06fa5572ccd76263038
X-Gerrit-Comment-Date: Sun, 27 Dec 2026 02:58:23 +0000
In-Reply-To: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
References: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTQzMDAwLklhYTRkODNkZTBhMThhODcxYzE4OGZkNzE3ZGRiODgyNWY4ZmRkMTE5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <83f77e8b44e20eee8667b0cc75b000f35ea52a5d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xheSt-000000005U4-1Dx4
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: init: do not
 overflow the remote index with "remote SKIP n"
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Selva Nair \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: selva.nair@gmail.com, arne-openvpn@rfc2549.org,
 camilomendoza.dev@outlook.com, openvpn-devel@lists.sourceforge.net
Cc: "Selva Nair \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8679382705273133267=="
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8679382705273133267==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="5Qa64WmtXJ4="; charset=UTF-8

--5Qa64WmtXJ4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Camilo Andr=C3=A9s Mend=
oza Pava=2E

Selva Nair has posted comments on this change by Camilo Andr=
=C3=A9s Mendoza Pava=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493?u=
sp=3Demail )

Change subject: init: do not overflow the remote index with "=
remote SKIP n"
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=



Patch Set 3: Build-Request+1


-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2493?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerr=
it-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
Gerrit-Change-Numbe=
r: 2493
Gerrit-PatchSet: 3
Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava <c=
amilomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-Reviewer: Selva Nair <selva=2Enair@gmail=2Ecom>
Ge=
rrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Att=
ention: Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>=

Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment=
-Date: Sun, 27 Dec 2026 02:58:23 +0000
Gerrit-HasComments: No
Gerrit-Has-La=
bels: Yes

--5Qa64WmtXJ4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Camilo Andr=C3=A9s Mendoza Pava=2E </p>=

<p>Selva Nair has posted comments on this change by Camilo Andr=C3=A9s Men=
doza Pava=2E</p><p>Patch set 3:<span style=3D"border-radius: 3px; display: =
inline-block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Build=
-Request +1</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2493?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; pad=
ding: 0;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2493?usp=3Demail">change 2493</a>=2E To unsubscribe, or for hel=
p writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sch=
ema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http=
://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2493?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8=
fdd119 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2493 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=
=2Edev@outlook=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-deve=
l@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Comment-Date: Sun, 27 Dec 2026 02:58:23 +0000 </div>
<div style=3D"di=
splay:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Ger=
rit-Has-Labels: Yes </div>

</body></html>
--5Qa64WmtXJ4=--


--===============8679382705273133267==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8679382705273133267==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8679382705273133267==--

