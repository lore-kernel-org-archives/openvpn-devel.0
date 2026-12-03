Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE20A606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CvQZsky0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IdopyM02;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bdC9RyhL;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JgXPzWFN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4e6wRxL2P+K/cMq75GMFnE3MPZPv1X0BBE4qapIOtZA=; b=CvQZsky0VytC+12hGrgYTYNoMR
	OF05Xjxy7dMRY7VnWYlBlst8emlERXIeJwY7D6dys7Ss4WeNm+sfvy/agdQlCZ+Jmzv1a+q9qGxQ7
	P7VKeLVs9LUnoQFvlRL/G7GZwlGf5U9bcMFGhzG8lVgCdFCHKd1bxT24B/5RE6OJ+nBg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ533-000000000SR-3pxW;
	Thu, 03 Dec 2026 11:32:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ532-000000000SK-3OKO
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 11:32:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UicrzdjJF6IvMz/sryCh6RsB0KGlOG/P9OkGePN5AcY=; b=IdopyM02s2ch7uZkUd+mGBKbEL
 6SOHmHMF9+9KT4uMbrmEN0OyF426nvxgk7fnjIZ3gSAorYvRli4EgiPVsbMhrnbDY7b5Yp5tf9JK8
 D/HqCd9QYii5s9kpVVgcKTdMihLSc2AkWiAAJdjNQC7jm5pYOt1bpeygu28pyUcPmVFQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UicrzdjJF6IvMz/sryCh6RsB0KGlOG/P9OkGePN5AcY=; b=bdC9RyhLMomJW1Wrj3sRRoCOLZ
 zOlgpfjBTjpC1GDUk4SpwfMhtTTRz4a8TYCMmHFDhMqxR0/TrA2qxNma2t60cA7t7jFxoW95+ilqY
 BjQIFisnJXu/rRWJsjsty/A5dj6nBJ0vZwNGq1xFrEhnWL3YjyZu1uB1ZBFFxgxMdy04=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ531-000000008DU-1Igk for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 11:32:24 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so72817645e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 03:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796297537; x=1796902337; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UicrzdjJF6IvMz/sryCh6RsB0KGlOG/P9OkGePN5AcY=;
 b=JgXPzWFNjBVXIHekV7hBPO0rc00XYN38kEIoFCwN+K63cqKpyfSBAuMk/j0SitEI38
 pKQk1p43nmY7ZTrS9CtW/9tli+D9pAxBicPvfRjpF9ALS/XF9hjAitevCU1UkW+FJmab
 FjlytHlH8a/4dH489iq1meQYSZGKWWGYcPLVsMeh+UQ0VivnLT9WSNbzJMFFm2BFez10
 m+HUBS7YHvqZuolQ1+gAqNvespo7yedQmqd20q2yXblb3tvT+bFPyycZzyy+kPqxyDUA
 iDn8dlfhwWztfKS0WbqpQtw7SW11oo7dLZgc9uNymVkpgnAHZjdw8bRecX/OBYhZyILW
 tgRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796297537; x=1796902337;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=UicrzdjJF6IvMz/sryCh6RsB0KGlOG/P9OkGePN5AcY=;
 b=1dgtWvjd4njfj9xzq1AlLd1NWO7phDa39twHjp07LiWwWIpE557a0Tm/Vl4KRb3KWL
 U3CDLM45H12gWyRGWXqaXW7RCufIVua0njsWiUKLm+IEvKG1SPOqoi+o2DlJfi0GIJ1Y
 ITsCtD3/8sKVK6eDC4Vi9LtCAR/9TLOOhk2sPWpmfgZ3aZKX4bkxxKd7ZM/C1mb3rIOh
 VBfDL4I7CHMqM0oAnoBY4eXFEtHxa22tHxJPiHqUhyI6iw+SSGZF6xZKkwtQPopWA3Rb
 MO9H+4Ea8BrD1C/1R/76YlT8Tb33bf2fbL0YV4dRw+J+HLIMGjpFhw2c16+3ZDN2sxfE
 ksRw==
X-Forwarded-Encrypted: i=1;
 AL+hErHmTUy2DeDevyLU9Ko1m+lpPUrhBFxuSHOhU6sP12vZg/aNsGd97gcb+aR5VXmeKjV8sWmolRLf/5RaOrK1@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8oIHA+mU25O6pcNP5cjrQUhl0OoHzbyHx9yEiMK7+BW+WnpEc3
 apw9S7Ncw8tiY4R0zfgks2mgVHj3Oi6tcfnBkLz5/ghjz91/LylDRZTBSUw7FSN8h/ULZiZo3PJ
 GCgYcclUBAEo2FPA7SRrL4Vxhn/BiuYLhoGtmuKXKOMLAUAFufMyjEclLvfh1M00w2xEP8BMZuB
 q+u+xdag==
X-Gm-Gg: AZFdTZeAAqysqnXIOuKAYlOG6kjNrMvMSppSh90QWVpU1f63K5XcByCwRW0D//CUbXU
 OjwtmF5yYAHKl4AgZp60WNvyyJULYzGnNg82nZ2ZsFFwDTQGljXfh366nHGC/6SvavC599d2cKf
 sWUYtFR1J3YkS4JstOCoTaOhi7E0IjzoRkV+zjccKFMjiw6J+Hx8x7Gscl4COz95EaOr7wP9DIt
 vWS4HeODO/AJJAyIxajxJLTSfh5rM+Ghq27hyTWBLeg4slK0bNiHuZouZET+QAmMkXa6/s3pC7E
 zMxwMa1HGYpD2qQr9JTTjy3Z/ybSF0EtAcPtj205GrZS4ijHJ+A22iE+jCqfHzCIkaONZoGgHQY
 f/WvNBjJym0oywvk2Ev4hHrmgINzI9rfidRYY9X4NweY7zOwLAbzcIz3qqWBF5Gqaas787IaZ4g
 UE+N0zKbkLXMOYWv/cefYOYTaE5MATqKFv2RGBjPg7oCAnqo8Yjx5+CuWMOINj0RA/HHORBCS4z
 UbYscLbF2CNZ6s+qxnmJUfnTJ/aT4ufa3vFqQy818GLqTN1h42uXedmS/j2HhQ+bP1tXooZzElS
 1misFObf6q7Z92fvWyn1kyWM1pHhQwlg0FwAp3NkR0v1vmSdlUE2EsQrhaNDb52s8kk/yDBIAqi
 ZtOvjXS2at877wqLO/BePZsTf1cBE2eSAlQyo7TMhtpCffUElseIKLh4MZm2Vl6i0E3S2EEVQmE
 0bgQRZpqAnJiAjaw==
X-Received: by 2002:a05:600c:a05:b0:4bb:5e6b:49e with SMTP id
 5b1f17b1804b1-4bb88807c0fmr860071835e9.6.1796297536600; 
 Thu, 03 Dec 2026 03:32:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe005f4bdsm63004735e9.9.2026.12.03.03.32.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:32:16 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 11:32:14 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 5b126b617b64c26855991197fb702340b2794c72
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 11:32:14 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <13e36f3eb32cb5385b3de79af2baee34508ae798-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ531-000000008DU-1Igk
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
Content-Type: multipart/mixed; boundary="===============5219841902028089038=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5219841902028089038==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="alFSM9S4cSk="; charset=UTF-8

--alFSM9S4cSk=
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


Patch Set 4: -Code-Review Build-Request=
+1


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8fe2cbeadde3ba=
d2185c4cee824ed2fe307e29e2
Gerrit-Change-Number: 2213
Gerrit-PatchSet: 4
Ge=
rrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@l=
ichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>
Gerrit-Attention: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Atte=
ntion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Thu, =
03 Dec 2026 11:32:14 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--alFSM9S4cSk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe=2E </p>
<p>Frank Lichtenhel=
d has posted comments on this change by Aravind O R=2E</p><p>Patch set 4:<s=
pan style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padd=
ing: 4px;background-color: #ddd;">-Code-Review</span><span style=3D"border-=
radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;background-=
color: #d4ffd4;">Build-Request +1</span></p><p><a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2213?usp=3Demail">View Change</a></p><ul style=3D=
"list-style: none; padding: 0;"></ul><p>To view, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">change 2213</a>=2E To u=
nsubscribe, or for help writing mail filters, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope =
itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"ac=
tion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail"/><meta i=
temprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displ=
ay:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> G=
errit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: m=
aster </div>
<div style=3D"display:none"> Gerrit-Change-Id: I8fe2cbeadde3ba=
d2185c4cee824ed2fe307e29e2 </div>
<div style=3D"display:none"> Gerrit-Chang=
e-Number: 2213 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 4 </div=
>
<div style=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmai=
l=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Comment-Date: Thu, 03 Dec 2026 11:=
32:14 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No </di=
v>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></htm=
l>
--alFSM9S4cSk=--


--===============5219841902028089038==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5219841902028089038==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5219841902028089038==--

