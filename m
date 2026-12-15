Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0361D606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DcwxFO19;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JLsv3eHU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cqApjN+C;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Qp+88CWa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Qa5XTETcTloiCJc6vHljE+pUNnmqRoo0JOhevhDPq24=; b=DcwxFO19z7WFai2xUBGcP2FU8I
	gF9oEzgLCbmQD6fKwBgepukhqzIIA8OG1hpx3iG5xS6F50GDOLkLL912d/iunZiALXDakgE7MlF/3
	unmhwNDMOttfZXx+r28CMcX0ZT7+uHpmkr1qZ+OqjmUHjJn1NHOXbAhzjQkPfnR+4yn0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdRbk-000000004Rc-3Dil;
	Tue, 15 Dec 2026 12:26:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdRbj-000000004RR-3Utt
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 12:26:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BNiTuHbF8Wkh5qVwhbh4bJF+GacAIc4wxrlsWOs8KC8=; b=JLsv3eHUOW3tHQzfravN8SfBO0
 ruK0JVMH+/AvQSjC6m2wtciVv9GNrDhbAn0J+i4NrGq/48vcyivFyql83yMrKXFH1afsBDmcQ67a0
 H4BPPzZpM68L15l7OgwyT+FZnt6eqOvqSEh1jJy7z/Elug3cGAl0ko+ROW3bbGzQy63o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BNiTuHbF8Wkh5qVwhbh4bJF+GacAIc4wxrlsWOs8KC8=; b=cqApjN+CWzpHvs//D3Tb1rWPdx
 z0HmxX58chOklSsGcLK1J9V9pHkwn1I5bWXqKud8lgvL8AO09KrpR3kX4NXLiLUGkhzvIYT/Z/P6Q
 HgYdygI9jnH32MvBLc2N9mStsUYGBODkliow2CV9gnezKO9ecvzCRsJ/QYBcfgKvd0qw=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdRbi-0000000078I-0Kkm for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 12:26:15 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso720976f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 04:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797337567; x=1797942367; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=BNiTuHbF8Wkh5qVwhbh4bJF+GacAIc4wxrlsWOs8KC8=;
 b=Qp+88CWacqkT3D5ZXMv2Nu/kMmep6Nq2PtSwZuZ5LNMuoOB0zXYY1mKLwDq/jEtALm
 lNvDVmxlm+9KPW2aOnWbJn1E5b8dPfN3Wwg0g+bwYHrZ6QrELNH3B3Y+/e3mo3IeJcBb
 xxkYJCV6yQuuqgumk8kxqyiFskqpeNRaWnVbRej0wY1qIM8IHE4CzZEPlHyPMsj8YUE8
 X5Pod2vPgAE8wV7m/Skq3eH4YmtGHOudOcNoYDNWPgu6FEND2KbYopXLMS4MPJ2IxJ71
 yLsWZ2ZZsKgiz15TAeQ7Dw2i1B801NsVUXZ4B+tAgYqe1d/nIWLWvspLFSYClZCkuPYv
 9b8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797337567; x=1797942367;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=BNiTuHbF8Wkh5qVwhbh4bJF+GacAIc4wxrlsWOs8KC8=;
 b=pD0xQkUHeUdZLBz9RA7vy+0wGJtIdmGOkol9hZweJGXrdvbJcJMKTF4i32625PnNHq
 U/saisLdJJZIVsCO8R9UHbAfLheaFVVDQkYG6qpWpQnQ2NSiAU1+IAEorm/w9tpgHDdG
 +piy5pjBIDZaUnjpUoE2rltk8Q5HkusHGzrnNyvBprdU/1+6npm9nDznvWH7WeGwm43N
 umq0jvz3F0lr5rvNoybhl6/81Vjgg5x2kq0RlnevQDVXxjUkD/KO0lLxXW1hgmU8Azo9
 gSbD3kNq29kvr8cTTtt3zhafE97MFoQLZedUrUSCOeqntfZ0esb4H29Y4QN8pIergCjf
 E83Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE5TveFwDusAEvtMDbO9O2Nxu0mBOlXIu3vuAoSYODAaAJGNVQASMYiWMXuNZYZOuh6RxHF3Cj5Nz5XAocu@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHLBlBix1pND6NqVPJUqKvIky9fJtTt4Y7AUVM4Blbd+IhzF+hs
 WtjVaoexgHJWsUFoJLfZ8vqyhsuFmZLgExv6u9JWN8UHrDTRCtJhXiu2+zU0Zu60f58e+f0tV6T
 /30MB6HQaMU0OSaiV6KHJeqtD3aRIscqmZ6ipzXPJPsRxyx1JduRFli+YWKQxhE6pNBLe
X-Gm-Gg: AZFdTZeOOKxInBUYnVCh7TvAZGsb/MdRpjPiEsfJpmMyvS/2Po4vUWAeVzZFJhLGTkb
 lhIl0RtM7FI6w78GWkK8libWp+CrG7m5gX92caau69bmzLRFA6L3+oFjAdubQ7Xhw4ahyPe1WYG
 kJbzOVHPVlJrMPpcvWi/pO8MMtYooOWpkD/c1xtZHI7HsuFkuHbFDjCx5eitVvL8I8RcEAqgzh9
 +lajB13Q7AXXFNBE20D6ON1NArPtWkKVyTjCZSjDit7Egz1s1U9wmEY7qE1QL90YA7KGe+lIiXd
 pJcpCIvG4L+kRe3zCrhXmO0U0x8YwaSxiPe4C/5gKWftccOe45W1F7gXyOpOg4dubh0v+IUqaIN
 /GwQohZ5Ivc+xyJE99gR1nIczoM4LY8f1R1Mjq86oKLN1WVKSFzWKeVrUjRDONVbpbU3BdeWyXy
 t/1SlBJ8FoeYU/LsggFo9m0BQ9RLtep1UH9BF0baXbHPtFsx8642QSP1QWLzbi7r9Q5nWD+lt8A
 QLWkAQsNRy0C4PbSveeF+SlRbUif4y6YQqxVXylAXpQhok1Ag/teLbWzlWoZuWa+v9D22iKBfWB
 S7EC5fmqa3bVoUWoHCG0imCOGyHG5SOLBNMrwyVfeH/uW1G5xLgSwDAwky7sH9TEkZFfQKoq0Nl
 Z6SzYHeHPAqTEd4x+4S2+SKte1KkADAL0mzdq/sh0QChlO36BTMBWvU3PEPKy7j+ItQz8x/mxXn
 VZHAWjOYtp6u72d7FcGGjtc5FxBlxzg+Pu+etBFw==
X-Received: by 2002:a5d:588b:0:b0:4d0:3569:698e with SMTP id
 ffacd0b85a97d-4e909e02160mr4229018f8f.7.1797337567277; 
 Tue, 15 Dec 2026 04:26:07 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b65sm3424521f8f.12.2026.12.15.04.26.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 04:26:06 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 12:26:05 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57
X-Gerrit-Change-Number: 2397
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2397?usp=email>
X-Gerrit-Commit: b75291f093591eb709e55d7b6e722e2eb0ea8e26
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 12:26:05 +0000
In-Reply-To: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
References: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjQwMDk4MDAwLkk1ZDU3ODFjODFmYmVhNzM4MzNhOWJkNjE5NmM1ODNmYTE4OTczYTU3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <64d1bef5b2e36e1873c50652c90dd34f4eff848e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdRbi-0000000078I-0Kkm
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ssl: don't report a
 missing string length as success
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
Content-Type: multipart/mixed; boundary="===============1334957628162252416=="
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1334957628162252416==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="8ynpYx4t6UI="; charset=UTF-8

--8ynpYx4t6UI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=3Demail )

Cha=
nge subject: ssl: don't report a missing string length as success
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Rev=
iew+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
G=
errit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5d5781c81fb=
ea73833a9bd6196c583fa18973a57
Gerrit-Change-Number: 2397
Gerrit-PatchSet: 2=

Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenh=
eld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailb=
ox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Comment-Date: Tue, 15 Dec 2026 12:26:05 +0000
Gerrit-HasComments: No
Gerr=
it-Has-Labels: Yes

--8ynpYx4t6UI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=3Dem=
ail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?=
usp=3Demail">change 2397</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2397?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57 </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2397 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-O=
wner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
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
"display:none"> Gerrit-Comment-Date: Tue, 15 Dec 2026 12:26:05 +0000 </div>=

<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--8ynpYx4t6UI=--


--===============1334957628162252416==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1334957628162252416==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1334957628162252416==--

