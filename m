Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A92606A336
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NGZRCL9r;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GwddGTtg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=m3IfI8u5;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OZn9upPV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M+E3rP57p3YUKh2O3j5Hw+J+L3kz9MQ3oWs/lw+WKbM=; b=NGZRCL9rF8R4kNR4SaFsgBaxNQ
	cr4wzCF7fuKtOvxeaJDcPanx80opXQ51kDFWqIX+DfyWqTkydBFpjmZNKlV1BAmIoiVmWpH1k9JGE
	b22ejGS2yzGQGEsyQFLHdNjOR5M1AYPVdsSELN9mijICfwlMxL3EqqwyRPaxmo4eFU9o=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfcmp-000000006VD-1Jrn;
	Mon, 21 Dec 2026 12:46:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfcmo-000000006Up-0HlM
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:46:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zwDfyt6jM6QaUWj21g56qLPEsQmrVCyfk6yHqhmBDvw=; b=GwddGTtgiqZnLYtVQs6rVlWGtG
 lVFFheuQDG/VzGffiypM77cn1eRD/coa+fLwIDB8ZOUHaPAZD/opIhLToDIlIUm675eMg7rUZuy3E
 /hZK91TtF/kTKPXNCV9ao6P5tyaPf37+TOqfGEZf9GYezA/kiwno6NZK2CXkSvhuCYl4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zwDfyt6jM6QaUWj21g56qLPEsQmrVCyfk6yHqhmBDvw=; b=m3IfI8u5v/hvEYFnSUCc1s2P46
 zsQBi1Z6EpvbP+k8+mluy50txOAe1q/ZHyAJXgENKaIAPSsktirM/U5VClp2L47HgqK2sNFgyBXnN
 rNtCbGvrIFrGAoadfjnlUkJpzk2xPr9BzGKJNgARyy72/ob2guCxXOyOd8Lfn5diiwXA=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfcmm-000000001Gj-1xf8 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:46:42 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4ef78b685b8so1262002f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 04:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797857194; x=1798461994; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zwDfyt6jM6QaUWj21g56qLPEsQmrVCyfk6yHqhmBDvw=;
 b=OZn9upPV1ZppsosRIiFhmnW9Hp0SLCXSJ4PQkHH1b2E5jc5k6PmDZRr8CHTcLdvPeN
 I/AVoleZHLxT8BHXuVr3TYNN9pFndGj1akmX0WfVS41w1uKSWBjrFY5UsOXF1WA5vbYT
 amcsRbFEn0jP+fzhJuAPKBfesSaj6+fNg7XMCB8YMbnZQyV2MBSVyzD96VqETgCRJI9p
 mWYibhuDCI+z793WloXiksvPfsnInbWElEkmuvu+urJZqhRHTmagVCjzyPJsmKAY6BKS
 xLK39zIPTT5eAEVw7UiDctXItep9Y6HTe1T/kIAB4/bJBf/DDInp4gEc+W3aAu2vY9Fd
 kCjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797857194; x=1798461994;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zwDfyt6jM6QaUWj21g56qLPEsQmrVCyfk6yHqhmBDvw=;
 b=yzw271/rAGyOC32PS+UeTIHMcArCZMmUAg8A3sRpZBNwrQ+f70ro2o9Mh1p+38+pys
 kiQ97Xx88zunWmtdaRTCOE+EY3rRwDARp+mYONzu9+HwHguXVF/5Zxb1tFTuIrGna+Fe
 ILZYqbqJWjjKrH3ObKWnPvhlhKTxJMMXEhCj6opKSmRvAPaG0bl5HemQgBmxSs0zVM/1
 n7TA0OZprSrHwwQvZOcj8dwga5VTjInJUQojC5M/iy7G4ZOkZ/aPrWiYM2dXRoY5W7BY
 u05580ruwBFZXngTnX8LgM4Pt/auL9TgL1jpBnLuLIPbu3IilX7OvNhy5MbMcJ6v7gYB
 gi0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGPKdVAn6QqwyOrFtHUXx+QCgj9bSiTaAQ+1u4wAOlqBOucxtPS2WOkZIMssmF0QCaIJJe/Qd8PGDj69EzE@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEXCNnOXlEyqDyp/1yQsGOhEYfVToas+5aTUyAtjn8GVVg8fA67
 qKwzL2+fNo2VKh3UW/M84C64FSbGdjwwqzP3ac4Pxj2rFJ/uc+qjkOCvZxzbrIQV93MEqvMlh6a
 KcT+oEHeeiTe4cIq6RyXl+eUeuqPR1zYDjnqiodV7VhKAZXv7kpIjtE3TCM8m96G9PC3KFkr7Qj
 5gkyw4oQ==
X-Gm-Gg: AZFdTZduMLoMzx30XkKV49R1WRS9QptykV41HJh8hevqdpkeh9ldVdENHkvZILWamAh
 3kQMv1Yp+1PfuYQNuhbS1Q/9R3aGgNpiFh1Fx+V2mIzzyi+wBYTOgtXXyiHxIgBALR6ZK+ZbuCR
 L7NCPy3rTT3NlPwIHwMfXJqu2u0Nx5u0/7b/sgTra4A63TJlRN55JTK1Qqv4U4bzNWMlZo3Vkqq
 Qc+clV4n6tN/e2KTrfghDpDKolLcfx6aAdCHi1LGxy9ZDZkiGw2FxF9zBZ3Bntq+/nASTk5fdXZ
 7wc88EHumfy7aq26toE71OTAY9VA4yeaVEhDRhe6dddRjc2z7R5JIcx15Gya9UNA8vHjJUe+HF2
 B4F5TFn2lRd8zLwwORf3KNQQGJBNbn1r7cCeoNyVnYZjjjHsOILeU7k9EPCzTWACQUq46gKauW+
 MjWLnCnfscjvxaZBFKGmbdeMVI17MfI3uzeZPWJ6qE0gKEKlaid/e9Ox6KSkmq2iQz1gc2VoRKY
 Abipw14RuNm3VjGOZ2l9Cv+mZkMK91a7m3pZTyeyvyJnImutn5whun2fNTKn51uKMUf3kEGvyBE
 zlLzrGavBzAvjYrclNUZ7HlTATE7bM1285i+7rJfF209HlI6vJq6lQHa0Ttr5bbIL6ystEycGT2
 DR+e5V1VIvEEisuJR2KEY08cb8lSUlxPlUt+vzvMpaTBbA0TkpEJ/6G/qNC2RiAo3jEBxpgmQkt
 ubDrpNeAsJhaB59WX/BgDOXnKHJALMUK9c/mXhkA==
X-Received: by 2002:a05:6000:1842:b0:4e4:1237:b0d8 with SMTP id
 ffacd0b85a97d-4eee1ad6f06mr12805189f8f.31.1797857193598; 
 Mon, 21 Dec 2026 04:46:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa439c8b8sm12806849f8f.19.2026.12.21.04.46.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 04:46:33 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 12:46:32 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: 12c104bae3f3f507b8e647566eb1535db4aa9f3c
X-Gerrit-Comment-Date: Mon, 21 Dec 2026 12:46:32 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c41d07c28b343bf3aeb4b97e0e30fc794d76fb95-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfcmm-000000001Gj-1xf8
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Keep credential,
 key and config file contents out of stdio buffers
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8900735684925538901=="
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8900735684925538901==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="7hOfE4RSoAA="; charset=UTF-8

--7hOfE4RSoAA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Hansae=
m Wi has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change subject: Keep crede=
ntial, key and config file contents out of stdio buffers
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(2 comments)

Pa=
tch Set 4: rebased onto 2451 as asked, no other change=2E With 2451 underne=
ath, user_pass_testdriver (and buffer, misc, options_parse) pass in a clang=
 -fsanitize=3Daddress,undefined build with ASAN_OPTIONS=3Dsymbolize=3D0, an=
d LeakSanitizer reports nothing=2E My reading of the PS3 failure: the new i=
obuf changed the stack layout of get_user_pass_cr(), so a stale pointer no =
longer kept the gc_arena from the M_FATAL path reachable, which is what 245=
1 handles=2E

Patchset:

PS3: 
> clang/asan builds fail running the passwor=
d testdriver [=E2=80=A6]
Fixed by 2451; this change is now stacked on it (P=
S4)=2E


PS3: 
> Please build on top of patch 2451=2E
Done in PS4=2E



-- =

To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail=

To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eo=
penvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Proje=
ct: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I69b33fb29ea91fa010430d=
e3ae357608fc780ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 3
Gerrit-Own=
er: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ed=
e>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC:=
 openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <g=
ert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Mon, 21 Dec 2026 12:46:32 +000=
0
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Comment-In-Reply-To: Gert Doering =
<gert@greenie=2Emuc=2Ede>

--7hOfE4RSoAA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Hansaem Wi has =
posted comments on this change by Hansaem Wi=2E</p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Patch Set 4: rebased on=
to 2451 as asked, no other change=2E With 2451 underneath, user_pass_testdr=
iver (and buffer, misc, options_parse) pass in a clang -fsanitize=3Daddress=
,undefined build with ASAN_OPTIONS=3Dsymbolize=3D0, and LeakSanitizer repor=
ts nothing=2E My reading of the PS3 failure: the new iobuf changed the stac=
k layout of get_user_pass_cr(), so a stale pointer no longer kept the gc_ar=
ena from the M_FATAL path reachable, which is what 2451 handles=2E</p><p><a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">View =
Change</a></p><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-sty=
le: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p sty=
le=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2448?tab=3Dcomments&amp;usp=3Demail">Patch Set #3:</a> </p><p><blockq=
uote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;=
">clang/asan builds fail running the password testdriver [=E2=80=A6]</block=
quote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: br=
eak-word;">Fixed by 2451; this change is now stacked on it (PS4)=2E</p></li=
><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4=
px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?tab=3Dcomme=
nts&amp;usp=3Demail">Patch Set #3:</a> </p><p><blockquote style=3D"border-l=
eft: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Please build on top =
of patch 2451=2E</blockquote></p><p class=3D"blocks" style=3D"white-space: =
pre-wrap; word-wrap: break-word;">Done in PS4=2E</p></li></ul></li></ul><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?u=
sp=3Demail">change 2448</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2448?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2448 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Comment-Date: Mon, 21 Dec 2026 12:46:32 +0000=
 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div st=
yle=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:no=
ne"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt=
; </div>
<div style=3D"display:none"> Comment-In-Reply-To: Gert Doering &lt=
;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--7hOfE4RSoAA=--


--===============8900735684925538901==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8900735684925538901==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8900735684925538901==--

