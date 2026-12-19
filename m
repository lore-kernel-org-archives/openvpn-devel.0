Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF93D606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 09:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=deG2hO1j;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AFAwF29k;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=U/JEoOh3;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=N+j8YCz+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JZjIrlXo1zJyn4tLN858yOaNXIPv7f3LWMI+lZGV0J4=; b=deG2hO1jogVBByGY6+TpOnneQO
	L6fEMBsYbcd/e7SE0o3Qm4HuGE1lX91lRNXTyeRd4bd8srRMl7f1SrIUdbff7dNiGw9hunRZxLo3c
	H5yp87Hf0xhqPn/xDFzolqqI2c5m8SOjINrXdbpnJwEYaRHgcVo9QciXTJsW5bQIH8+Q=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeqoC-000000007Pi-3LgY;
	Sat, 19 Dec 2026 09:32:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeqoB-000000007PY-0GaM
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 09:32:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gPdqfj+VCkIZt3lav00N5zo45yN6ijN98Pbt5Pt7gbI=; b=AFAwF29khDI8RtSKhIX9Vpsvns
 hwQUJ4v85fbM6624iCSLOtYhYDJxI+yZav0Zcdso5Wfj16nueDtYof4x8d3bD2Nd9We9zzJgWdRkq
 LMnJynMD2+cl7nl9xllBMz2FWfvAL8awQ7GG7Erg5QrgddmErFg2yqJlygiu9TNn4KUU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gPdqfj+VCkIZt3lav00N5zo45yN6ijN98Pbt5Pt7gbI=; b=U/JEoOh3xmJSvW9lcQgYJXHCn3
 5RqUKyuyRfvtHsdt18K7nJPgQjEjWS27FSuUeyDz+t4ZB4AoUovaPk5PkSAE+YNoeC/7SOHMXRZDb
 WHC2ZJ3t58x8k79DCSIcO6kdNvmGTOc58wBE5rx3RhHhihRZrLNCVWEsQhx/px8wXQIY=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeqoA-000000006ov-1pxd for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 09:32:55 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so26715645e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 01:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797672768; x=1798277568; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gPdqfj+VCkIZt3lav00N5zo45yN6ijN98Pbt5Pt7gbI=;
 b=N+j8YCz+wfJNY/zTczUsQ6GZfCpjr0PEBtqJAHw+JAoA/qE0thLbGepICpn4gqI5yU
 O+doDwfnbhE6jcaVRE9vFzPstftLQBPlBFWPOuudETsF3BM0IiNzK24OXuVhBzHK2VuY
 y6NuUK+fTLMxCiDnrdErCzaZvjSn3zQONqcHObdSDQ04Z6JQJveewP7BOyEJtSdZtpLg
 jhXZOQMGt8wRtrj0xGK0osdKpm+tIGpxGb0Ycp/aVp8noIWPTXnh8YsMYhVPjUnwuU7U
 P9AzR5TXosyUqE8jfVqqPxtGTG12j6cppqBuQU42vwWuuswO+jE4+ixMK+0Daf+/WkUJ
 F5sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797672768; x=1798277568;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=gPdqfj+VCkIZt3lav00N5zo45yN6ijN98Pbt5Pt7gbI=;
 b=m3Z/CQcBcemnQQorIiaoZ7SjZQLN8LPG1AUFoAbnJMXk4uXMHrrSu8ScXHx2bTc+QY
 sPiDPI2TXIc2lQbRdSIVcUXGNF9Nz1EX/FSah58SzzIGqcqX31xXNWyFHKB9Fh8DOkpi
 MpjV57h0/rSXRjw+pdGM1XpqtPZGD2r+a3jAtHaNqcm7XXgb+wQwdx9JyrACtGu/HwED
 P8RruvKIwsJnKuEFclMpNhcyrNocoeXZA1Urz/SZUP6XFBOYdXi/iwCPF9snugeSC3NH
 K9woUQt0MzWq4khAyH/K9Rg//yOB9vzBkpEjXzUcY+0g/zryhtTjHx5gRXxgOflXFwoX
 cgUA==
X-Forwarded-Encrypted: i=1;
 AL+hErEy260/MlSvxK9NgcXNGS1WCD2kGrtpzSU7kbWZQ5KnTrsh8dNQuStbi0eEV6FRSrpVo/ayYJsUxKT7t7c2@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGMqooJkn/3kJKY25SGNJ72J+9FLiHZfB7Q2CPT8BAx7ZwKV1z/
 rvbVGw77l0YoNPv7KjfmLQdQWKwxIAw6PvnibBwdXQoV8rMqNP1OmFqOm5WUZdxTpvODeDkCUBf
 TlvvOhI7c32VvIBqPeg7aqyU1fo7SoiMsPfO78Hy13wDwixSKcwHg29TXPbOY9lrDqH+7
X-Gm-Gg: AZFdTZfa1OHEqlqGP6Kwbfqe7yUEaTxNzodCSvJQJ15DmibRNZ1KCJOASeEd9azp/ag
 xW9v+iKKfGa5zWU6No+JQ5syAf7kyOsZlu3hnIJHHjctyL0l210OQGfM/VpSpaZj3a6ATv+YtFM
 k/I8myk0YnGFM0VAJRyyB4Y8C1ujE+s5e7qOWoQnQcu1SwXAcXjjsAxnmi4T2gjJ4jUq+POuRgn
 5QvxOuaHaBAt6nQVNVtMWje7SwHgYxlTaZfGCQvGx9OdPBn77mDW/8IcxEOk/RK+GBDSm55hiW5
 wtcX/WbZxMTmXY/VKUh5igF3gHu+kSFMzj2weYFUs7O9A4nN3dV3XNDDPWVgmbl8P7Nkhg8w4kF
 mcu1P3Iac8joqXdtBZvOY1NKygVfK+8tzNOVvXYKpMfFPWa5SLpCralZpgkJv7gsRwttlEc+8DO
 M+NrS/0ndU56wGdqS4Yx90mjTDpFHMJh2Scfatf/CUyaXbNOESk7UefAj1hN9CxnliYaKq22nBu
 9kfYW+ob+eilSOKGmEq/BNtgz9zify0GGxMO5mV2zTue8SViXvPs6Y/lAQKxIZRwMV0EQ/qmtvc
 zZH3vilXdOpkETu23sEFoeMTyJKIcxK5+M3i04KYkUJlu556Fx5luki3PI646aQtrft2I7UI7kU
 nbsB/tcNKeFgUFHCLFnTIRf6y5tXg0vobeldu+gZbC/TN/T53qz9VB/Xreo0Zu553J52m63c+EI
 k+5e/C7JtRQz4Qc6tdh1qYkNQIyBORcLdg6YwTNHY=
X-Received: by 2002:a05:600c:8715:b0:4bc:549a:d50 with SMTP id
 5b1f17b1804b1-4bdb2552cb6mr17311055e9.17.1797672767516; 
 Sat, 19 Dec 2026 01:32:47 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee0f45fa5sm2706386f8f.12.2026.12.19.01.32.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:32:47 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 09:32:46 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: bc4a2af186b41279f04d60b04eed8ccc8626f580
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 09:32:46 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2c3f739d29c47c5766ca46239a4a625deffe2040-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeqoA-000000006ov-1pxd
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Read credential,
 key and config files without stdio buffering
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
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1074211679172270639=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1074211679172270639==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Q+K8FMgttMA="; charset=UTF-8

--Q+K8FMgttMA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Gert Doe=
ring has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change subject: Read crede=
ntial, key and config files without stdio buffering
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review-1

(1 co=
mment)

File src/openvpn/buffer=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2448/comment/ba341f0e_c18894c2?usp=3Demail :
PS1, Line 1420:     size=
_t read_size =3D fread(BPTR(&ret), 1, size, fp);
This looks a bit silly=2E =
 We should use `platform_open()` and just a plain `read()` instead of going=
 through stdio hoops just to get an unbuffered read=2E



-- 
To view, visi=
t https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail
To unsubscrib=
e, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Ge=
rrit-Branch: master
Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc78=
0ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 1
Gerrit-Owner: Hansaem Wi=
 <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Revi=
ewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel=
 <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Hansaem Wi <ha=
nsaemw@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2E=
org>
Gerrit-Comment-Date: Sat, 19 Dec 2026 09:32:46 +0000
Gerrit-HasComment=
s: Yes
Gerrit-Has-Labels: Yes

--Q+K8FMgttMA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Gert Doering has =
posted comments on this change by Hansaem Wi=2E</p><p>Patch set 1:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">View Change</a></p><=
p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"ma=
rgin: 0; padding: 0;"><p>File src/openvpn/buffer=2Ec:</p><ul style=3D"list-=
style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p =
style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2448/comment/ba341f0e_c18894c2?usp=3Demail">Patch Set #1, Line 142=
0:</a> <code style=3D"font-family:monospace,monospace">    size_t read_size=
 =3D fread(BPTR(&amp;ret), 1, size, fp);</code></p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">This looks a bit silly=
=2E  We should use `platform_open()` and just a plain `read()` instead of g=
oing through stdio hoops just to get an unbuffered read=2E</p></li></ul></l=
i></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2448?usp=3Demail">change 2448</a>=2E To unsubscribe, or for help writin=
g mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eor=
g/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schem=
a=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2448?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2448 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none">=
 Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt=
;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Rev=
iewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Hans=
aem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Comment-Date: Sat, 19 Dec 2026 09:32:46 +000=
0 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div s=
tyle=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--Q+K8FMgttMA=--


--===============1074211679172270639==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1074211679172270639==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1074211679172270639==--

