Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6FE606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Uu91w6b5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Md0/HjTv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bBipZq2V;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=O2g/KigA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qXEYlKqWBkpiYn8rgk+J+w9WaNCc+/Y4T6AgygwRkPc=; b=Uu91w6b5nhUYVi4xuYDD4Vq6H0
	WlCGsTOGHVx+in4B6RjR9jJM1HAp3LIPoUXmF08IKtA6hgis1thWhJQOGeXaK+xUouolDnt7U+W6l
	+QZ+dWKTSGet2zfn52XolX+tPoE9rH7mr+fP5DD4n8ljBT7zBoZ6hTXzVarZuO63X4Jc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYRRz-000000007wX-3baI;
	Tue, 01 Dec 2026 17:15:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYRRy-000000007wJ-11fk
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 17:15:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jup8ufCnn6ZE7Lpn7fqHv0hCwLTVQcs2i0VZB+P+XO0=; b=Md0/HjTvKcpcj9m8GMLo0L1bl2
 OJ2rweeKLVKpyhnVRrzjRYcL+TLC4XEzn5fpzZqCeHVGym2mIngQgpUnbnMz/hoY6P0/QQukApOZh
 ac2GpljhRE+L3ZWL54kRwme1ZTzj6rzICqziJkR6sVKVpJbDWFldzRfnmsjhLBOeHbIk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jup8ufCnn6ZE7Lpn7fqHv0hCwLTVQcs2i0VZB+P+XO0=; b=bBipZq2VBEGkEBcBlSfgJBOssw
 5DbQufZmJEZjrlImuVs4sBmcl7WicXaThUin2Ft9Kdpun6Og6GggQEDAK/YQKeoCSol2oYa6S3HC0
 h9JSeI2lmnQ6nEZCKJSmPbqqGqwIFxcmjz/5AR3PsuDPMWTx10ylI6g6nC7iz8/koMU8=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYRRx-000000005gL-1Rq2 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 17:15:30 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so71343715e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 09:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796145323; x=1796750123; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jup8ufCnn6ZE7Lpn7fqHv0hCwLTVQcs2i0VZB+P+XO0=;
 b=O2g/KigANn82BvFQID7bOVy8i8n8Fd6TKFQlYeeSEsRuZo3MM2td2sUv/ysN0PXb/4
 /OwFZFh5NYXhprSCTizG1+tR2+rq5PSBQt8n11v/60HX9UUcU3Ohy+27mAn+gM/mWPIX
 8yhow/G5PWdSx1d4g41cX7lMX9+aD+Oia+be1OMRaoxzQWaKLqSWXBLqVHslOqhWGVh8
 EeiwW7tyJ+zDu5595Mj4dY7KSQ0EyH7NqTE1RTaVZXHIeqUqJeImCXHAvYZQLLH+A4/L
 EvfncsWjWVnGsK0aUNQYl/QzqMttbosaIIQWXW/nZN5/s7LHaMXq+yFH1hNNM5hFoDQs
 HpkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796145323; x=1796750123;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=jup8ufCnn6ZE7Lpn7fqHv0hCwLTVQcs2i0VZB+P+XO0=;
 b=rhybGotRCJ6ino8nT4aD5gc+xuusAjalVASma28/Ur0TCvHwFtkwEErO1zu4EC9kLX
 0F5jvqe2+mgprHwQiXbcBIpj3tRBcsqnx9KMaJ3pNfHs1Br0M7JkXu6WF1dnsKug1e4x
 y4GgH9VzMNqc5fHRcL970bMZj1CCirnAKQzQf6BIaP2nnJsD+ZOIbgNYOceZwvRn/ofw
 J7TC6PXEeHMOf2IRyWbI1iyf4GyrK3n78Wg7J0Q+O3XBYsluVUbeuITGLQlhltzyPnrW
 1sr5upciadYh++m5P52hsMFwB0KC/pNwgdRX/fWAI0+BPm0IsoXbrp3ZLIuXhDfAaYr9
 Dfag==
X-Forwarded-Encrypted: i=1;
 AL+hErHzMBsX8J+bmlrqrxBl44aPTAbErhUtlFrJ6qMBX4DLWJQVWP/VUxWy2C/Y1wkFYtlcTAfRSohhkxtbQeSB@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8dE+57TuW5vfOjFFR+A6iOtoKK/wAdk6az1QW3kE7EorMpNjyd
 d4jNuCEGC3C9PzncQp4SBYFX3TDq7YRcMyoQ4RY9fkKWFH1Cxuml/paySbYQsoqBFmlHWiA3YXo
 wrJurSFRjxgnXNc5ti+thg0TAZFNB8wUAtPSt6woHqKmlSiadxr4yBahkM58/O3Q2TJ9I
X-Gm-Gg: AZFdTZepQ3DtUjmlMSdBvXazHNeaTsZY/JfldNycfHw94M4hAMDxVHWdvUnGpqdk2i2
 JcjdlbDbpOdaGkNfi7njmnCQ9VZNWJwK85J9B8fREcC9SkSwHr/7KF4ZGRL3OKlb6+I8gspsZ4I
 /WlG2tU9yYvd2CDmq9b6tVipz7A4rKz7kae13n+btuNk94rfmE0WRuWqpJJQLa8lL17S0dj6pXL
 Is+OFh1WranL+sSiGgSoDv3V4eAPN4wsKk4loizDUTr/lwa7nxldrj5kKnHpeLmWea04mt5m/uX
 1NKMTgUGgHa6IroMWvvqzeCNjtMjSulPFtBPgOq92D2Px3qGPOUA1LkkZsx5ZfmmtVRaXtZSa8t
 25VTQ4O0sSLoGr/DCoFjlcxsFTxGel+q1WalIjRn+4y+fSQCDUqACUaVAnivXOK6dmjYE1d1mw0
 e+YxOpMlHHaf5VzBOq6FAZHfs7lSfmbYuUnXjVVAfOPzSXN51GTtVTWehDdkmSdFcvvPuMklz5Z
 sn7M64mU66oIvS1NH/bi+2q0et9fN7plp992JLqbtVt32bWQjSgNHIWlg50x4s2cU2acTC8E0Ma
 OGxP00jPpfWxWZP1Pjubk+jD2DVUkKvg5YZBTuBJCxi49XfYAv4xGjuNQyZrw4iLL4cNXHNDuwE
 PvTPZGZ+pXUs53iI+stoSC5Ujpf1TG6v1QIOJn4nBELDBZ+w/FudN/IDZRy8AK1VIiP21hbogJ7
 ek79ArpyQuXaG3Yg==
X-Received: by 2002:a05:600c:530f:b0:4bb:781f:6067 with SMTP id
 5b1f17b1804b1-4bb887e21e4mr737881805e9.1.1796145322547; 
 Tue, 01 Dec 2026 09:15:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88442995sm1085785645e9.2.2026.12.01.09.15.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 09:15:22 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 17:15:21 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6
X-Gerrit-Change-Number: 2379
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2379?usp=email>
X-Gerrit-Commit: c091257ee0a9cbf2c459f031e88c010e314d89cf
X-Gerrit-Comment-Date: Tue, 1 Dec 2026 17:15:21 +0000
In-Reply-To: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
References: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkllNWQyMDllMDViNjg4MmVmNjc5ZTVjNWQ5NTcxMWM4ZjQxNjUxNWQ2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d062db7f1e74b1827c1af25e87f07e3ab1ced407-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYRRx-000000005gL-1Rq2
Subject: [Openvpn-devel] [S] Change in openvpn[master]: fdmisc: Avoid sign
 conversion warning on Windows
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7400959299519213757=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7400959299519213757==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="fFrr7CwVtUE="; charset=UTF-8

--fFrr7CwVtUE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail )

Change=
 subject: fdmisc: Avoid sign conversion warning on Windows
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2
=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-=
Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie5d209e05b6882ef6=
79e5c5d95711c8f416515d6
Gerrit-Change-Number: 2379
Gerrit-PatchSet: 2
Gerri=
t-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru =
<razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esou=
rceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comme=
nt-Date: Tue, 01 Dec 2026 17:15:21 +0000
Gerrit-HasComments: No
Gerrit-Has-=
Labels: Yes

--fFrr7CwVtUE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=
=3Demail">change 2379</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2379?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2379 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Tue, 01 Dec 2026 17:15:21 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--fFrr7CwVtUE=--


--===============7400959299519213757==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7400959299519213757==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7400959299519213757==--

