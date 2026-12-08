Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE0B606A32D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hoqv6U6N;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gdccnHBd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZbilIFZb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DnY1xp1R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Elf90hQCq/s47q7BtCDBCy3UEoncAbhc1NZLtfL7YIg=; b=hoqv6U6NXC0VbV04HpGI6b3iFv
	kkIJvnt0GN7NQiiUcDlkKri6Zq5ciwvQWrSBNG2F0/5MwOK50UYH4yCmphzQ9qS7d28qY/EOtuJ8K
	IBHZbp0UCvG5e+BFf9JodN7LRO3h/gEALRwO/0TuJ5n8wC32W3tPM04tUiKFtWqSf5HY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xassz-000000002ht-3UZo;
	Tue, 08 Dec 2026 10:57:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xassw-000000002hZ-1zCc
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:57:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YPdlGQKvmbQncUI/YlmyYZIiTKm874uP0g8gSI2Ge/g=; b=gdccnHBd84aiqpB1trAoyLTT0b
 745BPiS3KET2FKaHG5S7Vd3W8RTtvhyCNwu7LEHOOyL3ZjjxAcn7dKATqio7BiFqFquB42I9vBYI6
 ne8l9SCzkpOlZkeR0EIAe3fCFagMC7i9kZJvkrVKIQKDex88h/jMBctD3otxHp+UpPVw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YPdlGQKvmbQncUI/YlmyYZIiTKm874uP0g8gSI2Ge/g=; b=ZbilIFZbVeeAxHT+1r8X3+JHA6
 R1i8UQ7THKV941V4K7KxvRJL1gB3TFlMt5AZ1VIQZRaq9B0J6ncjCXk8JNS/iO1xnRzZ+vzQE3xVe
 /FhxT+PpcfmlKYRBOja491MYkkqJXxmwdsTU0ktc546D1qPo1xBt3OBnONeaLHrV+doE=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xassW-000000000J4-2SmA for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:57:01 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so3189145e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 02:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796727414; x=1797332214; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=YPdlGQKvmbQncUI/YlmyYZIiTKm874uP0g8gSI2Ge/g=;
 b=DnY1xp1RG4guqUAeMVAMXO2bPGO7CypPQMI9j62Q/tP2D4CpySPZCXH7DK9+ErSoXZ
 S3QvL6q781hGSbHn86VYvPYwayM9e0yaYCBoZ4TT6aZf6CKVClAMmf4nhuPZ2CeJdxXW
 kf7xgy7ByDcvms7uF69fFFIOdo0aI/b/Zf7AjYtFpCgFRAbCJ7ehFJBoLgxpi6O3TpGQ
 LFTqq9hlwl1/k2sKgxci/+b7N/bEvFnti3XB7AoTvdNJfU5cokC+aGLLnFrL2eprxpUd
 pLjqrD0V+1/8UfR7HjklvXjacOYpnmlivBG9mLjB/qUHo6psrm+bJq0CJU0kX4Gdt/z9
 TMPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727414; x=1797332214;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=YPdlGQKvmbQncUI/YlmyYZIiTKm874uP0g8gSI2Ge/g=;
 b=ByV95n/jE9m+fNeqeYCk4hCvQplLaSaZW7zbEtJ9dcw8Lk2bE1bobfpgszdQL3HsaW
 Vwzz4qja+KqWkHoqJ/xtw9OzEVqUlVqB+52NE7GfwU5iwVO0/qUcOvy2dyTgRHYIpNVm
 dHmT5uN2EMQhXpeeYmubtMucQgmDqMydw/l6oktBaFKoCcL+/HwFZb78aU1Dz93GQ88u
 svsWvYELphmtdWgN/OVk3JtLxjsnM+U/YdZjcN/rxalbAGU/KM1B57Ku0QX93PF0z9zM
 bnx+WZHjst/HMDYh8Xd+X1VqoanaN/lIrgCLHm4uSJqb4F00sfMOBKDtkJA4Q8wTgD16
 Hiyg==
X-Forwarded-Encrypted: i=1;
 AL+hErHYtNzgSMjaRfEbdF4Z46ngxb8+LVcU0mfPHfm+s/XnPIOOEaFqPcq1qLOHcgDxdcGnNAvZgi9/4OA2BYND@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8zHuKP2gsJbvw6A/hTd/ZOOIi7xJFaDLwbxN/l6r084eLjAxte
 wH1doCFwnFh3PQ2lHzummVVksaJLKXZept4/cgCuaZsjCcqvmQ23SPtFuYpPanzhFbJnegmBJzT
 4rYSi4K30eAE2jLQmFo8SmmufCHnP+gvDejyq3c1EBWPps7MrMAyRuV4v8tVpETcIEhTt
X-Gm-Gg: AZFdTZd4soa2gV/MH8oTakQhb867aegT1UJEI/6rG31kLAKpSPmVPADh+jHNyoTpr+G
 Zr2jH3d/lKkUX+U8F/bQyecorYRM/Gby5tRmPPHbkw2DfTTIyyNxjRgtsYn7aUZ0Vb1J10B3j3n
 WC2S1uvW8EYNFOqSBfF7zPvkjJGXKIsoKf60LxyufCXXxUtj+NZLrjoCCYpOs8OFChw5s8svhYZ
 ehwD/LPwG5RhycOr0rzRrwAJWskYeRtkXS7LsN1d4iVuGOD1nx1doDRLy7x3D81/Dn0PGkRjghR
 mcQKG2BcsbvRzTPtfiK8Uk+2FCaVKqdsW5WCy3SNOHTljgwO5kAyhI7+CJw4wH+pXGYMLk0NnTo
 hZF3dgy0EU0Z0wifJegC5KGNMGADK2DsEiDRPVVqW2W+RDlBLroKKrOED65rYtsJ77C4uDOskBP
 WRLx6k7tlxARYLj3uOP9m7Om/W4eOZSZnAwRC7ALfzCpCd3j16vTWOQbJzfuTX0cGVGArlIE487
 PKATV4Dnf6NeVQUzmGfjqUXuG+k+1XqmLl3Cya+KUug3Gb8ppNVG231arAf+VMgBzIUMLpptbrt
 JQwml7DJvCotrqU6ZQjpteCDljH4p1pq4DIsKa4pD7HJ5eSUFQhu5XF6tvlolo+a3vXYcl98NMl
 QT1hKuKLs1khHzGqYvgmRzRVUNYPbU66TP/u8SqYosV4Cge4rc8hmtSrxj7kH4hV9uEpeVGae94
 HWlldwTeEh8GWPnpE=
X-Received: by 2002:a05:600c:354b:b0:4bb:5345:606b with SMTP id
 5b1f17b1804b1-4bbeb8d43eemr283035855e9.31.1796727413879; 
 Tue, 08 Dec 2026 02:56:53 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c30215sm69632885e9.6.2026.12.08.02.56.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:56:52 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 10:56:50 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I21d782780b7f89b3061dd97500589a24415afc23
X-Gerrit-Change-Number: 1704
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1704?usp=email>
X-Gerrit-Commit: cfb380539f4084fd65cb54b175cd5258e67cfb0f
X-Gerrit-Comment-Date: Tue, 8 Dec 2026 10:56:50 +0000
In-Reply-To: <gerrit.1779882108000.I21d782780b7f89b3061dd97500589a24415afc23@gerrit.openvpn.net>
References: <gerrit.1779882108000.I21d782780b7f89b3061dd97500589a24415afc23@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzc5ODgyMTA4MDAwLkkyMWQ3ODI3ODBiN2Y4OWIzMDYxZGQ5NzUwMDU4OWEyNDQxNWFmYzIzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <817cd75cf859f4cf496e2edaeb3f28cf2e381255-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xassW-000000000J4-2SmA
Subject: [Openvpn-devel] [M] Change in openvpn[master]: route: Don't delete
 pre-existing host route to VPN server on disconnect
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
 openvpn-devel@lists.sourceforge.net, charlie.vigue@openvpn.com,
 lstipakov@gmail.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0518770095928289520=="
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0518770095928289520==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="pLkLXBsIvgQ="; charset=UTF-8

--pLkLXBsIvgQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Lev Stipakov=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1704?usp=3Demail )

Change subject=
: route: Don't delete pre-existing host route to VPN server on disconnect
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:=
 Code-Review-1

(1 comment)

Patchset:

PS1: 
This patch no longer applies =
cleanly on master, and once applied it no longer builds=2E



-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1704?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: I21d782780b7f89b3061dd97500589a24=
415afc23
Gerrit-Change-Number: 1704
Gerrit-PatchSet: 1
Gerrit-Owner: Lev St=
ipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg=
>
Gerrit-Reviewer: chugly <charlie=2Evigue@openvpn=2Ecom>
Gerrit-CC: openvp=
n-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Lev Sti=
pakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Comment-Date: Tue, 08 Dec 2026 10:56:50 +0000
Gerrit-=
HasComments: Yes
Gerrit-Has-Labels: Yes

--pLkLXBsIvgQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov=2E </p>
<p>R=C4=83zvan Coj=
ocaru has posted comments on this change by Lev Stipakov=2E</p><p>Patch set=
 1:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px;=
 padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1704?usp=3Demail">View Cha=
nge</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li=
 style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: =
none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1704?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> </p><p class=3D"=
blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">This patch =
no longer applies cleanly on master, and once applied it no longer builds=
=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/1704?usp=3Demail">change 1704</a>=2E To unsubscribe=
, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1704?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: I21d782780b7f89b3061dd=
97500589a24415afc23 </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 1704 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div =
style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: chugly &lt;charlie=2Evigue@openvpn=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn=
@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date:=
 Tue, 08 Dec 2026 10:56:50 +0000 </div>
<div style=3D"display:none"> Gerrit=
-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Ye=
s </div>

</body></html>
--pLkLXBsIvgQ=--


--===============0518770095928289520==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0518770095928289520==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0518770095928289520==--

