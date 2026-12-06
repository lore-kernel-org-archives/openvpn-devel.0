Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700AC606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RPyfwWIe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BQo6s0/q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AQ9RewYT;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=efjNJ+1i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4zZXJktYTqnVyqZ9wkSREkWNzNsdPeMdNZzdJYSSPiE=; b=RPyfwWIe9opbpUp6fgwuJUFQwk
	ewWXIyWf3Tx/q0OKi+ifmYB02A1Hhl47NRo/nYmMBX0HwJ/lTPzMkeWTAGrFEee9hI24UWOQvmU4N
	CiTqiMYhiz1BkvVOjFugPmx7YdOJTyJaci/IOnI4unSVt1nNNuyvZuISl6e83rU/77mc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaHlP-000000002M4-0Vhu;
	Sun, 06 Dec 2026 19:19:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaHlO-000000002Ls-0cs8
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:19:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hSZjfzQZ6zJQdzpzaSQDZYvIqrqqugOnNLaZOTjB0jU=; b=BQo6s0/qIci5L28zaVdNm8UJJq
 OSxqoCjlkd2nqD4Ekaww9usOkyzn+KCe+pRr8GuI8xFHPofyzv1wuO+Pp55FRzQl1XBSWTqR5+mfx
 /34UJy4CT1IR5uAU8H3pULJqGUmM3qD0fwKEZoQkmVWm96s7pJ/r5XeYI3yATKs6m9YE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hSZjfzQZ6zJQdzpzaSQDZYvIqrqqugOnNLaZOTjB0jU=; b=AQ9RewYTfHDdBG425jQ7dV57uv
 czO8S7uXRdqqkVxKtWv/VmISHt9EotTyNJaiQnGV8yNdwG5xoOLHpj2iJBbgkvejrAfnGtIvMPPcE
 ZZB/wtDkjAxy7ZG7Ofo5PhZau/OVyTj5G2IE/GZR8aIvfWgj/f7rgyozRGtlo13T5khg=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaHlN-0000000057v-0kJe for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:19:10 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so26812815e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 11:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796584742; x=1797189542; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=hSZjfzQZ6zJQdzpzaSQDZYvIqrqqugOnNLaZOTjB0jU=;
 b=efjNJ+1ijs4Lrlqx849V9cdkFK5XaFM7isNjnZkxAvtwGsK46M7ow3MjZxDuIRPg7v
 sRk4z5B9HJItCeyLDCZOWmItGfTjyxRBtLkDbakFE5flZEX0NnFCJXsj5J/16ksVZiGB
 7210E4bvmOIw+FL2/dSVprwMUfEHjXcHcnVKBjR2kMaoapHsUOjDoWPP3bqxFgAlwinm
 Lig5eV+9vvmSB9Fb1uKojpP77pmBPWJ4n1rYwRcVHcjONKspDVUWohLZBmuGAkqC7pVz
 E+VXBCp3WPrKdaIwvzgmXp4N0yiOqzI4O8dtawlwIqtezb+zUBTPbJXJWGcMXrK4bdzn
 61Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796584742; x=1797189542;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=hSZjfzQZ6zJQdzpzaSQDZYvIqrqqugOnNLaZOTjB0jU=;
 b=SLQv3ClM/rx+ZG0U3RBnS4FSZ5HKPGYj6UqVi+LiSr3/QXgKp5J7WEUrRj/Ws7eSP9
 sg7QzNmnkQ0yXlNvXQrvzJdoey2Xu3e+BtZAlKZ0xKulJVrlVbTLtSu/4OpAc9Fk/dbJ
 wGyNJKg4LmWRwqMY3VcwgTkX4DE95Y/+6UtPphBeo6Qqf2UAVLONVGVFW+ya0DWMpRWS
 WzGv5M+7nybWTPzfy2mzNV4FBvkfU7TWLUyy976KLAasYqhMTJbIBzLl80eruMoxR3aL
 CPaSSrXHKyTijBRqo3U298N3DhwsBF43k0bHwJQYgLS8jhQ3wKOKURfwnCvX/uSdgKRG
 ofSA==
X-Forwarded-Encrypted: i=1;
 AL+hErHOfoi7B/WRbtBuweMcVcIwl324wRsCB6zV9lpmgn+jCVe56gR6xmoB4Yb2mjLQZRFS+HyXbG8T64NGCFuw@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+b+U4CV3Uj32JsIj37kHKfZlwLVp9na0yXqyN+MGr2VWxIQVk7
 N944jJ79DkeD2mvJUih8PQooFDnX6Axe894PumqpLx0/wkDPGtExmv4I7A4Ml9rjhynTyz4UZ7l
 vm8G41ITjNO/MFQQHOX3hU6qES4gMjTemdJiwrHFpMs77S70ic/nS/6GNYm5GpmfAvY9n
X-Gm-Gg: AZFdTZehLv/3ztamxctKdkOUgl0v1LQK0wjF+uSq5tlZ9pi+euDQdAcGduKF/3Q1Sxe
 AwTmq8upnWADmU4lcfdP2DXYlKE1muPfoj4d9VNjBItT4E6q6V/WD0EoGYbfuBFH0w1HPMWX1N+
 hJaP6XrZrre8WKrl9Ty505QvHpCfoMdlIlGNX9GMFUcFjVJtsB0ai2JEa4/lZAbA3RLLfAnk8Jw
 h+etXLs9AHD7N5bclwV+u9Ls2XG8/JxWSWKVUQi5dyaTjeDVrmDrjTyQkhyaGIKK97e880BgMX9
 MzCpi5vACYfxhgQSZ1FNisFgRmjYW+v+R7Je1sgnL7ZKcwjyOwlPXhJMRBX8BsuyPHYrxyXVh+H
 07f1QNc+Rb5d8ZVKsFhFmzAuemrAAgwBxb8BB7x0dxh6rtHxPrj4w+T4NT2eCX9OmVL5aZ7WRfN
 cCzt5LMb6Yx+/MYpTMweThRp9eEaRLAAdKgkn0Iqf5k5yJJy+ClivEe6CsX4VzLODMDODIzCl4+
 U/3T9bFOVXNJj+26G07bHO5ATORF3D+NdUkFU5nVX1NFZFg3aiJ3taUdctmEMp+PB4trTmDdtER
 9NdENotctcdfX0uKvEFez0ZeHW1XTzThWw/F03l/eB1ApXfiL3gaJIgdR32iAMUOqu4vS6m7vvb
 wgAviqRgOaAlwOqGdWmn8gvBMv8d2ygz6MAkwexepPC76dELwGyqgH8SFDca91ieJfdgpsJjOpa
 3yF4CpU0y3ZKB9lA==
X-Received: by 2002:a05:600c:628b:b0:4bb:e92c:f0ec with SMTP id
 5b1f17b1804b1-4bbeb8dc4b0mr178865595e9.19.1796584742480; 
 Sun, 06 Dec 2026 11:19:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf172107bsm63356775e9.1.2026.12.06.11.19.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:19:02 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 19:19:00 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45
X-Gerrit-Change-Number: 2412
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2412?usp=email>
X-Gerrit-Commit: 8162600d0bfd3b62f07345ef5bd12a9348e701c2
X-Gerrit-Comment-Date: Sun, 6 Dec 2026 19:19:00 +0000
In-Reply-To: <gerrit.1796583877000.Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45@gerrit.openvpn.net>
References: <gerrit.1796583877000.Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTgzODc3MDAwLkllODRjNmFiMDFmYTdhOGI4MTJiMmM3ODViOGY2YmJhMWFmMmVjYjQ1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <980b118d4c0c4c9b71b9e3c90c8e2f73c51ddb3a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaHlN-0000000057v-0kJe
Subject: [Openvpn-devel] [XS] Change in openvpn[release/2.7]: auth-pam: fix
 build of searchandreplace() trailing text copy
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2981361203528667100=="
X-Spam-Status: No, score=-2.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2981361203528667100==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2AEijVeQGJY="; charset=UTF-8

--2AEijVeQGJY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2412?usp=3Demail )

Change=
 subject: auth-pam: fix build of searchandreplace() trailing text copy
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Co=
de-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2412?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: com=
ment
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E7
Gerrit-Change-Id:=
 Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45
Gerrit-Change-Number: 2412
Gerri=
t-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ge=
rrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: G=
ert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-dev=
el@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razva=
nc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>
Gerrit-Comment-Date: Sun, 06 Dec 2026 19:19:00 +0000
Gerrit-HasComments:=
 No
Gerrit-Has-Labels: Yes

--2AEijVeQGJY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>P=
atch set 1:<span style=3D"border-radius: 3px; display: inline-block; margin=
: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2412?usp=3Demail">=
View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2412?usp=
=3Demail">change 2412</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2412?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: release/2=2E7 </div>
<div style=3D"displa=
y:none"> Gerrit-Change-Id: Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45 </div>=

<div style=3D"display:none"> Gerrit-Change-Number: 2412 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> G=
errit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Do=
ering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> G=
errit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt=
;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atten=
tion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"=
display:none"> Gerrit-Comment-Date: Sun, 06 Dec 2026 19:19:00 +0000 </div>
=
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"di=
splay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--2AEijVeQGJY=--


--===============2981361203528667100==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2981361203528667100==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2981361203528667100==--

