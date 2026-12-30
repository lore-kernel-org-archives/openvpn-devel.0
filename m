Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6A7606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 04:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IwtMC/rs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EoIVgezF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fXmNGVc0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DTTp4qnS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hzBodi0L1w2mScSsIHbEwTgQF6W2TQVCa4zW4IlUr1c=; b=IwtMC/rsWNfV2HOKRIMJJW9rdA
	nVW+evDW9KCiUxp63kePY+qKFaKVxQR2enMAWq+zzjAdp1NKYVZ9ObBVz/s7j9+ezwEkEqYOS5Cx9
	8WTQCDFd16D57RK3OPnVYtPycZauIQZ7x4PgGglBQCTRphSMdr87dakL0BCTpT+OIIOE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xilQS-0000000053E-04eG;
	Wed, 30 Dec 2026 04:36:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xilQQ-0000000052z-2FA7
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 04:36:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZWbGUndhxvvdAUq+y4VD0TnlC5xCtTJNdMOcsvS9J3I=; b=EoIVgezF+0ZeNwrileFRJ67ibt
 cdp73xFAjkVwyGAuwF3Nz8cELzU/h9kbzRPtqI2lypF1pnNBXenV1kVG45DqSqabK2BgBqKsAgxcm
 QA+8B1U0r12H/94EyNcW1TRoGXrhfZBt7KzyyaCRj8UgiCXJZFmd7Dnoc7looHXbisdI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZWbGUndhxvvdAUq+y4VD0TnlC5xCtTJNdMOcsvS9J3I=; b=fXmNGVc0VrIpVsAh9MkINfVY4t
 Q+GLdn7BEPdn8SD21cLZXR8SnA1b3J57qxeGVgLYFd9sLCx5n6pjbA9/BQfhITMWLT6WSTuPtiUX0
 9jQf4ZpmCShRTidFEq/JmS1NLU4/b4H5AG5DVbhdfoJ/AR4bJff/+mBbzU+k63XWSLKs=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xilQP-000000004rk-3uzt for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 04:36:34 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so61780195e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 20:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798605387; x=1799210187; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZWbGUndhxvvdAUq+y4VD0TnlC5xCtTJNdMOcsvS9J3I=;
 b=DTTp4qnSgKDzdJBD5emGXFNqu8b7CQM5OwiMSq5E9DXPGL5gk8TD8fvzbXlNFA4P0n
 PeVIxIoV/NSCJF/J2tp1wkR6gRkz07rCuscRdeZYLD//+oZe5KnYZMDOZisQV6FbfxdK
 cBNBuVEZ2K3kRlRGjr9pyQyCuyqisMJyaV1yXz0E5B++9gELv6mP2X48yKL6HzdJg4NC
 2UyO8KlmSVRdfKlFfoIePD4jz+QZnCWo7RGauVbONtAtd6qd+4uSn+9ycqOkufGeaHEF
 k0H9bNUvWs6Qu4u0xPbkFfctKfZHNHgvV3c4Lfm3OQ/sRx5cPMONfj3swKL00SnIIH7W
 6iAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798605387; x=1799210187;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZWbGUndhxvvdAUq+y4VD0TnlC5xCtTJNdMOcsvS9J3I=;
 b=LzzI/1QDTdpJA4WF3onN2yQJnzCVH6RlAPSiq5jXLLl0B5atljQ28xFID+P5cQoQsr
 AbugwnGVdWcyb09QSv9WcnS/JhUpItShks8Iu9HzLCzRVUF7jmJeDQ2YeP4Zz2SF/Dh/
 Y+VtARUCy6a8Pv4V9hM++xala6xgvtZ2kzax9qNKhl8DZ0xJALo2kdHY1uhFNcVdgwxm
 stEc9t5v/BW/9VtS13ouemqCaSf7M/LZeV9Hnv47mkW47Z6b4AAsf8sRZWvWfTm/bF9W
 eBEzegvvhSWR4yqvOrK91ue3bC2AnqtsAOu/rkyZyqTEQeugymkp4H7NpfckjSR7dzrv
 /qsw==
X-Forwarded-Encrypted: i=1;
 AL+hErEYtTXzJ4CPB/zDIk2/ncZbcJv54PzjoHEGNsYAMqK1jcpiLZkpsIFxReOGMylVPOZw+OUuTutG2sBmvyJw@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEGaJEcUei16C8XGOeC0jXTTMfGJCdy9fH+H16+sTpwqgs6v+F3
 +hT0qyxMlEv83JobxbCaroDLSSIVNqNXieGQJGRA1AQGt10VGaz7PUmLjK9wgXl1koU0iaN26Q4
 KPIbMN8VLCs1UtZQdId6jfZ8HJpDGX8pKAFSXTyjP6vo4+1GEKedcBn5ACQKqnm0en2a0HDdILo
 tYY9o+9Q==
X-Gm-Gg: AZFdTZeqkarqRVaCPcNcHM+CgntOUO4juQNE7Nemi/EboBzZD3jIEt+6fsZJoDw6SwF
 vIus8m91gaVZx8g7NrHyZ0fOkf5jSLDcrJ6hJTsRaygH+ANPqutfO1OB33uaK9Ucd+Gbd6KXKyU
 aPFVs6bdY3xj0V8Nsz6q/9OtqyDAMH+5ShGncI+Lj1L/ZdvFj1h2pGRUtUdlXgpjHqyWBQhob5n
 +sSfEgk8BKIITDe8IxfnjKaSRa5TYZaL/A3CCQpMuniRzpYyyPfMPwXQTLL/sgnGfXB2cG6gR/x
 J+3Yg0r1wSBbvnUoZUlCDS5as76sNzRIluqzJ+9MRT1xFmSiU2QbFZKYBDMbzu+o7J+ZY1HA0eD
 o+GQm5OlU+xd6BEFQl2njtJtHnogn5AmMX0zn0lnlf+2hYpNL8RCUhCOA+Mjc5ZvwYriBRiwOq3
 tOhUhtK0gEdlZHYEvpEjM/h2X+nZMuYjE1u/Q3BFIRmGQGst2h+a0vc4AD6QPeBtAxSy37DdRRy
 KHnL2GZH0sxJ8MM9GfYp50JVcELInzWRY8A+kvocVEpWfqMq1k+tz2vO1wrB39sRiA1HdcUQPRP
 Yj/O6WUQws/Tpb/NRBUplJdHc36mATPKhYkufz/YqhT0PsTXGcKX7RgUJ6n6bgefmLLX+Pia3fv
 5CGn2u4y97+/BKQk3WTjDmedq4DOpAZgbbJxEpQyqoJGuNuqHaEf/f0+sUFVdliOD/loEfe9+X3
 bN4yCFfAIvU4EDqT+EyfdyaId66skIzVbC2qUjqG8=
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id
 5b1f17b1804b1-4bdcf8c03e3mr374605605e9.15.1798605387205; 
 Tue, 29 Dec 2026 20:36:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5598671sm834418225e9.9.2026.12.29.20.36.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 20:36:26 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 04:36:26 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ide614435b233911582577eedb5e8a53ceb5850d3
X-Gerrit-Change-Number: 2505
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2505?usp=email>
X-Gerrit-Commit: 157fb3081cf953c2f31695612764d2cbeaa769ca
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 04:36:26 +0000
In-Reply-To: <gerrit.1798583696000.Ide614435b233911582577eedb5e8a53ceb5850d3@gerrit.openvpn.net>
References: <gerrit.1798583696000.Ide614435b233911582577eedb5e8a53ceb5850d3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTgzNjk2MDAwLklkZTYxNDQzNWIyMzM5MTE1ODI1NzdlZWRiNWU4YTUzY2ViNTg1MGQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bf2babcdb7a55d61fcbed24648a6fb0253d517eb-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xilQP-000000004rk-3uzt
Subject: [Openvpn-devel] [M] Change in openvpn[master]: options: constrain a
 pushed route metric to a non-negative integer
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
 openvpn-devel@lists.sourceforge.net
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0636251655160823752=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0636251655160823752==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="7aWiDykoELg="; charset=UTF-8

--7aWiDykoELg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hansaem Wi has poste=
d comments on this change by Hansaem Wi=2E ( https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2505?usp=3Demail )

Change subject: options: constrain a pushe=
d route metric to a non-negative integer
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

Patch set 2 rebases onto curren=
t master and addresses the metric range for both route and route-ipv6=2E Th=
e unit tests are new in this patch set: the route suite passes 6/6, and rev=
erting only route=2Ec makes test_route_metric and test_route_ipv6_metric fa=
il at 4294967296, leaving 4/6=2E make check passes (17/17 unit tests)=2E I =
cannot set Build-Request myself, so could someone add Build-Request+1 to le=
t CI run? Thanks=2E


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2505?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: Ide614435b233911582577eedb5e8a53ceb5850d3
Gerrit-Change-Number: 2505
Gerr=
it-PatchSet: 2
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Revie=
wer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <op=
envpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 30 Dec 2026 04:36:26 +000=
0
Gerrit-HasComments: No
Gerrit-Has-Labels: No

--7aWiDykoELg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi has posted comment=
s on this change by Hansaem Wi=2E</p><p class=3D"blocks" style=3D"white-spa=
ce: pre-wrap; word-wrap: break-word;">Patch set 2 rebases onto current mast=
er and addresses the metric range for both route and route-ipv6=2E The unit=
 tests are new in this patch set: the route suite passes 6/6, and reverting=
 only route=2Ec makes test_route_metric and test_route_ipv6_metric fail at =
4294967296, leaving 4/6=2E make check passes (17/17 unit tests)=2E I cannot=
 set Build-Request myself, so could someone add Build-Request+1 to let CI r=
un? Thanks=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
505?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; padding:=
 0;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2505?usp=3Demail">change 2505</a>=2E To unsubscribe, or for help wri=
ting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2505?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Ide614435b233911582577eedb5e8a53ceb585=
0d3 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2505 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Comment-Date: Wed, 30 Dec 2026 04=
:36:26 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No </d=
iv>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></htm=
l>
--7aWiDykoELg=--


--===============0636251655160823752==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0636251655160823752==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0636251655160823752==--

