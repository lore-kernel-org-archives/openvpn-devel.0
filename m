Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E3D606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=f1dnw/8A;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lc+fTYZs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DhFPIUO9;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=P8K2xX42
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uIIFCMv9GzPCgGrghUm0i8riMIZYf69wOcHpmD+z/Ko=; b=f1dnw/8AECah66pbaOc9sEPbBm
	YVBjSn717czwCRy7vZTAEY7LIGiykbszf/E1+wSUgUHkoJiPsgKTWh7hrZjt6+liLzrPVlm7Up/u3
	nWlt+a8RONulUxuKpkUyzts7CCn64dnTJ3WEqITKvwfGYeWFh0HDi6q9bpVBFDRipKao=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgNrH-000000003dq-2fcu;
	Wed, 23 Dec 2026 15:02:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgNrF-000000003dk-3kWH
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 15:02:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NMsjT1DWE6TMwCqeHwAyxAp/CQZYJbjruvl22tmwrkk=; b=lc+fTYZs7yViLSBFRqOtaSjzPQ
 7/mMcuxVO1vlhzNGYSPpWuXWbt4F1f553ldKXCvKde8FX8QIZIeYDyvBCo9MFJCDwVlsG43iflu5m
 l2kNwNNQpSTEpIFnZXsSRomrdjAtd9w74QbCfZx/89iNg5WxiCq1LkhB7MFcXEZUsCOM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NMsjT1DWE6TMwCqeHwAyxAp/CQZYJbjruvl22tmwrkk=; b=DhFPIUO9YCIn6aYBuc2x5oh1Cj
 blCVFTVm+X1DxTA56y4YmPtBly0fsvTqaMAdUvcJlw/1mu/kXOqDs8NpXduJhuojxCY0LRIMXmFSl
 JCschkSnjCl6TF5STNlxtDeGc+CIGZGNO8gNQCY3KIOil3esuxsjyDXqV/YNa/X0mWOg=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgNrE-000000007Xa-1mmv for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 15:02:25 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4ee2f54783bso1589776f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 07:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798038138; x=1798642938; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NMsjT1DWE6TMwCqeHwAyxAp/CQZYJbjruvl22tmwrkk=;
 b=P8K2xX42KEeRCpgBP8UdJv2O+IPgPfHAFVIrT6T5d4EKBOaD8qT94/QFBMXqIPcTwQ
 k3zLgXbWco8yJ1uGqYxPezEBM6X49HqFs+9ZZCJdOPw6Urt7ykGa1TtMkV31X0aVKofQ
 2eYIW6f0uqDWU0/WWSsZ3h1GhpguKiFu7SvhlDKUjGzYCuuCQrFGA5nGcXAtdQAa1wze
 G2DiK72k58VdFXa19EOnryavDjy6IBjBCsCg0obth0Wpjs9bQPGfpV2Rrmk+fmZ1POMz
 aUvXdM5iZEAhz17smCi6MdwvCEHMUCsZ1JNsvQox9tyI+dgJataGiuNVL4keeo9ZqEEV
 hj+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038138; x=1798642938;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=NMsjT1DWE6TMwCqeHwAyxAp/CQZYJbjruvl22tmwrkk=;
 b=tCg4prLNmvpWLFa5h3ER5Y1NdF95Wd7zqL3fuagqPX8FKObRYyE2lgpQJlyOcfoC0m
 xIgTHPZbmiKOJzrFqOapagGyTk/+R8drToFZW2dlDSO1hys3MzF/O4Xsgi3LVkn315Bf
 Q2xU5KgsqsQ8XdAQB42Ckx0fLjUxkw88JJM+r9uNnO/v0ZcBns4rR1B9UoORME/dM2YV
 evKt1dz9PhVelGDdEpW3irju//ZQZ5flKp9qJ2Xs5ArgWE2ZUiON5WTI/1ASGYZlb5/Y
 6fG+zSNevwiSX7qXtmnZizNlRdOQNAdGnTL2XR9AgnScmzxgYz3kEhBTKk8wTFMouNTT
 2LYQ==
X-Gm-Message-State: AB4q+uFkmEupku04giKFLrqnBKf8q+EA3sBtvMW2x4lCdMNpKZ0xOJSX
 vdlR5QHS7QzZIMJa8KU0NQbOJ0tglRF/89OynR7eqDjuizmW/PtRD+4RENFhNN5IMdlR+KJPqLu
 w3RXT0XH5NEywZBHVRuS7eOd0uzPYMWbzNpvxC2tFFKZ9q1+8SaSsNSWF1Tro5H8yA6zCD2Ij3D
 gB18y3Hg==
X-Gm-Gg: AZFdTZcwEr1f+UwYsONVZl29ktlXHDX5AUZhcm0ZSytU5E5t0mjipCTYSE/4wIpS0yX
 ZtvUzmHmwVh20kSlyipEtedsKblfak96r7N7w+1dAhi5CRNeC0peWaUFo08LNdcE7eJpJthPGu+
 gnzrU2G5xgu1ka3fqxLtbSUZIo5JSQeLc1SIOiAn1x6eh9UP08+Z8/aFZ/kIoXAEoIh/ZJcHWPx
 H9v7OlAbwJgu9OZUnq8I31A3MZx5a1aMWHp3yxOBomnHa7Cl66GgcmRnJnqlxTqTu2zfc6NjztD
 N3wJdnQWfK0jkj7WShcA8xGNatMkYfya6AV8QBqrSWAerc98MGys6u1+UXXo7o41dZTUDZTxsJy
 cp6MPrm98dAb5Hi7lMEzJU8hPcn63reY7cnlBnjviFvtj88wQ3ari+amFVe38WRtyjyIu6H1oHu
 u7A5YA5gAOy5GH9C9inz7057BhXGVpX9e6/paLjvAQ4/P7b5gL6hiFjw3RJaqkp5S3ofV4WDdoa
 8jw0I0FCy9wBKIKnmEJHcpopKlshvtO9Fj4nPhGVFstJAxqJhgoZ5V5+7eQcs4EWOqa4vj65ZZB
 SnEmMmiwZAhIAdXGbD+O/NwQTG70t2+sy/cBAT9qe9ASjjOHC4Bkopx8SMZqEjhZsBU8WBzRL33
 1Gud+AzU8SQtYO2QmQjGlAUdx7EeJ9QX/CRH0sNX6a0byp/YSGLFPNRk3vUFPxrlIEErzAiVFri
 fFNNVo4yl1A3rfR2PHK8YPFKTHycYT5zEr+QgrlhQ=
X-Received: by 2002:adf:e002:0:10b0:4ef:fa6f:8ae7 with SMTP id
 ffacd0b85a97d-4effb7a758cmr8060681f8f.5.1798038137265; 
 Wed, 23 Dec 2026 07:02:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1379f6f89sm8687502f8f.52.2026.12.23.07.02.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:02:16 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 15:02:15 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
X-Gerrit-Change-Number: 2472
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2472?usp=email>
X-Gerrit-Commit: c2481383432710b819f4686caaffed4a53aebcb3
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 15:02:15 +0000
In-Reply-To: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
References: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDM0MjEwMDAwLkkzZDY2ODI0NmM5MDhkM2ZhYzY0NWRhM2JhM2E2OWQ1YzYxMmExZWE0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <018bf5b8045f3a3498125c3c325502cfe2ef1463-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgNrE-000000007Xa-1mmv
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
Content-Type: multipart/mixed; boundary="===============3776727952440754913=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3776727952440754913==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Yr12UDYtAe4="; charset=UTF-8

--Yr12UDYtAe4=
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


Patch Set 2:

(3 c=
omments)

Patchset:

PS2: 
Looks good, just a couple more nits=2E


Commit =
Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472/comment/60c14020_=
230697da?usp=3Demail :
PS2, Line 10: using %d instead %u for unsigned param=
eters=2E
Typo remains: "instead %u" -> "instead of %u"=2E


File src/openvp=
n/route=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472/comment/e60fc=
93a_88fe282c?usp=3Demail :
PS2, Line 1906:                 gateway, r6->net=
bits);
This also needs changing "%d" to "%u"=2E It's the only remaining pla=
ce I can see=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2472?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
3d668246c908d3fac645da3ba3a69d5c612a1ea4
Gerrit-Change-Number: 2472
Gerrit-=
PatchSet: 2
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zv=
an Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel=
@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerri=
t-Comment-Date: Wed, 23 Dec 2026 15:02:15 +0000
Gerrit-HasComments: Yes
Ger=
rit-Has-Labels: No

--Yr12UDYtAe4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>R=C4=83zvan Coj=
ocaru has posted comments on this change by Arne Schwabe=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">View Chang=
e</a></p><p>3 comments:</p><ul style=3D"list-style: none; padding: 0;"><li =
style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: n=
one; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D=
"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2472?tab=3Dcomments&amp;usp=3Demail">Patch Set #2:</a> </p><p class=3D"blo=
cks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Looks good, ju=
st a couple more nits=2E</p></li></ul></li><li style=3D"margin: 0; padding:=
 0;"><p>Commit Message:</p><ul style=3D"list-style: none; padding: 0;"><li =
style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;">=
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472/comment/60c14020=
_230697da?usp=3Demail">Patch Set #2, Line 10:</a> <code style=3D"font-famil=
y:monospace,monospace">using %d instead %u for unsigned parameters=2E</code=
></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-w=
ord;">Typo remains: &quot;instead %u&quot; -&gt; &quot;instead of %u&quot;=
=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/open=
vpn/route=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"=
margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472/comment/e60fc93a_88fe28=
2c?usp=3Demail">Patch Set #2, Line 1906:</a> <code style=3D"font-family:mon=
ospace,monospace">                gateway, r6-&gt;netbits);</code></p><p cl=
ass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">This=
 also needs changing &quot;%d&quot; to &quot;%u&quot;=2E It&#39;s the only =
remaining place I can see=2E</p></li></ul></li></ul><p>To view, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">change 2=
472</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2472 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mai=
lbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;ger=
t@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Comment=
-Date: Wed, 23 Dec 2026 15:02:15 +0000 </div>
<div style=3D"display:none"> =
Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labe=
ls: No </div>

</body></html>
--Yr12UDYtAe4=--


--===============3776727952440754913==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3776727952440754913==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3776727952440754913==--

