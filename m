Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C94F606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AQkJYfHB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dPJnyht8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WM8ovURO;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=O539JY1K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BCBTwiEbI1YOp1YmOOrRSMqrtyz1q+CmaU5mm5SYkH0=; b=AQkJYfHBuplDPavlMu7yJzNnMW
	eD5q4OVlUN2LVp4FsRj5nSrdiRTVQjRZXuke/uwdw6yvreBJCAUGgPykUAUNgsEEioNOopKat6nBy
	nUUBUk8RO02PoFe3QfmiXwYpl6NjZ1HGWGyZJrPPZC5jiCVI800rR4f+Ue8R3ft7VnAc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZSnt-000000002ze-0AoD;
	Fri, 04 Dec 2026 12:54:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZSnr-000000002zY-1yBa
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 12:54:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/tvyf76k1/oT0DO3mir3cctvdhLyXlhIOdva13fckK4=; b=dPJnyht8Qu3+oZjqZzEHSWainu
 FxqnhNbfM+qFyhQxIfc9ywazgUZgoXYa4PEXSG6rYKorTSJn4FCPqNisMOMHdLJJD2wHFu4Q/CY9b
 v2Syus4lAAxjtMaKoSJihKfA+8oitqoA3u0aZKx0eM8gdr8cR/7pwlvEmAg06PFZGFsA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/tvyf76k1/oT0DO3mir3cctvdhLyXlhIOdva13fckK4=; b=WM8ovUROOTv5O1hMGg8Ngk2q6z
 goEYpCYt1eceFQjcVg7F8a/X9Z+8qyUAJM9K7/0vjAEvwJ1MD2iR4b0gAkqVbv4ey7nwNbuzbbcqT
 12ThU2aSTvAFxDoUqISC7rHdbxLMMkskvxqownX38QtiVS1YUe7+24tcWFaxfGfNXdyI=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZSnq-000000001XB-3jXg for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 12:54:19 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso1000592f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 04:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796388852; x=1796993652; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/tvyf76k1/oT0DO3mir3cctvdhLyXlhIOdva13fckK4=;
 b=O539JY1K7HsbRpiuJgr7kbiin0HDdhhYBzi4HQzcA1kYyd0Y5pua11sThU640KMnAP
 wEPH5qMGJVGEzG2zywvD9gNpyPfeMgOzdFjXiXbcaTqTR/UL4JKotXSEW4/MSFXjxyUC
 UyO7n3oEljivVanEb08NCseT4+TJxcw095Ix9gHXyn7gsOngiElnOd3UJiR9yIGjGv5c
 qnarXy8aqfJnBbjYA4LqaiBaQMtIvNeFzUy75Oiv5cL8mBqdFqNhlJrNBtYLVL9neR5k
 +AixqN8YKFwmN+bjxJqTy9TA2wNQGIGs2WEPI+R60A6MGeCDT/3Ep47dHgOVxCueGDUI
 Enxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796388852; x=1796993652;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/tvyf76k1/oT0DO3mir3cctvdhLyXlhIOdva13fckK4=;
 b=KHr3RC+SXblaZgc1TEk/1OPZ/u5zaES2ocX3QKB4aIQ1//PxtvLivFt+5pPfyLKi74
 G0Kpi2E+9CBXhP6ZRm3Eaj92AYyxRL45Ie/RX+7Vvu6KOMkCM+SpGy7bw4oyaaOmkxbw
 yLZjUZ+rS5v5x3coww3jvbGZVtGGzDg1EpFKiKKMz0IIukxaK2hyDlKYnPuqe6LGCXGZ
 6yqXd4pdVO92+WdDBRDzXB3K4lT9ojFmBRwlg8I4Y3bH7nZqNxoIyNF4TQ+W2ShLPijt
 /KMwzV40abACTelMEcO885GmK7uspEJMvRHKr8omslXovN6wxbAqcuJ3KrrgxhMhKLJq
 zPag==
X-Forwarded-Encrypted: i=1;
 AL+hErEPtYi+h3py9TmePXf/yW9tao1JE+ugNu7X2fiaDdV8aJJPr4BCZMsvx3dXHHxQe2ATjIqXyBjTZ/4mOC+W@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE9GYiBvuHD6Kxudhel2LcmWYhk9hgJQYTYnYjU1maV7RvV+s89
 2HBDAMwVekZhYUX2DM2g+1Fjitiz17s4XgCRdJS9RgGZ+kCBeRkXfF+HRwZsgHBnBU5I2O/qWUK
 r6K13QgqrBLjgFvxDV5L2erxK7nceC1mvJzeKh2K1ScTUR6dZQTCY6zeNhz+2/0MtAdKGMPEwYA
 R0+VQA/g==
X-Gm-Gg: AZFdTZeqF7hg/4UgkdK/njUIpUBqxe+Wfbsj257+bcqe4bV3iO0CrIWQ8OP5kvXMSZK
 0bt8NDCrfjLyQDDFouln6vBTLf74V+M5GZfoVO4sB9+/ZUb1/QDy1H7oiGxShA2H+3iWLrhuKe2
 LJv/DM+jsM0piSb+Gl19hBBAxwz7J91tc+2PlakuLIZkcGsXzIXONS1wOUzWbZq1W7I1yWEzHtE
 XB40tQVOqAo4AHNf1/kqRNdbIfsiDfiY69xmoyzLA7q2PLD7/9RYYwu7Nvrx6M0QjdsjXv2ilaf
 saB0C8sobLa76KCznQ5ELJvROzNmLYS1yXM4A2ltDS6cWNGgDNTHqHT+7K4T6wROYjrlJfMwkn2
 BNpuzh0b9h6U84t4AOefGhepeKu1Yd5J3KfyjbK/yatxiwOVwVuplZFAO2PZEa1xzyXJbwuxoM8
 eBSj+9j4BaeSDSRv875mzdB4fxpoaW0UiEaITj93yg6CErpc53QT5uaHMfW3V/1OAXfWHLeh+9t
 VRIQl7165MwhB0f0OYyPDRGo/22Tc9Q9c7eIj5oNOpVMXFKdAFDAsiYWiA5Em0by2yV9eg4dI9q
 I9bqxaceLSC9N7UXSF5lSSYZ2h7+wmXE17MMuoxG/+t7TNdfEZdxS0msttl5NZDeNYjatfvdcgz
 ynM0fAz8zxl4I79KzyQLIXXBZoTggs5pclZe8//dEBymY5FwLAfQ7rB4GjrPwQQr5fkKMhWe5le
 8ppFrFFob1IPCxTQ==
X-Received: by 2002:a5d:5f46:0:b0:48e:5cd4:aa60 with SMTP id
 ffacd0b85a97d-4d1ec0764bbmr4046290f8f.42.1796388852200; 
 Fri, 04 Dec 2026 04:54:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435daf3sm5138453f8f.49.2026.12.04.04.54.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 04:54:11 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 12:54:10 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943
X-Gerrit-Change-Number: 2407
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2407?usp=email>
X-Gerrit-Commit: 3e92124c4b8b2e7952a61cfd36054e13388ed662
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 12:54:10 +0000
In-Reply-To: <gerrit.1796317239000.I544c4fe0fe5a903b12332c9d67370c774f35b943@gerrit.openvpn.net>
References: <gerrit.1796317239000.I544c4fe0fe5a903b12332c9d67370c774f35b943@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzE3MjM5MDAwLkk1NDRjNGZlMGZlNWE5MDNiMTIzMzJjOWQ2NzM3MGM3NzRmMzViOTQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5bdef0d7f6c27d183a0937f5fe03a6662bd68faa-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZSnq-000000001XB-3jXg
Subject: [Openvpn-devel] [S] Change in openvpn[master]: GHA: Maintenance
 update December 2026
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============9152844399430876454=="
X-Spam-Status: No, score=-1.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9152844399430876454==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="FB9GzCoxQzk="; charset=UTF-8

--FB9GzCoxQzk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Frank Lichtenheld ha=
s posted comments on this change by Frank Lichtenheld=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Demail )

Change subject: GHA: Maint=
enance update December 2026
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E


Patch Set 1:

(1 comment)

Patchset:

PS1: 
This is now s=
afe to merge since the CMocka 2=2E0=2E3 fix was merged



-- 
To view, visi=
t https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Demail
To unsubscrib=
e, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Ge=
rrit-Branch: master
Gerrit-Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35=
b943
Gerrit-Change-Number: 2407
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lich=
tenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Comment-Date: Fri, 04 Dec 2026 12:54:10 +0000
Gerrit-HasComments: Yes
Ger=
rit-Has-Labels: No

--FB9GzCoxQzk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld has posted =
comments on this change by Frank Lichtenheld=2E</p><p><a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Demail">View Change</a></p><p>1 =
comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin=
: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom:=
 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2407?tab=3Dcom=
ments&amp;usp=3Demail">Patch Set #1:</a> </p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">This is now safe to merge sin=
ce the CMocka 2=2E0=2E3 fix was merged</p></li></ul></li></ul><p>To view, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Demail=
">change 2407</a>=2E To unsubscribe, or for help writing mail filters, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings<=
/a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div=
 itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction">=
<link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
407?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></=
div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div =
style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displa=
y:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-C=
hange-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943 </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Number: 2407 </div>
<div style=3D"display:none">=
 Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@=
lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Comment-Date: Fri, 04 Dec 2026 12:54:10 +0000 </d=
iv>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></html>
--FB9GzCoxQzk=--


--===============9152844399430876454==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9152844399430876454==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9152844399430876454==--

