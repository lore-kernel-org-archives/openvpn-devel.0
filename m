Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5BF606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 19:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=e8dVZLab;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Zv8a/7Vq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Y26TM7/P;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=da5vhNPE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xehu9sO5A0oNLxN6mY5FaE4enf+U9lcul+X7MmmpInQ=; b=e8dVZLabhPjhDIMFEXQR/HMWNP
	92yUJwz9yl4t8KDX7Rl8Vtf4VZg+KkJcv1i7oRDM8yO2MDfUBMkSZ07aU6sTOs0SftTr2Q7D8nA9A
	5pXBTWdorCac/wtmwMv+QhIpak+B0dxsiQ0Cghwt/6GOa6Fldmlm8GS2bWwP8M7Tx/Qc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiGpK-0000000014F-1txe;
	Mon, 28 Dec 2026 19:56:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiGpJ-00000000146-2R7D
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 19:56:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wBmbmPruX92izn/W5LbBkO8aJRNxdDZdt/yCny6W/QM=; b=Zv8a/7VqgqPqI/VAywT7ca2ij+
 Bl8QdEWuvGEdIjT9sdW9Y1qm6wAshSgEZp8bOjPdxFDijJ/I8m51prXKotu3yQCpBO5vgjw5ZHReM
 5BQukUxDDP+8GS2rupAYmcEZToYFUS09a41fJnw8LXiYmg7u4mB8+aXG1pzW0C6vA5f0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wBmbmPruX92izn/W5LbBkO8aJRNxdDZdt/yCny6W/QM=; b=Y26TM7/P54HHAMpuU1txVeqb5l
 o3YINJND4BAsVZnlahchdLmpWf6evgX4L2kkE7Lcs58D9AUkWrPyWuOTWrRHCk/FuQy3Li0zfS1v2
 rU0gkDrUBv6yqsHTXFx/i5XD1stDj1dMo5DPvjkXTdA/pVFjmlA8fSgGfY4JOqIf93Ho=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiGpJ-000000002u7-05BO for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 19:56:13 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4f1507310a7so2012338f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 11:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798487766; x=1799092566; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wBmbmPruX92izn/W5LbBkO8aJRNxdDZdt/yCny6W/QM=;
 b=da5vhNPEdvzYTrz1zRE421Nx3if0V4qK4xFRM/SF9y4L1pxcGe1WKMr64YLpt/IJYq
 +ci0G7NGipwCY+5H1xkzf0oatHeIqSdZLzmCa5yA+LcD0boPjUsn06aiQBmlcVZ2RM1U
 b3iKu5K7qFTEBVjwJogFkAfp7HBhICOpj/gNIbv9sEM3wHb6E6XDy79xAgjoxU3oFvB4
 sTv+aq6YPO6bjOtjrgM1ek+iKjuvZxxeQ7lftatNie1G3ra854wPqbB8r4k0EvPObX8c
 QoRaE9dYva+noGtygnnxmoV+ZT3/ALt6EVPQDpl88JE6wNxyxz7uw9oHAQCJM3EVDzsT
 VXFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798487766; x=1799092566;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wBmbmPruX92izn/W5LbBkO8aJRNxdDZdt/yCny6W/QM=;
 b=mHplpSuHiRWtK2GU1jOPUTmq7amLKYcHuoBm4duMe2R/Wn3NHYyAktLoELZ0WXgSi6
 iPzEhzR0HbMNLpZ0xSQSb7+xeD6pJeGjf8QpTZyZfm37KViGcoFcjRFXis3WZzOhJCek
 31x8Q0jSSLuxjFBCOHk7ZWW8x2habEufLACVQTjOyTnXHUrh5k7Q4thuSwB75Q4pXLdu
 hd11E/tcj66IOCTo7aKolz1rdkqj0gRlaTdEd+dwaNw2VtL0ktZZFLliB6spIAQQ9uWf
 nRH3tKmjucpgBx9Mqa7eipMNKvUw4uc33PHV5yFP+HREcQr5JUVHSzQfSSLgF7jEjnAz
 klDg==
X-Forwarded-Encrypted: i=1;
 AL+hErGp3iQsFUl0M+qaCr9oNqWlIiq5TAU/l2CEqrNa1oc9onQS51EjTUWWtUFWRDRxmHRGnBgQICGqoPgbWv4D@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFMKLPv+C8mgIbaOrmgtu3u03Lwh1DqWOSqIKdPNpOslqTDJaL5
 RWqDMm/9DL36ZdioM2RwD+5cS6ZJ8tzP+A9xWvxZI3ILATmNZcfaxWboV3fJZG4CQLKFOLLUdtn
 Eb/xoh4BdA9o48BFN8QjXm6cCucE9UoTqiufXYFlqm5AJYtu2D9oaH2JlCNAWFmqykJw+
X-Gm-Gg: AZFdTZe3bHFaMK9eQceIOyrQgbBVfnj+NxiyhXz8joPxfY/eQmFk+6/fUSwW3tD3mi0
 sQHZy3b7w01pEkDOWEYdHvy3v3I3av+WGHrCOT2ljeUELCbcmJsOP4964aBbycdQxFZyjrtK9mg
 Bdyuq0QaPKcTEnM5p12h4JeZSXuvwqFbowB8m/JMSFHkHn+DX3BVm0psv9oED0u4UuM3KbFPvng
 Ba2amgUPx+uJEQSVXKrSXJemUxeO3h0BN/eEtFlR+5LxHHnzLYy1B8uv+BP+ZH+9VC7Z1NjS4qg
 J2y6RNRnxJpdPBHUTpSgHA7kGmQcGQMinE+J/PH76vyXWbMnQqEagMueCFHvxhBWzFvUaqNpbDJ
 TbAW3xgGZw28qej4F1rEUr7WdHXYweuE2N3lPMi1RYYSpjKgHREKqPzSZsOY01Y4u8gZvrE08IX
 Gk+jEHYhb6nNpKsR1u99+L3AbV6VvuP3oX/MQ/2FgffWCaexsD3oQKzFOuJ18pr98lYhgKG5WHB
 zT70iIycjoOF4KhwjkoNIGohhbyjDl/wfnddDuyg2BqKWHVXrESQ7BWYt/wziz9o7+Eefiyy6ta
 2tNw/EhDVoHESxyll/z8n6cuXGflmqbP9mR31Wz5XWbVKq/y7k1/PtvJcRBkJpC403/kw7EcZfR
 zezbIYH1HunC/kQeCkK4an8SK0pSozcrfaqfQYiGbKXzdfkCbC4AL13Yz469LfOvfiSgLUHHJrP
 ef9jhKK68lI1qv3cYQyaz1oj+brEMN9ExqPoUUaA==
X-Received: by 2002:a05:6000:2683:b0:4f1:5b80:826a with SMTP id
 ffacd0b85a97d-4f15b808545mr17043209f8f.0.1798487766348; 
 Mon, 28 Dec 2026 11:56:06 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134464036sm40669653f8f.10.2026.12.28.11.56.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 11:56:05 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 19:56:04 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 33
X-Gerrit-Change-Id: I00208610e0ce4f3ed9a87233e68ece1b3b8a768a
X-Gerrit-Change-Number: 1751
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1751?usp=email>
X-Gerrit-Commit: 999135c1bb091c8d5086c5a0ec96b430c12d3ca8
X-Gerrit-Comment-Date: Mon, 28 Dec 2026 19:56:04 +0000
In-Reply-To: <gerrit.1782719911000.I00208610e0ce4f3ed9a87233e68ece1b3b8a768a@gerrit.openvpn.net>
References: <gerrit.1782719911000.I00208610e0ce4f3ed9a87233e68ece1b3b8a768a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkkwMDIwODYxMGUwY2U0ZjNlZDlhODcyMzNlNjhlY2UxYjNiOGE3NjhhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <104974d2a5d63178c0261a25f7f15aa30c0fb31e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiGpJ-000000002u7-05BO
Subject: [Openvpn-devel] [M] Change in openvpn[master]: oob: Probe every
 resolved address of a remote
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, lstipakov@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7013799472037028931=="
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7013799472037028931==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2vagU+Ip/sw="; charset=UTF-8

--2vagU+Ip/sw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Gert Doering has posted comments on this change by Lev Stipakov=2E ( h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1751?usp=3Demail )

Change subjec=
t: oob: Probe every resolved address of a remote
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 33:

(1 comment)

Patchset=
:

PS33: 
This definitely looks like what I was asking for on testing the 1=
747 merge ;-) - all the files are named differently now, so an overhaul is =
needed=2E=2E=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/1751?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
00208610e0ce4f3ed9a87233e68ece1b3b8a768a
Gerrit-Change-Number: 1751
Gerrit-=
PatchSet: 33
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Revi=
ewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici =
<ralf@mandelbit=2Ecom>
Gerrit-CC: Gert Doering <gert@greenie=2Emuc=2Ede>
Ge=
rrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Att=
ention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <ls=
tipakov@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Comment-Date: Mon, 28 Dec 2026 19:56:04 +0000
Gerrit-HasComm=
ents: Yes
Gerrit-Has-Labels: No

--2vagU+Ip/sw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Gert=
 Doering has posted comments on this change by Lev Stipakov=2E</p><p><a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1751?usp=3Demail">View Chan=
ge</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li =
style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: n=
one; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D=
"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/1751?tab=3Dcomments&amp;usp=3Demail">Patch Set #33:</a> </p><p class=3D"bl=
ocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">This definite=
ly looks like what I was asking for on testing the 1747 merge ;-) - all the=
 files are named differently now, so an overhaul is needed=2E=2E=2E</p></li=
></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1751?usp=3Demail">change 1751</a>=2E To unsubscribe, or for he=
lp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sc=
hema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"htt=
p://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1751?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I00208610e0ce4f3ed9a87233e68ece1b3b=
8a768a </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1751 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 33 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ra=
lf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"=
display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefor=
ge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lic=
i &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-A=
ttention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg=
&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 28 Dec 2=
026 19:56:04 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: =
Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</bod=
y></html>
--2vagU+Ip/sw=--


--===============7013799472037028931==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7013799472037028931==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7013799472037028931==--

