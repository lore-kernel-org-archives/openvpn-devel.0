Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54528606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NkVIJbri;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fkbR/9Uf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EScO/7jO;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GiqikHzW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qlBiqfntn2EvjJJ8eXg3vtcnwB0O3XoLZHeAz2Rh+a0=; b=NkVIJbriKplYZHBZL7qOimEIBs
	eT1SIQDUgYkhRTDLu9DwYqk4z1yXowKMmInJVOKX2nQ7c3DzRi+eRyhOmuFZBQkzXrZWmkmSxNRjf
	0Z0H9MB1xy8uYuBYtgfqbxUJiMJmTCxnNdHY5jTF5dQlh6e+Eb0Ca76yQ3sAbuoeey38=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY1Wc-0000000070u-34E3;
	Mon, 30 Nov 2026 13:34:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY1Wb-0000000070i-2IYK
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:34:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=493/iMh0wEIok5RNQrrDvn4txwAed9iwtcC1P+FCnho=; b=fkbR/9Uf/hjKmPVvRH6IQUoEaH
 +xxjwEBlkAHAXl3+rkaauQEOn/A0Xfe4VX9TavnaZOZ93DrD2RPxA5X9kwr8c8/H4Pp7yblLsWPyF
 rTIbPlMtMyCQ6LnSGK3vnThw+Sw56sCFzFOXpIRvz+IiYz2O2RkfVin7z7CZnqE48FLY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=493/iMh0wEIok5RNQrrDvn4txwAed9iwtcC1P+FCnho=; b=EScO/7jOamLPfdRUQWLm6Ff7uV
 uoUK2puUEsLpZ8YeaW84Ya1+S6fMFj6WyWYVqrnajaJkSX+OQ0whdYINZgeXwNpPHZDguetHPobtl
 tIoDv8busXDy/VxXQN1XitGv5BUMFtk9kIB8B0wVXd4ymh7viaOrVjLYmzfXbHqNqYsk=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY1Wa-000000004IL-0WfF for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:34:33 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so87263575e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 05:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796045665; x=1796650465; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=493/iMh0wEIok5RNQrrDvn4txwAed9iwtcC1P+FCnho=;
 b=GiqikHzWUge90u0PvdXUn3fO2vjRMFdo1wM68Uf40Mre9VmdNcCLsgG0ILy+MgZSDm
 MDjosYjb+x5SCruscrHSF0YI3zEhrQOdu9u6ubfR6cq/mi3aoAq1cxTXnstyk+Ka7dLX
 PnIhIRZUnccOGqs+mUbEQ1bxrngv1sVz0mfIgT9rDyT97zeSNhapzdEWLzjaYVPkKMZJ
 dtz9qCPdvtkN/vz5eL2EcLGizxA1mnRq9f2Ily3WgQCcQ5Tmp8AtzjiXoe9cgCVWbDIk
 TTfZUVU2G6t0NxmCPcTZiazTu7hEueQQXLoBYAMDgiJGlR1KoLCxXOUQVP2xiWL37sWv
 hnnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796045665; x=1796650465;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=493/iMh0wEIok5RNQrrDvn4txwAed9iwtcC1P+FCnho=;
 b=iGhOGNYWLUz3e5EIfdgW+rD0032KjMucZAy7S+HHkEMbrM0WRSXekp0dsHIslhBgtJ
 RrlUXHVg/RmOVC7RMEjWY6qCuW4X5Gjj4A+KCO+S65i4i1e8XarfSZqycTZgrPs5UmgX
 3rygJ6VdZ6v94W8l27P1CtJW8NigGLK+2iAa84+utDiWB27ZJOZIxKXKhHo6PFlQDFfx
 PTaCpJIWkQt7guoBlpULeXlrRf/LIh+JpnNvgVwIpwCjMAlRWYiHqLpMwqddpQyrVp+Z
 ctTQYvX6q1+0YnGPXQrycUPDQ8jvo6rAJT8BUigIQX8KahTLbcJnhU3BgbFtJIg7tHFu
 7CEg==
X-Forwarded-Encrypted: i=1;
 AL+hErG9oWlXKijeneQvlXFNdNi1eqNtDGCBetWpt8lhj/9wmIPVrX8eQiJnD8qCF3m3O68VkOpNEYw08jPSRbS8@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+kx103lHhcQBwxSiDvdiX2sdLtw23q90maXuJROYbJEIcnP3CL
 Nnw/E6Q8F8VdAUr4jgOnjd8a2EBL/w/fNuuvvynj2IkaHsuqJ/6TSZEo6yfTaFfPQzX89nHG36Z
 ZZqu8o+LCGQc/zmO3Q9e0c8R+m5pSFBRESj0NtHybWQCvPdw16C3p5SxJ+bd9FYHsxFOwJ5+NX5
 n2la8dRQ==
X-Gm-Gg: AZFdTZcnn7zvAD11pQEDX7cGqUjuQRKjwNtQNzNjtcpfO7eA6Mr43BhS0LeB4MXfEqB
 l24OF8H2jf+Hhy1ETzJzzJVHMjIcbHye3JLWBnbCEKcGa4FW71O/0eYPbdqEA1A0m9sAwB5E+yW
 dhA4wiz0y63LDE+wh5HHT283goEbXd9MB4nQtmfXBOm0VFdeAz6qDXXgerPKCwnPq2f+0orGBjL
 CRyScAZsjLzNZOFPfRRfuMtkaVl2PJ9TohtjWPaWFyrY8YrdGz5B8etfCtMGbwjQtyZmImcUIZA
 4UcBnq/roYg6y0Gq6zZr8zOXYJ09R8kSd13TiDL7YR0uBxEwh4Q6daywkJOe210Vvx5sECqzT7A
 bpTMG2NuHc18Ssb7gfScR70mw/qp5m+ZGUxNRgfOqu731xgigr0rYb3O9BOL7hbFbJz4XeJ0A9D
 l0Q0NlvxSimJSRhAaZO/SS8d//aGZ4sxyXDw9f2A0X+a/BLFgYMHypJrPrQtpeG+vMAIi+c0ViI
 Vc49RRCpHATUDm/w0FN51NEiOzk8zjhSQDxXXYBwZ/71RpiiESJCynhOQ3JJwIXzAVcMAnzKI43
 7j3rj/IuZ/PVMGvPqmJdgqEXsVKLytca9IbW1m+BsW6LSkmXypzpy2jNEcuXy4azj2JvQi/u2+J
 9bbV0s0maR2AKNg7RAyiwWSfNGzEPZtf4mlSXrmhUcHlKypiyTeeXa3exxXgdb1njFFHVXG4llf
 GlFFq4XjUj4tKiLLWQ8hyyCf4vC9/UvCp/MbwB
X-Received: by 2002:a05:600c:a086:b0:4af:c210:5b3f with SMTP id
 5b1f17b1804b1-4bb88817ef1mr697374545e9.24.1796045665206; 
 Mon, 30 Nov 2026 05:34:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm1040162935e9.10.2026.11.30.05.34.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:34:24 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 13:34:23 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b
X-Gerrit-Change-Number: 2369
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2369?usp=email>
X-Gerrit-Commit: 276959f7d64e8f8e3fbaef4dacbfd2aeb9bb9524
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 13:34:23 +0000
In-Reply-To: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
References: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTY0MTk1MDAwLkk0NTliY2QwMTkzMzQ3Njk4YjI3NGIwZDc5YjhmMTg3Mjg5ZDQ1ODliQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <34e3bfb6a3789fa25c568c43fd64cd81e5b761c2-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY1Wa-000000004IL-0WfF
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
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5281182962753540520=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5281182962753540520==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="EdfKdzLDrEw="; charset=UTF-8

--EdfKdzLDrEw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail )

Cha=
nge subject: mroute: remove leftovers of the PF removal
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review-1

(1=
 comment)

File src/openvpn/mroute=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2369/comment/fdc0a8e8_8430ecfe?usp=3Demail :
PS1, Line 147: #defin=
e MAPF_SHOW_FAMILY       (1 << 3)
Is there a good reason not to change the =
value for MAPF_SHOW_FAMILY? This will be confusing for anyone reading this =
code in the future=2E If there is a reason, then comment out the define ins=
tead of removing it=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2369?usp=3Demail
To unsubscribe, or for help writing mail filt=
ers, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mess=
ageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: I459bcd0193347698b274b0d79b8f187289d4589b
Gerrit-Change-Number: 2369
=
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eor=
g>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Review=
er: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <o=
penvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojoc=
aru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Comment-Date: Mon, 30 Nov 2026 13:34:23 +0000
Gerrit-Ha=
sComments: Yes
Gerrit-Has-Labels: Yes

--EdfKdzLDrEw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Dem=
ail">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; pad=
ding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/mroute=
=2Eh:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0=
; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369/comment/fdc0a8e8_8430ecfe?usp=3Dem=
ail">Patch Set #1, Line 147:</a> <code style=3D"font-family:monospace,monos=
pace">#define MAPF_SHOW_FAMILY       (1 &lt;&lt; 3)</code></p><p class=3D"b=
locks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Is there a g=
ood reason not to change the value for MAPF_SHOW_FAMILY? This will be confu=
sing for anyone reading this code in the future=2E If there is a reason, th=
en comment out the define instead of removing it=2E</p></li></ul></li></ul>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/236=
9?usp=3Demail">change 2369</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2369?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment=
 </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div st=
yle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b </div>
<di=
v style=3D"display:none"> Gerrit-Change-Number: 2369 </div>
<div style=3D"d=
isplay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit=
-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 13:34:23 +0000 </div>=

<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"=
display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--EdfKdzLDrEw=--


--===============5281182962753540520==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5281182962753540520==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5281182962753540520==--

