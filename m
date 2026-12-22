Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B38606A338
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GKSZL+eu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CEhnxGWR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TGMUKaXf;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BBBXeNV+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xqy8RurEFGqUt/KEGMLXnPv4KPa5DsvO3aiRGLqc27k=; b=GKSZL+euxadHQO41PDYCXwZHfn
	5izVsxbG5RtARIgAKGzAJolgvxg2voFtaNey3sib94RgLYqjmoZru+aWmdGv+BW7W9jm9pmBiV+U/
	+LoPgwP5ArTOcK5oa9ipdE4oD2NrrnluePgypbCoo24Ctg4dgB6eL7viYnoi+VlaoJOE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg41Q-000000000Yq-3Xci;
	Tue, 22 Dec 2026 17:51:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg41P-000000000Yi-2gGD
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:51:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OaWLBkXeroRp1pKpyvQJPOsurFAXfzrSRNFuWSaDDKo=; b=CEhnxGWRbEz/I9pLZOxpQNi7Ad
 1YPAj/la/FaJf7Yis6BBlRLE1Bcfr5q92uB7dMNqF3HuvMPylmPSpD+ezRe9jzi8r4vZHqlB9Cszj
 DAstPgtwrESzvlOx63jVKQxkkzfDlb0JicsA0kKD6IAQU+eIdMV8wEpKcyLihHVVcBPk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OaWLBkXeroRp1pKpyvQJPOsurFAXfzrSRNFuWSaDDKo=; b=TGMUKaXf87sxzstkeTLCGgRfS3
 9ebNlaFAQZq80q98rL0byWMdqTyPPIssUuVps2yRWx3H1YNWk8BCOIPAlk1yNL10MiLwRXAWLU7NF
 nQjbhnoJTzmTZuZmJpJB8Wv9rLkD/NV5RAMHYfGN73xbvurNmVQrgPXJHGeSsU80maJo=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg41O-000000001Cy-0Fc5 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:51:35 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so9990295e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 09:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797961887; x=1798566687; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OaWLBkXeroRp1pKpyvQJPOsurFAXfzrSRNFuWSaDDKo=;
 b=BBBXeNV+mK2gR5jSfxONfGJlLmBhTOyo5ppaGD5EXne+3q3xqtCBA3tMAQnSz+xxKI
 GuiGxlXoQmAPTouqrCfgylC37beejVTLX4bluTaHiW0EEwtwgrRQS5RpmJmRkeopNZ9X
 KfCRXgbppft6JmNQnKefDgRv+OB6q36t0Fc2gz9Z9AwreUoT4TOmQv+CTyz1sPqw3g7L
 STNwBEeHozAMLI9YESWGOrdkcUZylvfS7ZrkH84blgOQDDufIAz1XI68u1nEiOi0RIFt
 XR2ou6+8M7OfrbUlh7/uVb0sbqZ7PIX9wkjmF9Tv1l28b6xIiRzGq9i2aM3b0rw+wNPn
 rzkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961887; x=1798566687;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=OaWLBkXeroRp1pKpyvQJPOsurFAXfzrSRNFuWSaDDKo=;
 b=23ucJ12JZj+vwvZAQm9wbvLgTL+8+jVrAxg5+1V9c3Si09Gk2LVZQvZYSB8juaL4GU
 2u5yY3jd07HVUIYjhPp2nDUOruPaU4xJ+ZAlauM2C+jeygbin1Rim9HZfYNdPnujR8if
 Pla+7ImLQRYG7KoRaEpO+4xOJ7u4UoAipH5R+FIKR1xuE+XJ3jEYaqow7ykp6yYU5W8h
 v9a1DSq7FNbcfsuG2Rz0a8oDA/rCF2Bray9kzcuy7VnpZDgt5QjOqJN5J7sBTdqfztZF
 CGbUgREEhZMOEJ9iDGvLT/CC5I8r96qWj0E2wUHt0v0AIyY3owhzBeXLn599t6/BloWr
 wxDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF8YZ/BS26oE7ZYssXNf0XLXgn18H9c8YtJpLXWa0p3TOtPx5HWOefY2MuaNyrSovttwu5ah7HZ9mhecNbS@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFsaNXezU2Vvkz1XjdSDhDFqRUnpHDESrSVTPPVERiLDe9BC9IC
 UglIJ4vsp/2tVubvaFcJQLAayXShGfDaFA9dv6z5bZUhaoXQvcbBga0br8yOJPHsQPA2C4qrnKX
 nQv4rnC56vMFfTSuo92H+emtfKkKLXHl3lvhnGv0YFad4/2HcRLIhl3kdI5UpKgs8GcOYzfMs57
 mGLcZy1g==
X-Gm-Gg: AZFdTZesgY1QjBEZ5KdVjtwVhv+DbpjqTq+ix919OLIaF7Q7hpUcUn8HOri5K0ZEHK1
 lfDx3U2Hy7tiaehx233nzsB9+cXIQKI7yUDeAGmYdMMpN2XBGJkXO4Wp41iIuOwDWaeuGCe0vNj
 xxyOwZLDoYSRzIiahtRGWaxWAAlbhJL3tkhkaQd6tDAXnIlwqO9H3Gtfg3GssbIdy0FAzJ3sYMv
 o/4OGp1g9Cjz/6vCG47o/K9QoZVwjFazJWLAOYLRaPWmKD5XI4WlSlqhJEo/QkExwc4N1Eucuiz
 mEQzilxR/NhZN+7l1KwGODVH9x+pZ8SAUdcFAzcnGjTJJTaDKjI8YpkVP7++E73ilLYCUCiy88a
 H8JBr2dTlVM+DCoSh/WI23SRKsqZTRjQtZsOB16ZozN9Es2+tttbPo8vTg0Tr2bDI368YqyQZKu
 LoqqWLe/DfEdNMe4eNlfmLw0PDV2k7OoKOVl5Xm52v5NBOQagIHkmtomhKgmniSD/k9rHsoHRoP
 byzNEWVpF1HsZUtQVtZNHK8n5wofhilsRRKpeYDrcucZxkrovzloFnKNC4eKL8TLrj0Vj45lekM
 APLj45rnXdG7uGgZ8yCg2CaiEfGAKvK3P+9RwOqiOBSl9lQwb/77zEWG+/JedpNs7q17sHf/gZp
 znwtuqj5m1MBddhWO/RTOvMt+zmAqVDDxz/enCPOefn0yl68xY2HP+2i9tiIE9K8SU7w3snqmYe
 LSwg52aMXKDhxNvoV0iSFemdt7dnmUVXSGNYnzQsw=
X-Received: by 2002:a05:600c:4e54:b0:4bd:c354:387f with SMTP id
 5b1f17b1804b1-4bdcf8be555mr49016055e9.27.1797961887309; 
 Tue, 22 Dec 2026 09:51:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efc12e8f12sm17358632f8f.37.2026.12.22.09.51.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:51:27 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 17:51:26 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664
X-Gerrit-Change-Number: 2451
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2451?usp=email>
X-Gerrit-Commit: 2a60d290ed1f288213c4aa29731b6c179f0a4e99
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 17:51:26 +0000
In-Reply-To: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
References: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NzUwOTg0MDAwLklkNzVlNjBmZDhkNmQ4MGRmNzU3MjZhN2NkMWU0MTkzMDhlNmQyNjY0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9138c6359bb116dfc14d62f49a83e9274066aa33-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xg41O-000000001Cy-0Fc5
Subject: [Openvpn-devel] [S] Change in openvpn[master]: test_user_pass:
 Don't rely on symbolization to ignore fatal error leaks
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
Content-Type: multipart/mixed; boundary="===============1969674892888067098=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1969674892888067098==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="SeKkyvezmqY="; charset=UTF-8

--SeKkyvezmqY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Demail )

Cha=
nge subject: test_user_pass: Don't rely on symbolization to ignore fatal er=
ror leaks
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


=
Patch Set 3:

(1 comment)

Commit Message:

https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2451/comment/4659bf0a_0ac6a7bd?usp=3Demail :
PS2, Line 15: for =
-
> Perhaps explicitly mention that this means GCC < 14=2E [=E2=80=A6]
Done=




-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id75e60fd8d6d80=
df75726a7cd1e419308e6d2664
Gerrit-Change-Number: 2451
Gerrit-PatchSet: 3
Ge=
rrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld=
 <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Co=
mment-Date: Tue, 22 Dec 2026 17:51:26 +0000
Gerrit-HasComments: Yes
Gerrit-=
Has-Labels: No
Comment-In-Reply-To: Frank Lichtenheld <frank@lichtenheld=2E=
com>

--SeKkyvezmqY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Demail"=
>View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding=
: 0;"><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2451/comment/4659bf0a_0ac6a7bd?usp=3Demail">Patch Set #2=
, Line 15:</a> <code style=3D"font-family:monospace,monospace">for -</code>=
</p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; pa=
dding: 0 10px;">Perhaps explicitly mention that this means GCC &lt; 14=2E [=
=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wr=
ap; word-wrap: break-word;">Done</p></li></ul></li></ul><p>To view, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Demail">chan=
ge 2451</a>=2E To unsubscribe, or for help writing mail filters, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E=
</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div items=
cope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link =
itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?us=
p=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

=
<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2451 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@li=
chtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenhe=
ld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Comment-Date: Tue, 22 Dec 2026 17:51:26 +0000 </div>
<div style=3D"displ=
ay:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerri=
t-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: F=
rank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</body></html>
--SeKkyvezmqY=--


--===============1969674892888067098==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1969674892888067098==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1969674892888067098==--

