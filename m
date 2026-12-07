Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A58606A68C
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IxRISdpO;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UR95xo77;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=f+g5HYNk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=E7VQCBF3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D67xEPPPRNsZ70jC5eRu20FC218NqIAPN4ywOaRLqf0=; b=IxRISdpOcAgqKFgQXg0McvuxHH
	JstmtTy+zSplSsaB8OtFfbXoOI13xJ9sc0Tzk19U3wOLYLJr/Hqus+UfMMh7AvtnMf2q2JgeCjkuW
	4y/lITDQrs1+9/2X3IZjx7XBjK0dShsU/iM7vChSLE8yna9Xv4TuC3EAGLRZu7KcGkI0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaYwA-000000005ks-1EFw;
	Mon, 07 Dec 2026 13:39:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaYw9-000000005kh-0o8P
 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 13:39:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NZi1aAxqtXBdRCmN2135aQDNJosuIeuCpXBlg/07Eug=; b=UR95xo77ZWwFbsDf4+enSTqIvg
 wQ/N8vWmb+pFR9N+Y4jRrd/8reOqqb8zd5ok/2U1s/gNiX/8ONGgKqqd+k/L53ctelMMe0eCXhicD
 Kj8gfOFDizZiJJjM0GekRM9Q8jOxaEsxlarvy2QMqSoz5bOcXoNIFuAlainEc7FOMwFQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NZi1aAxqtXBdRCmN2135aQDNJosuIeuCpXBlg/07Eug=; b=f+g5HYNklpUYDUyl+L7KCf6xoI
 pVwDF40vM/h4GODHSVcfqP2CE/dObzkIiRv8swad10u04npKmwRjTZNZlS0hzoWb/oZ7zG0DfVZs/
 xs022sYpa+pnf+Lr/wU2s+MVbKgLBXR4Zx9Foup7MsE30Ta/3r2kr9VuYWdDQeXz4x8s=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaYw8-000000004PK-1VjL for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 13:39:25 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so2678675f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 05:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796650758; x=1797255558; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NZi1aAxqtXBdRCmN2135aQDNJosuIeuCpXBlg/07Eug=;
 b=E7VQCBF3Innf+W7+1bshfRMBSVQLU+laKaHVpLXvWN7TLoVaPTwDmfv/PIUj4bh1hc
 RjeOyhpP5KMloCS4lNKZBuph0PRMFGCHTgiBA3XqHjJnuG8AmAzESUWB3hfbglJ8SNRC
 iCaNufIERi7v1VU/uLKKORNI+vNm0U/PeDXdsHFUDK6XbAz2j02uYNHFkB9wROaiO8p5
 yyIs+OQbTgVGBc5UwSVzOkuFWZXhsQX196z8qXkHe//hKPwp4XJgXsZOpJ4VqYEiYrcl
 8rSsFEcw1sJSi/EiUTN5u+hOup0jf/piu5D5yepvUKg0RoDOK99zIRRfl07EqnCsLeK4
 B3yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796650758; x=1797255558;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=NZi1aAxqtXBdRCmN2135aQDNJosuIeuCpXBlg/07Eug=;
 b=EsTsYS4JPjrtZ7DJEuiA1LrUP58S//UzULZjl0qqtjjTq2nf3LGQYO5wADHBud2S+o
 /hklwgOEpHTmykutEAFXfPlTNvKNNEx2sQatGWkKpkVu9fKrHZi4EfXHOeoXFXS0awqX
 j3Oi9gtuY7KDrFl4dPqT1Hxx+yco8DZSJV2cs105R5GxoKfA+iHgAvOi+s/FlQSeXad5
 vWFw3mpz/tRhBsX0QLihBuS9sOwdYhwFhTE2ILKoBbgGudkUxNfRm512NGFHoStI9FCY
 q98yb0jhdCdy32/ijjz2OuKCYNDmcdIuKugb5q3Fc1gUnSMUBeudc1eLbdhAsSYWf0kM
 J9ig==
X-Gm-Message-State: AB4q+uHvNu8EvTfe71FjOXGPpWe3fgYASe+q37ry7soPt0A9IZB8uOeg
 tVcHyGpa0CvSqg6NzbLmcxp4NjvtMpGM1vrycm2lzYp+CA/QJpdSuem8oWXibij5H9UwN6yx6rU
 BOI8aj+G2G+QpmNFo1XQejmAWyr+ZYgUuMfPWhK3FYDy++nbl0Svm5TCfH5QaRbV1Pe9v
X-Gm-Gg: AZFdTZdmz7lXuAbaCAm1D6FoPKWIF/OcHPGUjvZ6GhvAWArUhtnZGy4NvcuqYaGlBZj
 DVh/p4HR2bhbuZNZfy2tUTXu67P3PWTo9yvaSCUcF6ocEUwJnRGnMnxdlGtntvqw5MsmaYu7Eaj
 pEmNHrR1i2FqDq8KsGvrMbr30eIqRqtVaeh1Nu6xVXNKsoFiWGlo4Xs1qe9Vgxlp11zsy6m6VSH
 MZwZfvvvvJGvQwEyuqiojYubA8oPQQ8b13sWv8O6CJZwGgTvCWPaWNmn59l+DLT+WSrXlw8GLSv
 FiYJpk0NSB26EmPj0idyIMu5iPDk7iSzQuEsUWHkvGRgT334z5xhIs79QAEm56Lwq7CNpXZiGw/
 2qeUwuNXFpLq/H0Xjt0ey06ZlkKA2BkWZbldYrQ5oR1Mc2RbgjpXi/phuV57NW6+usXHsnG5Fvv
 bYHHkevvboYaUuA9hYNwQLsPE66jXhGp2LYsBlVhWI3I5gB+VoGEndrLjFV31eN6iChSrxOK95d
 pWFwwHB6w8gGuIDJrwNVH6qQWG4JarrDk8OoE3wumN6ilAYXu6VLHePN4mphBjA87fiuQVeW2RT
 pWGJK2UEp4n7032JjP2JHk2Ty95ABfqR3IGeWPzbAv7cyxvhku4C6nf5g2MKJtIhRV1gtsipQ97
 qACy4l7WpgOanG94zF3m+qgJOU6mmFGSOiW/0VBVO7S8CSmUJ1pSbOwaTxpDkKt/skq7cm/Kv8y
 oqMYHUW/X5BQYP5Q==
X-Received: by 2002:a05:6000:4b06:b0:48b:1296:52ec with SMTP id
 ffacd0b85a97d-4d1e8cc3683mr20761061f8f.18.1796650757547; 
 Mon, 07 Dec 2026 05:39:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm25370694f8f.53.2026.12.07.05.39.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:39:17 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 7 Dec 2026 13:39:14 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
X-Gerrit-Change-Number: 2410
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2410?usp=email>
X-Gerrit-Commit: 2eafa9242c7f0b4b90b4e7e038098f2fd7489668
X-Gerrit-Comment-Date: Mon, 7 Dec 2026 13:39:14 +0000
In-Reply-To: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
References: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTcxMTUxMDAwLkk1YzJiM2QwZmYzYjlhOGJiYmZlNjA1YjI4MDViOWFmMTc4Yzg0ZDlhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <72e8eef2f4e7ebaf27a204f4fff8cbca19c94413-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaYw8-000000004PK-1VjL
Subject: [Openvpn-devel] [S] Change in openvpn[master]: configure: compile
 the hardening flag test with -c first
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
Reply-To: razvanc@mailbox.org, aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3591465317374344985=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3591465317374344985==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="vbPa/M28k1o="; charset=UTF-8

--vbPa/M28k1o=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe, Frank Lich=
tenheld, Gert Doering, openvpn-devel=2E

R=C4=83zvan Cojocaru has posted co=
mments on this change by Aravind O R=2E ( https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2410?usp=3Demail )

Change subject: configure: compile the harden=
ing flag test with -c first
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+1


-- 
To view, visit https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail
To unsubscribe, or for h=
elp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
Gerrit=
-Change-Number: 2410
Gerrit-PatchSet: 2
Gerrit-Owner: Aravind O R <aravindo=
r@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer=
: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojoc=
aru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: openvpn-devel <openvpn-devel@l=
ists=2Esourceforge=2Enet>
Gerrit-Attention: openvpn-devel <openvpn-devel@li=
sts=2Esourceforge=2Enet>
Gerrit-Attention: Aravind O R <aravindor@gmail=2Ec=
om>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Atte=
ntion: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Attention: Frank Licht=
enheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Mon, 07 Dec 2026 13:3=
9:14 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--vbPa/M28k1o=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe, Frank Lichtenheld, Gert Do=
ering, openvpn-devel=2E </p>
<p>R=C4=83zvan Cojocaru has posted comments on=
 this change by Aravind O R=2E</p><p>Patch set 2:<span style=3D"border-radi=
us: 3px; display: inline-block; margin: 0 2px; padding: 4px;background-colo=
r: #d4ffd4;">Code-Review +1</span></p><p><a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2410?usp=3Demail">View Change</a></p><ul style=3D"list-=
style: none; padding: 0;"></ul><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail">change 2410</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe=
605b2805b9af178c84d9a </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 2410 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ec=
om&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan =
Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ger=
t Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none=
"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 07 Dec 2026 13:39=
:14 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>=

<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--vbPa/M28k1o=--


--===============3591465317374344985==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3591465317374344985==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3591465317374344985==--

