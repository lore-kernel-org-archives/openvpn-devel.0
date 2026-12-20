Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E68A606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 07:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JPUp0v3/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KdGQ2fiT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MvCmdSnD;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BnD4435x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hyd+qbqpNF5Yl50jOFxrj+SDy341OYGO42POU7+NnT0=; b=JPUp0v3/IA8YxWNlcF0RcMqWYE
	KCtir6izEOOgUpYUZN5x0gzAlBlArgtnpUiLvNAp6f97Y73hTYnvEMMr7FARdsCCDtr97hfdq46JX
	iQvkrVkTFOtiu6c8On1IV+PDIWkh09fWQKhqOkXlarRIJqT6gw7cjT8gisswsM97Hgik=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfBCc-000000008D0-3jk3;
	Sun, 20 Dec 2026 07:19:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfBCb-000000008Cs-1ppH
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 07:19:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eHis2isd0VKCGQ0QNRESWK0ZhLng/wfzZBLTi7CB80s=; b=KdGQ2fiTtb8aUQpbVKZK+3hMg0
 bPlkm9lPaHlzh72M6Qv3hofOnsozxDDCG7ThF8vR8NzGK9sdsyPXRNYj9szSI77nbV8Ifq2ieuc/j
 gpEeg+em90oAGRDYgLSiIDWchLejgWA7XIFAmvUVwPr/Sb3dVMHNM4hhBTIjFatba8jo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eHis2isd0VKCGQ0QNRESWK0ZhLng/wfzZBLTi7CB80s=; b=MvCmdSnDOu7QUBvJpQWWiq6nz5
 3ZhdqUSxRllcrdVNPvY1VuDdmntm42fb5PTr+M2ot+1Clt8oifVvEoM4t7WJpsFkuamBYPsDig4mn
 18/6Gb6T/GKkHnDSJPt9nc7c9eITf0NvJU9dKZhrz3FJXwuabXDqSXKrR+GWmhT1Cl+s=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfBCa-000000008ED-2QSU for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 07:19:29 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so28013475e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 23:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797751162; x=1798355962; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=eHis2isd0VKCGQ0QNRESWK0ZhLng/wfzZBLTi7CB80s=;
 b=BnD4435xgEMSlqnzX7XfK/AOad9SP7BP2do6Dl83Gtom53HllRzvia6hcZgatbHHxZ
 tyx7PTGtue2GyvOYnPxQzUuU6rOjf7o2o0axWiDRFlRHRrLnZK6HeaQ0v2DPxtE6H5kG
 67gy6TPKmcBwwWPLDgElUhXEYSgUoMajKjRxYYkx6ZRIIT4ehGiFwD2NFU6lABGnv4Yy
 ADAx7ic7ihmxgEz+49YY0vg1oIKnCQUiCP63XLJdy57/5WHZ02TK3yFnpWuWC3xn/zEW
 S59/JX7It04JfVI9MKP8TBsuPDaesqNLkxf3Y9YC4nQiAwKbMhy50+S3JPm34qDu0Kj4
 CffQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797751162; x=1798355962;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=eHis2isd0VKCGQ0QNRESWK0ZhLng/wfzZBLTi7CB80s=;
 b=Rs8t4NlkQZ+8/BZqINWBJY9XWmuQsm4AxZ6YTBvKeyX3bf9uuu6aPfr1CNM+Ez9/l8
 I/wbtujhFu5XEdvLaZdCEtpAOv8MLEZIem7WwG/dPrjf1ZVmDg91QVfNJDrrSh2rugA9
 mLwINgJER+52+i1z8ExrUPL4LdtB1KqGydVcCqD61ZmyLPs5t6MgUSsNPHmnovu4u02m
 ronincgirbxNyUlnVLP+/7M9Ttb5iyDTK8N2vYl+mUwbtia3gl7uLFFHs3CraLFRQej+
 Xo479hScu4sSHh9PAbIrgaY9UDFvYAelht8T45E65/VX9QIUGRfPz76aOBpf0HVmofDp
 FARw==
X-Forwarded-Encrypted: i=1;
 AL+hErHvauI0wghYCZEY/7QUaBDvc/0f1LyIXNR0kCgd/x0e9a1GvFHGtUqsatWjHJo/oGLOB0zq6sXt677vE2mA@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFOWqHvzks9Ytk+Jc40BbMlbFapmRFHR76QumYhKfG7wiQBZ9s6
 3GIaoAzrFSQdY0PHZol2ZFu1L2iMPbEzygHCYb3EqM/3xV6ApIjfezA8npMHOURH+TraVJjvOqQ
 nLJ9c2xBWon70o+w7yRsiXE6IcsSxd2K2bstqOkP4pyEFQxlG3teI9PCZy6rhzpUP9r5d
X-Gm-Gg: AZFdTZee/ZaS2H4YhPlLwNuTBqnCm4ST7c5xCzWkB9TTDzzxXCkj/05tdWNPCg4vD5l
 0/9l7UmmZIowjz73jJYnxuWjaWumvEnQGAH2rDv8tg9bn9oVLoKq8j2JDmgSmAzQRr/cTsFGhg2
 zwd/fvdp3e9w4ENjtn3G2azS3gsfFXXnqOEdlNuFjtw2T1SKZghDkdxo8SJp7q4MUY57Tp8NrK4
 sXo9UjREtVQs0Ag7DrrJ58oh3OhwZzd4L1JK8sRtF/9Mn6SUmbk2EJFlYxofSsjpTgJXbYyoNTb
 lpzYWY+7IhSCBlAswhTxJeX3Ep06rb728wSXRClvecSMQgIk8FJJ4a6LRDPWlBqskUnyunFa+eS
 8G0/a5SEHLoxcq+E0f4bSw0W+m9PSfBfn8PzSa06H8DYDq5XFgv0r6oomTUem3hhy37Y7j24gQv
 sUNZyBVPVrRsin3D4jJANNH3Vv9MHnOJNvNE0fnXpfG9q+sjN3pRe4CtrJfC/ZebRZyyHk7E3Ba
 zhrTZHsZFYNi1mo001DumvCakl6NI1OSxCNqXplxzjMwcP0Oig9uHgs4tqOeSF/ftC6ehtjqgL3
 6UdHZB+3Q8GjLdJ/V71YY6T8CnWVblX12yS3zn1z4xaoAe/AKeymiMpAF07iQfU2yi41yOu5vhO
 nLXHbpWw9h1MnOlyjCanlHcBO7JwxQurn7wNx0SqngjG7Re3dmUiaocQTkAud1QBfi4MOPUjiAs
 L6q3JxVyQ4Aj6Se789Fbsj6FnN0mPgm6+f72Z5ow==
X-Received: by 2002:a05:600d:10:b0:4bd:bcf1:8f7f with SMTP id
 5b1f17b1804b1-4bdbcf1932amr10345155e9.19.1797751161921; 
 Sat, 19 Dec 2026 23:19:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101d0a1sm101756285e9.5.2026.12.19.23.19.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 23:19:21 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 07:19:20 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: 12c104bae3f3f507b8e647566eb1535db4aa9f3c
X-Gerrit-Comment-Date: Sun, 20 Dec 2026 07:19:20 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f1748e5c9ba595fa1e24c5b79c7fdb03af10f5bc-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfBCa-000000008ED-2QSU
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Keep credential,
 key and config file contents out of stdio buffers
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
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3937485665039720812=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3937485665039720812==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6SBENvHQV5k="; charset=UTF-8

--6SBENvHQV5k=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

R=C4=83z=
van Cojocaru has posted comments on this change by Hansaem Wi=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change subject: Keep=
 credential, key and config file contents out of stdio buffers
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(2 comment=
s)

Patchset:

PS3: 
> clang/asan builds fail running the password testdriv=
er [=E2=80=A6]
Please build on top of patch 2451=2E


PS3: 
Please build on=
 t



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?us=
p=3Demail
To unsubscribe, or for help writing mail filters, visit https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ger=
rit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I69b33fb29ea91=
fa010430de3ae357608fc780ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 3
G=
errit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-A=
ttention: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sun, 20 Dec 2026 07:19:20=
 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: G=
ert Doering <gert@greenie=2Emuc=2Ede>

--6SBENvHQV5k=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>R=C4=83zvan Cojoc=
aru has posted comments on this change by Hansaem Wi=2E</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">View Change</a><=
/p><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; =
padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"marg=
in-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448=
?tab=3Dcomments&amp;usp=3Demail">Patch Set #3:</a> </p><p><blockquote style=
=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">clang/as=
an builds fail running the password testdriver [=E2=80=A6]</blockquote></p>=
<p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;"=
>Please build on top of patch 2451=2E</p></li><li style=3D"margin: 0; paddi=
ng: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2448?tab=3Dcomments&amp;usp=3Demail">Patch Set=
 #3:</a> </p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap:=
 break-word;">Please build on t</p></li></ul></li></ul><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">chang=
e 2448</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2448 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi=
 &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ed=
e&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gma=
il=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Comment-Date: Sun, 20 Dec 2026 07:19:20 +0000 </div>
<div style=3D"=
display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> =
Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-Reply-=
To: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--6SBENvHQV5k=--


--===============3937485665039720812==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3937485665039720812==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3937485665039720812==--

