Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE582606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jLlAmtOe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NRM/omdT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YZUsmPne;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GobXX0I1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RFGtxDA9ag+AhzztAJ+JqJur5/wHdodSqCO7yZmSTaU=; b=jLlAmtOe4z5DF6k2UPvkoTdmB1
	78A5LcF5d1CYmPyIuVXS9mK5oDqVzV83seqQkslve2EPCDuW+py8fjYJYuTjqWImmZa2gkLpp2emD
	8Sl8JG4bnePivl7cdBycRq1HBMC6Lxs6rzxkG8/60uRe7UfdzdWZhK1J3rMxn/E/9hnY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdT2n-000000003qk-3qET;
	Tue, 15 Dec 2026 13:58:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdT2m-000000003qe-1aC3
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 13:58:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6IoYdiBc76NBv4tFoVwfaIsHagfO5ilX0K0JRUQxoGs=; b=NRM/omdTAKimx/TWBd4SBKhwkW
 WwZomEdsBeKNMvZwr6Qz5TD8V30SoAbKddRrzw1obLWaNIwpDGqzDiTM0a9bNeL2Y6ux05K3VdZYu
 K8VmDN5ZBFshyMUfVsjVgPhyu6HExfigxt0i4rM6LgIOOgRCKUAjMwsTt0vUYBCmM02A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6IoYdiBc76NBv4tFoVwfaIsHagfO5ilX0K0JRUQxoGs=; b=YZUsmPnepBSpWnOmSobK23QpuM
 TeaT2tNVOpOgjT471shnYRa83PuSN0r6ioOMa+fkmQW8nNlHBvvQdSoA20tH2DgO70St4sieKiNZn
 u5+qMVsR/OIQrxtB21aOXTxaZwWTI4MypePp+mpf8GWJDY99jxLYknJije+uj91fmHvA=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdT2l-000000006u9-2Ppv for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 13:58:16 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so528164f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 05:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797343089; x=1797947889; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6IoYdiBc76NBv4tFoVwfaIsHagfO5ilX0K0JRUQxoGs=;
 b=GobXX0I1Dd2VqiYyRpU+VKxPzskpiyg0o1Q1xgL2rcdV+a9oBJd3Mbre1AQYBvIYZl
 dWpHxDd2JRmyQEwbuGCpKwM7j1S0fquKDhJfWQxz4a95jeP1beTxnzs+Ht8QahuaQ2XE
 AH12f8ubObFZsbCkry4Qr8QMXu7wOyNDP/KKn+7s2agnl2Csakq0F0OZ1S0iGhMSjscI
 Fr873/+ZbMXuK8hwa9McrBh9iOcng9apnOSUpYszJRKwvFoLffeTCVqXOsfp4p7UyqAu
 pcyo2lp5yNiztWk20p18+BqTw6eXkigzFns0b/AYnDMR1CFVYYMGDro/wuqFngR6ky3o
 uVpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797343089; x=1797947889;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=6IoYdiBc76NBv4tFoVwfaIsHagfO5ilX0K0JRUQxoGs=;
 b=Pzvi6tup+s3hx2bx66f9Ta9+29eTKRpKpfGKXt3BHnYG9vD//rXXIGWdrfcxQjfHju
 FSLUqL64gimmljSBs5PBhRplPPbyuoHCQgB6uF+s1N6PW+5gKuADuTMIMOIa+m0/dP6u
 Ish396GLLTrSHhwhrRik33YALeg/+pv2PC4ausMyRYhabtFYASr+8IWbckueq5zzUurN
 r+vxv/9Q1jwJuEE4TTiBCY85BjeK7uZshH05yjd+RltCcv4zmJhoGTmFT3BiEGYi9Eoz
 ADV44yS/QfujrkhEmz234wFFdR8FVwOy6Si7N7+egSvK6kqTnoqg1cwZj7D3QHxW8oJp
 5R0w==
X-Forwarded-Encrypted: i=1;
 AL+hErEElLEdi8SaoIVeDuIcA1v0J5/q++frpkV42dWXlxMX6F7saPsOcedxLAsr8sFLLiriBD3y2UFRodYm5q4a@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGJwWIpMKRZFkBdfQq2Lbdgw8bKYyqlj5iRhLN7H10wkK862MZ7
 mbzWVkSbK4OkTWcUIGREDHuLsnTl5xVLE8/xbf895D1luZ2gcF/reBhwd8H8GDaz+IM7IVkYQs6
 t6tQwJIlg0iGe/aMXdv7lVhBxzFmHqerIc3IyvyvOXmCBlYY49ZN96kXJ0EA4qE3SkdyZ
X-Gm-Gg: AZFdTZe4niFA9WnxM1sGgsiEvOp3eVsDezjm2UzacHBaAHFYncuJBK0xZyfKx6YKatS
 o6KBGfrBSI3YBX7OvRReZhtzLUKorwlS82Meo9AnCn7SDiTQ4YQUuGvVAyI2sw8lO8JIVNNVPSe
 kgpMFtq0/p169w7S3V0HlcLvcsbvUQDBc72Okp8sYNcaeXO2l+ykJR5ubU7VEBR5+X9yR6HPLDu
 Di6jl46K0qjqkjrhTv+cAmuv/jOS0JGqYJdGueHi/YJZPBAeTCpCLHvEmAuvzn4lSkZWqBdOswj
 nxPEkkKUKxnm/Jv2J4j30nVH9/DmNkDWizljCdgUDd2ThnG42abMtRQe/EtFpSDrnSd8b+oOU2I
 ZQNmmSnZYpSMlL/8YNwu0hCsW/LmTrpM7Yl0kXbzEha00abNze+pGB9YUw1+eyKDxdoZyTSlZe0
 WLewhLkcyf7xhWXVOk2qWPv/EEZu/3T8qf3EdfXVT/yxYVcZfR3Sxu6D8pCK+orQqPBrQkV31OI
 T2UmRc8xRHI1FpYeZ9z0q0xH4F6xMm89E72mC+lFkNndH41QlakQW85kMVWV6E82w4UDzDQ8bCp
 x07kdFxFccFlNy1T/odnxazvu4QK4ILs2URfGe985EqzuRnHabaJlPYHFSjh3a4pJhbAox8ce5+
 Oz6xsRVmIO8YvyX/SJMF0u57swBB8T6lcqAWZZ9TaFr4V6HHsVMjAdtTTxnFMwKza2/hjMsqk90
 LJIii6QAJykMke9oLFUjpD/23T/ZgEnv/5383oCajCLE1TUOThbzuJAZjxoJNz
X-Received: by 2002:a05:6000:230a:b0:492:b5e9:4916 with SMTP id
 ffacd0b85a97d-4e92512214dmr3618275f8f.24.1797343087766; 
 Tue, 15 Dec 2026 05:58:07 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95edc7070sm3934540f8f.42.2026.12.15.05.58.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:58:07 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 13:58:06 +0000
To: Nexory <NexoryOSS@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf
X-Gerrit-Change-Number: 2408
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2408?usp=email>
X-Gerrit-Commit: 197c8fcb83c42bed05437eb0ace1f2dd89a844b5
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 13:58:06 +0000
In-Reply-To: <gerrit.1796340891000.Ie0f44579359d735c9a903185024f1cfb1e976dcf@gerrit.openvpn.net>
References: <gerrit.1796340891000.Ie0f44579359d735c9a903185024f1cfb1e976dcf@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzQwODkxMDAwLkllMGY0NDU3OTM1OWQ3MzVjOWE5MDMxODUwMjRmMWNmYjFlOTc2ZGNmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <37770b0552a97403a684a8706568a7ef7f5df777-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdT2l-000000006u9-2Ppv
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ssl_ncp: match
 IV_CIPHERS and IV_COMP_STUBv2 only at the start of a line
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, NexoryOSS@gmail.com
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3909753382716741600=="
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3909753382716741600==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="sXuW7U1Q37U="; charset=UTF-8

--sXuW7U1Q37U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Nexory=2E

Frank Lichte=
nheld has posted comments on this change by Nexory=2E ( https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2408?usp=3Demail )

Change subject: ssl_ncp: match =
IV_CIPHERS and IV_COMP_STUBv2 only at the start of a line
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2
=

(1 comment)

Patchset:

PS2: 
I would probably made the new function "stat=
ic inline", but the code looks correct=2E



-- 
To view, visit https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=3Demail
To unsubscribe, or for hel=
p writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf
Gerrit=
-Change-Number: 2408
Gerrit-PatchSet: 2
Gerrit-Owner: Nexory <NexoryOSS@gma=
il=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit=
-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-d=
evel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Nexory <Ne=
xoryOSS@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Comment-Date: Tue, 15 Dec 2026 13:58:06 +0000
Gerrit-HasComm=
ents: Yes
Gerrit-Has-Labels: Yes

--sXuW7U1Q37U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Nexory=2E </p>
<p>Frank Lichtenheld has=
 posted comments on this change by Nexory=2E</p><p>Patch set 2:<span style=
=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;=
background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=3Demail">View Change</a></p><p>=
1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"marg=
in: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-botto=
m: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?tab=3Dc=
omments&amp;usp=3Demail">Patch Set #2:</a> </p><p class=3D"blocks" style=3D=
"white-space: pre-wrap; word-wrap: break-word;">I would probably made the n=
ew function &quot;static inline&quot;, but the code looks correct=2E</p></l=
i></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2408?usp=3Demail">change 2408</a>=2E To unsubscribe, or for h=
elp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://s=
chema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"ht=
tp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: Ie0f44579359d735c9a903185024f1cfb1e=
976dcf </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2408 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Nexory &lt;NexoryOSS@gmail=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lic=
htenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"=
> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; =
</div>
<div style=3D"display:none"> Gerrit-Attention: Nexory &lt;NexoryOSS@=
gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne =
Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Comment-Date: Tue, 15 Dec 2026 13:58:06 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: Yes </div>

</body></html>
--sXuW7U1Q37U=--


--===============3909753382716741600==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3909753382716741600==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3909753382716741600==--

