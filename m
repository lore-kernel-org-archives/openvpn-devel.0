Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346B2606A333
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Urkh3CwP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TyuX/6dp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hvhZwPLJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Sd1kUbkW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DHyNQoGewPjbSOxkol0GjQqchWLGzAxbYjjNHJaAgtQ=; b=Urkh3CwP0cumBCY9NWYFx+p2QI
	7UNIyLb+cS73HB7nMtBpUpYnJM456Fwh8XRPyoUJBn3qIhV2yq2PYLURgjoa+5+gHEMfAoCkR2UYF
	DEGUe+KL5qihxNwsFhwL3d5NdNw2YT1mGjFdDSlA1s9ofuL7oNQk4HwkN+xJ0RpJyMUs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg1LS-000000005vi-3VLa;
	Tue, 22 Dec 2026 15:00:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg1LS-000000005va-0PYq
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 15:00:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OczYDBlhhe1m7FQuKIjxgGMtGN5sOYa+DOoU9TtXiDU=; b=TyuX/6dprVLbTifod2tfUOo1pQ
 Vn7PNJ+K1GOGDoVJCabbf6yGyPvYAcRroHZm+9wXOh1WmN25i6lPK9G0uCBTGc1NAPba7nsLjz5mp
 EnFtw3m1p1bkDdo9iVgKv1vw+QVqVVHMYgbz7MufIpJmEoS+lm6FHzIdZOQ/WDVpqm+I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OczYDBlhhe1m7FQuKIjxgGMtGN5sOYa+DOoU9TtXiDU=; b=hvhZwPLJCzXs/lZddWjedsEm6W
 9JQIOm7pRuFT800FphMMA45AoKWbksWZeb6d4bwAXbdVC4S8F84RXEi+FsrAG36LbIG7ErY8C+EKk
 ku24RVtP6Ysz28eUrl6DR4K/CNtZ9W+FEtqjA8ytwe+LaXQE2cAqy6lbtgjFtzXZfsSc=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg1LQ-0000000048N-1yMp for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 15:00:06 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so8845595e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 07:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797951598; x=1798556398; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OczYDBlhhe1m7FQuKIjxgGMtGN5sOYa+DOoU9TtXiDU=;
 b=Sd1kUbkWX3rz1f/7AMcINXcYtyU00xO5rbFMFNjxwrFLBYfHLEvyc0XMDHDFu7Gr9m
 92fkMgY6eXyEDvhvcErmEXYBCZrqL1MT3CeZre4zQ0Uph9sc1LlTXTnj5NCFI0MpRJfO
 EkC4oQHwElpprBPdB/Dsz+jFmsbBSsGn+aFA9PkJHg7m7gK3WvsKLzfPvePBu2WWcLTD
 GDXqj73fEe2o5Gtuyp3X4Gl5GgwVLnylIK7pME2I60Trv+W/EKiHOT/vnqeljGhd76MH
 U5ZluCYZ/JJB8PPnd7YJtZWSXINmDtiRNUDG4/ergIYJoYBztI5DAjeO662HiWOoGcl8
 6h/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797951598; x=1798556398;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=OczYDBlhhe1m7FQuKIjxgGMtGN5sOYa+DOoU9TtXiDU=;
 b=NFn+POqyUYlxjKXI5BdrvC9x/EQz68NYxVoZ7WINmjBjFNKfLmrRLt6Us6fwqtLBSo
 XoNjz2FxuAIxJc3B8WwrRakLED+70iRWkl40vLwlZST4R6F7eK5vnkl+yGFWtxA+PLtW
 Q+OGJYBOvsZDsXg40ocizkC4W2Km1qqH+oqgqWEHeRq6GDk4fQOvm8o5G/qzdOMva4hy
 LnmhDgZrMcNHqd9dBiFsGKfM4oxo67FQqHSVQRYIHJHGI+8a21fNmcMEuWEFId0jdMA3
 +EOS0r25S9lw7d9ShDwCyfPXZDBt2uYUgLvjUOohy5/9LuB55XptazgBJo1rfft8GE1G
 PZgw==
X-Forwarded-Encrypted: i=1;
 AL+hErEjZ2wilIMxoIkvT11kRBUIhuyp3d92i/BuJdMMc+Bj2EkgnEZHD0ZZMADGVA6SKD9h1jgZjzNJu0nv2kNw@lists.sourceforge.net
X-Gm-Message-State: AB4q+uENPNOOfoPbZkhH6/zKtg1cIUkty2TGzZfSQxPX+fxFIbJ/ul7M
 BwqoaxMw4PsFsDVe7IhJkM5UeF9xI5OTMBoWKZFCfiWWsyszPJruKGiwUzxEo50jYp1sPQ3PvcX
 nw+zMpyEB6SY3UC6WvcLKLq9BP8YgsA2Tkw6DG50/z78ObDkQmg7FbC7SjYuY3lvtfxiLnHLupb
 WTNNvVVw==
X-Gm-Gg: AZFdTZfqHqjw3NZ8flStsMX0UIIBs5uFXzSA/cAQKoJB6F+cLBHWZ5zBTHbTxIHlGSK
 uDbLLThdlP58Wo0TtneF/AALINweSVQGlYa7K6YFVulOK6jBt4P9kZVH9+0x2ftc7dc9cveRO0/
 FlAN5WFjFQMshqSHSWpU8W3n3WPcQzSUn5p/5oAzX4Lv9uma4+zyVqkxknPDqg7TiQm0243yy8p
 0/x8bplh7jWiQB0mtdBK+3RIQN5nCJwgzUNdxLik4/Bur6Eu8zTqhSHy3fIfe1R0Sd90kk0MU5S
 7hrK5L+EOTyCKHCWc6g47B9phuFvYeg4detQWBpxWsvzfAdVWa+hUzBom9PbzqruVGkDwhTmBDw
 SGH8BjGcr4YGetESaJIyo6rwpydGcM4D+yGB8Ajvq39oyjhyN0gKALQgcNQdqfWutNpczMPzjxS
 Mu6kY9SlnhO56lVY7pQwySvCjblvFZHCcGI8l7o97GB+j6FlxxtybD0fbl6pZO/wvONJdrZanI7
 5Xj7Mhj6Iz+2b1jjzU1EVuAIzexcPaoC2kN0Q9VKg8BIrBwe6Ol0yMhyr1Q/bK5LOn35/eQgXol
 hLyu7EpD6UvbMYL31Huj95Z97zsdUkMzm5gMJeSk73TyEcguIsqo7lGo0ZT3N+xDfHExsHyGHeB
 uyzChfOXX77q6nOHebsKZJ3VE72CoNjVedxyvlbFufzkZVIT40oHofk4H7Q8K5+IW2htHJXJMhW
 H5OpHNeHAmnctIzpPOja8DNIlMc8tOj8idTX0lIM4=
X-Received: by 2002:a05:600c:1515:b0:4bd:c066:d4e with SMTP id
 5b1f17b1804b1-4bdccf63629mr44827665e9.17.1797951597731; 
 Tue, 22 Dec 2026 06:59:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efae474099sm17836656f8f.1.2026.12.22.06.59.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:59:57 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 14:59:56 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87
X-Gerrit-Change-Number: 2457
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2457?usp=email>
X-Gerrit-Commit: ab0e87b56242cc218c5ef05472b2b9652b27b092
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 14:59:56 +0000
In-Reply-To: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
References: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLkk5ZmQ5ODIwMDQzMGQ1ZjNhYjAwNmE1MWQzODcwNGE0MTkxOTgzZDg3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <aeed88c3b6362056b97ccc1a4a64b065fb6282bb-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xg1LQ-0000000048N-1yMp
Subject: [Openvpn-devel] [M] Change in openvpn[master]: pool: Fix sign
 conversion warnings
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1432478379477028110=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1432478379477028110==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="uU23+Rqdlw4="; charset=UTF-8

--uU23+Rqdlw4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Frank =
Lichtenheld has posted comments on this change by Frank Lichtenheld=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail )

Change subject=
: pool: Fix sign conversion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: -Code-Review


-- 
To view, visit h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail
To unsubscribe, =
or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerri=
t-Branch: master
Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d8=
7
Gerrit-Change-Number: 2457
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichten=
held <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>=

Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn=
-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@gree=
nie=2Emuc=2Ede>
Gerrit-Comment-Date: Tue, 22 Dec 2026 14:59:56 +0000
Gerrit=
-HasComments: No
Gerrit-Has-Labels: Yes

--uU23+Rqdlw4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Frank Lichtenhe=
ld has posted comments on this change by Frank Lichtenheld=2E</p><p>Patch s=
et 2:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2p=
x; padding: 4px;background-color: #ddd;">-Code-Review</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail">ch=
ange 2457</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I9fd98200430d5f3ab006a51d38704a4191983d87 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2457 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Li=
chtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@l=
ichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: G=
ert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&g=
t; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"=
display:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 14:59:56 +0000 </div>
=
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"di=
splay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--uU23+Rqdlw4=--


--===============1432478379477028110==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1432478379477028110==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1432478379477028110==--

