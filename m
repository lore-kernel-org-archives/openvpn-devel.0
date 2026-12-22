Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6E8606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LkxyeZm/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ATn24NEr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=C3R6aTUv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bfJeeZbz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4hI1fg6fKkW5UkUKQbLw0yt49Pzdp7F0rHj4fNQcq9M=; b=LkxyeZm/FRptNk7qP6Kd818pVc
	lLu2JFnYK1DISd+qu9dsbdiSUlts+vKv9Lrl71S+HSrtpJJRvGqPW3RBlW03PyO7pjTsyRzrFVBBS
	JrAhsMYTHz2Fh9P5ChR5thONRz+4oY63N13DHGo6h6ci7KfGrldcCGx9qaJJ7Bls906c=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfyYZ-000000000wO-1NBU;
	Tue, 22 Dec 2026 12:01:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfyYY-000000000wI-222z
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:01:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5D2Bg0Xp/0NiUOi/tfVyv2ZN817nfOWajt+lN5XClp8=; b=ATn24NErT6aFFQj4rt5T1NgacX
 jUhUqiNJ1Wdbh9XXq3MO6MQgNwnyb9lYUC1s3+5KOBhNCgxlcDoA4XxnA7hE799mvHZHXziv1b6fi
 DiozC+bpBklYY3bkHtqVY8aBJ1+78pXim88UdEWKo6CBMXjWXHCFm7uZaWSrgICan59Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5D2Bg0Xp/0NiUOi/tfVyv2ZN817nfOWajt+lN5XClp8=; b=C3R6aTUv6MziS5irQpdCy2Nau/
 tUni0IBpz6CNrJw0ev2dsdB06pM2JiKYvZU3nLhsKjUIax8FsxQcWtN9ec7KFDdTuGe0c4nw8kbWs
 M/p36jDYc0Q6F7rDJAs0VFehLm/UUae3lh6hI+m0u4cPKk1UWTYXISRNiAfxhaUIe+5c=;
Received: from mail-ed1-f53.google.com ([209.85.208.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfyYX-000000008L1-16mt for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:01:26 +0000
Received: by mail-ed1-f53.google.com with SMTP id
 4fb4d7f45d1cf-6b587538a37so757157a12.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 04:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797940878; x=1798545678; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5D2Bg0Xp/0NiUOi/tfVyv2ZN817nfOWajt+lN5XClp8=;
 b=bfJeeZbzqOy/JLOveAwkWiP2r/WxzcyUzWq5MBUQonxKhHqsgqsezqFyeIocvCU3B4
 nzkZeLrHcewXTAY3r1yoOFUzmamSqQTZDIr24zfiZpRU5g49dCTvSv6iH0CEyCEGEphN
 adeYOlqs8jLq8zItwgAOsBx6xdUfi222Rb/V9QtBYUVR3b58JxkEeD5OxPphlxnv4RPP
 dtWPNMrXKnvg+atE4z8BOUN68T7OaFuWK1Q+yoA2fvoa8yqpUdMtGT7vWC9obwpIU8y+
 HDtCG/tKsYuz8FI/lJFx4LohpAeaeqh3n7mh9tF9KYoS/FnKiAl1bXZzcCvywMaa5mAM
 9JkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797940878; x=1798545678;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=5D2Bg0Xp/0NiUOi/tfVyv2ZN817nfOWajt+lN5XClp8=;
 b=YXFzdihDZIOuVS01FrQmjo7UJ2ZRWqLeo5I8wlKQMSqxH/28O/3juzZeciqH8cZ0MM
 S24HFse5iY9+O4JIy1d49Cxlf4gy9yHtp+0Z9Xm1wo08wpLToXH5+hJ1IjXJOs+N9Bw6
 f7qGbGVT2Il6075b0SWSZzXz+yhmAzoLqRnn6VmSjAPI8ibffxTLYIW0li8AsxZHHyyq
 5JLm+WtzMk1gBRuZ3jquVAZb2/Uao+jnZ6+BEmUmdL/n9MPu1eYWD/kTgXFL0ic4/te3
 2YPQZGvP0MNyQbL7n5blS2EQsDxtEG8H3aOns2L8ww2R3H3kR9vyZjnj5HYCHXOp+gQy
 rJmg==
X-Forwarded-Encrypted: i=1;
 AL+hErHNNaLeHYJeQpPrnuibA+Gr+VRBHS9j8KiyqkbAk4Reo7hQEmBjk3LWv7iX0HCl1xhOgzn1MgDuhLKvdz3s@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG3nZUqTjJUNEIeZxtUqKl/A08AYMEglV+CVKzlFb/ZEn7ipPhO
 IGeLtcjtXo0b7cS9fGH/DTBTBC2TS3XxS1COC6ToXIj/5M6/QoKeUPMGkn8yjjmblYC8a0q3hLq
 JTIgQd4C7jdflTgiWeubfoIp8oa3C3yuhx1g+gYNErJEzIEp7cMR+/uZB6ILVGit9qfNNFkwJP8
 Z4rWn7DA==
X-Gm-Gg: AZFdTZfBTyXvlQD3XUV4aJ56mdLb9xdiClXeoWxtZlEtqxZCt+qIoBVP/Cc4Bo4b8U+
 c+H2CLUt+pnXCe6qrgVbsJPyNN37x2knAKZywkDlUOSZmm8tawLCNl2NhL5+NLYcfAZ7+vyTMGW
 0Co9NW/VCdmiNYaGQZ/BjnaAYxD+076hxZxLWwVx+dWyJiD6sFg7z5xOYK6jm9Medd6DoxUYN9w
 lxHsrf5nXKurpR19E7o2BeWUxqvLR3oWZq5l9o+STzYkHvhoOl8xkF1pq6FFcfJw6aSr2R7+QZw
 ToeUlRyijU/wrLcISgJ4KpB2hVzeETIjQAF2nZYOXM8+F7UJJ9mnXqU40bZySnbnJNjxQkvvSuy
 n5MON+n1FRaRV2CIwhI4c5wHQpMAXwT1Qa4NvrORR4949n5P1rX+At4NRsG2+hpRM3fqtlGlUst
 YDouOkLH/MPsB/3bD/+/zveZ3R/m6GuKCWFs8kYY+VwL7T1ym1BxUdKWylgG6wQLdDcOTXxXpAm
 m23tbutULYBsaR2eMvTIg220PyLQszJO7BhS+d07YXL0K6APdY+CWtJg5swBdpPMx0YtllrFtkj
 27i9dpYJZ3hd5m8+wewO2J/awgUmAf+FolF8F90rC2maPKqB37St1XtZcxvjsPeP1MoRvy6KBMt
 8bELCd7lS+nSvPjaZvVkRw3Uw16GJ09FY0pwMmFn8LHIfr0w3niozZ7P5YyULYpc6JOA13KYBDI
 yx0x2D6yiggPDuwsA7vS0XDIEGL3B7LjE4gpRXxQ==
X-Received: by 2002:a05:6402:4591:b0:6b7:b872:27b4 with SMTP id
 4fb4d7f45d1cf-6d2ff8cb66bmr1148347a12.21.1797940878156; 
 Tue, 22 Dec 2026 04:01:18 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0bcc1ee0bsm2839584f8f.4.2026.12.22.04.01.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:01:17 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 12:01:17 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: If5df0ec9c96b2ce55e04e3bb4c799d48e983f534
X-Gerrit-Change-Number: 2464
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2464?usp=email>
X-Gerrit-Commit: 477812ac952ac2c4331fd0eb3771d22f2ee90c9c
In-Reply-To: <gerrit.1797937301000.If5df0ec9c96b2ce55e04e3bb4c799d48e983f534@gerrit.openvpn.net>
References: <gerrit.1797937301000.If5df0ec9c96b2ce55e04e3bb4c799d48e983f534@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTM3MzAxMDAwLklmNWRmMGVjOWM5NmIyY2U1NWUwNGUzYmI0Yzc5OWQ0OGU5ODNmNTM0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <487cb5dbe6632697601f14595f4fbcb018eeb7bf-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfyYX-000000008L1-16mt
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: socket: fix use
 after free with --socks-proxy over UDP and --preresolve
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1914385025605870290=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1914385025605870290==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="mFDpl82dhuA="; charset=UTF-8

--mFDpl82dhuA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Steffan Karger has abandoned this change=2E ( https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2464?usp=3Demail )

Change subject: socket: fix use after fre=
e with --socks-proxy over UDP and --preresolve
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Abandoned

Duplicate with 2180
-- 
To v=
iew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2464?usp=3Demail
To u=
nsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail

Gerrit-MessageType: abandon
Gerrit-Project: o=
penvpn
Gerrit-Branch: master
Gerrit-Change-Id: If5df0ec9c96b2ce55e04e3bb4c7=
99d48e983f534
Gerrit-Change-Number: 2464
Gerrit-PatchSet: 1
Gerrit-Owner: S=
teffan Karger <steffan@karger=2Eme>
Gerrit-Reviewer: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>

--mFDpl82dhuA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Steffan Karger <s=
trong>abandoned</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2464?usp=3Demail">View Change</a></p><div style=3D=
"white-space:pre-wrap">Abandoned

Duplicate with 2180</div><p>To view, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2464?usp=3Demail">c=
hange 2464</a>=2E To unsubscribe, or for help writing mail filters, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2464=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: abandon </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: If5df0ec9c96b2ce55e04e3bb4c799d48e983f534 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2464 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Steffan =
Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Eso=
urceforge=2Enet&gt; </div>

</body></html>
--mFDpl82dhuA=--


--===============1914385025605870290==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1914385025605870290==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1914385025605870290==--

