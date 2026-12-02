Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99369606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DhgkjhuK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FsiqUNOH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VUPBdm1q;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Kg9yPLZi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9evDsL4dI+wiwlqd1lt0cNnj5v3zjWbQxPgvdfQPxb0=; b=DhgkjhuKg55CoTBIhkOoFXzCNe
	YiIzugG8dRIPozIM4aPB9G9LRkhmTioxAjAMudIBw8EitNhU/YrlomGWuf6cF+WhAWNditGegxc9/
	96zuHWFDbQ31BC82Qj+AEilhDxU0CKuhtP0Zb3oZ0K6RGw/hwQ408yzI0xZOQhSBwSCA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYkyM-000000005Ad-1C9I;
	Wed, 02 Dec 2026 14:06:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYkyK-000000005AX-3hFr
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 14:06:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7/rb0v3zgTbVMqk5oqBy4SPehYOKyblWdIOAp/K2DHQ=; b=FsiqUNOHyvCI9oTNN+hNNfDDX0
 UG/QzI97WhsVeIlSdA1X/kwejT4479+8/q5LJQ+alVk/PDvHuV/J9f0HglUet9KR3KHXXYcYr3Q4k
 hpfriU/Yw8U9fXPBwydybTGKsmV1/RsZ2m+Nwjy8ppq89sd6FeH9ZjPK7hk3Yo9S6BEM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7/rb0v3zgTbVMqk5oqBy4SPehYOKyblWdIOAp/K2DHQ=; b=VUPBdm1qVGOYo3r2XKnFMCx+av
 uKWUEWoF587qdZvJN128w60v5YySMacwdVofDNQDhyAGfD8XSumzfQUEN2e5Ju5fRqE1cdE24MOl2
 G8I5fLUTAdM05xgOn66S/2Lknwq1Pr01yujY3Wiu21NOvk1e/xU2Y1m2GmQZiWo4stcI=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYkyJ-000000007Ff-0SX3 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 14:06:12 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so135572675e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 06:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796220364; x=1796825164; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7/rb0v3zgTbVMqk5oqBy4SPehYOKyblWdIOAp/K2DHQ=;
 b=Kg9yPLZiScdkBXN9LN4oEv+aZxQhqLafoAqRrcm47bdS+IzLI91YqMLJ6kV/kG72kR
 A9eCIOKc3ebpxaxuOsID200Yhl8HjdMA1CfFuE8n+0xpNc6idWRLFozbtpiUITuo47gL
 MwnAW5eD0Mz92pQdBdl82n3XRvdqjbSGwYsAUCg8y+kwfK5/LVnC0k/xn2yc6WCjbc5J
 Ev7NNzG1b6dU4QgV74KJA8rxv3oJIvC/Elk2uDNbtH2+Kgf6qMUQBHtAByNvoU6kbHyz
 gNs6ia0GI0mlafmxn2VnbGHUgO6WkMBSe4J/4iWSEltdfFEFMpyKvhVcT3BD8s7+2E38
 lPkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796220364; x=1796825164;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=7/rb0v3zgTbVMqk5oqBy4SPehYOKyblWdIOAp/K2DHQ=;
 b=VDjFIVD8dvcrSMg+459jzIvzFYNNm+mTFWlFc7BqXoodd/VgNItW78lYbNRq0mMTE+
 FC7feJlDt2GGf86eAIJCJc0XJ3uiTjmRiRhUMnNf71+TWhHvjNBNCfZETwrVDIhkTr1i
 8/SJg1A4iuW/zmKsIxiH15pQ8L0R5eacC1l3PZ3yNQgYaOU3bu2IkSlsjxJ9ZM+L4V2u
 i80Kk4hhn1PuSw9gRfgkDUL2xv4ixohgJz540LJ0yM4mn9wovOfU6X67pdWYRzaG08pr
 K+qCNB5MuKiKSDEOJ47H3gUk6FvUMVUeVImYVulVa/p1zLP/XneXiaKxgcBNMnc8wzIN
 nzCA==
X-Forwarded-Encrypted: i=1;
 AL+hErE+bCchSwrC63LiZlzAcWZMzqxRQynDcRFvCQOmgIKffqroOz4hrtqZVrycjQ6dSUyzdsdI4jxFxsS4rB7c@lists.sourceforge.net
X-Gm-Message-State: APuU4Z86eeD5wwoRokGnSIgUgU24tZOUF+5n2Jjjeuy3t29Yd8/12g99
 8TeZtbonWeXfmOVzQ3MPHewpY0XjDLXnVawdqeDCkJo2/5gopC5aFCZfPQ691t9bBDsyAAzQ3af
 4DWTEn+CJGhQN+WyJz4U9nk8IAO0z/ReS+cnVT4iWkNSe1U75o/wAOHyVf23La2a4GqCt
X-Gm-Gg: AZFdTZdmg0qBLd7cvwV357dtTw3F9BDoznEPqF55ayI5m037InhUmmsJss3FfjNqMCm
 AGrcpGiAzNa5Oj9dNrbwNXg0v9pgmcDjZ/f9CfrGbf70GDk18duW8gApx5hySrmoR7uuqwIMhs2
 8nqn3Qq1mP+8voN2DQ9RhmG//H9peb1IRJnh1ugGTvDM0biVSUA+T+4SWDmV4Qk0XJshZ25/jZC
 K+/DfGPfPTBBAL+cojWrw/dN0iD4Zj4W1/i4FsP/VDdA9udsCpRuaTA4eXuJdpbyqKehkhE3UIA
 L6vDYn3/Vwmwpyn60e346yz8oyJrM7bka7wL1zbSCLP2H9rZfQWCVsQuv839BBsUlLZuP+DpQ/f
 TIqJelXaH2t+ou4a7U4fc4h1SSF8LX0BFBRzAGN+1QHcIVxqYCcEv4mN7A1HY+YdcV46EboR4ms
 /oikuPuRB3yuz34uGCYGFYsmcvUZ5yaCy0dln5HKq2PtGK+pAmB55Nr2YDQBI3xx/i2SnwUAy6D
 sMrswhmyKO7BahugwfasDRzgBhOm8zMpr4zZKr71CQx+SICiKAAIA1Uqw3juCkCCV9FEHWv50B/
 bJHMofTfD81BR8Ytoe48wh6qb9FukUmxPNMfSAYaPY+Z9A7uHsoRpZYrGgslqVZU7Hz1+VHQnUL
 RDwytb3GdkW5XHRKnOjV9iAMo6HOFfG8Fdc6xcPiwwoYU6Ezpt+v1Vxf8spM4uoa1T6FjBr9M2A
 HT1eT6qEg9EVxgoA==
X-Received: by 2002:a05:600d:12:b0:4bb:8143:e182 with SMTP id
 5b1f17b1804b1-4bb88800168mr641929305e9.5.1796220363967; 
 Wed, 02 Dec 2026 06:06:03 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884c3063sm1043833575e9.15.2026.12.02.06.06.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 06:06:03 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 14:06:00 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 28
X-Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
X-Gerrit-Change-Number: 1742
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1742?usp=email>
X-Gerrit-Commit: 3023cab8d4925deb56179c1f23ec1c8361cfcae4
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 14:06:00 +0000
In-Reply-To: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
References: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklhZmE5ZWZjMWMxNTY5NzRhZDlmNTc1MmU5ZGU4MTBhOGMyZjY4YzMwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <02aa6d2814ad939f1ff6d9ed49bbb33707650b2a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYkyJ-000000007Ff-0SX3
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add probe
 request lookup and the probe-reply decision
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
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, frank@lichtenheld.com,
 lstipakov@gmail.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============9043275501379761299=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9043275501379761299==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Mlf1TcBxxAs="; charset=UTF-8

--Mlf1TcBxxAs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Frank Lichtenheld, Lev Stipakov, Ralf=
 Lici=2E

R=C4=83zvan Cojocaru has posted comments on this change by Lev St=
ipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail )

=
Change subject: probe: Add probe request lookup and the probe-reply decisio=
n
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set=
 28: Code-Review+1


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/1742?usp=3Demail
To unsubscribe, or for help writing mail filters, =
visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTy=
pe: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id:=
 Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
Gerrit-Change-Number: 1742
Gerri=
t-PatchSet: 28
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Re=
viewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Li=
chtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ralf Lici <ralf@mandel=
bit=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ge=
rrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Att=
ention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <ls=
tipakov@gmail=2Ecom>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-Comment-Date: Wed, 02 Dec 2026 14:06:00 +0000
Gerrit-HasComm=
ents: No
Gerrit-Has-Labels: Yes

--Mlf1TcBxxAs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Frank Lichtenheld, Lev Stipakov, Ralf Lici=2E </p>
<p=
>R=C4=83zvan Cojocaru has posted comments on this change by Lev Stipakov=2E=
</p><p>Patch set 28:<span style=3D"border-radius: 3px; display: inline-bloc=
k; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +1</=
span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=
=3Demail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></=
ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
1742?usp=3Demail">change 1742</a>=2E To unsubscribe, or for help writing ma=
il filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3D=
email">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Em=
ailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2E=
org/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1742?usp=3Demail"/><meta itemprop=3D"name" content=3D"View C=
hange"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comm=
ent </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div=
 style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display=
:none"> Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30 </div>
=
<div style=3D"display:none"> Gerrit-Change-Number: 1742 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 28 </div>
<div style=3D"display:none"> =
Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Comment-Date: Wed, 02 Dec 2026 14:06:00 +0000 </div>
<div style=3D"=
display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> G=
errit-Has-Labels: Yes </div>

</body></html>
--Mlf1TcBxxAs=--


--===============9043275501379761299==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9043275501379761299==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9043275501379761299==--

