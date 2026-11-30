Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DB1606A335
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HI2UTATO;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jozSfMrB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=khWrenJU;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VSeO00Af
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aG61+9+db60KRfGWJuIMcRIxbhbNLwA6TDtLlcUsGxs=; b=HI2UTATOhrGF4KEQAng4Pxxx/x
	bus93ipfolBbpHpY7E/zsf57MX71UMhj2NuvesJNUYl2YCNhHSd+jc2ZYn8t0yUzlc1zm4CNHK6Nt
	8du6US90CqsdmkNfP7Ampw96/dTWlTndTR9OXHRL4rpuOSwmGLwYBh/EEbEYaaACN7KM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXx3H-000000008AT-2VFz;
	Mon, 30 Nov 2026 08:47:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXx3F-000000008AN-1ULP
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:47:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AIm+vJDLGhKBpDRGvqKBMfyGcB5UtjBIDx8fDcFdC2c=; b=jozSfMrB3gIr65LT7seQbrwJrK
 4yxKVKGGkZIOUipYLyGpfuOFns9mJMJpLj8j+3zWcixk1nP3NgnT010Ynfnky6OaUfhsbV8OU1jdj
 S0Eu8J6OnBWxTThKkDUGmEaehfo8Fg8OOTTcyI5ySDspx/XKsLoM9IkGAQIKJLW2xejA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AIm+vJDLGhKBpDRGvqKBMfyGcB5UtjBIDx8fDcFdC2c=; b=khWrenJUkRx3XMKyZkznOCn8tX
 +5n8mv5DTfU323+ekcqF6YVaGKONghg089iK0w/EB7WcdnrhV/hmUw9kRm9C9JD+pGaF+8wEyszQz
 h4rFUI889M73QGlPC5qC4RZvesfuNJr0g6+z+wqjWUJUGuwsGveoM8QGHDNYh3UjYdKw=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXx3C-000000006lH-30CE for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:47:57 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so104606465e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 00:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796028468; x=1796633268; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AIm+vJDLGhKBpDRGvqKBMfyGcB5UtjBIDx8fDcFdC2c=;
 b=VSeO00AfsJbSyBBuwmMSiGWgov4h52QNHyuuNvlD9pRmYdDQ7EmnXHFaVaRUeIikxk
 OzsEkHIkNg8QaOD7x+9db74JeDl8GBV4rZ7VS/UttFyWXdnQ0Y5ujb947i/1tEMKALMO
 rF8CIM5QQgvVcPuDsTUHrxuXTmo6PlxNCewIwF+FqqVUTztIqq62nNDKFwlOwgSa6+KO
 3m5r+ZQfd0/6IhCvnRMd5bHEMCWu4HjQz4A7WwALZi66b2V7dVmnbJr5iLEdcstS3f46
 CheJowiCLxROUT7mNOt62IlyW5g2zo5HFcSCYbXeYY1x03lSU4pcw4QGqx9ZCb779x6M
 uLRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028468; x=1796633268;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=AIm+vJDLGhKBpDRGvqKBMfyGcB5UtjBIDx8fDcFdC2c=;
 b=b5UIbaiTDuAqTZT+Z+WHY3XbxsmP5F4sq2bpW9/mp5sfDHQ/DQxo1mOJWOs0MWYx/J
 ouZuL6v7Uo6nqAG5LOZLXLKRp0sVRSU2+zmEx8tjqqh1FBjkscTRrYcXhW5Nsm3ZFchN
 k0vtRzvUch6kRI611Hig11u6lApQxwCUeBmwRpiFIK5Hx5UEKodHaHL/n0GmG90BxCOz
 +VRUhjHh9nAzPwMs42EpqjLbFIqqSdY+Y91wGJV8YaKbDDuesaqja5GGD/BI5C4lBZDe
 m118UOjML5az7dWvxRqXCTaNeVI5Jdd/VqRdi2l/IE6Wc154CTSUSJsH32cYVm21hNZg
 h3zA==
X-Forwarded-Encrypted: i=1;
 AL+hErGkqYyJOSBczjSeNNXRs4T6gGG4HNM+DD06a71FSjQwS5iec2a7ZySAHJNS3y6aghAtl05uY1FgjlpIwUKP@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+Fl9Yvwcp/p9c7MI8Aavu4BZTGkQwJjFiZoK8ewGbeMKD8EzsF
 oJDs63CSLebLVIk54LQsUDoYF6zFVxyH7ZaMJ5xfN9zGi12Tji9Wabwhk1qHKydv1YEAmtlZJzs
 9S7yuRw6X/7p1MeiDqOViLAlGI1uwmdF3Ayh3/XQrbgDgxpYZVrQheQ/GLPC+Q+4TV0VueizpOr
 a89p+gig==
X-Gm-Gg: AZFdTZdt2Xak1yhYdFHRaqJbdKFAIsT+H99VM9zXoV9iJE48LUs373ivSi6Mf+w2qOW
 c3WLfvnjPj1DQLyEpL0r8U7ika9cD2dpfrAsZ5jn5S7K46M2wppWcTq6zSeTxUXtH6Q6NTX2eIz
 xGWLOy6bMR7yMAxYQRDkkcFXLvIsqFc7JXYDkacZjaOFAwrZodX9oowdtMAY2aZE1i7EmPLlTv9
 KDu7ov3ja42oISA1BLcb8PzcGtF4MOWcaxn4KX0YpqceOIO+rHGUyPAUupDWhN5X+aP52pj5tBg
 z1kq3yOH/va3BGewVKYQ3BSi/y20ICsYoiWnFgtrEqISQDTuBW3W32U23lvAc2T4bKPETSdT0m1
 1LYa9wBhMbn9ycpwDMFQrwfjxTfUxnywNpYhKDH/toJwIkRYz2oDhe3Y0jNOmpWJNPTi7q8MyMH
 IlbPiAvV87I8dj2tBmIJEOZCSMq4z7TpxIByR5lI85MACf5nbQGt0ne0jR2TUQ2KGN/qtOGT+sh
 M0f40IlC8CI9PCxtm3Kez0jZKd4SC5k4e4T1wuOa6IMNAYUEHYS9fl4mj409y4fVg9HgkW7bTxh
 fiwmdpAz6JxmUZZWjctAYZR1ZbEDiMtxM+PoVcklegqbFnKnCjFYxHnnYuHaCjGpa5wcUXINL35
 WPYT++crExNGRs0qdaqOm37hr/UP0HlHpIQ28p0RKv8vbgVArytSaZ0nZnEeXP+06Q3ApjfKhUK
 hniYuHdmQHrDMWUDQ=
X-Received: by 2002:a05:600c:83ca:b0:4a1:9661:14b5 with SMTP id
 5b1f17b1804b1-4bb888176eamr694540055e9.29.1796028467935; 
 Mon, 30 Nov 2026 00:47:47 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110d56sm63239948f8f.40.2026.11.30.00.47.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:47:47 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 08:47:45 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835
X-Gerrit-Change-Number: 2372
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2372?usp=email>
X-Gerrit-Commit: fd487107e63b26013e6c5389a1de87e7e46a3e1d
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 08:47:45 +0000
In-Reply-To: <gerrit.1795979787000.Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835@gerrit.openvpn.net>
References: <gerrit.1795979787000.Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTc5Nzg3MDAwLkllNjIyMjFlYjgyNTZhNjY5MWU0ZmNjYWVmMmUxZWIwZThmNDljODM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0be7a8e8e6c16c3cf4374e4010f1740bff12724c-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXx3C-000000006lH-30CE
Subject: [Openvpn-devel] [S] Change in openvpn[master]: t_client: don't
 abort the script on a stuck tentative state
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7906075799008788311=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7906075799008788311==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1J2SUQlht/E="; charset=UTF-8

--1J2SUQlht/E=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372?usp=3Demail )

Change=
 subject: t_client: don't abort the script on a stuck tentative state
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Co=
de-Review-1

(2 comments)

Patchset:

PS1: 
This works, and fixes the issue=
 observed, but going through the patch I think we're doing "too much", comp=
licating the code more than needed=2E


File tests/t_client=2Esh=2Ein:

htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372/comment/3ec10db4_4910aaee?usp=
=3Demail :
PS1, Line 576:     fi
I'm not sure this makes sense=2E  As in, I=
 can see no way this can give meaningful output - if there is an interface =
stuck in tentative state before openvpn starts, we won't reach this, and ev=
erything openvpn creates needs to be destroyed again, so nothing "openvpn c=
an cause" should be affected by it (or helped - if the interface sticks aro=
und, it's an error, with or without tentative IPv6 addresses)=2E

As in, I'=
d just completely remove the tentative check here=2E=2E=2E the code is hard=
 enough to grok without that ("seems I did not look closely enough on the p=
atch introducing it")=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2372?usp=3Demail
To unsubscribe, or for help writing mail fi=
lters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Me=
ssageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Cha=
nge-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f49c835
Gerrit-Change-Number: 237=
2
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Revi=
ewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru=
 <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc25=
49=2Eorg>
Gerrit-Comment-Date: Mon, 30 Nov 2026 08:47:45 +0000
Gerrit-HasCo=
mments: Yes
Gerrit-Has-Labels: Yes

--1J2SUQlht/E=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>P=
atch set 1:<span style=3D"border-radius: 3px; display: inline-block; margin=
: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372?usp=3Demail">=
View Change</a></p><p>2 comments:</p><ul style=3D"list-style: none; padding=
: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"lis=
t-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><=
p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2372?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> </p><p cl=
ass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">This=
 works, and fixes the issue observed, but going through the patch I think w=
e&#39;re doing &quot;too much&quot;, complicating the code more than needed=
=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File tests/t_=
client=2Esh=2Ein:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2372/comment/3ec10db4_4910=
aaee?usp=3Demail">Patch Set #1, Line 576:</a> <code style=3D"font-family:mo=
nospace,monospace">    fi</code></p><p class=3D"blocks" style=3D"white-spac=
e: pre-wrap; word-wrap: break-word;">I&#39;m not sure this makes sense=2E  =
As in, I can see no way this can give meaningful output - if there is an in=
terface stuck in tentative state before openvpn starts, we won&#39;t reach =
this, and everything openvpn creates needs to be destroyed again, so nothin=
g &quot;openvpn can cause&quot; should be affected by it (or helped - if th=
e interface sticks around, it&#39;s an error, with or without tentative IPv=
6 addresses)=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word=
-wrap: break-word;">As in, I&#39;d just completely remove the tentative che=
ck here=2E=2E=2E the code is hard enough to grok without that (&quot;seems =
I did not look closely enough on the patch introducing it&quot;)=2E</p></li=
></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2372?usp=3Demail">change 2372</a>=2E To unsubscribe, or for he=
lp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sc=
hema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"htt=
p://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2372?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: Ie62221eb8256a6691e4fccaef2e1eb0e8f=
49c835 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2372 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 08:47:45=
 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<=
div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--1J2SUQlht/E=--


--===============7906075799008788311==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7906075799008788311==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7906075799008788311==--

