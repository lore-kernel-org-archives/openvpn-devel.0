Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D34606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iR7r4F91;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=g9gn3Xys;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WlwL7JFe;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KqBYlLfk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=faUYGm94eoZRLQEGHYvz1psuCrOwPDx2TV3FnTaaQQI=; b=iR7r4F91ZH6y4Aqre1W73bzFYM
	ueODZmeia1H4f5iZpGWEUcKmwj21byDzBWqScopSTFU1z2OkBbpKFNRJ4BDF7WIlpXPpBtwusL0Zx
	OZokkNpSXgHo4hR5kuxIf/SR7NEz0BQI7n9VfpysHGSEKkE5oLBrxDqKCG/keI5qFnRI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xacAV-0000000083E-0Yzv;
	Mon, 07 Dec 2026 17:06:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xacAH-00000000830-3Ukb
 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 17:06:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MlpS+vxV+1jDN7dJXTiwKMtWZuEq94tT6UTeQ0tnQN4=; b=g9gn3XysxPQ1wcsW4+kNGL+vgQ
 P+5e3wNWvjxE2WO+MZcfNaV6O+GmtDgZXo1+AB0N1Bbu2aymxLI3gZYdwG0eA/oeQmHHHDI/pRuCG
 UDZpGkxVCAPpYrp/1rIy5CmF2TCukW6rvtBduqrCDbK4D0UsvqxVvRFoTjnxGSYPbCSw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MlpS+vxV+1jDN7dJXTiwKMtWZuEq94tT6UTeQ0tnQN4=; b=WlwL7JFe2tGsZ4Gq1dwP0TCcxU
 xCloMSzYauvgkBvBFlKTuC8qXp2TVGL6HfFoIbYhim2aZJfsa/h+y6/FxcfkZ+qLPyTcCiO54WKPQ
 Lzp3NmT3Ld51zLhJV0jahwL7GO1l62JB8i8T58OWatdH+DQ7tEGf/qv0inRCTd22ZVpk=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xacAF-000000001pI-0nlI for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 17:06:13 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so2705621f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 09:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796663165; x=1797267965; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=MlpS+vxV+1jDN7dJXTiwKMtWZuEq94tT6UTeQ0tnQN4=;
 b=KqBYlLfk532LLJbCBWR82LHothYy9/6oj7vm/jMrDT1J09fJbu99hyv0Cn+PmkH7+m
 UUQ/AqrEWtlInX7waM0ZybKONboOHcH3nhQKwcB/zfIqjEzBN0z/N0CW8BJr/+Q94JfC
 4GnpDkiA7C8yYQWgnFpakN3DxF8Lez+RqczYjUKazsuCCVHU22JwZwUOr4Hu+9lF/m7v
 dFH4QzSfMYSWr8Bp7hALTHR2lYieIsl81SQrSR+GLPAqU+ckKFIW6mWxn8qvuQ5WOI6w
 blcXdnx00ZHo1wUm+oXvtplVfEaGnC9D9QUiiR5ztB6usjZpNpGYBgSQf+X8OuGF/DPI
 M64w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663165; x=1797267965;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MlpS+vxV+1jDN7dJXTiwKMtWZuEq94tT6UTeQ0tnQN4=;
 b=GzGQsbKG1A+gSDOqLRHSH0auI+p/J2Knrn7Tad5fCOtLYTsw3U/h1iguMwu/KvcxTg
 vgA3X5h3KKdP5bijtJo0KlEClE9mlBuJ3z9En6l2ERvYnFFhPHvXxCTveOoGxOgNy67w
 xOTJgQXBV47kj1Wbu/p+pmJ0bnDhIWhnyMEoUHbyQQA6DmNjAvuBKYfIgrnyX0qV1xSt
 P9uKiKA113pUuTAauX+OCzW607d7cKS0dnzNm8vYKVYyquxNgWXDIHk74pzzFhP5wqS7
 oSVD4dnJfMlrmSQEkz8KQ+e4ZLElIXA65WhiW+Pdo5/jTS8rp6+NxxdPo0Z5QHwi1oMC
 i8Lw==
X-Forwarded-Encrypted: i=1;
 AL+hErHWxtO0WpYY2r7WiXpvwe1/4cCJDNMxcMIDhA42d4bOEM0vXVtoKz23OjTzhVoBKL/lVOl94ykSlRirmW30@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGJr321/dL3f9EoNwoyT7oHhQlOt35M50oGMuhWNM9Qh+B36Ao4
 L3FlUyxJBMUWrJPMT23R0K/0+izFZn1CBbcQYZMdIgbQTsd8utGVD86fIIEhUIJzDBxA8sHM0xe
 +znAj+BkHgwXjEZZF43iAFT1pkXCuGGHgt9rV4MT4HjnGbuuA/QxbRKbz1jBcx9xZlytqpXQOsd
 isfkkuZA==
X-Gm-Gg: AZFdTZdIR/smzF+bfdXM0c9E5nfpMg9nmG7wX3/mkqf0wn+FN2buzic7zAPx41f+yCX
 ktOWSLXOVC7+lTz9wrUV+9pYAjkC/k07X7DPzscxZ1BkQWGCouIDFHeJULEJzndW8PxO9BbR5Z2
 4Gjql4xz/9HFZCrUB7BjVHKzIgm8PJBreldqLykl5xdKZF7J0q+6acJxU+oCGbryFvUqORGJyfB
 ZgMW0dF55N/PQta66S9Y/g7oNGTfInAkdGQxMePANcdYUeg6J5hoMze2XnBT9tOkb/GIMsLFsgb
 CyTnqNP9mGbzDPZxgRAHF99AAAx4HJXGsjYXEwU41Wa2TACp/xdGWOLArJfjIWzFoxvYbkX7oId
 IYQ9is68EapW+opW0OAcN8uo320Vp14aSp6EGYug7rx4qBxoSZyWxqUB23MlKvX3f0e8TNULFEb
 sAXaiszhJNzfvW1mxfhhqOiYrxK73AFj9n85KDGT2NITbj+vPaTbEShIJBRw15UT64aB37ZZHrj
 3FC4hMVWEhppTokVo/bBCpdluBKFYTuYoSQQSXUGsAQlIzuYbjN80D5WdOUJRHj5HsVaGEKgvvD
 3Q4azn+X+OYrPBu/wIXKoEAm6jjQqyqQkJkFdELLYi4eRhX6H4f6dR+Yqk678o5665Yay2FhDe3
 55fW7y4AN13tRo/4iGe+Wwm+d/cqYRZyt+2613mJ8tSqMiK0wmZicqydib146aYfj7gwTQYUoh8
 8WCJG8j6kxTm889A==
X-Received: by 2002:a05:6000:4b1d:b0:4ce:2986:5442 with SMTP id
 ffacd0b85a97d-4d1e8cc35f1mr23620867f8f.16.1796663164186; 
 Mon, 07 Dec 2026 09:06:04 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d22sm27109962f8f.39.2026.12.07.09.06.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:06:03 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 7 Dec 2026 17:06:02 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I24744f5bc1b036e8abb9c1ec3cca13124aead441
X-Gerrit-Change-Number: 2115
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2115?usp=email>
X-Gerrit-Commit: 7ceecf8dbb42704ac7a32d60cb3f63b7315975c1
X-Gerrit-Comment-Date: Mon, 7 Dec 2026 17:06:02 +0000
In-Reply-To: <gerrit.1793747232000.I24744f5bc1b036e8abb9c1ec3cca13124aead441@gerrit.openvpn.net>
References: <gerrit.1793747232000.I24744f5bc1b036e8abb9c1ec3cca13124aead441@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzNzQ3MjMyMDAwLkkyNDc0NGY1YmMxYjAzNmU4YWJiOWMxZWMzY2NhMTMxMjRhZWFkNDQxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <387983de1e5f7ae5be6ab005d74d9780831481f9-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xacAF-000000001pI-0nlI
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: let
 workers clean up when stopping on error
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
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4250499084595516989=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4250499084595516989==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="TXDqM0FNTow="; charset=UTF-8

--TXDqM0FNTow=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Heiko Hund=2E

R=C4=83z=
van Cojocaru has posted comments on this change by Heiko Hund=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2115?usp=3Demail )

Change subject: open=
vpnserv: let workers clean up when stopping on error
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
=
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2115?usp=3Demail
=
To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eop=
envpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Projec=
t: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I24744f5bc1b036e8abb9c1e=
c3cca13124aead441
Gerrit-Change-Number: 2115
Gerrit-PatchSet: 1
Gerrit-Owne=
r: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc=
@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-=
Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: M=
on, 07 Dec 2026 17:06:02 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Ye=
s

--TXDqM0FNTow=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Heiko Hund=2E </p>
<p>R=C4=83zvan Cojoc=
aru has posted comments on this change by Heiko Hund=2E</p><p>Patch set 1:<=
span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pad=
ding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2115?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2115?usp=3Demail">ch=
ange 2115</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2115=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I24744f5bc1b036e8abb9c1ec3cca13124aead441 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2115 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Heiko Hu=
nd &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Comment-Date: Mon, 07 Dec 2026 17:06:02 +0000 </div>
<div style=3D"display=
:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-H=
as-Labels: Yes </div>

</body></html>
--TXDqM0FNTow=--


--===============4250499084595516989==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4250499084595516989==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4250499084595516989==--

