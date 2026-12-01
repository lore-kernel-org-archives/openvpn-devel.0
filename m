Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBF2606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GUm52f3d;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Jm94b630;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=F4mjfTSm;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BdUI6kkr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QHiIoSi0jKzpeYm/1ziePn/dOuu1C02kE4q0t6dH13c=; b=GUm52f3dRgz2IPsm6PMKQKP2xO
	tij06+TuN7I9Q4zFsTIcyK2EPGG7PwfvETCNed7RnnGaKENHH4gQbj+ycpR0qjJoO8O7IT2Qb0Ycy
	+35hfPvfAaLOsC2/NjXIZusmneVjxsYbM4y7wGf/d8/Og+WPVPDj9Nbd5SzJSNeWneJE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYC77-000000003JU-2P6a;
	Tue, 01 Dec 2026 00:52:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYC76-000000003JN-18oq
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 00:52:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Dk/kKj/XCoduI/Lw5jaHcTSnqJ2RFNc0j1x+R8tzw3c=; b=Jm94b630pdjKjkEKuirZaeiD6r
 4wZosC4L2KbY43zoSu1W3Q8X3ecrBdEDc5uiiFPbVknMLucqvxIEaoEfIAA2QG2CuMO3KFxjPWcFN
 kX8975p9JL1q6/KrtLePegk0LnSkC8V/y3pvQsp2yX8Zf6Km1fF5hD2ykvbZXVmUO3HQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Dk/kKj/XCoduI/Lw5jaHcTSnqJ2RFNc0j1x+R8tzw3c=; b=F4mjfTSmTn1sJaC16IPkdv8+6t
 W1Tgq3Iw8R1ug+zpVAokDcDLsrLYEjmkwa1fvvLh2m0697lv23/hI+YgfR95nSxQTNWF9jyt8seVE
 mPBl10/z6+CNGa9DfiqRiSSeo8LMGtU0RDq5hDZ03dnQu9tWCIa5sjeAMljCWtqR7g5E=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYC74-000000007sv-1Yzs for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 00:52:56 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so77752355e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 16:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796086368; x=1796691168; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Dk/kKj/XCoduI/Lw5jaHcTSnqJ2RFNc0j1x+R8tzw3c=;
 b=BdUI6kkrvYcuDKDPyY8DpbBI3cZ9tE41h9rq3YEzIzLlJ31rpaSeJ8inv66jkixfFx
 7F3O6xYZ3YwhUPMKH3hA+IiXvC6optN15jCJxQ+y5iB1Zny2bXsGxq0V3EfKZHifnHdV
 AbfvN1GIslfuT3qqj+QMTrUFH5CRDguWzM1JtPCVww5YgZWhexNS6XygPlX+HNaMSB8x
 fzUGJ8mib3hBN2sVj+AULUkFnz225WR0KKPu0Rv6vrPx/GB5ml5XR6ClDhgDLyPBTUip
 psbAVWN9dkXbfoNJt/0LX41MjJg06xhsBvNUd1v1AdioZUpbvxvMI7ONe7WruoOP2WaC
 QZWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796086368; x=1796691168;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Dk/kKj/XCoduI/Lw5jaHcTSnqJ2RFNc0j1x+R8tzw3c=;
 b=dtZH9667lOOfnCeb1j4xTdcAmcpmDtjBos/lK/oLJEMtINhbB/nid8SC9N7Xl3wFDN
 r1F16z8bWioWbAavm95kquypWoM/5mXf9R/CtiJ1TbjhF2Prz7+xoMv8H16W2uwkIVN7
 vu+OTeLuJdJHV3CJGTJRqo8om7qZ/UuNJPvMa3N/2R/afxokH0y3y4tfMCGNcBFJjxpO
 S4xRqZvcBW3025oZ9q6xTevG1SQ7hzpVp9Wg0Sl7idV3HMGh3CE9VM7heMMYxaZJBbNm
 EJjvBDUwcayMIN7AGRjZ/4hF0zo/ePjymZaU3JD3iRFpKpc9+i1jU3YrrNQ1TPza9uww
 DDIA==
X-Forwarded-Encrypted: i=1;
 AL+hErE0R/oiC0Rb5ttdOvmirYU1Umu08Xr0eU1ilKPQUS7584xM8jAU9SokriSXXtIFJBmSpD66uNPWin4A20Zr@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9wTGyOmxMZtOnO9BARHvu5SPS0E4J8HApIG/cCi+zxahZHc/ta
 QZSRqN1GS4SfxS/hBl7YoW6GqddCX/RL+eU/lS+4Om/3N1BMs9adK+ZF5N2DeiVe8iT/fWTd11D
 VXYokgXyGPzaYGJe4d3PtFGS3m8gtwjU/CU2GJlN8pkI5NV+16ykv8h404L190Hvh1Bju
X-Gm-Gg: AZFdTZep2A0VOYL5t4Uf5ddL0W7zW7mKV1uqgRZT83TvNsxU0jRX5S+UC8fdMqwn5ze
 eBQnfNBEFpAvxzMeVaPTumTTIzSPfKz4rqt2wAkgK7BWttKwhTfnfsR+tMqOQurpZvc7P2Ixkk1
 snUeE61y42XCs9mEHOwqoaKi8whvlMSV9eMmsDO0lU336Q1C5FWoFMAJcFeNgiWHYNSJKMIyF79
 AhswovCXX8Rwz8uEVoOFh8tCJp6YtiEhuDxctNS0LGGESzEcY5V15ts9vTU6GI6R1lDvZxkq6Ru
 89LWQ26ekPfWbej5K5oYRMJbxS1hNP0rY+0+3UKj5t3LFU3o1deTvZl216XbCBHpCfBWP0MZRZ0
 sFAssgx31RAWlzO6RSQd/MAJCqQK6PAIZ9RveeYrt7ZoSRdc7OvVKx5okbd4CwtVGS70mujoMFp
 lER9LfpICHYv3l5drebpoGHZCfkYMMT1mzKM3ffVjESaDo3VshsEg25Ng16ZvHyHOZH/itk9cLZ
 X7mntBCZMLgbYIF7nKtJo/sp/9lKpHSfdNv70UfNTB9OFY9b8wqgnJQwwNHazkT8fQX13qFs6c1
 eCe19l8QSjrNi+4lINXL/fQDTwssUvISqXnDekwpOTiele5TmePgiAro+p9I0wjLixS7ZENHvBr
 w7qu5lf6zu8A60O3KvVE2Pqh/A3ZsRZuv9ja6pq+0TIvJFW/hdDq61CmE++a0KlZm6r/IwGEkHt
 iWXlDDwCDX24BzNw==
X-Received: by 2002:a05:600c:6748:b0:4ba:761:97a1 with SMTP id
 5b1f17b1804b1-4bb888251bfmr671570385e9.14.1796086367667; 
 Mon, 30 Nov 2026 16:52:47 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8849e598sm978796035e9.8.2026.11.30.16.52.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:52:47 -0800 (PST)
X-Google-Original-From: "Deri Haerudi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 00:52:46 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Id05f3e4e32aeb806d762858e754adc82f42d4371
X-Gerrit-Change-Number: 2341
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2341?usp=email>
X-Gerrit-Commit: cafe4eab2d6f519bde8d4ebef000ab02a8e66006
In-Reply-To: <gerrit.1795562472000.Id05f3e4e32aeb806d762858e754adc82f42d4371@gerrit.openvpn.net>
References: <gerrit.1795562472000.Id05f3e4e32aeb806d762858e754adc82f42d4371@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1NTYyNDcyMDAwLklkMDVmM2U0ZTMyYWViODA2ZDc2Mjg1OGU3NTRhZGM4MmY0MmQ0MzcxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <31fb7a799a4d8cfdc8341f995604b627f63f9d63-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xYC74-000000007sv-1Yzs
Subject: [Openvpn-devel] [M] Change in openvpn[master]: dns-scripts: parse
 dns_vars_file as data instead of sourcing it
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Deri Haerudi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: abcderyscreenprinting@gmail.com, arne-openvpn@rfc2549.org,
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net,
 heiko@ist.eigentlich.net
Cc: "Deri Haerudi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4360089046947473402=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4360089046947473402==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ogmUircCK+0="; charset=UTF-8

--ogmUircCK+0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Deri Haerudi has abandoned this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2341?usp=3Demail )

Change subject: dns-scripts: parse dns_vars=
_file as data instead of sourcing it
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E


Abandoned

Abandoning in favour of Heiko's serie=
s (#2347, #2348, #2349), which fixes this on the producer side=2E Thanks fo=
r the reviews=2E
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2341?usp=3Demail
To unsubscribe, or for help writing mail filters, visi=
t https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: =
abandon
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id0=
5f3e4e32aeb806d762858e754adc82f42d4371
Gerrit-Change-Number: 2341
Gerrit-Pa=
tchSet: 3
Gerrit-Owner: Deri Haerudi <abcderyscreenprinting@gmail=2Ecom>
Ge=
rrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: Heiko Hund <heiko@is=
t=2Eeigentlich=2Enet>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>

--ogmUircCK+0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Deri Haerudi <str=
ong>abandoned</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2341?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap">Abandoned

Abandoning in favour of Heiko&#39;s series =
(#2347, #2348, #2349), which fixes this on the producer side=2E Thanks for =
the reviews=2E</div><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2341?usp=3Demail">change 2341</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2341?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: abandon </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: Id05f3e4e32aeb806d762858e754a=
dc82f42d4371 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2341=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Deri Haerudi &lt;abcderyscreenprinting@gma=
il=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-CC: Heiko Hund &lt;heiko@ist=2Eeigentli=
ch=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--ogmUircCK+0=--


--===============4360089046947473402==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4360089046947473402==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4360089046947473402==--

