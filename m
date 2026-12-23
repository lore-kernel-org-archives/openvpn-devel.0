Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDF9606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Nh+xoL+b;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=H5+WYvIq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=f161jlCY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ImZIc80i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5UlSJ+05ZkE81XP5bv4jdUic0JaAJHu8V/6+Ac3EVLQ=; b=Nh+xoL+bkMZuLVAhhjHy+5mg/T
	VNWov4u2bb6LUUWqMJ+M+aAtLKGIzep7itfoUxgFQ2C1PHTwqlSJTLjXBnsS4R8Qf5hM1Qg5h9gG+
	jqYo3CSDgWv8ePDWzbe6IzN2+lqXDEiKFgwixrNiNq7TVokVnrBfDQRBTnITuIgEjXjM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgNuY-00000000170-0spD;
	Wed, 23 Dec 2026 15:05:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgNuU-0000000016s-060x
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 15:05:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=icENxmNqChWNpf9AT1kZ2cpxb3FpPIi5OkcUDLnMU9k=; b=H5+WYvIqBTLMLtxrOOd4SC5V4E
 7dHA/ct+AurlnBzmEpypgoMkik1JGOtQfEiLX83R01JEHA+qYL6jmg3nwlPkbO0pO/5CmdOdYEsc+
 ZF1gMZw9A2Lzug0jJHYn7B/uyf906onxDOJV5ia4AAMnjRsnTWU/IQah4JeGLxEEMLsQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=icENxmNqChWNpf9AT1kZ2cpxb3FpPIi5OkcUDLnMU9k=; b=f161jlCYZM2sP7LKpq/x/sA6N7
 8y5cv6JQgbps0RBB2HPNFMjKg7CZbPNCFoBMIvg23JZG5df21TPnohkOpGuGN34HjCn4elHI6rjGj
 YZgq/LNTmY6dB0RNJTtLUxyAAxh0zYTsxKngUlmaOnDW/BkbUYMqIhZ0Ete5vnUou7Ik=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgNuR-000000001lm-3RHN for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 15:05:45 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4ef23c94113so1562155f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 07:05:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798038337; x=1798643137; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=icENxmNqChWNpf9AT1kZ2cpxb3FpPIi5OkcUDLnMU9k=;
 b=ImZIc80i4gAnIqH4K7VcNa5BqeJQtdUiDlJ8Nkb7j/zMe54Lq33QFFomomd7Om3Jhp
 pJWlHt5KPjMP8O0tGlJATlmAgIQXNXAmfOnz0+0VD3spxjRdoRNmV0SG+cRv/5PBQX4L
 ouqJ7Mv6iCF2WJzVlaCEiH4FLx+631LPlmJeluy9CffiQV6+IiJTEbSkisj+wBJt/DY/
 epKOV9eHrhzlYFdbmkbDuZenYXATcylIFfPLDkD3cQG8ZKy41KY5BjRMutU82O4kr/ir
 ecGnb+acslo7anrxVQHOmgxvYbdZ9OcelltQnjc0pW3DzjYN9RtwNF2OTspILO+wXHK0
 jKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038337; x=1798643137;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=icENxmNqChWNpf9AT1kZ2cpxb3FpPIi5OkcUDLnMU9k=;
 b=OnyQMEYRDs3mhAwycmhq3YrwJ5isVoF3KZFjf2xxGpESOsdtRPjZhmRGsVpRUc0rMk
 fCt45hjTI+DBbhNTrhWgeoo6/bJP8FesOvIT7HUeUb0yU66P0dFNpdfIdNioEDQyvt3e
 GThywLcihNUMX3dKk56dso+3TqIXPNQmFQAT+RYI8VTddAdANK7FYQfOLgS3e5luH6HI
 af6WWOfYN69FT/EdPjYbI32UstqZdKoibiKb6LVk8AKUmCKMK3wmZiLjtBap76TtTjY6
 lXfiqHtHnZxBnmieCdrTcKha0VUOrNFoL55OEXmctEa7Mbl5vHfffITYnlOuFOfCf658
 V5rw==
X-Gm-Message-State: AB4q+uHMEK5Pa0x7k2IreQMRik/1RcPD0fAuGO7NUWq8gkgN4eRdWEyV
 oMeF3gk4RFF+OgRODsD5B/VgiuljVIUJFqjOoRYgp3BIvX4qbIhsGVDurO4h3/2OCpuA3AXQLSq
 U2130HtaDFcmZjDSJV//wRHFN55MKxOb+hknhQLEY5d21bgFEkCEp5NPm6gwg7OTkVKkHPa++uC
 ybInmstw==
X-Gm-Gg: AZFdTZehpkcDCE5EKxx03WB19D87anAlB99l985m7Iapmd/j1NycNtk3hzDDAEsV4SC
 0vhxQXIFAElrWYcHusx7Y133qaOO3qFlumFQpAvNcopjQVLA72M+5lWwMfpIKRqNCyQuR35a5+R
 WvuxH9gqAomg37eLMte4oJMt7tO5HksyOpYqWYAT26KXWVGP0SxpZ28ZertR5Poi6EYdvNAk6P9
 ytnteR3ooVLY//NQfE1d+ucEMUE+ObpuJkdb5jov4RTNxxsyqZ20oXOUOzXtG5e4FD73Jm1QctL
 3yxVnn9qho7waTL2LDKji2Wm+u7KrsWZQobb+QTIC8cXdSBMV2UBu5soKA2tfcDeeLJ/2OScdwj
 yNFFfHfZ0mi1UF9pJFt9Mj9WntzIcKIktJ96UuosSeFYhrINUvZ5oh7RDeXH04XeRqWQICjmEkK
 +5zN8UFfCesVk5ol7wGd2yv3ETOL09c+np9jocInNpIFVcxXy7MnrmcjIWLLrkV3Y8X7FM/q3xp
 vJAWWA+GkAy/Awl50339NB7mq6SRhxg/mF0B2cnPsmM2WWKHgHLo4V/TbiuA55E/46jPEC1h+62
 4vVOdQdbyCqLrVi15ABKOBpZDfCVy0iE0RtH29INHotVV25iUBXAJxAfSFO5CWxi7gfiHTftC7F
 Z3Xvd6UXq71mNpRcjCoZPCFtA5kEpTI84hgyn5VxDcDr5Y03bsWmC9RscTu2QkyG2KKHGbR5oRB
 V3ZDak/K2o2hlVYc/ZDAygQTLjrQHMWjA3oZW9OHA=
X-Received: by 2002:a5d:4d42:0:b0:4ef:ce41:c36f with SMTP id
 ffacd0b85a97d-4eff7c2a2bdmr11321314f8f.26.1798038337066; 
 Wed, 23 Dec 2026 07:05:37 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e2bfac3sm6223491f8f.39.2026.12.23.07.05.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:05:36 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 15:05:35 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
X-Gerrit-Change-Number: 2472
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2472?usp=email>
X-Gerrit-Commit: c2481383432710b819f4686caaffed4a53aebcb3
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 15:05:35 +0000
In-Reply-To: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
References: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDM0MjEwMDAwLkkzZDY2ODI0NmM5MDhkM2ZhYzY0NWRhM2JhM2E2OWQ1YzYxMmExZWE0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ca2964a75ca709b0e27d39e08798a3b0a9628a24-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgNuR-000000001lm-3RHN
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Fix argv_printf
 parameters to correctly use unsigned for netbits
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
Content-Type: multipart/mixed; boundary="===============2102976414556335275=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2102976414556335275==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ouXwgfuL68Q="; charset=UTF-8

--ouXwgfuL68Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Arne Schwabe=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail )

Change subject=
: Fix argv_printf parameters to correctly use unsigned for netbits
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-=
Review+1


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
72?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: commen=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3d668246=
c908d3fac645da3ba3a69d5c612a1ea4
Gerrit-Change-Number: 2472
Gerrit-PatchSet=
: 2
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer=
: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojoc=
aru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Com=
ment-Date: Wed, 23 Dec 2026 15:05:35 +0000
Gerrit-HasComments: No
Gerrit-Ha=
s-Labels: Yes

--ouXwgfuL68Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>R=C4=83zvan Coj=
ocaru has posted comments on this change by Arne Schwabe=2E</p><p>Patch set=
 2:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px;=
 padding: 4px;background-color: #d4ffd4;">Code-Review +1</span></p><p><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">View Cha=
nge</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">=
change 2472</a>=2E To unsubscribe, or for help writing mail filters, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a=
>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div i=
temscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><l=
ink itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/247=
2?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></di=
v>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div st=
yle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:=
none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4 </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Number: 2472 </div>
<div style=3D"display:none"> G=
errit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Sc=
hwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-de=
vel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Comm=
ent-Date: Wed, 23 Dec 2026 15:05:35 +0000 </div>
<div style=3D"display:none=
"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-La=
bels: Yes </div>

</body></html>
--ouXwgfuL68Q=--


--===============2102976414556335275==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2102976414556335275==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2102976414556335275==--

