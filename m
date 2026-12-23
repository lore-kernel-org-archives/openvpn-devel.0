Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238D8606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 14:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TRoW0rjS;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=btt8/Rw0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NUpd+hC/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=V3JKn8b+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xwRF1J6tHGMH5ILCPerL9Tnga1GSozWrI43w+SVP/FE=; b=TRoW0rjSs9iAZgkvrVX7kvjpTP
	NWkj9WcGpMVVmTv29u4s4afYmSRhiwzSOByABd7sF7cwlqFNJemAmmkyyJiavoyn/UbW5YmWM3uL7
	2azB0kWCK4RWQLroUKB0FxrHgs3htDDaZat6REDavu6ZZ5g2gN0BVZlDt/piEceTrrUE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgNlF-000000006Y3-3aEq;
	Wed, 23 Dec 2026 14:56:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgNlA-000000006XW-2697
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 14:56:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GzWkUCv/rJw5Sz0B7iVIMfB6kNZ+AeJWSMwPLfpJlz8=; b=btt8/Rw0S9ilCVGbmG/Qu5Kc/B
 DYPpew+HXtM+z22iSUcSbD5ErmnbmFvfq0IhcszU9dt5tFBIBz9Ph6L/ZO/PUcI0897bFa1+FrFhP
 Vg/t1wt2wIf+xRarjUdzBeQmcs6CFSQnQOXj5Te80clCzTMgOn8tgcO2jCjocSLKT7Uk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GzWkUCv/rJw5Sz0B7iVIMfB6kNZ+AeJWSMwPLfpJlz8=; b=NUpd+hC/fWPqbor1y0xC1GHI91
 fEKEi43MwTDUvRor+g04ZpUTyXIWax/6M7+5p0ZNQQGO4JtEfsRm9l9D/EfL4lzu5fMsGGMTKosL6
 xFMLmYsxbwF75SOFaWEbsKYrBuzqY10j9HBCTCGEJMlHHqoNKqVCP9PR83kqcYgUtsPc=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgNl7-000000007Ox-0RVE for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 14:56:06 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso1187193f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 06:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798037758; x=1798642558; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GzWkUCv/rJw5Sz0B7iVIMfB6kNZ+AeJWSMwPLfpJlz8=;
 b=V3JKn8b+7EZuYQ2iRONTuS16wxKzEZTdWN+Qc5LPKXr/0a1JvQZGdk1Wl3Nir5I9A2
 gXGpZkbA2d7DbStA1AA0MYSn6BjRlyiIkd8xFKAZUZ1goVpe7RvGN/5vIrLofYkfgLxy
 a4n8f0bFm0QPOXaggBF2pgH6yfrIO97+SFm4/H1vX85Zcf5/yedmVymQSMCSfUUkx1j7
 j/kA+8eP17gN/Y8LVDUxNwKtBfWe84WbujippOo+zA0RKR08+Fq82UrmqP1/QOcqn/QJ
 5G1VI5czR0dJhfQNTddgFt/NJlFeqZxPlcZ2J0TX/PXXFSFt7v5DSiC2H06UAStmzJ6E
 AODw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798037758; x=1798642558;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=GzWkUCv/rJw5Sz0B7iVIMfB6kNZ+AeJWSMwPLfpJlz8=;
 b=ThO4AQqVNmXoNMxcLL2VEWAWkebbHGEaUlLBEtI38RwO2B1OCLk7ZypQR8QveAWcsS
 TRJsXBpWkMhsAxBSKcoiZKkiF3apK3Mu3cMQgAUHHnyH098fr7RPRTKlPmhXLxEKZtYe
 iKpbrbzzZZUXLrBJOPRL6zet6CI7lsQRYE+IY1jXaJfUm8KCd+STarEFJQd/239Jrv0T
 dkVtbkChhEWha+xWdz/rPdSicrUP3N/fC8qPeNQU+5v5KeFRvx4JMW/GC2xUg9+u+flU
 9V4zU1iT1BWFra7fCY7nIsVbV5VKIMsYNCeSBnDhRpeOX1Ey6BgX9Uw3/zwdGq6rbl2X
 nz9g==
X-Forwarded-Encrypted: i=1;
 AL+hErGwbaRCPjGOkGxH4uqxigpZutju8GAIaAO+k/wK3wGSF/I9fLAJ8BlIpvAg7AkPJtvfIqRjG8nrIWqEU7Ji@lists.sourceforge.net
X-Gm-Message-State: AB4q+uExeXqlCzntL0SokNoR6hMqYK/o0RLbxewL7mWQGPClE+Xg2kvy
 SBZ6Nb0QEyHYcajbPGzgNM7y5WKYJE8uuKUkJWjrtmJKNYkegj0ijq5jP/DSuOzgGTjx4k+D/Xu
 HMAN1UbOE8pF/c1np7eXQY1xKy7mHc4Km+U+239iXoSCdD1jexoXRakVHQ9rjMK4K517YTkWU2G
 M86+5NCA==
X-Gm-Gg: AZFdTZc6q2K7QFgmvFAKoWTn8pAgF7ceS9GInsMEbNw/Kx0E9kcLmYllSwKJ/JFw8th
 7EljuKjhHR6imhuNWBXoZjwfX9pszLtEWF4tybGoTB6s3Cgc+XuTTIBFVvjv3yp1EsLtHI+yRhp
 6m2ceOOsSc/CrwfBnP5oVn1HK1bvJh/lsV07tOdlZhayR9Eb+jZWWS+sY3wM2u+KibfsNMnoyFb
 enSTorjAOy+9kJO8cCIgdNOdqc+TdDqubFAoZBb3niwu8RchTXvKVsv+QpU05OVf/cf5df3S+pF
 ziwSlqfr2ZSnn+y/oN+dKkCr28CyhuYV/X2xbkuAvXEdLGJkayS11xl9It1iwk7r1mM85uCAmNx
 t/NyZLOqcnfzTi/p2TsD7SXj2WsabKS33BU440DdfXMp3A2LyDHc/SwoSKQS1maZY5xf+XfotdA
 Gu4gUXx6mrd3vzaKfE8RHBZErsq+V0Iqlf7F7JHFbnGJz7mSCjK9pz+qbul/6HywjbuOATgShhE
 zfSCS/iAmNG7rUcqHg3AqOdILSwTuxLa62zbLJZSqXgh9M7ZD1G5CRX8LuJ/GHGjO9pE7TOk8Sy
 6KQx7ARqKfGCzMJD+rbrq/AZHNEPd9nXJujOhZyA3oQNgiGsONYZwtg8EyovZh+7KeO/+MQ+cZr
 8w1HAUKIQJq+HfnVvQi6hc9cfGzxdMWKsMBOEtGWQSieHZQJuDZCLwK2/8w4VMGQDBtF5J4RYk1
 p+mfGLyP8dOrkZjLeXruc+n0RaqeBJPl83qSPz+ps=
X-Received: by 2002:a05:6000:1889:b0:4a6:60b2:afed with SMTP id
 ffacd0b85a97d-4f0066a8a8amr10293488f8f.11.1798037757812; 
 Wed, 23 Dec 2026 06:55:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ddb8cb2sm6658816f8f.28.2026.12.23.06.55.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:55:57 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 14:55:56 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
X-Gerrit-Change-Number: 2472
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2472?usp=email>
X-Gerrit-Commit: 3e2d494dfce3f7b6080a9ad0f1ab99495a787488
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 14:55:56 +0000
In-Reply-To: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
References: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDM0MjEwMDAwLkkzZDY2ODI0NmM5MDhkM2ZhYzY0NWRhM2JhM2E2OWQ1YzYxMmExZWE0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1fdc152cc4453902e67d2193029354b5b79e30c9-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xgNl7-000000007Ox-0RVE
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
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3725460877301910554=="
X-Spam-Status: No, score=-3.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3725460877301910554==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="II/gDVpm7po="; charset=UTF-8

--II/gDVpm7po=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: R=C4=83zvan Cojocaru=2E

Arne Schwabe=
 has posted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2472?usp=3Demail )

Change subject: Fix argv_print=
f parameters to correctly use unisgned for netbits
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(1 comment)

Patchset:=


PS1: 
> > Change looks good=2E [=E2=80=A6]
Done



-- 
To view, visit htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-=
Branch: master
Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
=
Gerrit-Change-Number: 2472
Gerrit-PatchSet: 1
Gerrit-Owner: Arne Schwabe <a=
rne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emu=
c=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attent=
ion: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Comment-Date: Wed,=
 23 Dec 2026 14:55:56 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
C=
omment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--II/gDVpm7po=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: R=C4=83zvan Cojocaru=2E </p>
<p>Arne Schwabe has post=
ed comments on this change by Arne Schwabe=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">View Change</a></p><p>1 co=
mment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: =
0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4=
px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?tab=3Dcomme=
nts&amp;usp=3Demail">Patch Set #1:</a> </p><p><blockquote style=3D"border-l=
eft: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">&gt; Change looks go=
od=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space:=
 pre-wrap; word-wrap: break-word;">Done</p></li></ul></li></ul><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demai=
l">change 2472</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2472?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4 </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 2472 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razva=
nc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn=
-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D=
"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Wed, 23=
 Dec 2026 14:55:56 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComm=
ents: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
=
<div style=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--II/gDVpm7po=--


--===============3725460877301910554==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3725460877301910554==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3725460877301910554==--

