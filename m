Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B28606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VCaiGd3f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XOyegvT5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aTXBbwH1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=g3wy/7Lp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K3yduQdHZSM/dNgNjX7X3MTrnZKyBvQObRYZ5a8/yKI=; b=VCaiGd3fIfdS2en7fvqWAogRpO
	36fsDXqbszDDpBDHw+xueeTje/6CKHEqTPhOKxUQZAsvQR2nQFAZL2yo3eA/SI1AieNY8i3HA2Xon
	hOfzmyk3llm5qBXb/LAoL9HvfsMGdGDExAXPEUesFO+BS7korxJjQM+pm1gc/+TsqqME=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY2zf-000000002cd-3KsG;
	Mon, 30 Nov 2026 15:08:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY2ze-000000002cX-2gPI
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:08:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4FyB1evE/pdrT9PSTDvOYLRi4krnpxyHXwpUgpeHJvE=; b=XOyegvT5JiX4ezoTti9oZbvIUm
 UHZLbqyrjzLUWDB0tshwIj0TlXkj8BqlgYkK3qA9Ip31gSo8EQgm1kEVKV1oNr7BXPqPTgdRPAf/W
 tLwSf/ECJ1rH9kXoUIr5lO7tFAzC21/q4RFy577Up6tIDxQezfCqGpds+fxdNimhJIJU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4FyB1evE/pdrT9PSTDvOYLRi4krnpxyHXwpUgpeHJvE=; b=aTXBbwH14n1aSwgjgCR8odbSs7
 iFHR6DTjHYugaQOZDmkL49WAu3mA+u40ZFsS7sbM6YKO0t9vcIlMTIUmuc8vIXfb1XUe18OWMIx4l
 rk4Z0IpPD/KZBAHQQMVICmBHmaJ15vzwMKRaUrNllMCtzxbtmA+qv9rvmZeYzuJ+Yf1c=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY2zc-000000001G2-0xFE for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:08:38 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb55cda775so64604035e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 07:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796051309; x=1796656109; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4FyB1evE/pdrT9PSTDvOYLRi4krnpxyHXwpUgpeHJvE=;
 b=g3wy/7Lp8cBiSAygGiTONSOSC9ZWw5jJNdKgBcmcueUcDfhFWV1KDCNI6iOtW6//jn
 zKYgb2H47FKhqM3mlLjjGiIViOqUd5wMjlh6Kqb/1nArGTU6+oPK7XOOcwM71v1PR5Wy
 dQDGPXL/LXSzqFU8yfYL7Fh+MfrKL8+SYiYBTL94C4o9RnjhQEgYCzUTw+mhGA6Dt17g
 P0LhH+vbAWglGFWTXfP7jlwY7+/LC+3MwCf2co1+1q9h3M1jr6hYEn/Jj4X8d8NKxeVs
 dKDhnz9eMSVGj143Fl7QCr2BxFZpirLBZBhAQ6bvi12DzA0AeIJYo7RvTybohW2r3UXs
 Gn2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051309; x=1796656109;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=4FyB1evE/pdrT9PSTDvOYLRi4krnpxyHXwpUgpeHJvE=;
 b=I8H8oqWMD7cHXcjiWQbax0m3/gmuCLQ8rh6u2GQ5k2MY+bvaV9HVzk3pfNSweFMeSq
 7aBb5F4GTjdSPN3SkJRCysOagdHR4vhJQWu06kJDGP1zNElK6y6TWHViOzPGWGLJDQv5
 bEu5ZqIVIQNN0HS3oxbq1lYvTCqEeJKXh6scWz4aLLE9Qom9Y3OrxzSZTVADpxlZKTzc
 8hw7uKaEntyVLyDcjno8FbeWwhTQ2u5h08KUO0lJ5HqS9yyNJECMjO/sfBgKPyGx81L9
 lffDBgyXyINtDq/z6WLzmVDvQ0CuNiqwLwbwqEOJ9A+UZhZdxz8ZcpoyA8VHFQCVBbL+
 8c4A==
X-Forwarded-Encrypted: i=1;
 AL+hErFiAb44rIRJF9LwkLqAT2z0IZC+5fOMqjkhd1hS6o8WeyZZL+gl2Znnl91ygBX7rFbqz5mLQ/KqKppkepl9@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/RT25jR7Z6YjiOtS9t7QSGtGbSZEWZ2HLju/76rQa/a0sb9eMk
 4hmoTD8ocCH8TdUoKjhyRDxlFE3PkOWHJxf/TGP1gE9NoQ3QPPDRHZQtwjU7Oh1//Em1wuKg2HB
 s3qD9GDYSNFTMaLtd6sA2u2NcPk2dvFrz7IvpGptaa5qmz19ITImIfUyw0OQSvNO8K2FF9qX0Ow
 MaB/1c7w==
X-Gm-Gg: AZFdTZdGH4H6pK3aQ6WjOneCK3DIrth68FVmcfqHCN5cTHRVDwUCME1tkGgyliy2BZW
 iESV5OV1J37mGKf0nUHwOCsO1rysqx8qQUF4LzECS/uVfey4VZmKSd4/IFdQenLY1QGjesgB4CV
 mf+2IljngaPdnTzhOJXxzZnqxgyZuVdhP7oHgSvtKDDtEoZTwNbd99k/k3J4prsOZG+WO0eNX7o
 dAzx7K2oxu896pn7syIYOi4u4I1/xIzo9x84xabEiQ2i8khC2I4vPB++bw1l387bvbPUHCUl53W
 tCRkj9Bow40KwTeClXXjv39XFXPjZtMRQzkpJ6RckgsCWFVfZ7LYulZbyEiEhZqRlIzlAaLU5Sf
 AUcmffaXNUZYTjFX8T4Sxdy8yoHL6MJVLooJ5NU7qKGPX3sq/MlSmT5+1GKUwvkYnrAQuXeywW/
 x7gR3/sDJKN2cU9FyW44HBYX9U81G0E8zCil8h6we7T7KaBf5HdWzjNiSKhKcAzhjESYpfkVf9s
 bzu2mKj2vUBggf72+VBWhoro6llRRDVmQJ2BKs6IaO+ZcY3b194ztIZAF2YfGL6WgDBFQmBPE2x
 /fuybCdYIkTdJQzymV09u8j6wI7b9TbvaFR0lnff6ea7otUN7nhuD3aTxZxVxzVpQIc/SDIOVbW
 vtlBsL1t0P07Wlfi8TNMLKtFG3B96qbmvbxftHhYjKctsbk476bNZs4xL66uOKfp7V49LlnY9r8
 cU+NpqHd8R/jUk9G6N
X-Received: by 2002:a05:6512:2522:b0:5bf:c94d:4b49 with SMTP id
 2adb3069b0e04-5c1b7bcaf55mr8913375e87.12.1796050973150; 
 Mon, 30 Nov 2026 07:02:53 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab65cb41f4sm62967533f8f.7.2026.11.30.07.02.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:02:52 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 15:02:49 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 9cbbf819dcc352e59843110c3bb0ceae5378245d
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 15:02:49 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <40bb7e53b2c1d3a7518c348346c7afa3fb79f5b8-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY2zc-000000001G2-0xFE
Subject: [Openvpn-devel] [M] Change in openvpn[master]: configure: add
 compiler and linker hardening flags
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
Reply-To: frank@lichtenheld.com, aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8084358567865783497=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8084358567865783497==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="YVvRuvW+wVY="; charset=UTF-8

--YVvRuvW+wVY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe=2E

Frank L=
ichtenheld has posted comments on this change by Aravind O R=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail )

Change subject: confi=
gure: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(1 comment)

Patchset:

P=
S3: 
Please rebase on latest master=2E That should resolve the remaining bu=
ild failures



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2213?usp=3Demail
To unsubscribe, or for help writing mail filters, visit=
 https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: c=
omment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8fe=
2cbeadde3bad2185c4cee824ed2fe307e29e2
Gerrit-Change-Number: 2213
Gerrit-Pat=
chSet: 3
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenhe=
ld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Aravind O R <aravindor@gmail=2Ecom>=

Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment=
-Date: Mon, 30 Nov 2026 15:02:49 +0000
Gerrit-HasComments: Yes
Gerrit-Has-L=
abels: No

--YVvRuvW+wVY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe=2E </p>
<p>Frank Lichtenhel=
d has posted comments on this change by Aravind O R=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">View Change</a></=
p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; pad=
ding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-=
bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?ta=
b=3Dcomments&amp;usp=3Demail">Patch Set #3:</a> </p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">Please rebase on lates=
t master=2E That should resolve the remaining build failures</p></li></ul><=
/li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2213?usp=3Demail">change 2213</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2213?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2 <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 2213 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none=
"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: Aravind O R &lt;aravind=
or@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 15:02:49 +0000 </div>
<div sty=
le=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:n=
one"> Gerrit-Has-Labels: No </div>

</body></html>
--YVvRuvW+wVY=--


--===============8084358567865783497==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8084358567865783497==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8084358567865783497==--

