Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C21F606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mgDEg8FY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=k8d9cdal;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WByx891K;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fwi+fckF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ICKKhrKP4FpLOQ46WSbbZlI9YARTNgpoAGyxHaXEpy8=; b=mgDEg8FYw5JKezugOdwGevVTLV
	MAhMdvjoqM1nS/KyfdG+ZeSwpcVdV5JCHxgj0/4eFRNOpf7O8X7WllWrdk2XrL1DyHhML1dZBeYua
	S4fX+zrFnajG8nKUFp6s+Wo/vTAijKK0kymTSRP0e8wwuh59LdycVEX95DMWpzJE8tzw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd6N9-000000007e9-08sk;
	Mon, 14 Dec 2026 13:45:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd6N7-000000007du-3Jt5
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 13:45:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XE2tAfTokAmH2tDZbIppsNn4QvyUzAwTPlos7m1Jp28=; b=k8d9cdalfxRlTC2CgjpOVcZGDZ
 evrEePosjPK5zSHL+89/+UTlz166s45zZCy7ysuhsJc7J4/HxbZ+3KCFKnioZPSQEjIIVsl8S45uN
 hXSMpw+Opy6uWccCOKJLvrI8E9zmo2sajqoXsOemMQL6ptcztK+Pa6jBFBCetIqAXmMI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XE2tAfTokAmH2tDZbIppsNn4QvyUzAwTPlos7m1Jp28=; b=WByx891Kjbi6wP/kKZ+8bWvkWi
 Ke1LoEazbEMzZakQvnKHWlikJ+aOUtg2CN+59jZfQXWGdeJZNsFhNiK8EaocI8YonbKdn0KeyH43G
 LW8Wva95CdB2vV5sKJA+Xm/pM7nCREioJleGod16vbbyw3xUd0JDx/uf7utHeNzRizkQ=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd6Mr-000000001Wv-2RVq for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 13:45:32 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so26786105e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 05:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797255923; x=1797860723; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XE2tAfTokAmH2tDZbIppsNn4QvyUzAwTPlos7m1Jp28=;
 b=fwi+fckF/MiEbPO4muchekwFfPAJppA8vF8G58Md8/p+JBbR1rSGA/vwrwqSuCvkO5
 RRhifUZvlgxc3J5Ynslvopeax1byfv2kwlmjIOHxKi8oKNJ17uR3X4/CFc4QOZt7EYvj
 aCJKV/QPpRcnPSbB4xYwrREpBJ6brRb7rUnqVkGCO2E325em2V/ccB8v3WnGivcsGKEX
 WLsIVGLvU/X9/91aHiQESB5UFJe82yNccNCbok5U/Z4eWjEVC1BR+W/M2BAc0K4HWXIF
 QltvWvynKPPlNYYSNc9G99joCp0xhgXKoyHfqTBHcvh8iMF2m6CJqixwH0EceXEpCONj
 5CMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797255923; x=1797860723;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XE2tAfTokAmH2tDZbIppsNn4QvyUzAwTPlos7m1Jp28=;
 b=1lO9+QnAsfOzi3TjAwWwpsME4N+n9kIvbhYWIQRemac1Z2Fi7zBfXAdcR7geVknyYy
 RssOMMSoap70UCOmdL/USjaH1xLqzzeqOsGY/AVG3kks+LVROznk/K24DDlGIh5ytWt1
 LbcK6jUAl1jUfFAOOkOhmryHUhzCDNMoAikaA3NVmRrxi3Dsjrl899+j5qPzUiwG9UDo
 noALhCiRBQO11fdLRdTCjVy2z1oJicCtKPv5HKB6FKdzWr1u6TlFgapzz+rYK3jiRP/V
 1kAJZrJsZX3lh0JKLJbWN+uH8Adr3WV4OxnZQGr7D2Yzyy3G49CX7P6B/j++pRi17ShP
 8eqw==
X-Forwarded-Encrypted: i=1;
 AL+hErEX243YumG9Wxs8H3e7KPcYeNPm4m1oqAwcLg6CLQ0AjORJFAs/E1kfx/senrLUGKvWpsb48V41M56qDPjA@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/UjbVf1rzY45WGgxf4HRbQgSrqQrY5aVLqDHeTvilGsas5aNNk
 x8Jj5SBflFI5qMwh3PeO0/cm317z527OOhayuZPACXpQrn6HmHXEVn1Pf9CeuKiOW+wye0oXC8K
 iykQ0IZZQNqZWmWmA/i5qjPvf/gPPteKzDjIGC2fJmQWJipxEePVellhNVQPVJGnslCpXTKHBWW
 I4jyD+lg==
X-Gm-Gg: AZFdTZdMZ0CL49fyUcklJzLwjv841xZXN1q3KuErBa+wzQnITKVhUzRGcnNDbTvPcXX
 8qpilMKzb1XP/YTSVB4OYSC5CwU8vbF0UZDjTOm/ylYvDnEY5u2unC5tPfAAXrKLnDG0tMd207S
 ZhvS3K6WGUaa/YApPjHt1ijX+axM647R5/DNv1TEyViL4P1nsS4gziXXJ2HOtZp9u9Q2dxdcB3f
 33q8Vha6H4JI+rofxutH9N0oZqcfi0aRaq1S476V+fVTtoCdXA5zrIAx7PsT73f4p8kUXivVeDs
 s1Zc9ZVpxyQ/x4/cK9Onsmz4lLgtH5dIAHsmJW9L4KvPp6MYohdLgs442tBlQDaDziMK3NgBjWY
 LLZSny/7RUQNSYOMGuRaGHJv5s6waaa8bwjZvmxRh+3IrXI6GCe3UOTK45C/k1JZoJPWuvlygm8
 nJm6pM3v9NohnibftVdJFravw5wrDpafQ2E1sjpus0SfvgtBrFD1Pq95DA0mshnUbM66AibBYuO
 XDHmB02F0gxkZpkYk9AvfBAFXYn7cnBIoubKKokiwXHzJfed9r9tz5sgASs8HZuw8CUJe+OKhHZ
 YSQaju8f5MbBtOnle5XFIT7e+2AWiJCjzTkX5GaGCr6v31PlJ/lIuO3Dhg+WFBr7qyT6iFLlS74
 4hjcVgohohsW0p/BNIe5kbsz1qtYWWgQKVwFk19y9M+dAQvRWDpGfysjzdPL3iZ8Hvw2pdTXG2P
 2YK3qKNqm7ZjNU9i22yE37LsAYXpCD5vIljVvo0hbkjH7CsdCaEpw4Q3JCOZo=
X-Received: by 2002:a05:600c:37ca:b0:4bd:8494:a60a with SMTP id
 5b1f17b1804b1-4bd8494aa63mr38102525e9.23.1797255922725; 
 Mon, 14 Dec 2026 05:45:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c209450sm10211939f8f.17.2026.12.14.05.45.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:45:22 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 13:45:21 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
X-Gerrit-Change-Number: 2426
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2426?usp=email>
X-Gerrit-Commit: 4533437a440ec80b04bc6c695ffa9fdc282e23c8
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 13:45:21 +0000
In-Reply-To: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
References: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQyOTMzMDAwLkliZDczNDdmYmZmMWM0OTFhNzhhNGM3Yzc4YjU3YjQ3MDk1ZTQ4NGYzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c622d44c1928fc873264fbab550b21ea992c19d2-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xd6Mr-000000001Wv-2RVq
Subject: [Openvpn-devel] [M] Change in openvpn[master]: CMake: add compiler
 and linker hardening flags
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Aravind O R \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 gert@greenie.muc.de
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4248063446213547493=="
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4248063446213547493==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="cnOVir6Wo6c="; charset=UTF-8

--cnOVir6Wo6c=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

A=
ravind O R has posted comments on this change by Aravind O R=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail )

Change subject: CMake=
: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(2 comments)

File CMakeLists=
=2Etxt:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426/comment/e2311d63_7=
7514cc0?usp=3Demail :
PS1, Line 43: option(ENABLE_HARDENING "Add compiler a=
nd linker hardening flags (not on Windows)" ON)
> ```suggestion [=E2=80=A6]=

Done


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426/comment/18c9605c_5a=
378e04?usp=3Demail :
PS1, Line 135: # Hardening flags for GCC and Clang: th=
e same flags and checks as in
> I think it makes sense to move this code to=
 a separate file that can be included=2E CMakeLists=2E [=E2=80=A6]
Done, it=
 is in contrib/cmake/hardening=2Ecmake now=2E CMakeLists=2Etxt
keeps the op=
tion and includes the file when ENABLE_HARDENING is on
and not on Windows, =
next to the comment about MSVC and MinGW=2E

No functional change: with gcc=
 and clang, the compile and link flags
CMake generates are the same as with=
 PS1 (default, -U_FORTIFY_SOURCE,
-fcf-protection=3Dnone, lld, ENABLE_HARDE=
NING=3DOFF), and the builds and
ctest pass as before=2E PS2 is also rebased=
 on current master=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2426?usp=3Demail
To unsubscribe, or for help writing mail filte=
rs, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messa=
geType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change=
-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
Gerrit-Change-Number: 2426
G=
errit-PatchSet: 1
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-=
Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank =
Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Att=
ention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Mo=
n, 14 Dec 2026 13:45:21 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No=

Comment-In-Reply-To: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--cnOVir6Wo6c=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Aravind O =
R has posted comments on this change by Aravind O R=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail">View Change</a></=
p><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0;"><p>File CMakeLists=2Etxt:</p><ul style=3D"list-=
style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p =
style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2426/comment/e2311d63_77514cc0?usp=3Demail">Patch Set #1, Line 43:=
</a> <code style=3D"font-family:monospace,monospace">option(ENABLE_HARDENIN=
G &quot;Add compiler and linker hardening flags (not on Windows)&quot; ON)<=
/code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px=
 0; padding: 0 10px;">```suggestion [=E2=80=A6]</blockquote></p><p class=3D=
"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></=
li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom:=
 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426/comment/1=
8c9605c_5a378e04?usp=3Demail">Patch Set #1, Line 135:</a> <code style=3D"fo=
nt-family:monospace,monospace"># Hardening flags for GCC and Clang: the sam=
e flags and checks as in</code></p><p><blockquote style=3D"border-left: 1px=
 solid #aaa; margin: 10px 0; padding: 0 10px;">I think it makes sense to mo=
ve this code to a separate file that can be included=2E CMakeLists=2E [=E2=
=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap;=
 word-wrap: break-word;">Done, it is in contrib/cmake/hardening=2Ecmake now=
=2E CMakeLists=2Etxt<br>keeps the option and includes the file when ENABLE_=
HARDENING is on<br>and not on Windows, next to the comment about MSVC and M=
inGW=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: b=
reak-word;">No functional change: with gcc and clang, the compile and link =
flags<br>CMake generates are the same as with PS1 (default, -U_FORTIFY_SOUR=
CE,<br>-fcf-protection=3Dnone, lld, ENABLE_HARDENING=3DOFF), and the builds=
 and<br>ctest pass as before=2E PS2 is also rebased on current master=2E</p=
></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2426?usp=3Demail">change 2426</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57=
b47095e484f3 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2426=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-CC: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </di=
v>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@=
lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenhel=
d=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 1=
4 Dec 2026 13:45:21 +0000 </div>
<div style=3D"display:none"> Gerrit-HasCom=
ments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>=

<div style=3D"display:none"> Comment-In-Reply-To: Frank Lichtenheld &lt;fr=
ank@lichtenheld=2Ecom&gt; </div>

</body></html>
--cnOVir6Wo6c=--


--===============4248063446213547493==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4248063446213547493==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4248063446213547493==--

