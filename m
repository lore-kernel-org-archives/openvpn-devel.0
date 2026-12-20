Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A1B606A336
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 15:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fJKFNfzG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OaHvDxB8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Bqow9kEr;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=B41iZabL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uFLbjTN/PPqSk8/V/6q5zvG8dajCGdAHege9W6XpUIU=; b=fJKFNfzGAEjbciMYrD6ukzmUXc
	eQbIaI3Noi69IGS44b+GiGVyA624NjcmqxQL11uekwTTVNmzaxepgLFuF92X+QB/aYQk1G3Se4tLS
	syowQnla1UQnqak5K6yeIFrXnjRWON8ywJ8TGI09qrw2naLDJUV59m9vYfDztWy9FbVc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfJEF-000000002d2-1Kr7;
	Sun, 20 Dec 2026 15:53:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfJEE-000000002cv-1hTk
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 15:53:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BCD+9rPTP8OCWwidZYQSLQeByQHpO4KVeskXEZ9SOmY=; b=OaHvDxB80XNdrcsGIDQOCdqH04
 p91fjijzM6gfLYR1XdEb6+HH79mcNUTaL3nLoUwDPwAmpwzqyz08hCYVXZBCllUknPyxWt6Y9fVFu
 s27WQ44ks1XQ06SyukFq1gNG8l7rVb29WOizN3h9l8zF0Xu3jXxZ4uOAxBFiwM9nSGEo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BCD+9rPTP8OCWwidZYQSLQeByQHpO4KVeskXEZ9SOmY=; b=Bqow9kEr6qu6uKqy43TJukjQgk
 cDH7Ger8hgaH6lxY5rfvmcDWnRN2mIMH+TKCCkyGRxfI3QdwVkQs/ni40Gj42d3RMyFV3Kft/Pk/v
 IxiNttIvZDUarxj7a1ByjxnL5Yhm6ksIKJAcChlPKK1Ms+CbCdPi3SupAmSVtPF+LT1A=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfJED-00000000833-3Dc3 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 15:53:42 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so29691905e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 07:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797782015; x=1798386815; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=BCD+9rPTP8OCWwidZYQSLQeByQHpO4KVeskXEZ9SOmY=;
 b=B41iZabLjqiJO3dHp2zZE+RiqP6IPdlFoJuMwiaUnyGmMzUQMpuZX3fvNKFsecZhdr
 hlaSQw8qQ03iwoDh7Lo6Y9ANhoymgaMh62TTd6AoIpE4OlGjAOw0Zrryq/G81KNbRknk
 LakoATprHNIPZNzwv/MY49QBQxb1OxKdxgb6ZZPTIp1SSR1iifrf89jrPuQUM0kSx6ya
 pSNaIKy42X5Xu/nxo6JiLpxQcoaJct+AkJWSEaElY7I1nTUtpT86IX8TrdYA7/PlQpZp
 bfRdNv9s47MZPWhmxEySgJDjTPVojxL5JkLxDaP/v0HzyngHKiBQx1fuHQgOH1u1kceb
 8zgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797782015; x=1798386815;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=BCD+9rPTP8OCWwidZYQSLQeByQHpO4KVeskXEZ9SOmY=;
 b=xwzEE60NpDos549bvbrJZB898bgR5whYu7sO1KwSpFyXjqwb2O9QMlIDFGw1ZNkxV3
 yYK5D/RyRd5hy0ZIiBMfR93WmJwxUV+sXJ7xafxygIbChmJupBFP8rOlBwjt1qP4mjgC
 l6ChzE6oNMCtNDhPLjo2P+eUXz/BNm6mbO82RVH1DFXCRGVOgkTz7zsM3r1E37tH5Mk8
 ym6iu9knOGBUy0rLzppuyp5C5lZFWu0DNrs7xuYw7EGHH9sP/hcnSKyefKdEL+fcQm07
 fGaFVH6Wq+wGxmNbENYviJK2JL6rThRVQ9zhS94AvlHO4uFvjGDeppuPV5PPZ6Kvfyk3
 uSBA==
X-Forwarded-Encrypted: i=1;
 AL+hErHwikiwT2fDQHfsa7Wo/YyRKG7b8RGP5WUT4EkBxKDdFHynG43pTJsKK5rRo1T0h9aO9JJACAzhaTM2Ll5C@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE+yox5N1PFpOMA7VbzD68fOFWyFudkO7SYgwdP8Rncd5Xs8zf1
 C7NHLvyy57stVnoBvI2dGqan1+huAKso3o6s3bAUiRND7cuTAJWQjrKoGj9nfPGhsWu6Xtnd6qs
 QMBth9b1uxmg+4BrBw5kIBePxDTStgErvRwJv1QCp2eVH3LfwkJ+X5c2v36BLPVKSHQr2
X-Gm-Gg: AZFdTZebnFP2EVk5cUMqhqYVjXpjvb55C4eUtkTRAZHCP3wqbAYjWEnUaW2ssT555Hp
 iI4aI0qFNAHCDCTPN1Js8w9/bXV0e5TDaE86FA91ovcI4G9uIm0Ziu32NTyriPkw7u1UJCLaPT3
 yWWbrNi7sC0/KEWHzzueQVuBukDSPMoZ7DTPNpgQLQDoJpip/uNudj2Wm2O7thogTAz+t4RqUqq
 TO4seDZpxq9Jfuiem9ULWmC1603mWEr4RdyTpJOmSef4PoOpTfluuxIPopigmvK10h9Qx2iM0n+
 o9mzurUb7FXGw7a/t8KUjaMdeSEaCG3uN+CdE6EL0FWxOg92R6Sp3VeTM36Y5DENIVnJbdxhmZQ
 Q3pboEjy+qgW/fROH8VHBKh5jOs+XLJysAvYnpDZhDtC3yR61bQ9hr7H+99Pd54U3TFmWABShN4
 9d3lJLRrShA5J1Pwgbo3mIKbldCNnvsG34IoVboOkiuZ00bg/eZGKddfRD8KEopossCKjv+r049
 Ze+hiOK5fIn1To2kGCV3kDXEL9bRGpTTutiebRlh/97W9MKqrDEN2e0iFYhcYQ5YhxyOPvLze2n
 oyWpXSAhA/QPbcbjGDArbd5U6MaXD1s87b3RmLpRtw018FmMPVNyAhwvjXI9Q6VzrZ1p7M9N9Jz
 sA+1wSToQhTFkR9RsZkCrPNx5BfoBvTYOXJ15u6gcAk7tipsjMlMinJIKcBeed6ectQ7W2sPhaB
 Z8Ny0a/c+ixZ9BKJCDlG54vW3kUkglfPYo3TpNwQ==
X-Received: by 2002:a05:600c:524d:b0:4bc:1ec2:10a5 with SMTP id
 5b1f17b1804b1-4bdb256b3f8mr78501275e9.27.1797782015097; 
 Sun, 20 Dec 2026 07:53:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4ed191sm137672785e9.9.2026.12.20.07.53.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 07:53:34 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 15:53:33 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 40
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: e8f1f1ea1fa382f60ba5e521277e845d5ee921b3
X-Gerrit-Comment-Date: Sun, 20 Dec 2026 15:53:33 +0000
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <aabf703a1ff33c16591a789312515338aa692f11-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfJED-00000000833-3Dc3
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
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2340139800766147154=="
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2340139800766147154==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="y9Vxdkog6Ro="; charset=UTF-8

--y9Vxdkog6Ro=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici, Steffan Karg=
er=2E

Lev Stipakov has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail )

Change subj=
ect: probe: Add --server-probe to order client remotes by probe
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 40:

(2 com=
ments)

File src/openvpn/probe_client=2Ec:

https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1747/comment/c5fd190b_240a373a?usp=3Demail :
PS39, Line 160:   =
         && !(ce->flags & CE_DISABLED);
> We we check for tls-auth/tls-cryp=
t here too? Because currently we would send out unwrapped probes to [=E2=80=
=A6]
Done


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/c940959=
1_92d23b5f?usp=3Demail :
PS39, Line 440:     if (!c->options=2Eserver_probe=
 || !c->first_time)
> Agreed, I'll probe again after a config reload=2E
Don=
e



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5a7e9e13b9f954=
8b7ff717daae2b4a9cde3c06f2
Gerrit-Change-Number: 1747
Gerrit-PatchSet: 40
G=
errit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbi=
t=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: o=
penvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ra=
lf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Steffan Karger <steffan@ka=
rger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-Comment-Date: Sun, 20 Dec 2026 15:53:33 +0000
Gerrit-HasComments: Yes
Ge=
rrit-Has-Labels: No
Comment-In-Reply-To: Lev Stipakov <lstipakov@gmail=2Eco=
m>
Comment-In-Reply-To: Steffan Karger <steffan@karger=2Eme>

--y9Vxdkog6Ro=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici, Steffan Karger=2E </p>
<p>Le=
v Stipakov has posted comments on this change by Lev Stipakov=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">View Ch=
ange</a></p><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe_client=2Ec:</=
p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddi=
ng: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/c5fd190b_240a373a?usp=3Demail">Pa=
tch Set #39, Line 160:</a> <code style=3D"font-family:monospace,monospace">=
           &amp;&amp; !(ce-&gt;flags &amp; CE_DISABLED);</code></p><p><bloc=
kquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10p=
x;">We we check for tls-auth/tls-crypt here too? Because currently we would=
 send out unwrapped probes to [=E2=80=A6]</blockquote></p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li><li=
 style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/c940959=
1_92d23b5f?usp=3Demail">Patch Set #39, Line 440:</a> <code style=3D"font-fa=
mily:monospace,monospace">    if (!c-&gt;options=2Eserver_probe || !c-&gt;f=
irst_time)</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; m=
argin: 10px 0; padding: 0 10px;">Agreed, I&#39;ll probe again after a confi=
g reload=2E</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-w=
rap; word-wrap: break-word;">Done</p></li></ul></li></ul><p>To view, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">cha=
nge 1747</a>=2E To unsubscribe, or for help writing mail filters, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 1747 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 40 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Sti=
pakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt=
;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: ope=
nvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;=
steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Attentio=
n: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Comment-Date: Sun, 20 Dec 2026 15:53:33 +0000 </div>
<di=
v style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"disp=
lay:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Commen=
t-In-Reply-To: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Comment-In-Reply-To: Steffan Karger &lt;steffan@karger=
=2Eme&gt; </div>

</body></html>
--y9Vxdkog6Ro=--


--===============2340139800766147154==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2340139800766147154==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2340139800766147154==--

