Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F32606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 14:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=X8fFz59P;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VdGfKjft;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=e3/E18Gc;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NxrOv5cE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+oC7AeeP2Y4Bp7xz6V3JF07H+m3EHFRjNx/P951Ewes=; b=X8fFz59PY3VRsZsHpqOr6hPTNy
	46VcxP+zCXjPR8XLFlE190cSpro+24uEXorWZAxx1tYERznIN3uj0Il+7PNwkjOHT8GIyhqnzw3rn
	OkQ23jk7VlRMC8f5FsYB8IrGD0s0pkYpZzJ8wr+GTTZiWDmeSxueUqH0rE6hPWKy31O0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgMwF-000000002GY-2ZxC;
	Wed, 23 Dec 2026 14:03:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgMwE-000000002GS-0G1w
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 14:03:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0S0i242RzMC7xpW7mCoXsThQ/9wsVZhqTKgsPEix4x4=; b=VdGfKjft52XvoYEAXwmFWC0RXv
 KgWbnsVh1+nPrXC/Q3KukMczxIKmB0mENhwYbwHmnwvKf01n1+tPn6hkBYFsLEmgT9CFZK7BQWwzx
 tha/YKFSBZ32QBDyEQfFDiu6V7ZEr3ohKJaJRfkcO95xwydzICThkkUssUppnRF3pTYI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0S0i242RzMC7xpW7mCoXsThQ/9wsVZhqTKgsPEix4x4=; b=e3/E18Gc4esH+KTht5QCXCULUs
 Ve7/jnUKS/peuUsI2qlXPdoWQexzVejKgzB6PceFT7/e7TV+AyvHD7Z4mGu2M9S45POrfNBcHOk0Y
 OktN8Edy4988iZGHFYD7bmJKxoS5B5Ou9pHNxakH9CvmYNZVkuy1Kre5ziG3Czyqn8eM=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgMwC-000000005z0-2hoO for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 14:03:29 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so11493295e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 06:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798034602; x=1798639402; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0S0i242RzMC7xpW7mCoXsThQ/9wsVZhqTKgsPEix4x4=;
 b=NxrOv5cEskB/g50zb6ghNEidStwiuFKntngBlnR3B7M6qKAQnZQEsPzqWK0NycV36x
 qNkPv3GhY18DCRIEDWRMLuO0TcL1MYPhNmsOMIjq05Wvzi2cMjjwWZGkYiJomkKE00VZ
 yRovNABS0mCVPQhRbcmo+Ml8JO9y3wSN7VA28C36u7opg03qpV59qHBn4FJRhgHyvkYP
 f0KT7iConZy8VT2F9Re79rXJi2p7RyGeOC9CFjIVq9lnl+gTufYj9CnRbTlMPVaZRC4j
 2KrioN7vGDgwZKKEWM+LCl3BlqZcISCBsBUnHQwEoDSFq/bADs3igsSdlkrx7dpaSacz
 3CLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798034602; x=1798639402;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=0S0i242RzMC7xpW7mCoXsThQ/9wsVZhqTKgsPEix4x4=;
 b=DJwahVGsDsByZyHgGsttLQyMTZpFkwH59LiHvFwtqaiATmZP0EDsR8mZZAmDrNDNoT
 MvJh6NrPiKnT/Bj3yKUmdVq6jZ1UFalKukqcrImO0g7Lj/fYHb7UGwgYVnRhlvUScBrc
 NsSAYoy0U1nkJvN8Lxcy9bUQ2iUaHyLWeg66xWSnL3kB3vsQD8NSPfWJlR8/N7s9qLZ4
 LQe4x8EMsda5Z7KP8E5IoPxR5ZT+WlqjpgF4y7go/yKaBrieKeAge/4BjNm7Oxes2Xpq
 BwdrQVocLwFRp1ZLFTHT+MmnlWJQ6sTz0m1TZCA3CAd/i9jRoPDRQ1Fyz0tIarebcW6H
 kcMg==
X-Gm-Message-State: AB4q+uGfjjD4ZuAROaomOiqamphufeKfSnLDfZmKE1yBTAfEqfoMTHsl
 ZkVLNKEbDxtQEYUxyItj+kgbXMv3Q7C/HV2exXkZ/I6adF40vKi5/Cv5L+PDRbslG/1SvYTbD7K
 JfypuHq37oR0jXyxK4tKUSrrIWqqY3jUwt5DcmFKOMKXYw1VYVMC/4qhbhB98KbsSqG7LUXvVYE
 PuYCacCw==
X-Gm-Gg: AZFdTZflD2W2xGSeY3WdFpMzpWv+8UrJgOkRAW12szIdThHxf3GakUxTFy2J1EJE0Gm
 iRRwT8waSlU/boJctTGXH7hbgOrY1HbSGoM4ST8WhojLz1/TAWFred8epEFbkn51rcWfnmJQkcl
 UB6Gk/X5hxbmwfJHVUE5D16xoTka9sJtHRw5MGemlkoOAzWD2IxU19/rLldt/KwZ5U/dvPKRg6d
 BbmA3v23kyw0rsLNy9ab2+1ODJBA3xDGrLVhqEPZl3AA4VfzZtv/xT4mFWAStAtZ2FVWzKWbs9N
 M+t9xDfoP0NneHH7MSJrGrqVIedqeoyN1AB1OYP4ymHKWaX+MYNQIc2l+DILVT+pcILMYeliQIr
 WlDDaKmBEvqOItBVCObCHNnJ0/av2z7Er4wGFh9tmbuckcA2BF53D9OvaD/g3HsIxGX0olMXf5c
 zuk1Mb7EvQ1YUtFtAi8+d7L6mTD1ZjHIHoptGCtG2Gj0Nk9yYpuvJuS7/tpq172+eU2VQMm+R0y
 oadQwquxNlP/J2qnijr+//x87VlHHWoXBRm7R75VYR+Vj3RRfbUGJkPunmfuuvynH7lvpbUTxnt
 gvgYrhUMal0+9dBhSMRsQ39piJrG7PhjxNhFJ6KXit3rdb83ztWzcrnNuvMMHQa4r/lM+ELMd/4
 z6SlAS80tNwRmjrjJ0WZRZc/miSsa5FC/pIFVJrk7TSPaktf788QNdTgKSDs9mPph3M2h/0q6Gz
 QGD0T0gEPALVdgOr/+XIgYch5BOn0vtFpGAbCIZ9UnTr9gJq180YplE/mEb55N
X-Received: by 2002:a05:600c:c4a7:b0:4bd:b54d:318e with SMTP id
 5b1f17b1804b1-4bdcf8d71c0mr105453385e9.21.1798034601798; 
 Wed, 23 Dec 2026 06:03:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13c5eb94asm6398729f8f.43.2026.12.23.06.03.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:03:21 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 14:03:20 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
X-Gerrit-Change-Number: 2472
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2472?usp=email>
X-Gerrit-Commit: 3e2d494dfce3f7b6080a9ad0f1ab99495a787488
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 14:03:20 +0000
In-Reply-To: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
References: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDM0MjEwMDAwLkkzZDY2ODI0NmM5MDhkM2ZhYzY0NWRhM2JhM2E2OWQ1YzYxMmExZWE0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fab42a29d3477ca04bd45aadf7d7a3304e00bd6f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgMwC-000000005z0-2hoO
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Fix argv_printf
 parameters to correctly use unisgned for netbits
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
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4209801649914780751=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4209801649914780751==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2IE0XqXYdcs="; charset=UTF-8

--2IE0XqXYdcs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

R=C4=83zvan Cojocaru=
 has posted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2472?usp=3Demail )

Change subject: Fix argv_print=
f parameters to correctly use unisgned for netbits
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(1 comment)

Patchset:=


PS1: 
> Change looks good=2E The same r6->netbits with %d is also in the =
Solaris, OpenBSD, NetBSD, AIX and Haiku branches (add and delete)=2E Maybe =
fix those here too, or mention macOS in the subject?
> 
> Commit message: S=
igned-off-by is missing, "unisgned" -> "unsigned", "instead %u" -> "instead=
 of %u"=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2472?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: com=
ment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3d668=
246c908d3fac645da3ba3a69d5c612a1ea4
Gerrit-Change-Number: 2472
Gerrit-Patch=
Set: 1
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Revie=
wer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Co=
jocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Comment-Date: Wed, 23 Dec 2026 14:03:20 +0000
Gerrit-HasComm=
ents: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: R=C4=83zvan Cojocaru <=
razvanc@mailbox=2Eorg>

--2IE0XqXYdcs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru has post=
ed comments on this change by Arne Schwabe=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">View Change</a></p><p>1 co=
mment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: =
0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4=
px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?tab=3Dcomme=
nts&amp;usp=3Demail">Patch Set #1:</a> </p><blockquote class=3D"blocks" sty=
le=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;"><p cla=
ss=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Chang=
e looks good=2E The same r6-&gt;netbits with %d is also in the Solaris, Ope=
nBSD, NetBSD, AIX and Haiku branches (add and delete)=2E Maybe fix those he=
re too, or mention macOS in the subject?</p><p class=3D"blocks" style=3D"wh=
ite-space: pre-wrap; word-wrap: break-word;">Commit message: Signed-off-by =
is missing, &quot;unisgned&quot; -&gt; &quot;unsigned&quot;, &quot;instead =
%u&quot; -&gt; &quot;instead of %u&quot;=2E</p></blockquote></li></ul></li>=
</ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2472?usp=3Demail">change 2472</a>=2E To unsubscribe, or for help writing =
mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2472?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4 </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2472 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none">=
 Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emu=
c=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Commen=
t-Date: Wed, 23 Dec 2026 14:03:20 +0000 </div>
<div style=3D"display:none">=
 Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Lab=
els: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--2IE0XqXYdcs=--


--===============4209801649914780751==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4209801649914780751==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4209801649914780751==--

