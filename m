Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72C1606A68E
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UKh3o4V1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FOfQita7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZF7rq2Ce;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZlALqRwR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/HjpAmSscbJ5iSfl+Ba8d3c6/OyLIvb5/PmCRyxgUYc=; b=UKh3o4V1faQrYxs9XBhN77/aIs
	CQIvJQwnGZr0WynetEw1DsKbptzTv2lstDZHQLX3KrUB1YpzfEXqte+bcPgfVgxJXmvNnFWno1EZE
	Ndj3PPDSnuXbmgQMMI9R2VOkybm3t8HlkoNOghIESXVgxcLEpNz3CZSOQinaP1pYLFKk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd8yS-000000004fF-23gI;
	Mon, 14 Dec 2026 16:32:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd8yR-000000004f3-1wTm
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:32:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fCyWJpVZybxN92vSWEdFbdD7SFkNfvrYkG5g8DH0E5g=; b=FOfQita7zO44cJMrfsJRHvkUIz
 8owX7fYHHJr9okmSQdpiVgutKTKDyJjxTSQM0Q8IZYQEB6cYJXl0396Gz66yUlvtj69yG1OQJ4gC5
 m+I5JBZC/1WqWXuLNuOWbVZCqUOtaQW2nHwJA3VC3+seiI062ZOid5wFOgOzXL6gusLw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fCyWJpVZybxN92vSWEdFbdD7SFkNfvrYkG5g8DH0E5g=; b=ZF7rq2Cetku4GZeIGnqVQAJ31G
 rAGwnSbvFOxrzc7pPRs57Fs0H87lbh9iZjezZHYUO1P9W5WXsm8kq1DsMfN3FuboK9obwbJlwe/h/
 393odt4X4bpkZAd0xTuJxnlixsr6KhKR9FAMQxYNPdVZmK6ttbtC6/33d5uXPTXVMEck=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd8yN-000000001X4-2cDD for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:32:27 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd8494aa62so9343425e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797265937; x=1797870737; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fCyWJpVZybxN92vSWEdFbdD7SFkNfvrYkG5g8DH0E5g=;
 b=ZlALqRwRB2rf6Ylsl3GLIhBpUM22f/Z1NtoutyQQU93GAP/WcJHkCMdMRd+EFe9Yik
 os99dnF1brDbsDBg2EW048/w6dVqoxc1m3l+mRqJ0oDUHefKTtI14oV7ChqoUSWp8RtA
 9lnJSsIskiigI6MRUabYfuP5+guDTpqDAASZ/R8S6fBjCZEbMi0fTMZmI6aXjYoCugnl
 nwx0udi//omq4VAqkfvHBjj03pXYEURNk0KC9d6ShvFVh1tPW8zIpgIOyC7vZ5+O9SO/
 sx2vV9Im52Muqf0YSJHAZ3I5Zmrx8jY/r1z8SHIp2jRDK54HliAdbDpTfGyeTJgV6IzV
 Kr8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265937; x=1797870737;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=fCyWJpVZybxN92vSWEdFbdD7SFkNfvrYkG5g8DH0E5g=;
 b=MGFZ3vbesMamQCselGnedlzXtWoUHWZq24U4Yc7A+GOU72Xn5wClROJt6xUAmfvICJ
 hWxDopIELSjpVd3mYXXzwLjZpyDvnHTpPr0+LfruDzrkESs/WHjS9Q/f78evYqduGBOk
 W3vF6Ge94owNYl6DFn7GJzNcishaOJSXxwb5149i07E5tw6HdFJ1kZhBYSgQVgoql9Nv
 JW4G6E5IXduA+ahoUgg++d9hDHUvX0cWKYuT/KYbtyHLOMI0cpL7n4jD8bFALtsRmLAD
 52lLrYbGyjV/H1e6xrHxwXKurofgjWou48fLae0F5R6jE1E8XHNCyaH9paIEC+7DDxwL
 bC3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHBgEO9qGp/fifbtwiV8HwPVkQniUyvqVNxa9fADxUf5IFemhaUsuuZOA0ReHOZZZ/us0QIBjE9kw6phcoV@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9i9boCsbxJqRdztQC71drS1VmSCguoeysGGGsZfMhZvIMdqpZk
 xFrWVdotJwx0RJnsaw8NVr4BFFDiR3Chop7yQlBbiRnUg97R/Q/B/3UPoa5exo3v5g2v9+WqVFV
 6FIIJ/zk3HVE8sy316CZKnnHfmIb0ouuFMAgT7oWeKFiXb3w3qkeOF9nVS9kSzppn/AoP
X-Gm-Gg: AZFdTZfQhUY1GQmdZPgwjeZLqv7yR15FxqFzv7GS9hLGE0phnHV0YOe3+fptKNCIgOF
 tEXTxiX37kb7ToMJDE+aFKR/HyoZoRmah3KSRNrPrk6tPOVGrMp2ZzDEkPftp5I35VpYRjtsBQy
 9P6iWZMMG4KfdNp5yXgRRf/40DIEBpbVF1BbQpRGgXaRzj4v1ON+8T1Nt5pMemEK5bQlIJBrz+W
 mh2FdHItUzIglwg40YkvYk67KsDrjMILs8du3LjmUQr6DCzvqthlxwWH9DDgbvwqA3kfeZlCqNc
 IFWYOqnDrdCAl2cJvUJeYbrIzeLN4X7xFgUUhNQvS8CYJOODvru/8VOw31LyQAqVv7RdAawsF48
 UiyFcCgAT1YTZdlw5pJdV7XPFgp1gvMofZjE71wz6coXPkXvWm5fO1VLjFhhGp5UXx/8uXQsw5e
 jWpQXzQFKDOo+Fl6BWWuIrVzbBbfcQGylYQpy5NUUMUZP3pzYih/HjbRcKFKgG/upd8mxf2q3uR
 wmr/YgxruqPysnuFt9hWHGcMYo7hdNoKHKgx+O8DOFb8GmQnzjMGE8ss2cFpGrgJmRMRW+MCbU2
 5tucfxkIzZLExDSEbEVonHcTvM28tLTe0IFLlVFeielQNJWAj6wIRkZPqam4elIiLrgMhviPtOm
 0eqF7h9cuZNpzIzNRn9n9wsfhDF4WJ71RBrstv1uT5PiyZRgIRh2uaDxi+6l5+szWiAmr3Nhb5i
 LXWuhL/3nQYHS15TSreMYgCqFwW4v0RNE3p//z6A==
X-Received: by 2002:a05:600c:3b09:b0:4a6:eca1:7d5c with SMTP id
 5b1f17b1804b1-4bc368d1299mr121897995e9.32.1797265936897; 
 Mon, 14 Dec 2026 08:32:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8977c8d4sm12171345e9.4.2026.12.14.08.32.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:32:16 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:32:15 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I59b0fc44e924dd1390bb39cfcce5fa9172165472
X-Gerrit-Change-Number: 2403
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2403?usp=email>
X-Gerrit-Commit: da0b73522072c68257ac978d86e9271c126fcd37
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 16:32:15 +0000
In-Reply-To: <gerrit.1796289145000.I59b0fc44e924dd1390bb39cfcce5fa9172165472@gerrit.openvpn.net>
References: <gerrit.1796289145000.I59b0fc44e924dd1390bb39cfcce5fa9172165472@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg5MTQ1MDAwLkk1OWIwZmM0NGU5MjRkZDEzOTBiYjM5Y2ZjY2U1ZmE5MTcyMTY1NDcyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <daafa61c392d6eae59e22885db83ef2bbf1b2edc-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd8yN-000000001X4-2cDD
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socket: print the
 SOCKS control socket's local address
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
Content-Type: multipart/mixed; boundary="===============3180373428088148933=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3180373428088148933==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ES8hDZzOeOw="; charset=UTF-8

--ES8hDZzOeOw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403?usp=3Demail )

Cha=
nge subject: socket: print the SOCKS control socket's local address
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(1 c=
omment)

Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403/c=
omment/d22cf499_34d8637f?usp=3Demail :
PS1, Line 9: With SOCKS over UDP, --=
local binds the control socket to the proxy=2E
Shouldn't that be UDP over S=
OCKS?



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403=
?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:=
//gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I59b0fc44e9=
24dd1390bb39cfcce5fa9172165472
Gerrit-Change-Number: 2403
Gerrit-PatchSet: =
1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewe=
r: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: Frank Lichtenheld <=
frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Com=
ment-Date: Mon, 14 Dec 2026 16:32:15 +0000
Gerrit-HasComments: Yes
Gerrit-H=
as-Labels: No

--ES8hDZzOeOw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403?usp=3Demail"=
>View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding=
: 0;"><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2403/comment/d22cf499_34d8637f?usp=3Demail">Patch Set #1=
, Line 9:</a> <code style=3D"font-family:monospace,monospace">With SOCKS ov=
er UDP, --local binds the control socket to the proxy=2E</code></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Shouldn=
&#39;t that be UDP over SOCKS?</p></li></ul></li></ul><p>To view, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403?usp=3Demail">change=
 2403</a>=2E To unsubscribe, or for help writing mail filters, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</=
p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsco=
pe itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link it=
emprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I59b0fc44e924dd1390bb39cfcce5fa9172165472 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2403 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: Frank Lichtenheld &lt;frank@lichtenh=
eld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel =
&lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Co=
mment-Date: Mon, 14 Dec 2026 16:32:15 +0000 </div>
<div style=3D"display:no=
ne"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has=
-Labels: No </div>

</body></html>
--ES8hDZzOeOw=--


--===============3180373428088148933==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3180373428088148933==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3180373428088148933==--

