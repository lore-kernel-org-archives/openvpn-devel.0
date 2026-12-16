Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC80606A329
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VqD6iYJP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WjdoZ24y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gFCKjeyb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=A25JpR5t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UNKNrXo79VyAepus0o8u84g/RszOVH9Q4vvD3aMeHJE=; b=VqD6iYJPazRmzxcwGtTHO6TMgS
	34vmqe1B7OoR6PYeab3YCXFFTFEDticuYfuVXinC2ITW7eIpt1T4ruZXhZVpC1sTBflpGpYbb98bU
	1G1ac+5JvSPgfFxxywF0wIBQai6SM5FP7bVGMry25UNhUYLtp4U3A2FL2HtcXaSHvyYw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdtiZ-000000000OH-2ZXD;
	Wed, 16 Dec 2026 18:27:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdtiJ-000000000Np-06yw
 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 18:26:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nUQxN9u5m+l8+U2yMm1VJ2XAKcHBVU4zTkbCNxUttDo=; b=WjdoZ24y59IoDl/ykKzRxf3oQH
 0aY2rW4r0xTeMtKd3d8n7Vl6bzLhH6vEEC0ebtfl8WsNIKMOU1Gong0MYlge1yyfd0cDYE6Pmv4Lu
 TsuOixx3Mz7783UbwLQTvUaZ+9eN1VwEYL0b8cIJV1Fg5V0vwb7iFRIRoYVszTMy4CMI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nUQxN9u5m+l8+U2yMm1VJ2XAKcHBVU4zTkbCNxUttDo=; b=gFCKjeybQoAlysse7w/g/24Y4B
 0+YViN4wRIONw/F+SPD7ic6Q49x1FlrbhPL7ORsFpv59gXfF4daaCGNPqIBNM1XmOdUbyRVmiHhh9
 QlO2YTv01bC1LSLjCCxz0w1bQcODYgnxchetc9z7sJu0+5S25gtI72eT0NsFFxgchUf4=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdtiG-000000007NX-0tR0 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 18:26:52 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so17289855e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 10:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797445606; x=1798050406; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nUQxN9u5m+l8+U2yMm1VJ2XAKcHBVU4zTkbCNxUttDo=;
 b=A25JpR5ty9TN4p7/Ff0QCNCGm7D81Cz5u1L+3IZImDq/JBY9EmrhRo4P5XT4NWnyGx
 0yyXAdCC1vGSQs2mkMnmnBV4Lti+Hw3cUkpQ/FUSznvtbUIQbvs0nyaXgHDcTbqsFpoo
 U7l6hg7dWTCDHsvDOELLuJ7/c1u6TrWhHMNvQVHEru171jZ2MPFNMT5wEazMFZE+ZF87
 0WIKwUgrQWxJ0jFkhsPNIRv3vgAGMJSOxxZQwyuj/SHAgYHwraoaoygMa9MMneOR7RxD
 oX+51k4Qk0o1uNVrS5cDchi55IOkXE2u+1pRrkS6Hr0Xw04VI+HKs2nmuks7nPO/GJOo
 d7sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445606; x=1798050406;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=nUQxN9u5m+l8+U2yMm1VJ2XAKcHBVU4zTkbCNxUttDo=;
 b=0P/sq9ts5Jdn08NGZXbxiOGzOvyhPWsaNELtAf2TdIvejgX89BgzGosSLbKC1ePyC4
 XaQN2wFfhfMuUM7d5XTg9BGHu+38hx4tdlNXA2FYQdvjc+ahn+36/UTvP5GoNerZINNJ
 OGd4cuP8UZMdgqpz5MeUwOMRkdVlIqxIJvWOAHTcld0dikZFGp6OzjrHdkMTUsY6WhCh
 3pG6sGpojWzyRoeiOoCVnDwjzKYNmJqnbDGkSoSTxi77p3ZyxrvyRBH/o95IPjeTzIm1
 R5FIr3XoXwYWsVYTDay8ZWQbbpc70KFrK8M0LNEfyUMZfTZfTxOk/2htTG+PB4tuUeo6
 OeAw==
X-Gm-Message-State: AB4q+uEaDsZWQG9gwzHFaTKstaeHWM9wxyTBXHDM1kekE3+7Rj5NKj3g
 qQ1mUk4ioRHtaoe4UzVzmzRGqqT4x95LFAnUI+ZMCD0hyXS5OYHT2f9ufe3isokIssu5bbkvEbM
 M150OH401kx3vNtcR6X5svQnvRWMu4m/YXP2la7NjDmrswa/a3cS1J6E0DoV5qn5Bwqz7i0Uypi
 nfzSmczw==
X-Gm-Gg: AZFdTZeF2Fc3QS9q26tpdXWwH4sojUY1wMfjLL4NAL7fhmgn4n/yygs45wYh/jzPdjd
 Wrnliy69+FOQGFNxjW3xKrD1nPkcw9ZgGRpnyMriyQxxtonf1cpTCeiwVB4KEaCJyWxGZyrsquv
 IySrTUeQc9AXL4mCpk7+pJwhOD+w4ONN+tO9NjYPym4vJF/9P6qqUGLG8LvJjBfJrvoIp4tW69B
 dLT7OBIfdpeMaBKIWt6KV6p2LIfhsMt5rLHq2II2i4j/pgB6bKwrESG0osP3PNiGLkRS90BV6gw
 1kVBSv9WWtfyQj3YGuDa3otOgfps06iKpKmuUmG3bxvSDjLYojMitHf3sPKX+HfetcQOpLYuT4E
 HdgC2NDOFUU5MH9D7Qqi4T0M/f/KNXQGfbmLJL1d7vdl8+fFu6FJxzIUqAWR0gfYffAVVdGwDlR
 SkZcZdqOc3IqZDh1ry7zgNientDTRVVDmuIIQeO3T0Oa90LJyNTfUe+Rcrj6EGgV7apTS/pr8PF
 /Dn2mmymsuAx0G70mdIaDowAGxWSK8/lTzmRvqvINeGGXKkoI28fCFp8YH0hbSQfG6/0gEZ3CLi
 cPFx3QptKPikyLz73VM4ZkZbSoouYAseuqmFT8AebzYUq+4NpCEUZI3YXYB1FzW7wL3bh0/v0sf
 CNjsbPzRHZvAgP8k7wD6fI4G9/GCe1pVjSAulb4+j+yjH2d0PH74vLRzpY0KppwuquYGFHMBPNZ
 umlasrOKx6DwYJVFnulRutmdYirIse0f8BF4WpmA==
X-Received: by 2002:a05:600c:4ecb:b0:4a1:992f:d0e7 with SMTP id
 5b1f17b1804b1-4bd936a9e0dmr60868165e9.16.1797445605392; 
 Wed, 16 Dec 2026 10:26:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b559fsm151054535e9.13.2026.12.16.10.26.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 10:26:44 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 16 Dec 2026 18:26:44 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Iae8ccf312b6817cc883f7d2f99838679a610058e
X-Gerrit-Change-Number: 2443
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2443?usp=email>
X-Gerrit-Commit: 82b40fb7067deb8681b54478d05cad646d6a6c2c
X-Gerrit-Comment-Date: Wed, 16 Dec 2026 18:26:44 +0000
In-Reply-To: <gerrit.1797442439000.Iae8ccf312b6817cc883f7d2f99838679a610058e@gerrit.openvpn.net>
References: <gerrit.1797442439000.Iae8ccf312b6817cc883f7d2f99838679a610058e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NDQyNDM5MDAwLklhZThjY2YzMTJiNjgxN2NjODgzZjdkMmY5OTgzODY3OWE2MTAwNThlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b0046d55e1507b5b7a0bf9b1ddc3cd23e7b2ac66-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdtiG-000000007NX-0tR0
Subject: [Openvpn-devel] [L] Change in openvpn[master]: proxy: use the
 strongest auth scheme the proxy offers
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
Reply-To: arne-openvpn@rfc2549.org, aravindor@gmail.com,
 openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8245639106972418841=="
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8245639106972418841==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="kIniSPXwUfI="; charset=UTF-8

--kIniSPXwUfI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R=2E

Arne Schwabe has post=
ed comments on this change by Aravind O R=2E ( https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2443?usp=3Demail )

Change subject: proxy: use the strongest=
 auth scheme the proxy offers
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E


Patch Set 1: Build-Request+1 Code-Review-1

(4 comments)
=

Patchset:

PS1: 
I only took a very brief look but it looks this patch sho=
uld be manually cleanup by a human before being resubmitted=2E


File CMake=
Lists=2Etxt:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2443/comment/a16b0=
59a_157c6734?usp=3Demail :
PS1, Line 714:         "test_proxy"
Unless there=
 is a strong reason to add an additional unit test, please add your new tes=
t file to one of the existing unit tests=2E


File src/openvpn/proxy=2Ec:

=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2443/comment/5f15a1a0_5cca5c4e?u=
sp=3Demail :
PS1, Line 472:     for (; str[len] !=3D '\0'; len++)
This does=
 not match the other style in OpenVPN that we try to achieve=2E Please clea=
n up your AI generated patch manually before submitting=2E


https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2443/comment/8312d83c_466b0daa?usp=3Demail :
P=
S1, Line 666:     bool bws =3D false;
Same comment as before=2E We prefer C=
99 style variable declarations over C89=2E



-- 
To view, visit https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2443?usp=3Demail
To unsubscribe, or for he=
lp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: Iae8ccf312b6817cc883f7d2f99838679a610058e
Gerrit=
-Change-Number: 2443
Gerrit-PatchSet: 1
Gerrit-Owner: Aravind O R <aravindo=
r@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-At=
tention: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Comment-Date: Wed, 16 D=
ec 2026 18:26:44 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--kIniSPXwUfI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R=2E </p>
<p>Arne Schwabe has posted commen=
ts on this change by Aravind O R=2E</p><p>Patch set 1:<span style=3D"border=
-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;background=
-color: #ffd4d4;">Code-Review -1</span><span style=3D"border-radius: 3px; d=
isplay: inline-block; margin: 0 2px; padding: 4px;background-color: #d4ffd4=
;">Build-Request +1</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2443?usp=3Demail">View Change</a></p><p>4 comments:</p><ul styl=
e=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p=
>Patchset:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"marg=
in: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2443?tab=3Dcomments&amp;usp=3Demai=
l">Patch Set #1:</a> </p><p class=3D"blocks" style=3D"white-space: pre-wrap=
; word-wrap: break-word;">I only took a very brief look but it looks this p=
atch should be manually cleanup by a human before being resubmitted=2E</p><=
/li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File CMakeLists=2Etxt=
:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pa=
dding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2443/comment/a16b059a_157c6734?usp=3Demail"=
>Patch Set #1, Line 714:</a> <code style=3D"font-family:monospace,monospace=
">        &quot;test_proxy&quot;</code></p><p class=3D"blocks" style=3D"whi=
te-space: pre-wrap; word-wrap: break-word;">Unless there is a strong reason=
 to add an additional unit test, please add your new test file to one of th=
e existing unit tests=2E</p></li></ul></li><li style=3D"margin: 0; padding:=
 0;"><p>File src/openvpn/proxy=2Ec:</p><ul style=3D"list-style: none; paddi=
ng: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bo=
ttom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2443/comm=
ent/5f15a1a0_5cca5c4e?usp=3Demail">Patch Set #1, Line 472:</a> <code style=
=3D"font-family:monospace,monospace">    for (; str[len] !=3D &#39;\0&#39;;=
 len++)</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-=
wrap: break-word;">This does not match the other style in OpenVPN that we t=
ry to achieve=2E Please clean up your AI generated patch manually before su=
bmitting=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2443/comment/8312d83c_466b0daa?usp=3Demail">Patch Set #1, Line 666:</a>=
 <code style=3D"font-family:monospace,monospace">    bool bws =3D false;</c=
ode></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: brea=
k-word;">Same comment as before=2E We prefer C99 style variable declaration=
s over C89=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2443?usp=3Demail">change 2443</a>=2E To u=
nsubscribe, or for help writing mail filters, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope =
itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"ac=
tion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2443?usp=3Demail"/><meta i=
temprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displ=
ay:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> G=
errit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: m=
aster </div>
<div style=3D"display:none"> Gerrit-Change-Id: Iae8ccf312b6817=
cc883f7d2f99838679a610058e </div>
<div style=3D"display:none"> Gerrit-Chang=
e-Number: 2443 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div=
>
<div style=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmai=
l=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Attention: Aravind O R &lt;aravindo=
r@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: =
Wed, 16 Dec 2026 18:26:44 +0000 </div>
<div style=3D"display:none"> Gerrit-=
HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes=
 </div>

</body></html>
--kIniSPXwUfI=--


--===============8245639106972418841==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8245639106972418841==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8245639106972418841==--

