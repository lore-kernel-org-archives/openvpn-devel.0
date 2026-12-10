Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A49606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ecuOi2dJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aRG1wd1x;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=K+MNRHL7;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=MqwC2PQn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FEAN2bW02qL+FooT4acvpStNVCvywD1kvwUobjpEXk0=; b=ecuOi2dJn7ltHnFp9r0Izpqfzu
	jrjQpMWzRTxRKG8xyoOyiA9zukUAXKufa+DHyjfqzHBqA80y9qI9cu5jfzuVY5jQ/KPiTiDWwghK1
	Ar0hdjhlHJ/CoEc1YxUiIgA7vZQWmG468qy35I1Pk9nhll5TMCMXv5HM7cVLhcXhYhX4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbYvb-000000000hw-13Lf;
	Thu, 10 Dec 2026 07:50:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbYvZ-000000000hq-3Q0Q
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 07:50:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZiTH37GfjjvoOFdTK6oDCvLRDSFxcF8k48xqSLH5SkY=; b=aRG1wd1x2Wnh9fuUYf37HTUnP7
 l/Y8eROA/+RmhsVoBgIcp5pj5Pi96yIedxbUhsj7NJWKuKxNEP8Cu0V04JWim7J+QX+0yY8geLu/c
 LHyWf/Luby17+SxqQYCTPE5jAKcUX+0WBlSjhsyyntEsC7P+3KpZPorEnW8KVj2+tWvI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZiTH37GfjjvoOFdTK6oDCvLRDSFxcF8k48xqSLH5SkY=; b=K+MNRHL7AoK+imLHED6/JZwNsZ
 XDZne/nQw0UyQxtwLDBpF9nGGeJNpr9mnIy//+7dEwZH53BWXOO8o/TjbbO0Xw5qQmsYRMZ+xkrG+
 hdAO2wMg+d7gi+k3UhkRTyNXkF69IY23P2eKg2GoX8B2wL7JZ2QPlv5nlcTtGZxE5pV0=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbYvW-000000003XA-2dgd for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 07:50:57 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bc2275e4a0so636735e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 23:50:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796889048; x=1797493848; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZiTH37GfjjvoOFdTK6oDCvLRDSFxcF8k48xqSLH5SkY=;
 b=MqwC2PQnPDzi6y53q5SN1qd2ynUujmDhsVrSpLHVbRzW6AMo+W7Q+FGrIWLUd4NVlW
 tkHl7B1k1FEyMz3nObJS0xMNkCnQHrCTQgF/QHLbQ0oX7teHqChNFP5kvg0tg56gQ+TE
 esrbVJKKx3Bt7K8i3GUFMp4NtujGLaUkGy/M6n/ORemd+Y2JMql4IjJ4vTQ2yVxGq3S5
 zKz7E3SNw7V/+UN/j3koNHgNqn3ofcR6XmLfg77jFwgo3lf4F33dP15kcz0D4dkg4ysX
 8IQCHxxXhsxxNrXafqWdvapez8TTFZSK6+gW9DPkcsY3E2kkhf6B2Nn+CHgS5+R/42jO
 MqRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796889048; x=1797493848;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ZiTH37GfjjvoOFdTK6oDCvLRDSFxcF8k48xqSLH5SkY=;
 b=Dwpnc8n2n2qh1sZc+FaC6SY1TYXosodWyZE90zylLwdABAOdgWN7pYnawtXLbgOsop
 PSTxO8IaDTJyqchSl3zegkKxux9b84cb3A8eR2ouxkENlyvvuvYiab7sD4Z7Qe8LA8Ha
 pqKx9sxjr1eSZysBHQjgY4jyaarnOucYstOXsKmlOoqpDouc5HpXNR3wiXb3jd11B1Cf
 QdNSvOXl5qfly8usMZXmi0h+69FYfsarmIxLhL9mvkV5ClCQTO8RRRq/v5BK5xEm4tah
 c9f6qtJRBzhAluYfXQyamcHqsWPa4QAsPWIbZCG4Pn+i1GCJMChQ2k9edoiwJUBHA9ZB
 CezQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGtfdvrZ/REqbWf5boD3zCRiJ4f6alwNHuXR846sXmjAbsV3rwkKRB+EV7QsEzvX1G0OAHq7W0Ob9PNq2Qp@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8Wz0XQZ0b1OozXd9TkyNzvAkMok7blHMZLw6x235wZJOnmPxnI
 54S6xf1r2h1/yurErOIfqn+YhBIdpTubeqlQuJPRjqeP9SA1eOQUxVDNsdXSUWPrb2Dihgy8Aix
 3y5uENDMFEQT/5VvVlwgDHwkl0LWeqI/x84ZsUG9efoZ87xjQ8g1PIOvvAUQn/aVMC/kKz3knAX
 mT4vGPxw==
X-Gm-Gg: AZFdTZe785niYlI0hNMsvG5RjOeHa4XQ/SyL44chzOEkegwGcFgyZ9Zu0adKMmng2Eb
 DNUZyIgyZ1oeEYP8pojtuUziXO05hVLJE3M/vUOPWm3Ys729kh+1YzU6D0rqVl7xq615r+JpS5x
 wBQW5JVd+FWrVJU6yIwh9pcxoymLj/p21nAl1kHWbv3r0WDz6k+D4XzwupMukXPDFI+Jhnz8cEs
 RQza1Sv+arKGHs2Sh0/LkWAqMqEUSn2QC2FCQyVU6W7sVUCaZp4/EUtnxrHqd1NauCdI4mXXOAU
 c5OE7AQCcBlSl43tYqpsA7CHdhgU5FnNrkG2n/ACtAQasIRzUkqAKdGQAkuR+smrd3z69T9nWub
 JHBMryuFbFZ2dGSk613JrZldVsDIvgxo5Ho3t4zyPJMAutjyX02gR4HaaKSPZuY/NA4xUrEnZub
 cSnv7KBSAEAi/zryYKwYwdp9utmKa4XZubOH2E+pR6/XiggA69qGgtpV3Dc0aXfGR0EKvRMhj3b
 OolaPEI4tk8iOSwL1XouT67onL7LoZ/aMaXAlRcOHN6fe1GJb1QD+0Sw4CQZtGiB8tkVFOU4YQi
 D4A5BEk3ek+B/Wi1hc6Uy/iq5E1qVGIjNsXP4cEFzjs4oxePYPonM7SusMGrLliPTy1z3e1CV/e
 15rBAsCiTMM/t7Ynr/FEbu9WOFBZqgKmR3GA2QKXlLeE2CyxHj2HYropBpkfFZIl+JcIyq1jd9S
 WEk3eS60U+IzqQ+rHb0kvbUHzoxdkEqf3ufh30
X-Received: by 2002:a05:600c:4e46:b0:4a9:2a92:231f with SMTP id
 5b1f17b1804b1-4bc0ed27e33mr97331305e9.7.1796889047827; 
 Wed, 09 Dec 2026 23:50:47 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1a00f40bsm36384655e9.5.2026.12.09.23.50.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 23:50:47 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 07:50:46 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907
X-Gerrit-Change-Number: 2395
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2395?usp=email>
X-Gerrit-Commit: 3b369bc3aeac323c2d9b0aec45f09e2dfab44f8e
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 07:50:46 +0000
In-Reply-To: <gerrit.1796232760000.I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907@gerrit.openvpn.net>
References: <gerrit.1796232760000.I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMyNzYwMDAwLkkwMDAzMmJkMDZiMzJiYmMxOGJjZTA5MmUyZWJkMWVjMGM1YzdiOTA3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <30937b3c1393d6b9dd5be2348f2de14efb13cb7d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbYvW-000000003XA-2dgd
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Move the
 probe TLV rules out of the generic TLV layer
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
 openvpn-devel@lists.sourceforge.net, lstipakov@gmail.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1594803266557947271=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1594803266557947271==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="HzJdqmn+EgQ="; charset=UTF-8

--HzJdqmn+EgQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Lev Stipakov=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3Demail )

Change subject=
: probe: Move the probe TLV rules out of the generic TLV layer
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 4: Code-Review=
+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I00032bd06b32bb=
c18bce092e2ebd1ec0c5c7b907
Gerrit-Change-Number: 2395
Gerrit-PatchSet: 4
Ge=
rrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <raz=
vanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-A=
ttention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Th=
u, 10 Dec 2026 07:50:46 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes=


--HzJdqmn+EgQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov=2E </p>
<p>R=C4=83zvan Coj=
ocaru has posted comments on this change by Lev Stipakov=2E</p><p>Patch set=
 4:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px;=
 padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3Demail">View Cha=
nge</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3Demail">=
change 2395</a>=2E To unsubscribe, or for help writing mail filters, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a=
>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div i=
temscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><l=
ink itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/239=
5?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></di=
v>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div st=
yle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:=
none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907 </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Number: 2395 </div>
<div style=3D"display:none"> G=
errit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Sti=
pakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@ma=
ilbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-deve=
l &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-=
Date: Thu, 10 Dec 2026 07:50:46 +0000 </div>
<div style=3D"display:none"> G=
errit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels=
: Yes </div>

</body></html>
--HzJdqmn+EgQ=--


--===============1594803266557947271==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1594803266557947271==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1594803266557947271==--

