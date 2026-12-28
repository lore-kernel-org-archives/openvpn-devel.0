Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F23606A684
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gkgo3bDI;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gTplt0S+;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=G5upTjKw;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FwQNDAwZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UCINIxk5y8H9lbwCKdH9WMF0c/zIjBx7xwYmG9FaDA8=; b=gkgo3bDIOG6DOOj3yswdpFXojF
	iFTSCRi7pOpwsKa8EKKoiVyicPaN8cjEjkDVqRBIr9tf0//mr7CHo3ggxk+l9Fw7LVdziOT1Y3uKG
	yBAXcB95jec7ok/JDkaQixs6daGYiik3QshdVHwuf5U4sXL5C2jcclQUB03LCgAF0g4U=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xi9Bm-000000004w9-0ghj;
	Mon, 28 Dec 2026 11:46:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xi9Bl-000000004w3-3872
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 11:46:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bRK2+xqNnWa7juG5Fj0CApZrCTQCFfIgYKN+/NkA1/w=; b=gTplt0S+XOLtJXEl/E6cXB7SEG
 VInC7tsncd0TAPcb2JR3YFD+BpwkO63860DqvkXza2/GaVdyvgRoESyyZt+fns6Po0QXp82U5dbHz
 YQ5gPE9t23f+gt0zH09Qjfzi4keIGtI7J/lQQS26ipzI1jJJSL62nWjwKVwZUPTw1rxo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bRK2+xqNnWa7juG5Fj0CApZrCTQCFfIgYKN+/NkA1/w=; b=G5upTjKwazc0gkqsfS9WlOInMy
 r9z2+o0xhjojMC0Nq4m7Uoz2ncWXj4QEu3vf+6tEqTRWMW3p7OY3h2sebSvC2LTdS7CPyVKjGWwIT
 ZfZc+hX10bx49Ev8UeBIUiinOZunb4tzAUAGHXGu2uxOryFCEahsUwyIy8XqmstB8lG0=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xi9Bk-000000008B3-01AK for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 11:46:53 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bdb10988eeso41192575e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 03:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798458405; x=1799063205; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bRK2+xqNnWa7juG5Fj0CApZrCTQCFfIgYKN+/NkA1/w=;
 b=FwQNDAwZWQiE+TDyb6b9BLZiRaYMr94dri65QItXFRenUoORaavseSl0CFvXMpj1C7
 K7fmgPng9vnDQ24uqACUkooYxK+j1gB/vKU/oYh7g+Rx9T42Q20Fm199hCC6EV4axHQT
 XV6kIu5dfctfLiU76wDAhaCaRE3h//KUJa2/1EcJ432VdjdxnUPyPQbkPAK9MPq/f6uC
 hlQwkJrHc1TJ4+R5FJKYBfsV4VPaErI4A2On2wMNbXabIQmdgweCoI8RLIopdfDBzEzP
 3Q4sdttiVFHuaD7t/0NiP6CUbooIkZfKDAV9rrFLwudFfAbBxKqEk49KNPbeb0r8QzZ5
 Dleg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798458405; x=1799063205;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=bRK2+xqNnWa7juG5Fj0CApZrCTQCFfIgYKN+/NkA1/w=;
 b=LBOY/ClOxFIGTHsvA1vks0frjeFGIDQTjemp81PouxSxvoBOxkidluxvovsnf/LjKI
 M7XL8orbTKDOk9X47AKIMlssj7XBrAhxXYCBIBNcK6hY3ObeE9nV8eADy36OezZ+3eS+
 e4N3Ck5FlMMtoR0RpZxdvNN5v3QmyGmDWznHTC2GkbJmU7tfh44S5MHqBhlmkc3NlNV+
 krJ35bPfbcRB5N0PKLj2Ie0i+KGW0MFWASbW0yRSExPBumaohlairTcRUnBz0P8oyWtF
 PLnnm5hWpxm+Fj7RLQFHbGOhmcCqLwY2HRGkymxbd8tV9BCxna/A7xP29qq00tubcaAF
 xW/A==
X-Forwarded-Encrypted: i=1;
 AL+hErGF2d45V2x4uDb7UZK+M0FuPhPi6AX9gAaUlz98GZce2XECepg4Wl2+4sRpYF5GSJkM4lZpqmMjkwgxZKRH@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEQdvV1nMiLZNYBAo5aTfYdb8qQ/BnQ3Vl0xFc6OpapsCReOIPF
 dAy94JtLf+CxlU8IMIzUaWsQxD8TN/ccatbPNTZqUmI6rZM+VedmFiISw4u4W+llanpop7yis9U
 GlY/xSf8j4i7JqgIDEeY7Kjd/AzevcCudNvZrM+J6NSyUGKnLxGHResoveoH7sq05t7sNvOWQmK
 RuPCm3Sw==
X-Gm-Gg: AZFdTZfJ2rbdRfyNVm5VZBhOLR3X3aXrF5rY3bNk9xk0T1zhAue78GASuE6QjYbNlUw
 /6jKuL524zNgp0ZJRXgLDpQjHt4Dcx02JLthZgyM2ummHgiwOfZog7NVcPny3CVceGdh4oiACZX
 16XnCNK6uJz7zbsIwwXCnfoOsThTb3nXwDOexm96HSDbdoacr1pzO7UZwbp96A9BFnj76ZUgvoa
 TL/64WjPCw5GJIm1ZcAC/cnEJg2nUmeQpTM3xrwevwTpTh94gAwuS09oQYHs+jGDiOxcbzgt8L1
 lkqpEqnYtLuRccUes5sw//3TLfwT+/TJrn4nOXc5VGpIBUAb87Nr4Av9e3LgR1u1IxYG5gpssSK
 CXzXKABwb0dj+UDix8av/dbev6gj31DAwa0J3cmkOGAByYxdNuYsprsJPsmnmybUN8T7NfGcqb7
 TiXKPJ/1JCNet2ijUUe+a1CBTJusNq9a3Xn8l+dehhZvyrRyRdLkfYL4jsG+IsRfuLe+G3jNgdf
 VaZMVLDTHrzGlNMtAoXoIq48xprOjdK8bey+nxwJ87eewTY4A+8H9XMApFZe0uZ+14LIbizeRSl
 A3UHutzKHkgDlHTTmjetILm3DhdGzTRUO6P2qTOaedK2puDAemQdV1xzMf9fiLog3xpVdgUjeXK
 LhMJgoc8NaHocighICn5nw0TvCPWnJ+Pj7m41unzTZ6r3Vk5FhBzn23scQL7lywroK7dLOqVBrN
 tOZ7IC5NodkgARpxnOGUfjTzjsxpUKovmp2lbTWTM=
X-Received: by 2002:a05:600c:e41a:b0:4bd:c354:3892 with SMTP id
 5b1f17b1804b1-4bdcf85bb6fmr259302825e9.2.1798458405257; 
 Mon, 28 Dec 2026 03:46:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e47cc58sm34361397f8f.36.2026.12.28.03.46.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 03:46:44 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 11:46:43 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
X-Gerrit-Change-Number: 2497
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2497?usp=email>
X-Gerrit-Commit: a2b4b21c210e0b62858d334a95d25774f55e0f06
X-Gerrit-Comment-Date: Mon, 28 Dec 2026 11:46:43 +0000
In-Reply-To: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
References: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MzI0NDI2MDAwLkkxYzJlMmE5Y2ZlMTNhZTdiMzJkMWVkMjdhNWZhYWQwMGU2MDM0NWZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <dae5fb346a827786fcaef25fbec7ebf69aef7737-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xi9Bk-000000008B3-01AK
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ACC: ensure that
 base64 encoded ACC do not contain special characeters
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4809340423824023244=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4809340423824023244==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="8CkY+NQlhTU="; charset=UTF-8

--8CkY+NQlhTU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: R=C4=83zvan Cojocaru=2E

Arne Schwabe=
 has posted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2497?usp=3Demail )

Change subject: ACC: ensure th=
at base64 encoded ACC do not contain special characeters
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 comment)

Pat=
chset:

PS2: 
> Can the newline case actually happen? `extract_command_buff=
er()` already rejects CR/LF before we get [=E2=80=A6]
Yeah=2E I am not conv=
inced either but that was in the security report and I want to rather safe =
than sorry here=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2497?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
Gerrit-Change-Number: 2497
Gerr=
it-PatchSet: 2
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvp=
n-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83=
zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Comment-Date: Mon, 28 Dec 2026=
 11:46:43 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Re=
ply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--8CkY+NQlhTU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: R=C4=83zvan Cojocaru=2E </p>
<p>Arne Schwabe has post=
ed comments on this change by Arne Schwabe=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail">View Change</a></p><p>1 co=
mment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: =
0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4=
px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?tab=3Dcomme=
nts&amp;usp=3Demail">Patch Set #2:</a> </p><p><blockquote style=3D"border-l=
eft: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Can the newline case=
 actually happen? `extract_command_buffer()` already rejects CR/LF before w=
e get [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space:=
 pre-wrap; word-wrap: break-word;">Yeah=2E I am not convinced either but th=
at was in the security report and I want to rather safe than sorry here=2E<=
/p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2497?usp=3Demail">change 2497</a>=2E To unsubscribe, or=
 for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5=
faad00e60345fd </div>
<div style=3D"display:none"> Gerrit-Change-Number: 24=
97 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;ra=
zvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-=
Date: Mon, 28 Dec 2026 11:46:43 +0000 </div>
<div style=3D"display:none"> G=
errit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Label=
s: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan =
Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--8CkY+NQlhTU=--


--===============4809340423824023244==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4809340423824023244==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4809340423824023244==--

