Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B702606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=D277Vw5T;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HSE0bwf9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RKIuPwZY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=H94+cNlT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mwIX5VZ4awVvoegHczrAO7QsmcKW8nwfGbJoBCQu0mk=; b=D277Vw5T6Gn6dLuMamwmKZTdMz
	KUpS3P5bpycxaRJClG98uIeJO1cpJqLgWzuuOD7jebOPDsgzX+o+8r0x7AsW3zAaBu9DDiLLZuRqn
	cAXN4dGo6mhPQ+Y1Rg8QSePzXT5zNo2rXdMk9et6H1+FdxpOz1THoTn8Y2yZPjpt4frM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeZxR-000000007F6-1Gfn;
	Fri, 18 Dec 2026 15:33:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeZxQ-000000007Eu-1y2k
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:33:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sZgqkOgd2WV2VieCaI4xD9VKS9jyMa+8wAcJoijGeYk=; b=HSE0bwf9/5Y4nHB+uBCX1xPVgA
 QE/eL4iE7SiBrpGyrGB27kCUV8qh0j3CJl70DV1Po+IceruoBZTEUstgY/KNDyicLEPraLZWOxkLB
 jCPwiHbuSerV3waBdfoewLDfHXRLjsOYTuNKpKj+9s33IVGAULWBRIZn2bnwFR3nJHnM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sZgqkOgd2WV2VieCaI4xD9VKS9jyMa+8wAcJoijGeYk=; b=RKIuPwZY8yvedgH3VpomJf3XK2
 Ye+0HAEMl0Pb4i1Zk9QiJzwpx0pAysPMxY6Jh1eZSI71WTF/1w9kui7hPEhsb5OU7BStwfFFyUyNf
 EbE2Go0r+xXu1WrUW2Cbrj9E+1pAYwyvLKR3fMClogROWdDtP5TI+pEIl4RpyzhU14TE=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeZxP-000000001m1-1j5d for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:33:20 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so20616055e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 07:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797607993; x=1798212793; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=sZgqkOgd2WV2VieCaI4xD9VKS9jyMa+8wAcJoijGeYk=;
 b=H94+cNlTfInNHc8HWqJda7JMsC4EOtCufqATmUcNkCTmWVsXOT+5gTSZ/xF8qtmSiM
 c5OCHyvBS2HzEZaQ5aoO7gRePnz1zwD6kws35ZLDNBsOYvrH+njOVVt26uIfnXG4vrHy
 tfdCOofli6Y4xAVyoNPS2ZG0eGH51qUWzYFpzdt5LPX4YfxEwrqMEjXJyhGdTcACVLj8
 oMXCFOKPpZDGn5OgXE0MM70vzbgkZVzaUsSwrjWd5zF3+CxjEAa6jPwMvNaRLQIA1KAe
 B6xvTMsIMnKdwH2jmJzDGc64O4FMuQhMKb1+0NPtIHB9A0W8kylQW3Gen/r1aI5G5jdg
 R2zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797607993; x=1798212793;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=sZgqkOgd2WV2VieCaI4xD9VKS9jyMa+8wAcJoijGeYk=;
 b=gZ82VO0LVuuHj6MMl8y3AobxMoWrdqcYTz49s8QMlnlDfF5nJQ3o3AowyepcAG2l0F
 L0/obrSKBdi/AEDBZBhZ7XHfDfYysH6s/IY1qh/pzvkG/9YudQhyiGwZ79cL6vqVMOR7
 Qs4vxriTgokVJRvGMEI5k8ysoD9X5rjD67su+E9UJJ62emqJDbPxCGQ2zJ66iD0gJzW6
 V4qWm57Oiib9/iyunkqyCcIahMPtIEzly7q2qaab55+i/ieKF88YsSaLa5wGJ2vYzDG1
 NsNj975911BrqHdmPkEOg+UUPDDmYjssIC1Rwi1N6v+0X0cHGFJ+OT+45BP7HrxwIBby
 +gfg==
X-Forwarded-Encrypted: i=1;
 AL+hErEe/hXZhBG5rPjbtLr3iNI0RoPKEhYkAhz5QGK6vJkb1nQhspiRLkOzeDOJqLwR3aFWSu+lz94SQuiAk2gH@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFFM7Rv2EMyRbwpC/yQYmgjBYml+Qct7/CrTnhiKtJi0UnwjTGS
 BjDOJQEWg+ZICd5L2HrMkbGLx+T08/evSrNMbDp0WYpu1Pkvyil8kjUqsmUumrnf1RDZlqW+GeI
 23rLCKNj4Aj9tAqHoBJFgkoKsf62o0iyjfHGXnTaRkibfJ+MhFGFxxseqvJY59NctfL1g1ej6ns
 Yx/qO9DQ==
X-Gm-Gg: AZFdTZckNnQdfvj2CNDdFnuk0tZ+1FaiF5k4J7eyZ/juHDrWGupeutGBFG6gKcrLoJx
 StffdWM9OBAcFO65m6BWKM+YSEt3FG3DsxKo98S40Zc3KaD0otQZI0KcViDNP6520q174O2OG+R
 PGcbWCvL2bKhbPa6ny6FwrBiffe8z4PYBt4k3EwzFiZUF1M69XbXxafnSlZ0YIuVoskwTOYiAsz
 AbycjJzIHg4uGgFKxmZVFG2fGJBCGwC5M7wJelg3nKw2FEHjCcnIXcrRA1hKVKqXcUK9UsewTnO
 EfuSu0V+eDOsbX9SV9I/UGDrmA0qgrd2NSbY4EcGrdaeR4ADMDqGMF/x7rzha3Kaf/VcjTVUfpN
 gWGB23lA5YQR3UmfastxiR1IyloTxfruaRBA/SbXzkpOdnz/wkI3S8D8sXDzcl7NzSdQEAXp/DQ
 bdk+S52C7Ml4QQ4Cd4LfWi2vHqzpXQIisLUfXDVePPIGDaXcyGyE1Hm+Y0jCykA+7zMuG9eIfR5
 8a0+w0HcwXCU3mdOthS7R1mzMPc3bEVMB++Azv9JGIkSKFTg0kU9OgXTgZo/PA455dOHasqOL6X
 gQ+FRglnzbZD37qYXtrhx7P4mRRoCKH4kpLJcIQFTse4hSVBJ9SqaZUOuKe9COyuyD6n+62rTEm
 MP5ot0Kzv6AjlbtME4nwUBbCbsEhtpMiMXFhfIYV1/it45e4LAeI5NkGa7GrV75xO/4Z59EE6/F
 deh8WSEiwHYpvFj5zqhklH16zJ8x3cSi4CNYZaxg==
X-Received: by 2002:a05:600c:4694:b0:49f:e772:6ddf with SMTP id
 5b1f17b1804b1-4bd9e0df382mr101340255e9.32.1797607992681; 
 Fri, 18 Dec 2026 07:33:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a0c3dsm2996195e9.3.2026.12.18.07.33.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:33:12 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 15:33:10 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408
X-Gerrit-Change-Number: 2429
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2429?usp=email>
X-Gerrit-Commit: 03b3bfab1263a8a56148b9d29aca1c6364a516ee
X-Gerrit-Comment-Date: Fri, 18 Dec 2026 15:33:10 +0000
In-Reply-To: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
References: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY0MTc0MDAwLklkNmNiNmUwZDM2NWIzOTg1ZjYxNDIxNTliOGViZjliZGFhZmRkNDA4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8a73d742705225c1a5db2a1e415e8829699c0443-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeZxP-000000001m1-1j5d
Subject: [Openvpn-devel] [S] Change in openvpn[master]: cmake: Document that
 minimum version is at least 3.20
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3380231582461845761=="
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3380231582461845761==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="+ck4DFueAXc="; charset=UTF-8

--+ck4DFueAXc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=3Demail )

Change=
 subject: cmake: Document that minimum version is at least 3=2E20
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Rev=
iew+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
G=
errit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id6cb6e0d365=
b3985f6142159b8ebf9bdaafdd408
Gerrit-Change-Number: 2429
Gerrit-PatchSet: 2=

Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Coj=
ocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerri=
t-Comment-Date: Fri, 18 Dec 2026 15:33:10 +0000
Gerrit-HasComments: No
Gerr=
it-Has-Labels: Yes

--+ck4DFueAXc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=
=3Demail">change 2429</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2429?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2429 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Fri, 18 Dec 2026 15:33:10 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--+ck4DFueAXc=--


--===============3380231582461845761==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3380231582461845761==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3380231582461845761==--

