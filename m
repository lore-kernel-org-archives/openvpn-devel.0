Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1E1606A32E
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JeVjUZOn;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mE3/M+lc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IKDKnelK;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Jh1zEDXt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AB9Xo711iAOJBNzlp4xxGr9eeKKCQSG4Srv2phwdTEY=; b=JeVjUZOn5zfAUPY45Pcr2EtVFD
	gT47U8hdDJ+DAssIQbJXl2sMugR9s1g9g4NYM27mW4zJexH9JNLQF4fRQevK0dOq1e95MQQHmxlEP
	dGYD2/w/WEEtdaqx6GbDeHOhto1Dc/qLqwPkpy+9CWeGBmb4EQQwLoAf89gu3DipSGNc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY5Bm-000000003Iw-3iYi;
	Mon, 30 Nov 2026 17:29:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY5Bl-000000003Iq-1spC
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:29:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eWLQZ5SwvxWNN6/eYZ5neyhtsYgvyUqKt8DsWK1KygE=; b=mE3/M+lcQst3VjPwxy2orUOwwH
 xoGUYaKpRGpU+BP35E4HcD5q5HI62zjuPW5aDLT9RUAr31xjLdvFXVCUQK5+mZ40AUjb0ZlsTx25Q
 6Zmh/97pXzUdsiu3Bxo+UT5CeJzIy9++OYRcIsbdUAoCnp1CCRq0SI/Rm+77rpNd9qzU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eWLQZ5SwvxWNN6/eYZ5neyhtsYgvyUqKt8DsWK1KygE=; b=IKDKnelKv+ghXHg7qfAUgte6+i
 1l4fu8jhPUBQVaV6TqzLTtrIl6rhmc8JA/uTOvOfGIHZdaj/bkE5wR5PU7bs+LsCk6YevsYn6KyCo
 Oimbccw+u7/efc1MQT5PI172WTFNP0JcD1oJ+PW1MIOXxALp3cI99ixJxMZNfe0nOU0k=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY5Bj-000000002od-0hqx for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:29:16 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso103263825e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 09:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796059748; x=1796664548; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=eWLQZ5SwvxWNN6/eYZ5neyhtsYgvyUqKt8DsWK1KygE=;
 b=Jh1zEDXth6W3oo8u6a4MluG1gusYXRwUUWzGUq9cDKbygQzZmZP1zlgNUrDXx0zmWG
 YCH5/SpW9JHli8lAnpIZW3h1OQqHSpc8YyAAA6CXF429FskxAc8Gyy2+Z4yYvjjcAkTk
 5JOHIidjQ5chiPEp1ZH6f926nZotMr7T9jTj30WtktSbvlFpuY8W7bwPNBiuaew4KbNf
 8izrVyu0PTwwm7+V0nUm7SoEv4RrAEZfqiD+3LYQpcrnzqTzIVzG43jwN0poK437WM8I
 fCG5RAbyflvCfE81dJUCGL1Dg/rGNtoGDXHdfhgGMiRsvPfuO8csX/tvSdhtqFTM2B2q
 rjWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796059748; x=1796664548;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=eWLQZ5SwvxWNN6/eYZ5neyhtsYgvyUqKt8DsWK1KygE=;
 b=qT84aj47TLXqszXn0sIdGBCvslcLYK1ih5M5iEz6rIvMNYK3src+FCvlqffIKeajOH
 92fNCdkKvhk4F/IQcowlGqRQTXc71bYEk/Oa43hGgZgxUi1lKKGx8o4PgsXgUxyxK/uN
 OA63lLnvkMnuxi0emvB9dFrKIt8JiGqlxAKb/XnsVOB5vCchisA/vegdPOeaF11RUCby
 Re2eXnlp0+A7QtAnMY+BNduM1dAohwWQby0RoEA4mTYY3rfqgzdNaUnfyVKCFwWOE8Gj
 Xe2yuccY19oh+r0bPu9oWXAS4Rt/fS3VV2SZLO+oz7H8J09Q+95KnPvLV1KagHWWJTKJ
 iwJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEcuuJtH9T747p+fU6oLmsHFOP9QWgBAEZU5g4vEuoB0iI7BupYN6hZTjNeL1Npg6WkXpvfWb1mA/QllMNg@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8oATsg3vg/pupThObDPZRKAKpI+WYWcdbzhgMDEYIY8hbBdSdN
 T0JYVvwB59pbZ2Z4US06q3J7w3QG0875h40ctmr0d9OaQydvPwF6kTvVH4grL/dqGPRBPcT2NSi
 nnNsvQ++kph/ACMiV8o2bDwZwUzxsP8R594tX89mSU6oeSILDmtfaJZ8OW4N2X6wRgST5zElTe4
 STWw2PPA==
X-Gm-Gg: AZFdTZey58Tx7My8b+U24poKDbk5WAZyrOpyJcvmbrEyJiAYMNM1BVrpx9lWi70L38j
 Te06YKrVOWSgzFs4QIaS3raQHnH1eGGWiixG/JBVX5cUkxPp4EmNqPMrYzAhjw5hGs7yulVRRiM
 AqmZoU8SCHpt7ol5ReD7M1kQXS+ncUhulF31accib38EL/PBFIb/P1S1SgaxFINpO91NG98XEZj
 Vwdn4BvuXBtZLWM59Whe5NgGp0FQiAqrezEV0fT8Buokd9FV7zmtQvXrti/G1KP8XX3fWyaUHqp
 FUUhw//kWxk2O8wxWpBAKIFKeI1kIN4xQwmPjVUMXDt7/3BLNjJBEleI2p6JGjZlsUvTjg3earH
 J4+JjtxDv6W8e/wR/DhXpd5lrYRqETT5Q5XOCcMAZcwDLrAMW3J2zkk3bGPU7cnbU6WqYYcyX1G
 udKIX97NBt+er39eLbZhACB0yBCSOT4KIiZccsnQZoB6tjYzrEfhnedlrzzw9jC0BsBD2toYc1X
 5A72nVSr7ZiEUz1ZSlqIlMXPvC2vRqljgItm97PUKU5Cm9mWrbsGEZuKY61wQ2kNz4awwmr3aWa
 xotgCxLjVQ3bm+CaHrCDAAOOrMPANf6jcKCwI/gQ1dGQepADxT9ah0pqTmLMGdEZJ0rdIwVjZN4
 IABPEoCIpYmJ1kDGHa6GU4LhUcQdBzCNDrrbHE8ikC4JERHug+P5OW5yROh/8o7nnyhnLMG1PGN
 kjmlBrgOOvCs8zbAw=
X-Received: by 2002:a05:600c:3b84:b0:4bb:6f45:2a6d with SMTP id
 5b1f17b1804b1-4bb888074bbmr817327215e9.12.1796059748395; 
 Mon, 30 Nov 2026 09:29:08 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bba6a0d65fsm463760585e9.3.2026.11.30.09.29.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:29:08 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 17:29:06 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6
X-Gerrit-Change-Number: 2379
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2379?usp=email>
X-Gerrit-Commit: c8b1b2c23642c812a43a592d620d08c24d7897fc
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 17:29:06 +0000
In-Reply-To: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
References: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkllNWQyMDllMDViNjg4MmVmNjc5ZTVjNWQ5NTcxMWM4ZjQxNjUxNWQ2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c20e58d119f55ea4cad32c3d89d586a389eb78cc-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY5Bj-000000002od-0hqx
Subject: [Openvpn-devel] [S] Change in openvpn[master]: fdmisc: Avoid sign
 conversion warnings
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2227253971211898214=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2227253971211898214==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="89EQzU2i97o="; charset=UTF-8

--89EQzU2i97o=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail )

Change=
 subject: fdmisc: Avoid sign conversion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(1 comment)

Commit Me=
ssage:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379/comment/bc4a6acc_c1=
4b0c41?usp=3Demail :
PS1, Line 13:   so removing the pragma
FWIW, AI thinks=
 that the system was musl=2E Not sure if that is supposed to fail our build=
bot tests (we'll see), but it claims that we shouldn't do the fdmisc=2Eh ch=
ange (it's fine with the fdmisc=2Ec one)=2E It's also saying that FreeBSD _=
might_ produce the warning as well=2E

Otherwise, as a puny human the chang=
es look good to me=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2379?usp=3Demail
To unsubscribe, or for help writing mail filte=
rs, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messa=
geType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change=
-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6
Gerrit-Change-Number: 2379
G=
errit-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>=

Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-=
devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2E=
com>
Gerrit-Comment-Date: Mon, 30 Nov 2026 17:29:06 +0000
Gerrit-HasComment=
s: Yes
Gerrit-Has-Labels: No

--89EQzU2i97o=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail">Vi=
ew Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D"=
list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;=
"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2379/comment/bc4a6acc_c14b0c41?usp=3Demail">Patch Set #1, Lin=
e 13:</a> <code style=3D"font-family:monospace,monospace">  so removing the=
 pragma</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-=
wrap: break-word;">FWIW, AI thinks that the system was musl=2E Not sure if =
that is supposed to fail our buildbot tests (we&#39;ll see), but it claims =
that we shouldn&#39;t do the fdmisc=2Eh change (it&#39;s fine with the fdmi=
sc=2Ec one)=2E It&#39;s also saying that FreeBSD _might_ produce the warnin=
g as well=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wr=
ap: break-word;">Otherwise, as a puny human the changes look good to me=2E<=
/p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2379?usp=3Demail">change 2379</a>=2E To unsubscribe, or=
 for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: Ie5d209e05b6882ef679e5c5d95=
711c8f416515d6 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 23=
79 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </=
div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 17:=
29:06 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </d=
iv>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></htm=
l>
--89EQzU2i97o=--


--===============2227253971211898214==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2227253971211898214==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2227253971211898214==--

