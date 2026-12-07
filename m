Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9627606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mGa4Eerm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jnZW9etX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gy9Lj1+o;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Xd8wM9R1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CU94W8lxCy+wn56qAFN1h0eN9ydp8V7E10EPbdk9AVE=; b=mGa4EermtoxyL9z0gXBObunYet
	04+JDRbXp6+STEv47luZvsSHnfEVEyXjvW3TV/9m9sXMNpUYOvmxHP+joW0P9zUyUq+vcwTMkDSNh
	S+BiREBRO8RnnUJKiYvaWNgK4mYmwvcPeliiZNfrWaPJmZU9y0pCmrr7+6+S3LEV4VGY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xabuR-000000003tF-3tMX;
	Mon, 07 Dec 2026 16:49:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xabuK-000000003t4-0lx4
 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:49:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vwuRQHWIFiXhSCRkecwVge9u+ASQpnF1Fmr0glH9s3s=; b=jnZW9etXrieM3r+GiqWMJyaH97
 EEvaMK1JluAgoo0Asa53iKG+bgqC/7uQ+rRtSjy1zDbe//J3/lIa/mZrJfu3Sn+MsPXZHSwcOkR9l
 poFDt3gGLXntNtf35O79TW44zf31YaCwO6UiwKOu8CtIQ4JivX8dmqxg5BP4YNBrFWTg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vwuRQHWIFiXhSCRkecwVge9u+ASQpnF1Fmr0glH9s3s=; b=gy9Lj1+o4ku66ke+StWt4jP/Th
 7BdZdM30s2By6b/9zFce8DuiuvjhNm5b+mjKTzzyLRu2k7ERKjRQ8F/GhfcYUuhpfyM6f09lNd0yR
 vDPzGHinl+oJE8IyIB9GX4qeWvj6PpUIqxyF5j4M96/KBwjKHlyIEyIQTAvDzvISag+U=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xabuH-0000000068G-2Iu0 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 16:49:44 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so2004735f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 08:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796662175; x=1797266975; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vwuRQHWIFiXhSCRkecwVge9u+ASQpnF1Fmr0glH9s3s=;
 b=Xd8wM9R1dV2+V9uCiC3OB3PGVSU/TWg1QKnQk4LsA9r5ccZYR+2X72yi2MX3bU8oqt
 csSQAg5JZda8kHfZhYU2tUEXXLb7uvrs99u/UknalCss0QbtYTivWCo8KcGrnQYwHjn8
 e4Ctzu97B/dIY6Sf/vYhnD4UmEJCwvG4p/W2uSzirvjCTQ0MXk0BR5bEfCtcxbQn8j3I
 Mc+R53loaBUguIGpaJ9COzqj0kRv75vhN2NpNanuE9fTfT7Wra6EPqd9a+aLT745tlCI
 Zur2MQaHdUKVcp34wuk2UKU+Pfi8F5yGk1rSKJRtAbWC5QTwe5iz3i/NiG0QiG7P30W3
 +Ddw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662175; x=1797266975;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=vwuRQHWIFiXhSCRkecwVge9u+ASQpnF1Fmr0glH9s3s=;
 b=H/cUwMVgGu1hmPFJy/gQkFm9qhELJ/2MhHZ2milTnINfLHqELhSiyYSaW5zIHPPv8+
 aNmUPgjlqf146DPGitNHOoTuwzpAVlqXrrY/XT5cj1TtqhS7CWKSWCDdeS0o8c3csGpA
 omheOdVVv9xh5tgqDTid9Mb0dL7l/kLOD7tV4a7Bmnl6mKy6mGJmyq2W2gYzX4xXZb5h
 Zc0Eoqzpx+id8tb3I6QmEl8xIcIWS4E9wBu0JKKLtXNBZHSxCTrOgPG25SNPkq/FJtLD
 A/S9hnIXatxy7stOigS6W+QUuNfcyf5kNcCQ/85K+83vkvvodB4HmNCVZRmd7/yLnle6
 tdcA==
X-Forwarded-Encrypted: i=1;
 AL+hErH4rKSyFhXnIOYosfoJ2pIoh6auEDJZ7I1xQDKQtOPWgnb80/eQgXZau1tbzlmpNV2D/V+ZoRHBYfL8fIfO@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFWxp0dGS4UzO5AczQr7kJotHefCctX/BTnJf58MBBis3q8H3ah
 BO2xxc9J8cH10muOLSYkYlxvALgD0Zwekfle2HPXQtJBTSdVUDYo4YTW6/7gJotTVBHb+NELXjx
 MAH7LOxRSgsVBDtJZFcWHG94G2MlssAjFBsMqhOBfSZxVqIzONPQ4g38ibK6FQwpUfp5P
X-Gm-Gg: AZFdTZerzrzvgReGJ+u8/Vzy1UM1zd2jqMSPYcYsBUB80Z35oLg0D9ctfIMvtEKXybT
 I3jyiz8oynAMIcnrmBjVzajrxGqAYRZTsZ4Si70Y3Pb78HW/jMzITEaRnqmFm3RxYUpFZOfhI2r
 F+SRpY/rhRnT4Yd/X14xEGJt9XlTm32PO7BhgpueOHzDGcnAbRSWHuodxrDOb0dEUZNxRTs6Ik6
 QIE/ueW1oTFh4G34SG0XM2HUE8hC+fNRELnAk8wcp/HSJarKNROCPfle+giTs0A9Em0bnL/ciH3
 IDlEMkVJoMrobItRpvJmCBH7S1tt6HdxHPlKocgHywMTD0KYZzAhahICw1Frkb3CEv0siiTlJzR
 9DzJoU7uDnEuaOIE3mp4+68r4vQ7oBmf+6D8Z2t0YiMo3ceukSkQkMZ564jlI/kT6QQowf2/ZXK
 aV8y3dcfO1KTLiut6jCKR4rfvlrBykj7OSoDbNajwY2ZU6pjg2y3+qE8OyrxXoR9QJsTC0qBWFV
 lpIumpwS8spFWASl4ctwzblUX+lMbpaHIzF+ADubU8c/jzWrMs0cQKGIW3B6FMDjvPNRPyfh9d+
 Z319hKxDgxB61VD6LA1UhctcjASkBdDnd7ripALlJTe9BXYE0+S3l+7Me8RkfS+diEVpr80tVeP
 AN2Uq9LPuaQI01fejVtMjzlGn8sdyFuOczNFmRO92QdnxgcS+Sx8P+0VwRoVesLGMwmxR0RTQKq
 FYR9zsKkRc2Kxt8A==
X-Received: by 2002:adf:e011:0:10b0:490:39ba:4359 with SMTP id
 ffacd0b85a97d-4d1e909a82fmr15741399f8f.23.1796662174798; 
 Mon, 07 Dec 2026 08:49:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435daf3sm24931873f8f.49.2026.12.07.08.49.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:49:34 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 7 Dec 2026 16:49:32 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
X-Gerrit-Change-Number: 2405
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2405?usp=email>
X-Gerrit-Commit: b831e5d3cff311d159d47cd7d0987442bafb7fdc
X-Gerrit-Comment-Date: Mon, 7 Dec 2026 16:49:32 +0000
In-Reply-To: <gerrit.1796306907000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
References: <gerrit.1796306907000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzA2OTA3MDAwLklmYWViYjhmNWU3MjQ1YzUwNWEyOWM4N2Y5MTdmOTJiZjE2ZmE4MDI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2a5e366030fb658ae7246a1426dd5587ac89bc15-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xabuH-0000000068G-2Iu0
Subject: [Openvpn-devel] [S] Change in openvpn[release/2.7]: unit_tests: Fix
 build with CMocka 2.0.3 (2.7)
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
Content-Type: multipart/mixed; boundary="===============1934489798458497493=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1934489798458497493==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="FzlZn20RezI="; charset=UTF-8

--FzlZn20RezI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405?usp=3Demail )

Change=
 subject: unit_tests: Fix build with CMocka 2=2E0=2E3 (2=2E7)
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review=
+2

(2 comments)

Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2405/comment/af874e4d_d0938cdf?usp=3Demail :
PS1, Line 13: - fail_msg do=
esn't seem to work without and VA_ARGS anymore=2E
The "without and VA_ARGS"=
 typo that was fixed on master is still here=2E


https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2405/comment/55ad4bb8_5f5e08ac?usp=3Demail :
PS1, Line 1=
9: (cherry picked from commit 0ef03ce6abcdc821fd3e281505cffa2fa7cd1d73)
Thi=
s may be irrelevant, so if it is sorry for the noise, but 0ef03ce6abcdc821f=
d3e281505cffa2fa7cd1d73 is not on master=2E The hash of this commit on mast=
er appears to be b898ae0567dbcf4b4c9b08e469d7e8d4e2eed46e=2E



-- 
To view=
, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405?usp=3Demail
To unsu=
bscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: release/2=2E7
Gerrit-Change-Id: Ifaebb8f5e7245c505a29c=
87f917f92bf16fa8027
Gerrit-Change-Number: 2405
Gerrit-PatchSet: 1
Gerrit-Ow=
ner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <raz=
vanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ger=
rit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-D=
ate: Mon, 07 Dec 2026 16:49:32 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Lab=
els: Yes

--FzlZn20RezI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405?usp=3Demail=
">View Change</a></p><p>2 comments:</p><ul style=3D"list-style: none; paddi=
ng: 0;"><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul styl=
e=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 =
16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2405/comment/af874e4d_d0938cdf?usp=3Demail">Patch Set #1=
, Line 13:</a> <code style=3D"font-family:monospace,monospace">- fail_msg d=
oesn&#39;t seem to work without and VA_ARGS anymore=2E</code></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">The &qu=
ot;without and VA_ARGS&quot; typo that was fixed on master is still here=2E=
</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-b=
ottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405/com=
ment/55ad4bb8_5f5e08ac?usp=3Demail">Patch Set #1, Line 19:</a> <code style=
=3D"font-family:monospace,monospace">(cherry picked from commit 0ef03ce6abc=
dc821fd3e281505cffa2fa7cd1d73)</code></p><p class=3D"blocks" style=3D"white=
-space: pre-wrap; word-wrap: break-word;">This may be irrelevant, so if it =
is sorry for the noise, but 0ef03ce6abcdc821fd3e281505cffa2fa7cd1d73 is not=
 on master=2E The hash of this commit on master appears to be b898ae0567dbc=
f4b4c9b08e469d7e8d4e2eed46e=2E</p></li></ul></li></ul><p>To view, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405?usp=3Demail">change=
 2405</a>=2E To unsubscribe, or for help writing mail filters, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</=
p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsco=
pe itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link it=
emprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: release/2=2E7 </div>
<div style=3D"display:none"> Gerrit=
-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027 </div>
<div style=3D"=
display:none"> Gerrit-Change-Number: 2405 </div>
<div style=3D"display:none=
"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Fra=
nk Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt=
;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: o=
penvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Li=
chtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none=
"> Gerrit-Comment-Date: Mon, 07 Dec 2026 16:49:32 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: Yes </div>

</body></html>
--FzlZn20RezI=--


--===============1934489798458497493==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1934489798458497493==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1934489798458497493==--

