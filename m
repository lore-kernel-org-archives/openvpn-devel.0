Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30799606A31F
	for <openvpn-devel@archiver.kernel.org>; Sat,  2 Jan 2027 03:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SwD6HOmm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=k6DwwuuF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ILUynG+U;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=b43PGojD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Us3D/iZ5WUx/qreVg0s+1UJdrGPVoomjVvv8O8701As=; b=SwD6HOmmoJxGH4vHdckYdPh6C6
	e6JvG+L6sk2t1JrKIbbNzS74I8xyDFHr/xXT8Jix+j1o4Uz8DcVB8i1Ds8WmG1b7HaWI2kiVNMJ0E
	Dui1lMsmzfT3nwg5B5u4Zgr79QAwHSSIs8LtD8QeAStr7/M4oOgFVBGT0NcrgEkB5qMU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjqG3-0000000032p-08TS;
	Sat, 02 Jan 2027 03:58:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjqG1-0000000031d-3x4O
 for openvpn-devel@lists.sourceforge.net;
 Sat, 02 Jan 2027 03:58:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=m8oCvjb9bDUYozMs0Zvju413FD09Zq//cdum5W6uqI0=; b=k6DwwuuFuz0ipi/fo+9E18RlLV
 COjBlUUGSmQ3LABHHr/hshKN7T+ZlN8Dz4k/IJeSy6nWphUgFXn5WJ6tzoypQJMZa0r2PhAtR0icB
 g5GQS9HmyfUPckTJ0go11h23/ASMd2yz07VmpxV6maPWX2NPi/K8yJBmsk6ghfdZLKGU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=m8oCvjb9bDUYozMs0Zvju413FD09Zq//cdum5W6uqI0=; b=ILUynG+UcqsMWMXmns10+fKsYD
 T7+ZnpO/tXokDW44b2+5P91gA9IGw4ipSljV2B7hAfpT49k+fthJgEyyc/e6rH3nYPs7SED88VRDa
 GkudpsfN3BOgjyGGPDgnBGqq78iLG6wo/bOQgo3r9odn7COkmkyl233hJI6bBSnpC+ME=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjqG0-00000000345-3O8t for openvpn-devel@lists.sourceforge.net;
 Sat, 02 Jan 2027 03:58:17 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4ef78b685b8so7258592f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 19:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798862290; x=1799467090; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=m8oCvjb9bDUYozMs0Zvju413FD09Zq//cdum5W6uqI0=;
 b=b43PGojDLtdtBJGCV496frlcWkpG+bOiTu4pWbcSwRYcWIW1EM6a6icamYjz7RgGLu
 A+A40VXP1HQT4BcPSe7ihMepD0oWiBCNri1TBfgyFqwnYEwMDQ4EXu7ScZTUoP3Su6uC
 U/y6U9Mw4t89wEj0lmtmdH0sdSt5gJpMPZbs2hMkjiBB0zvQ1oPpB2o6zmpFUzlh6HN3
 7ZxqfYTn8HOvThYh0F1u07wKHScjmzdNLLOrfrUPOkv3z/3dvocF5BMYSB05x2bqA/2Z
 pVS0tB3oQS+okIiqSiJqIGPu3X2FhO6+HIoia8Q5HdhDtuDR42ZgDTNXOxjJXRBfjN/X
 aT7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798862290; x=1799467090;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=m8oCvjb9bDUYozMs0Zvju413FD09Zq//cdum5W6uqI0=;
 b=2y9M7AtV6Re9tetARwaft8HuOd2Pfc4gLTNZzRCc1P76ewES2RGEx9WimfV6zSTVCA
 5DdbqzZE2oiYJDnk+9YQehtMS9Qrv1Hxir6AC1cxMNa0BakTCDDSMO21NPoVPJWC1jDV
 IHMGx8cmOIryyxTO3B4WpSOWswO2v2XON7AXCkN8tHWT442dBb4Nw8hARwoWkMOAQpM3
 Ls7QVBYe2nkmp1t+Dg0vNS5jNlrT0TM5xsYS/VA5tqgcHzHMkglRYPsrSHWCPz4OkXON
 5U5hS5zHgd/p3cHVkqoM+zrHtuCaykpU90tSiBE773Tf/xrTg3a6YHaZ3Sb0yLki5iUL
 R/zQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGxR8sCT6nchh0j1EMnf0rJKJDFha2yhCttqW75rJF40PV7eN1xbPZhGQannIQ2bX96vB28WiK37BmxHir1@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFst3K6BbtWN+O23WJMHn+oCBZF4ncHhecHYpIOTOwQ0zALd81y
 F3jDou1Jjz+/ys16VO6/8G02wok+2e0F92dCPlLZwXPhJqgO5hHnnENz9EkXT5LNs8XVKTbhPgO
 z493H5wJkUuNOYPGZRMR8YjrpOUHl2ihHRGkhl4rgOkHAZY/bdwu4LR+qSMTwpiw9O5pV
X-Gm-Gg: AZFdTZeqa4880KpCDhZVAy7odWmpi4KT4vEqcIP2uRHro2lmTlgW+WaOT3xYeCp4z1d
 0n6+N3lDDXze+agG433a8QxXmzOC5zq70kam0eeOUZJ8KaZ8QLPm+tYuCfdGkgJPFTgblfOv/Y0
 aawBoLaRomXFyF+JGcKPUOcJXmxvplAJtL0zQjoj063/DWzJ1zsQgw5YCl+Ov4rdkAtDZpxHdfD
 Otrzegvb4ty9JYJ8tBXNNGNPg7PSiEgeX0BfGa/V39h6QMDtXUgOwgE2tq5Qk7f0qs4//ioooFN
 7XaJ9x4vW9a3zPzpE9/uoRRw5SQBdxP4fMDNMJSJVTmUQG57Bw/+pPDxzmNge4UWk9ELXQU4ulm
 EVh/LdZ8IZn3Pkl2p6NeiNSnB/K6+CisfbqlnLKaO7AepM1VSEfIJAyI8JR/khxeh4w9FP54/ga
 wdNwcQEC+tVUxHoGJvgytOk6ZniJZJMy+HXis2uwFO9NxQybngAR4ogB5OzJthcKX0m5bcK/2UH
 umXWQhkkyhGNy3Ag7O2PpB+Tu/jWQgtC14Xbvvh+/KLvgL2xN9HtTDs2BNS6Y4hJnyjl51clB/f
 at9Q6pwet9PYGBCIEGbkms005Fm6MQBZzwUtOnNhG6ZI9EBLhNULHET3SEeNnD85Q1XOuZ5sXSi
 Fw/Jo5Uy0KJlbeUksYka0zAi//rJU7QMm5tqSZEdYoR0u2c531xTOCyUI5y/qkbIOuBl+As1xIp
 YopxbpCYmvoiGYS4vA+q4mlYijc9+PdNmuUvLv
X-Received: by 2002:a05:6000:18a7:b0:4ef:1733:990 with SMTP id
 ffacd0b85a97d-4f00dc01f9bmr57964157f8f.33.1798862290147; 
 Fri, 01 Jan 2027 19:58:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1379f6f89sm62718610f8f.52.2027.01.01.19.58.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 19:58:09 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 2 Jan 2027 03:58:09 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I4838639ab7883bb4f0abe2d409194e109185380f
X-Gerrit-Change-Number: 2520
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2520?usp=email>
X-Gerrit-Commit: c9be24f1b600851f6a2f39ed49086de235716b6e
In-Reply-To: <gerrit.1798760624000.I4838639ab7883bb4f0abe2d409194e109185380f@gerrit.openvpn.net>
References: <gerrit.1798760624000.I4838639ab7883bb4f0abe2d409194e109185380f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NzYwNjI0MDAwLkk0ODM4NjM5YWI3ODgzYmI0ZjBhYmUyZDQwOTE5NGUxMDkxODUzODBmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0e6b6c0c4b4e9758c7a638b43bcd80e4ff43b582-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xjqG0-00000000345-3O8t
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Replace the
 remaining strcpy calls with strlcpy
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1708483959695791185=="
X-Spam-Status: No, score=-3.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1708483959695791185==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="hfJU0SB4a9E="; charset=UTF-8

--hfJU0SB4a9E=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hansaem Wi has abandoned this change=2E ( https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2520?usp=3Demail )

Change subject: Replace the remaining strcpy =
calls with strlcpy
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E


Abandoned

Abandoning per review; thanks for the explanation=2E
--=
 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2520?usp=3Demai=
l
To unsubscribe, or for help writing mail filters, visit https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: abandon
Gerrit-Proj=
ect: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4838639ab7883bb4f0abe=
2d409194e109185380f
Gerrit-Change-Number: 2520
Gerrit-PatchSet: 1
Gerrit-Ow=
ner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-=
openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2E=
de>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--hfJU0SB4a9E=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Hansaem Wi <stron=
g>abandoned</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2520?usp=3Demail">View Change</a></p><div style=3D"whi=
te-space:pre-wrap">Abandoned

Abandoning per review; thanks for the explana=
tion=2E</div><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2520?usp=3Demail">change 2520</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2520?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: abandon </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I4838639ab7883bb4f0abe2d409194e1091853=
80f </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2520 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doer=
ing &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Ger=
rit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div=
>

</body></html>
--hfJU0SB4a9E=--


--===============1708483959695791185==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1708483959695791185==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1708483959695791185==--

