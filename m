Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0396B606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MQH4k+44;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XWbya93r;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jvMKF/kU;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GSNMpEhZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3BW+puI8hMu5vY5Vcmx87Jb2vVDZNmjvzYTmL3Bu7LE=; b=MQH4k+446y4ai+/NkzmDx5c1/s
	e+7I/lX9SHtH/SNCZBCSsL6Jqa+xWZXd2O5RO/4ronpMpZDMqxIOGx4B3yLnOpsjRnxDc7zlgtTbd
	uQgC8CGtM/uIYd/O3I41iu+uBzwB8KOnsZAGw8QFgFO7ILm23zDA7XLBk4qTMWRCLMdM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZU2b-000000000w5-0fxy;
	Fri, 04 Dec 2026 14:13:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZU2P-000000000vr-07GC
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:13:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Szu4jNuVZXr03slPUCVFFycP7xc8OmhQfhyRmatGnzc=; b=XWbya93ryTNgQeHle+S8PxsLm5
 5HZoGbkikAWT8AYisNQwetCNs/k/CvOvqwlNK2Wst2g7k727vd3JPJ0ah1TTzLFw6ltvh1EYq9Mbw
 oeJbT8gamG4u8J5aJ2b2yKlUND5XrfeQK6+krGCNi1WTJzibbgypyp30OI1/bpJUngEo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Szu4jNuVZXr03slPUCVFFycP7xc8OmhQfhyRmatGnzc=; b=jvMKF/kUvad/eUSgHnil0HzTtp
 88WA+d83Id/33i5fJEEJuLycgvNEy3xumwttHNx68R75fN5x1WMN4IL63Tf3S+VvFclkULPbLILRC
 EK6gpwT4ReN4AcjYWQVecqlaIBHpojZdIcrGfm7NcUKvtUS12bPMT+eCWY18GNOXSWcA=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZU2M-000000003Eg-0Icp for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:13:24 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so7868775e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 06:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796393595; x=1796998395; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Szu4jNuVZXr03slPUCVFFycP7xc8OmhQfhyRmatGnzc=;
 b=GSNMpEhZ+YUfQIhORSyyNOJzQeGPtUlzY0G4GL5QWz0M0QtIovRUE1tL/YNVxO8/lL
 2LQuSxdwif2FmPbu8E9j8JvxQHbcomEB7YYhscWNs4kZ5/wXUF1Sj1LnxwmyKS13y6pI
 ROIOWsC1ITRSkz3XFnupEPTdSTHEe+/wAtWd4wR+56o6F4P92Ma5JNgYTrJ1FABbyXCK
 ateuOK1uJDfMSySV3w8MuB7Md8km2nztbz6vHX2Z9neQ0l0dKahksM56QyODM0IT38sg
 holX0olRV3x+aPeUiwTyjsCv5FHVI+UDLewNMRZzaLrmZXcJVha8+JBNWjQksxUXJE9D
 E1Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796393595; x=1796998395;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Szu4jNuVZXr03slPUCVFFycP7xc8OmhQfhyRmatGnzc=;
 b=qKmcEPtxBnEplDwHLz5zi7X7c36Uf2nf7e6YUTxYtoqeDzA+r4WEZ92hSkIpH5bDQh
 0g5iATTKKJjSP0iGV+rCmZ26y6MFSClOnTEsmx9bMY2f7jVjP8qqgHRZPTmKMsmLj0zK
 CVu1fn9+ImWhVdPSTswGDxXl6Ft4MKHxh/o2bfwwbEWCZTd/I7Va9pxWCju4RSAgklmv
 CbtmSbPE6yrQITMZZK9Zqkir2tTPBT2ICTsO4Yqlvf2Kyz0gf/KhK8z3mvHINjKVtMd/
 s1Q4Oe6fdXbO2dFHYIUpfSmTuKsNY1KULmRRrLM8rWnXdqpmm5E8Cc0NLJskP4MBngCj
 rkQw==
X-Forwarded-Encrypted: i=1;
 AL+hErEb4aOu7zSwuyali3FLabJ2+T6cDigcS3Vc9kaxcLkZKORsGm+bGC8CrH9AvEGpj+dllfZcYqZ1WKSc+wNi@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9TKtRKvV8aDMexTDio4DjS59OAY+hfeY3qAeZ2bqoM/AvDGBSS
 RfyghvVMNveu8G8ubYKHgjolwOWVwI001BQRfVbbnF3BatDC/wsJoBJzqNYaEmFGMKbQnwaSuU2
 Yl/whKtvUSW/eBMepN6Rh5tAHJDDsHa6I+J+ALlY2moj5i1Jwj7ol7CxfVLXEliQwo3K92n1RBh
 5ePcPCtQ==
X-Gm-Gg: AZFdTZd8IUUz0HvOFBtqHYvopMsvprqA8MWr+WZHgPIJ5ScXtdaYalHeES0ztWJ6/SB
 AFN04ctayCFtgF25k5jbT+tnpY5f1AseFCS4gusZZCZhxcB5A+++CgyPfLbNmZizi5QA6fUZnh/
 xgVcnPJvUdj9XcndtDT1cCSIDdfuOTxgcoHHs3LN5u4COxQRyZYcrTghIp4Fhl6rwBKLWwQsd+R
 zSos3YtzojYiXf+M6uqhJ9ZsHIRbux8XEYScCq9rZnqRp9WBvl3xEwxVdQvkUSNAy0kKVEcGzpj
 3B/mQqoIqL3j0fdYATHJoeed1zeZIHrMwzxmg4aqBVpO/6N2rTZed/clCjKNvZpu8yUecxcsodk
 dKqGOFemkctYXJ8+rRBEKysqk3BYr1AEr96gY0NVBNT3LgS7rB5YoifnHpxnWzV59lh8xiQ2EBJ
 wvcTWaFa6lhZLeg9Lj0c7MoP1ni8Kb7IKowcQW2CTVwHKcnW/LUUN5BulRgSMnZARz37btXgrWD
 XjKb6XTZlvuWOQIQBIE8P5eqftdUHNIt/qPsgrWcTqhdEib0anoveN7GqyaZVHY2fsoyiB/jQsx
 eQqL26ZjX+BdHsS1fYMpYkb52GZvtfCnlRZYfX+IVgW69HCZXIHUQ28bJAxZ3QUJmt9S8RfwdP0
 MBrhjdTWikkI/kW6Wu6gOARZgVQ+LybaOx88B00tUp+LemorvdPJZfn+2soRIdGpQeZzsWyInM6
 EkVVrG15YYIRWfxw==
X-Received: by 2002:a05:600c:3b04:b0:4bb:d968:7cd6 with SMTP id
 5b1f17b1804b1-4bbeb8bc0cfmr43114785e9.8.1796393595308; 
 Fri, 04 Dec 2026 06:13:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174d08d42sm5094703f8f.55.2026.12.04.06.13.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:13:14 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 14:13:13 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I565d5c69e4082c8fb678597313708349a0abb7f6
X-Gerrit-Change-Number: 2396
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2396?usp=email>
X-Gerrit-Commit: e6cdc98838ea2ffa9f2b98dfce58f0d5920b64c5
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 14:13:13 +0000
In-Reply-To: <gerrit.1796235286000.I565d5c69e4082c8fb678597313708349a0abb7f6@gerrit.openvpn.net>
References: <gerrit.1796235286000.I565d5c69e4082c8fb678597313708349a0abb7f6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjM1Mjg2MDAwLkk1NjVkNWM2OWU0MDgyYzhmYjY3ODU5NzMxMzcwODM0OWEwYWJiN2Y2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cf7d0126b9a09914d550578c662dd41be29de1a1-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZU2M-000000003Eg-0Icp
Subject: [Openvpn-devel] [XS] Change in openvpn[release/2.6]: Backport
 extra_certs_file bugfix + MS bool workaround to 2.6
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
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8369101430340340965=="
X-Spam-Status: No, score=-1.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8369101430340340965==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="fyhwi2yy9Ds="; charset=UTF-8

--fyhwi2yy9Ds=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, R=C4=83zv=
an Cojocaru=2E

Frank Lichtenheld has posted comments on this change by Ger=
t Doering=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3Demail =
)

Change subject: Backport extra_certs_file bugfix + MS bool workaround to=
 2=2E6
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Pat=
ch Set 2: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2396?usp=3Demail
To unsubscribe, or for help writing mail filt=
ers, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mess=
ageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E6
Gerri=
t-Change-Id: I565d5c69e4082c8fb678597313708349a0abb7f6
Gerrit-Change-Number=
: 2396
Gerrit-PatchSet: 2
Gerrit-Owner: Gert Doering <gert@greenie=2Emuc=2E=
de>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Revie=
wer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zv=
an Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel=
@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc=
@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Da=
te: Fri, 04 Dec 2026 14:13:13 +0000
Gerrit-HasComments: No
Gerrit-Has-Label=
s: Yes

--fyhwi2yy9Ds=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru=2E <=
/p>
<p>Frank Lichtenheld has posted comments on this change by Gert Doering=
=2E</p><p>Patch set 2:<span style=3D"border-radius: 3px; display: inline-bl=
ock; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2=
</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2396?us=
p=3Demail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"><=
/ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2396?usp=3Demail">change 2396</a>=2E To unsubscribe, or for help writing m=
ail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2396?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: release/2=2E6 </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I565d5c69e4082c8fb678597313708349a0abb=
7f6 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2396 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Fran=
k Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-de=
vel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerri=
t-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert =
Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none">=
 Gerrit-Comment-Date: Fri, 04 Dec 2026 14:13:13 +0000 </div>
<div style=3D"=
display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> G=
errit-Has-Labels: Yes </div>

</body></html>
--fyhwi2yy9Ds=--


--===============8369101430340340965==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8369101430340340965==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8369101430340340965==--

