Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8CC606A331
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=P217avt1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bojj6zo/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QPk+28Ew;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RPRWsvOZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cyhmXcnTSV/liFoA1idi5mAGuqyplIq2++bEUL+tmu4=; b=P217avt1dn1+x7v3pHBiOlQzzp
	0lAjUETk25uo9uhI7/0RG3Keo8x0z6GfI45KxGWktC+EiSMs7Lhld0nlSvVQmtRp1aJ+1ErmACulg
	4qhLKqjSPjVZkdQHvKyLqy5quUqIGtpj+PfUkdzD6S7uSgE48b1q62UKQoxHkg8/EoCw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdxMp-000000005SL-1Bl0;
	Wed, 16 Dec 2026 22:20:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdxMm-000000005SE-39ej
 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 22:20:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FlTOfD/osIuMjc9OfOZ2W2tx5PPTCH7/Fz5ik3JK+FQ=; b=bojj6zo/OemzADi+MIQzQJSe63
 FxxnU3G6u5BSfewq2vC/d8P5mgFQ1UaJ90R5+Wj8+FTMMLKxhg/KELRh4gEO7h7mx4WLx86L0aSGB
 UZgE2ulIq/dN8pkNYaDEgbdYSvyXWTPc0qMr8jlMuhoF7EgU95qzsSvRTzFfzVb9KnjI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FlTOfD/osIuMjc9OfOZ2W2tx5PPTCH7/Fz5ik3JK+FQ=; b=QPk+28EwbsXzog0xCpArKZtAvL
 EGfM9dxA7V8namc4IM5zM+tzyjxZnGeG9X667S9F1nqxgyYY4DDL5ivDYlY+nXMWeTYRVW3urvufj
 tjys/1MQKL7r1nYPcrMa3hiHLNVqjthoqXlQbwlAktPj9Ex4+1Atyf9ERUjfHDUFMSnY=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdxMl-000000004Yy-3PWz for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 22:20:56 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so39646f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 14:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797459649; x=1798064449; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FlTOfD/osIuMjc9OfOZ2W2tx5PPTCH7/Fz5ik3JK+FQ=;
 b=RPRWsvOZIZxT5EJMj5FOm/2B96w4C0HhKDVOx6STQQ+MtB7kBvRSIIbKkuK9djbwQq
 XP1rrUaf3O9wYFUNqrN3kTapU/Go70S2kcv2yqYm/Uq1IueW1gdxA/XDBwgCdzAh7X0s
 +Asa/6XTKw59PR26JXEDVs7J23Jk/QDGCCoHoTsBCW61IKx8rN+vyvdCUJI+snzUFRd5
 jQ71Lynk+JUL/2WW+xDaFiHAUA/h732wQRS5ojNcWj2YR91zwWNk2j2wM3i5vGAoylSi
 61CctvNPpiVQf/iBoOGyADGvEIcYzZyCAaLJDoYwmQ1c0pwIVDmaBiSykhrQM+y6xkgf
 t8og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797459649; x=1798064449;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=FlTOfD/osIuMjc9OfOZ2W2tx5PPTCH7/Fz5ik3JK+FQ=;
 b=0IWgJVHQCp2zSUWK2z4WQ8FjhRXwF2mgRIIJsELIpYRXsUmJnVKb2OtcGKo1g/CDAO
 CyKUj4fFD0Cxh4hO+ZJUUbCaqOKxm0Boml/Qma4gXuEQVpdN+lCTL8HlCdSoON6dCSUI
 QxtRKMHBfGJAFXp+D/6PaZIokVAAkU5hUo2NWgGrPiWW8/6v1lte7wjbuqRnnN3gYvou
 jEHWMiYEuKXpXGwsV2+EbSx6vVOS+qmfkzCc4gGE4tfIOQ1RA2s+sE2LGcSYAc4fqos9
 dvZBPfaBJw8LbPagvR1mFZF/wfKZ8GFbpqtFT1rKaH4ZUX3ZGoxZbZQV6MylUtar6hya
 QlTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHgMdUxlq/0E0PksyekjlP9TRAXRV23x7QmRsgoTdZBKtu66j3CzQfS4VXKnjWQa0jrM3NHB6Lbz0YYNx9z@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEpXLzEqBVKlBIlCzBfZp3w55CoXetb4guR42VDw8D0VrMDWRv7
 d5cFb6/ftvMPewhk+gh9HnLeEISOXxQWF8F2mlvCZt5s8NSpbPsD/7Hn4pZ4Hw6yW0bsrk3/r5N
 c96h3nFmO2Q0e8iahT5ofRug4ISPTr6sssnUzLaYdOxWugXbUJ2CLHMLfrGQ+KNjWCc5w
X-Gm-Gg: AZFdTZeVFLoE5cXMJ41mG69zy2hgR0ahepV6ZlGX7PJfHelEl+SiZh2fZy3igC+HM0T
 /Ab1EOVfc4JjdrFpjS7hbx+Y0NeCR3iEzCEsOj2HZwTLYA6f5W3G/6//TZM18ZIu755axoyYpdz
 IxjrRx+3psXnhV1zfCjEb/sttjK4Z8J6jOb18nUOgq8qIiHOe8bDMBRSRcNfoLZsguHfD6E5CpY
 5jdW0+L64efhPLRzMqXOGrlPtLkr2MWeQSy0NEDJ2y96eZ6HYJY+Mn+kT6kx6G01VGw2JiKz+Lc
 /RyiCFqxvDX0N0zzUaanJgijZE1iDXA31F9XepD99mEDxH4cia/CYIgTThSbPYRlVDattbyBQnH
 m2LCGYmi877LmvNniYLVb3QlSIt5wo3cKEKlgy79MBG/8rLRwMnsL/ihXk2cjt/y1wYIlrX2HkR
 XiLcrjSSgzCy3lRZDP7fgcucPHGohbK4SbvTNBPEfBe9WGm+1UK+NLcrjRk1FFVYtrkL5NeVqzU
 9EBKfaaZ7OSZ0ZHQSjPqUe1gKsDihDuaUOYRVx4r7sVlA9ZEVHiBrqHXrG+90Vipy6NwofEOUna
 fJT5Lo5u8ZGaysFvlKTQmaPnggpLbKIHe/xu7TL4Ns1WoIBxgsLc+eJRoJAAdLBtj6u5OxrPH3T
 l9Lk5v2mPbyMvNHfd3njhQmULa9y2Wgv7VB/ztZQNc+2GphmqetSXmrfiZl/UdEYsdSe502ORGK
 YU667NlJPSrMjI5uf62f8HxoRuXo8Peu6aT1BDaQ==
X-Received: by 2002:a05:6000:4381:b0:4eb:e388:6498 with SMTP id
 ffacd0b85a97d-4ebe38864e8mr671245f8f.36.1797459648987; 
 Wed, 16 Dec 2026 14:20:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5ccbf694sm8222723f8f.57.2026.12.16.14.20.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 14:20:48 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 16 Dec 2026 22:20:47 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I4acfbc56e62b741c0db77a3aee062c321a4d8a18
X-Gerrit-Change-Number: 2441
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2441?usp=email>
X-Gerrit-Commit: 0538343ecc22bcee5a141d675b2a9116ebd780c3
X-Gerrit-Comment-Date: Wed, 16 Dec 2026 22:20:47 +0000
In-Reply-To: <gerrit.1797392035000.I4acfbc56e62b741c0db77a3aee062c321a4d8a18@gerrit.openvpn.net>
References: <gerrit.1797392035000.I4acfbc56e62b741c0db77a3aee062c321a4d8a18@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzkyMDM1MDAwLkk0YWNmYmM1NmU2MmI3NDFjMGRiNzdhM2FlZTA2MmMzMjFhNGQ4YTE4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <58b577d80000790bd90ef48be081486f10191b17-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdxMl-000000004Yy-3PWz
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Escape control
 characters in the OpenSSL certificate subject again
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Max Fillinger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: max@max-fillinger.net, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Max Fillinger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5170630898759268913=="
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5170630898759268913==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="vPRDv3dkRyw="; charset=UTF-8

--vPRDv3dkRyw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Max Fill=
inger has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2441?usp=3Demail )

Change subject: Escape con=
trol characters in the OpenSSL certificate subject again
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2

(1=
 comment)

Patchset:

PS1: 
Looks good to me, and the new test works with O=
penSSL and Mbed TLS!



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2441?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-=
Id: I4acfbc56e62b741c0db77a3aee062c321a4d8a18
Gerrit-Change-Number: 2441
Ge=
rrit-PatchSet: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Rev=
iewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Max Filli=
nger <max@max-fillinger=2Enet>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>
Gerrit-Attention: Hansaem Wi <hansaemw@gmail=2Ecom>
=
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-=
Date: Wed, 16 Dec 2026 22:20:47 +0000
Gerrit-HasComments: Yes
Gerrit-Has-La=
bels: Yes

--vPRDv3dkRyw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Max Fillinger has=
 posted comments on this change by Hansaem Wi=2E</p><p>Patch set 1:<span st=
yle=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4=
px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2441?usp=3Demail">View Change</a></p>=
<p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"m=
argin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; paddi=
ng: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bo=
ttom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2441?tab=
=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> </p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Looks good to me, and t=
he new test works with OpenSSL and Mbed TLS!</p></li></ul></li></ul><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2441?usp=
=3Demail">change 2441</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2441?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I4acfbc56e62b741c0db77a3aee062c321a4d8a18 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2441 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Max Fillinger &lt;max@max-=
fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment=
-Date: Wed, 16 Dec 2026 22:20:47 +0000 </div>
<div style=3D"display:none"> =
Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labe=
ls: Yes </div>

</body></html>
--vPRDv3dkRyw=--


--===============5170630898759268913==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5170630898759268913==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5170630898759268913==--

