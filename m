Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD386606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 14:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nIMUrBxX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iS36n3NW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gn7QyhJJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=hCYS+tEU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R2yN47FiaZU9I9f7mzdkFIH03UO0iOM8kotjgfe+DDc=; b=nIMUrBxXw/Ff2z52Hm+ufnjMqZ
	vWXQwXZdK3QGN6RCQpjxHWEcyo7dLZbNFqp/xo4UYtEETWFcgdxt11VSPt1MusJYziD52B4SSQMOE
	xvxG86OS2SA4pYuBuKLyKu/m4TvgjCjeTytg8D9Au0Cl0C3paBlrY1jnTf2nX9dVVHPM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgMvc-0000000054i-2FDd;
	Wed, 23 Dec 2026 14:02:52 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgMvZ-0000000050g-3tEk
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 14:02:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PYmbOEAq7d795UmlS+agPj2+BsV2A9peuKDfmXUhU0c=; b=iS36n3NWM3y+ZoH6KJd4X2VvNz
 MyyAR7v8T5K078reuaNMcHnAYA1QoKwPAykz0SBfAY3aUUn7gzmO/dwomn7RjC/mfTnQclKY3XPVH
 MF2h5dnUtIGZ7PXh8G54CLy5djqSSvgNyLDVwerF7/Uh6F/55VQIp/r/AQsunbbysovE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PYmbOEAq7d795UmlS+agPj2+BsV2A9peuKDfmXUhU0c=; b=gn7QyhJJuSnyuK4r8ifEY73J6i
 DCE9AiFQdn2tGTlHCTxGHNMc5/Xd4SdhgYW1qYOq2CRy6/WYN6IphCAqlc/VU9jUjJrFwfTq/Vz9x
 sWGMLN3P6wNI6Hc0s+W5UKO8olXDKTTZtl2CQaDAVoSLPu64wsgqmLvGv25ea6Z0l24k=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgMvY-000000008Uu-1VJh for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 14:02:49 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so986750f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 06:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798034562; x=1798639362; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PYmbOEAq7d795UmlS+agPj2+BsV2A9peuKDfmXUhU0c=;
 b=hCYS+tEU113dgsoEoE7QIyJ3U30B3MOPQ/BaUDaEgBRS6jwQqLcCUNZnjswfbzXJVq
 yc0+Im2NKZvsw3rQ8nQMiq+0Sqiti7HDp45hP4KW7bgliSOdGDIpMNmhIiJDQAW8/+Fy
 FVWUGEpdo2qepXwZOxxwSskbmNoWPg5qNjZvyw6YjHHre0T+WuoSp33axUB6QYUIDfHc
 xOlK0GlT8xylYU2HWowXarQna0qGV68N7I3o0yN5ObDUmapd5ePpnsBZ+rAbL5gtTAjY
 TwvbQC7vqa4vpMIREnNnS+anB6JwodvHQg/2p/sslO4zkobtwiRaJP0Q5/axUWIGXqS6
 YlZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798034562; x=1798639362;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=PYmbOEAq7d795UmlS+agPj2+BsV2A9peuKDfmXUhU0c=;
 b=ZHxLvQ4KM3c0DZl4brlznw58I6hRZ8wt1xHi4FNTxaAM5s8jo5pAMvEvRj/t4WvNMO
 h/foPPG+ZUyLKaV+BrU4ReIW+oBv0xodKcRBgrt85ClrTkNxPPeqDwfMFMZEXva7+9ZQ
 7+v3lXfeorb4Gv42+FqjIqNTvKF6Iw71mbjTf7SN4r5X+rC1p8T2UWSRor+iVTebWb5E
 fwSIuz5r/4bmJxAu8y08CltbNEdpTMG7vfAL/pGy83vvvl+oEG159TOvn12NBxxj83EX
 NPswhP1z+sOfgl6hGUJhPTKGEZXrshQFGFz4JuthdDHWDgvbQpkEDkz15Xtflec1upkg
 9lRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE8ahbyfZI5eRVVmWYUL3hp19gQaP11TA95P5DJvu3IeLPzTKw6CxUtRbxOuldG1schf1tTO6U9VmXZvEii@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGcSRV4FwUGah34GyUy0ir8FmRtgyivoyedamU2D2YRWv2iPpQP
 Q2CNs6yZbN0L0JVpnNKmlV6tPalDn8KHnvPMOq8aSBffMf6LBKRubkoeCAkZ+J5AEf7qrPkdMcJ
 UwFwZms6bEQq2PjEwZDy29FXNbWQd083/3uPC4PrDohSrMn3AyzJMU+mNv08NLEhUKqLa
X-Gm-Gg: AZFdTZekmdlqCISzPs5wf1wl4B0HVJH78MaCMCZphcISHCpSnGQd9hkENtvHMCGZN1A
 GoWYZNGLwY3r8OGL1W2/6CI32vcgCkohG2wI17SVqRAjdS7Ipb0xeLbUbuMudH6tjZUmWRcl7ag
 TQ24hZpOJObMnQ6R5O0qUhWryvjmnwSZj812QI2VXyxsbkXYl1r8cfnvuCkXIvziR4dllMuEHha
 DFn0iEds0baZDxlEWco/2d1AaByjZrwHJcRVp6jnSyR1TZyKCm4y1YcNaocOJXR/zMasJKWxIkC
 D2HzmL9/HH0UARIoV5g4Q3JLC6GavhECEEuy20y/n4vu95eiFpFaeZ6+4NsyyOdDpmQ2flzg6Jr
 EBe8ROWtflqJtxV1w7DxH7RcDfIWNkgDOVJMRFAv91aesqIZllZ21JII740ZmApiF9VQW8+fnB9
 YkzXXvVA6tozS7WHDE3D5nw9DlyaSu0+MrgEEPvQjlZ+Od763KflwWRezLcpsLcTs08L93xfp+H
 OsSDr3nRZ4f2B5Np0Ail0OUG8LQcYDoTDjenJ8MI9mudPsZqspcm4lUxFAbZQnz+4WAgZWQcgRU
 NkbOUVCgHBb17dWuTSZFdKRZbrp2fOffOlSH2HTm6jQnt4kBoyuJP+IVwRmTyvzzH/74STDQkQB
 YUijERp3a5Xgxw4p/p4N0o1y2RYzH+gYeVwHPkbCtfdGu3pwVnL+8r6brKuUGQSt0QO6KALALqL
 bNjYS3ZPfZ1ouwxwP1XJq8+SP0EAHoRN1y3Eeb5Dg=
X-Received: by 2002:a5d:6f0d:0:b0:4ef:e29:3974 with SMTP id
 ffacd0b85a97d-4effb7a5b5cmr9933256f8f.3.1798034560075; 
 Wed, 23 Dec 2026 06:02:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8a077ccsm14755212f8f.26.2026.12.23.06.02.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:02:39 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 14:02:37 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
X-Gerrit-Change-Number: 2472
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2472?usp=email>
X-Gerrit-Commit: 3e2d494dfce3f7b6080a9ad0f1ab99495a787488
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 14:02:37 +0000
In-Reply-To: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
References: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDM0MjEwMDAwLkkzZDY2ODI0NmM5MDhkM2ZhYzY0NWRhM2JhM2E2OWQ1YzYxMmExZWE0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <985cc4d8c65dde27de49c49308011f883fe7d90b-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgMvY-000000008Uu-1VJh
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4351288727098059367=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4351288727098059367==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="D7LaTV/UkBc="; charset=UTF-8

--D7LaTV/UkBc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Gert Doering has pos=
ted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2472?usp=3Demail )

Change subject: Fix argv_printf para=
meters to correctly use unisgned for netbits
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c=
612a1ea4
Gerrit-Change-Number: 2472
Gerrit-PatchSet: 1
Gerrit-Owner: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@gre=
enie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eo=
rg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerr=
it-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date=
: Wed, 23 Dec 2026 14:02:37 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels:=
 Yes

--D7LaTV/UkBc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Gert Doering has posted comme=
nts on this change by Arne Schwabe=2E</p><p>Patch set 1:<span style=3D"bord=
er-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;backgrou=
nd-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">View Change</a></p><ul style=
=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">change 2472</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail"/><met=
a itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"di=
splay:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"=
> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch=
: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I3d668246c90=
8d3fac645da3ba3a69d5c612a1ea4 </div>
<div style=3D"display:none"> Gerrit-Ch=
ange-Number: 2472 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </=
div>
<div style=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: G=
ert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-deve=
l@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Comment-Date: Wed, 23 Dec 2026 14:02:37 +0000 </=
div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--D7LaTV/UkBc=--


--===============4351288727098059367==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4351288727098059367==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4351288727098059367==--

