Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95E5606A32D
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ijh0yzYJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EIu7Mjz6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AiWR5cnB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=B/pOVlB9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uOurVkYhRBEieS6c/mESgRnMArhoXx9+Mv3BsnOBXuQ=; b=ijh0yzYJ6XklBkBN54F7jpKEE5
	+KglGoQXk3JkQE+oLBOBYHTDqlS1c0ZobUh9/wr3gI/TWmuw7eJ0cG1mNjhmUq1V7mC5RboIlYm6g
	M7X6h7BRFCejcyKYtdWhAuPCyCCUSasiOwg1HGjz9JlLuIxn/LNz1bDR/eLX5M04o5eY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY1ST-000000003ZJ-33Hb;
	Mon, 30 Nov 2026 13:30:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY1ST-000000003ZC-0PFc
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:30:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=S6z7yy6heYSwjv+GULYyNd/q4LFeXYun+BZtHuQ+A9A=; b=EIu7Mjz6uTW3xyeN5lhNHytr81
 dEW70kK0rnrym6zqUpxTqVoMY/+48+DZgLevjGtN+kAd5oiotR3nWH+4xMZqtiWayeJwkqzGXKCed
 DCFtETVCHrUxcV4GbCr/MQtCkWe4Cy+7LMn2UHvo06lFCVADVtekgbNewWmKGJxx+u8o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=S6z7yy6heYSwjv+GULYyNd/q4LFeXYun+BZtHuQ+A9A=; b=AiWR5cnBGCW8o4bQGYEiemfWSB
 4zOc8UtKSDsw7/+p6UTXmFdp9vM0lueAI+IZHpYI0pgbUcl3Jo9ABHMdWbfF5ck5vsf+rG+9BIyqI
 TiLs/45knLjDhM7Tq9KVwc9Yzx/+MUrXgdOBx/NNiwMcdAJ2uf7d6u9j4lOyh/ospQTY=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY1SQ-000000006iv-15OY for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:30:17 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so9551667f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 05:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796045407; x=1796650207; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=S6z7yy6heYSwjv+GULYyNd/q4LFeXYun+BZtHuQ+A9A=;
 b=B/pOVlB9GAf1Fv/cViN7ViUKMdCFezqqEClPVQUDV00OpjkzzEYozj0wofMTfo8j3o
 aysSlnJWi4Y1alP7QlnpQEEjr/8HoBahDnyjInFFHA+6NXIPiC7qOuFgAaCGMmm0Xn1B
 oKnC0TKDKnQMVyM6DZvjgyQr+zv6xx4E5srg4xnADMAjnv3yIx99+1pAo1hpIDUircBw
 Mkf034nmzdltFuBcIRAkK7+bphtjrSpykmm4uSwrspgGd1dDU273du86Ig3J5jJ82CVg
 AZiByvb9UCNltI83wh4AjQx1kcn4S70LjgSmYJDg3yuDJNfP66MdEBd5WXCB8BjD6bMX
 d7mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796045407; x=1796650207;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=S6z7yy6heYSwjv+GULYyNd/q4LFeXYun+BZtHuQ+A9A=;
 b=K2XYnQPl/yPR4fA4qmq5cyYaRKRQDmtggnSgz7ya3X5uxrubSUYtKnfetYqZvbwWYm
 UIjFa/a+KeBRMn9obRyu9dJBi/F84wFRHFRd64A+AlJSqATOQcsPf0w/5ISQ/h8BcOfa
 GxU30N7fyWCkVDCZZ8lHEollbDXlSHXpD0WB4Y8IvMmLDufQns7Q448SEsGPcCH/9psO
 mq1yn3qL/vER0wXXTSjSKV7iNk7JVgjPo7XYYXPZHbSo2r8ZDl/f98XnlcQcAlF2IbDG
 KyybWeoTz5kYW8Kbsu/WY8wBJmy7Al0AxkVUSLjDxFHJoxKlkXo0qcDDzR6vo5lHLKRa
 1kIA==
X-Forwarded-Encrypted: i=1;
 AL+hErGzO1chn/IsalqZvZ1mWNeHvKJPHitHcUjbVcpdVq0hAfxdsjFihiiEc85varc2H73m2BYX0fXc4EezzFHp@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+DcVVr6QLeeTGjV7Bj0R+C0yAwUGgLRg6zUqfZZUNCkHEMARVM
 OB+a2rPOc1O5BsawxM620NPE+yYX9qQhj1yFj1Fz+TIYB1w6n2bRZUa7pn0/bsexAs3IA5QC9H1
 DejbevWqGjC1v54AQf3vaaolrjbxJT4k/C0u9nVgRZ00iBhcLrFHpSUk/DYL/6Aq0CUZL
X-Gm-Gg: AZFdTZdeJ2fVcV2gIE88dksY6SO/EtNkQZuznooDFULySEbhjhI+bYrEeah1trmwZr7
 QlUP91Tr0lZ1r/orZ1+lpV67Qt9MJx2yzLgeZGaXs+Xah3dUwSygIuwZFda7VhkMDqvEPQD9r/p
 ytITnWb8FBVXh76sm/An5oZtkZI7Kn62j/rcYDjYeMe4O4XKCk8klypf+mrl4YT+3yTxGWEb6wP
 cKeR1C1yQCWOw3aEPtht4C97LB/ZJXuHROSzIsGL4OUaJ/o93/3eF+VfJ1WGWdO4n0RrXioFs8/
 GKHwypISwyGRY0GqcqV5NC6X3B4tUaM3lgq6Qtxf1y/GLNVkwWyO+1H+3tkJ/Ka9nl90Z2CSP7G
 kSSA9KH2HKQpLWNZtF64pC+XZiAM2Bm/7ec2T7TfGcMvBacU9Wh4xf/sE9jx3wm16mBYbME7V4p
 cQAui0GDrLstmJhFd+RlUuUfbZKEgJCseinm0NWzfzTDWEFhL2ORL8aNzQ4vDoBHNrCnttALJnA
 5qpL6LtZbD7CVc/IHqX6Kb9MBzb/6NkIGOIXkkZxZ5uSj2cJCPjs9R3pFsiaBdd8AsaFWaoSgzN
 ahVgcLM6Lv8tJhxZrB6EK3AKzNhKotWL54XluUXNo5tieAiNejWnaYDmkunArr0RMcE0dIb/t7L
 XtUti3EDyJjStTn1sH7nIB5ISr9AQ1/g5UeyIMjLPtrx/7Ze3DrxRCzhc6zsE/1SzyU9GkcHTwk
 +BoUSrCbdqpsP/Bjq1T7uIQkU5FFfyVASgYjTu
X-Received: by 2002:a05:6000:2f84:b0:4a6:4f35:31fa with SMTP id
 ffacd0b85a97d-4abad5ac888mr69126339f8f.3.1796045407434; 
 Mon, 30 Nov 2026 05:30:07 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm40221032f8f.54.2026.11.30.05.30.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:30:06 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 13:30:04 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b
X-Gerrit-Change-Number: 2368
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2368?usp=email>
X-Gerrit-Commit: 1aca1e0f8da0bbbd68b522562a68176309e3afba
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 13:30:04 +0000
In-Reply-To: <gerrit.1795963604000.Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b@gerrit.openvpn.net>
References: <gerrit.1795963604000.Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTYzNjA0MDAwLkliODhjZWM2ZWI2NzljYTU2YTdmNzJmYmVmZWJmZjA2M2VhZjdjODNiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <11aaaefb85fbd29b01a76f0ed140fd95ef831214-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY1SQ-000000006iv-15OY
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: CMake: drop the
 no-op --wrap=parse_line for test_networking
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0451091735377277965=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0451091735377277965==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ZKH1bK5rDes="; charset=UTF-8

--ZKH1bK5rDes=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2368?usp=3Demail )

Cha=
nge subject: CMake: drop the no-op --wrap=3Dparse_line for test_networking
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:=
 Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2368?usp=3Demail
To unsubscribe, or for help writing mail filters, visi=
t https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: =
comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ib8=
8cec6eb679ca56a7f72fbefebff063eaf7c83b
Gerrit-Change-Number: 2368
Gerrit-Pa=
tchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit=
-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank=
 Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-de=
vel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razv=
anc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Comment-Date: Mon, 30 Nov 2026 13:30:04 +0000
Gerrit-HasComments=
: No
Gerrit-Has-Labels: Yes

--ZKH1bK5rDes=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2368?usp=3Dem=
ail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2368?=
usp=3Demail">change 2368</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2368?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2368 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-O=
wner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 13:30:04 +0000 </div>=

<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--ZKH1bK5rDes=--


--===============0451091735377277965==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0451091735377277965==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0451091735377277965==--

