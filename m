Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D714E606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MX+e9Ay2;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZjKETG5Z;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IK1FfgIR;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Xhbm8gQz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Odf4IiJyka5nQx71HiLjpHpEJTz/uTZGYFuqxhbs0c8=; b=MX+e9Ay2HlDgb3DDmaUKb2rqIm
	yNVuvi36M5Jk/chG77mkyhldBssSCqln8BedrADTHLXiJGme+7Ynb6GzdajmzxuKhn4jZYFEGrjz9
	A89X20JaSldr9TA3Q1MkL+ul3va16lSaJ9fCHHhVqkKjv0luZr74Z/WkLm1mXUnBy9qA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY2xG-0000000007A-3p8x;
	Mon, 30 Nov 2026 15:06:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY2xF-00000000074-3uxE
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:06:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=po5hk7UTcqps6Vgzg6e/+LiKWrcmrTWPzBLh09JAK+0=; b=ZjKETG5ZkZ/XgBBw3/CPtLE6nw
 eP7OalrOfCFVYzSaLnclvYC1JOmvqOJFoOpLkXbcR6GdHbl1RQs4MR78ki/743VTBYH0xGIGd15t4
 mNvDy/zFlMzWOTD3TskKEKXqCh9LeyqrPm8bcOWmfdbg8PfNPGhPWVsUzoV9nvcbC74w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=po5hk7UTcqps6Vgzg6e/+LiKWrcmrTWPzBLh09JAK+0=; b=IK1FfgIRnDovlCYX9h1P9uPfnK
 NDhF9ccGAMIE1sA4Tmb2ltHjqSkf1tpaDlaUoYxx4fU1Vdk+OOdkh1HgvQGg9Ew0cw4VEPvAV4Zbw
 hv+ygAQh+pBZemxAeVnNTeHCT/1ZAepGAt/vV/RAxbrMnhK5Z6ZXVo74Pd7YsALGBBPE=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY2xE-000000006q3-0O6k for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:06:09 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so82951145e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 07:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796051161; x=1796655961; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=po5hk7UTcqps6Vgzg6e/+LiKWrcmrTWPzBLh09JAK+0=;
 b=Xhbm8gQzuavoKfel9Go5w0oj2FSw+I2rGwPXfZ9z1yFF4qvqjBhPn247zz1NaL9e7L
 4KHV6VIKT/D0R9ND8LJI9pxK5DeGjQY1OocuMDkA2zLoCn4i0Z8kSe/htGI3rzeIa3fD
 i0Ozp7Gb6mkEdG2Rt1GotB1hfiqOd7Yj2y3nrwiK6XmitFLAVJXbvwqhj9qMw0o4ZL5G
 DUUNE7XqNgcjjid2Izibwb1ywVd3/XL45sbI2KY/EhQ2bOfHHfLOYeBQxJTyvv5bSNT+
 PeSaSbChpx1OeqFDAzMYO4q+3cTCydBjnHyyxOnWqGlOQCdyDfg/jUd/rEO458gP/vfJ
 9fyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051161; x=1796655961;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=po5hk7UTcqps6Vgzg6e/+LiKWrcmrTWPzBLh09JAK+0=;
 b=vvFbIWSNWchUyGFSxSiZd+8lxEpVojDg0Kzy7v89gHD9wnpagSPI7+wsFShEt0u53M
 sACt4J26jU6RovR1txDMag8aYLfy/i/tN3AtgaRq/Lzm3C7OgA4d6rLfofTVPZoZ5Ies
 bASYJgEOOHa4j9KOB9Pd0EnPycG3AMRc9atBWAk2iomXXMttIQbP5wXAthedLkShGVAN
 3HxWvyTc5/rtS8yT3/Qrio9xrrAltNqXow8ULCGxRaCuU29A/xB0Mbi1O6VyTIteu30+
 V11FfSJAjR8BOuXodUHafDVwa7dTCKMFr/6QjP9oZxwMMgCJ46aytJry3IlYFoltwb/v
 iBeg==
X-Gm-Message-State: APuU4Z8JT9gmDPAB0VF8gBIo9JI2qlaT33F5bXhSpHAxwnRGT4re5mxX
 U//igftEqKm6XhkpwZD4lWXRaKTyEjSfINmHqDQe9sEmb6+6i4GnUNQ+S/ofvHzJijjqZLROX5T
 6I+dC7NLfwgimQCmeRBql0L02xg91zBykBlKTR9jIuv1FdKicnwaLK1Ogig+kagiNV7vr
X-Gm-Gg: AZFdTZetQCBQEZb0UV20yi5vFBBCk4cjte70J68jeAvPeQYTXSHN1n5JkpyY/sOelA4
 TU7UtO2qwVExqK93wfu6F3IsLejoRWcRIlAXpvHJ3ubpWPmYH+LZD4J4jxx/wzHFwjU0zxhRgj3
 D7dPprZZ4Ag2xYH964si1Ogbis+j8rChcdzjDhlGVg85CSybwSu7Ls+waCRJwYJ4umcunsTwTUh
 cnHXB9DfVWwTc/0+4QMaTRlwt37e9MDpljOIpUJ66Bz5Kes8LpztT3GcBQEnTAK/9Rj6dsGUjGK
 YUBc1mV3r6Q/cRoPVSsLOf2vRs0+X4OemLYoQAEQDrwPjCmEimyn9eHDGfxCjfVJjAaj8/mOsK6
 HPJebfVnn9S5z5SQ4F058KcqvsYDW+9z5+DflolEsUMQtb7Z4/rgwEuTtOEU8isEKvjFAYOQZcn
 +8QZHQj61Gkft57Ql2OCH/YshU12MXJ70HqGRlq14IPqd8CurSHwGhRNzCJ2+wr0lPzn8TNKBTy
 ezVHY2jePgsPLEcw78cHst4gavf1+Dr5U1GWnUWcAvMvlO709jx/3zRuOpXF0bXizacEx2hJ7T3
 RU0/59XfA/2rRe06zzkFuRb7PGaxdE93PTI0xWe/m8XQPeXTCcR+RLs5QqfHBW6PNra7z9M3k/E
 7KP2brphH4/8YUtpsIc5/ZzfceKWYdJEnnR0qzIl4DLwk+5aoeCYziyz8mpvObWQZfsoHMM3sui
 xH5+aRobmvmHOxrA6Z4gCj8ME16UJrT4cCUXJP
X-Received: by 2002:a05:600c:8b11:b0:4bb:6871:8f21 with SMTP id
 5b1f17b1804b1-4bb88822346mr696269475e9.23.1796051160676; 
 Mon, 30 Nov 2026 07:06:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b9add26sm65640860f8f.44.2026.11.30.07.05.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:06:00 -0800 (PST)
X-Google-Original-From: "Laptops (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 15:05:56 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ib8f602f1fa27140e4938fea273b58de5fdfbbebf
X-Gerrit-Change-Number: 2036
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2036?usp=email>
X-Gerrit-Commit: f36e7d0e4f8521f80ef1a645a5b11b79b4ef8fbb
In-Reply-To: <gerrit.1793032811000.Ib8f602f1fa27140e4938fea273b58de5fdfbbebf@gerrit.openvpn.net>
References: <gerrit.1793032811000.Ib8f602f1fa27140e4938fea273b58de5fdfbbebf@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzMDMyODExMDAwLkliOGY2MDJmMWZhMjcxNDBlNDkzOGZlYTI3M2I1OGRlNWZkZmJiZWJmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c58486d0ff70bad9809bc3d9bfa8186e9596da9d-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY2xE-000000006q3-0O6k
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: GHA: build buffer.c
 with -fbounds-safety on macOS
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Laptops \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: jeff@incrediblybased.co, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Laptops \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2003426821320309617=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2003426821320309617==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="7okymN7cxqA="; charset=UTF-8

--7okymN7cxqA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

H=
ello Arne Schwabe, Frank Lichtenheld, 

I'd like you to reexamine a change=
=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2036?usp=
=3Demail

to look at the new patch set (#2)=2E


Change subject: GHA: build=
 buffer=2Ec with -fbounds-safety on macOS
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

GHA: build buffer=2Ec with -fbounds-safety on =
macOS

Pass --enable-fbounds-safety to configure in the macOS jobs, so that=

the -fbounds-safety annotations in buffer=2Ec and buffer=2Eh are compiled
=
and checked by Apple clang in CI=2E

Assisted-by: Grok Bot (model not discl=
osed by the tool)
Change-Id: Ib8f602f1fa27140e4938fea273b58de5fdfbbebf
Sign=
ed-off-by: Jeff Bindel <jeff@incrediblybased=2Eco>
---
M =2Egithub/workflow=
s/build=2Eyaml
1 file changed, 1 insertion(+), 1 deletion(-)


  git pull s=
sh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/36/2036/2

diff --gi=
t a/=2Egithub/workflows/build=2Eyaml b/=2Egithub/workflows/build=2Eyaml
ind=
ex 19c78e9=2E=2E955b3a6 100644
--- a/=2Egithub/workflows/build=2Eyaml
+++ b=
/=2Egithub/workflows/build=2Eyaml
@@ -274,7 +274,7 @@
       - name: autoco=
nf
         run: autoreconf -fvi
       - name: configure
-        run: =2E=
/configure --enable-werror ${{matrix=2Econfigureflags}}
+        run: =2E/c=
onfigure --enable-werror --enable-fbounds-safety ${{matrix=2Econfigureflags=
}}
       - name: make all
         run: make -j4
       - name: configure =
checks

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2036?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchs=
et
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ib8f602f=
1fa27140e4938fea273b58de5fdfbbebf
Gerrit-Change-Number: 2036
Gerrit-PatchSe=
t: 2
Gerrit-Owner: Laptops <jeff@incrediblybased=2Eco>
Gerrit-Reviewer: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <=
frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--7okymN7cxqA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Laptops <s=
trong>uploaded patch set #2</strong> to this change=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2036?usp=3Demail">View Change</a></=
p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;">GHA: build buffer=2Ec with -fbounds-safety on macOS<br><br>=
Pass --enable-fbounds-safety to configure in the macOS jobs, so that<br>the=
 -fbounds-safety annotations in buffer=2Ec and buffer=2Eh are compiled<br>a=
nd checked by Apple clang in CI=2E<br><br>Assisted-by: Grok Bot (model not =
disclosed by the tool)<br>Change-Id: Ib8f602f1fa27140e4938fea273b58de5fdfbb=
ebf<br>Signed-off-by: Jeff Bindel &lt;jeff@incrediblybased=2Eco&gt;<br>---<=
br>M =2Egithub/workflows/build=2Eyaml<br>1 file changed, 1 insertion(+), 1 =
deletion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monosp=
ace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Ene=
t:29418/openvpn refs/changes/36/2036/2</pre><pre style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;"><span>diff --git a/=2Egithub/workf=
lows/build=2Eyaml b/=2Egithub/workflows/build=2Eyaml</span><br><span>index =
19c78e9=2E=2E955b3a6 100644</span><br><span>--- a/=2Egithub/workflows/build=
=2Eyaml</span><br><span>+++ b/=2Egithub/workflows/build=2Eyaml</span><br><s=
pan>@@ -274,7 +274,7 @@</span><br><span>       - name: autoconf</span><br><=
span>         run: autoreconf -fvi</span><br><span>       - name: configure=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        run: =2E/conf=
igure --enable-werror ${{matrix=2Econfigureflags}}</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        run: =2E/configure --enable-werror -=
-enable-fbounds-safety ${{matrix=2Econfigureflags}}</span><br><span>       =
- name: make all</span><br><span>         run: make -j4</span><br><span>   =
    - name: configure checks</span><br></pre><p>To view, visit <a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2036?usp=3Demail">change 2036</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2036?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ib=
8f602f1fa27140e4938fea273b58de5fdfbbebf </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2036 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Laptops &lt;jeff@=
incrediblybased=2Eco&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvp=
n-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lic=
htenheld=2Ecom&gt; </div>

</body></html>
--7okymN7cxqA=--


--===============2003426821320309617==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2003426821320309617==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2003426821320309617==--

