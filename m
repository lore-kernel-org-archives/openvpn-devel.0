Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFF4606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PoZeJiz6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OIVExGLh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NidxHNQ6;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RphlNJbm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=naElAOhySCT6vwg5aVqKva/P59Yz2RmoMF6t7v9Wi78=; b=PoZeJiz6JIRU70G9QSeEl7BAwa
	UfKmzidLKJRt5L4BJUyiM/+3Ls+pkwevbfWmUuX74c5fwWi6lccXuArNHAuLOjb5JDqwAKLtvUjmO
	59AtXqD3S0bFZp4kUUALXOG97uLsBrKACFix9jcnTvqlA+eqg0ijjm/UH2pKwCRsZ8qU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfwha-000000007py-2JUJ;
	Tue, 22 Dec 2026 10:02:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfwhY-000000007ps-3Naz
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 10:02:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vZ/9x3t2qcREP/CDoVf0MXhLvGxoxBhnQpGkSquxxcY=; b=OIVExGLhP5Sbvw5tuSDS3ngEz2
 rI1Z1ewg5HcP3LCtyuJvu7lWdZ4pV05il90znka4FWrQg+0ziE84+KKagrJAV31r2x80PgcTGCH09
 6gzt21pOJ1AURGCRgEmy9ho4PBpn9DTpSKjK9IxohmWJhzlXb7jcIInw7nlr27U3q9Gs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vZ/9x3t2qcREP/CDoVf0MXhLvGxoxBhnQpGkSquxxcY=; b=NidxHNQ6zODyEvfZbe88V9to8X
 XF5CWX8yxuNMB+8kppVEhTc0kr8IDqFmlY0CZSDxOZGhAMIViZPAxCD+cK4Y022yORL8SRBLfVhV3
 5IM/ta0yRhfJg5cMBovu3lYHR9bp6+KcVFUAwXrabTcBWBx988Rgfri6qOEnEUzH4V+E=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfwhU-000000006Gp-0xqs for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 10:02:36 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so5654735e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 02:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797933746; x=1798538546; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vZ/9x3t2qcREP/CDoVf0MXhLvGxoxBhnQpGkSquxxcY=;
 b=RphlNJbm7gRI+0fhLn9jCMhTuBpAGfRcPkFb3fhq5xkNWHsR4S1KBp6Y/eq/ykBvWv
 QbVk7OOgMVqjxdPvhTMOJ2izse67zRBWzHryKncAGEnM1GJRdtAHbB+VxFulTdnecXDb
 DoHYcrGfkSs+wJhr0s+FXNziKVDeTgER26ceCOOCgTGAeQuTBHF7gYWPVX+ceonTx3IA
 8CTwaXKmfQG9ZreRLRUQWkG3yOUvokS1y1cxi5tBhUCbK9dj8WLfnAb9mMcVTzwvZXpE
 uUUmCBvAqa9eA9sJH6dvN7JlZChAI8DUmXKLiAehEPCfSUyMRZ1BeR784ytjpce6Nly4
 pFUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797933746; x=1798538546;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=vZ/9x3t2qcREP/CDoVf0MXhLvGxoxBhnQpGkSquxxcY=;
 b=OnEepOr19ixGInICNriHhj+A2Fsxom5da79fiE5RG3yNsp0GjW/vTbL9P03k1tC7Sb
 aWYkVsqwD2jgH4T13UqKam0WgwySXJbbivqHANy2knXji9s37adX2Q74xc8XWcwOaz6Q
 EcxuUjJ6Mtf8lr9LD9ACXVxq+P24BsTD7wjVhUUqjgrTp/oEkfdkLy1KUXGzOADVT+pM
 Idq0qsnoq6pPN+lbmqZLi3s8QXZn6cejC3cY+Ea3TtnQ5rLkQ/qX/ZfFvSAK3eWRgg2n
 7UyEgCdm7DqQARExTF3BBJONUAV8ESWTFXJLBh75Td8jjuyoVYApS/yuHCz1bj6vLiVs
 ScHw==
X-Forwarded-Encrypted: i=1;
 AL+hErE95IfOznjDeRgriz0L44su6IUWSZ0AtIRTW2AqxDfo3fpMPU4jIuJMYP5wVflhYf8wATiU0Cpwt1UzCx97@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFhwVRvDQ6np5qGT+4utaWdKC6r0VoLP+kSylojeiXhrXeNCu/q
 bGVoR54YDuYJwkQUl4zrbVfKJisAddBGARaQBpbKliV/KMnFS1B1CZGpiCu373kej9LmNSK3Ifm
 as5USFCap52ReJu7AojaoK5uquTBYO6+jDuwSaRIZHMgPH6XVExLXkYrpknt6iWi9ByAc
X-Gm-Gg: AZFdTZdraNLsBHlYEjFDWHSCma1byHsohwfRuRWcqywKvfzrIVgAmSbd2Lhc46tvRL8
 5He5UA9htyCbSiiYb+T7qFzMp0Iaxsl6Yy/hovegcrTyGa2/d9mHGqrSPit0nFSxxMVSWP2xjOU
 nDI8xXkBgqIyHWNMUIk5oFxUSHDHbAzA9m+cEFQjNniHMXWsx3a/UjagOpgvejmRV4gArh/f8jw
 wXOwWESUGc8+DmmhsBm06EdIhlc2tK5O5pymQrrzrSLR31b2OlPyCRXhsOaGl7doYZhJO2GdVIa
 1QB5gvObucB7WxZLXd4GFep/SSryPxGhZtSsWDgOBtK15YY8jMbVOBUyJZ8WDRy+Qc6G89S/gyW
 xp/ITJBZ+1nBpje5fOsg4dAOq0bk+Z63b1VIVTK6Q1JiyFg6bvQMgAthFQv3UQlFXTNaWjbJ0ei
 oTpOwhbVGlOCIDnFBlCk27R9n/ABD4yS1nSOJT1e282lNN9uQ7NsTOUeimoessiMhhYVgyHIKRp
 my3FoGNIyHGWRFi3Sj2oNrGH6yQqB/OjhOcdfyBxpFSpkCGkcUWPot3Ecf9i2gqiYmS5rsBXQFd
 HheDdJ6rGjE/BhZ+HuJglDQJlbnCLcmps5l8OlefwvuYt+pnJ8QpWyw5GnJ+xj/vpqQnjeKNdJo
 wH9SX59xnkijY6WgbArBsoVTzmmzFZBkVR67ni2/H2UGmRDntvOCTh4eMCl448HWdSjiwnvE2xF
 9Uobfx3V576rH4/A7djL8Psdy4+UgWZUGgCjUF6w==
X-Received: by 2002:a05:600c:a46:b0:4bb:8711:fcb9 with SMTP id
 5b1f17b1804b1-4bdcf8bff3bmr25852675e9.33.1797933744880; 
 Tue, 22 Dec 2026 02:02:24 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e934bsm278825175e9.3.2026.12.22.02.02.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 02:02:24 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 10:02:22 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 41
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: 3b803ab767fa642122e26ca6aacc3e9668aa5833
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 10:02:22 +0000
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3efef3af8beddd4559bda26dd43b92fb236766dd-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfwhU-000000006Gp-0xqs
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 --server-probe to order client remotes by probe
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
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3592125893241844044=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3592125893241844044==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="sfMejLQgC50="; charset=UTF-8

--sfMejLQgC50=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Steffan Karger has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail )

Change subj=
ect: probe: Add --server-probe to order client remotes by probe
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 41: Code-Re=
view+2

(1 comment)

Patchset:

PS41: 
Looks good to me now!



-- 
To view=
, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail
To unsu=
bscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b=
4a9cde3c06f2
Gerrit-Change-Number: 1747
Gerrit-PatchSet: 41
Gerrit-Owner: L=
ev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerri=
t-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <=
openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@=
mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Ger=
rit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Dat=
e: Tue, 22 Dec 2026 10:02:22 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Label=
s: Yes

--sfMejLQgC50=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Stef=
fan Karger has posted comments on this change by Lev Stipakov=2E</p><p>Patc=
h set 41:<span style=3D"border-radius: 3px; display: inline-block; margin: =
0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">Vi=
ew Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-s=
tyle: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p s=
tyle=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/1747?tab=3Dcomments&amp;usp=3Demail">Patch Set #41:</a> </p><p clas=
s=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Looks =
good to me now!</p></li></ul></li></ul><p>To view, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">change 1747</a>=2E To=
 unsubscribe, or for help writing mail filters, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscop=
e itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"=
action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail"/><meta=
 itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"dis=
play:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5a7e9e13b9f9=
548b7ff717daae2b4a9cde3c06f2 </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 1747 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 41 </=
div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@=
gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme=
&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openv=
pn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> =
Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Comment-Date: Tue, 22 Dec 2026 10:02:22 +0000 </div>
<div style=3D"display:=
none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-H=
as-Labels: Yes </div>

</body></html>
--sfMejLQgC50=--


--===============3592125893241844044==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3592125893241844044==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3592125893241844044==--

