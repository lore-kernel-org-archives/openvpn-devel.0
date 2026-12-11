Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FBE606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eM0MJVbm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ui6wABm8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lSGIsyKJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DAUJRQRq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=crB6j+i7hjoBD7IRCdEXjHjJSKISXrYrgUfkDzrKxlQ=; b=eM0MJVbmQur2Lb8Xjk8nXMfOIg
	ezVkIJksPykvjR8b2voMZroxG6/+TqnRX/EwmO0TClt+7uZCBUAWVPSV5SXFyGJrTN2xvUv5UbLRc
	feCfmRl/rjL8hvYgBVoM4+ZXEuEer8ZA76ivcADYA/Fy/sXh1mmmUMfyfTuHSnY0rzyY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc0mh-000000000ot-1xTD;
	Fri, 11 Dec 2026 13:35:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc0md-000000000oS-2mTU
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 13:35:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+pt+mrBNZ4adHwnvtNOnOxdxxS4sRrOZw9pMCEi5Qok=; b=Ui6wABm8cOwKLbvDdMwfpqG1IC
 nfbacJK+o94l8FpbXQhac8TVaooIaD3H7nxfmsSv+8nL1mC6czC0u0cydOUsD1ckOT+FLIQHhMgMd
 NQqSxU4fCdqgW3P0Z9DElHBvSvftET2yj989zf9sYfvutPbAWTm8ZVTrNNQ+rwMm4AGc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+pt+mrBNZ4adHwnvtNOnOxdxxS4sRrOZw9pMCEi5Qok=; b=lSGIsyKJ63zJxfb3TNpDW5iHWn
 J5WDTK00blboagF/HT6j58y2mvew6/94lUy86FmePphIjPQ1J2PGDCsFf6VL7wwSUAVWW3ZGaJNBE
 nlKSKjZHwKmKEMCEUonFPd8WNWT2IZN8ekI6zRgvmcZX7saR3WnFBoF2IseXMdtkKLIo=;
Received: from mail-ej1-f44.google.com ([209.85.218.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc0mR-000000008Fy-1CUQ for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 13:35:24 +0000
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c525b413cceso122164566b.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 05:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796996117; x=1797600917; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+pt+mrBNZ4adHwnvtNOnOxdxxS4sRrOZw9pMCEi5Qok=;
 b=DAUJRQRqeAn1P8WF+0tfYqh/1bS1i5D1qWLhHuM4llLDx2uQQavuLHm2HSVuawQ6jY
 mWSnxw3OWg3zRIYfb3i3RRFuamlH9Toi9Z8owoDBHXbTxDzlX59QG6bOMD2okQ+MUdlg
 +SAqOJeB2APJ+JQn0wJBhKH8zMmobXEySBEO27Ix9bvRxWhtTVSBvPOHLpIeESScrovR
 O/MHcV+9XJTdCzjYyvMqVHDv8bLmE4yPNvs6VOglCYTuA1jJJGLq0gI5nd7JSs4Yxhxn
 f810wpxJpWOL6qhFdNmuWEIsv372vetQadifR2h3N4KF8Jw2R1Efm0F/HWjWNL/1iaRg
 YMMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996117; x=1797600917;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+pt+mrBNZ4adHwnvtNOnOxdxxS4sRrOZw9pMCEi5Qok=;
 b=id8mdif/gyQE6/hiS9iMrFsFR16AwrqEnJ4xBM/jRVK/rAc4BK1HrWLgdTlaCd1xZQ
 t4pJTSt3n66aLwT8dQwb0sAQWd8qcxhbDQo9duHtnIt1FURbZWhFFR5wsj0Jcn11RZVf
 0234Da/f96wbrE3kcJOmwGeu4O0jAweoI6NLhVUTuSK98fVlOlxNLB1/VWy1JkM2YY+N
 IiLJXWRunli3kHL495g6R0pW+1yQdrBEBULDXKhb9bx6PxIqyK/Ufolv00sNqCWZJRmc
 D5ELECXoTULB5kGXE7yUyRsq7zsecOdrKxYYx189LsHjoRuumvSGRpCTqKvB2klotbkw
 vkTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHn44ADAAPfnWcuWENoJb7kMtW3Z0wDWIthxR2lK1FzbNYO9TR+IJqX4KVfGOspXKyQHdZWejGyYF2dat0N@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/RlDT1N9lY6Dqetd4K2wAgRe7//tlxf11BSbIKolUqAAFMpyQa
 UAUfT2fAC/81aHv4A4UXHNRWTfg19Uv4Q3qUY3hTLrcOO5b6Kp25hJZ2ipjmY0zIBs0yG7pjb2n
 CkdXbOYpnzabQ4xy9K754InB7OAmKH6O46/9uXhwZYPu9OxF4hksyZApKMSwZlAcp80Qy
X-Gm-Gg: AZFdTZc94bn+b0vGHZaN5R0xBhL23jWAfgbkG+fsZeMJ/PNw1nBmFQSIo/nNuTMz6IW
 suPQauPY68P++tSM5J3SLue3x1zVaHNYwRMCch2LszmY5PPmL8ZeRvwavQmqChIDdn6SqOTnZJQ
 vhiW6hAsd6q21k/X87KnCbYSEJucgeDSmDfbqIvbonlIBaBhkUANOCvUtsjAjIQvMuwLkAGpygK
 Y3TUDQcczb/PQiOK+PzxC1G9gg5bcANQFBucTtvUl+9GBZnytTsJWgMzeM/3rV4nY7Uq3gbPCL8
 qFWUZ0Z2/LX8j+vQqMViLr7crgZPW8zf/gVyGxdBEWrxSOvF3beXEYdShN4LY9h3BEWlkf/ccL0
 kfEpTAZO1yRE6UIaPHCvnU2DNlgsdPKqKbBCinSsUndE+G1u7XuQaVwcJomwjGrh/z9IaS6AIST
 DdRJMGK34pbNKpIr3tsfWVjkv+LyzYK/jHuiJimA11Yjiways3QLyih9uP2jdI6/xn+WOQGOmSE
 Hypy3VUBDbEVtf6f6061l7rGPsl125eMKyuLLowRSt80l22eLdopWztAteKiWRzmu/1gAE2VveG
 PqbHUoY7Txh3PwxC99EplDXn9qKZbDgiZnLCEdAxgdU/AAzIHD6YCRB7iDLD1PPvH9jMdzcbMtL
 2w8wZ9FCjQoLzdewHSXosocjjRKln7k30TTMh7o1wfmfyao9khqRZ0rOg7N2VM2mfpT8ds4WFuz
 D3u7kYLUChr4kKYKAAUtPq+UAsNziYOyVzXGso
X-Received: by 2002:a17:907:d409:b0:c55:8b99:e60b with SMTP id
 a640c23a62f3a-c55d150a27bmr185816566b.48.1796996116402; 
 Fri, 11 Dec 2026 05:35:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f5f8b90sm5550513f8f.1.2026.12.11.05.35.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:35:16 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 13:35:13 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af
X-Gerrit-Change-Number: 2419
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2419?usp=email>
X-Gerrit-Commit: c24fc2b3448293662b706901cc87ebd831a1e9d5
X-Gerrit-Comment-Date: Fri, 11 Dec 2026 13:35:13 +0000
In-Reply-To: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
References: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkkwYjZiNTExNjk1ZmZlNTA2NGY5N2JiNzM2ZWQ5OThlMmQyZTM0MmFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <55a8c73d06f5f806cca280c4145bb63f07107dc4-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xc0mR-000000008Fy-1CUQ
Subject: [Openvpn-devel] [S] Change in openvpn[master]: platform: Fix
 various sign conversion warnings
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2066122714786542787=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2066122714786542787==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="teNZIL5Gdng="; charset=UTF-8

--teNZIL5Gdng=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=3Demail )

Change=
 subject: platform: Fix various sign conversion warnings
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 comment)

Pat=
chset:

PS1: 
> I keep forgetting to uncheck "Resolved" on the main reply c=
omment=2E [=E2=80=A6]
Done



-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2419?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit=
-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af
Gerrit-Change-Number:=
 2419
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan=
 Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri, 11 Dec 2026 13:35:13 +0000
Ger=
rit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: R=C4=83zvan=
 Cojocaru <razvanc@mailbox=2Eorg>

--teNZIL5Gdng=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by Frank Lichtenheld=2E</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=3Demail">Vi=
ew Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-s=
tyle: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p s=
tyle=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2419?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> </p><p><bloc=
kquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10p=
x;">I keep forgetting to uncheck &quot;Resolved&quot; on the main reply com=
ment=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-spac=
e: pre-wrap; word-wrap: break-word;">Done</p></li></ul></li></ul><p>To view=
, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=3Dem=
ail">change 2419</a>=2E To unsubscribe, or for help writing mail filters, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settin=
gs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><=
div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActio=
n"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2419?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div=
></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<d=
iv style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"dis=
play:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerri=
t-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af </div>
<div style=3D=
"display:none"> Gerrit-Change-Number: 2419 </div>
<div style=3D"display:non=
e"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Fr=
ank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: =
openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@m=
ailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Comment-Date: Fri, 11 Dec 2026 13:35:13 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-Re=
ply-To: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>

</body><=
/html>
--teNZIL5Gdng=--


--===============2066122714786542787==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2066122714786542787==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2066122714786542787==--

