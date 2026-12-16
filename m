Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219EB606A320
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VHF+7UO0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Lj3oTpJ9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YpFZSkN/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Mx3RYM7J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nZsDxMu2atg6DshX254rQE2WTlHq0dM5idBnhUODMmE=; b=VHF+7UO0dyDn4oGkq8qGk4kQMY
	iOGva3FO2ftoHDTI/qgDK5AbuSRZg1iGQJVhtRSZhAfaPy8GDWYohHsebmet/oLYwxxDzIm4vwt8n
	X4G8cB2QJitojzkdNGdjMMxS/+bACSkGOKwmET33NauIOzJ/c+eOVwQ4tQiTrzeLiWEU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdw6a-000000001qG-3bf7;
	Wed, 16 Dec 2026 21:00:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdw6Z-000000001q9-2UfU
 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 21:00:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+FRhXTRZ4JnW71kHGwNmm6RUX/Sw7GYW75xrpJJaVpc=; b=Lj3oTpJ9dT/5xB9CTnf3zOHUXY
 3nCRsY6bcitMurlpRBU0FCk0OeW1r99cs68DRDrQDDPf6vRogEpct+NW3ZSkNDPn7pT3pzAJOrQfh
 NoyNFdNXkS5sQvMgY9INxPV9EcCHwKczY+0M1IAppZaoCI8o9XobPKgZdkfYBLAnXMks=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+FRhXTRZ4JnW71kHGwNmm6RUX/Sw7GYW75xrpJJaVpc=; b=YpFZSkN/UZPmIEqZmeUKTiXuDJ
 9UKopKwF/Yfv+uIE12GY17CQmODcdtNqROIlVP2HErnL3e6MDEcQ5629R6zBhRc1QC5Yb5goFbaRK
 M7GxJy9cRnFWQlyoeNCSuoy8gOA2mf9RE4lP10oX0BHEYGGOdVrerUynrxyuC2awXAQ4=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdw6X-000000002h9-3xwF for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 21:00:07 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso697195e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 13:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797454799; x=1798059599; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+FRhXTRZ4JnW71kHGwNmm6RUX/Sw7GYW75xrpJJaVpc=;
 b=Mx3RYM7JBMYFe/ascLRKPQlWq2r4ZWiHQOnnvhKGMqkYR+81puC1DWmD9PRo/5rZv5
 ah0VU+saU459JVRDj+j1iNvDzi9DN0AcUhcvw+y67qrK2C298KTe2BKb4RyXEuxRqBN5
 0iadnvELzZcDh1VSImwljaSh+GNJsjrS1e31EiJXbc5Kv9knHUvMHPs6f8tVJytpn3Hp
 fNBZFrRFOIEfHjJ1Z/U8ckHuAChHJ53KvnlfBNtQKJXkDDVpE7VxE6b6Mmyblih5FHtx
 TnMz9E3RiPbo/TZr7lYk/cmZD/dxqXi9nJBSxttzpCJCu8jw7YFcK4276T6z3Iicqo1f
 qVZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797454799; x=1798059599;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+FRhXTRZ4JnW71kHGwNmm6RUX/Sw7GYW75xrpJJaVpc=;
 b=2y28nO6ScbhIcKHQH8cyN3ltz9QhUx3s9pxlCdgLwJtgKx0Ik05m9qYi4SHEqNpOoU
 M11O476CdRyJScLgbWVmwuxutoxbYuuUxlxRQSbh6QZ54wqIb+fiBxp+A3+eu22YLP7Y
 DYQ0aQSH9ioVB90tpi3xRq0H8y92E/9GC1ruYWjFc4KKAvOjw7GUaXQ3pbmB7Eav+FQx
 g/C8Mvquh4CBQktHlXqPBTrU4FnGuC3V8Ee1DiPjMGU0IX/ZLcdFNXZreH0Vakh5Pfjz
 Qo0iXKmrKeb983p3smIa3qDlhvInC/ex/qO6NsQ+fEDOqREwzd46KjpsE6pZXjQO27dI
 uZsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG/5npMEYCCtNONSVUXB65xvwEfpWyDgeNH0Jg6VyiBd/aafdW1zYl1HjSiBeyRvXE7/nxKrAivt88GY+pq@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHpp+ip59Sh8QKZ2v7Ccij6PtxX6ZjeZW8F3CBoGGlLTquwmsD1
 6vc50vX/3zuZGf4QBoAYWKBCHicyM6qgBMdIwsFQmN8NMH/LN8kMYM7eKY/X47Vd8ScFUfUN3x0
 P6Jf/cUQzY88eYWA2JdVLCgzfm6hNGlo6xCWcIZzaYqci4whX+5Sm0FwUdGu8GB4O0Gdw
X-Gm-Gg: AZFdTZfW32HCgFtmGXdGOfWOk4kUdW5XnOPEyEleOpnlCcTI4aE2goAemZgvRNTRb3U
 YeHZjegKKIYdaqkjo4CBxb+thUGvbC4mS5ivkYCJJ5gTah3ar4Ktv71xzTkx6397dDRxuAGaue/
 hsXo5oCv1W2IZ3uwfdn4UiPFRYIj4DwKC3bLFvwgiFAxZbADCOFyuTlZmIwSc7YoD2bwPNKOLgB
 PW2Uso4VebuGGA0Dn0df5Nluc/ZofNy8vZJK3ssE7z5OolFe163c4fYAL+KPAQqzoHDYd+yIWdT
 8V4iyfBSM/27b1pzMn0zEq9fkgNQ8qCN+sMGWmKT+KsCjD+gpBinV8JJ/xvFgPeV0XGG59pmCCq
 MnAbFVMj5HA3hQ9c2MPnMXvVrSypCxCStmUp0Fs+sOeIXd18bv/yjQ3D/GnqHwyUjBOLTRZRVA0
 Hd1/+4HcadSxgImD2YEpnH2O4EZcNbu5uYaeXG6+SIf7KrdHQH3qTcNiT9JydZuAZKfSy460oYR
 He4gipemlXl3yfLZmj03hKzAVTd5GT3V3BNk3c9THTc6BGxb7bQ71xrLYwlZ640X9/yUqcxunIy
 y5VeL2lqzV6WdHBsLq/TTXBNeEF0xlg7m9zrxnPXb+/xDrWPPlAFhAizkeNOLk5sqP7KorfHLNb
 V49/SS+OsRoyHd/1Hx3ZgLtsuWXyljFein+86QfZ+fuWdRiPBcg3tm7cfguA2dcmX0OCuq9YmK8
 eIlukqSO8gfkMYRFGxMGqz0LoE2VF+lIHB/FQVrA==
X-Received: by 2002:a05:600c:310b:b0:4bc:3b44:deab with SMTP id
 5b1f17b1804b1-4bd92e699b2mr77230715e9.29.1797454799044; 
 Wed, 16 Dec 2026 12:59:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e7a7sm8018984f8f.17.2026.12.16.12.59.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:59:58 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 16 Dec 2026 20:59:57 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Iacc6096b5765ecbbd2216f4639ad636b9923198d
X-Gerrit-Change-Number: 2444
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2444?usp=email>
X-Gerrit-Commit: 190590042ddeec9daa4058e8a2fb20ac23a6c2f3
X-Gerrit-Comment-Date: Wed, 16 Dec 2026 20:59:57 +0000
In-Reply-To: <gerrit.1797454241000.Iacc6096b5765ecbbd2216f4639ad636b9923198d@gerrit.openvpn.net>
References: <gerrit.1797454241000.Iacc6096b5765ecbbd2216f4639ad636b9923198d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NDU0MjQxMDAwLklhY2M2MDk2YjU3NjVlY2JiZDIyMTZmNDYzOWFkNjM2Yjk5MjMxOThkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <52ee0de35d558438e5681c3359db9814d93cbd30-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdw6X-000000002h9-3xwF
Subject: [Openvpn-devel] [S] Change in openvpn[master]: dns: Avoid sign
 conversion warning in dns_server_addr_parse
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
Content-Type: multipart/mixed; boundary="===============8044804258237222908=="
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8044804258237222908==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="a/gS5Y2ubnw="; charset=UTF-8

--a/gS5Y2ubnw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2444?usp=3Demail )

Change=
 subject: dns: Avoid sign conversion warning in dns_server_addr_parse
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Co=
de-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2444?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: com=
ment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iacc60=
96b5765ecbbd2216f4639ad636b9923198d
Gerrit-Change-Number: 2444
Gerrit-Patch=
Set: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Rev=
iewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zv=
an Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel=
@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
=
Gerrit-Comment-Date: Wed, 16 Dec 2026 20:59:57 +0000
Gerrit-HasComments: No=

Gerrit-Has-Labels: Yes

--a/gS5Y2ubnw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2444?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2444?usp=
=3Demail">change 2444</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2444?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Iacc6096b5765ecbbd2216f4639ad636b9923198d </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2444 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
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
lay:none"> Gerrit-Comment-Date: Wed, 16 Dec 2026 20:59:57 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--a/gS5Y2ubnw=--


--===============8044804258237222908==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8044804258237222908==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8044804258237222908==--

