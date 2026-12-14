Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C648606A321
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 19:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MBoliSYn;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=l1HDWc9W;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bbKb0J4y;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KRx5gU2g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cKK1hVjc6k1CWxPl9waGw1jR5utL/IvNx6XLgduBrkk=; b=MBoliSYnV+0TtXIkxKBDbexI7Q
	nzu8p92eQ9lW+lCs4ttsqFul+dxo7Ad0F3MXYG5vbaq37a+9d4KyVMEcyVh/0teygkPUKn3/G7tKP
	Kpq43qCPTICHGCZGiRbN7obH3Jzax4zlAmdfh8S/m5ClF7B7kACkhJtzKwVyYzltcKuM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdBpB-000000008QF-1CRA;
	Mon, 14 Dec 2026 19:35:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdBp9-000000008Q3-3MxC
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 19:35:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mWGc+1J5sAExQ2hCJiGOjKFz6TMtdWJ93EOigFTidsU=; b=l1HDWc9WAZIlyQsbKUgXH1U0Nt
 mlqQ22tt1QLM43EkhMVEIyGjewHcUFe2gSt2jWgwuMwjG8R7VnrIzTYj4Z+WbIaaANu48LMEz/wCQ
 CkW2rvabhSJ1IGi0lgfrkcKWg9le7466QpNZ9Ix7VAXpw6SLyNV+TvV0AWKZt9IrgdNw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mWGc+1J5sAExQ2hCJiGOjKFz6TMtdWJ93EOigFTidsU=; b=bbKb0J4y9e0YK5ez9Day7eiCQp
 wby15kekG9OQb89TR/r24S69KkEtSXBvGFZiOKxTTXvTjuO6jbkVIzDAZFKBY8SWce2FzJe0GcChF
 J7Q0ZRA9asdL/vUb7D5bSBfoBPtoko4uQOle+O6SZJuhVoacyAjvrUTwpLuwD2Qcy8Y4=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdBp7-000000005k1-1jCI for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 19:35:03 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so27216995e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 11:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797276895; x=1797881695; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mWGc+1J5sAExQ2hCJiGOjKFz6TMtdWJ93EOigFTidsU=;
 b=KRx5gU2ggoZ+SD7GcnxN9XmjICpFYbLYmxc+rk5iSknxwUBBQKWx47YJFhEzvsxVsp
 jcOqrl6rbPF/a3CwFUkV0mgYdGfow6NBrPYf5WDI4TJX2UvtS5uBVxO5ms7qpEQUQdsB
 SkX7sqO4gXTjuT6DnT/V9RxgrwA2Y8J8aC8Az4kZetxyV4xuTnvb2TTM1rxo5sstLJRp
 t3ZXrGWhWP/yBeTyDvoOfG4w9hveazjAJ+xyBVRCpvWPFXT61pUBYcbCixjf0SdEhRb+
 ZpBlxppim56Cki9F3pDmfXmAXF6rInvt3BmFtdToT4D0jHeUN806TcAbOQOEADNHrnb9
 KvfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797276895; x=1797881695;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mWGc+1J5sAExQ2hCJiGOjKFz6TMtdWJ93EOigFTidsU=;
 b=w8NVTh0FgbNcKNQqskp6Wu2MqTaTsIfLO416YmdOgIKHeTu12KM8fioWkqBbSZSicK
 WmiYUQN/xGX8RW5duoe/oKEld7g9PJfWo7V2xnkbKhcrOkjsXt+w0bQSfG2DNxo+p6Hs
 vut1JzGxQkVY7h7Ga/pXNX3C4p+uvO2kksRm4kEQCGVIgxnGiYOMhIRUKGBr/jpE+ID/
 4AeV4Y8M+9i6HHOFN4ccNpHYho5bZcTy/dhCUoOujeZl7XhiNlpD/Jr+fEsO02KnHXhZ
 +XQky+cn6/5j61ZedbC/awn5GxKNHrT+uOZaFScIUkk2CWwTRPSsfVY3wuIvY9oTzy4t
 12eA==
X-Forwarded-Encrypted: i=1;
 AL+hErEEtb8kif3+98pa58tX4rwGIP/I2YL2A3O5IgXB6Kw0XHofNFnAV4gBAzzl3rALjTDkLAWaQnfZql8PqZis@lists.sourceforge.net
X-Gm-Message-State: APuU4Z90ndEmwr33Rk/I0dPpTtZkqt71fb9+h1XAl97CgXNhUL/tyBhU
 IUq4kJ6yAlxsgtb81NPsl8AufCVtTWW2ANJr3ND6Aq+qeRYgm+WHyV6UCvvSqRs/FDf5IV2z4w0
 kvCPBpzv2pv47H73kWRE4FtS35XnH4NC9n9i+JbFOUR0u8S7Gs8w6W1CVz5DMa27i1dT5
X-Gm-Gg: AZFdTZfc30yREKcmJNPy10ymOXwNoYxp+ZvdNg/6D2/E/ThSYizYhlA3m7BlpRLUXQ2
 0ZS5JTyhizDMgb4Y3b34wul6GtuVhKCUDzKJuSt6IhhvO2OUuVDdJu3eNwM4n8WDg+jzwIfd8pv
 WKPlskFZDcA0nTVVSucsfiSeTa7aPX34ifCqhRuQHhwVEZWGsS6EbXw7/i/GN7nL17IvcPnOiOa
 QbbBOFf62Ilb3mqyDme8hGwGSzaIfPI44xrg8jAZRYJLxc9SmSFq0UFTJwsijy+w/koyIioU28u
 3Npr2yTXs2euJyg7++1SN9f3fuhbCbjb8w5JhMByWpeiJVFQCMK9X8l4l8e8eMI47kdIPTzMJ6J
 1D3QnK7mOHbukIc3eEhM646JNYEkce+JypWmLRGiLDfRl5+lyGHkKdIPwUbgavpIMIy6iXCrb6d
 MYRL331G0hepWae91xUno0mGq4strP5n38Z57GWT7A7R3Ltwj5fyiDF/jHgRB+ykmNNNmm0yfsn
 WIPXGT7/y7Fx9WpXdcTssnnqBYXPAR9VZ+Jw2FHUMS1VpKumJBFkLn9qYSdzG3aMHzW+DC3c4tR
 /Phw+ZOHxVFICW4xbBX8f/KsLAJ2NLg6ynrFEY2BDtL7A0Ycc4vWtMfGhKJpWSX+9cRR7RdHuXl
 4CW1IZ3fVrAsFTtt0QQzFuMhM7X1Szf5K37W2KvMM4QnY83qb3ketibS9YoBFVRqEhgimG+voUK
 7Ehkxe154xC9J83XTf7USC7EB9uHnitHy3hzQ4tQ==
X-Received: by 2002:a05:600c:548d:b0:4a1:d459:db4b with SMTP id
 5b1f17b1804b1-4bc368c4184mr140227115e9.24.1797276894550; 
 Mon, 14 Dec 2026 11:34:54 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b5d08sm17718725e9.14.2026.12.14.11.34.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 11:34:54 -0800 (PST)
X-Google-Original-From: "Heiko Hund (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 19:34:53 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43
X-Gerrit-Change-Number: 2373
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2373?usp=email>
X-Gerrit-Commit: 1df5e2a50dc1386ec2397e099a5e4ae678cad2fb
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 19:34:53 +0000
In-Reply-To: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
References: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDM5NTA3MDAwLkk3M2RjNTJkY2MxMTk2YjU3ZDY3MmZmMjMwMzM4MGY1ZWM5MjE1YTQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e291423925e0b6fdc1a01449a18052f0ec239439-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdBp7-000000005k1-1jCI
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
From: "Heiko Hund \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: heiko@ist.eigentlich.net, arne-openvpn@rfc2549.org,
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net,
 frank@lichtenheld.com, gert@greenie.muc.de
Cc: "Heiko Hund \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1151191472099067725=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1151191472099067725==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4PwAtrci3c4="; charset=UTF-8

--4PwAtrci3c4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Heiko Hund has posted comments on this change by R=C4=
=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=
=3Demail )

Change subject: openvpnserv: read the whole SearchList in HasVa=
lidSearchList()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 3:

(1 comment)

Patchset:

PS3: 
I don't understand what t=
his tries to solve=2E IMHO nothing is broken as it is=2E



-- 
To view, vi=
sit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Demail
To unsubscr=
ibe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
=
Gerrit-Branch: master
Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9=
215a43
Gerrit-Change-Number: 2373
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83z=
van Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-Reviewer: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-C=
C: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn=
-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <r=
azvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerri=
t-Comment-Date: Mon, 14 Dec 2026 19:34:53 +0000
Gerrit-HasComments: Yes
Ger=
rit-Has-Labels: No

--4PwAtrci3c4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>Heiko Hund has posted comments on this change by R=C4=83zvan Co=
jocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?=
usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: n=
one; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul =
style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 =
0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2373?tab=3Dcomments&amp;usp=3Demail">Patch Set #3:</=
a> </p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break=
-word;">I don&#39;t understand what this tries to solve=2E IMHO nothing is =
broken as it is=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Demail">change 2373</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:no=
ne"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bra=
nch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I73dc52dc=
c1196b57d672ff2303380f5ec9215a43 </div>
<div style=3D"display:none"> Gerrit=
-Change-Number: 2373 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3=
 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt=
;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Heiko Hund &lt;h=
eiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2E=
net&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan C=
ojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lic=
htenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date:=
 Mon, 14 Dec 2026 19:34:53 +0000 </div>
<div style=3D"display:none"> Gerrit=
-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No=
 </div>

</body></html>
--4PwAtrci3c4=--


--===============1151191472099067725==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1151191472099067725==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1151191472099067725==--

