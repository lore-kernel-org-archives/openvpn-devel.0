Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0A7606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 17:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SbtrqCs8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mBJuFkFt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ygn8HUvg;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=N6xBlZw4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1VGMVJzgdLfikvJOd+PhQfs5l5ChU6HafcleuvvkiPw=; b=SbtrqCs8pmmqlV+t2n/8tj8cp5
	v+LGfQ+kdhIHn++AmrWNx1G8yNSC5dvvDoB65ioMmou8IkGu3T7oFIRvgAaIwmNkxMVR0XdZOx9pI
	AyCZrkpRtDGLdBdGLGdW+t0f8XBHHjbYLITufIKLQTWF/aQnrPdZZJUkE1grJZXIQIlE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xh9YN-000000000Ot-0NxZ;
	Fri, 25 Dec 2026 17:58:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xh9YL-000000000On-3ocP
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 17:58:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Qy7847qugizxSSA9QvCYqeSwBqBITdNhXKFBz7DuPEY=; b=mBJuFkFtEX+g7iMDHK0Nw/YMo6
 BuNRlgl1sR3FEDV3GKypSw6saOr2CjlZX7T6m4eGSXg9Qjcqcndc2I+koz2TsYq4Y+ah5L4DSj461
 kN94AOGAcCPYeex1asGfIog70OlMnNkdoJgAJbDXR4MDvWeoS2tT1gcKPq8k0ASDmE1E=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Qy7847qugizxSSA9QvCYqeSwBqBITdNhXKFBz7DuPEY=; b=Ygn8HUvgS1xorQJ5V8ig4JC0nu
 2idFAR9aOZCaWqeHh72zyOhJJqvTPGQwmeWYQTaAenHFZxdxgqYBx7NaO6x9Qwy0U+MKPq1TqCe2g
 /vh91MYu56VC2taS30eCqVU55NeVgocHXnJoPQcdXxKxHsnF0iGcEKe/WcgOWehbnRZE=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh9YL-000000006d8-1KcW for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 17:58:05 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso29262935e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 09:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798221479; x=1798826279; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Qy7847qugizxSSA9QvCYqeSwBqBITdNhXKFBz7DuPEY=;
 b=N6xBlZw4mOGLN4DwvXw/evQlsOmwNxY1xj+zuz61VFlctEVRauYnYRUUY0gbPJGjTb
 vN/NiO0bQuqdADRTmC2lnTYn+BS7NTG8dp4bL/G/0v6sxg6J2M83+GXtyFYl7PjE8E4o
 wS2IG7d2zyz9cobfJduSSHsk7vOo2IUXPSajaCfSwjaK9wQyIJ4+EmHAWyQCsPGd647Y
 81jcAf53GZ8WofyxYi3BNGh1bsIMxFaIB4oGG42/Nre1uijU78T2n/+Ge0mfv4qSavOb
 zJS/KEUcycb4SgO7SvB5b2RHCU+3B0Qmx9fCN/TyJkDWT0EV3v6SwocRrK/tLlvL/Uva
 VlEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798221479; x=1798826279;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Qy7847qugizxSSA9QvCYqeSwBqBITdNhXKFBz7DuPEY=;
 b=vAAXR2F9RgzYSP8la+mzOpbIuhh0MT2iWfkshF5TCfSXcmNRAh24U0Ww0dOAB0nd8t
 vBXPeN8rTemgfOYpiBTB5MvE7nt0D28iZJGrPugT1uqlrIa5NElJ/TzQ+kcVnCZRFItO
 IwRiqkQkHT9ccq+FcMJ7Urn4Uv0APLOBMEmKbfVuzU8Dw+m829jw7cZe+EUaX7+g82EP
 gsoPVshig/UREvOb9uKzFy93+AiF1ekTTinAVd+R+yWoD4cEvCxrMxLzT3I3ZJEm0FGk
 z6/7FUmmJMHfAVqaEzrQXz0RYnZPBlkGb9H3257Aow8atD8hG0YgvVDMd6Xe6+10SQXU
 KRLA==
X-Forwarded-Encrypted: i=1;
 AL+hErG8XNRM22e5wELA5Ft4WEuSlF2ZSNQ2+9Sa4wN1r42aAVYrb5Xm6V4L7iWfRjPMfVDKIZKUMXLNeQTYkm6/@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF1T6wHpV7DEj25VxC64VRSZheLiIyLGxQh5zNvETcW4jJGbPle
 Un/lZM9U4MmPcjN3QALD5sM2s8KFh18NFAGC7gUfTeZz8WHjaEirOysVnSr6nReiqpDNIvdcs7A
 RIUH7sG2kuza1YSEAsmf053X0zR04bkKqkEcbT+9brWkiIxpxnsmktH7/UVbw6RX+5RF0dtCwVr
 Du44AoWA==
X-Gm-Gg: AZFdTZfDMuWsJ6GZ4tVORmexhbxnfRLrQPq9Ij18EfRnYZ/u5b6DfQu2jOxM3Aj446Y
 AnazBPhN4URAw/SrDubBAv3FWpOPajG81pPyLLF7bulCW2NROCy3RiFYsK8pFFA9apl3SeFQLOj
 jz1PJ6cYlETpVWHXa/59cUW5IASFu2et3h9U95EmGSA3kF0ZGewnUcMWR31Vg+MPjoMfqj30jZe
 MhZwAMkPXrMOxpExzsFCXZt40W1kBpd/ZPl3hZ0FrOABoZVh5zrzk+rI4QUAF4W8MclfOR6eN7D
 TIGnoPCEG86eWWJn/FhABUr+zIQfv2M/ocyRYPvtCpgcVuLEiTkQ7Q0O1UBFxyAaH7Zzo2xQUJ8
 nsH0OiIXaG63VG4/Za42XPPwoHqgT9yTfxMp8W1VVC4mlBT6K00+TBXSOmS4vDQEbsPPmm7sTwD
 7Nigp56HtlijR2033Nkrwc5D43FnjOPvx3Qrc/BSmO0SJpn4pcy2OsM/gMmQj5vdiigcBfYLGP4
 B9Ya6WlgRB2Md8rY2WHQBbhewg0easfgApciP0GsP7y4aV9m+UYEDrbMLyLVusvNi1svd/abIIG
 3nxcJ9ZxXBqbsgozWSgJ74SwOruNhwWZblqQrqRHtdHiBRA4HznO8VbtaeOOke10FUwm/s5UzdG
 x/Zus50okUyZEZSSJ3b1Fl/GSVivWbovqgPmbqAw/Ka6f2aXoFNxyFZlFKDgJCUR7+Tw1HaCM/e
 aPJ+b3TCu5G9q6zsHvSner+lzuZfCvpamzRTwBEeA=
X-Received: by 2002:a05:600c:34c3:b0:4bd:a4e3:a6bb with SMTP id
 5b1f17b1804b1-4bdcf8be5cemr213077075e9.10.1798221478254; 
 Fri, 25 Dec 2026 09:57:58 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1426d1134sm18444581f8f.35.2026.12.25.09.57.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:57:57 -0800 (PST)
X-Google-Original-From: "Nexory (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 17:57:57 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527
X-Gerrit-Change-Number: 2477
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2477?usp=email>
X-Gerrit-Commit: 3dbce28a5296eb2411c2e7870c11146e956673c0
X-Gerrit-Comment-Date: Fri, 25 Dec 2026 17:57:57 +0000
In-Reply-To: <gerrit.1798191887000.I738088e6f36e8d0aa455a10f44e9957b1cbee527@gerrit.openvpn.net>
References: <gerrit.1798191887000.I738088e6f36e8d0aa455a10f44e9957b1cbee527@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTkxODg3MDAwLkk3MzgwODhlNmYzNmU4ZDBhYTQ1NWExMGY0NGU5OTU3YjFjYmVlNTI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <16bda5b112e6c5e8a178420781945c3b1ac3bf01-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xh9YL-000000006d8-1KcW
Subject: [Openvpn-devel] [L] Change in openvpn[master]: ssl_mbedtls: support
 --tls-ciphersuites
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Nexory \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: NexoryOSS@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Nexory \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4537413232487109360=="
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4537413232487109360==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="HmU39deIMxQ="; charset=UTF-8

--HmU39deIMxQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Nexory has posted co=
mments on this change by Nexory=2E ( https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2477?usp=3Demail )

Change subject: ssl_mbedtls: support --tls-ciphers=
uites
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 1:

(1 comment)

File src/openvpn/ssl_mbedtls=2Ec:

https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2477/comment/cbdd7fd9_038d60cd?usp=3Demail :
PS1, L=
ine 230:                                               : mbedtls_ssl_list_c=
iphersuites();
> I feel this not the best design=2E Instead of keeping the =
current logic of setting TLS 1=2E3 and TLS 1=2E [=E2=80=A6]
Good idea, done=
=2E `tls_ctx_restrict_ciphers` now takes both lists, so the Mbed TLS backen=
d builds its list in one step, and the OpenSSL backend calls its two existi=
ng functions from there=2E



-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2477?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit=
-Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527
Gerrit-Change-Number:=
 2477
Gerrit-PatchSet: 1
Gerrit-Owner: Nexory <NexoryOSS@gmail=2Ecom>
Gerri=
t-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri, 25 Dec 2026 17:57:=
57 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--HmU39deIMxQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Nexory has posted comments on=
 this change by Nexory=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2477?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>=
File src/openvpn/ssl_mbedtls=2Ec:</p><ul style=3D"list-style: none; padding=
: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bott=
om: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477/commen=
t/cbdd7fd9_038d60cd?usp=3Demail">Patch Set #1, Line 230:</a> <code style=3D=
"font-family:monospace,monospace">                                         =
     : mbedtls_ssl_list_ciphersuites();</code></p><p><blockquote style=3D"b=
order-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">I feel this n=
ot the best design=2E Instead of keeping the current logic of setting TLS 1=
=2E3 and TLS 1=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"=
white-space: pre-wrap; word-wrap: break-word;">Good idea, done=2E `tls_ctx_=
restrict_ciphers` now takes both lists, so the Mbed TLS backend builds its =
list in one step, and the OpenSSL backend calls its two existing functions =
from there=2E<br></p></li></ul></li></ul><p>To view, visit <a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail">change 2477</a>=2E =
To unsubscribe, or for help writing mail filters, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsc=
ope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:no=
ne"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bra=
nch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I738088e6=
f36e8d0aa455a10f44e9957b1cbee527 </div>
<div style=3D"display:none"> Gerrit=
-Change-Number: 2477 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1=
 </div>
<div style=3D"display:none"> Gerrit-Owner: Nexory &lt;NexoryOSS@gma=
il=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment=
-Date: Fri, 25 Dec 2026 17:57:57 +0000 </div>
<div style=3D"display:none"> =
Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labe=
ls: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--HmU39deIMxQ=--


--===============4537413232487109360==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4537413232487109360==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4537413232487109360==--

