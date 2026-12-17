Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AA0606A683
	for <openvpn-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kGQkGT37;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=a32eeKeg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=az3kYJhJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bWj0rmR/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K+dSq2DWGe54CXd6W0mQMU8WFYFE3CtNCGCzFmeYgxc=; b=kGQkGT37oEiecwB9MtwYVJ0B0u
	HbgYxU4G4GPIJgRS44pCvT13wB0o9BM5Ub74JSpFTZBNKPiEkQo7TRf8rWNG5RF97VRpAoomi+Jfa
	LQyi+5O05mK1DQ2/IcUOtewT8GKxfAcjyd9SqGyQh7ici/HJ/LQOSjjnLqaHkxPlMLAs=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeFPO-000000003w5-39s7;
	Thu, 17 Dec 2026 17:36:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeFPM-000000003vq-3OKM
 for openvpn-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 17:36:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ex8WNlXPnYQ9q+WKdqoMTgDj3IVf3jt42C5j8uPoU5Q=; b=a32eeKegJBC/x+7wPFeVWM8BKR
 B05akFxC0bK3P91z36Vd3eI6y2reTi/fJCUm+s9rVlC/SjRuD8SgpcOXHIWM2O9MWc4t9mVV5ZWt7
 vCka7h/ghePUHGc39YFYsuBEowzr1IDWExmoKjDabGsMzWNAMVuVjF4izPpyY19G5pm8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ex8WNlXPnYQ9q+WKdqoMTgDj3IVf3jt42C5j8uPoU5Q=; b=az3kYJhJpsGXbC2bJJ5U3Lj5NB
 s9ncz9rgPpiYl+/37KY8ZckgsTCgggCTfxAUtfc5BmOt9tA0QWdqURadKrsneQCOkYrN9hs4pk1n+
 7mTH/ByDLv7SjMyN59m6cdZMyXDHjCPqgRWf8JqwEsRRPnd+cTdetHckJJaH7jgI+L/Y=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeFPJ-000000007vy-3SQs for openvpn-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 17:36:48 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so683966f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 09:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797528999; x=1798133799; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ex8WNlXPnYQ9q+WKdqoMTgDj3IVf3jt42C5j8uPoU5Q=;
 b=bWj0rmR/l3L/CEdjCT7aHzCq6Nf6jneKauBTHzmsJX+GEd72z2yJfxiyd1ZPoATpIb
 e4BAU75z1UfHGYPCpUlr1fD7GiRtjdWSVRB6CrzESS8Kah/gGtYT39iNk53koYJk87Sa
 pafuUayvtcRVOkXlXLCNEUpIZohTVXmyWNx6LOgwnolqzEMdMZpCMT2YwkF3wvMjqvku
 eJr60FEn+NL682ywutRcO8I+p3s7SIiuwG7H+4upi+6T2rqpPI9m9k6vKoZ/n26pyyww
 ZzK2pgChFhO41KK75khQcEcM2+35CquJNeBB45Cfbq+iTVI7wSk/FPtYTugGTdiHNAzM
 2B8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797528999; x=1798133799;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ex8WNlXPnYQ9q+WKdqoMTgDj3IVf3jt42C5j8uPoU5Q=;
 b=UXyBAaGxnBk/rBEnkjRDDz7gzGhrKnn95wffRooueQi5jlWdD6DFDRLChAErnlgchl
 dT1TpF0e4EiG4eFS3oPgdVWbKbdQbzb2WMHryEpeCb3Y4x9dgpVdZfUi9FmCKJjzWLUi
 ih7NPoQC+GTUaE/tarJmx7J8OroSaMbSD+e9+dD9+W2eaYUZ5Nndo8USOxTIiU6Y51qb
 r/b8N2Z/9P0YgM9XIwiD6Kw3KhZFNDMRjZpFo57UvEk1gtjeTuqJ/yc/CMqgfB1CmWOv
 oCB8OHmOQsTFGNK3ZCDt+mmUQZa5OvNvojuHe3ORwCI/o23voQ7x6MwCFonajY+Kywrz
 3GKw==
X-Forwarded-Encrypted: i=1;
 AL+hErFeB0a0TulvMya3qQmDj+koA0Q9qMfz82dB6Byb+e2zp7S70P0CO7xOwY521OZOOdlfcn1DMcOfmMqOKW+J@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEG3tc1BZpfRYfUEUA0h9D2lj8Xjxgknq9QWhvri3HjrUaTBwLq
 uALcYQstp92gMioJase2msvJF7Bp3O/H/K8LmkrmRi7FsMHiYS2DVx3TGw64D1i8Ia+3iEYRlF0
 khvxgNli3iZ6gOMloaqf2yhtoVa21iOa52B1C6A65WdTRu44eG54Sbqe94Oenql4BREKhFV9RoK
 7Yr+ZjEA==
X-Gm-Gg: AZFdTZcqUBMuEZ5+BwdNFa6oiGTn8MUnwjf0sUzFNXtFFwV7UuAZ9SybR3cxTYh/Vc1
 P75PfaQuUIljCWR37Khz/VfszAduEiO+SeFEHceUc3I4C8uaYVhy/a1+1Tr3c4oZSwqZBmW/NXO
 eXal6Fn8ox/LZfkvzyLaHLpq14sqWDWLhfRT/6aD42y8F80lQBbtr1FLXA+5rHoWjaFl5Og9p/f
 dXVMu/2tVxYdN9OtNc7IXZmvmuZVUZeFmPVQAdBJGv7HBm9OCpMg33WlLOfoknULA9blN1WWb55
 U8H3BCrCKaDej7dxQJ7T7/DwNx+cyjHEspQBzK5fDAuhw1nqFaFNpQWz0Yrbqnwna+46mWO9+WZ
 GbFewQ+6NJ+J2QtytxV0xhFEJLeN+9PT6NyFXdccXdPMczfc1Ve9b8bdhxKmX8udYCuLifBMusT
 kQ7tXwjiR/sADw2Qtqdsl7YExPhBL5k59BjQojq7AoZen8LTcAhWlvZcDnnCHMoJMkC6paNJcj5
 TXzrg7UYNQ7fHOjXuBm04mtDt8bhxQnDv6CZLftdOyxtoC0rR7hrcmOcMG9cAgJQEzpe7RolWSW
 7CPoS0R2W/+fFZXt9Y/RYJ00TDDhLBrF7q25+Cx6PL4015Nb6hzcJ2s41RKmKCpFIS4/DnofPN6
 tzkXCctjt0yp00fjNHfYfTyYkZ/P3VIqLfe6BizXF/elRjZdCdrC1zvX7n6vR1wHIrDNJW1E6Z9
 JXdGcoORz4mtI8aV6GvzCqcBRaspEoqT5EyhiVNQ==
X-Received: by 2002:a05:6000:1445:b0:498:bc2a:8f31 with SMTP id
 ffacd0b85a97d-4ec1e7ff0c8mr4699696f8f.19.1797528999006; 
 Thu, 17 Dec 2026 09:36:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec0681b1f9sm6165411f8f.55.2026.12.17.09.36.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 09:36:38 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 17 Dec 2026 17:36:37 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Iae8ccf312b6817cc883f7d2f99838679a610058e
X-Gerrit-Change-Number: 2443
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2443?usp=email>
X-Gerrit-Commit: 82b40fb7067deb8681b54478d05cad646d6a6c2c
X-Gerrit-Comment-Date: Thu, 17 Dec 2026 17:36:37 +0000
In-Reply-To: <gerrit.1797442439000.Iae8ccf312b6817cc883f7d2f99838679a610058e@gerrit.openvpn.net>
References: <gerrit.1797442439000.Iae8ccf312b6817cc883f7d2f99838679a610058e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NDQyNDM5MDAwLklhZThjY2YzMTJiNjgxN2NjODgzZjdkMmY5OTgzODY3OWE2MTAwNThlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5e7ad3aea97ead17cdf64980ac51894603a284a1-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xeFPJ-000000007vy-3SQs
Subject: [Openvpn-devel] [L] Change in openvpn[master]: proxy: use the
 strongest auth scheme the proxy offers
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Aravind O R \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0965701998512271301=="
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0965701998512271301==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="cSxB1CmjX0A="; charset=UTF-8

--cSxB1CmjX0A=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Aravind O R has posted comments on this change by Aravind O R=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2443?usp=3Demail )

Change subject: prox=
y: use the strongest auth scheme the proxy offers
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

Hi Arne,

thanks for t=
aking a look, and sorry for the noise=2E You are right: this
patch is AI-as=
sisted (as the Assisted-by trailer says), and I should have
brought it into=
 OpenVPN's style before sending it=2E

I have a reworked version ready: C99=
 declarations at first use, the tests
moved into test_misc (like test_sched=
ule=2Ec) instead of a new test binary,
fewer helpers, and about a third sma=
ller=2E It is still AI-assisted=2E

Would you like me to push that as a new=
 patch set? If you would rather
not review AI-assisted changes in this area=
, I understand, and I will
abandon the change=2E

Thanks,
Aravind


-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2443?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iae8ccf312b6817cc883f7d2f99=
838679a610058e
Gerrit-Change-Number: 2443
Gerrit-PatchSet: 1
Gerrit-Owner: =
Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>
Gerrit-Comment-Date: Thu, 17 Dec 2026 17:36:37 +0000
Gerrit-Has=
Comments: No
Gerrit-Has-Labels: No

--cSxB1CmjX0A=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Aravind O R has p=
osted comments on this change by Aravind O R=2E</p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Hi Arne,</p><p class=3D=
"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">thanks for=
 taking a look, and sorry for the noise=2E You are right: this<br>patch is =
AI-assisted (as the Assisted-by trailer says), and I should have<br>brought=
 it into OpenVPN&#39;s style before sending it=2E</p><p class=3D"blocks" st=
yle=3D"white-space: pre-wrap; word-wrap: break-word;">I have a reworked ver=
sion ready: C99 declarations at first use, the tests<br>moved into test_mis=
c (like test_schedule=2Ec) instead of a new test binary,<br>fewer helpers, =
and about a third smaller=2E It is still AI-assisted=2E</p><p class=3D"bloc=
ks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Would you like =
me to push that as a new patch set? If you would rather<br>not review AI-as=
sisted changes in this area, I understand, and I will<br>abandon the change=
=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break=
-word;">Thanks,<br>Aravind</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2443?usp=3Demail">View Change</a></p><ul style=3D"list-style: n=
one; padding: 0;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2443?usp=3Demail">change 2443</a>=2E To unsubscribe, or=
 for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2443?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: Iae8ccf312b6817cc883f7d2f99=
838679a610058e </div>
<div style=3D"display:none"> Gerrit-Change-Number: 24=
43 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Comment-Date: Thu, 17 Dec 2026 17:36:37 +0000 <=
/div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></html>
--cSxB1CmjX0A=--


--===============0965701998512271301==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0965701998512271301==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0965701998512271301==--

