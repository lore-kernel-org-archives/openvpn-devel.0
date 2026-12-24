Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114E4606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 12:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iUKVe0c7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GDc0Bycn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=F0SeXPrC;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=C/Pvthzw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oxfIwEdu+569q/OJiagyhyAJQh7+5wcdby7kkBLOWmQ=; b=iUKVe0c7EydInj7vEnZdSpqS0Y
	PRPENMsgnNEpvLz+Te1RwayvktUtofX+OLdUuhEEIVxgti1MISJMMiWepVH6pEeFQSZy6fBlTk80u
	hULgmhPrLn4BueG6W0udSU6ryu4NuMtWLANfbG0K+MA/oS/es+Ovnz/Y7DToWjuR6apc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgiEH-000000002Rm-0lrQ;
	Thu, 24 Dec 2026 12:47:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgiEB-000000002Rc-1Zrq
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 12:47:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=20tS4fOMPpYxFjeveVGs1JQocxWWEVAcGiTzcGd9AVE=; b=GDc0BycnxF3zEAOtw1Ei68h1Gb
 EbL0l5LUNbeOsi6gX6DvrnidFQVoRBztepIzgr7HIyJw+YXoPCbVh7vzSt+SnIXBJurC66nj1seKl
 l9D8L4nGz/y6JQoGXAVYciHjRUiktHUSoVqHxL3lpAIPJpYaT1AFxbJMl77HpL8BNYgI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=20tS4fOMPpYxFjeveVGs1JQocxWWEVAcGiTzcGd9AVE=; b=F0SeXPrCwS+4SV9Iur8oa15BcK
 KDDuBqqIcorsK1Nol0Uzl5dTVoTFiNI0hARGycj5R3ugw/6ONaSrzp0w5L+fNMoC7edJyV7mucBXB
 gbO6UkBIamFVNUqd4889fYoWbSMVPJKz7sBRfIW2I14zKR5etn4nqIbDj8fBgg+ZH5bw=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgiE8-000000000ug-29Ms for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 12:47:27 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso1811542f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 04:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798116438; x=1798721238; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=20tS4fOMPpYxFjeveVGs1JQocxWWEVAcGiTzcGd9AVE=;
 b=C/PvthzwHeziVXNHxywI66x+03h3pUaFdlHPfLPRQIfjspFBs3PGLFE16j3v+Zb35t
 kWCZFlutO5wsXXRjKasQUtKu7PrOo+sNhOdHC0D7ZgYNncGc6pH4WKE8r+R0zNAeO2C3
 BbnvoEwqauAbHttijcwCOUB/kwTUHbBXY3PBHkn+xOBPFO9joiwE3re/FQQcRdjbZHhf
 xsLyI27G9sXoWH7cjVvXjHKrYc+IbNbHnXOvbxTezP9fw4I7QEtOoIc7grdPlp5zFgJp
 0bFk5oKs4yTbu3RJYR2j4TmoPiZwTbkm8bliDX/nZx3xwipeKhy3IF6vxLW01ZN8xS7D
 t2Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798116438; x=1798721238;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=20tS4fOMPpYxFjeveVGs1JQocxWWEVAcGiTzcGd9AVE=;
 b=JKvojwIrYXC2qevTpWZSu7cXEcjEDHEpTB5WQhfUat5IDXw0VIJfLeVZkgpaq4iovJ
 B1X0/NGg8ShtGuKSr+vJ/8VOIOLvg4Kn/TKyBw67Z/Wjw5L4J39gbxe+femuXqRvAqOy
 hl+iwELTyQRVBmBnXnsTpTCq78rrcSjGq5E5PanaRViN0CgOZ3FZnt9JispG68tlC2bz
 +HbYaSWej+Z+h7kEacdBGsmxzskDf99EgKhjQ8FVJm9kYvD0kyfOCZnTqamlj2oBIzZK
 vrqs7rC7FNUDBnjy+Z62AMhVX3mrbyYQM4GJdRETxk+SLdhnlzxJEZL9B09dgEkcYDrB
 JRAA==
X-Forwarded-Encrypted: i=1;
 AL+hErGXJLrXjw5ctjr1bZiLU35NavSpmnM5F2ma4vQz2c7CscQ6CznTxTVGJaA6iJ1rzEnyMVHjQYjeQ1zDxS1p@lists.sourceforge.net
X-Gm-Message-State: AB4q+uESh4zXz/sM8eucDNKW5OME508zlrAs9dIzO51H7l3laNQ5PKw4
 l7krJZ0Uksnl2HW2GC6sEf/F3nprym19v9Kd3A7A8AOblzOPEOlOazxuZoAC+GYWikFf29SnLmF
 Rp5MK5IgMTGeD65XKxKcb/cvJB1pau9obYJPcKIhmDFR5Xn3XpGq5Tf5EQDTZTMW6Qym0
X-Gm-Gg: AZFdTZfIM5GXDYhxlOVpBCeuF3S6353JiILb1hvgMQESNHUiB4UQWdCtSZSlSU87Gk4
 aRDQXQPrIFJZ0Kc3o25i8cAp3HYwoxDKwDvDh6+xBKV5RrQyvfvuRdpVN9/A4r3Um++a+2kVmMD
 EC9nXeW222p/ogZRfswd7TDS6TU3jCytaqcmDvJ14I/UCOhZGX/cbSi6okY6xi2RVV2hDmoM5QO
 CXerjgKonEq59zxrxDgyJHhd/PabT07zwcWw0TJjQs5E6RP6jkiePRbmE7VTY1Gvz4llU8aCTnC
 9OvqgeGu1+ZIZvkxYY+/IsmBrIaV3zLZl61YboubMrmOMBFmtKgzybbd+taxXXL7LPp1zwew+w8
 wMMq8X4ByrA0Xau3SYespBHU3TBXY+1OcRWZ0Ix8Mh2liFpbKAoqdQs5XZs3yGuYMZ3eQXPRNJW
 eR9HcpZibmI3lyfF7SWmu8DgSPOgQpPDb3eDACjSBXrBKlyHwzoWEFhqH+hNpB4SvCIvx2ZJDXt
 VELxzcOhwUKRione6/MdQP3QF2Fk5HIuUoPLl2vQdgYtJpqbAE95f/wrM6eJZxdUIaBKfV8DJJN
 cR5biMZ461BU/zDVpalsMJTBpvIOpXi0RYgT2wajPZsuFdYoX3cZLRhavgpjdm9EA1bGDVbeSNc
 ld7Nv35LSMU2Aion0Cqz6Ys82EI3N1svct3gIpiZuXtgf2jMTHUZ2/7qgdtnG/JmTRjG18N6a/n
 d2+RVo1dyp71pyf0h6eBIVYmWjxEtpIOEfN4qNTQ==
X-Received: by 2002:a5d:59c4:0:b0:4e4:b28e:f16e with SMTP id
 ffacd0b85a97d-4effbcca405mr15561706f8f.43.1798116437568; 
 Thu, 24 Dec 2026 04:47:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ddb8cb2sm12348597f8f.28.2026.12.24.04.47.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:47:17 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 24 Dec 2026 12:47:16 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44
X-Gerrit-Change-Number: 2192
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2192?usp=email>
X-Gerrit-Commit: b892b64838c5bcb347f4b81ef9cff6bbddb857dd
X-Gerrit-Comment-Date: Thu, 24 Dec 2026 12:47:16 +0000
In-Reply-To: <gerrit.1794832614000.Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44@gerrit.openvpn.net>
References: <gerrit.1794832614000.Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0ODMyNjE0MDAwLkljM2UxM2U0MTRiM2M2NGNkYWZiNTdkY2ZlOWQzOTYxNTlmOGY1ZjQ0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7b43ecd551af0b9a0e099fd4350ec2b475635a58-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgiE8-000000000ug-29Ms
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: socks: convert
 service port to host byte order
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
Content-Type: multipart/mixed; boundary="===============7504967662270979016=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7504967662270979016==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="NK/HX9nDgk4="; charset=UTF-8

--NK/HX9nDgk4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2192?usp=3Demail )

Change=
 subject: socks: convert service port to host byte order
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: Code-Review+2

(1=
 comment)

Patchset:

PS3: 
Took me a bit to find a way to reproduce it - t=
his code path is only used for TCP-over-SOCKs, so trying to reproduce with =
an UDP-over-SOCKs connection failed both on little-endian and big-endian=2E=
=2E=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/219=
2?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment=

Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic3e13e414=
b3c64cdafb57dcfe9d396159f8f5f44
Gerrit-Change-Number: 2192
Gerrit-PatchSet:=
 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering=
 <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Comment-Date: Thu, 24 Dec 2026 12:47:16 +0000
Gerrit-HasComments: Yes
Gerri=
t-Has-Labels: Yes

--NK/HX9nDgk4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>P=
atch set 3:<span style=3D"border-radius: 3px; display: inline-block; margin=
: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2192?usp=3Demail">=
View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list=
-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p=
 style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2192?tab=3Dcomments&amp;usp=3Demail">Patch Set #3:</a> </p><p cla=
ss=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Took =
me a bit to find a way to reproduce it - this code path is only used for TC=
P-over-SOCKs, so trying to reproduce with an UDP-over-SOCKs connection fail=
ed both on little-endian and big-endian=2E=2E=2E</p></li></ul></li></ul><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2192?u=
sp=3Demail">change 2192</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2192?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2192 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Thu, 24 Dec 2026 12:47:16 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"displ=
ay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--NK/HX9nDgk4=--


--===============7504967662270979016==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7504967662270979016==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7504967662270979016==--

