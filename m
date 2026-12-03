Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A6D606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OtvADd3a;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SVplMLmW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YQujxR3p;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZQVeGH6T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f1QaQQcxmhoEaxGix2FcXesKTUEMceAG+BEtt9g6GOk=; b=OtvADd3aGLrHMPDBwA7H8AxRI2
	jIFm3q9i9mXxp02bcddraAqlCfzeWzsqgKWKsQf6V6FHuK4DwG1VbkJQMnnyE0mlnlZyOjqwqZmQY
	E8UaboJVTmAGaq5pHmojZYxFxTjN4gcSuPPRcuViMQORn95VqpiHjps0HAHYbppJs4Z0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ9Aj-000000007Sv-2GBV;
	Thu, 03 Dec 2026 15:56:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ9Ai-000000007Sj-0RLc
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 15:56:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Z+D31/To7A86mDAspZAqG8pxPSOaKJqgVW48WtSSI+s=; b=SVplMLmW9ytzNSJC2ajyvu2QdM
 6UKsCePlqNY2Ik3B6n6Ea4P57+8xrzkdLcbdifDkynxw5FrHFyCg5COCvSNvwD62GF0UflXVU6PqW
 EvEjPe9MojpYK2T94BUO+tRmlirZHBY1ruFeW0HABox6qMhF4pS3SezhGvExpR4Okg9Q=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Z+D31/To7A86mDAspZAqG8pxPSOaKJqgVW48WtSSI+s=; b=YQujxR3pihEWmr5b5si0nov6Zf
 57H4MF6BV1nQhTyBWyDnqOJtAAvuNwRzo7m8Bt+1TBXgxl5aXZViHLXb3snKoW9114QzAo4ih0ZBM
 aeDtXRnEAudoWSMMW4726fOe8ypyHpxg/CmdIgE/Rtj8zy/hQWkkLxuOaPjLRsFLEFlo=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ9AZ-000000005Zo-1G12 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 15:56:28 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo808311f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 07:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796313381; x=1796918181; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Z+D31/To7A86mDAspZAqG8pxPSOaKJqgVW48WtSSI+s=;
 b=ZQVeGH6Timli8Tqc1E4iadmzCfVGazi7EhiIyZ81BTg+XlRnjWZkZkmRVD9m4eoEcu
 0w8XNFBMPfKYsD3JiwvWqe6paYr3cXATwVrN1PB6OR6fPQpVYX0XqZ94ePvUzv9mf+UT
 40UoxUzZvBnV5QLLzE0LBOfHG4eVdKqKbtFx7wjsofilC84tV5t4XKLk747wQbD8fw8c
 7rkPepm0xd8KpY3Y9NqM4jPcxirvDcD8h+JqqeQVd9kpNhnf+48uXKyKhFwzQNPzHAP2
 rYqZDNigyuRK6yOONtsBGGayAyS0IQ/oBYeUO3dzjcM4761Rlyi4JTX7taPOyt4bMFxE
 XlFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313381; x=1796918181;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Z+D31/To7A86mDAspZAqG8pxPSOaKJqgVW48WtSSI+s=;
 b=lEe+Cw6KVihXHJurrU2hyDiGnVbjkSPVwdZ4Kp9n6y7eHN49nDXaf1BVcvxqwZIPeN
 3Xx24S3ruhwlmbtEJFQtVfdSeRHiapMxzjuYjPdnL/jtP6aGahVMAl0Bgt5EMECc5HNf
 mXNVtTrEASeVu1sT/S6aRDholuoKcXHtKJ2+3dmoYwRMynfGboP2QAIKbG6CmfOKrH3b
 9W36Ea/H7nMYPjdfPiY/X3zjsjJfnPCzPYv8BFkvTvGwKtd78pJQTQI7ZMMkUKU4g9PA
 qg033iaNGM/tCfVbhMX6zh6yOiZ7Qr+um7KzOGZwxL7XrcQscVvMEWBMKzmR78WHzCCF
 5XlQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEqCzYrQdcn0LCOk79IdH9W/Y7mzwF8zl+gVTzUTp6BRh1HC39Abh6W33EP7FaWwAZvMgmql3geQUxwM9Kz@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/wIbZQHGzjDxBwqp+5fmfx5kW8sGLk56k5H4oYC9bcEJ2rCW3V
 +VXLmK2OFodG+tO8iTwlqgPRJZK650rNH03ehrvfYdj7Xzp6EQhY1wOcQNR1UEzZbynPRHTv9D9
 QXfTIaSjOI9XsOkME2KxSVQm3b6gLFdVeX92I2jSHwISMSQEa+UbACCza1LaXBKahJ+bPl6BMIW
 Np1WQp3w==
X-Gm-Gg: AZFdTZec0RTRr9n1Pzomk0TjvFIJJ2RQuz1U3aMaSFTH06/KiCe8kT+6lbenM8Evqga
 +9xV7SskD8TyVQu/kdTFs0MEQBHu0KPoaOm2lvOCDSTk4IOc+k7RwVdfIKvWvAAVjKdK4DXuJiY
 wTQqUwh6fIkIYt7ucCixbl3z72J1zCK7fm3jzTd59eZu9QElPKCae4tc1aiWbwTNCuCz3fDIClT
 Q+98CWDNQw1084MOK1B9rEKLgQmvK8K7kJWsly8y4HGCAVkBrO11seeyFDMZ9fxWzpjsLc9raSa
 kUWKeskqBclPdw2KAcKExqmfBYkrhJ9xkGRC1jVxlyEdgLH/3xwYZa63XZsu6B4iA8whPJ0Wo18
 EMXW+WCqiOr8SsmZbR4Aax+Np7dqPTQHtPkCzdQQpjbKUAWdXU9jXHEhhqt8/ar4VM9bPM25i+P
 XhurAceuFvYtl4fCT+2hKBCj4y4urBaT4RwAnV5gNk0ky6exB+ixWgBFSdQ5JxomkxXfv0sEyaj
 U7XrnqsPNCB0PHMZRraQ9NuAHXgToA5M3fjn1SL/hSikVopiVPMyJcgULT1qB9vyE7b6voWqmNc
 GCmOr0UCfLOMwrycRrdk8W6asb5h4DLw79NkcBRtdNmw3/plSA2l/3I4pLkkh4+fKm8TOfEVXIu
 wwUhbGmRLJRkx2BMB4kVJWdlIx5gBLkEJi8n8ci3hmpbBGB8xK7Z9eZ+ujtMetb+vtkxjiZtJwQ
 q+L3t4SIN/uUlEwnHCVI0nzI8KKwnmlvojHJ8=
X-Received: by 2002:a05:6000:38f:b0:4a4:da59:aa60 with SMTP id
 ffacd0b85a97d-4cf44234366mr5390714f8f.3.1796313380482; 
 Thu, 03 Dec 2026 07:56:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm85074440f8f.10.2026.12.03.07.56.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:56:20 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 15:56:18 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 5b126b617b64c26855991197fb702340b2794c72
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 15:56:18 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9bc13533d5890f880f11b6fc01f3d141ffc4c8b7-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ9AZ-000000005Zo-1G12
Subject: [Openvpn-devel] [M] Change in openvpn[master]: configure: add
 compiler and linker hardening flags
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
Reply-To: frank@lichtenheld.com, aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1677492009477385512=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1677492009477385512==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="NQ70flYjPP0="; charset=UTF-8

--NQ70flYjPP0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe=2E

Frank L=
ichtenheld has posted comments on this change by Aravind O R=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail )

Change subject: confi=
gure: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 4: Code-Review-1

(1 comment)=


File configure=2Eac:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213/com=
ment/d0bbae93_e3f947e3?usp=3Demail :
PS4, Line 1295: # (ac_c_werror_flag, a=
s AC_LANG_WERROR sets it), so if the user's flags
Does this `ac_c_werror_fl=
ag` mention still make sense here? It does not seem to *do* anything, does =
it?
Related: Is all the code below that references it just dead or is there=
 any use to it?



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2213?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
Gerrit-Change-Number: 2213
Gerrit-=
PatchSet: 4
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichte=
nheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lis=
ts=2Esourceforge=2Enet>
Gerrit-Attention: Aravind O R <aravindor@gmail=2Eco=
m>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comme=
nt-Date: Thu, 03 Dec 2026 15:56:18 +0000
Gerrit-HasComments: Yes
Gerrit-Has=
-Labels: Yes

--NQ70flYjPP0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe=2E </p>
<p>Frank Lichtenhel=
d has posted comments on this change by Aravind O R=2E</p><p>Patch set 4:<s=
pan style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padd=
ing: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">View Change</=
a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li styl=
e=3D"margin: 0; padding: 0;"><p>File configure=2Eac:</p><ul style=3D"list-s=
tyle: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p s=
tyle=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2213/comment/d0bbae93_e3f947e3?usp=3Demail">Patch Set #4, Line 1295=
:</a> <code style=3D"font-family:monospace,monospace"># (ac_c_werror_flag, =
as AC_LANG_WERROR sets it), so if the user&#39;s flags</code></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Does th=
is `ac_c_werror_flag` mention still make sense here? It does not seem to *d=
o* anything, does it?<br>Related: Is all the code below that references it =
just dead or is there any use to it?</p></li></ul></li></ul><p>To view, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">=
change 2213</a>=2E To unsubscribe, or for help writing mail filters, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a=
>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div i=
temscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><l=
ink itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/221=
3?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></di=
v>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div st=
yle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:=
none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2 </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Number: 2213 </div>
<div style=3D"display:none"> G=
errit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Aravind=
 O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenh=
eld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel =
&lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Dat=
e: Thu, 03 Dec 2026 15:56:18 +0000 </div>
<div style=3D"display:none"> Gerr=
it-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: =
Yes </div>

</body></html>
--NQ70flYjPP0=--


--===============1677492009477385512==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1677492009477385512==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1677492009477385512==--

