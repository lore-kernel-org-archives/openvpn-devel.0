Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35562606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AA7LGeAN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Y8bDXySM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=h6Ux1o9s;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=F+3mnxXy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SWamdKkJOPidY2lltasOVTKVn5unk1f3jhUd88WhvRg=; b=AA7LGeANRjYfH6RjrpLOJ0EDDh
	9mbaJ1iB/VLe9fOqqm5+z6+tIeMSmKgZcfaaFINGvHErjZ3IRqGvJGiT0fZA2AbesIHTarHAvJP4+
	oWJ6x6c9LGmF/bXhF/oFMxz7Yh5ZZLZ/32Q1Yz9K1mHPgN99b1iN350U+0jf3P/DgUCU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY1eA-000000007gF-3NF3;
	Mon, 30 Nov 2026 13:42:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY1e9-000000007g2-2o8u
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:42:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xnfVRhbfFNjX83h+qh2mjdrsHu4fFLazYV2UKTGFonY=; b=Y8bDXySM8b0BBl1n/o1HkjjiNK
 a0gvs6MZwaKRzwGJbQihdXC0+Z39L2oPa1rnz92QEVFn3s7S2rl93HnEkzC+wNmv7u/MKYp6awT7O
 eS2BBGjuFuDjeDwop3G2fIofgdZcYNBN0k4jK3FaJxU7OMbgjlVzekijYNC+LNzvMvds=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xnfVRhbfFNjX83h+qh2mjdrsHu4fFLazYV2UKTGFonY=; b=h6Ux1o9sBFEgybWHLmcc1UM9/c
 8yGwETcugT33xh5gFGGGYaddWBR0+XilKUJJptlK4UNfQwGvxg4lpfPGtk7+BbusWvY2TNHE550Mi
 6ZcQ1nu9VeeZUdYBAGLF/42/t8YAyf6ciFU+kPNkmktL0P0PUaTOpwRJwo7Cyr7lh/zI=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY1e8-0000000072E-1OMH for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:42:21 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb61185057so66473045e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 05:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796046134; x=1796650934; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xnfVRhbfFNjX83h+qh2mjdrsHu4fFLazYV2UKTGFonY=;
 b=F+3mnxXyxasAiVzMg14O7joK7OBNWmEd9i+y4+b8fiWc0xxGjZ/jtV9RsTg4UQ5MZq
 lKSXQUAAvXaVawI0a3VcjrlTbjAnoZKP8RmKiYW2u90xeXWryJ0Y61xwNmpqcVUzhcQ0
 Zyr+LVITUmtH8NYTmdGXNgTUqr37/PWu6UYqC3lSbQyc8pML08nfHJaA3FMYBzDV4Kxh
 ClOYg3oEJVntKFdHai41XR5pynMkNeQNG1Cy89watsp+5gcIsfzxgCYTQVn+pgB494xA
 77+v/dS1vBid8bg5y7rIOasWJbj/+mGzAUmyPgPw6g1g4gW2aJaOqGJqT8po0WxWpu1/
 9cFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796046134; x=1796650934;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xnfVRhbfFNjX83h+qh2mjdrsHu4fFLazYV2UKTGFonY=;
 b=aGcuQFxkG8LyAkBuMGaPRXSVJa3tgluTb2CoX0GQeymaGaVVfP8K0SIGtekAilNUcl
 Ep3XDXnUdmfyH3rC+q6oJuRRfg3VNCBqDieiB4B8QNHonN0eKwjypX80K/I+XLhf810O
 FGz5VSWOSzAtLtCYRhJ7qkzl/UwvxJw8hBkxtS8AEGL8QyCKkYWrFhmYVb6/X/XqUO4l
 hjjtfZYf7ZRrFqwZMQXX22oeD+D9tBQPRKTAKmAJva5Kk59RKuJLFKpv7HFS9d59OMSI
 9JcooVa5YX0zY982QtWWKxCrZzWxbFB86mLC4UVb+kaB4oWOsP10KYTIEuFluJ1wc+6N
 cvbg==
X-Forwarded-Encrypted: i=1;
 AL+hErF3ivuz5NLYbT5aSsV5JxylfAFE7pD09q8Zk5N7PTUTKQFqAg0D9odsIogC+CFhAEqDhAUHLBEld1psW698@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/5boqP5q2QW0R2678qq3QPfTMhGdvKZcI/kMhghB3PMxQTq6PA
 m73yxEE70/5jjEfXKFy6VnpWGad6jDJNdMfwr2j2B6hXqhu1se1YfIVeTv3G/2sUQXNvErDC0e1
 +7hG8Tv8oIIpoTtMfj16vGEiqrqqkmWTVFdVlkiIYVwHty+yHKe74gXSkUWvqB7KT0kVo
X-Gm-Gg: AZFdTZfqMJA/96MeExN2jpSDdY+DXhKTZtQ9Vy1DCZZSS48+YzO4WqsqtaUKyT2ZDyJ
 L7yGb2IkagrRDklK4btcP4/dyL4pqZhhM0zfbebe3iLVUnW5u0Pua7yGOH0qmWZ4eNZallt8iXJ
 qI34ArBCxU27Nk0OO8WxjYRImz1p2McK682xeBa1RkIjwpMOjRzIzr6AVeJtberp2zEuACiNJbA
 nBpU7z5WELu0jiVkUijWIkQp/RXe6/OvynB7jkrTmssA/AMV9zbQU6FAyh5ivx5JXLM8bKRWaEK
 El3J7Um7tgfj19s6uVuzFxgD5ciPXbI/ter4uzRd4UrGjRgJKELcjGLi6WEES1L8skasyUWnaOU
 4W/wYmqp/ROSxjwSkj6kPZetYf/1KxdOMuBW72GmE75shyFVYR2IMrdB7JxklIDdkjeH2F+DCyc
 IPWJt23SPBYwEWU16k1zy6earjj1aX2j9F1FUZvoaUr8YmpoWXaLmF0aGkpcT043Dhfu0aEtbWC
 pU1VLrykriy/O/KIeft5UCBqrcMFoZtiVBjUq0M+6dwkTn/Rzd/3hZOba0OZ45Ek1B3uV2wccBR
 i7c2YmJ5xn2FqHqcY3d+4LXI9HTt0URDldCyIK/9FJLj0Vk5MbbuKqf6bWsTT1pB6MWM58GXygD
 vmMBz0FQFjUBvhHMCxBLaOq1LIF2tHOhL2DOEPiEtKAtBNUh6ypQrG4iPAbFMyvufsCHYIo+dDn
 oZgNVVhOwlzNRED0s=
X-Received: by 2002:a05:600c:8210:b0:4bb:6a2d:b438 with SMTP id
 5b1f17b1804b1-4bb88786c81mr663228075e9.0.1796046133506; 
 Mon, 30 Nov 2026 05:42:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884ab091sm1276077475e9.11.2026.11.30.05.42.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:42:13 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 13:42:11 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b
X-Gerrit-Change-Number: 2369
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2369?usp=email>
X-Gerrit-Commit: bae72170a757a58ca7e352a869732a2ff525a06a
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 13:42:11 +0000
In-Reply-To: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
References: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTY0MTk1MDAwLkk0NTliY2QwMTkzMzQ3Njk4YjI3NGIwZDc5YjhmMTg3Mjg5ZDQ1ODliQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <78c0a791f323dc5d75cc3b633ca6752c72668368-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xY1e8-0000000072E-1OMH
Subject: [Openvpn-devel] [S] Change in openvpn[master]: mroute: remove
 leftovers of the PF removal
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
Content-Type: multipart/mixed; boundary="===============7091064784917303310=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7091064784917303310==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="PDrvB7hAO4A="; charset=UTF-8

--PDrvB7hAO4A=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail )

Cha=
nge subject: mroute: remove leftovers of the PF removal
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 comment)

Fil=
e src/openvpn/mroute=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369/=
comment/dd2b27cb_8cc55aaa?usp=3Demail :
PS1, Line 147: #define MAPF_SHOW_FA=
MILY       (1 << 3)
> Is there a good reason not to change the value for MA=
PF_SHOW_FAMILY? This will be confusing for anyo [=E2=80=A6]
Done



-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I459bcd0193347698b274b0d79b=
8f187289d4589b
Gerrit-Change-Number: 2369
Gerrit-PatchSet: 2
Gerrit-Owner: =
R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lich=
tenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date:=
 Mon, 30 Nov 2026 13:42:11 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels:=
 No
Comment-In-Reply-To: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--PDrvB7hAO4A=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail"=
>View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding=
: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/mroute=2Eh:<=
/p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padd=
ing: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2369/comment/dd2b27cb_8cc55aaa?usp=3Demail">P=
atch Set #1, Line 147:</a> <code style=3D"font-family:monospace,monospace">=
#define MAPF_SHOW_FAMILY       (1 &lt;&lt; 3)</code></p><p><blockquote styl=
e=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Is ther=
e a good reason not to change the value for MAPF_SHOW_FAMILY? This will be =
confusing for anyo [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D=
"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></ul></li></ul=
><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/23=
69?usp=3Demail">change 2369</a>=2E To unsubscribe, or for help writing mail=
 filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Emai=
lMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eor=
g/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2369?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Cha=
nge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: commen=
t </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div s=
tyle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:n=
one"> Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Number: 2369 </div>
<div style=3D"=
display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerri=
t-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 13:42:11 +0000 </div>
=
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Com=
ment-In-Reply-To: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
=

</body></html>
--PDrvB7hAO4A=--


--===============7091064784917303310==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7091064784917303310==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7091064784917303310==--

