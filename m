Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFCF606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jDY4mGG3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YMKrvppP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=f6N+eI5C;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=anodULeM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YyuuRa/bf1TOTHpkeSDgkiECZjxX1+whGrNe8oa2WHc=; b=jDY4mGG3aaRkRC3aMdATnq9TlQ
	Cndx8806XURQuki8FOuuKs+F5w2WbG1G4lvVMTJjUpDNPpUZ3Yv/Ml/QUIjuWwkOhqLqtWCh5ZpMn
	Dtp/nfn0wX4WBZ25vDju7CXyzEq/UB5tghj2gqjwRVpj1urjocC4nrWBZj6H78WZCM1c=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYNMb-000000007dd-0hMV;
	Tue, 01 Dec 2026 12:53:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYNMa-000000007dX-2uPs
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 12:53:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u3Qukzs0GIuiA1VFscKNIomdzCHDuODozvOToPxT2dU=; b=YMKrvppPhZTlXNxjtHWo/0kQPY
 q836bKvaJF33Xk0uCi7nQ90I2WgFToHglTR0uT/T0//2k4LAaIsNyLSKuuFMFlt/cfCbCv1ECkHuL
 sMo2oD15DmKCbs3n+8Z3aVC2mYihcaolvsmQ1u+DNQ/26qKj55+l+vMV0WSUOVJWBLXo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u3Qukzs0GIuiA1VFscKNIomdzCHDuODozvOToPxT2dU=; b=f6N+eI5CzHyPoUFJ0jKibeFj0X
 RhLG9MFZzH3vrNl0X33gSj31NH16xkG+kbUEb7gcks1Cj4OCLJ1fJp6OM6b0Qr3eScBws11c6NlJf
 ZPvS7psn72VGXWMerg1xczIJC4FCBrllOUGHSbF9d3dStRMKISQzxd0LH4MScsaK9DI4=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYNMZ-000000007fP-1I3Q for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 12:53:40 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so11195253f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 04:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796129613; x=1796734413; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=u3Qukzs0GIuiA1VFscKNIomdzCHDuODozvOToPxT2dU=;
 b=anodULeMIBACQt69sCbL8JjvPWjqH3EyJ6mZK5nLhakGACpux1SgCzw+QRtLMsCIOH
 t34zQ93AhW20kIS8xR3K7KRhWs6xU6yv7GA4HfN8iy3/LGvhmCJGD49QhsnoOUWtvQba
 9WippZGPUG0qyRMTyRWrXcM7KPP9YcNH6XIIPBQWANXK9h/dbLteMekg1/xSGyq4mxD7
 Y7Y9gulzA1zpg6rxzYTE/WQ1yjVhUa3pcAWS8oPUda4jKDznMvqdkG7u1j9Kg4iurW+v
 pWnWIrmJ+yxPWPBp2cpAnJdvAvIWCu9YTMySH1gZSGNZAAJmXGm3908Q6BhoCqncfHst
 OKEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796129613; x=1796734413;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=u3Qukzs0GIuiA1VFscKNIomdzCHDuODozvOToPxT2dU=;
 b=WBE8KKXpfLl9unSU5Scz2OIy/JhOk/vF2XnVurm7k97yBPZAeman/LHHKJ1yZlp9oG
 gYvHuWGeglk5nCapxpFOZPijHdpegYvzRgfbXACsvZcj5o+LcwwrJbeHuEUWDwuVwi3R
 XKm3yaxr5o7Pb8S1k0xOLkTgbSJbmFP0VkGGGxcVHjX4K51v6L7TF8Mw+SINPJ5I0Q9o
 VxY07bCH/pNuUumay+Z5SisuXdRzgMZX/M09bcuZ3e6EnUKRAV5NHbqWPvByfPSur1w4
 4Uyj46S2D6JFCGQg7jo/WwE6ezmF9sgBScSwooef5tQfbXcx58b33AN/pFWCrfK6A4tc
 aO4w==
X-Forwarded-Encrypted: i=1;
 AL+hErGH5Aq4Mid+EJzMTDieQEvoQc5KcpDTE92KI9XpEmXNwt/kyUz7VXfNFRVPmsivGhkc9PrnKNU2QSYopWx/@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8U4SwrIrT+roqSG7E+Auc5b5YCVp8SILxQ4XKx7nD5SVTohc9Y
 gobDqVDNB+X39zAbZwuEYZsXg8sCZ4MSYwDttfuuUfz4I5mFjTXxpi49CH03NMWNZYGUOfkRJUf
 k9qt4LeYHEe92eAwSM9axBlh5BekQvZuw+ahBjdQQjMxTAlLMgsCeo+D04xAlSimRiXtj
X-Gm-Gg: AZFdTZd2zp5lvlWzNBpsqvI2RR+Z7/lKkHu4yqrK1mUR0pbKmVTsErLaTGhhOQNa8Id
 LEA5ILuCHf6qzEpKMWn7dxJ4oWmfXzGzQ0ShrKQOPw0yfUC5S6YEWbvuZpAzx15oaEOs/bvR05j
 Q5xCkoKOKOWPhcosNuk11WTPYKQngaE8z1zWVo54K3Rgf9lqzFrbp7bjWk+lmCzyjUzNDX8UDWy
 CTbhWGTnyg0NTMcWEWnbzan9ZAh87rURpmlJ6UmVkLb7wEvhxNyBwTnDnoLZxP1fW22BW7zTBMu
 TWoYAVekbs+zTMmNH4l1TsFUVdPDK7dXpDNWhJAjjeC3uL5KsBcFeU7IqdzEN4hrA9F/VPRpxp7
 b5XFcwutGqWG/XAcb9SqxdQ+ZtF1LNHIYJ31CP4sZCeDxQksHfglw2nUEm77XHQhYZI1xZeep0P
 PDA4+2pkaUx/E6zxyBYwKeOLLlRT8f8LKFOX+XiN02SnKjNiSH1wJenO4riKAr31R1ebbzu/WZl
 moXzVJB/9HdoArz55W8bQ56fkQ2Q/qaZBKqCNeZIyxJzae7a7+22GrgYSJjHEvQWxti8JMJxMD8
 65VS6dlKo4WHLp4Tqep/o7CWzjdRFx9Rzk5Dp6Z/h2QNXWXIeejA5irQD4ZHRAep9WJ/iwVF0dz
 pA9et8HwEWo8FRFJ5oYSF8FECkNO8dn+WjPsj8ql3eH4DtiniRVjxE/tNAY7XfHJmfwfYTCVW/M
 LVtM/m6MC434Kzxg==
X-Received: by 2002:a05:6000:299c:10b0:4a7:9630:7b5a with SMTP id
 ffacd0b85a97d-4abb47b2043mr52590164f8f.47.1796129612569; 
 Tue, 01 Dec 2026 04:53:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110c3csm68080191f8f.36.2026.12.01.04.53.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 04:53:32 -0800 (PST)
X-Google-Original-From: "Antonio Quartulli (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 12:53:31 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00
X-Gerrit-Change-Number: 2377
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2377?usp=email>
X-Gerrit-Commit: 04bb5c581e382bb4839c365c520f010b92285c40
X-Gerrit-Comment-Date: Tue, 1 Dec 2026 12:53:31 +0000
In-Reply-To: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
References: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQ0MzY5MDAwLkk4ZDQyNDgwNDM3MjcwN2EyM2ZkYzZmZTc3MTYzY2ZmYWJmNzJlYTAwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <69ad9d3b70f78bd7632cdaac39877599da04db68-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYNMZ-000000007fP-1I3Q
Subject: [Openvpn-devel] [S] Change in openvpn[master]: multi: don't let
 compression corrupt queued broadcast packets
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Antonio Quartulli \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: antonio@mandelbit.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Antonio Quartulli \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0755054962207330010=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0755054962207330010==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="9F9uUJuIqoQ="; charset=UTF-8

--9F9uUJuIqoQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Antonio Quartulli has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail )

Cha=
nge subject: multi: don't let compression corrupt queued broadcast packets
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:=
 Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2377?usp=3Demail
To unsubscribe, or for help writing mail filters, visi=
t https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: =
comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8d=
424804372707a23fdc6fe77163cffabf72ea00
Gerrit-Change-Number: 2377
Gerrit-Pa=
tchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit=
-Reviewer: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-de=
vel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razv=
anc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Comment-Date: Tue, 01 Dec 2026 12:53:31 +0000
Gerrit-HasComments=
: No
Gerrit-Has-Labels: Yes

--9F9uUJuIqoQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Antonio=
 Quartulli has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Dem=
ail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?=
usp=3Demail">change 2377</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2377?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00 </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2377 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-O=
wner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Antonio Quartulli &lt;antonio@mandelbit=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Comment-Date: Tue, 01 Dec 2026 12:53:31 +0000 </div>
<=
div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"dis=
play:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--9F9uUJuIqoQ=--


--===============0755054962207330010==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0755054962207330010==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0755054962207330010==--

