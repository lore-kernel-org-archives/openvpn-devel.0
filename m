Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4D6606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 12:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZCwIuP03;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Z/Rl2MOj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Is2sy2/M;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OD3PcFQO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tm0ECPP43kzdQFaWB0nO3KaeZ/3a+y1AqsemaTePDME=; b=ZCwIuP03bBsSR6MHUicLiAGkQI
	Ef+WXb6Yh/EHPkoLug3bshVQjHSkG4k0LNzlSKwZO83MYLbijV9mwLHRBxyLbRjJ8MsYgGyjVenMo
	ILB/Gq8eeubCKLwLH4uOw+ryobuBuz0qKTy1EWrFPSzN0umUIpqtr7GMxRDM7t/GOkwI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfFcw-0000000017u-1FIB;
	Sun, 20 Dec 2026 12:02:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfFcv-0000000017o-3JzD
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 12:02:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Yvb31L2hwZl1NAnqsCoaQ8StCBoxNGgLN3Hkh3fVdio=; b=Z/Rl2MOjHR6TccKXXcovnATsTh
 QGJYtWbh8uJbgA57L50S8aJGSVzsOi2x96ivpYDiwhdz83bU3JQnwFm5y2ZQAc0isifsVyNZ4cjnN
 +n0YwhvBfmArwsU3MwsWbnuuJZzPlQefm+/h/OYnezCDkNSG11Xvv1cfTqj/vyO7IT4w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Yvb31L2hwZl1NAnqsCoaQ8StCBoxNGgLN3Hkh3fVdio=; b=Is2sy2/Mbu1fAF/JXdFArwK0mT
 ihNorW17WxHDfPgaHGW/+J01rACMFZxfgMc6XQex+M+kYZfBGiKfpGGY8XF8Vhl8OanW5y77z2ivQ
 4osPlFQkjnvu7PjNcP/kKIuAVlUTr7UVbn3ORUfkP8IC5xJ5CEH8LyUvR1ncpmtTS5rI=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfFcu-0000000033g-0iep for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 12:02:57 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4eb2bb4c578so2488494f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 04:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797768169; x=1798372969; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Yvb31L2hwZl1NAnqsCoaQ8StCBoxNGgLN3Hkh3fVdio=;
 b=OD3PcFQOKbZOoRZ9Wftbcbn68vmik+gtMvdKXS93lSsr9m1XX8Agyq9B17aD+OEBr4
 qzIpry9Rt9+9iT2V8Lv0I+L2DGjHTzwBEoKseyBowd6MRktaHUQpnCaf2adAr2sSVut3
 pXV20QPluodQrGr2o5dAlpyiA2Ic3P56Nq4EuCzFafMrtthBg47hs5m6UkevfYVxG5m8
 IWQmXiEPFDm52fdgXTdEuuWMGdQ8Yf8soQj3q8VOJFIyG2/8I3NQrBci68/k7T/ZvjKU
 ufstglkDXiS8pEof6sGM1Kg+vmB5QAxNDdPG47CApmPNaTZUoKRLeRkKHodZHkbI5KnL
 APGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797768169; x=1798372969;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Yvb31L2hwZl1NAnqsCoaQ8StCBoxNGgLN3Hkh3fVdio=;
 b=Sfg/ovqqt2s0VltKoA8r7KkZVxehPrQCkf/41EX6HJ/ub7BBth8ACXCHzILcethhlA
 bmUIVwnyvT3+cjVmcfMe4yzVLePHtrTDTCBaX9zBPKtaODhl1jx7XZGCI69xYnuUSwPv
 rE9M6RL9G7N7x8byOVNzDNV4H7kYMOX5+SZBtPeEy6HtQjDuHZ1Zum/V1WXc2v1yqHVY
 IYLBoa4VfrFK72r5jx3Pu1kfIFAxxWkAJrw/R6tuSbqtrAcjyF0k6+hZ6uJYi166kyJx
 FMjSdQE0p7VkxIShru/vX4hk0o4i2c3gTmiKdF4wFUfqCLazcKgIpJBTwxU3aI3djbGj
 60rA==
X-Forwarded-Encrypted: i=1;
 AL+hErEgk5gw+UlyNpgHqQ/vgU5fLYNl5OYIp4yAAp/4QYyBf/Xnph7K9SKGY9hZMikf1gqmAA5M2vzG00gbqEHq@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEbUn/2c8GODpSTyeqZ0/m8MExhewPZBoE2ibdBhknYmMowke+1
 SI1SyKrRrcSBvD3Y8P1oKb47wk3bDGdexDc29r9e+G97dUy9qDiQGiEO+ORoE/2UjBTpIYkEw5I
 4Gu5xTxIQGLT4cvQt+ttVFwg9gN4ZVQVTdQpRwbu7Gak65VZuHgu7v9WqwYAovLEBd22odnRplM
 psY5i29Q==
X-Gm-Gg: AZFdTZdN1y8Bssx5gorM4k1IkLtn/+JwrQ180ikUYllY+za6djiOkbvjVb9gpB7uU16
 MQRGDnIKjhH6uLmhJy7B8bk/gFLvx2yFwPYyzGtarju24GYi6EK8KcZwo6XBJRgowlYekyWwVTJ
 i8QrxSpD9ZTMPPpjI4qJ0+CQI2gJrigV0jc55RT5UngpkgzCo7dBTsCtaj62C9MweAneQ5uWjZ5
 euGL7CFqmtQ3P7rLxFLgMAxVHvvHluox6vzzqya20PgT6IfpD2gssgVdLQ0vv6uaG5s2V2vKo/l
 l2FDeRs1wh49Yd5zE9k4wT5BU9ghXYMyM8orqi1O/e3g9HRB5rllkFv+6QvQvPgR4tSVS6UMDfi
 OHP04ccR5vqHM+AXTsniQv32wRlUo5RvAHfIf66/rVrCBPt0T52V8W0CzQgSajQujSvXrVMVOpN
 IGmsYyFIH7FvmsKBws22n70FWLsLNocGyUfxDyg2ZOOx/LOxQBLnd2RV2/0tUrnb4apOnnfFAd7
 3x9gEXXeRtijJ0W+2cQ9g696j/u/5dXxWn856QkGzOcHs1RrKIXM8OaxdNC0f6m+ncqN9Mukc6A
 aoYoVzitYmULhf9GL+iGShxPbOnmiyHfktYzmhkHiN7JBe3ghgDYMIWOYFmiaNubeIApQ/fPehd
 7C1Qteun8Fxv+fCMlyEDCiWNv+OTqsHom8wj7MD/Iue9I9NuE7RZRcTH5Wzdz+teI+wMf2mki1c
 AY1MnyUg3Yqi1v9QtRL706WTj6dUG+me01IJbV1A==
X-Received: by 2002:a05:6000:611:b0:4ef:8e1d:4cec with SMTP id
 ffacd0b85a97d-4ef8e1d509fmr3651327f8f.54.1797768169412; 
 Sun, 20 Dec 2026 04:02:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef405b942dsm8847009f8f.20.2026.12.20.04.02.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 04:02:49 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 12:02:48 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: 2b4f2f3ba13ab4a17bbefb68e74243c9b56b7e34
X-Gerrit-Comment-Date: Sun, 20 Dec 2026 12:02:48 +0000
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b4153dfc2587bdb44cc2c4b4f6536137a7f6ba8b-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfFcu-0000000033g-0iep
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Bind probe
 sockets like the connection socket
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7592716359215261780=="
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7592716359215261780==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="45XOeJcbIF8="; charset=UTF-8

--45XOeJcbIF8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Steffan Karger=2E

Lev =
Stipakov has posted comments on this change by Lev Stipakov=2E ( https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail )

Change subject: probe:=
 Bind probe sockets like the connection socket
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(3 comments)

Commit Mess=
age:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/99649004_6b89=
686d?usp=3Demail :
PS3, Line 17: are closed before the connection socket bi=
nds=2E
> What happens when probe replies are received after the connection =
sockets binds? Will those be silen [=E2=80=A6]
Yes, a late reply on the con=
nection socket gets logged as a TLS Error=2E I'll have the client drop thos=
e quietly=2E


File src/openvpn/probe_client=2Ec:

https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2420/comment/a53543e3_2cc539f6?usp=3Demail :
PS3, Line 7=
4:     int sock;            /* index into probe_run::socks */
> This index-=
into-another-struct was the smell that made me think: currently the data is=
 spread over m [=E2=80=A6]
Agreed, I'll rework it into one probe struct tha=
t the entries point to=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420=
/comment/025e82b1_1ee8845f?usp=3Demail :
PS3, Line 512:         /* Bind as =
the connection socket will (see link_socket_init_phase1()),
> This copies t=
he binding rules of link_socket_init_phase1() and resolve_bind_local()=2E [=
=E2=80=A6]
Agreed, I'll move it into a helper in socket=2Ec that both use=
=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4dded6a84088=
2d7753d71abb399e7ee4b69a959c
Gerrit-Change-Number: 2420
Gerrit-PatchSet: 3
=
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan Karger <steffan=
@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Steffan Karger <steffan@karger=2Eme>
Gerrit-Atten=
tion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sun, 2=
0 Dec 2026 12:02:48 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Com=
ment-In-Reply-To: Steffan Karger <steffan@karger=2Eme>

--45XOeJcbIF8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Steffan Karger=2E </p>
<p>Lev Stipakov =
has posted comments on this change by Lev Stipakov=2E</p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">View Change</a></p=
><p>3 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D"list-style: non=
e; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"m=
argin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
420/comment/99649004_6b89686d?usp=3Demail">Patch Set #3, Line 17:</a> <code=
 style=3D"font-family:monospace,monospace">are closed before the connection=
 socket binds=2E</code></p><p><blockquote style=3D"border-left: 1px solid #=
aaa; margin: 10px 0; padding: 0 10px;">What happens when probe replies are =
received after the connection sockets binds? Will those be silen [=E2=80=A6=
]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-=
wrap: break-word;">Yes, a late reply on the connection socket gets logged a=
s a TLS Error=2E I&#39;ll have the client drop those quietly=2E</p></li></u=
l></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe_clien=
t=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: =
0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/a53543e3_2cc539f6?usp=3De=
mail">Patch Set #3, Line 74:</a> <code style=3D"font-family:monospace,monos=
pace">    int sock;            /* index into probe_run::socks */</code></p>=
<p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; paddin=
g: 0 10px;">This index-into-another-struct was the smell that made me think=
: currently the data is spread over m [=E2=80=A6]</blockquote></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Agreed,=
 I&#39;ll rework it into one probe struct that the entries point to=2E</p><=
/li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom=
: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/=
025e82b1_1ee8845f?usp=3Demail">Patch Set #3, Line 512:</a> <code style=3D"f=
ont-family:monospace,monospace">        /* Bind as the connection socket wi=
ll (see link_socket_init_phase1()),</code></p><p><blockquote style=3D"borde=
r-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">This copies the b=
inding rules of link_socket_init_phase1() and resolve_bind_local()=2E [=E2=
=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap;=
 word-wrap: break-word;">Agreed, I&#39;ll move it into a helper in socket=
=2Ec that both use=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">change 2420</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display=
:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-=
Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I4dded=
6a840882d7753d71abb399e7ee4b69a959c </div>
<div style=3D"display:none"> Ger=
rit-Change-Number: 2420 </div>
<div style=3D"display:none"> Gerrit-PatchSet=
: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lsti=
pakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>=

<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@li=
sts=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sun, 20 Dec 2026=
 12:02:48 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes=
 </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div styl=
e=3D"display:none"> Comment-In-Reply-To: Steffan Karger &lt;steffan@karger=
=2Eme&gt; </div>

</body></html>
--45XOeJcbIF8=--


--===============7592716359215261780==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7592716359215261780==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7592716359215261780==--

