Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872B2606A330
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fLPA9ClN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CkA/oE1b;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Bwo/83OK;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AC8hGgF4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hJzNXjirmZlUbOPfRYyJvcCJ9hRmVMrkY4IdeaVaX9I=; b=fLPA9ClN2orl0RxfGoaR5lo5xq
	+5iZriX+4Vfklwow5iVGsiVceBKDz8NUgoZrApRy64KDJQJolcnOmhSUw23YMAzlS8KWfKmpJOJI2
	9kpyRvRNAf3Ct3G6TmzhgLNdNCwUAff43N0TEIB/D0pjTf8pCm9StWOdn5xlPOKA80Yc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbDV6-000000000Mx-06mc;
	Wed, 09 Dec 2026 08:58:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbDV3-000000000Mq-3Nwn
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 08:58:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9l74BuPZqwGByttdEnaXu68HegW1CDcHWLL3HGlvNyk=; b=CkA/oE1bNHfq6n5UBKDGgoIUNT
 l1PZaf6k3/9oN0H2AUzaZHn5l58gA81X8sbsl8Rnmj6D3F3eITs/LartXiY2iSx/Dw2pdI3iuLQTX
 jaZAUmOakPI4Bv68XiAgrJbmCaClh54ejyu+P+8F/YwygC3vTTbemo/FzGgtNTxmd3t4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9l74BuPZqwGByttdEnaXu68HegW1CDcHWLL3HGlvNyk=; b=Bwo/83OKgExpVEo+9i1jJHyMsA
 TLJxoketApUy5EdfY5tgopVzbIshJqYcJAnJ6smXq7WpvSIBOXTIolIU3eIaCfbQ5bSZX7jM0lrJP
 mnJ/ng1agBoKfXpMgwwn9TbFmZCgti6/UJh0C+HRgYGrVb/hRfearN3YlYAxX1rwFs3I=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbDUy-0000000063L-2Krv for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 08:58:09 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bc0b0c5eefso4541755e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 00:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796806678; x=1797411478; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9l74BuPZqwGByttdEnaXu68HegW1CDcHWLL3HGlvNyk=;
 b=AC8hGgF4ktHN6F6Fiz2wWUcdeFJQpdV+mBOZT8JwQt4k70CjVE/MFuLe8oyYJ2ugoI
 Joclfvpd8Y/RoxCSYW6YYboT0UshCnPEgDLSbFzU10awHAw+gtm7xRr6uepjUXAA7A5X
 cuH8IYXdYpTkEGoLs0ALHrBM2uXmkBUt9xlvx3Cy4A7Qu0TuOLspjyGZSSIZh4vFtGoP
 HWwykXljj+4hCecIKBrKeYMrGwuMoMOJEf9RUt+pVI5h/HhfTefJGg1Pjs5aeXpGxBsn
 RaJ5o+aWcTLNS3X8wj778gSCp9rUGxFFbZDXIgUHcCmv6+wzdQ5F3Gj8em/f8/zo3uT+
 wyLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796806678; x=1797411478;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9l74BuPZqwGByttdEnaXu68HegW1CDcHWLL3HGlvNyk=;
 b=EhaMKyeInN3wA5OoseJvLb3alUlSnqxpWTIR7UMXMH4NaMAKOWkzzc+RmEjjwAdyyx
 D/Kwtlioglk/GZk54FcPP9QbLkFH9KohH0hd1Oqk3kuYAKIrbYrB9je/qAc4IciHr7cd
 KFvgInkT60cu6Pc/8sotNZeGrABCHXf2uI+/PZbCM1pqQt1C/NXIgT9Brcs6vBhBDiNS
 NKFVvO3aEMg6eHPqdsqSIawCpbtMzkzjXEtrVRP96jLKfGZ4Q/pkImfrLLCVLmz+qeJE
 BeecFf6nReBcyVfI2d5PezUGN9hi1pJzqB64PrRNFwqjcbP0cxCAxTjRdfS5XBzvl6GX
 Y5HA==
X-Forwarded-Encrypted: i=1;
 AL+hErFLOU6k1e7XnKrMTBxhYX4Am4XF6EWpg3bav8yagkW9VHJ9tcbUJcZI/SUzzRLtJVFcCSSn1fJPMxLkL93N@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8lzjiwuTLK3bUon3zjM8GIo+1szVqYfYtkYV4CofP32JE6erw7
 l9LYXTLFnsgACdRDFwffJlpSdhXVDLa8zeGYHWYCnLycrG2EmkfDrQ0n3pk4Uqu9b7YeQ9VMhPB
 88xQf5vdbbNdll6JRDnyOL9dVmvL6EPfcyjvQxDIC9vo0pHwQST06cC5Q04S980yzxmattHy3Xh
 Q3hiSNcQ==
X-Gm-Gg: AZFdTZddKMA9jgzqECWcHRb6MDpqxBMQNBI8ab9f9TGSdKuxr2SUR9BCfwRXK6Zai0z
 IasBAZ87iBbXPl69lKvDVEh89Fhk8xDGUB+/wjY6l1haG/UBd8VmhJPqlEC9BkEnf68WkFbhWEv
 zHP3bnh1j60OW4JQ+yWLxCDnc9qhmbKDLDv6UkUJCjLxO/x7RKF0W9B10r9p8vli8QDW9d5xom2
 1gCudaW+Qc7W47GNVGyY4JgKkdrgDFqOEqxUrSVsjVPlK6AZcz74AKeE28A0ZyaTilkIHIWVQIR
 cQOK6SxqKIOf5KtGiQRQW0QKGna73/KxcBwNf7wH6FkV0Vkf+W6tiUzzrSyWsdwHIGqw/Ea3T/l
 FFwK8NzZ85F5+/pVYTDK2gRaFMumANRMk4r6LIcw++zoIC70ppYl+t6BtPY6Vq30zOuXxxRY3V/
 iiHpe1Bz9q4HacqXqs53AN1Kqc8BSusLruPGf6TmWaMcLK2ClrA671EWcxLTagznqeQa7LVg/kt
 fW2y4cSNT8dcbrLatlDuDh3zHH+TWYUPsqJPGN52ZEgHEV0hJmUYNtW59cqc+rduORctzx5BER+
 XOpif5Y3PEKVrHByYy2lsBn8TYQd/G38EuKmO5v/OFf/Q7dX1Pssf3jO4drjUWNCq/7tvyekrwV
 aNHtod2Q6r5ZrUp6fycriOeef4QzuYNae5/c6ZHGVVmhtjI4wLSnMZeroBqeXpOsi3wMyOtvUCg
 h6J5JRZj4BCtABTw==
X-Received: by 2002:a05:600c:e546:b0:4bb:6847:791f with SMTP id
 5b1f17b1804b1-4bc0ed408d3mr30125025e9.7.1796806677791; 
 Wed, 09 Dec 2026 00:57:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0f233bc1sm36358805e9.3.2026.12.09.00.57.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 00:57:57 -0800 (PST)
X-Google-Original-From: "Ralf Lici (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 08:57:55 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ic8c83132a4de64f27e6453ddb90ebcf137500db2
X-Gerrit-Change-Number: 1735
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1735?usp=email>
X-Gerrit-Commit: 5294923e51bc46c27b48a628db84a6bf020b4fad
X-Gerrit-Comment-Date: Wed, 9 Dec 2026 08:57:55 +0000
In-Reply-To: <gerrit.1782545314000.Ic8c83132a4de64f27e6453ddb90ebcf137500db2@gerrit.openvpn.net>
References: <gerrit.1782545314000.Ic8c83132a4de64f27e6453ddb90ebcf137500db2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNTQ1MzE0MDAwLkljOGM4MzEzMmE0ZGU2NGYyN2U2NDUzZGRiOTBlYmNmMTM3NTAwZGIyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6a9c7cffb1b01aa4f78ab13b539e584bc6b95a59-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xbDUy-0000000063L-2Krv
Subject: [Openvpn-devel] [M] Change in openvpn[master]: un: create and
 destroy Linux DCO devices with --mktun/--rmtun
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Ralf Lici \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: ralf@mandelbit.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Ralf Lici \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4037955129358058263=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4037955129358058263==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="B4WsemyXVeI="; charset=UTF-8

--B4WsemyXVeI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Ralf L=
ici has posted comments on this change by Ralf Lici=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/1735?usp=3Demail )

Change subject: un: create and=
 destroy Linux DCO devices with --mktun/--rmtun
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 4: Code-Review-1

(1 comment)=


Patchset:

PS4: 
- Restore the 't' in the commit title=2E
- Decide what t=
o do wrt `--user`, `--group` and `--mode`=2E



-- 
To view, visit https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?usp=3Demail
To unsubscribe, or for =
help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branc=
h: master
Gerrit-Change-Id: Ic8c83132a4de64f27e6453ddb90ebcf137500db2
Gerri=
t-Change-Number: 1735
Gerrit-PatchSet: 4
Gerrit-Owner: Ralf Lici <ralf@mand=
elbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ger=
rit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Ralf =
Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Com=
ment-Date: Wed, 09 Dec 2026 08:57:55 +0000
Gerrit-HasComments: Yes
Gerrit-H=
as-Labels: Yes

--B4WsemyXVeI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Ralf Lici has p=
osted comments on this change by Ralf Lici=2E</p><p>Patch set 4:<span style=
=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;=
background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?usp=3Demail">View Change</a></p><p>=
1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"marg=
in: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-botto=
m: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?tab=3Dc=
omments&amp;usp=3Demail">Patch Set #4:</a> </p><ul class=3D"blocks"><li>Res=
tore the &#39;t&#39; in the commit title=2E</li><li>Decide what to do wrt `=
--user`, `--group` and `--mode`=2E</li></ul></li></ul></li></ul><p>To view,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?usp=3Dema=
il">change 1735</a>=2E To unsubscribe, or for help writing mail filters, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setting=
s</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><d=
iv itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction=
"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/1735?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div>=
</div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<di=
v style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"disp=
lay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit=
-Change-Id: Ic8c83132a4de64f27e6453ddb90ebcf137500db2 </div>
<div style=3D"=
display:none"> Gerrit-Change-Number: 1735 </div>
<div style=3D"display:none=
"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Ral=
f Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &l=
t;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: o=
penvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doe=
ring &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Comment-Date: Wed, 09 Dec 2026 08:57:55 +0000 </div>
<div style=3D"dis=
play:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Ger=
rit-Has-Labels: Yes </div>

</body></html>
--B4WsemyXVeI=--


--===============4037955129358058263==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4037955129358058263==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4037955129358058263==--

